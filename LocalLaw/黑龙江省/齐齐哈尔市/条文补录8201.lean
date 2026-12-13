import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第三十四条（节选）　有关专门委员会作为提案人的，可以不再提出审议意见。
条件与行为同案核对
-/
def check_10332f7df3b4_34 : Rule :=
  ⟨"有关专门委员会作为提案人", .condition, .option, "不再提出审议意见"⟩
theorem rule_10332f7df3b4_34 (e : Evidence) :
    review check_10332f7df3b4_34 e = present check_10332f7df3b4_34.mode ↔ matched check_10332f7df3b4_34 e :=
  present_iff check_10332f7df3b4_34 e
example : tests check_10332f7df3b4_34 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
