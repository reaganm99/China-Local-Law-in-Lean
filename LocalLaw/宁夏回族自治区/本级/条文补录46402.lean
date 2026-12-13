import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第二十二条（节选）　（三）其他影响安全的燃放行为。
分项核对（燃放禁令兜底项）
-/
-- 仅译第三项所列其他影响安全的燃放行为，是否落入前两项及是否影响安全由外部核定。
def appliesTo_26f009961dfc_22 (fireworksDischarge otherCase impairsSafety : Bool) : Bool :=
  fireworksDischarge && (otherCase && impairsSafety)
theorem rule_26f009961dfc_22 (fireworksDischarge otherCase impairsSafety : Bool) :
    appliesTo_26f009961dfc_22 fireworksDischarge otherCase impairsSafety = true ↔ fireworksDischarge = true ∧ (otherCase = true ∧ impairsSafety = true) := by
  simp [appliesTo_26f009961dfc_22]
example : appliesTo_26f009961dfc_22 true true true = true := by decide
example : appliesTo_26f009961dfc_22 true true false = false := by decide
example : appliesTo_26f009961dfc_22 true false true = false := by decide
example : appliesTo_26f009961dfc_22 true false false = false := by decide
example : appliesTo_26f009961dfc_22 false true true = false := by decide
example : appliesTo_26f009961dfc_22 false true false = false := by decide

end LocalLaw.Supplement
