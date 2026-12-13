import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第九条（节选）　无法清运在场地内堆存的，应当集中堆放并采取密闭式防尘网遮盖等防尘措施，
条件与行为同案核对
-/
def check_dda2eaa1bdba_9 : Rule :=
  ⟨"无法清运在场地内堆存", .condition, .duty, "集中堆放并采取密闭式防尘网遮盖等防尘措施"⟩
theorem rule_dda2eaa1bdba_9 (e : Evidence) :
    review check_dda2eaa1bdba_9 e = present check_dda2eaa1bdba_9.mode ↔ matched check_dda2eaa1bdba_9 e :=
  present_iff check_dda2eaa1bdba_9 e
example : tests check_dda2eaa1bdba_9 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
