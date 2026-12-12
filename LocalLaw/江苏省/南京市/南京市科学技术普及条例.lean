import Std

/- 《南京市科学技术普及条例》
南京市人民代表大会常务委员会 · 索引公布日 2009-05-20
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
-/

namespace LocalLaw.«江苏省».«南京市».«南京市科学技术普及条例»

/- 原文
第十七条　科学研究和技术开发机构、高等院校应当将科普工作纳入工作计划，发挥科学技术工作者和教师在科普工作中的作用，组织、支持和鼓励其结合本职工作举办科普讲座，提供科普咨询，进行科普宣传。
科学研究和技术开发机构、高等院校的实验室、陈列室和其他具有科普功能的设施，应当创造条件向公众开放。
-/

/- 科研、技术开发机构和高校的设施开放。规定主体的实验室、陈列室以及其他有科普功能的设施应当创造条件向公众开放。 -/
inductive OutreachFacility
  | laboratory
  | gallery
  | other

def facilityOpeningApplies (coveredInstitution : Bool) (facility : OutreachFacility)
    (hasPopularizationFunction : Bool) : Prop :=
  coveredInstitution = true ∧
    (match facility with
    | .laboratory | .gallery => True
    | .other => hasPopularizationFunction = true)

theorem other_facility_requires_popularization_function {institution functionPresent : Bool}
    (h : facilityOpeningApplies institution .other functionPresent) :
    functionPresent = true :=
  h.2

example : facilityOpeningApplies true .other true := by unfold facilityOpeningApplies; decide
example : ¬ facilityOpeningApplies true .other false := by unfold facilityOpeningApplies; decide

/- 原文
第三十三条　科普经费、科普基金、单位或者个人捐赠用于科普事业的财产，必须用于科普事业，任何单位和个人不得截留、挪用。
-/

/- 科普经费、基金及定向捐赠财产。三类受约束资产应当用于科普事业，任何单位和个人不得截留或挪用。 -/
def outreachAssetCompliance (publicFunding outreachFund designatedDonation usedForOutreach
    withheld diverted : Bool) : Prop :=
  (publicFunding = true ∨ outreachFund = true ∨ designatedDonation = true) →
    usedForOutreach = true ∧ withheld = false ∧ diverted = false

theorem designated_donation_requires_no_withholding_or_diversion
    {funding fund use withheld diverted : Bool}
    (h : outreachAssetCompliance funding fund true use withheld diverted) :
    withheld = false ∧ diverted = false :=
  (h (Or.inr (Or.inr rfl))).2

example : outreachAssetCompliance false false true true false false := by
  unfold outreachAssetCompliance
  decide
example : ¬ outreachAssetCompliance false false true true true false := by
  unfold outreachAssetCompliance
  decide

end LocalLaw.«江苏省».«南京市».«南京市科学技术普及条例»
