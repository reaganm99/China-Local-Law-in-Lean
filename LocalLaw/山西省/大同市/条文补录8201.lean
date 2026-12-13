import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第十二条（节选）　代表向大会提出议案时，应当有领衔代表，
参照事件与行动次序核对
-/
def check_d7a4c312e6e7_12 : Rule :=
  ⟨"代表向大会提出议案", .during, .duty, "有领衔代表"⟩
theorem rule_d7a4c312e6e7_12 (e : Evidence) :
    review check_d7a4c312e6e7_12 e = present check_d7a4c312e6e7_12.mode ↔ matched check_d7a4c312e6e7_12 e :=
  present_iff check_d7a4c312e6e7_12 e
example : tests check_d7a4c312e6e7_12 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
