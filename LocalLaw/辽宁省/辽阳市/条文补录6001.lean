import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第三十六条（节选）　政务服务便民热线及其网络平台应当受理民营经济组织在市场监管、公共服务、生态环境等领域的非紧急诉求，并于规定的时间内予以调查、处理。
同案两步履行核对
-/
def check_ff4d8589746a_36 : Rule :=
  ⟨"政务服务便民热线及其网络平台应当", "受理民营经济组织在市场监管、公共服务、生态环境等领域的非紧急诉求", "并", "于规定的时间内予以调查、处理", .must⟩
theorem rule_ff4d8589746a_36 (e : Evidence) :
    review check_ff4d8589746a_36 e = .met ↔ complete check_ff4d8589746a_36 e :=
  met_iff check_ff4d8589746a_36 e
example : tests check_ff4d8589746a_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
