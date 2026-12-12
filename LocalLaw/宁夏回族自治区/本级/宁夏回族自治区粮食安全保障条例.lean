import Std

/- 《宁夏回族自治区粮食安全保障条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-11-21，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区粮食安全保障条例»

/- 原文
第二十二条　自治区人民政府应当建立粮食风险基金，主要用于支持粮食储备、维护粮食流通秩序、稳定粮食市场等。
设区的市、县（市、区）人民政府可以根据实际建立粮食风险基金。
-/

/- 自治区、设区的市和县级政府建立粮食风险基金。自治区政府应当建立基金，设区的市和县级政府可以根据实际建立。 -/
inductive Article22GovernmentLevel where
  | region
  | cityWithDistricts
  | county

def Article22MayEstablish
    (level : Article22GovernmentLevel) (localCircumstancesSupport : Bool) : Bool :=
  match level with
  | .region => true
  | .cityWithDistricts | .county => localCircumstancesSupport

def Article22MustEstablish (level : Article22GovernmentLevel) : Bool :=
  match level with
  | .region => true
  | .cityWithDistricts | .county => false

theorem article22_region_must_establish (localCircumstancesSupport : Bool) :
    Article22MustEstablish .region = true ∧
      Article22MayEstablish .region localCircumstancesSupport = true :=
  ⟨rfl, rfl⟩

example : Article22MayEstablish .cityWithDistricts true = true := rfl

example : Article22MustEstablish .cityWithDistricts = false := rfl

/- 原文
第二十四条　县级以上人民政府农业农村、粮食和储备、市场监督管理等有关部门应当加强粮食质量检验能力建设，依法开展粮食生产、储备、流通、加工等环节的粮食质量安全监督管理工作，完善保障粮食质量安全的相关风险监测、检验和追溯等制度。
开展保障粮食质量安全风险监测、检验等检查活动所需的必要合理费用，应当列入本级财政预算。
-/

/- 保障粮食质量安全的检查费用预算。费用来自保障粮食质量安全的检查活动，并且必要、合理时，应列入本级财政预算。 -/
def Article24BudgetRequired
    (forGrainQualitySafetyCheck necessary reasonable : Bool) : Prop :=
  forGrainQualitySafetyCheck = true ∧ necessary = true ∧ reasonable = true

theorem article24_qualifying_cost_budgeted {c n r : Bool}
    (hCheck : c = true) (hNecessary : n = true) (hReasonable : r = true) :
    Article24BudgetRequired c n r :=
  ⟨hCheck, hNecessary, hReasonable⟩

example : Article24BudgetRequired true true true := by
  unfold Article24BudgetRequired
  decide

example : ¬ Article24BudgetRequired true true false := by
  unfold Article24BudgetRequired
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区粮食安全保障条例»
