module NaturalFirstPerson

public abstract class NaturalEngineEye {
  private static func PitchLimit() -> Float = 80.0;
  private static func NodeSpacing() -> Float = 5.0;
  private static func BackPerDegreeUp() -> Float = 0.004414;
  private static func DropFovStart() -> Float = 51.006;
  private static func DropFovEnd() -> Float = 59.230;
  private static func DropAtFullDown() -> Float = 0.0139;

  private static func DownShape() -> array<Float> {
    return [0.0, 0.0002, 0.0020, 0.0066, 0.0159, 0.0320, 0.0540, 0.0865, 0.1303, 0.1845, 0.2508, 0.3305, 0.4315, 0.5533, 0.6876, 0.8463, 1.0];
  }

  private static func RiseUp() -> array<Float> {
    return [0.0, 0.0411, 0.0750, 0.0999, 0.1181, 0.1313, 0.1411, 0.1484, 0.1543, 0.1590, 0.1629, 0.1661, 0.1688, 0.1711, 0.1731, 0.1749, 0.1762];
  }

  private static func ForwardFovs() -> array<Float> {
    return [43.432, 51.006, 59.230, 68.238, 78.178, 89.202];
  }

  private static func ForwardAtFullDown() -> array<Float> {
    return [0.0346, 0.0348, 0.1372, 0.1898, 0.2421, 0.3233];
  }

  public static func Offset(pitch: Float, verticalFov: Float) -> NaturalPlaneOffset {
    let limit = NaturalEngineEye.PitchLimit();
    let angle = ClampF(pitch, -limit, limit);
    if angle >= 0.0 {
      return NaturalPlaneOffset(-NaturalEngineEye.BackPerDegreeUp() * angle, NaturalEngineEye.Smooth(NaturalEngineEye.RiseUp(), angle));
    }
    let shape = NaturalEngineEye.Smooth(NaturalEngineEye.DownShape(), -angle);
    let dropShare = ClampF((NaturalEngineEye.DropFovEnd() - verticalFov) / (NaturalEngineEye.DropFovEnd() - NaturalEngineEye.DropFovStart()), 0.0, 1.0);
    return NaturalPlaneOffset(NaturalEngineEye.ForwardAt(verticalFov) * shape, NaturalEngineEye.DropAtFullDown() * dropShare * shape);
  }

  private static func ForwardAt(verticalFov: Float) -> Float {
    let fovs = NaturalEngineEye.ForwardFovs();
    let values = NaturalEngineEye.ForwardAtFullDown();
    let last = ArraySize(fovs) - 1;
    if verticalFov <= fovs[0] {
      return values[0];
    }
    let index = 1;
    while index < last && verticalFov > fovs[index] {
      index += 1;
    }
    let share = (verticalFov - fovs[index - 1]) / (fovs[index] - fovs[index - 1]);
    return MaxF(0.0, values[index - 1] + (values[index] - values[index - 1]) * share);
  }

  private static func Smooth(nodes: array<Float>, angle: Float) -> Float {
    let last = ArraySize(nodes) - 1;
    let position = ClampF(angle / NaturalEngineEye.NodeSpacing(), 0.0, Cast<Float>(last));
    let index = Min(FloorF(position), last - 1);
    let t = position - Cast<Float>(index);
    let before = nodes[Max(index - 1, 0)];
    let start = nodes[index];
    let end = nodes[index + 1];
    let after = nodes[Min(index + 2, last)];
    let startSlope = (end - before) * 0.5;
    let endSlope = (after - start) * 0.5;
    let t2 = t * t;
    let t3 = t2 * t;
    return (2.0 * t3 - 3.0 * t2 + 1.0) * start + (t3 - 2.0 * t2 + t) * startSlope + (-2.0 * t3 + 3.0 * t2) * end + (t3 - t2) * endSlope;
  }
}
