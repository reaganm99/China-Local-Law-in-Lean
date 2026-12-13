import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第二十条（节选）　情形复杂需要延长期限的，应当提出书面报告，
条件与行为同案核对
-/
def check_0944aa481ec4_20 : Rule :=
  ⟨"情形复杂需要延长期限", .condition, .duty, "提出书面报告"⟩
theorem rule_0944aa481ec4_20 (e : Evidence) :
    review check_0944aa481ec4_20 e = present check_0944aa481ec4_20.mode ↔ matched check_0944aa481ec4_20 e :=
  present_iff check_0944aa481ec4_20 e
example : tests check_0944aa481ec4_20 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
