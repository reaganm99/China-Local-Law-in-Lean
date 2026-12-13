import Std

/- 《阳泉市非物质文化遗产条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市非物质文化遗产条例»

/- 原文
第四条　非物质文化遗产保护工作应当坚持中国共产党的领导，坚持政府主导、部门负责、社会参与的原则，贯彻保护为主、抢救第一、合理利用、传承发展的方针。
-/

/- 非物质文化遗产保护的组织原则。保护工作由政府主导、部门负责并有社会参与。 -/
def organizationPrinciples (governmentLeads departmentsResponsible socialParticipation : Bool) : Bool :=
  governmentLeads && departmentsResponsible && socialParticipation

theorem organization_requires_department_responsibility (governmentLeads socialParticipation : Bool) :
    organizationPrinciples governmentLeads false socialParticipation = false := by
  cases governmentLeads <;> cases socialParticipation <;> decide

example : organizationPrinciples true true true = true := by decide
example : organizationPrinciples true true false = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市非物质文化遗产条例»
