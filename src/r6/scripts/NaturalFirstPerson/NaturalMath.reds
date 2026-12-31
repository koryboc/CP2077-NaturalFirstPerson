module NaturalFirstPerson

public struct NaturalPlaneOffset {
  public let forward: Float;
  public let vertical: Float;
}

public abstract class NaturalMath {
  public static func PitchLimit() -> Float = 80.0;

  public static func SmoothRamp(value: Float) -> Float {
    let t = ClampF(value, 0.0, 1.0);
    return t * t * (3.0 - 2.0 * t);
  }

  public static func AxisAngle(x: Float, y: Float, z: Float, angle: Float) -> Quaternion {
    let result: Quaternion;
    Quaternion.SetAxisAngle(result, new Vector4(x, y, z, 0.0), Deg2Rad(angle));
    return result;
  }

  public static func RotatePitch(angle: Float, offset: NaturalPlaneOffset) -> NaturalPlaneOffset {
    let angleRad = Deg2Rad(angle);
    let cosA = CosF(angleRad);
    let sinA = SinF(angleRad);
    return NaturalPlaneOffset(
      cosA * offset.forward - sinA * offset.vertical,
      sinA * offset.forward + cosA * offset.vertical
    );
  }

  public static func Subtract(a: NaturalPlaneOffset, b: NaturalPlaneOffset) -> NaturalPlaneOffset {
    return NaturalPlaneOffset(a.forward - b.forward, a.vertical - b.vertical);
  }

  public static func Lerp(a: NaturalPlaneOffset, b: NaturalPlaneOffset, t: Float) -> NaturalPlaneOffset {
    return NaturalPlaneOffset(a.forward + (b.forward - a.forward) * t, a.vertical + (b.vertical - a.vertical) * t);
  }
}
