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

enum NaturalHandOver {
  None = 0,
  NoPlayerState = 1,
  NotAlive = 2,
  Vehicle = 3,
  RemoteVehicle = 4,
  ControllingDevice = 5,
  ZoomDevice = 6,
  Minigame = 7,
  ForcingDoor = 8,
  InspectingItem = 9,
  Swimming = 10,
  Takedown = 11,
  Consuming = 12,
  Ladder = 13,
  KnockedDown = 14,
  CameraOutsideHead = 15,
  Crouching = 16,
  Sprinting = 17,
  InAir = 18,
  Scanner = 19,
  InCombat = 20,
  InCover = 21,
  CarryingBody = 22,
  Workspot = 23,
  Scene = 24,
  ThirdPerson = 25
}

public struct NaturalSituation {
  public let cameraAvailable: Bool;
  public let handOver: NaturalHandOver;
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
  public let carryingBody: Bool;
  public let inScene: Bool;
  public let inVehicle: Bool;
  public let cameraDistance: Float;
  public let outsideHead: Bool;
  public let perspective: NaturalPerspective;
  public let thirdPersonReported: Bool;
}

public class NaturalSituationReader {
  private let weaponGuard: Bool;
  private let player: wref<PlayerPuppet>;
  private let states: ref<PlayerStateMachineDef>;
  private let board: ref<IBlackboard>;
  private let workspots: ref<WorkspotGameSystem>;
  private let cameras: ref<CameraSystem>;
  private let eyes: wref<FPPCameraComponent>;
  private let thirdPerson: ref<NaturalThirdPersonApi>;

  private static func OutsideHeadDistance() -> Float = 0.5;

  public func Reset() -> Void {
    this.weaponGuard = false;
    this.player = null;
  }

