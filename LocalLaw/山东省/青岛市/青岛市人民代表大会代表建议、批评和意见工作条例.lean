import Std

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
青岛市人民代表大会常务委员会 · 索引公布日 2021-07-29，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市人民代表大会代表建议、批评和意见工作条例»

/- 原文
第二条　本条例所称代表建议、批评和意见，是指代表在市人民代表大会会议期间和闭会期间，分别向市人民代表大会、市人民代表大会常务委员会提出的对本市各方面工作的建议、批评和意见，以及市人民代表大会主席团决定作为建议、批评和意见处理的代表提出的议案。
-/

/- 代表建议的认定。会议期间向市人大提出，闭会期间向市人大常委会提出；主席团决定转作建议处理的代表议案也纳入。 -/
def representativeSubmission (isRepresentative convertedMotion ordinaryComment
    sessionOpen toCongress toStandingCommittee : Bool) : Bool :=
  isRepresentative && (convertedMotion ||
    (ordinaryComment && (if sessionOpen then toCongress else toStandingCommittee)))

theorem convertedMotionQualifies (sessionOpen toCongress toStandingCommittee : Bool) :
    representativeSubmission true true false sessionOpen toCongress toStandingCommittee = true := rfl

example : representativeSubmission true false true false false true = true := by decide
example : representativeSubmission true false true false true false = false := by decide

/- 原文
第五条　代表提出建议、批评和意见以及参加建议、批评和意见办理工作情况，记入代表履职档案。
-/

/- 履职档案。提出建议、批评和意见或者参加办理的情况均记入履职档案。 -/
def logRepresentativeActivity (submittedComment participatedInHandling : Bool) : Bool :=
  submittedComment || participatedInHandling

theorem handlingAloneRecorded : logRepresentativeActivity false true = true := by decide

example : logRepresentativeActivity true false = true := by decide
example : logRepresentativeActivity false false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市人民代表大会代表建议、批评和意见工作条例»
