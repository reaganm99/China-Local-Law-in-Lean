import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第二十一条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，
条件与行为同案核对
-/
def check_e7df511470a1_21 : Rule :=
  ⟨"不能密闭", .condition, .duty, "设置不低于堆放物高度的严密围挡"⟩
theorem rule_e7df511470a1_21 (e : Evidence) :
    review check_e7df511470a1_21 e = present check_e7df511470a1_21.mode ↔ matched check_e7df511470a1_21 e :=
  present_iff check_e7df511470a1_21 e
example : tests check_e7df511470a1_21 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
