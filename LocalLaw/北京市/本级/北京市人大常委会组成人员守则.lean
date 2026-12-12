import Std

/-
《北京市人大常委会组成人员守则》 · 1993年9月16日通过，自通过之日起施行
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8
-/

namespace LocalLaw.«北京市».«人大常委会组成人员守则»

/- 原文
第十三条
常委会组成人员严重违反本守则的，应当向主任会议或常委会会议作出检查。
-/

-- 仅判断常委会组成人员依本条作出检查的义务。
@[reducible]
def reviewDutyMet (seriousViolation reportedToChairMeeting reportedToStandingCommittee : Bool) : Prop :=
  seriousViolation = false ∨ reportedToChairMeeting = true ∨ reportedToStandingCommittee = true

theorem seriousViolationRequiresReview (chair standing : Bool) :
    reviewDutyMet true chair standing ↔ chair = true ∨ standing = true := by
  simp [reviewDutyMet]

example : reviewDutyMet true false true := by decide
example : reviewDutyMet false false false := by decide
example : ¬ reviewDutyMet true false false := by decide

end LocalLaw.«北京市».«人大常委会组成人员守则»
