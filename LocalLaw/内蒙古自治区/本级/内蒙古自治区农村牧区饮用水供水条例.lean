import Std

/- 《内蒙古自治区农村牧区饮用水供水条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-09-19，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农村牧区饮用水供水条例»

/- 原文
第二十三条　农村牧区饮用水供水工程应当依法明晰产权，按产权归属落实管护责任。推动建立政府主导、县域统管、公司运营管护机制。
-/

/- 农村牧区饮用水供水工程的产权和管护责任。依法明晰产权，按产权归属落实管护责任。 -/
def ownershipMaintenanceCompliant (lawfullyClarified responsibilityFollowsOwnership : Bool) : Bool :=
  lawfullyClarified && responsibilityFollowsOwnership

theorem ownership_clarity_alone_insufficient :
    ownershipMaintenanceCompliant true false = false := by decide

example : ownershipMaintenanceCompliant true true = true := by decide
example : ownershipMaintenanceCompliant false true = false := by decide

/- 原文
第二十六条　农村牧区饮用水供水工程运行发生的税收、用电等费用，有关部门应当给予优惠。
-/

/- 农村牧区饮用水供水工程运行费用。有关部门应当对工程运行发生的税收、用电等费用给予优惠。 -/
inductive OperationCharge where
  | tax
  | electricity
  | other (covered : Bool)

def operationPreferenceApplies (ruralPastoralDrinkingWaterProject incurredInOperation : Bool)
    (charge : OperationCharge) : Bool :=
  ruralPastoralDrinkingWaterProject && incurredInOperation &&
    match charge with
    | .tax | .electricity => true
    | .other covered => covered

theorem listed_charge_requires_operation (charge : OperationCharge) :
    operationPreferenceApplies true false charge = false := by
  cases charge <;> rfl

example : operationPreferenceApplies true true .electricity = true := by decide
example : operationPreferenceApplies false true .tax = false := by decide
example : operationPreferenceApplies true true (.other false) = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农村牧区饮用水供水条例»
