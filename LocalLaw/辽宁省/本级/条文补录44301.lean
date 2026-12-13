import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第十七条（节选）　幼儿园不得聘用下列人员：（一）慢性传染病病人、病原携带者和疑似传染病病人、病原携带者；（二）有精神病史、吸毒史，或者有抑郁症等精神障碍心理疾病的；（三）因故意犯罪受过刑事处罚的；
幼儿园聘用中故意犯罪刑罚限制
-/
-- 只译第三项，刑罚必须针对同一故意犯罪。
def appliesTo_c9f258317277_17 (kindergartenHiring intentionalOffense criminalPunishmentForIt : Bool) : Bool :=
  kindergartenHiring && intentionalOffense && criminalPunishmentForIt
theorem rule_c9f258317277_17 : appliesTo_c9f258317277_17 true true true = true ∧ appliesTo_c9f258317277_17 false true true = false := by decide
example : appliesTo_c9f258317277_17 true true true = true := by decide
example : appliesTo_c9f258317277_17 false true true = false := by decide
example : appliesTo_c9f258317277_17 true false true = false := by decide
example : appliesTo_c9f258317277_17 true true false = false := by decide

end LocalLaw.Supplement
