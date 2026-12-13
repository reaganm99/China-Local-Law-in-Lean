import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第二十六条（节选）　保税港区企业生产的供区内销售或者运往境外的产品，免征相应的增值税和消费税。
保税港区产品免税
-/
-- 相应增值税与消费税免征用途分支。
def appliesTo_39e54b726faf_26 (producedByZoneEnterprise inZoneSales sentOverseas : Bool) : Bool :=
  producedByZoneEnterprise && (inZoneSales || sentOverseas)
theorem rule_39e54b726faf_26 : appliesTo_39e54b726faf_26 true false true = true ∧ appliesTo_39e54b726faf_26 false false true = false := by decide
example : appliesTo_39e54b726faf_26 true false true = true := by decide
example : appliesTo_39e54b726faf_26 true true false = true := by decide
example : appliesTo_39e54b726faf_26 false false true = false := by decide
example : appliesTo_39e54b726faf_26 true false false = false := by decide

end LocalLaw.Supplement
