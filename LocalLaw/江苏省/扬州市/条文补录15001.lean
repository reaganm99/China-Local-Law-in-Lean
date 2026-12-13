import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第四十五条（节选）　除直接涉及公共安全和人民群众生命健康等特殊行业、重点领域、安全生产监督管理需要外，市场监督管理领域的行政执法检查应当通过随机抽取检查对象、随机选派执法检查人员的方式进行，并向社会公开抽查事项以及查处结果。
同案两步履行核对
-/
def check_e58a39aaac9d_45 : Rule :=
  ⟨"除直接涉及公共安全和人民群众生命健康等特殊行业、重点领域、安全生产监督管理需要外，市场监督管理领域的行政执法检查应当", "通过随机抽取检查对象、随机选派执法检查人员的方式进行", "并", "向社会公开抽查事项以及查处结果", .must⟩
theorem rule_e58a39aaac9d_45 (e : Evidence) :
    review check_e58a39aaac9d_45 e = .met ↔ complete check_e58a39aaac9d_45 e :=
  met_iff check_e58a39aaac9d_45 e
example : tests check_e58a39aaac9d_45 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
