import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第十三条（节选）　每一选区可划分若干选民小组，推选正、副组长各一人，负责组织选举活动。
补选、选区与表决期间
-/
-- 只对已经划分的小组核对正、副组长，不由合计两人推定各有一人。
def groupOfficers_7af522fa468a_13 (chair deputy : Nat) : Bool :=
  chair == 1 && deputy == 1
theorem rule_7af522fa468a_13 : groupOfficers_7af522fa468a_13 1 1 = true ∧ groupOfficers_7af522fa468a_13 2 0 = false := by decide
example : groupOfficers_7af522fa468a_13 1 1 = true := by decide
example : groupOfficers_7af522fa468a_13 2 0 = false := by decide
example : groupOfficers_7af522fa468a_13 0 2 = false := by decide
example : groupOfficers_7af522fa468a_13 1 2 = false := by decide

end LocalLaw.Supplement
