import Std

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-03-25，施行日 2022-06-15
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区关键信息基础设施安全保护条例»

/- 原文
第七条　关键信息基础设施涉及的重要行业和领域的主管部门、监督管理部门（以下简称保护工作部门）指导和监督本行业、本领域关键信息基础设施安全保护工作。
-/

/- 保护工作部门的行政职责范围。重要行业和领域的主管部门、监督管理部门对本行业、本领域承担指导和监督职责。 -/
def sectorGuidanceAndOversightAssigned
    (isCompetentDepartment isSupervisoryDepartment inOwnSector : Bool) : Bool :=
  (isCompetentDepartment || isSupervisoryDepartment) && inOwnSector

theorem outsideSectorHasNoAssignedDuty (competent supervisory : Bool) :
    sectorGuidanceAndOversightAssigned competent supervisory false = false := by
  cases competent <;> cases supervisory <;> rfl

example : sectorGuidanceAndOversightAssigned false true true = true := rfl
example : sectorGuidanceAndOversightAssigned false false true = false := rfl

/- 原文
第二十条　各级人民政府及有关部门应当组织开展经常性的关键信息基础设施安全保护法治宣传教育，增强全社会的法治意识和网络安全意识。
-/

/- 法治宣传教育的组织主体和频次。各级人民政府和有关部门应当组织经常性的法治宣传教育。 -/
def meetsEducationOrganizationDuty
    (isGovernment isRelevantDepartment organizedEducation recurring : Bool) : Bool :=
  !(isGovernment || isRelevantDepartment) || (organizedEducation && recurring)

theorem oneOffEducationFailsRecurrence (relevant : Bool) :
    meetsEducationOrganizationDuty true relevant true false = false := by
  rfl

example : meetsEducationOrganizationDuty false true true true = true := rfl
example : meetsEducationOrganizationDuty false true false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区关键信息基础设施安全保护条例»
