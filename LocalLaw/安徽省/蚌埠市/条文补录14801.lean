import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第二十八条（节选）　拒不改正的，可以拒绝接收，
条件与行为同案核对
-/
def check_d3ef94b8b963_28 : Rule :=
  ⟨"拒不改正", .condition, .option, "拒绝接收"⟩
theorem rule_d3ef94b8b963_28 (e : Evidence) :
    review check_d3ef94b8b963_28 e = present check_d3ef94b8b963_28.mode ↔ matched check_d3ef94b8b963_28 e :=
  present_iff check_d3ef94b8b963_28 e
example : tests check_d3ef94b8b963_28 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
