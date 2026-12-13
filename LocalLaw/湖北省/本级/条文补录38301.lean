import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第四十六条（节选）　对不适应示范区经济社会发展的地方性法规、地方政府规章和其他规范性文件，制定主体就其在示范区的适用作出相应决定。
示范区适用决定的触发条件
-/
-- 由制定主体就不适应本示范区经济社会发展的文件作出适用决定，不预设决定内容。
def appliesTo_db4bbb9103b7_46 (illSuited localLegislation localGovernmentRule otherNormativeText enactingBody : Bool) : Bool :=
  illSuited && (localLegislation || localGovernmentRule || otherNormativeText) && enactingBody
theorem rule_db4bbb9103b7_46 : appliesTo_db4bbb9103b7_46 true false false true true = true ∧ appliesTo_db4bbb9103b7_46 false false false true true = false := by decide
example : appliesTo_db4bbb9103b7_46 true false false true true = true := by decide
example : appliesTo_db4bbb9103b7_46 true false true false true = true := by decide
example : appliesTo_db4bbb9103b7_46 true true false false true = true := by decide
example : appliesTo_db4bbb9103b7_46 false false false true true = false := by decide
example : appliesTo_db4bbb9103b7_46 true false false false true = false := by decide
example : appliesTo_db4bbb9103b7_46 true false false true false = false := by decide

end LocalLaw.Supplement
