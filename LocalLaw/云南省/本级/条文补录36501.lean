import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第六十三条（节选）　县乡两级人大代表资格被终止后出缺的代表名额，由原选区进行补选。
补选、选区与表决期间
-/
-- 以原文规定的出缺情形已经核实为前提，只核补选选区是否一致。
def districtByElection_dbd3652ddcc7_63 (specifiedVacancy : Bool) (original current : Nat) : Bool :=
  specifiedVacancy && original == current
theorem rule_dbd3652ddcc7_63 : districtByElection_dbd3652ddcc7_63 true 5 5 = true ∧ districtByElection_dbd3652ddcc7_63 true 5 4 = false := by decide
example : districtByElection_dbd3652ddcc7_63 true 5 5 = true := by decide
example : districtByElection_dbd3652ddcc7_63 true 5 4 = false := by decide
example : districtByElection_dbd3652ddcc7_63 false 5 5 = false := by decide

end LocalLaw.Supplement
