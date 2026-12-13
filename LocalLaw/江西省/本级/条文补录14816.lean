import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第二十八条（节选）　在执行邮件运输任务，通过收费的公路、桥梁、隧道时，可以减免通行费。
参照事件与行动次序核对
-/
def check_16f0dc247c9c_28 : Rule :=
  ⟨"在执行邮件运输任务，通过收费的公路、桥梁、隧道", .during, .option, "减免通行费"⟩
theorem rule_16f0dc247c9c_28 (e : Evidence) :
    review check_16f0dc247c9c_28 e = present check_16f0dc247c9c_28.mode ↔ matched check_16f0dc247c9c_28 e :=
  present_iff check_16f0dc247c9c_28 e
example : tests check_16f0dc247c9c_28 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .pending, .pending,
     .wrongOccasion, .exercised, .wrongOccasion] := by rfl

end LocalLaw.Supplement
