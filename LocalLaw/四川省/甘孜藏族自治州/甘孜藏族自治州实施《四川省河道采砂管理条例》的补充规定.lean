import Std

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
甘孜藏族自治州人民代表大会 · 索引公布日 2020-06-23，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
-/

namespace LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定»

/- 原文
第一条　为了规范河道采砂行为，保障河道防洪和涉河工程安全，维护河道河势稳定，保护河道生态环境，根据《中华人民共和国民族区域自治法》《中华人民共和国河道管理条例》《四川省河道采砂管理条例》《甘孜藏族自治州自治条例》等法律法规的规定，结合甘孜藏族自治州（以下简称自治州）实际，制定本补充规定。
-/

/- 立法目的。规制秩序、保障防洪和涉河工程安全、维持河势稳定及保护河道生态 -/
inductive SandMiningPurpose where
  | regulateMining | floodSafety | projectSafety | channelStability | ecology
  deriving DecidableEq

def statedMiningPurposes : List SandMiningPurpose :=
  [.regulateMining, .floodSafety, .projectSafety, .channelStability, .ecology]

theorem safetyAndStabilityAreSeparatePurposes :
    SandMiningPurpose.floodSafety ∈ statedMiningPurposes ∧
    SandMiningPurpose.projectSafety ∈ statedMiningPurposes ∧
    SandMiningPurpose.channelStability ∈ statedMiningPurposes ∧
    SandMiningPurpose.projectSafety ≠ SandMiningPurpose.channelStability := by decide

example : SandMiningPurpose.ecology ∈ statedMiningPurposes := by decide
example : statedMiningPurposes ≠ [.regulateMining] := by decide

/- 原文
第二条　在自治州行政区域内从事河道采砂及其管理活动，适用本补充规定。
本补充规定所称河道，包括天然水道、人工水道、湖泊、水库、行洪区、蓄洪区、滞洪区等。
-/

/- 地域和事项。适用于州行政区域内河道采砂及管理活动，河道定义所列类别为例示 -/
inductive SandMiningActivity where
  | extraction | administration | unrelated
  deriving DecidableEq

inductive NamedWaterBody where
  | naturalChannel | artificialChannel | lake | reservoir
  | floodConveyance | floodStorage | floodDetention
  deriving DecidableEq

def listedWaterBodies : List NamedWaterBody :=
  [.naturalChannel, .artificialChannel, .lake, .reservoir,
   .floodConveyance, .floodStorage, .floodDetention]

def supplementApplies (withinPrefecture riverActivity : Bool)
    (activity : SandMiningActivity) : Bool :=
  withinPrefecture && riverActivity && decide (activity ≠ .unrelated)

theorem managementInAutonomousPrefectureCovered :
    supplementApplies true true .administration = true := by decide

example : supplementApplies false true .administration = false := by decide
example : supplementApplies true false .extraction = false := by decide
example : NamedWaterBody.floodDetention ∈ listedWaterBodies := by decide

/- 原文
第二十一条　自治州、县（市）人民政府水行政主管部门履行河道采砂管理工作职责所需经费，由同级地方财政通过一般公共预算安排予以保障。
-/

/- 经费保障。自治州或者县（市）水行政主管部门履行河道采砂管理职责的经费由同级地方财政通过一般公共预算安排 -/
inductive WaterAuthorityLevel where
  | prefecture | countyOrCity
  deriving DecidableEq

inductive SandMiningBudget where
  | generalPublic | other
  deriving DecidableEq

def hasRequiredFundingRoute
    (authority treasury : WaterAuthorityLevel) (budget : SandMiningBudget) : Bool :=
  decide (authority = treasury ∧ budget = .generalPublic)

theorem eachWaterAuthorityUsesItsOwnLevelBudget (level : WaterAuthorityLevel) :
    hasRequiredFundingRoute level level .generalPublic = true := by
  cases level <;> decide

example : hasRequiredFundingRoute .countyOrCity .prefecture .generalPublic = false := by decide
example : hasRequiredFundingRoute .prefecture .prefecture .other = false := by decide

/- 原文
第二十二条　河道采砂监督管理部门及其工作人员不履行河道采砂监管职责，造成生态环境损害的，按照有关规定追究责任。
-/

/- 监管失职责任。监督管理部门或其工作人员不履行监管职责并造成生态环境损害，按有关规定追责 -/
inductive SandMiningActor where
  | supervisoryDepartment | supervisoryStaff | other
  deriving DecidableEq

def triggersSandMiningAccountability (actor : SandMiningActor)
    (failedDuty causedEcologicalDamage : Bool) : Bool :=
  decide (actor ≠ .other) && failedDuty && causedEcologicalDamage

theorem supervisoryFailureCausingEcologicalDamageTriggersAccountability :
    triggersSandMiningAccountability .supervisoryDepartment true true = true ∧
    triggersSandMiningAccountability .supervisoryStaff true true = true := by decide

example : triggersSandMiningAccountability .supervisoryStaff true false = false := by decide
example : triggersSandMiningAccountability .other true true = false := by decide

/- 原文
第二十八条　本补充规定自2020年9月1日起施行。
-/

/- 施行起点。2020年9月1日起施行 -/
def reachedSandMiningCommencement (year month day : Nat) : Bool :=
  decide (2020 < year ∨
    year = 2020 ∧ (9 < month ∨ month = 9 ∧ 1 ≤ day))

theorem sandMiningSupplementCommencementBoundary :
    reachedSandMiningCommencement 2020 9 1 = true ∧
    reachedSandMiningCommencement 2020 8 31 = false := by decide

example : reachedSandMiningCommencement 2020 9 1 = true := by decide
example : reachedSandMiningCommencement 2020 8 31 = false := by decide

end LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定»
