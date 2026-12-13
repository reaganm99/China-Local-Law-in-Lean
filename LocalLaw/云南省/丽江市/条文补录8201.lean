import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第二十八条（节选）　导游、领队在从事业务活动时，应当佩戴导游证，
参照事件与行动次序核对
-/
def check_d62a4ddcdbe3_28 : Rule :=
  ⟨"导游、领队在从事业务活动", .during, .duty, "佩戴导游证"⟩
theorem rule_d62a4ddcdbe3_28 (e : Evidence) :
    review check_d62a4ddcdbe3_28 e = present check_d62a4ddcdbe3_28.mode ↔ matched check_d62a4ddcdbe3_28 e :=
  present_iff check_d62a4ddcdbe3_28 e
example : tests check_d62a4ddcdbe3_28 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
