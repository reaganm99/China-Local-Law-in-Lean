import Std

/- 《太原市拥军优属规定》
太原市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-08-09
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
-/

namespace LocalLaw.«山西省».«太原市».«太原市拥军优属规定»

/- 原文
第三条　本规定所称优抚对象，是指现役军人、残疾军人、复员退伍军人、革命烈士家属、因公牺牲军人家属、病故军人家属、现役军人家属。
本规定所称家属，是指军人的父母、配偶、子女和依靠军人生活的18周岁以下的弟妹，以及军人自幼曾依靠其抚养长大现在又必须依靠军人生活的其他亲属。
-/

/- 军人家属定义。父母、配偶、子女直接纳入，弟妹须未满十八周岁且依靠军人生活，其他亲属须曾抚养军人且现在必须依靠军人生活。 -/
inductive ServiceRelative where
  | parent | spouse | child | youngerSibling | otherRelative | unrelated

def isServiceFamily (relation : ServiceRelative) (age : Nat)
    (dependent raisedFromChildhood necessarilyDependent : Bool) : Bool :=
  match relation with
  | .parent | .spouse | .child => true
  | .youngerSibling => decide (age < 18) && dependent
  | .otherRelative => raisedFromChildhood && necessarilyDependent
  | .unrelated => false

theorem eighteenFailsSiblingCondition :
    isServiceFamily .youngerSibling 18 true false false = false := by decide

example : isServiceFamily .youngerSibling 17 true false false = true := by decide
example : isServiceFamily .otherRelative 60 true true false = false := by decide

/- 原文
第十三条　现役军人、残疾军人持证乘坐市内公共汽车、电车和轨道交通工具免费；持证游览公园、动物园、旅游景点，参观纪念馆、博物馆免购门票。
公共汽车、电车内，游览、参观场所和公共停车场的收费处，应当设置军人或者军车免费标志。
-/

/- 公共交通和场所门票减免。持证现役军人和残疾军人乘坐列举的市内公共交通免费，游览参观列举场所免购门票。 -/
inductive FeeWaiverPerson where
  | activeService | disabledService | other
  deriving DecidableEq

inductive FeeWaiverService where
  | cityBus | cityTrolley | cityRail | park | zoo | attraction | memorial | museum | other
  deriving DecidableEq

def feeWaived (person : FeeWaiverPerson) (holdsCertificate : Bool)
    (service : FeeWaiverService) : Bool :=
  (person != .other) && holdsCertificate && (service != .other)

theorem certifiedDisabledServiceMemberMuseumAdmission :
    feeWaived .disabledService true .museum = true := by decide

example : feeWaived .activeService true .cityRail = true := by decide
example : feeWaived .activeService false .cityBus = false := by decide
example : feeWaived .other true .park = false := by decide

/- 原文
第十六条　义务兵荣获三等功以上奖励的，由其家属户籍所在地优待金发放单位给其家属发放奖励金。
-/

/- 向义务兵家属发放奖励金。义务兵荣获三等功或更高奖励时，由家属户籍所在地优待金发放单位向其家属发放奖励金。 -/
inductive MeritClass where
  | first | second | third | other
  deriving DecidableEq

def familyAwardDue (conscript : Bool) (merit : MeritClass) : Bool :=
  conscript && (merit != .other)

theorem thirdClassMeritMeetsFamilyAwardThreshold :
    familyAwardDue true .third = true := by decide

example : familyAwardDue true .first = true := by decide
example : familyAwardDue true .other = false := by decide
example : familyAwardDue false .third = false := by decide

end LocalLaw.«山西省».«太原市».«太原市拥军优属规定»
