import Std

/- 《广西壮族自治区预防和查处窃电行为条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2012-03-23
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区预防和查处窃电行为条例»

/- 原文
第四条　电力管理部门和供电企业应当建立预防和查处窃电行为的激励机制，对在预防和查处窃电行为工作中有突出贡献或者成绩显著的单位和个人，应当予以奖励。
-/

/- 有关工作的奖励条件。单位或个人在相应工作中有突出贡献或者成绩显著的，应当予以奖励。 -/
def rewardRequired (outstandingContribution significantResults : Bool) : Bool :=
  outstandingContribution || significantResults

theorem contributionTriggersReward (significantResults : Bool) :
    rewardRequired true significantResults = true := by
  cases significantResults <;> decide

example : rewardRequired false true = true := by decide
example : rewardRequired false false = false := by decide

/- 原文
第十五条　有下列情形之一的，供电企业应当在二十四小时内恢复供电：
（一）被中止供电的用户停止窃电行为并承担相应责任的；
（二）被中止供电的用户依法提供相应担保的；
（三）电力管理部门书面作出恢复供电决定的。
-/

/- 中止供电用户的恢复供电保障。停止相关行为且承担相应责任、依法提供相应担保、或电力管理部门作出书面决定，任一情形触发二十四小时内恢复供电的义务。 -/
def restorationDeadline
    (interrupted stopped acceptedResponsibility lawfulGuarantee writtenDecision : Bool) : Option Nat :=
  if interrupted && ((stopped && acceptedResponsibility) || lawfulGuarantee || writtenDecision)
  then some 24 else none

theorem writtenDecisionSetsDeadline (stopped acceptedResponsibility lawfulGuarantee : Bool) :
    restorationDeadline true stopped acceptedResponsibility lawfulGuarantee true = some 24 := by
  cases stopped <;> cases acceptedResponsibility <;> cases lawfulGuarantee <;> decide

example : restorationDeadline true false false true false = some 24 := by decide
example : restorationDeadline true true false false false = none := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区预防和查处窃电行为条例»
