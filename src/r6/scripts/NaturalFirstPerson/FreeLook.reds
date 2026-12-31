module NaturalFirstPerson

public class NaturalFreeLook {
  private let config: wref<NaturalFirstPersonConfig>;
  private let mouseScale: Float;
  private let deadzone: Float;
  private let engaged: Bool;
  private let returning: Bool;
  private let pending: Bool;
  private let turn: Float;
  private let pitch: Float;
  private let turnVelocity: Float;
  private let pitchVelocity: Float;
  private let targetTurn: Float;
  private let targetPitch: Float;
  private let anchorPitch: Float;
  private let returnDuration: Float;

  private static func MouseDegreesPerCount() -> Float = 0.016;
  private static func SoftEdgeStart() -> Float = 0.8;
  private static func SettledAngle() -> Float = 0.02;

  public func IsEngaged() -> Bool {
    return this.engaged;
  }

  public func IsActive() -> Bool {
    return this.engaged || this.returning;
  }

  public func IsPending() -> Bool {
    return this.pending;
  }

  public func SetPending(pending: Bool) -> Void {
    this.pending = pending;
  }

  public func StateName() -> String {
    if this.engaged {
      return "engaged";
    }
    if this.returning {
      return "returning";
    }
    return this.pending ? "pending" : "off";
  }

  public func Turn() -> Float {
    return this.turn;
  }

  public func Pitch() -> Float {
    return this.pitch;
  }

  public func AnchorPitch() -> Float {
    return this.anchorPitch;
  }

  public func Reset() -> Void {
    this.pending = false;
    this.Settle();
  }

  public func Start(enginePitch: Float) -> Void {
    if this.engaged {
      return;
    }
    if !this.returning {
      this.anchorPitch = enginePitch;
      this.turn = 0.0;
      this.pitch = enginePitch;
      this.turnVelocity = 0.0;
      this.pitchVelocity = 0.0;
    }
    this.targetTurn = this.turn;
    this.targetPitch = this.pitch;
    this.pending = false;
    this.returning = false;
    this.engaged = true;
  }

  public func Stop(immediate: Bool, returnTime: Float) -> Void {
    this.pending = false;
    if !this.IsActive() {
      return;
    }
    this.engaged = false;
    if immediate || returnTime <= 0.0 {
      this.Settle();
      return;
    }
    this.returnDuration = returnTime;
    this.targetTurn = 0.0;
    this.targetPitch = this.anchorPitch;
    this.returning = true;
  }

  public func StepReturn(delta: Float) -> Void {
    this.Follow(delta, this.returnDuration);
    let settled = NaturalFreeLook.SettledAngle();
    if AbsF(this.turn) < settled && AbsF(this.pitch - this.anchorPitch) < settled {
      this.Settle();
    }
  }

  public func ApplyInput(input: ref<NaturalInput>, delta: Float, zoom: Float, config: ref<NaturalFirstPersonConfig>, wielding: Bool) -> Void {
    if this.config != config {
      this.config = config;
      this.mouseScale = NaturalFreeLook.MouseDegreesPerCount() * Cast<Float>(config.freeLookMouseSensitivity) / 100.0;
      this.deadzone = Cast<Float>(config.freeLookStickDeadzonePercent) / 100.0;
    }
    let mouseScale = this.mouseScale / zoom;
    let stickScale = config.freeLookStickSpeed * delta;
    let deadzone = this.deadzone;
    let turnInput = -input.MouseTurn() * mouseScale - this.ApplyDeadzone(input.StickTurn(), deadzone) * stickScale;
    let pitchInput = input.MousePitch() * mouseScale + this.ApplyDeadzone(input.StickPitch(), deadzone) * stickScale;
    input.ClearMouse();

    let maxTurn = wielding ? config.freeLookMaxTurnArmed : config.freeLookMaxTurn;
    let maxDown = wielding ? config.freeLookMaxDownArmed : config.freeLookMaxDown;
    this.MoveTarget(turnInput, pitchInput, maxTurn, config.freeLookMaxUp, maxDown);

    if config.freeLookSmoothing <= 0.0 {
      this.turn = this.targetTurn;
      this.pitch = this.targetPitch;
      this.turnVelocity = 0.0;
      this.pitchVelocity = 0.0;
      return;
    }
    this.Follow(delta, config.freeLookSmoothing);
  }

  private func Settle() -> Void {
    this.engaged = false;
    this.returning = false;
    this.turn = 0.0;
    this.pitch = 0.0;
    this.turnVelocity = 0.0;
    this.pitchVelocity = 0.0;
    this.targetTurn = 0.0;
    this.targetPitch = 0.0;
  }

  private func Follow(delta: Float, time: Float) -> Void {
    let rate = 1.0 / MaxF(time, 0.001);
    let turned = this.Spring(this.turn, this.turnVelocity, this.targetTurn, rate, delta);
    let pitched = this.Spring(this.pitch, this.pitchVelocity, this.targetPitch, rate, delta);
    this.turn = turned.X;
    this.turnVelocity = turned.Y;
    this.pitch = pitched.X;
    this.pitchVelocity = pitched.Y;
  }

  private func Spring(position: Float, velocity: Float, target: Float, rate: Float, delta: Float) -> Vector2 {
    let offset = position - target;
    let fade = ExpF(-rate * delta);
    let drift = (velocity + rate * offset) * delta;
    return new Vector2(target + (offset + drift) * fade, (velocity - rate * drift) * fade);
  }

  private func MoveTarget(turnStep: Float, pitchStep: Float, maxTurn: Float, maxUp: Float, maxDown: Float) -> Void {
    let turnRange = MaxF(maxTurn, 1.0);
    let pitchRange = MaxF(this.targetPitch >= 0.0 ? maxUp : maxDown, 1.0);
    let x = this.targetTurn / turnRange;
    let y = this.targetPitch / pitchRange;
    let stepX = turnStep / turnRange;
    let stepY = pitchStep / pitchRange;
    let reach = SqrtF(x * x + y * y);

    if reach > 0.0001 {
      let outward = (stepX * x + stepY * y) / reach;
      if outward > 0.0 {
        let room = 1.0 - NaturalMath.SmoothRamp((reach - NaturalFreeLook.SoftEdgeStart()) / (1.0 - NaturalFreeLook.SoftEdgeStart()));
        let removed = outward * (1.0 - room) / reach;
        stepX -= x * removed;
        stepY -= y * removed;
      }
    }

    let nextX = x + stepX;
    let nextY = y + stepY;
    let nextReach = SqrtF(nextX * nextX + nextY * nextY);
    let limit = MaxF(1.0, reach);
    if nextReach > limit {
      nextX *= limit / nextReach;
      nextY *= limit / nextReach;
    }
    this.targetTurn = nextX * turnRange;
    let nextPitch = nextY * pitchRange;
    if nextPitch * this.targetPitch < 0.0 {
      let otherRange = MaxF(nextPitch >= 0.0 ? maxUp : maxDown, 1.0);
      nextPitch *= otherRange / pitchRange;
    }
    this.targetPitch = nextPitch;
  }

  private func ApplyDeadzone(value: Float, threshold: Float) -> Float {
    let magnitude = AbsF(value);
    if magnitude <= threshold {
      return 0.0;
    }
    return SgnF(value) * (magnitude - threshold) / (1.0 - threshold);
  }
}
