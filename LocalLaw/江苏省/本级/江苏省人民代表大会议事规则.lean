import Std

/- 《江苏省人民代表大会议事规则》
江苏省人民代表大会 · 索引公布日 2022-01-23，施行日 2022-01-23
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
-/

namespace LocalLaw.«江苏省».«本级».«江苏省人民代表大会议事规则»

/- 原文
第五条　省人民代表大会会议每年至少举行一次，一般于第一季度举行。会议召开的日期由省人民代表大会常务委员会决定并予以公布。
遇有特殊情况，省人民代表大会常务委员会可以决定适当提前或者推迟召开会议；提前或者推迟召开会议的日期未能在当次会议上决定的，常务委员会可以另行决定或者授权主任会议决定，并予以公布。
省人民代表大会常务委员会认为必要，或者经过五分之一以上代表提议，可以临时召集省人民代表大会会议。
-/

/- 省人民代表大会临时会议的召集条件。常委会认为必要，或者提议代表数达到代表总数五分之一，即可临时召集。代表总数按正整数处理，签名人数作为实际提议代表人数。 -/
def extraordinaryMeetingAllowed (committeeFindsNecessary : Bool)
    (proposingRepresentatives totalRepresentatives : Nat) : Bool :=
  committeeFindsNecessary || (decide (0 < totalRepresentatives) &&
    decide (totalRepresentatives ≤ 5 * proposingRepresentatives))

theorem oneFifthProposalAllowsExtraordinaryMeeting (proposingRepresentatives totalRepresentatives : Nat)
    (positiveTotal : 0 < totalRepresentatives)
    (thresholdMet : totalRepresentatives ≤ 5 * proposingRepresentatives) :
    extraordinaryMeetingAllowed false proposingRepresentatives totalRepresentatives = true := by
  simp [extraordinaryMeetingAllowed, positiveTotal, thresholdMet]

example : extraordinaryMeetingAllowed false 20 100 = true := by decide
example : extraordinaryMeetingAllowed false 20 101 = false := by decide
example : extraordinaryMeetingAllowed true 0 101 = true := by decide

/- 原文
第五十五条　省人民代表大会会议期间，代表十人以上联名，可以书面提出对省人民政府及其各部门、省监察委员会、省高级人民法院、省人民检察院的质询案。
质询案应当写明质询的对象、质询的问题和内容。
-/

/- 会议期间提出质询案的形式条件。会议期间由十名以上代表联名针对法定机关书面提出，载明质询对象、问题和内容。 -/
def inquiryMeetsFilingConditions (signatories : Nat)
    (duringSession inWriting eligibleTarget namesTarget statesQuestion statesContent : Bool) : Bool :=
  decide (10 ≤ signatories) && duringSession && inWriting && eligibleTarget &&
    namesTarget && statesQuestion && statesContent

theorem nineSignatoriesCannotSubmitInquiry
    (duringSession inWriting eligibleTarget namesTarget statesQuestion statesContent : Bool) :
    inquiryMeetsFilingConditions 9 duringSession inWriting eligibleTarget namesTarget
      statesQuestion statesContent = false := by
  have belowThreshold : ¬ (10 ≤ (9 : Nat)) := by decide
  simp [inquiryMeetsFilingConditions, belowThreshold]

example : inquiryMeetsFilingConditions 10 true true true true true true = true := by decide
example : inquiryMeetsFilingConditions 10 true true true true false true = false := by decide
example : inquiryMeetsFilingConditions 9 true true true true true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省人民代表大会议事规则»
