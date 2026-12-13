import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第三十一条（节选）　移动、损坏标志牌；
分项核对（标志牌保护）
-/
-- 只译第七项禁止移动或损坏电力线路设施标志牌的分支，所属设施由外部确认。
def appliesTo_cde6c0e0527e_31 (coveredSign movesSign damagesSign : Bool) : Bool :=
  coveredSign && (movesSign || damagesSign)
theorem rule_cde6c0e0527e_31 (coveredSign movesSign damagesSign : Bool) :
    appliesTo_cde6c0e0527e_31 coveredSign movesSign damagesSign = true ↔ coveredSign = true ∧ (movesSign = true ∨ damagesSign = true) := by
  simp [appliesTo_cde6c0e0527e_31]
example : appliesTo_cde6c0e0527e_31 true true true = true := by decide
example : appliesTo_cde6c0e0527e_31 true true false = true := by decide
example : appliesTo_cde6c0e0527e_31 true false true = true := by decide
example : appliesTo_cde6c0e0527e_31 true false false = false := by decide
example : appliesTo_cde6c0e0527e_31 false true true = false := by decide
example : appliesTo_cde6c0e0527e_31 false true false = false := by decide
example : appliesTo_cde6c0e0527e_31 false false true = false := by decide
example : appliesTo_cde6c0e0527e_31 false false false = false := by decide

end LocalLaw.Supplement
