import Std

/- 《西安市改革创新促进条例》
西安市人民代表大会常务委员会 · 索引公布日 2017-05-09，施行日 2017-05-09
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
-/

namespace LocalLaw.«陕西省».«西安市».«西安市改革创新促进条例»

/- 原文
第十条　公立非营利机构和人民团体在改革创新工作中履行下列职责；
（一）配合有关主管部门制定改革创新配套方案；
（二）组织实施与本单位工作有关的改革创新方案，并及时将实施情况反馈有关单位；
（三）参加有关主管部门组织的改革创新工作的协调机构、议事机构，并承担相关工作；
（四）研究并及时回复有关单位提出的改革创新方面的意见。
-/

/- 公立非营利机构和人民团体的改革创新职责。对配合制定方案、组织实施与及时反馈、参加协调及议事机构并承担工作、研究与及时回复分别设条件。 -/
def publicOrganizationInnovationDuties
    (cooperates implements timelyFeedback participates undertakes studies timelyReply : Bool) : Bool :=
  cooperates && implements && timelyFeedback && participates && undertakes && studies && timelyReply

theorem innovationDutiesRequireTimelyReply
    (cooperates implements timelyFeedback participates undertakes studies : Bool) :
    publicOrganizationInnovationDuties cooperates implements timelyFeedback participates
      undertakes studies false = false := by
  simp [publicOrganizationInnovationDuties]

example : publicOrganizationInnovationDuties true true true true true true true = true := by decide
example : publicOrganizationInnovationDuties true true false true true true true = false := by decide

/- 原文
第十一条　国家机关、开发区管理委员会、公立非营利机构和人民团体的主要负责人为本单位改革创新工作的直接负责人。
-/

/- 本单位改革创新工作的直接负责人。以单位是否属于条文列举的四类及人员是否为主要负责人为认定条件。 -/
inductive InnovationOrganization where
  | stateOrgan
  | developmentZoneCommittee
  | publicNonprofit
  | peoplesOrganization
  | other

def directlyResponsibleForInnovation (org : InnovationOrganization) (principal : Bool) : Bool :=
  match org with
  | .stateOrgan | .developmentZoneCommittee | .publicNonprofit | .peoplesOrganization => principal
  | .other => false

theorem innovationDirectResponsibilityRequiresPrincipal (org : InnovationOrganization) :
    directlyResponsibleForInnovation org false = false := by
  cases org <;> rfl

example : directlyResponsibleForInnovation .developmentZoneCommittee true = true := by decide
example : directlyResponsibleForInnovation .other true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市改革创新促进条例»
