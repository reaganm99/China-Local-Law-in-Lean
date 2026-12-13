import Std

/- 《呼和浩特市城市道路设施管理条例》
呼和浩特市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128864b913dea
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市道路设施管理条例»

/- 原文
第二十四条　  经批准实施封闭道路施工，或者占用、挖掘道路施工工期在三日以上的，市公安交通管理部门和公交公司应当于开工七日前在新闻媒体上刊登施工通告、交通疏导方案和相关公交线路临时调整方案，在封闭道路及相邻路段设置告知牌，公布道路封闭情况和封闭时间，建设单位负责向群众做好解释宣传工作。
-/

/- 施工预告的适用条件。经批准的封闭道路施工，或者工期三日以上的占用、挖掘道路施工触发预告义务。 -/
def noticeRequired (approvedClosure occupationOrExcavation : Bool) (durationDays : Nat) : Prop :=
  approvedClosure = true ∨ (occupationOrExcavation = true ∧ 3 ≤ durationDays)

theorem occupation_at_least_three_triggers_notice (approvedClosure : Bool) (days : Nat)
    (threshold : 3 ≤ days) : noticeRequired approvedClosure true days :=
  Or.inr ⟨rfl, threshold⟩

example : noticeRequired false true 3 := by unfold noticeRequired; decide
example : ¬ noticeRequired false true 2 := by unfold noticeRequired; decide
example : noticeRequired true false 1 := by unfold noticeRequired; decide

/- 原文
第三十五条　违反本条例规定，设在城市道路上的各类管线检查井（箱）及其附属设施，因缺损或沉降影响交通安全时，有关产权单位未及时补缺或修复，对他人造成人身伤害或者财产损失的，产权单位应当依法给予赔偿。
-/

/- 产权单位赔偿的适用条件。道路上管线检查井等设施缺损或沉降影响交通安全，产权单位未及时补缺或修复，并造成他人人身伤害或者财产损失。 -/
def ownerCompensation (defect subsidence impairsTrafficSafety delayedRepair
    personalInjury propertyLoss : Bool) : Prop :=
  (defect = true ∨ subsidence = true) ∧ impairsTrafficSafety = true ∧
    delayedRepair = true ∧ (personalInjury = true ∨ propertyLoss = true)

theorem property_damage_suffices_with_other_conditions :
    ownerCompensation true false true true false true := by
  unfold ownerCompensation
  decide

example : ownerCompensation false true true true true false := by unfold ownerCompensation; decide
example : ¬ ownerCompensation true false true false true true := by unfold ownerCompensation; decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市道路设施管理条例»
