import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文节选
第九条（节选）　旅行社为旅游者提供旅游产品和服务，应当全行程规划、一次性向旅游者告知其旅游服务产品的全部项目和明细费用，并订立合同。
同案两步履行核对
-/
def check_a99f6600d799_9 : Rule :=
  ⟨"旅行社为旅游者提供旅游产品和服务，应当", "全行程规划、一次性向旅游者告知其旅游服务产品的全部项目和明细费用", "并", "订立合同", .must⟩
theorem rule_a99f6600d799_9 (e : Evidence) :
    review check_a99f6600d799_9 e = .met ↔ complete check_a99f6600d799_9 e :=
  met_iff check_a99f6600d799_9 e
example : tests check_a99f6600d799_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
