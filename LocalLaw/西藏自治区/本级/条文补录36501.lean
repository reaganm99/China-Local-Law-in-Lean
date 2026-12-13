import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第七条（节选）　补选出缺代表时，代表候选人的名额同应选代表的名额相等。
补选、选区与表决期间
-/
-- 只核补选时的名额要求，其他选举方式另核。
def equalSeats_41dd7a62095c_7 (byElection : Bool) (candidates vacancies : Nat) : Bool :=
  byElection && candidates == vacancies
theorem rule_41dd7a62095c_7 : equalSeats_41dd7a62095c_7 true 2 2 = true ∧ equalSeats_41dd7a62095c_7 true 1 2 = false := by decide
example : equalSeats_41dd7a62095c_7 true 2 2 = true := by decide
example : equalSeats_41dd7a62095c_7 true 1 2 = false := by decide
example : equalSeats_41dd7a62095c_7 true 3 2 = false := by decide
example : equalSeats_41dd7a62095c_7 false 2 2 = false := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第六十三条（节选）　补选代表时，代表候选人的名额同应选代表的名额相等。
补选、选区与表决期间
-/
-- 只核补选时的名额要求，其他选举方式另核。
def equalSeats_758e72528b0c_63 (byElection : Bool) (candidates vacancies : Nat) : Bool :=
  byElection && candidates == vacancies
theorem rule_758e72528b0c_63 : equalSeats_758e72528b0c_63 true 2 2 = true ∧ equalSeats_758e72528b0c_63 true 1 2 = false := by decide
example : equalSeats_758e72528b0c_63 true 2 2 = true := by decide
example : equalSeats_758e72528b0c_63 true 1 2 = false := by decide
example : equalSeats_758e72528b0c_63 true 3 2 = false := by decide
example : equalSeats_758e72528b0c_63 false 2 2 = false := by decide

end LocalLaw.Supplement
