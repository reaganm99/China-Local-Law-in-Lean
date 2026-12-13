import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第五十条（节选）　乡、民族乡、镇人民代表大会代表在任期内因故出缺，由原选区补选。
补选、选区与表决期间
-/
-- 以原文规定的出缺情形已经核实为前提，只核补选选区是否一致。
def districtByElection_d4a1151fe19d_50 (specifiedVacancy : Bool) (original current : Nat) : Bool :=
  specifiedVacancy && original == current
theorem rule_d4a1151fe19d_50 : districtByElection_d4a1151fe19d_50 true 5 5 = true ∧ districtByElection_d4a1151fe19d_50 true 5 4 = false := by decide
example : districtByElection_d4a1151fe19d_50 true 5 5 = true := by decide
example : districtByElection_d4a1151fe19d_50 true 5 4 = false := by decide
example : districtByElection_d4a1151fe19d_50 false 5 5 = false := by decide

end LocalLaw.Supplement
