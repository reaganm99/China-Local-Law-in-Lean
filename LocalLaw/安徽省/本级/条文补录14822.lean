import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第十五条（节选）　被询问人不能当场答复的，应当说明原因，
条件与行为同案核对
-/
def check_02df75c25954_15 : Rule :=
  ⟨"被询问人不能当场答复", .condition, .duty, "说明原因"⟩
theorem rule_02df75c25954_15 (e : Evidence) :
    review check_02df75c25954_15 e = present check_02df75c25954_15.mode ↔ matched check_02df75c25954_15 e :=
  present_iff check_02df75c25954_15 e
example : tests check_02df75c25954_15 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
