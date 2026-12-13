import Std

/- 《太原市促进文化产业发展条例》
太原市人民代表大会常务委员会 · 施行日 2009-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
-/

namespace LocalLaw.«山西省».«太原市».«太原市促进文化产业发展条例»

/- 原文
第二条　凡在本市行政区域内从事文化产业经营和管理活动，均应遵守本条例。
-/

/- 适用范围。在太原市行政区域内从事文化产业经营或管理活动的，应遵守本条例 -/
def regulationApplies (inCity culturalOperation culturalManagement : Bool) : Bool :=
  inCity && (culturalOperation || culturalManagement)

theorem localOperationOrManagementCovered (operation management : Bool)
    (activity : operation = true ∨ management = true) :
    regulationApplies true operation management = true := by
  rcases activity with h | h
  · simp [regulationApplies, h]
  · simp [regulationApplies, h]

example : regulationApplies true false true = true := by decide
example : regulationApplies false true true = false := by decide

/- 原文
第三十六条　推进利用高新技术成果发展文化产业。
被认定为高新技术文化企业的，除享受文化企业的优惠待遇外，同时享受高新技术企业的相应待遇。
-/

/- 第二款。被认定为高新技术文化企业的，同时享受文化企业优惠待遇和高新技术企业相应待遇 -/
inductive EnterpriseTreatment where
  | culturalPreference
  | highTechTreatment
  deriving DecidableEq

def treatmentsUnderArticle36 (recognized : Bool) : List EnterpriseTreatment :=
  if recognized then [.culturalPreference, .highTechTreatment] else []

theorem recognizedEnterpriseReceivesBothTreatments (recognized : Bool)
    (h : recognized = true) :
    EnterpriseTreatment.culturalPreference ∈ treatmentsUnderArticle36 recognized ∧
    EnterpriseTreatment.highTechTreatment ∈ treatmentsUnderArticle36 recognized := by
  subst recognized
  decide

example : EnterpriseTreatment.highTechTreatment ∈ treatmentsUnderArticle36 true := by decide
example : EnterpriseTreatment.highTechTreatment ∉ treatmentsUnderArticle36 false := by decide

end LocalLaw.«山西省».«太原市».«太原市促进文化产业发展条例»
