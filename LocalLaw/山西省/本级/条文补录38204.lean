import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第六条（节选）　禁止以食用为目的，猎捕在野外环境自然生长繁殖的陆生野生动物。
野生动物猎捕的目的限制
-/
-- 只判定本条禁令的适用范围，不涉及行为方式。
def appliesTo_d9f667b498b0_6 (hunting intendedAsFood terrestrialWildlife naturallyGrownInWild : Bool) : Bool :=
  hunting && intendedAsFood && terrestrialWildlife && naturallyGrownInWild
theorem rule_d9f667b498b0_6 : appliesTo_d9f667b498b0_6 true true true true = true ∧ appliesTo_d9f667b498b0_6 false true true true = false := by decide
example : appliesTo_d9f667b498b0_6 true true true true = true := by decide
example : appliesTo_d9f667b498b0_6 false true true true = false := by decide
example : appliesTo_d9f667b498b0_6 true false true true = false := by decide
example : appliesTo_d9f667b498b0_6 true true false true = false := by decide
example : appliesTo_d9f667b498b0_6 true true true false = false := by decide

end LocalLaw.Supplement