  public func Read(player: ref<PlayerPuppet>, config: ref<NaturalFirstPersonConfig>) -> NaturalSituation {
    if player != this.player || !IsDefined(this.board) || !IsDefined(this.eyes) {
      this.Bind(player);
    }
    let states = this.states;
    let board = this.board;
    let situation: NaturalSituation;
    let weapon = GameObject.GetActiveWeapon(player);
    situation.wielding = IsDefined(weapon);
    if situation.wielding {
      situation.meleeWeapon = WeaponObject.IsMelee(weapon.GetItemID());
      situation.rangedWeapon = !situation.meleeWeapon;
    }
    if !IsDefined(board) {
      situation.handOver = NaturalHandOver.NoPlayerState;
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
    situation.inWorkspot = this.workspots.IsActorInWorkspot(player) && !NaturalSituationReader.Climbing(movement);
    situation.carryingBody = board.GetInt(states.BodyCarrying) > 0;
    let sceneTier = board.GetInt(states.SceneTier);
    situation.inScene = sceneTier < 1 || sceneTier > 2;
    situation.inVehicle = board.GetInt(states.Vehicle) != 0 || IsDefined(GetMountedVehicle(player));
    situation.cameraDistance = this.CameraDistance();
    situation.perspective = this.thirdPerson.Perspective();
    situation.thirdPersonReported = Equals(situation.perspective, NaturalPerspective.ThirdPerson) || Equals(situation.perspective, NaturalPerspective.Transition);
    situation.outsideHead = situation.thirdPersonReported || situation.cameraDistance > NaturalSituationReader.OutsideHeadDistance();
    situation.handOver = NaturalSituationReader.HandOverReason(player, board, states, movement, situation);
    if Equals(situation.handOver, NaturalHandOver.None) {
      situation.handOver = NaturalSituationReader.BodyViewOffReason(situation, config);
    }
    situation.cameraAvailable = Equals(situation.handOver, NaturalHandOver.None);
    return situation;
  }

  public static func HandOverText(reason: NaturalHandOver) -> String {
    switch reason {
      case NaturalHandOver.NoPlayerState:
        return "no player state";
      case NaturalHandOver.NotAlive:
        return "not alive";
      case NaturalHandOver.Vehicle:
        return "vehicle";
      case NaturalHandOver.RemoteVehicle:
        return "remote vehicle";
      case NaturalHandOver.ControllingDevice:
        return "controlling device";
      case NaturalHandOver.ZoomDevice:
        return "zoom device";
      case NaturalHandOver.Minigame:
        return "minigame";
      case NaturalHandOver.ForcingDoor:
        return "forcing door";
      case NaturalHandOver.InspectingItem:
        return "inspecting item";
      case NaturalHandOver.Swimming:
        return "swimming";
      case NaturalHandOver.Takedown:
        return "takedown";
      case NaturalHandOver.Consuming:
        return "consuming";
      case NaturalHandOver.Ladder:
        return "ladder";
      case NaturalHandOver.KnockedDown:
        return "knocked down";
      case NaturalHandOver.CameraOutsideHead:
        return "camera outside the head";
      case NaturalHandOver.ThirdPerson:
        return "third person";
      case NaturalHandOver.Crouching:
        return "crouching";
      case NaturalHandOver.Sprinting:
        return "sprinting";
      case NaturalHandOver.InAir:
        return "in the air";
      case NaturalHandOver.Scanner:
        return "scanner";
      case NaturalHandOver.InCombat:
        return "in combat";
      case NaturalHandOver.InCover:
        return "in cover";
      case NaturalHandOver.CarryingBody:
        return "carrying body";
      case NaturalHandOver.Workspot:
        return "workspot";
      case NaturalHandOver.Scene:
        return "scene";
      default:
        return "";
    }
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
    if situation.carryingBody {
      ArrayPush(states, "carrying body");
    }
    if situation.inWorkspot {
      ArrayPush(states, "in workspot");
    }
    if situation.inScene {
      ArrayPush(states, "in scene");
    }
    rows.List("Player", states);
    let perspective: array<String>;
    switch situation.perspective {
      case NaturalPerspective.NotReady:
        ArrayPush(perspective, "Immersive Third Person: not ready");
        break;
      case NaturalPerspective.FirstPerson:
        ArrayPush(perspective, "Immersive Third Person: first person");
        break;
      case NaturalPerspective.ThirdPerson:
        ArrayPush(perspective, "Immersive Third Person: third person");
        break;
      case NaturalPerspective.Transition:
        ArrayPush(perspective, "Immersive Third Person: transition");
        break;
    }
    if situation.cameraDistance >= 0.0 {
      ArrayPush(perspective, "camera " + FloatToStringPrec(situation.cameraDistance, 2) + " m from the eyes");
    }
    rows.List("Perspective", perspective);
  }

  private func TrackWeapon(situation: NaturalSituation, upperBody: Int32, config: ref<NaturalFirstPersonConfig>) -> Bool {
    let rangedShown = config.bodyViewRangedWeapon && (!situation.aiming || config.bodyViewRangedAiming);
    let meleeShown = config.bodyViewMeleeWeapon && (!situation.aiming || config.bodyViewMeleeAiming);
    let guarded = (situation.rangedWeapon && !rangedShown) || (situation.meleeWeapon && !meleeShown);
    let handsReady = upperBody == EnumInt(gamePSMUpperBodyStates.Default) || upperBody == EnumInt(gamePSMUpperBodyStates.ForceEmptyHands);
    this.weaponGuard = guarded || (this.weaponGuard && !handsReady);
    return this.weaponGuard;
  }

  private static func HandOverReason(player: ref<PlayerPuppet>, board: ref<IBlackboard>, states: ref<PlayerStateMachineDef>, movement: Int32, situation: NaturalSituation) -> NaturalHandOver {
    if board.GetInt(states.Vitals) != EnumInt(gamePSMVitals.Alive) {
      return NaturalHandOver.NotAlive;
    }
    if situation.inVehicle {
      return NaturalHandOver.Vehicle;
    }
    if EntityID.IsDefined(board.GetEntityID(states.EntityIDVehicleRemoteControlled)) {
      return NaturalHandOver.RemoteVehicle;
    }
    if board.GetBool(states.IsControllingDevice) || board.GetBool(states.IsControllingCamera) {
      return NaturalHandOver.ControllingDevice;
    }
    if board.GetBool(states.IsUIZoomDevice) {
      return NaturalHandOver.ZoomDevice;
    }
    if board.GetBool(states.IsInMinigame) {
      return NaturalHandOver.Minigame;
    }
    if board.GetBool(states.IsForceOpeningDoor) {
      return NaturalHandOver.ForcingDoor;
    }
    if player.GetInspectionComponent().GetIsPlayerInspecting() {
      return NaturalHandOver.InspectingItem;
    }
    if board.GetInt(states.HighLevel) == EnumInt(gamePSMHighLevel.Swimming) || board.GetInt(states.Swimming) > 0 {
      return NaturalHandOver.Swimming;
    }
    if board.GetInt(states.Takedown) > 0 {
      return NaturalHandOver.Takedown;
    }
    if board.GetInt(states.Consumable) != 0 {
      return NaturalHandOver.Consuming;
    }
    if NaturalSituationReader.OnLadder(movement) {
      return NaturalHandOver.Ladder;
    }
    if NaturalSituationReader.KnockedDown(movement) || board.GetInt(states.Landing) > 1 || StatusEffectSystem.ObjectHasStatusEffectOfType(player, gamedataStatusEffectType.VehicleKnockdown) {
      return NaturalHandOver.KnockedDown;
    }
    if situation.thirdPersonReported {
      return NaturalHandOver.ThirdPerson;
    }
    if situation.outsideHead {
      return NaturalHandOver.CameraOutsideHead;
    }
    return NaturalHandOver.None;
  }

  private static func BodyViewOffReason(situation: NaturalSituation, config: ref<NaturalFirstPersonConfig>) -> NaturalHandOver {
    if situation.crouched && !config.bodyViewCrouching {
      return NaturalHandOver.Crouching;
    }
    if situation.sprinting && !config.bodyViewSprinting {
      return NaturalHandOver.Sprinting;
    }
    if situation.inAir && !config.bodyViewInAir {
      return NaturalHandOver.InAir;
    }
    if situation.scanning && !config.bodyViewScanner {
      return NaturalHandOver.Scanner;
    }
    if situation.inCombat && !config.bodyViewInCombat {
      return NaturalHandOver.InCombat;
    }
    if situation.inCover && !config.bodyViewInCover {
      return NaturalHandOver.InCover;
    }
    if situation.carryingBody && !config.bodyViewCarryingBody {
      return NaturalHandOver.CarryingBody;
    }
    if situation.inWorkspot && !config.bodyViewInWorkspot {
      return NaturalHandOver.Workspot;
    }
    if situation.inScene && !config.bodyViewInScene {
      return NaturalHandOver.Scene;
    }
    return NaturalHandOver.None;
  }

  private func Bind(player: ref<PlayerPuppet>) -> Void {
    let game = player.GetGame();
    this.player = player;
    this.states = GetAllBlackboardDefs().PlayerStateMachine;
    this.board = GameInstance.GetBlackboardSystem(game).GetLocalInstanced(player.GetEntityID(), this.states);
    this.workspots = GameInstance.GetWorkspotSystem(game);
    this.cameras = GameInstance.GetCameraSystem(game);
    this.eyes = player.GetFPPCameraComponent();
    this.thirdPerson = NaturalThirdPersonApi.Create(game);
  }

  private func CameraDistance() -> Float {
    let active: Transform;
    if !IsDefined(this.eyes) || !this.cameras.GetActiveCameraWorldTransform(active) {
      return -1.0;
    }
    return Vector4.Distance(Transform.GetPosition(active), Matrix.GetTranslation(this.eyes.GetLocalToWorld()));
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
public class NaturalThirdPersonApi {
  private let api: wref<ITPApi>;

  public static func Create(game: GameInstance) -> ref<NaturalThirdPersonApi> {
    let wrapper = new NaturalThirdPersonApi();
    wrapper.api = ITPApi.Get(game);
    return wrapper;
  }

  public func Perspective() -> NaturalPerspective {
    if !IsDefined(this.api) || !this.api.IsReady() {
      return NaturalPerspective.NotReady;
    }
    switch this.api.PerspectiveMode() {
      case 1:
        return NaturalPerspective.ThirdPerson;
      case 2:
        return NaturalPerspective.Transition;
      default:
        return NaturalPerspective.FirstPerson;
    }
  }
}

@if(!ModuleExists("ImmersiveThirdPerson"))
public class NaturalThirdPersonApi {
  public static func Create(game: GameInstance) -> ref<NaturalThirdPersonApi> = new NaturalThirdPersonApi();

  public func Perspective() -> NaturalPerspective = NaturalPerspective.Unknown;
}
