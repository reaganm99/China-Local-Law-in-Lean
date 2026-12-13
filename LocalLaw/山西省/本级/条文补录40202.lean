import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第二十条（节选）　居住比较集中、人口较多的少数民族，一般单独划分选区；
单独划分选区的一般情形
-/
-- 仅指有关少数民族的通常单划情形，不据此强制划分。
def appliesTo_4d4f4eb0ccae_20 (concentrated largePopulation : Bool) : Bool :=
  concentrated && largePopulation
theorem rule_4d4f4eb0ccae_20 : appliesTo_4d4f4eb0ccae_20 true true = true ∧ appliesTo_4d4f4eb0ccae_20 false true = false := by decide
example : appliesTo_4d4f4eb0ccae_20 true true = true := by decide
example : appliesTo_4d4f4eb0ccae_20 false true = false := by decide
example : appliesTo_4d4f4eb0ccae_20 true false = false := by decide

end LocalLaw.Supplement
