import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第五十四条（节选）　除直接涉及公共安全和人民群众生命健康等特殊行业、重点领域外，市场监管领域的行政执法检查应当通过随机抽取检查对象、随机选派执法检查人员的方式进行，并及时向社会公开抽查事项及查处结果。
同案两步履行核对
-/
def check_dbcf27b4b922_54 : Rule :=
  ⟨"除直接涉及公共安全和人民群众生命健康等特殊行业、重点领域外，市场监管领域的行政执法检查应当", "通过随机抽取检查对象、随机选派执法检查人员的方式进行", "并", "及时向社会公开抽查事项及查处结果", .must⟩
theorem rule_dbcf27b4b922_54 (e : Evidence) :
    review check_dbcf27b4b922_54 e = .met ↔ complete check_dbcf27b4b922_54 e :=
  met_iff check_dbcf27b4b922_54 e
example : tests check_dbcf27b4b922_54 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
