import Std

/- 《七台河市美丽乡村建设条例》
七台河市人民代表大会常务委员会 · 索引公布日 2023-11-02，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
-/

namespace LocalLaw.«黑龙江省».«七台河市».«七台河市美丽乡村建设条例»

/- 原文
第三十五条　国家机关及其工作人员、村民委员会及其成员、农村集体经济组织及其成员在美丽乡村建设工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 美丽乡村建设工作中的处分。列明主体在美丽乡村建设工作中有滥用职权、玩忽职守或徇私舞弊行为，且尚不构成犯罪时，依法处分直接负责的主管人员及其他直接责任人员。 -/
inductive RuralConstructionActor where
  | stateOrgan | stateOrganStaff
  | villageCommittee | villageCommitteeMember
  | ruralCollectiveEconomicOrganization | ruralCollectiveEconomicOrganizationMember
  | other

def coveredActor : RuralConstructionActor → Bool
  | .other => false
  | _ => true

inductive DirectResponsibility where
  | responsibleSupervisor | otherDirectlyResponsiblePerson | none

def isDirectlyResponsible : DirectResponsibility → Bool
  | .none => false
  | _ => true

def article35DisciplineApplies (actor : RuralConstructionActor)
    (inConstructionWork abusesPower neglectsDuty commitsFavoritism constitutesCrime : Bool)
    (responsibility : DirectResponsibility) : Bool :=
  coveredActor actor && inConstructionWork &&
    (abusesPower || neglectsDuty || commitsFavoritism) &&
    !constitutesCrime && isDirectlyResponsible responsibility

theorem crimeExcludesArticle35Discipline (actor : RuralConstructionActor)
    (inConstructionWork abusesPower neglectsDuty commitsFavoritism : Bool)
    (responsibility : DirectResponsibility) :
    article35DisciplineApplies actor inConstructionWork abusesPower neglectsDuty
      commitsFavoritism true responsibility = false := by
  simp [article35DisciplineApplies]

example : article35DisciplineApplies .villageCommitteeMember true false true false false
    .otherDirectlyResponsiblePerson = true := by decide

example : article35DisciplineApplies .villageCommitteeMember true false true false true
    .otherDirectlyResponsiblePerson = false := by decide

example : article35DisciplineApplies .stateOrgan true true false false false .none = false := by decide

end LocalLaw.«黑龙江省».«七台河市».«七台河市美丽乡村建设条例»
