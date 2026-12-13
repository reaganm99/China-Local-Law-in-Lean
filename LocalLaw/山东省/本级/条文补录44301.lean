import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第二十一条（节选）　对保税港区与其他海关特殊监管区域之间销售、转移的货物，免予实施检验检疫。
保税港区货物免予检验检疫的交易范围
-/
-- 限保税港区与其他海关特殊监管区域之间销售或转移的货物。
def appliesTo_39e54b726faf_21 (betweenSpecifiedZones sold transferred : Bool) : Bool :=
  betweenSpecifiedZones && (sold || transferred)
theorem rule_39e54b726faf_21 : appliesTo_39e54b726faf_21 true false true = true ∧ appliesTo_39e54b726faf_21 false false true = false := by decide
example : appliesTo_39e54b726faf_21 true false true = true := by decide
example : appliesTo_39e54b726faf_21 true true false = true := by decide
example : appliesTo_39e54b726faf_21 false false true = false := by decide
example : appliesTo_39e54b726faf_21 true false false = false := by decide

end LocalLaw.Supplement
