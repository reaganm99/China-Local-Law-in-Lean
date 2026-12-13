import Std

/- 《重庆市国家教育考试条例》
重庆市人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-07-31
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
-/

namespace LocalLaw.«重庆市».«重庆市国家教育考试条例»

/- 原文
第七条　报考人员应当按照教育考试机构公布的时间、地点和方式报名，并提交报考条件所要求的有效证件和其他书面证明材料。
任何单位和个人不得为考生提供虚假证明材料。
-/

/- 报考人员的报名要求。依公布的时间、地点和方式报名，并提交所要求的有效证件及其他书面证明材料。 -/
def registrationMeetsRequirements
    (onTime atPublishedPlace byPublishedMethod validCredentials writtenProof : Bool) : Bool :=
  onTime && atPublishedPlace && byPublishedMethod && validCredentials && writtenProof

theorem registration_missing_credentials (t p m w : Bool) :
    registrationMeetsRequirements t p m false w = false := by
  cases t <;> cases p <;> cases m <;> rfl

example : registrationMeetsRequirements true true true true true = true := by decide
example : registrationMeetsRequirements true true false true true = false := by decide

/- 原文
第十二条　普通高等学校入学考试实行入闱命题，试题应当同时命制正题和副题。
其他国家教育考试可以实行题库命题。
-/

/- 普通高等学校入学考试的命题。同时实行入闱命题并命制正题与副题。 -/
def entranceExamQuestionSettingMeetsRequirements
    (closedSetting mainQuestions backupQuestions : Bool) : Bool :=
  closedSetting && mainQuestions && backupQuestions

theorem entrance_exam_requires_backup (closedSetting mainQuestions : Bool) :
    entranceExamQuestionSettingMeetsRequirements closedSetting mainQuestions false = false := by
  cases closedSetting <;> cases mainQuestions <;> rfl

example : entranceExamQuestionSettingMeetsRequirements true true true = true := by decide
example : entranceExamQuestionSettingMeetsRequirements false true true = false := by decide

/- 原文
第二十二条　国家教育考试应当在规定的时间内统一进行。
因不可抗力致使国家教育考试不能按时进行，需要延迟考试时间的，由市教育考试机构报国家教育考试管理部门批准后实施。
考生应当按照规定时间进入和离开考场。
-/

/- 因不可抗力不能按时进行的国家教育考试。确需延迟时，由市教育考试机构报国家教育考试管理部门批准后实施。 -/
def forceMajeurePostponementMayProceed
    (forceMajeurePreventsTimelyExam postponementNeeded
      reportedByMunicipalExamAgency approvedByNationalExamAuthority : Bool) : Bool :=
  forceMajeurePreventsTimelyExam && postponementNeeded &&
    reportedByMunicipalExamAgency && approvedByNationalExamAuthority

theorem postponement_requires_national_approval (f n r : Bool) :
    forceMajeurePostponementMayProceed f n r false = false := by
  cases f <;> cases n <;> cases r <;> rfl

example : forceMajeurePostponementMayProceed true true true true = true := by decide
example : forceMajeurePostponementMayProceed true true true false = false := by decide

/- 原文
第二十九条　评卷工作结束后，教育考试机构应当在规定时间内向考生公布考试成绩，并告知申请成绩复核的时间、方式和程序。
复核考试成绩的内容和方式按照国家规定执行，并不得收取任何费用。
-/

/- 国家教育考试成绩复核。复核内容和方式按国家规定执行，且不收取任何费用。 -/
def scoreReviewMeetsRequirements
    (contentFollowsNationalRules methodFollowsNationalRules : Bool) (fee : Nat) : Bool :=
  contentFollowsNationalRules && methodFollowsNationalRules && (fee == 0)

theorem positive_fee_violates_score_review_requirements (c m : Bool) (fee : Nat) :
    scoreReviewMeetsRequirements c m (fee + 1) = false := by
  cases c <;> cases m <;> rfl

example : scoreReviewMeetsRequirements true true 0 = true := by decide
example : scoreReviewMeetsRequirements true true 1 = false := by decide

/- 原文
第三十条　加分应当根据国家和市的有关规定，加分的依据和范围应当在填报志愿前六十日公告。对符合加分条件的考生应当公示，未经公示的不得加分。
-/

/- 国家教育考试考生个人加分。个人加分须符合国家和市规定，且符合条件的考生须经公示。 -/
def candidateMayReceiveBonus
    (meetsNationalRules meetsMunicipalRules candidatePublicized : Bool) : Bool :=
  meetsNationalRules && meetsMunicipalRules && candidatePublicized

theorem no_bonus_without_candidate_publicity (n m : Bool) :
    candidateMayReceiveBonus n m false = false := by
  cases n <;> cases m <;> rfl

example : candidateMayReceiveBonus true true true = true := by decide
example : candidateMayReceiveBonus true true false = false := by decide

end LocalLaw.«重庆市».«重庆市国家教育考试条例»


/- 《重庆市国家教育考试条例》
重庆市人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-07-31
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
-/

namespace LocalLaw.«重庆市».«本级».«重庆市国家教育考试条例».Extra6

/- 原文
第六条　符合国家教育考试报考条件的人员，均可报名参加本市范围内的国家教育考试。
-/

/- 报考资格。符合国家报考条件者可报名参加本市国家教育考试。 -/
def municipalNationalExamEligibility (meetsNationalApplicationConditions nationalExamInCity : Bool) : Bool :=
  meetsNationalApplicationConditions && nationalExamInCity
theorem municipalNationalExamEligibilityIff (meetsNationalApplicationConditions nationalExamInCity : Bool) :
    municipalNationalExamEligibility meetsNationalApplicationConditions nationalExamInCity = true ↔
      meetsNationalApplicationConditions = true ∧ nationalExamInCity = true := by
  simp [municipalNationalExamEligibility, Bool.and_eq_true]
example : municipalNationalExamEligibility true true = true := by decide
example : municipalNationalExamEligibility true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市国家教育考试条例».Extra6
