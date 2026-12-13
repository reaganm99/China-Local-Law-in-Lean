import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第二十四条（节选）　保税港区建立联合查验中心，对需要查验的进出货物，海关、检验检疫等部门可以根据需要进行联合查验。
进出货物联合查验的授权情形
-/
-- 所列部门对保税港区需查验货物按需联合查验的权限，不推导必查。
def appliesTo_39e54b726faf_24 (inbound outbound inspectionRequired jointInspectionNeeded : Bool) : Bool :=
  (inbound || outbound) && inspectionRequired && jointInspectionNeeded
theorem rule_39e54b726faf_24 : appliesTo_39e54b726faf_24 false true true true = true ∧ appliesTo_39e54b726faf_24 false false true true = false := by decide
example : appliesTo_39e54b726faf_24 false true true true = true := by decide
example : appliesTo_39e54b726faf_24 true false true true = true := by decide
example : appliesTo_39e54b726faf_24 false false true true = false := by decide
example : appliesTo_39e54b726faf_24 false true false true = false := by decide
example : appliesTo_39e54b726faf_24 false true true false = false := by decide

end LocalLaw.Supplement
