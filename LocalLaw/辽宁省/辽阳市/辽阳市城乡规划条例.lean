import Std

/- 《辽阳市城乡规划条例》
辽阳市人民代表大会常务委员会 · 索引公布日 2016-11-22，施行日 2016-11-22
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市城乡规划条例»

/- 原文
第四十二条　有下列情形之一的，建设单位（个人）应当在限定时限内自行拆除临时建设工程并清理现场：
(1) 临时建设工程使用期限届满；
(2) 建设临时工程的事由消失；
(3) 因城乡规划管理、建设或者公共利益需要，城乡规划主管部门作出提前拆除的决定。
-/

/- 临时建设工程自行拆除和清理。使用期届满、建设事由消失或主管部门因法定需要决定提前拆除，任一情形触发义务 -/
def temporaryRemovalAndCleanupRequired
    (expired reasonEnded statutoryNeed authorityOrderedEarlyRemoval : Bool) : Bool :=
  expired || reasonEnded || (statutoryNeed && authorityOrderedEarlyRemoval)

theorem earlyRemovalDecisionTriggersDuty
    (expired reasonEnded : Bool) :
    temporaryRemovalAndCleanupRequired expired reasonEnded true true = true := by
  cases expired <;> cases reasonEnded <;> decide

example : temporaryRemovalAndCleanupRequired false false true true = true := by decide
example : temporaryRemovalAndCleanupRequired false false true false = false := by decide

/- 原文
第四十九条　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业以及农村村民住宅建设的，建设单位（个人）应当按照《辽宁省实施\<中华人民共和国城乡规划法\>办法》的相关规定，申请办理乡村建设规划许可证。
-/

/- 乡村建设规划许可申请。在乡、村庄规划区内进行列举的建设须按照相关规定申请乡村建设规划许可证 -/
inductive RuralProject where
  | townshipEnterprise | publicFacility | publicWelfare | villagerDwelling | other

def ruralPlanningPermitRequired (inTownshipOrVillagePlanningArea : Bool)
    (project : RuralProject) : Bool :=
  inTownshipOrVillagePlanningArea && match project with
  | .townshipEnterprise | .publicFacility | .publicWelfare | .villagerDwelling => true
  | .other => false

theorem ruralDwellingDependsOnPlanningArea (inArea : Bool) :
    ruralPlanningPermitRequired inArea .villagerDwelling = inArea := by
  cases inArea <;> decide

example : ruralPlanningPermitRequired true .publicWelfare = true := by decide
example : ruralPlanningPermitRequired false .townshipEnterprise = false := by decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市城乡规划条例»
