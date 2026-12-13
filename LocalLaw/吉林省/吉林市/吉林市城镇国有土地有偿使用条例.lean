import Std

/- 《吉林市城镇国有土地有偿使用条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市城镇国有土地有偿使用条例»

/- 原文
第二十五条　国有土地租赁，可采取招标、拍卖或者协议的方式。
采取协议租赁国有土地的租金，不得低于租赁底价和政府公布的基准地价折算的最低租金标准。
-/

/- 协议租赁国有土地的租金下限。协议租金同时受租赁底价和按政府公布基准地价折算的最低租金标准约束。 -/
def agreedRentMeetsFloors (rent leaseFloor convertedFloor : Nat) : Prop :=
  leaseFloor ≤ rent ∧ convertedFloor ≤ rent

theorem rent_meets_maximum_floor (rent leaseFloor convertedFloor : Nat) :
    agreedRentMeetsFloors rent leaseFloor convertedFloor ↔ max leaseFloor convertedFloor ≤ rent := by
  exact Nat.max_le.symm

example : agreedRentMeetsFloors 120 100 120 := by unfold agreedRentMeetsFloors; decide
example : ¬ agreedRentMeetsFloors 110 100 120 := by unfold agreedRentMeetsFloors; decide

/- 原文
第二十九条　因社会公共利益的需要，政府依照法律程序提前收回承租土地使用权的，应在收回前由自然资源主管部门以书面形式通知土地使用者，同时在租赁地块范围内进行公告，并对土地使用者给予相应补偿。
-/

/- 政府为公共利益依法提前收回承租土地使用权时的手续。自然资源主管部门须在收回前书面通知土地使用者，同时在地块内公告，并给予补偿。 -/
def recoveryProcedure (writtenNoticeBeforeRecovery simultaneousPostingInParcel compensation : Bool) : Prop :=
  writtenNoticeBeforeRecovery = true ∧ simultaneousPostingInParcel = true ∧ compensation = true

theorem recovery_requires_notice_and_posting {notice posting compensation : Bool}
    (h : recoveryProcedure notice posting compensation) : notice = true ∧ posting = true :=
  ⟨h.1, h.2.1⟩

example : recoveryProcedure true true true := by unfold recoveryProcedure; decide
example : ¬ recoveryProcedure true false true := by unfold recoveryProcedure; decide

end LocalLaw.«吉林省».«吉林市».«吉林市城镇国有土地有偿使用条例»


/- 《吉林市城镇国有土地有偿使用条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市城镇国有土地有偿使用条例».Extra2

/- 原文
第二条　凡本市城镇范围内国有土地的有偿使用和管理，均适用于本条例。
-/

/- 适用范围。本市城镇范围内国有土地有偿使用和管理受本条例约束。 -/
inductive LandActivity where
  | paidUse | paidUseManagement | other
  deriving DecidableEq
def paidLandRuleApplies (urban stateOwned : Bool) (activity : LandActivity) : Bool :=
  urban && stateOwned && (activity != .other)
theorem urbanLandManagementCoveredIff (urban stateOwned : Bool) :
    paidLandRuleApplies urban stateOwned .paidUseManagement = true ↔ urban = true ∧ stateOwned = true := by
  simp [paidLandRuleApplies, Bool.and_eq_true]
example : paidLandRuleApplies true true .paidUse = true := by decide
example : paidLandRuleApplies true false .paidUse = false := by decide

/- 原文
第三条　本市城镇范围内的国有土地，除法律、行政法规规定可以批准划拨使用的以外，一律实行有偿使用。
-/

/- 有偿使用与划拨例外。城镇国有土地原则上有偿使用，法律、行政法规允许批准划拨时适用例外。 -/
def paidLandUseRequired (urban stateOwned statutoryAllocationApproval regulatoryAllocationApproval : Bool) : Bool :=
  urban && stateOwned && !(statutoryAllocationApproval || regulatoryAllocationApproval)
theorem paidUseAllocationException (statutoryAllocationApproval regulatoryAllocationApproval : Bool) :
    paidLandUseRequired true true statutoryAllocationApproval regulatoryAllocationApproval = true ↔
    statutoryAllocationApproval = false ∧ regulatoryAllocationApproval = false := by
  cases statutoryAllocationApproval <;> cases regulatoryAllocationApproval <;> decide
example : paidLandUseRequired true true false false = true := by decide
example : paidLandUseRequired true true false true = false := by decide

/- 原文
第四十条　土地使用权出租时，地上建筑物、其它附着物随之出租；地上建筑物、其它附着物出租时，其使用范围内的土地使用权随之出租。
-/

/- 出租的随同关系。土地使用权与地上建筑物、附着物相互随同出租；由地上物触发时限于其使用范围内的土地使用权。 -/
def landBundleLease (landRightPrimary abovegroundPrimary withinUseArea isAttachment : Bool) : Bool × Bool :=
  (abovegroundPrimary && withinUseArea, landRightPrimary && isAttachment)
theorem landBundleLeaseWithinUseArea (landRightPrimary abovegroundPrimary withinUseArea isAttachment : Bool) :
    (landBundleLease landRightPrimary abovegroundPrimary withinUseArea isAttachment).1 = true ↔
    abovegroundPrimary = true ∧ withinUseArea = true := by
  simp [landBundleLease, Bool.and_eq_true]
example : landBundleLease false true true false = (true, false) := by decide
example : landBundleLease false true false false = (false, false) := by decide
example : landBundleLease true false false true = (false, true) := by decide

/- 原文
第四十四条　土地使用权抵押时，地上建筑物、其它附着物随之抵押；地上建筑物、其它附着物抵押时，其使用范围内的土地使用权随之抵押。
-/

/- 抵押的随同关系。土地使用权与地上建筑物、附着物相互随同抵押；由地上物触发时限于其使用范围内的土地使用权。 -/
def landBundleMortgage (landRightPrimary abovegroundPrimary withinUseArea isAttachment : Bool) : Bool × Bool :=
  (abovegroundPrimary && withinUseArea, landRightPrimary && isAttachment)
theorem landBundleMortgageWithinUseArea (landRightPrimary abovegroundPrimary withinUseArea isAttachment : Bool) :
    (landBundleMortgage landRightPrimary abovegroundPrimary withinUseArea isAttachment).1 = true ↔
    abovegroundPrimary = true ∧ withinUseArea = true := by
  simp [landBundleMortgage, Bool.and_eq_true]
example : landBundleMortgage false true true false = (true, false) := by decide
example : landBundleMortgage false true false false = (false, false) := by decide
example : landBundleMortgage true false false true = (false, true) := by decide

/- 原文
第六十二条　本条例自公告之日起施行。
-/

/- 施行日。原文自公告之日起施行；档案版本公布和施行日期均为2025年4月15日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def landRegulationEffective (announcement day : Nat) : Bool := decide (announcement ≤ day)
theorem landRegulationEffectiveBoundary (dayBefore : Nat) :
    landRegulationEffective (dayBefore + 1) (dayBefore + 1) = true ∧
    landRegulationEffective (dayBefore + 1) dayBefore = false := by
  simp [landRegulationEffective]
example : landRegulationEffective 20250415 20250415 = true := by decide
example : landRegulationEffective 20250415 20250414 = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市城镇国有土地有偿使用条例».Extra2
