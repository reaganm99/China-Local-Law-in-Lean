import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第十二条（节选）　各选区设选举工作小组，作为选举委员会的派出机构，由五至七人组成。
选区选举工作小组人数
-/
-- 仅核对选区层级、机构归属和小组人数，后文职责另核。
def electionTeam_7af522fa468a_12 (districtLevel dispatchedByCommission : Bool) (members : Nat) : Bool :=
  districtLevel && dispatchedByCommission && decide (5 ≤ members ∧ members ≤ 7)
theorem rule_7af522fa468a_12 : electionTeam_7af522fa468a_12 true true 5 = true ∧ electionTeam_7af522fa468a_12 true true 4 = false := by decide
example : electionTeam_7af522fa468a_12 true true 5 = true := by decide
example : electionTeam_7af522fa468a_12 true true 7 = true := by decide
example : electionTeam_7af522fa468a_12 true true 4 = false := by decide
example : electionTeam_7af522fa468a_12 true true 8 = false := by decide
example : electionTeam_7af522fa468a_12 true false 6 = false := by decide

end LocalLaw.Supplement
