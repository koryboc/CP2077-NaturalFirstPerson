module NaturalFirstPerson

public class NaturalEngineEye {
  private let downShape: array<Float>;
  private let riseUp: array<Float>;
  private let forwardFovs: array<Float>;
  private let forwardAtFullDown: array<Float>;
  private let dropFovRange: Float;

  private static func PitchLimit() -> Float = 80.0;
  private static func NodeSpacing() -> Float = 5.0;
  private static func BackPerDegreeUp() -> Float = 0.004414;
  private static func DropFovStart() -> Float = 51.006;
  private static func DropFovEnd() -> Float = 59.230;
  private static func DropAtFullDown() -> Float = 0.0139;

  public static func Create() -> ref<NaturalEngineEye> {
    let eye = new NaturalEngineEye();
    eye.downShape = [0.0, 0.0002, 0.0020, 0.0066, 0.0159, 0.0320, 0.0540, 0.0865, 0.1303, 0.1845, 0.2508, 0.3305, 0.4315, 0.5533, 0.6876, 0.8463, 1.0];
    eye.riseUp = [0.0, 0.0411, 0.0750, 0.0999, 0.1181, 0.1313, 0.1411, 0.1484, 0.1543, 0.1590, 0.1629, 0.1661, 0.1688, 0.1711, 0.1731, 0.1749, 0.1762];
    eye.forwardFovs = [43.432, 51.006, 59.230, 68.238, 78.178, 89.202];
    eye.forwardAtFullDown = [0.0346, 0.0348, 0.1372, 0.1898, 0.2421, 0.3233];
    eye.dropFovRange = NaturalEngineEye.DropFovEnd() - NaturalEngineEye.DropFovStart();
    return eye;
  }

  public func Offset(pitch: Float, verticalFov: Float) -> NaturalPlaneOffset {
    let limit = NaturalEngineEye.PitchLimit();
    let angle = ClampF(pitch, -limit, limit);
    if angle >= 0.0 {
      return NaturalPlaneOffset(-NaturalEngineEye.BackPerDegreeUp() * angle, this.Smooth(false, angle));
    }
    let shape = this.Smooth(true, -angle);
    let dropShare = ClampF((NaturalEngineEye.DropFovEnd() - verticalFov) / this.dropFovRange, 0.0, 1.0);
    return NaturalPlaneOffset(this.ForwardAt(verticalFov) * shape, NaturalEngineEye.DropAtFullDown() * dropShare * shape);
  }

  private func ForwardAt(verticalFov: Float) -> Float {
    let last = ArraySize(this.forwardFovs) - 1;
    if verticalFov <= this.forwardFovs[0] {
      return this.forwardAtFullDown[0];
    }
    let index = 1;
    while index < last && verticalFov > this.forwardFovs[index] {
      index += 1;
    }
    let previous = index - 1;
    let lowFov = this.forwardFovs[previous];
    let lowValue = this.forwardAtFullDown[previous];
    let share = (verticalFov - lowFov) / (this.forwardFovs[index] - lowFov);
    return MaxF(0.0, lowValue + (this.forwardAtFullDown[index] - lowValue) * share);
  }

  private func Smooth(down: Bool, angle: Float) -> Float {
    let last = (down ? ArraySize(this.downShape) : ArraySize(this.riseUp)) - 1;
    let position = ClampF(angle / NaturalEngineEye.NodeSpacing(), 0.0, Cast<Float>(last));
    let index = Min(FloorF(position), last - 1);
    let t = position - Cast<Float>(index);
    let before = this.Node(down, Max(index - 1, 0));
    let start = this.Node(down, index);
    let end = this.Node(down, index + 1);
    let after = this.Node(down, Min(index + 2, last));
    let startSlope = (end - before) * 0.5;
    let endSlope = (after - start) * 0.5;
    let t2 = t * t;
    let t3 = t2 * t;
    return (2.0 * t3 - 3.0 * t2 + 1.0) * start + (t3 - 2.0 * t2 + t) * startSlope + (-2.0 * t3 + 3.0 * t2) * end + (t3 - t2) * endSlope;
  }

  private func Node(down: Bool, index: Int32) -> Float {
    return down ? this.downShape[index] : this.riseUp[index];
  }
}
