import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第十二条（节选）　协商代表的任期自协商代表产生之日起至工资集体协商合同履行期满之日止。
协商代表的任期起止或授权期限
-/
-- 任期起于代表产生之日，终点为条文所指合同履行期满之日。
def negotiatorTerm_4a1dbb6d9782_12 (chosen expiry proposedStart proposedEnd : Nat) : Bool :=
  chosen == proposedStart && expiry == proposedEnd
theorem rule_4a1dbb6d9782_12 : negotiatorTerm_4a1dbb6d9782_12 2 8 2 8 = true ∧ negotiatorTerm_4a1dbb6d9782_12 2 8 1 8 = false := by decide
example : negotiatorTerm_4a1dbb6d9782_12 2 8 2 8 = true := by decide
example : negotiatorTerm_4a1dbb6d9782_12 2 8 1 8 = false := by decide
example : negotiatorTerm_4a1dbb6d9782_12 2 8 2 9 = false := by decide

end LocalLaw.Supplement
