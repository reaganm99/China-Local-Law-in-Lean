import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第三十一条（节选）　残疾人凭残疾人证免费进入对公众开放的公园、动物园、植物园、纪念馆、美术馆、展览馆、博物馆、体育场（馆）、文化活动中心、体育活动中心、文物古迹遗址、风景名胜区、自然保护区等参观游览。对盲人和重度肢体、智力、精神残疾人，允许一名陪护人员免费进入上述场所。
残疾人参观的陪护免票
-/
-- 限原文场所对公众开放、残疾人持证且申请一名陪护免费进入的情形。
def appliesTo_37f5db8a9828_31 (eligibleHolder publicVenue blind severePhysical severeIntellectual severeMental oneCompanion : Bool) : Bool :=
  eligibleHolder && publicVenue && (blind || severePhysical || severeIntellectual || severeMental) && oneCompanion
theorem rule_37f5db8a9828_31 : appliesTo_37f5db8a9828_31 true true false false false true true = true ∧ appliesTo_37f5db8a9828_31 false true false false false true true = false := by decide
example : appliesTo_37f5db8a9828_31 true true false false false true true = true := by decide
example : appliesTo_37f5db8a9828_31 true true false false true false true = true := by decide
example : appliesTo_37f5db8a9828_31 true true false true false false true = true := by decide
example : appliesTo_37f5db8a9828_31 true true true false false false true = true := by decide
example : appliesTo_37f5db8a9828_31 false true false false false true true = false := by decide
example : appliesTo_37f5db8a9828_31 true false false false false true true = false := by decide
example : appliesTo_37f5db8a9828_31 true true false false false false true = false := by decide
example : appliesTo_37f5db8a9828_31 true true false false false true false = false := by decide

end LocalLaw.Supplement
