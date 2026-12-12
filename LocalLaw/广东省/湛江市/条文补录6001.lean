import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第十一条（节选）　公园内的各类设施应当按照《公园设计规范》等技术规范进行设置，并与公园功能相适应。
同案两步履行核对
-/
def check_ef5102b19337_11 : Rule :=
  ⟨"公园内的各类设施应当", "按照《公园设计规范》等技术规范进行设置", "并", "与公园功能相适应", .must⟩
theorem rule_ef5102b19337_11 (e : Evidence) :
    review check_ef5102b19337_11 e = .met ↔ complete check_ef5102b19337_11 e :=
  met_iff check_ef5102b19337_11 e
example : tests check_ef5102b19337_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
