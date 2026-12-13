import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第十二条（节选）　台湾同胞投资企业依法进行经营管理活动，其经营管理的自主权不受干涉。
台胞投资企业经营自主权
-/
-- 核对对依法经营管理自主权的干涉是否落入禁止范围。
def appliesTo_60290c8d1d1c_12 (taiwanInvested lawfulManagement interference : Bool) : Bool :=
  taiwanInvested && lawfulManagement && interference
theorem rule_60290c8d1d1c_12 : appliesTo_60290c8d1d1c_12 true true true = true ∧ appliesTo_60290c8d1d1c_12 false true true = false := by decide
example : appliesTo_60290c8d1d1c_12 true true true = true := by decide
example : appliesTo_60290c8d1d1c_12 false true true = false := by decide
example : appliesTo_60290c8d1d1c_12 true false true = false := by decide
example : appliesTo_60290c8d1d1c_12 true true false = false := by decide

end LocalLaw.Supplement
