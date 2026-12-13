import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第六条（节选）　（二）防火安全制度；
分项核对（防火制度缺项）
-/
-- 限单位根据需要应当建立健全本条第二项防火安全制度且尚未建立健全的情形，其他制度另计。
def appliesTo_6d71afaefa2a_6 (unitNeedsFireRegime hasFireRegime : Bool) : Bool :=
  unitNeedsFireRegime && !hasFireRegime
theorem rule_6d71afaefa2a_6 (unitNeedsFireRegime hasFireRegime : Bool) :
    appliesTo_6d71afaefa2a_6 unitNeedsFireRegime hasFireRegime = true ↔ unitNeedsFireRegime = true ∧ hasFireRegime = false := by
  simp [appliesTo_6d71afaefa2a_6]
example : appliesTo_6d71afaefa2a_6 true false = true := by decide
example : appliesTo_6d71afaefa2a_6 true true = false := by decide
example : appliesTo_6d71afaefa2a_6 false true = false := by decide
example : appliesTo_6d71afaefa2a_6 false false = false := by decide

end LocalLaw.Supplement
