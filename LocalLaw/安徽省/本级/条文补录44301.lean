import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第二十二条（节选）　动物防疫监督机构对血防区内经营、运输的家畜应当实施血吸虫病检疫。未经检疫或者检疫不合格的家畜不得出售、运输。
血防区家畜交易运输禁止分支
-/
-- 限本条语境的家畜，未检疫或检疫不合格的事实分别输入。
def appliesTo_8719fa7cbd7e_22 (livestockInArea sold transported notInspected inspectionFailed : Bool) : Bool :=
  livestockInArea && (sold || transported) && (notInspected || inspectionFailed)
theorem rule_8719fa7cbd7e_22 : appliesTo_8719fa7cbd7e_22 true false true false true = true ∧ appliesTo_8719fa7cbd7e_22 false false true false true = false := by decide
example : appliesTo_8719fa7cbd7e_22 true false true false true = true := by decide
example : appliesTo_8719fa7cbd7e_22 true false true true false = true := by decide
example : appliesTo_8719fa7cbd7e_22 true true false false true = true := by decide
example : appliesTo_8719fa7cbd7e_22 true true false true false = true := by decide
example : appliesTo_8719fa7cbd7e_22 false false true false true = false := by decide
example : appliesTo_8719fa7cbd7e_22 true false false false true = false := by decide
example : appliesTo_8719fa7cbd7e_22 true false true false false = false := by decide

end LocalLaw.Supplement
