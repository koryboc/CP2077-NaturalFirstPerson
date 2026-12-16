module NaturalFirstPerson

public class NaturalBodyView {
  private let progress: Float;

  private static func FadeTime() -> Float = 0.2;

  public func Weight() -> Float {
    return NaturalMath.SmoothRamp(this.progress);
  }

  public func IsFading() -> Bool {
    return this.progress < 1.0;
  }

  public func Reset() -> Void {
    this.progress = 1.0;
  }

  public func Update(cameraAllowed: Bool, weaponGuard: Bool, delta: Float) -> Void {
    if !cameraAllowed {
      this.Reset();
    } else if weaponGuard {
      this.progress = 0.0;
    } else {
      this.progress = MinF(1.0, this.progress + delta / NaturalBodyView.FadeTime());
    }
  }
}
