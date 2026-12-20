module NaturalFirstPerson

@if(ModuleExists("ImmersiveThirdPerson"))
import ImmersiveThirdPerson.ITPApi

enum NaturalPerspective {
  Unknown = 0,
  NotReady = 1,
  FirstPerson = 2,
  ThirdPerson = 3,
  Transition = 4
}

public struct NaturalSituation {
  public let cameraAvailable: Bool;
  public let handOverReason: String;
  public let wielding: Bool;
  public let weaponGuard: Bool;
  public let crouched: Bool;
  public let sprinting: Bool;
  public let inAir: Bool;
  public let scanning: Bool;
  public let rangedWeapon: Bool;
  public let meleeWeapon: Bool;
  public let aiming: Bool;
  public let inCombat: Bool;
  public let inCover: Bool;
  public let inWorkspot: Bool;
  public let inVehicle: Bool;
  public let perspective: NaturalPerspective;
}

public class NaturalSituationReader {
  private let weaponGuard: Bool;

  public func Reset() -> Void {
    this.weaponGuard = false;
  }

  public func Read(player: ref<PlayerPuppet>, config: ref<NaturalFirstPersonConfig>) -> NaturalSituation {
    let states = GetAllBlackboardDefs().PlayerStateMachine;
    let board = GameInstance.GetBlackboardSystem(player.GetGame()).GetLocalInstanced(player.GetEntityID(), states);
    let situation: NaturalSituation;
    let weapon = GameObject.GetActiveWeapon(player);
    situation.wielding = IsDefined(weapon);
    if situation.wielding {
      situation.meleeWeapon = WeaponObject.IsMelee(weapon.GetItemID());
      situation.rangedWeapon = !situation.meleeWeapon;
    }
    if !IsDefined(board) {
      situation.handOverReason = "no player state";
      return situation;
    }
    let locomotion = board.GetInt(states.Locomotion);
    let movement = board.GetInt(states.LocomotionDetailed);
    let upperBody = board.GetInt(states.UpperBody);
    situation.aiming = upperBody == EnumInt(gamePSMUpperBodyStates.Aim);
    situation.weaponGuard = this.TrackWeapon(situation, upperBody, config);
    situation.crouched = locomotion == EnumInt(gamePSMLocomotionStates.Crouch);
    situation.sprinting = locomotion == EnumInt(gamePSMLocomotionStates.Sprint);
    situation.inAir = NaturalSituationReader.InAir(locomotion, movement);
    situation.scanning = board.GetInt(states.Vision) == EnumInt(gamePSMVision.Focus);
    situation.inCombat = board.GetInt(states.Combat) == EnumInt(gamePSMCombat.InCombat);
    situation.inCover = board.GetBool(states.UsingCover);
    situation.inWorkspot = GameInstance.GetWorkspotSystem(player.GetGame()).IsActorInWorkspot(player);
    situation.inVehicle = board.GetInt(states.Vehicle) != 0 || IsDefined(GetMountedVehicle(player));
    situation.perspective = NaturalThirdPersonPerspective(player.GetGame());
    situation.handOverReason = NaturalSituationReader.HandOverReason(player, board, states, movement, situation);
    if StrLen(situation.handOverReason) == 0 {
      situation.handOverReason = NaturalSituationReader.BodyViewOffReason(situation, config);
    }
    situation.cameraAvailable = StrLen(situation.handOverReason) == 0;
    return situation;
  }

  public static func FreeLookAllowed(situation: NaturalSituation, config: ref<NaturalFirstPersonConfig>) -> Bool {
    return config.freeLookEnabled
      && (config.freeLookCrouching || !situation.crouched)
      && (config.freeLookSprinting || !situation.sprinting)
      && (config.freeLookInAir || !situation.inAir)
      && (config.freeLookScanner || !situation.scanning)
      && (config.freeLookRangedWeapon || !situation.rangedWeapon)
      && (config.freeLookMeleeWeapon || !situation.meleeWeapon)
      && (config.freeLookAiming || !situation.aiming)
      && (config.freeLookInCombat || !situation.inCombat)
      && (config.freeLookInCover || !situation.inCover);
  }

