import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第二十二条（节选）　承担农村住房建设工程施工任务的单位应当具有相应的施工资质等级证书或者资质审查证书，并按照规定的经营范围承担施工任务。
同案两步履行核对
-/
def check_f78c0f63a0fc_22 : Rule :=
  ⟨"承担农村住房建设工程施工任务的单位应当", "具有相应的施工资质等级证书或者资质审查证书", "并", "按照规定的经营范围承担施工任务", .must⟩
theorem rule_f78c0f63a0fc_22 (e : Evidence) :
    review check_f78c0f63a0fc_22 e = .met ↔ complete check_f78c0f63a0fc_22 e :=
  met_iff check_f78c0f63a0fc_22 e
example : tests check_f78c0f63a0fc_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
