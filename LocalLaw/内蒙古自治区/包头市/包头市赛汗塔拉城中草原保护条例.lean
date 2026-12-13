import Std

/- 《包头市赛汗塔拉城中草原保护条例》
包头市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市赛汗塔拉城中草原保护条例»

/- 原文
第十一条　城中草原总规划面积为712公顷，划分为核心保护区和控制保护区。
核心保护区面积为565.25公顷，控制保护区面积为146.75公顷。
-/

/- 保护区面积划分。以百分之一公顷为单位表达规划总面积及两区面积 -/
def totalPlannedArea : Nat := 71200
def coreProtectionArea : Nat := 56525
def controlledProtectionArea : Nat := 14675

def agreesWithPlannedTotal (core controlled : Nat) : Bool :=
  core + controlled == totalPlannedArea

def agreesWithZones (core controlled : Nat) : Bool :=
  core == coreProtectionArea && controlled == controlledProtectionArea &&
    agreesWithPlannedTotal core controlled

theorem protectionAreasAddUp :
    coreProtectionArea + controlledProtectionArea = totalPlannedArea := by decide

example : agreesWithPlannedTotal coreProtectionArea controlledProtectionArea = true := by decide
example : agreesWithPlannedTotal coreProtectionArea 14674 = false := by decide
example : agreesWithZones 56525 14675 = true := by decide
example : agreesWithPlannedTotal 56524 14676 = true ∧ agreesWithZones 56524 14676 = false := by decide

/- 原文
第十四条　禁止在核心保护区范围内进行任何与城中草原保护无关的建（构）筑物、游乐场所和生产经营设施等建设活动。
因城中草原保护需要进行的基础设施、养护设施建设活动，应当依法经城中草原行政主管部门会同市人民政府自然资源等相关部门严格审核，报市人民政府批准后方可进行。
-/

/- 核心保护区保护设施建设的审核和批准。因城中草原保护需要建设基础设施或养护设施的，在核心区内应经依法会同审核，并在动工前取得市政府批准 -/
def protectionConstructionProcedureMet
    (jointReviewCompleted municipalApprovalBeforeStart : Bool) : Bool :=
  jointReviewCompleted && municipalApprovalBeforeStart

theorem constructionNeedsBothSteps (reviewed approved : Bool) :
    protectionConstructionProcedureMet reviewed approved = true ↔
      reviewed = true ∧ approved = true := by
  cases reviewed <;> cases approved <;> decide

example : protectionConstructionProcedureMet true true = true := by decide
example : protectionConstructionProcedureMet true false = false := by decide
example : protectionConstructionProcedureMet false true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市赛汗塔拉城中草原保护条例»


/- 《包头市赛汗塔拉城中草原保护条例》
包头市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市赛汗塔拉城中草原保护条例».Extra47

/- 原文
第四十七条　包头市赛汗塔拉城中草原用地界线示意图（附图）附后。
-/

/- 附件识别。正式附图标识为赛汗塔拉城中草原用地界线示意图。 -/
def attachedGrasslandBoundaryDiagram47 (annexToThisOrdinance identifiesSaihanTala depictsLandUseBoundary : Bool) : Bool := annexToThisOrdinance && identifiesSaihanTala && depictsLandUseBoundary
theorem attachedGrasslandBoundaryDiagram47Positive : attachedGrasslandBoundaryDiagram47 true true true = true := rfl
example : attachedGrasslandBoundaryDiagram47 true true true = true := rfl
example : attachedGrasslandBoundaryDiagram47 true true false = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市赛汗塔拉城中草原保护条例».Extra47
