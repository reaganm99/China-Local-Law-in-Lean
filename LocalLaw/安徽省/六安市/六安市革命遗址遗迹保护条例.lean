import Std

/- 《六安市革命遗址遗迹保护条例》
六安市人民代表大会常务委员会 · 索引公布日 2022-08-12，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
-/

namespace LocalLaw.«安徽省».«六安市».«六安市革命遗址遗迹保护条例»

/- 原文
第十六条　在不属于文物保护单位或者烈士纪念设施的革命遗址遗迹保护范围内进行工程建设的，工程设计方案应当经相应的文化和旅游部门同意后，依法报相关部门批准。
-/

/- 特定革命遗址遗迹保护范围内建设工程的审批顺序。工程设计方案先经相应文旅部门同意，再依法报相关部门批准 -/
def designSubmissionBlocked (inProtectedArea construction culturalRelicUnit
    martyrsFacility cultureApproval : Bool) : Bool :=
  inProtectedArea && construction && !culturalRelicUnit && !martyrsFacility && !cultureApproval

theorem cultureApprovalPrecedesSubmission (inArea construction approval : Bool)
    (areaProtected : inArea = true) (project : construction = true)
    (pending : approval = false) :
    designSubmissionBlocked inArea construction false false approval = true := by
  simp [designSubmissionBlocked, areaProtected, project, pending]

example : designSubmissionBlocked true true false false false = true := rfl
example : designSubmissionBlocked true true false true false = false := rfl

/- 原文
第十九条　不属于文物保护单位或者烈士纪念设施的革命遗址遗迹，因特殊情况进行建设活动，无法实施原址保护需要迁移的，由建设单位会同文化和旅游部门制定异地迁移保护方案，报同级人民政府批准。
-/

/- 特殊建设活动所需的异地迁移保护方案。特定革命遗址遗迹因特殊情况建设而无法原址保护并需迁移时，建设单位会同文旅部门拟定异地方案，报同级政府批准 -/
inductive RelocationStep where
  | preparePlanWithCultureAndTourism | submitForSameLevelGovernmentApproval
  deriving DecidableEq

def relicRelocationSteps (culturalRelicUnit martyrsFacility exceptionalConstruction
    originalSiteProtectionPossible relocationNeeded : Bool) : List RelocationStep :=
  if !culturalRelicUnit && !martyrsFacility && exceptionalConstruction &&
      !originalSiteProtectionPossible && relocationNeeded then
    [.preparePlanWithCultureAndTourism, .submitForSameLevelGovernmentApproval]
  else []

theorem protectedDesignationsExcludeRelocationProcedure (culturalRelicUnit martyrsFacility
    exceptionalConstruction originalSiteProtectionPossible relocationNeeded : Bool)
    (excluded : culturalRelicUnit = true ∨ martyrsFacility = true) :
    relicRelocationSteps culturalRelicUnit martyrsFacility exceptionalConstruction
      originalSiteProtectionPossible relocationNeeded = [] := by
  rcases excluded with relic | martyrs
  · simp [relicRelocationSteps, relic]
  · simp [relicRelocationSteps, martyrs]

example : relicRelocationSteps false false true false true =
    [.preparePlanWithCultureAndTourism, .submitForSameLevelGovernmentApproval] := rfl
example : relicRelocationSteps false false true true true = [] := rfl

end LocalLaw.«安徽省».«六安市».«六安市革命遗址遗迹保护条例»
