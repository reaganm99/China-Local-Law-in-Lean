import Std

/- 《南京市养老服务条例》
南京市人民代表大会常务委员会 · 索引公布日 2020-01-16，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
-/

namespace LocalLaw.«江苏省».«南京市».«南京市养老服务条例»

/- 原文
第十条　市、区人民政府和江北新区管理机构应当对在养老服务工作中作出显著成绩的单位、家庭和个人给予表彰或者奖励。
-/

/- 表彰或奖励的适用条件。主体为市、区人民政府或江北新区管理机构且对象在养老服务工作中作出显著成绩。 -/
def recognitionDue (cityGovernment districtGovernment newAreaAdministration significantAchievement : Bool) : Bool :=
  (cityGovernment || districtGovernment || newAreaAdministration) && significantAchievement

theorem recognition_due_for_qualifying_achievement (city district newArea achievement : Bool)
    (eligible : (city || district || newArea) = true) (merit : achievement = true) :
    recognitionDue city district newArea achievement = true := by
  simp [recognitionDue, merit, eligible]

example : recognitionDue false false true true = true := by decide
example : recognitionDue true false false false = false := by decide

/- 原文
第六十二条　审计机关应当依法对政府投资举办或者接受政府补贴资金的养老服务组织财务状况以及资金使用情况进行审计监督，审计结果应当依法向社会公开。
-/

/- 养老服务组织的审计监督。政府投资举办或接受政府补贴资金的养老服务组织纳入审计，审计结果依法公开。 -/
def auditAndDisclosureRequired (eldercareOrganization governmentEstablished subsidized : Bool) : Bool :=
  eldercareOrganization && (governmentEstablished || subsidized)

theorem qualifying_organization_requires_audit_and_disclosure (organization established subsidized : Bool)
    (isOrganization : organization = true) (funding : (established || subsidized) = true) :
    auditAndDisclosureRequired organization established subsidized = true := by
  simp [auditAndDisclosureRequired, isOrganization, funding]

example : auditAndDisclosureRequired true false true = true := by decide
example : auditAndDisclosureRequired true false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市养老服务条例»
