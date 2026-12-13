import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第三十四条（节选）　根据临床用药需要，医疗机构可以凭本医疗机构医师的处方
分项核对（中药饮片再加工的处方条件）
-/
-- 仅译医疗机构因临床用药需要、凭本机构医师处方的许可前提，不推断制品种类和其他条件。
def appliesTo_ee63266b09b3_34 (clinicalNeed institution ownPhysicianPrescription : Bool) : Bool :=
  clinicalNeed && (institution && ownPhysicianPrescription)
theorem rule_ee63266b09b3_34 (clinicalNeed institution ownPhysicianPrescription : Bool) :
    appliesTo_ee63266b09b3_34 clinicalNeed institution ownPhysicianPrescription = true ↔ clinicalNeed = true ∧ (institution = true ∧ ownPhysicianPrescription = true) := by
  simp [appliesTo_ee63266b09b3_34]
example : appliesTo_ee63266b09b3_34 true true true = true := by decide
example : appliesTo_ee63266b09b3_34 true true false = false := by decide
example : appliesTo_ee63266b09b3_34 true false true = false := by decide
example : appliesTo_ee63266b09b3_34 true false false = false := by decide
example : appliesTo_ee63266b09b3_34 false true true = false := by decide
example : appliesTo_ee63266b09b3_34 false true false = false := by decide

end LocalLaw.Supplement
