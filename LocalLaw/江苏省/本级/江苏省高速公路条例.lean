import Std

/- 《江苏省高速公路条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
-/

namespace LocalLaw.«江苏省».«本级».«江苏省高速公路条例»

/- 原文
第十二条　高速公路改建、扩建工程和高速公路互通出入口、服务区增设的建设管理应当按照新建高速公路的建设要求和管理规定实施。
高速公路经营管理单位增设、关停收费站或者变更收费站名称，应当经省人民政府批准；关停收费站以外的互通出入口、服务区或者变更服务区名称，应当经省交通运输部门批准。
-/

/- 第二款。区分高速公路经营管理单位办理收费站事项和互通出入口、服务区事项的审批机关。 -/
inductive OperatorAction where
  | addTollStation | closeTollStation | renameTollStation
  | closeOtherInterchange | closeServiceArea | renameServiceArea

inductive ApprovalAuthority where
  | provincialGovernment | provincialTransportDepartment
  deriving DecidableEq

def requiredApproval : OperatorAction → ApprovalAuthority
  | .addTollStation | .closeTollStation | .renameTollStation => .provincialGovernment
  | .closeOtherInterchange | .closeServiceArea | .renameServiceArea =>
    .provincialTransportDepartment

theorem renaming_approvals_are_distinct :
    requiredApproval .renameTollStation = .provincialGovernment ∧
    requiredApproval .renameServiceArea = .provincialTransportDepartment := by
  exact ⟨rfl, rfl⟩

example : requiredApproval .closeOtherInterchange = .provincialTransportDepartment := rfl
example : requiredApproval .closeTollStation ≠ .provincialTransportDepartment := by decide

/- 原文
第二十三条　高速公路改建、扩建，需要移动、拆除在高速公路、公路用地、建筑控制区范围内的桥梁、渡槽、管线、电缆等设施的，高速公路建设单位应当按照不低于该设施原有的技术标准予以修复，或者给予相应的经济补偿。
-/

/- 全条。高速公路改建、扩建需移动或拆除规定范围内设施时，核验建设单位的修复标准或相应经济补偿。 -/
def facilityDutyMet (reconstructionOrExpansion removalOrRelocation inCoveredArea
    repaired : Bool) (originalStandard repairedStandard : Nat)
    (correspondingCompensation : Bool) : Bool :=
  !(reconstructionOrExpansion && removalOrRelocation && inCoveredArea) ||
    (repaired && decide (originalStandard ≤ repairedStandard)) ||
    correspondingCompensation

theorem repair_required_without_compensation (repaired : Bool)
    (originalStandard repairedStandard : Nat) :
    facilityDutyMet true true true repaired originalStandard repairedStandard false = true ↔
      repaired = true ∧ originalStandard ≤ repairedStandard := by
  cases repaired <;> simp [facilityDutyMet]

example : facilityDutyMet true true true true 5 4 true = true := by decide
example : facilityDutyMet true true true true 5 4 false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省高速公路条例»
