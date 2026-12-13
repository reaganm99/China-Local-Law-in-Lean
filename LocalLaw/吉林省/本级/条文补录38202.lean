import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第三十九条（节选）　在科技成果转化中做出突出贡献的专业技术人员，符合相关规定条件，可以不受学历、资历和岗位职数等条件的限制，破格评定相应的专业技术职务任职资格。
转化科技成果破格评定
-/
-- 核对可不受学历、资历和岗位职数限制的情形，资格评定结果另核。
def appliesTo_aa89eb196cb2_39 (technicalProfessional outstandingContribution qualifies : Bool) : Bool :=
  technicalProfessional && outstandingContribution && qualifies
theorem rule_aa89eb196cb2_39 : appliesTo_aa89eb196cb2_39 true true true = true ∧ appliesTo_aa89eb196cb2_39 false true true = false := by decide
example : appliesTo_aa89eb196cb2_39 true true true = true := by decide
example : appliesTo_aa89eb196cb2_39 false true true = false := by decide
example : appliesTo_aa89eb196cb2_39 true false true = false := by decide
example : appliesTo_aa89eb196cb2_39 true true false = false := by decide

end LocalLaw.Supplement
