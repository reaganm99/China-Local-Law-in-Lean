import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第三条（节选）　本条例所称工资集体协商，是指职工方与企业方依法就企业工资分配制度、工资分配形式、工资收入水平等劳动报酬事项进行平等协商，在协商一致的基础上签订工资专项集体合同的行为。
工资协商与集体合同的适用分支
-/
-- 核对双方、范围内的报酬议题、按原文要求的协商和指定合同的签订。明示协商一致时另核该前提。
def wageNegotiation_1cd99d1303c2_3 (employeeSide enterpriseSide wages lawfulDiscussion signed consensus : Bool) : Bool :=
  employeeSide && enterpriseSide && wages && lawfulDiscussion && signed && consensus
theorem rule_1cd99d1303c2_3 : wageNegotiation_1cd99d1303c2_3 true true true true true true = true ∧ wageNegotiation_1cd99d1303c2_3 true true true true false true = false := by decide
example : wageNegotiation_1cd99d1303c2_3 true true true true true true = true := by decide
example : wageNegotiation_1cd99d1303c2_3 true true true true false true = false := by decide
example : wageNegotiation_1cd99d1303c2_3 false true true true true true = false := by decide
example : wageNegotiation_1cd99d1303c2_3 true true true true true false = false := by decide

end LocalLaw.Supplement
