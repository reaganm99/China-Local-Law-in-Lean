import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第五十六条（节选）　提出质询案的代表对质询案的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_b0c84ee8f95e_56 : Rule :=
  ⟨"提出质询案的代表对质询案的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_b0c84ee8f95e_56 (e : Evidence) :
    review check_b0c84ee8f95e_56 e = present check_b0c84ee8f95e_56.mode ↔ matched check_b0c84ee8f95e_56 e :=
  present_iff check_b0c84ee8f95e_56 e
example : tests check_b0c84ee8f95e_56 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
