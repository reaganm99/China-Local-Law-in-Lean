import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第三十五条（节选）　拒不采取治理措施的，可以指定有治理能力的单位代为治理，
条件与行为同案核对
-/
def check_7d43e321c21c_35 : Rule :=
  ⟨"拒不采取治理措施", .condition, .option, "指定有治理能力的单位代为治理"⟩
theorem rule_7d43e321c21c_35 (e : Evidence) :
    review check_7d43e321c21c_35 e = present check_7d43e321c21c_35.mode ↔ matched check_7d43e321c21c_35 e :=
  present_iff check_7d43e321c21c_35 e
example : tests check_7d43e321c21c_35 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
