"""CAD mesh and collision height field for the replacement purge palette."""
from functools import lru_cache
import math
from pathlib import Path

import numpy as np


# X268 aligns the palette's CAD longitudinal origin with the tool.
ANGLE_DEG = -268.0
# Measured: tray (far) edge to workpiece centre = 180 mm. The CAD outer edge is
# at local radial 179.404 mm, so the shift is 0.596 mm (was 42 mm).
TRAY_EDGE_TO_CENTER_MM = 180.0
RADIAL_SHIFT_MM = TRAY_EDGE_TO_CENTER_MM - 179.404
# Real tray is 20 mm lower than the former Z13 assumption.
BASE_Z_MM = 13.0 - 20.0


@lru_cache(maxsize=1)
def _local_mesh() -> tuple[np.ndarray, np.ndarray]:
    stl = Path(__file__).with_name("newpallet.stl").read_bytes()
    record = np.dtype([("normal", "<f4", 3), ("vertices", "<f4", (3, 3)), ("attr", "<u2")])
    triangles = np.frombuffer(stl, dtype=record, offset=84)["vertices"]
    local = triangles.reshape(-1, 3)[:, [0, 2, 1]].astype(float)
    # The open side of the STL faces negative CAD Y. Use its backing as Z=0.
    local[:, 2] = 30.0 - local[:, 2]
    # The CAD's ribbed plane rises at 5 degrees. Use the requested 7 degrees
    # in the working model by adding the difference along the ramp direction.
    longitudinal = np.clip(local[:, 1], 0.0, 56.0)
    local[:, 2] += longitudinal * (math.tan(math.radians(7)) - math.tan(math.radians(5)))
    local[:, 0] += RADIAL_SHIFT_MM
    local[:, 2] += BASE_Z_MM
    vertices, indices = np.unique(local, axis=0, return_inverse=True)
    return vertices, indices.reshape(-1, 3)


def palette_mesh() -> tuple[np.ndarray, np.ndarray]:
    vertices, faces = _local_mesh()
    angle = math.radians(ANGLE_DEG)
    c, s = math.cos(angle), math.sin(angle)
    rotated = vertices @ np.array([[c, s, 0], [-s, c, 0], [0, 0, 1]])
    return rotated, faces


@lru_cache(maxsize=1)
def palette_heightfield_xml() -> tuple[str, str]:
    """Use the upper CAD surface for MuJoCo contacts, keeping the trough open."""
    vertices, faces = _local_mesh()
    spacing = 0.75  # mm
    lo = np.floor(vertices[:, :2].min(axis=0) / spacing).astype(int) - 1
    hi = np.ceil(vertices[:, :2].max(axis=0) / spacing).astype(int) + 1
    cols, rows = hi - lo + 1
    # The tray may sit below the platter top (Z<0); measure heights from its base.
    z0 = float(vertices[:, 2].min())
    heights = np.full((rows, cols), z0)
    for triangle in vertices[faces]:
        a, b, c = triangle
        u, v = b - a, c - a
        det = u[0] * v[1] - u[1] * v[0]
        if abs(det) < 1e-9:
            continue
        first = np.ceil(triangle[:, :2].min(axis=0) / spacing).astype(int)
        last = np.floor(triangle[:, :2].max(axis=0) / spacing).astype(int)
        x, y = np.meshgrid(
            np.arange(first[0], last[0] + 1) * spacing - a[0],
            np.arange(first[1], last[1] + 1) * spacing - a[1],
        )
        p = (x * v[1] - y * v[0]) / det
        q = (u[0] * y - u[1] * x) / det
        inside = (p >= -1e-9) & (q >= -1e-9) & (p + q <= 1 + 1e-9)
        x0, y0 = first - lo
        x1, y1 = last - lo + 1
        patch = heights[y0:y1, x0:x1]
        np.maximum(patch, np.where(inside, a[2] + p * u[2] + q * v[2], z0), out=patch)

    heights -= z0
    height = heights.max()
    half_x, half_y = (hi - lo) * spacing / 2000
    center_x, center_y = (hi + lo) * spacing / 2000
    angle = math.radians(ANGLE_DEG)
    c, s = math.cos(angle), math.sin(angle)
    # MJCF lists elevations from the positive Y side to the negative Y side.
    elevations = " ".join(f"{value:.6f}" for value in heights[::-1].flat / height)
    asset = (
        f'<hfield name="palette_surface" nrow="{rows}" ncol="{cols}" '
        f'size="{half_x} {half_y} {height / 1000} 0.001" elevation="{elevations}"/>'
    )
    geom = (
        f'<geom name="wp_palette" type="hfield" hfield="palette_surface" '
        f'pos="{center_x * c - center_y * s} {center_x * s + center_y * c} {z0 / 1000}" '
        f'euler="0 0 {angle}" rgba="0.24 0.45 0.63 1" contype="1" conaffinity="1"/>'
    )
    return asset, geom
