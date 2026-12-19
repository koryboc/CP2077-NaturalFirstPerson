module NaturalFirstPerson

public class NaturalBodyView {
  private let progress: Float;
  private let fadeTime: Float;

  public static func HolsterFadeTime() -> Float = 0.2;

  public func Weight() -> Float {
    return NaturalMath.SmoothRamp(this.progress);
  }

  public func IsFading() -> Bool {
    return this.progress < 1.0;
  }

  public func Reset() -> Void {
    this.progress = 1.0;
  }

  public func Update(cameraAllowed: Bool, held: Bool, fadeTime: Float, delta: Float) -> Void {
    if !cameraAllowed {
      this.Reset();
    } else if held {
      this.progress = 0.0;
      this.fadeTime = fadeTime;
    } else if this.fadeTime <= 0.0 {
      this.Reset();
    } else {
      this.progress = MinF(1.0, this.progress + delta / this.fadeTime);
    }
  }
}

public class NaturalBodyReturn {
  private let waiting: Bool;
  private let wait: Float;

  public func IsWaiting() -> Bool {
    return this.waiting;
  }

  public func Reset() -> Void {
    this.waiting = false;
  }

  public func Track(triggered: Bool, delay: Float, fade: Float, cameraAllowed: Bool, delta: Float) -> Bool {
    if triggered {
      this.waiting = delay > 0.0 || fade > 0.0;
      this.wait = delay;
      return false;
    }
    if !this.waiting || !cameraAllowed {
      return false;
    }
    this.wait -= delta;
    if this.wait <= 0.0 {
      this.waiting = false;
    }
    return true;
  }
}