  public static func AddPlayerRows(rows: ref<NaturalDebugRows>, situation: NaturalSituation) -> Void {
    let states: array<String>;
    if situation.crouched {
      ArrayPush(states, "crouched");
    }
    if situation.sprinting {
      ArrayPush(states, "sprinting");
    }
    if situation.inAir {
      ArrayPush(states, "in the air");
    }
    if situation.scanning {
      ArrayPush(states, "scanner");
    }
    if situation.rangedWeapon {
      ArrayPush(states, "ranged weapon");
    } else if situation.meleeWeapon {
      ArrayPush(states, "melee weapon");
    } else if situation.weaponGuard {
      ArrayPush(states, "holstering");
    }
    if situation.aiming {
      ArrayPush(states, "aiming");
    }
    if situation.inCombat {
      ArrayPush(states, "in combat");
    }
    if situation.inCover {
      ArrayPush(states, "in cover");
    }
    if situation.inWorkspot {
      ArrayPush(states, "in workspot");
    }
    rows.List("Player", states);
    switch situation.perspective {
      case NaturalPerspective.NotReady:
        rows.Add("Third person", "not ready");
        break;
      case NaturalPerspective.FirstPerson:
        rows.Add("Third person", "first person");
        break;
      case NaturalPerspective.ThirdPerson:
        rows.Add("Third person", "third person");
        break;
      case NaturalPerspective.Transition:
        rows.Add("Third person", "transition");
        break;
    }
  }

  private func TrackWeapon(situation: NaturalSituation, upperBody: Int32, config: ref<NaturalFirstPersonConfig>) -> Bool {
    let rangedShown = config.bodyViewRangedWeapon && (!situation.aiming || config.bodyViewRangedAiming);
    let meleeShown = config.bodyViewMeleeWeapon && (!situation.aiming || config.bodyViewMeleeAiming);
    let guarded = (situation.rangedWeapon && !rangedShown) || (situation.meleeWeapon && !meleeShown);
    let handsReady = upperBody == EnumInt(gamePSMUpperBodyStates.Default) || upperBody == EnumInt(gamePSMUpperBodyStates.ForceEmptyHands);
    this.weaponGuard = guarded || (this.weaponGuard && !handsReady);
    return this.weaponGuard;
  }

  private static func HandOverReason(player: ref<PlayerPuppet>, board: ref<IBlackboard>, states: ref<PlayerStateMachineDef>, movement: Int32, situation: NaturalSituation) -> String {
    let sceneTier = board.GetInt(states.SceneTier);
    if sceneTier < 1 || sceneTier > 2 {
      return "scene";
    }
    if Equals(situation.perspective, NaturalPerspective.ThirdPerson) || Equals(situation.perspective, NaturalPerspective.Transition) {
      return "third person";
    }
    if board.GetInt(states.Vitals) != EnumInt(gamePSMVitals.Alive) {
      return "not alive";
    }
    if situation.inVehicle {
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
    if NaturalSituationReader.OnLadder(movement) {
      return "ladder";
    }
    if NaturalSituationReader.KnockedDown(movement) || board.GetInt(states.Landing) > 1 || StatusEffectSystem.ObjectHasStatusEffectOfType(player, gamedataStatusEffectType.VehicleKnockdown) {
      return "knocked down";
    }
    if situation.inWorkspot && !NaturalSituationReader.Climbing(movement) {
      return "workspot";
    }
    return "";
  }

  private static func BodyViewOffReason(situation: NaturalSituation, config: ref<NaturalFirstPersonConfig>) -> String {
    if situation.crouched && !config.bodyViewCrouching {
      return "crouching";
    }
    if situation.sprinting && !config.bodyViewSprinting {
      return "sprinting";
    }
    if situation.inAir && !config.bodyViewInAir {
      return "in the air";
    }
    if situation.scanning && !config.bodyViewScanner {
      return "scanner";
    }
    if situation.inCombat && !config.bodyViewInCombat {
      return "in combat";
    }
    if situation.inCover && !config.bodyViewInCover {
      return "in cover";
    }
    return "";
  }

  private static func InAir(locomotion: Int32, movement: Int32) -> Bool {
    return locomotion == EnumInt(gamePSMLocomotionStates.Jump)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.Jump)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.DoubleJump)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.ChargeJump)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.HoverJump)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.DodgeAir)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.AirThrusters)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.AirHover)
      || movement == EnumInt(gamePSMDetailedLocomotionStates.Fall);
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

@if(ModuleExists("ImmersiveThirdPerson"))
public func NaturalThirdPersonPerspective(game: GameInstance) -> NaturalPerspective {
  let api = ITPApi.Get(game);
  if !IsDefined(api) || !api.IsReady() {
    return NaturalPerspective.NotReady;
  }
  switch api.PerspectiveMode() {
    case 1:
      return NaturalPerspective.ThirdPerson;
    case 2:
      return NaturalPerspective.Transition;
    default:
      return NaturalPerspective.FirstPerson;
  }
}

@if(!ModuleExists("ImmersiveThirdPerson"))
public func NaturalThirdPersonPerspective(game: GameInstance) -> NaturalPerspective = NaturalPerspective.Unknown;
