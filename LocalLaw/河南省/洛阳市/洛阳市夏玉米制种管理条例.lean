import Std

/- 《洛阳市夏玉米制种管理条例》
洛阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161284b17f709ee
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市夏玉米制种管理条例»

/- 原文
第五条　市、县（市、区）人民政府对符合下列条件之一的，给予表彰和奖励：\
（一）年制种面积达一万亩以上的；\
（二）选育的新品种通过审定的；\
（三）新品种前三年内任何一年制种面积达三千亩以上的。
-/

/- 表彰和奖励条件。年制种面积达到一万亩、新品种通过审定，或新品种前三年任一年制种面积达到三千亩，三项符合其一即可。 -/
def awardEligible (annualArea : Nat) (approved : Bool)
    (firstYear secondYear thirdYear : Nat) : Prop :=
  10000 ≤ annualArea ∨ approved = true ∨
    3000 ≤ firstYear ∨ 3000 ≤ secondYear ∨ 3000 ≤ thirdYear

theorem award_iff_total_area_when_other_criteria_fail
    (annualArea firstYear secondYear thirdYear : Nat)
    (h₁ : firstYear < 3000) (h₂ : secondYear < 3000)
    (h₃ : thirdYear < 3000) :
    awardEligible annualArea false firstYear secondYear thirdYear ↔
      10000 ≤ annualArea := by
  simp [awardEligible, Nat.not_le_of_gt h₁, Nat.not_le_of_gt h₂, Nat.not_le_of_gt h₃]

example : awardEligible 9999 false 2999 3000 2999 := by
  unfold awardEligible
  decide
example : ¬ awardEligible 9999 false 2999 2999 2999 := by
  unfold awardEligible
  decide

/- 原文
第十二条　在种子生产隔离区内不得种植其它品种的玉米。\
因限制农户或经济组织在种子生产隔离区内种植其他品种的玉米而给其造成损失的，种子生产者应当予以补偿。
-/

/- 隔离区限制种植造成损失的补偿。对农户或经济组织在种子生产隔离区内种植其他品种玉米的限制，如因此造成损失，种子生产者负补偿义务。 -/
def compensationRequired
    (isFarmerOrEconomicOrganization restrictsOtherCornInIsolationZone
      lossCausedByRestriction : Bool) : Prop :=
  isFarmerOrEconomicOrganization = true ∧
    restrictsOtherCornInIsolationZone = true ∧ lossCausedByRestriction = true

theorem no_compensation_without_caused_loss (eligible restricted : Bool) :
    ¬ compensationRequired eligible restricted false := by
  simp [compensationRequired]

example : compensationRequired true true true := by
  unfold compensationRequired
  decide
example : ¬ compensationRequired true false true := by
  unfold compensationRequired
  decide

end LocalLaw.«河南省».«洛阳市».«洛阳市夏玉米制种管理条例»


/- 《洛阳市夏玉米制种管理条例》
洛阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161284b17f709ee
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市夏玉米制种管理条例».Extra8

/- 原文
第八条　育种者应对自交系进行防杂保纯，保证自交系纯度达到国家规定质量标准。
-/

/- 质量义务。育种者须保障自交系纯度达到国家质量标准。 -/
def breederQualityDuty8 (breeder certifiedInbredLine meetsNationalPurityStandard : Bool) : Bool := breeder && certifiedInbredLine && meetsNationalPurityStandard
theorem breederQualityDuty8Positive : breederQualityDuty8 true true true = true := rfl
example : breederQualityDuty8 true true true = true := rfl
example : breederQualityDuty8 true true false = false := rfl

/- 原文
第九条　使用取得新品种权的自交系用于制种的，应征得新品种权所有人的同意。
-/

/- 全文。使用获新品种权自交系制种须获权利人同意。 -/
def plantVarietyRights9 (inbredLineUsedForSeed varietyRightGranted holderConsent : Bool) : Bool := inbredLineUsedForSeed && varietyRightGranted && holderConsent
theorem plantVarietyRights9Positive : plantVarietyRights9 true true true = true := rfl
example : plantVarietyRights9 true true true = true := rfl
example : plantVarietyRights9 true true false = false := rfl

/- 原文
第十四条　种子生产基地应具备下列条件：\
（一）符合国家《农作物种子生产技术操作规程（一）》中规定的玉米制种安全隔离条件；\
（二）制种田集中连片，有相应的排灌条件；\
（三）每一百亩配备一名生产技术员。
-/

/- 场地和人员合规。基地应满足国家隔离条件、田块连片排灌，并每百亩配一名技术员。 -/
def seedBaseCompliance14 (nationalIsolation contiguous irrigationDrainage : Bool)
    (areaMu staff : Nat) : Bool :=
  nationalIsolation && contiguous && irrigationDrainage && decide (areaMu ≤ 100 * staff)
theorem seedBaseStaffing14 : seedBaseCompliance14 true true true 200 2 = true := by decide
example : seedBaseCompliance14 true true true 100 1 = true := by decide
example : seedBaseCompliance14 true true true 101 1 = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市夏玉米制种管理条例».Extra8


/- 《洛阳市夏玉米制种管理条例》
洛阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161284b17f709ee
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市夏玉米制种管理条例».Extra7

/- 原文
第七条　夏玉米制种应按照育种者种子、原原种、原种、杂交种的四级程序生产种子。
-/

/- 第七条四级名称与次序。仅比对档案所列的四个级别名称、数量及先后。实际种子分类与生产事实须另核。 -/
def gradeSchedule : List String := ["育种者种子", "原原种", "原种", "杂交种"]

def matchesSchedule (record : List String) : Bool :=
  decide (record = gradeSchedule)

theorem fourNamedGrades (record : List String) (h : matchesSchedule record = true) :
    record.length = 4 := by
  have eq : record = gradeSchedule := of_decide_eq_true h
  rw [eq]
  rfl

example : matchesSchedule ["育种者种子", "原原种", "原种", "杂交种"] = true := by decide
example : matchesSchedule ["育种者种子", "原种", "原原种", "杂交种"] = false := by decide
example : matchesSchedule ["育种者种子", "原种", "杂交种"] = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市夏玉米制种管理条例».Extra7
