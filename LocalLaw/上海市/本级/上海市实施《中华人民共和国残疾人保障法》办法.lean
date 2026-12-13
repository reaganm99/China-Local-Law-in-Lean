import Std

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
-/

namespace LocalLaw.«上海市».«上海市实施《中华人民共和国残疾人保障法》办法»

/- 原文
第三十九条　实行政府定价或者政府指导价管理的游览参观点，对持有效证件的残疾人免费开放。
实行市场调节价的游览参观点，可以参照前款规定执行。
-/

/- 政府定价或政府指导价游览参观点的免费开放义务。游览参观点适用政府定价或政府指导价且来访者是持有效证件的残疾人时，必须免费开放。市场调节价参观点可以参照执行。 -/
inductive ScenicSitePricing where
  | governmentFixed
  | governmentGuided
  | marketAdjusted
  deriving DecidableEq

def mandatoryFreeAdmission (pricing : ScenicSitePricing)
    (visitorHasDisability holdsValidCredential : Bool) : Bool :=
  ((pricing == .governmentFixed) || (pricing == .governmentGuided)) &&
    visitorHasDisability && holdsValidCredential

theorem mandatoryFreeAdmissionRequiresEligibleVisitor
    (pricing : ScenicSitePricing) (visitorHasDisability holdsValidCredential : Bool)
    (h : mandatoryFreeAdmission pricing visitorHasDisability holdsValidCredential = true) :
    visitorHasDisability = true ∧ holdsValidCredential = true := by
  cases pricing <;> cases visitorHasDisability <;> cases holdsValidCredential <;>
    simp_all [mandatoryFreeAdmission]

example : mandatoryFreeAdmission .governmentFixed true true = true := by decide
example : mandatoryFreeAdmission .governmentGuided true false = false := by decide
example : mandatoryFreeAdmission .marketAdjusted true true = false := by decide

/- 原文
第五十五条　盲人可以携带导盲犬出入公共场所或者乘坐公共交通工具。
盲人携带导盲犬出入公共场所或者乘坐公共交通工具，应当为导盲犬佩带导盲鞍、携带导盲犬使用证件，并遵守国家和本市的其他有关规定。
-/

/- 盲人携导盲犬出入公共场所或乘坐公共交通工具时的随行要求。在条文规定的两个场景中，须为导盲犬佩带导盲鞍、携带导盲犬使用证件并遵守国家和本市其他有关规定。 -/
def meetsGuideDogTravelRequirements
    (harnessWorn carriesUsageCredential observesOtherApplicableRules : Bool) : Bool :=
  harnessWorn && carriesUsageCredential && observesOtherApplicableRules

theorem guideDogComplianceRequiresHarnessAndCredential
    (harnessWorn carriesUsageCredential observesOtherApplicableRules : Bool)
    (h : meetsGuideDogTravelRequirements harnessWorn carriesUsageCredential
      observesOtherApplicableRules = true) :
    harnessWorn = true ∧ carriesUsageCredential = true := by
  cases harnessWorn <;> cases carriesUsageCredential <;>
    simp_all [meetsGuideDogTravelRequirements]

example : meetsGuideDogTravelRequirements true true true = true := by decide
example : meetsGuideDogTravelRequirements true false true = false := by decide
example : meetsGuideDogTravelRequirements true true false = false := by decide

end LocalLaw.«上海市».«上海市实施《中华人民共和国残疾人保障法》办法»


/- 《上海市实施《中华人民共和国残疾人保障法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
-/

namespace LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国残疾人保障法》办法».Extra59

/- 原文
第五十九条　残疾军人除享受国家给予的特别保障外，同时享受社会残疾人的相关待遇。
-/

/- 全文。残疾军人同时享受国家特别保障及社会残疾待遇。 -/
def disabledVeteranBenefits59 (disabledServiceMember specialNationalProtection generalDisabilityBenefit : Bool) : Bool := disabledServiceMember && specialNationalProtection && generalDisabilityBenefit
theorem disabledVeteranBenefits59Positive : disabledVeteranBenefits59 true true true = true := rfl
example : disabledVeteranBenefits59 true true true = true := rfl
example : disabledVeteranBenefits59 true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国残疾人保障法》办法».Extra59
