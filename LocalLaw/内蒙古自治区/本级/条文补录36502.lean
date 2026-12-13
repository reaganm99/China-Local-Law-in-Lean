import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第三十三条（节选）　工资集体合同期满或者约定的终止条件出现，工资集体合同即行终止。
工资协商与集体合同的适用分支
-/
-- 到期及约定终止条件发生分别构成独立事由。
def agreementEnds_4a1dbb6d9782_33 (expired agreedConditionOccurred : Bool) : Bool :=
  expired || agreedConditionOccurred
theorem rule_4a1dbb6d9782_33 : agreementEnds_4a1dbb6d9782_33 true false = true ∧ agreementEnds_4a1dbb6d9782_33 false false = false := by decide
example : agreementEnds_4a1dbb6d9782_33 true false = true := by decide
example : agreementEnds_4a1dbb6d9782_33 false true = true := by decide
example : agreementEnds_4a1dbb6d9782_33 false false = false := by decide

end LocalLaw.Supplement
