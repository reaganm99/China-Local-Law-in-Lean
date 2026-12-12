import Std

/-
《北京市专业技术人员继续教育规定》 · 1995年6月8日通过，2001年5月18日第一次修正，2016年11月25日第二次修正
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
-/

namespace LocalLaw.«北京市».«专业技术人员继续教育»

/- 原文 · 第二条
第二条　本规定适用于对本市专业技术人员进行知识增新、扩展、加深与能力提高的继续教育。

本规定所称专业技术人员是指企业、事业单位按照国家专业技术职务制度被聘任的在职人员。
-/

/-- 第二款的人员定义。 -/
def isCoveredProfessional (atEnterprise atPublicInstitution appointedUnderSystem inService : Prop) :
    Prop :=
  (atEnterprise ∨ atPublicInstitution) ∧ appointedUnderSystem ∧ inService

theorem inServiceStatusRequired
    (atEnterprise atPublicInstitution appointedUnderSystem inService : Prop)
    (eligibleEmployer : atEnterprise ∨ atPublicInstitution)
    (appointment : appointedUnderSystem) :
    isCoveredProfessional atEnterprise atPublicInstitution appointedUnderSystem inService ↔
      inService := by
  simp [isCoveredProfessional, eligibleEmployer, appointment]

example : isCoveredProfessional False True True True := by simp [isCoveredProfessional]
example : ¬ isCoveredProfessional True False True False := by simp [isCoveredProfessional]
example : ¬ isCoveredProfessional True False False True := by simp [isCoveredProfessional]

/- 原文 · 第六条第一、二款（节选）
第六条　专业技术人员有接受继续教育的权利和义务。

专业技术人员每年参加继续教育的学习时间不少于90学时，可以在专业技术职务聘任期内累计计算。
-/

/-- completeYears 是同一专业技术职务聘任期内参与累计计算的完整年度数。
这里计算需参加继续教育的完整年度对应的最低学时。 -/
def meetsCumulativeHours (completeYears totalHours : Nat) : Prop :=
  90 * completeYears ≤ totalHours

theorem twoYearAppointmentRequires180Hours (totalHours : Nat) :
    meetsCumulativeHours 2 totalHours ↔ 180 ≤ totalHours := by
  rfl

example : meetsCumulativeHours 1 90 := by simp [meetsCumulativeHours]
example : meetsCumulativeHours 2 180 := by simp [meetsCumulativeHours]
example : ¬ meetsCumulativeHours 2 179 := by simp [meetsCumulativeHours]

/- 原文 · 第十条
第十条　接受学历教育的专业技术人员经所在单位同意，在学历教育期间可以免予参加继续教育。
-/

/-- 给定专业技术人员，判断学历教育免予参加继续教育的条件。 -/
def maySkipContinuingEducation (inDegreeEducation employerConsents : Prop) : Prop :=
  inDegreeEducation ∧ employerConsents

theorem degreeEducationExemptionRequiresConsent
    (inDegreeEducation employerConsents : Prop) (enrolled : inDegreeEducation) :
    maySkipContinuingEducation inDegreeEducation employerConsents ↔ employerConsents := by
  simp [maySkipContinuingEducation, enrolled]

example : maySkipContinuingEducation True True := by simp [maySkipContinuingEducation]
example : ¬ maySkipContinuingEducation True False := by simp [maySkipContinuingEducation]
example : ¬ maySkipContinuingEducation False True := by simp [maySkipContinuingEducation]

/- 原文 · 第十六条
第十六条　专业技术人员接受继续教育的权利受到侵害时，有权向本单位或者上一级行政主管部门提出申诉。接受申诉的部门应当在接到申诉书之日起30日内作出处理决定，并答复本人。
-/

def mayAppeal (rightsInfringed atEmployer atSuperiorAuthority : Prop) : Prop :=
  rightsInfringed ∧ (atEmployer ∨ atSuperiorAuthority)

/-- 日次按接到申诉书后的法定期限起算规则确定。 -/
def appealHandledWithinDeadline (decisionDay replyDay : Nat) : Prop :=
  (1 ≤ decisionDay ∧ decisionDay ≤ 30) ∧ (1 ≤ replyDay ∧ replyDay ≤ 30)

theorem appealDeadlineRequiresDecisionAndReply (replyDay : Nat) :
    appealHandledWithinDeadline 30 replyDay ↔ 1 ≤ replyDay ∧ replyDay ≤ 30 := by
  simp [appealHandledWithinDeadline]

example : mayAppeal True False True := by simp [mayAppeal]
example : ¬ mayAppeal True False False := by simp [mayAppeal]
example : appealHandledWithinDeadline 30 30 := by simp [appealHandledWithinDeadline]
example : ¬ appealHandledWithinDeadline 30 31 := by simp [appealHandledWithinDeadline]
example : ¬ appealHandledWithinDeadline 31 30 := by simp [appealHandledWithinDeadline]

end LocalLaw.«北京市».«专业技术人员继续教育»
