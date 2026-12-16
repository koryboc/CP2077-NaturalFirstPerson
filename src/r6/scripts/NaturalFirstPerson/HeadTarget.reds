module NaturalFirstPerson

@addField(PlayerPuppet)
public let nfpHeadTarget: Bool;

@addField(AIGenericLookatTask)
private let nfpTargetPlayer: wref<PlayerPuppet>;

@addMethod(AIGenericLookatTask)
protected final func NfpSetTargetPlayer(target: wref<Entity>) -> Void {
  this.nfpTargetPlayer = target as PlayerPuppet;
}

@wrapMethod(AIGenericEntityLookatTask)
protected func ShouldLookatBeActive(context: ScriptExecutionContext) -> Bool {
  let active = wrappedMethod(context);
  this.NfpSetTargetPlayer(active ? this.m_lookatTarget : null);
  return active;
}

@wrapMethod(AIGenericAdvancedLookatTask)
protected func ShouldLookatBeActive(context: ScriptExecutionContext) -> Bool {
  let active = wrappedMethod(context);
  this.NfpSetTargetPlayer(active ? this.m_lookatTarget : null);
  return active;
}

@wrapMethod(AIGenericLookatTask)
protected func GetLookAtSlotName() -> CName {
  let slotName = wrappedMethod();
  if IsDefined(this.nfpTargetPlayer) && this.nfpTargetPlayer.nfpHeadTarget && Equals(slotName, n"Chest") {
    return n"Head";
  }
  return slotName;
}
