import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第六十七条（节选）　干涉老年人婚姻自由，对老年人负有赡养、扶养义务而拒绝赡养、扶养，虐待老年人或者对老年人实施家庭暴力的，由有关单位给予批评教育。
老年人权益受侵害时的批评教育
-/
-- 核对有关单位给予批评教育的明示情形，拒绝履行须有赡养或扶养义务。
def appliesTo_c7d8836680aa_67 (interfereMarriage supportDuty refusal mistreatment domesticViolence : Bool) : Bool :=
  interfereMarriage || (supportDuty && refusal) || mistreatment || domesticViolence
theorem rule_c7d8836680aa_67 : appliesTo_c7d8836680aa_67 false false false false true = true ∧ appliesTo_c7d8836680aa_67 false false false false false = false := by decide
example : appliesTo_c7d8836680aa_67 false false false false true = true := by decide
example : appliesTo_c7d8836680aa_67 false false false true false = true := by decide
example : appliesTo_c7d8836680aa_67 false true true false false = true := by decide
example : appliesTo_c7d8836680aa_67 true false false false false = true := by decide
example : appliesTo_c7d8836680aa_67 false false false false false = false := by decide
example : appliesTo_c7d8836680aa_67 false false true false false = false := by decide
example : appliesTo_c7d8836680aa_67 false true false false false = false := by decide

end LocalLaw.Supplement
