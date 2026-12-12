import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第八条（节选）　西沙群岛水资源开发与利用应当首先满足岛上生活用水，并兼顾生产及生态环境用水等需求。
同案两步履行核对
-/
def check_625b6affa2c4_8 : Rule :=
  ⟨"西沙群岛水资源开发与利用应当", "首先满足岛上生活用水", "并", "兼顾生产及生态环境用水等需求", .must⟩
theorem rule_625b6affa2c4_8 (e : Evidence) :
    review check_625b6affa2c4_8 e = .met ↔ complete check_625b6affa2c4_8 e :=
  met_iff check_625b6affa2c4_8 e
example : tests check_625b6affa2c4_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
