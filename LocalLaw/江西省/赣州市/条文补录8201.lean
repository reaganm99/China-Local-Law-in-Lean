import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第十五条（节选）　重点管理区内，单位申请养犬登记的，应当有合理用途需要，
条件与行为同案核对
-/
def check_49e04f2055dd_15 : Rule :=
  ⟨"重点管理区内，单位申请养犬登记", .condition, .duty, "有合理用途需要"⟩
theorem rule_49e04f2055dd_15 (e : Evidence) :
    review check_49e04f2055dd_15 e = present check_49e04f2055dd_15.mode ↔ matched check_49e04f2055dd_15 e :=
  present_iff check_49e04f2055dd_15 e
example : tests check_49e04f2055dd_15 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
