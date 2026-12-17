module NaturalFirstPerson

public struct NaturalSituation {
  public let cameraAvailable: Bool;
  public let handOverReason: String;
  public let wielding: Bool;
  public let weaponGuard: Bool;
  public let crouched: Bool;
  public let inCombat: Bool;
  public let inWorkspot: Bool;
}

public class NaturalSituationReader {
  private let weaponGuard: Bool;

  public func Reset() -> Void {
    this.weaponGuard = false;
  }

  public func Read(player: ref<PlayerPuppet>) -> NaturalSituation {
    let states = GetAllBlackboardDefs().PlayerStateMachine;
    let board = GameInstance.GetBlackboardSystem(player.GetGame()).GetLocalInstanced(player.GetEntityID(), states);
    let situation: NaturalSituation;
    situation.wielding = IsDefined(GameObject.GetActiveWeapon(player));
    if !IsDefined(board) {
      situation.handOverReason = "no player state";
      return situation;
    }
    situation.inWorkspot = GameInstance.GetWorkspotSystem(player.GetGame()).IsActorInWorkspot(player);
    situation.handOverReason = this.HandOverReason(player, board, states, situation.inWorkspot);
    situation.cameraAvailable = StrLen(situation.handOverReason) == 0;
    situation.weaponGuard = this.TrackWeapon(situation.wielding, board.GetInt(states.UpperBody));
    situation.crouched = board.GetInt(states.Locomotion) == EnumInt(gamePSMLocomotionStates.Crouch);
    situation.inCombat = board.GetInt(states.Combat) == EnumInt(gamePSMCombat.InCombat);
    return situation;
  }

  private func TrackWeapon(wielding: Bool, upperBody: Int32) -> Bool {
    let handsReady = upperBody == EnumInt(gamePSMUpperBodyStates.Default) || upperBody == EnumInt(gamePSMUpperBodyStates.ForceEmptyHands);
    this.weaponGuard = wielding || (this.weaponGuard && !handsReady);
    return this.weaponGuard;
  }

  private func HandOverReason(player: ref<PlayerPuppet>, board: ref<IBlackboard>, states: ref<PlayerStateMachineDef>, inWorkspot: Bool) -> String {
    let sceneTier = board.GetInt(states.SceneTier);
    if sceneTier < 1 || sceneTier > 2 {
      return "scene";
    }
    if board.GetInt(states.Vitals) != EnumInt(gamePSMVitals.Alive) {
      return "not alive";
    }
    if board.GetInt(states.Vehicle) != 0 || IsDefined(GetMountedVehicle(player)) {
      return "vehicle";
    }
    if EntityID.IsDefined(board.GetEntityID(states.EntityIDVehicleRemoteControlled)) {
      return "remote vehicle";
    }
    if board.GetBool(states.IsControllingDevice) || board.GetBool(states.IsControllingCamera) {
      return "controlling device";
    }
    if board.GetBool(states.IsUIZoomDevice) {
      return "zoom device";
    }
    if board.GetBool(states.IsInMinigame) {
      return "minigame";
    }
    if board.GetBool(states.IsForceOpeningDoor) {
      return "forcing door";
    }
    if player.GetInspectionComponent().GetIsPlayerInspecting() {
      return "inspecting item";
    }
    if board.GetInt(states.HighLevel) == EnumInt(gamePSMHighLevel.Swimming) || board.GetInt(states.Swimming) > 0 {
      return "swimming";
    }
    if board.GetInt(states.Takedown) > 0 {
      return "takedown";
    }
    if board.GetInt(states.BodyCarrying) > 0 {
      return "carrying body";
    }
    if board.GetInt(states.Consumable) != 0 {
      return "consuming";
    }
    let movement = board.GetInt(states.LocomotionDetailed);
    if NaturalSituationReader.OnLadder(movement) {
      return "ladder";
    }
    if NaturalSituationReader.KnockedDown(movement) || board.GetInt(states.Landing) > 1 || StatusEffectSystem.ObjectHasStatusEffectOfType(player, gamedataStatusEffectType.VehicleKnockdown) {
      return "knocked down";
    }
    if inWorkspot && !NaturalSituationReader.Climbing(movement) {
      return "workspot";
    }
    return "";
  }

  private static func OnLadder(movement: Int32) -> Bool {
    return movement == EnumInt(gamePSMDetailedLocomotionStates.Ladder)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.LadderSprint)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.LadderSlide)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.LadderJump);
  }

  private static func Climbing(movement: Int32) -> Bool {
    return movement == EnumInt(gamePSMDetailedLocomotionStates.Climb)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.Vault);
  }

  private static func KnockedDown(movement: Int32) -> Bool {
    return movement == EnumInt(gamePSMDetailedLocomotionStates.Knockdown)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.Felled);
  }
}
