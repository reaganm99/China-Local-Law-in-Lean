import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第二十二条（节选）　补选的代表，其任期到本届人民代表大会届满为止。
补选、选区与表决期间
-/
-- 只核本条特定身份对应本届届满这一终点，不把补选或任职日作为新一届的起点。
def currentTermEnd_9fd599223f74_22 (applies : Bool) (currentExpiry givenEnd : Nat) : Bool :=
  applies && currentExpiry == givenEnd
theorem rule_9fd599223f74_22 : currentTermEnd_9fd599223f74_22 true 11 11 = true ∧ currentTermEnd_9fd599223f74_22 true 11 12 = false := by decide
example : currentTermEnd_9fd599223f74_22 true 11 11 = true := by decide
example : currentTermEnd_9fd599223f74_22 true 11 12 = false := by decide
example : currentTermEnd_9fd599223f74_22 false 11 11 = false := by decide

end LocalLaw.Supplement
