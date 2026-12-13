import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第四十六条（节选）　解除羁押、服刑的未成年人的复学、升学、就业不受歧视。
未成年人复学升学就业保障
-/
-- 限原文解除羁押、服刑的未成年人及三类不受歧视事项。
def appliesTo_8e306630cda0_46 (minor releasedFromCustodyOrSentence schoolReturn enterHigherSchool employment : Bool) : Bool :=
  minor && releasedFromCustodyOrSentence && (schoolReturn || enterHigherSchool || employment)
theorem rule_8e306630cda0_46 : appliesTo_8e306630cda0_46 true true false false true = true ∧ appliesTo_8e306630cda0_46 false true false false true = false := by decide
example : appliesTo_8e306630cda0_46 true true false false true = true := by decide
example : appliesTo_8e306630cda0_46 true true false true false = true := by decide
example : appliesTo_8e306630cda0_46 true true true false false = true := by decide
example : appliesTo_8e306630cda0_46 false true false false true = false := by decide
example : appliesTo_8e306630cda0_46 true false false false true = false := by decide
example : appliesTo_8e306630cda0_46 true true false false false = false := by decide

end LocalLaw.Supplement
