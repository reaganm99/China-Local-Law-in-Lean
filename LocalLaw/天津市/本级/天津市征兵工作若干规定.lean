import Std

/- 《天津市征兵工作若干规定》
天津市人民代表大会常务委员会 · 索引公布日 2025-05-28，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
-/

namespace LocalLaw.«天津市».«本级».«天津市征兵工作若干规定»

/- 原文
第三条　征兵工作坚持中国共产党的领导，贯彻习近平强军思想，贯彻新时代军事战略方针，服从国防需要，聚焦备战打仗，依法、精准、高效征集高素质兵员。
-/

/- 领导原则及依法行政。征兵工作坚持中国共产党的领导并依法开展 -/
def satisfiesRecruitmentGovernancePrinciples (partyLeadership lawful : Bool) : Bool :=
  partyLeadership && lawful

theorem lawfulnessRequired (partyLeadership : Bool) :
    satisfiesRecruitmentGovernancePrinciples partyLeadership false = false := by
  simp [satisfiesRecruitmentGovernancePrinciples]

example : satisfiesRecruitmentGovernancePrinciples true true = true := by decide
example : satisfiesRecruitmentGovernancePrinciples true false = false := by decide

/- 原文
第九条　普通高等学校、技师学院、高级技工学校在兵役机关、教育部门、人力资源和社会保障部门、共青团指导下，引导成立军事兴趣类社团，开展国防和爱国主义教育、心理和体能训练、军事类兴趣活动等，预征预储有应征意愿、符合应征条件的在校学生。
-/

/- 适用学校及爱国主义教育。规定列出普通高等学校、技师学院、高级技工学校，并列举爱国主义教育 -/
inductive SchoolKind where
  | higherEducation | technicianCollege | advancedTechnicalSchool | other

def coveredForPatrioticEducation : SchoolKind → Bool
  | .higherEducation | .technicianCollege | .advancedTechnicalSchool => true
  | .other => false

theorem otherSchoolOutsideEducationClause :
    coveredForPatrioticEducation .other = false := rfl

example : coveredForPatrioticEducation .technicianCollege = true := by decide
example : coveredForPatrioticEducation .other = false := by decide

/- 原文
第十一条　对在征兵工作中作出突出贡献的组织和个人，按照国家和军队有关规定给予表彰和奖励。
-/

/- 组织和个人的表彰奖励。作出突出贡献的组织或个人按照国家和军队有关规定给予表彰和奖励 -/
inductive Contributor where
  | organization | individual | other

def qualifiesForCommendation (contributor : Contributor)
    (outstandingContribution applicableRulesSatisfied : Bool) : Bool :=
  match contributor with
  | .organization | .individual => outstandingContribution && applicableRulesSatisfied
  | .other => false

theorem outstandingContributionQualifies :
    qualifiesForCommendation .organization true true = true ∧
      qualifiesForCommendation .individual true true = true := by decide

example : qualifiesForCommendation .organization true true = true := by decide
example : qualifiesForCommendation .individual false true = false := by decide

end LocalLaw.«天津市».«本级».«天津市征兵工作若干规定»
