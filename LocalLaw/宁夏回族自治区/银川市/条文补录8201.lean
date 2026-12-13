import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第三十条（节选）　在符合规划，不改变用途的前提下，利用现有工业用地提高土地利用率和增加容积率的，可以不增收土地价款。
条件与行为同案核对
-/
def check_919a965d6b6f_30 : Rule :=
  ⟨"在符合规划，不改变用途的前提下，利用现有工业用地提高土地利用率和增加容积率", .condition, .option, "不增收土地价款"⟩
theorem rule_919a965d6b6f_30 (e : Evidence) :
    review check_919a965d6b6f_30 e = present check_919a965d6b6f_30.mode ↔ matched check_919a965d6b6f_30 e :=
  present_iff check_919a965d6b6f_30 e
example : tests check_919a965d6b6f_30 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
