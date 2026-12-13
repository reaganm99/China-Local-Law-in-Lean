import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第二十八条（节选）　土地所有权或者使用权证明文件上的四至界线与实地一致，但实际面积与批准面积不一致的，按照实地四至范围计算土地面积，确定土地所有权或者使用权界线；
权属文件与实地面积不一致
-/
-- 只核对四至界线相符而面积不符时按实地四至计算并确界的分支。
def appliesTo_21ef2179a007_28 (ownershipDocument usageDocument boundaryAgrees areaDiffers : Bool) : Bool :=
  (ownershipDocument || usageDocument) && boundaryAgrees && areaDiffers
theorem rule_21ef2179a007_28 : appliesTo_21ef2179a007_28 false true true true = true ∧ appliesTo_21ef2179a007_28 false false true true = false := by decide
example : appliesTo_21ef2179a007_28 false true true true = true := by decide
example : appliesTo_21ef2179a007_28 true false true true = true := by decide
example : appliesTo_21ef2179a007_28 false false true true = false := by decide
example : appliesTo_21ef2179a007_28 false true false true = false := by decide
example : appliesTo_21ef2179a007_28 false true true false = false := by decide

end LocalLaw.Supplement
