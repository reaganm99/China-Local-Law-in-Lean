import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第十六条（节选）　根据人民防空通信、警报建设规划，需设置通信、警报点的建筑物，应在其顶层无偿预留
分项核对（无偿要求）
-/
-- 限按规划需设置相应点位的建筑物，只核对因本条规定的预留事项收取费用的情形，其余要求另核。
def appliesTo_310e80837642_16 (planRequiresPoint reserved chargesFee : Bool) : Bool :=
  planRequiresPoint && (reserved && chargesFee)
theorem rule_310e80837642_16 (planRequiresPoint reserved chargesFee : Bool) :
    appliesTo_310e80837642_16 planRequiresPoint reserved chargesFee = true ↔ planRequiresPoint = true ∧ (reserved = true ∧ chargesFee = true) := by
  simp [appliesTo_310e80837642_16]
example : appliesTo_310e80837642_16 true true true = true := by decide
example : appliesTo_310e80837642_16 true true false = false := by decide
example : appliesTo_310e80837642_16 true false true = false := by decide
example : appliesTo_310e80837642_16 true false false = false := by decide
example : appliesTo_310e80837642_16 false true true = false := by decide
example : appliesTo_310e80837642_16 false true false = false := by decide

end LocalLaw.Supplement
