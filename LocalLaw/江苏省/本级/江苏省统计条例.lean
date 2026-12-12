import Std

/- 《江苏省统计条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-09-30，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
-/

namespace LocalLaw.«江苏省».«本级».«江苏省统计条例»

/- 原文
第二十条　接受委托实施政府统计调查活动的民间统计调查组织，主管统计业务的负责人应当具有与统计专业相关的中级以上职称。
-/

/- 受委托组织的负责人职称。受委托实施政府统计调查时，主管统计业务负责人须具有统计专业相关的中级以上职称 -/
def meetsQualificationRule (commissioned relevantTitle intermediateOrHigher : Bool) : Bool :=
  !commissioned || (relevantTitle && intermediateOrHigher)

theorem commissionedOrganizationQualification (relevantTitle intermediateOrHigher : Bool) :
    meetsQualificationRule true relevantTitle intermediateOrHigher =
      (relevantTitle && intermediateOrHigher) := rfl

example : meetsQualificationRule true true true = true := by decide
example : meetsQualificationRule true false true = false := by decide
example : meetsQualificationRule true true false = false := by decide

/- 原文
第四十六条　违反本条例第二十二条规定，应当公布统计资料而未公布，或者公布统计资料不符合规定要求的，对负有责任的领导人员和直接责任人员由任免机关或者监察机关依法给予处分。
-/

/- 公布统计资料违规的处分。应公布而未公布或公布不合规的，依法处分负有责任的领导人员和直接责任人员 -/
def subjectToDisclosureDiscipline
    (required published meetsRequirements responsibleLeader directlyResponsible : Bool) : Bool :=
  ((required && !published) || (published && !meetsRequirements)) &&
    (responsibleLeader || directlyResponsible)

theorem disclosureDisciplineRequiresViolationAndRole
    (required published meetsRequirements responsibleLeader directlyResponsible : Bool)
    (discipline : subjectToDisclosureDiscipline required published meetsRequirements
      responsibleLeader directlyResponsible = true) :
    ((required && !published) || (published && !meetsRequirements)) = true ∧
      (responsibleLeader || directlyResponsible) = true := by
  exact Bool.and_eq_true_iff.mp discipline

example : subjectToDisclosureDiscipline true false false true false = true := by decide
example : subjectToDisclosureDiscipline true true false false true = true := by decide
example : subjectToDisclosureDiscipline true true true true false = false := by decide
example : subjectToDisclosureDiscipline true false false false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省统计条例»
