import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第三十二条（节选）　林业植物繁育场所应当符合植物检疫要求，配备必要的林业有害生物检疫设备和除治药剂药械。
林业植物繁育场所管理要求
-/
-- 仅核对场所三类合规条件，技术内容与配备是否满足要求由外部认定。
def appliesTo_e69e766c658f_32 (quarantineCompliant requiredInspectionEquipment requiredControlSupplies : Bool) : Bool :=
  quarantineCompliant && requiredInspectionEquipment && requiredControlSupplies
theorem rule_e69e766c658f_32 : appliesTo_e69e766c658f_32 true true true = true ∧ appliesTo_e69e766c658f_32 false true true = false := by decide
example : appliesTo_e69e766c658f_32 true true true = true := by decide
example : appliesTo_e69e766c658f_32 false true true = false := by decide
example : appliesTo_e69e766c658f_32 true false true = false := by decide
example : appliesTo_e69e766c658f_32 true true false = false := by decide

end LocalLaw.Supplement
