import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第二十二条（节选）　职工方和企业方均可提出工资集体协商要约。
工资协商与集体合同的适用分支
-/
-- 任一方可以发出要约，无须两方共同提出。
def mayPropose_89b834292f78_22 (employeeParty enterpriseParty : Bool) : Bool :=
  employeeParty || enterpriseParty
theorem rule_89b834292f78_22 : mayPropose_89b834292f78_22 true false = true ∧ mayPropose_89b834292f78_22 false false = false := by decide
example : mayPropose_89b834292f78_22 true false = true := by decide
example : mayPropose_89b834292f78_22 false true = true := by decide
example : mayPropose_89b834292f78_22 false false = false := by decide

end LocalLaw.Supplement
