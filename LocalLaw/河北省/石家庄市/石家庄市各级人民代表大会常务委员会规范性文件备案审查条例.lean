import Std

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市各级人民代表大会常务委员会规范性文件备案审查条例»

/- 原文
第十三条　制定机关收到书面审查意见后，应当在六十日内依照法定程序自行修改或者撤销规范性文件，并重新公布、备案。\
制定机关认为规范性文件无需修改或者撤销的，应当自收到书面审查意见之日起三十日内书面说明理由。\
-/

/- 收到书面审查意见后的两种处理路径。依法自行修改或撤销并重新公布备案的期限为六十日，认为无需修改或撤销的，应在三十日内书面说明理由。 -/
def timelyCorrection (days : Nat)
    (correctedByLegalProcedure republished filedAgain : Bool) : Prop :=
  days ≤ 60 ∧ correctedByLegalProcedure = true ∧ republished = true ∧ filedAgain = true

def timelyWrittenReasons (days : Nat)
    (deemsCorrectionUnnecessary reasonsInWriting : Bool) : Prop :=
  days ≤ 30 ∧ deemsCorrectionUnnecessary = true ∧ reasonsInWriting = true

theorem differentReviewResponseDeadlines (days : Nat)
    (afterReasonsDeadline : 30 < days) (withinCorrectionDeadline : days ≤ 60) :
    timelyCorrection days true true true ∧ ¬ timelyWrittenReasons days true true := by
  exact ⟨⟨withinCorrectionDeadline, rfl, rfl, rfl⟩, fun reasons =>
    (Nat.not_le_of_gt afterReasonsDeadline) reasons.1⟩

example : timelyWrittenReasons 30 true true := by unfold timelyWrittenReasons; decide
example : ¬ timelyCorrection 60 true true false := by unfold timelyCorrection; decide

/- 原文
第十六条　审查要求和审查建议，应当以书面形式提出，写明要求或者建议审查的规范性文件名称、事项和理由。
-/

/- 审查要求和审查建议的书面要件。审查要求与审查建议须以书面提出，并写明文件名称、审查事项和理由。 -/
def meetsReviewSubmissionForm
    (inWriting namesDocument specifiesMatter statesReasons : Bool) : Bool :=
  inWriting && namesDocument && specifiesMatter && statesReasons

theorem missingReasonsFailsForm (inWriting namesDocument specifiesMatter : Bool) :
    meetsReviewSubmissionForm inWriting namesDocument specifiesMatter false = false := by
  simp [meetsReviewSubmissionForm]

example : meetsReviewSubmissionForm true true true true = true := rfl
example : meetsReviewSubmissionForm false true true true = false := rfl

end LocalLaw.«河北省».«石家庄市».«石家庄市各级人民代表大会常务委员会规范性文件备案审查条例»


/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市各级人民代表大会常务委员会规范性文件备案审查条例».Extra6

/- 原文
第六条　县级以上人民政府、县（市、区）人大常委会制定的内部工作制度、人事任免决定以及对具体事项作出的处理决定或者向上级机关的请示和报告等不属于规范性文件备案审查范围。
-/

/- 排除备案审查的文书范围。县级以上政府和县市区人大常委会的列明非规范性文件不属备案审查范围 -/
def excludedFromFilingReview (coveredGovernmentOrStandingCommittee internalRules personnelDecision caseSpecificDecision superiorRequestOrReport : Bool) : Bool :=
  coveredGovernmentOrStandingCommittee && (internalRules || personnelDecision || caseSpecificDecision || superiorRequestOrReport)

theorem excludedFromFilingReviewBoundary :
    excludedFromFilingReview true true true true true = true ∧ excludedFromFilingReview false true true true true = false := by decide

example : excludedFromFilingReview true true true true true = true := by decide
example : excludedFromFilingReview false true true true true = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市各级人民代表大会常务委员会规范性文件备案审查条例».Extra6
