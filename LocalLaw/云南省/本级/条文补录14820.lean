import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第三十八条（节选）　书面申请确有困难的，可以口头申请，
条件与行为同案核对
-/
def check_169c35ea7c19_38 : Rule :=
  ⟨"书面申请确有困难", .condition, .option, "口头申请"⟩
theorem rule_169c35ea7c19_38 (e : Evidence) :
    review check_169c35ea7c19_38 e = present check_169c35ea7c19_38.mode ↔ matched check_169c35ea7c19_38 e :=
  present_iff check_169c35ea7c19_38 e
example : tests check_169c35ea7c19_38 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
