import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第四十五条（节选）　本条例中的"道路"是指公路、城市道路和虽在单位管辖范围但允许社会机动车通行的地方，包括广场、公共停车场等用于公众通行的场所。
道路范围中允许公众通行的场所
-/
-- 第三分支要求虽属单位管辖但允许社会机动车通行，单凭场所名称不作判断。
def appliesTo_ad99656251ee_45 (highway urbanRoad underUnitControl publicMotorAccess : Bool) : Bool :=
  highway || urbanRoad || (underUnitControl && publicMotorAccess)
theorem rule_ad99656251ee_45 : appliesTo_ad99656251ee_45 false false true true = true ∧ appliesTo_ad99656251ee_45 false false false false = false := by decide
example : appliesTo_ad99656251ee_45 false false true true = true := by decide
example : appliesTo_ad99656251ee_45 false true false false = true := by decide
example : appliesTo_ad99656251ee_45 true false false false = true := by decide
example : appliesTo_ad99656251ee_45 false false false false = false := by decide
example : appliesTo_ad99656251ee_45 false false false true = false := by decide
example : appliesTo_ad99656251ee_45 false false true false = false := by decide

end LocalLaw.Supplement
