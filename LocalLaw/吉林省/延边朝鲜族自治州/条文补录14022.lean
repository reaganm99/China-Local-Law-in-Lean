import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第十二条（节选）　不具备安全生产条件的，不得从事生产经营活动。
条件与行为同案核对
-/
def check_485532ed9ccc_12 : Rule :=
  ⟨"不具备安全生产条件", .condition, .ban, "从事生产经营活动"⟩
theorem rule_485532ed9ccc_12 (e : Evidence) :
    review check_485532ed9ccc_12 e = present check_485532ed9ccc_12.mode ↔ matched check_485532ed9ccc_12 e :=
  present_iff check_485532ed9ccc_12 e
example : tests check_485532ed9ccc_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .clear, .pending, .prohibited, .prohibited,
     .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
