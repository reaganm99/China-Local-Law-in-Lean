import Std

/- 《六盘水市城镇生活垃圾分类管理条例》
六盘水市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
-/

namespace LocalLaw.«贵州省».«六盘水市».«六盘水市城镇生活垃圾分类管理条例»

/- 原文
第二十一条　依法禁止和限制生产、销售、使用不可降解塑料袋等一次性塑料制品，鼓励、引导减少使用和积极回收一次性塑料制品，推广应用可循环、易回收、可降解且无害的替代产品。
-/

/- 一次性塑料制品的替代产品推广。推广应用的替代品具备可循环、易回收、可降解且无害四项特性。 -/
def eligibleForPromotion (circulable easyToRecycle degradable harmless : Bool) : Bool :=
  circulable && easyToRecycle && degradable && harmless

theorem harmlessnessOfPromotedAlternative (c r d h : Bool)
    (eligible : eligibleForPromotion c r d h = true) : h = true := by
  simp [eligibleForPromotion, Bool.and_eq_true] at eligible
  exact eligible.2

example : eligibleForPromotion true true true true = true := by decide
example : eligibleForPromotion true true true false = false := by decide

/- 原文
第二十四条　机关、企业事业单位、社会团体和其他组织应当推行绿色办公，推广无纸化办公，优先采购节能、节水、可以循环利用和资源化利用的办公用品。
-/

/- 机关、企事业单位、社会团体和其他组织的办公用品采购。按条文所列节能、节水、可以循环利用和资源化利用特性判断优先采购条件。 -/
def preferredOfficeSupplies (energySaving waterSaving reusable recoverableAsResource : Bool) : Bool :=
  energySaving && waterSaving && reusable && recoverableAsResource

theorem conservationOfPreferredSupplies (e w u r : Bool)
    (h : preferredOfficeSupplies e w u r = true) : e = true ∧ w = true := by
  simp [preferredOfficeSupplies, Bool.and_eq_true] at h
  exact h.1.1

example : preferredOfficeSupplies true true true true = true := by decide
example : preferredOfficeSupplies true false true true = false := by decide

end LocalLaw.«贵州省».«六盘水市».«六盘水市城镇生活垃圾分类管理条例»
