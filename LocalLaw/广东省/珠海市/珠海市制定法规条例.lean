import Std

/- 《珠海市制定法规条例》
珠海市人民代表大会 · 索引公布日 2024-08-02，施行日 2024-08-02
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市制定法规条例»

/- 原文
第六十一条　列入常务委员会会议议程的法规解释案，由法制委员会向全体会议作法规解释说明，由全体会议或者分组会议对法规解释草案进行审议。
-/

/- 列入议程的法规解释案的说明与审议。法规解释案列入常委会会议议程后，法制委员会向全体会议作说明，全体会议或者分组会议审议解释草案。 -/
inductive InterpretationMeeting where
  | plenary | group | other
  deriving DecidableEq

def followsInterpretationProcedure (onAgenda explainedByLawCommittee : Bool)
    (explanationAudience reviewMeeting : InterpretationMeeting) : Bool :=
  !onAgenda ||
    (explainedByLawCommittee && decide (explanationAudience = .plenary) &&
      (decide (reviewMeeting = .plenary) || decide (reviewMeeting = .group)))

theorem groupReviewSufficesWithExplanation :
    followsInterpretationProcedure true true .plenary .group = true := by decide

example : followsInterpretationProcedure true true .plenary .plenary = true := by decide
example : followsInterpretationProcedure true true .group .plenary = false := by decide
example : followsInterpretationProcedure true true .plenary .other = false := by decide

end LocalLaw.«广东省».«珠海市».«珠海市制定法规条例»
