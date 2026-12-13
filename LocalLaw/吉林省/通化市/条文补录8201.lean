import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第五十二条（节选）　提质询案的代表对答复质询不满意的，可以提出要求，
条件与行为同案核对
-/
def check_cad2e06e1f75_52 : Rule :=
  ⟨"提质询案的代表对答复质询不满意", .condition, .option, "提出要求"⟩
theorem rule_cad2e06e1f75_52 (e : Evidence) :
    review check_cad2e06e1f75_52 e = present check_cad2e06e1f75_52.mode ↔ matched check_cad2e06e1f75_52 e :=
  present_iff check_cad2e06e1f75_52 e
example : tests check_cad2e06e1f75_52 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
