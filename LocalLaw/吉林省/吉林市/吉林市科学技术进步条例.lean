import Std

/- 《吉林市科学技术进步条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市科学技术进步条例»

/- 原文
第二十四条　市、县级人民政府及有关行政主管部门应当鼓励和支持科学技术研究开发机构、高等院校、企业、事业单位的实验室对社会开放，促进科学技术资源的有效利用。
-/

/- 鼓励和支持的行政主体与机构范围。将市、县级人民政府及有关行政主管部门，与条文列明的四类机构配对，判断是否落入鼓励和支持的职责范围。 -/
inductive ResourceDutyActor where
  | cityGovernment | countyGovernment | relevantDepartment | other

inductive ResourceInstitution where
  | researchAndDevelopment | higherEducation | enterprise | publicInstitution | other

def resourceSupportDuty (actor : ResourceDutyActor) (institution : ResourceInstitution) : Bool :=
  match actor, institution with
  | .other, _ | _, .other => false
  | _, _ => true

theorem localGovernmentsCoverResearchAndHigherEducation :
    resourceSupportDuty .cityGovernment .researchAndDevelopment = true ∧
    resourceSupportDuty .cityGovernment .higherEducation = true ∧
    resourceSupportDuty .countyGovernment .researchAndDevelopment = true ∧
    resourceSupportDuty .countyGovernment .higherEducation = true := by decide

example : resourceSupportDuty .relevantDepartment .publicInstitution = true := rfl
example : resourceSupportDuty .other .enterprise = false := rfl

/- 原文
第三十七条　经认定为国家级或者省级企业技术中心、工程技术（研究）中心、重点实验室的科学技术研究机构，依法享受财税等有关优惠政策。
-/

/- 研究机构的认定级别与类型。对科学技术研究机构，将国家级、省级认定与所列三类机构结合，判断是否纳入依法享受财税等有关优惠的条文范围。 -/
inductive RecognitionLevel where
  | national | provincial | other

inductive RecognizedInstitution where
  | enterpriseTechnologyCenter | engineeringTechnologyCenter | keyLaboratory | other

def recognitionPreferenceApplies
    (level : RecognitionLevel) (kind : RecognizedInstitution) : Bool :=
  match level, kind with
  | .other, _ | _, .other => false
  | _, _ => true

theorem preferenceRequiresListedRecognitionLevel (level : RecognitionLevel)
    (kind : RecognizedInstitution) (eligible : recognitionPreferenceApplies level kind = true) :
    level = .national ∨ level = .provincial := by
  cases level <;> cases kind <;> simp_all [recognitionPreferenceApplies]

example : recognitionPreferenceApplies .provincial .engineeringTechnologyCenter = true := rfl
example : recognitionPreferenceApplies .other .enterpriseTechnologyCenter = false := rfl

/- 原文
第四十一条　企业取得符合条件的技术转让所得在一个纳税年度内不超过五百万元的部分，免征企业所得税；超过五百万元的部分，减半征收企业所得税。
-/

/- 单个纳税年度内符合条件的技术转让所得。以元为单位，将适用条文的企业所得划分为免征部分和减半征收部分。 -/
def technologyTransferTaxBands (qualifying : Bool) (annualIncome : Nat) :
    Option (Nat × Nat) :=
  if qualifying then some (min annualIncome 5000000, annualIncome - 5000000) else none

theorem noHalfTaxedIncomeAtOrBelowThreshold (annualIncome : Nat)
    (withinThreshold : annualIncome ≤ 5000000) :
    technologyTransferTaxBands true annualIncome = some (annualIncome, 0) := by
  simp [technologyTransferTaxBands, Nat.min_eq_left withinThreshold,
    Nat.sub_eq_zero_of_le withinThreshold]

example : technologyTransferTaxBands true 5000000 = some (5000000, 0) := by decide
example : technologyTransferTaxBands true 5000001 = some (5000000, 1) := by decide
example : technologyTransferTaxBands false 5000000 = none := rfl

/- 原文
第四十六条　科学技术经费和科学技术奖励经费依法免税。
-/

/- 依法免税的经费类别。判断经费是否属于条文明示依法免税的科学技术经费或科学技术奖励经费。 -/
inductive ResearchFundKind where
  | scienceAndTechnology | scienceAndTechnologyAward | other

def listedStatutoryExemption (kind : ResearchFundKind) : Bool :=
  match kind with
  | .scienceAndTechnology | .scienceAndTechnologyAward => true
  | .other => false

theorem bothListedFundsHaveStatutoryExemption :
    listedStatutoryExemption .scienceAndTechnology = true ∧
    listedStatutoryExemption .scienceAndTechnologyAward = true := by decide

example : listedStatutoryExemption .scienceAndTechnologyAward = true := rfl
example : listedStatutoryExemption .other = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市科学技术进步条例»
