import Std

/- 《邯郸市城市供热用热条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市城市供热用热条例»

/- 原文
第二十四条　供热设施具备分户关闭条件的，在不影响其他热用户正常用热和共用供热设施安全运行的前提下，热用户要求整个供热期暂停供热或者恢复用热的，应当在供热开始之日起三十日前到供热单位办理相应手续，供热单位应当采取措施满足符合条件用户的暂停供热或者恢复用热要求。
-/

/- 整个供热期暂停或恢复的办理条件。以符合日期顺序的提前天数表示手续办理期限，并分别记录分户关闭能力、两项不影响条件及请求是否涵盖整个供热期 -/
def wholeSeasonHeatRequestEligible
    (separateShutoff otherUsersUnaffected sharedFacilitiesUnaffected wholeSeason : Bool)
    (daysBeforeHeating : Nat) : Prop :=
  separateShutoff = true ∧ otherUsersUnaffected = true ∧ sharedFacilitiesUnaffected = true ∧
  wholeSeason = true ∧ 30 ≤ daysBeforeHeating

theorem wholeSeasonRequestRemainsEligibleEarlier (separate users shared whole : Bool)
    (days earlierDays : Nat) (earlier : days ≤ earlierDays)
    (h : wholeSeasonHeatRequestEligible separate users shared whole days) :
    wholeSeasonHeatRequestEligible separate users shared whole earlierDays := by
  rcases h with ⟨hs, hu, hf, hw, ht⟩
  exact ⟨hs, hu, hf, hw, Nat.le_trans ht earlier⟩

example : wholeSeasonHeatRequestEligible true true true true 30 := by
  unfold wholeSeasonHeatRequestEligible
  decide

example : ¬ wholeSeasonHeatRequestEligible true true true true 29 := by
  unfold wholeSeasonHeatRequestEligible
  decide

example : ¬ wholeSeasonHeatRequestEligible true false true true 40 := by
  unfold wholeSeasonHeatRequestEligible
  decide

/- 原文
第三十六条　居民热用户应当按照城市供热期计交热费。
非居民热用户有特殊供热需求的，供热期限、用热方式以及热费核算，由供需双方在合同中约定，约定的最高热费不得超过城市供热期热费。
-/

/- 非居民特殊供热合同最高热费。对适用该款的非居民特殊需求，以同一货币单位比较约定的最高热费与城市供热期热费 -/
def specialNonresidentialFeeWithinCap (seasonFee agreedMaximum : Nat) : Prop :=
  agreedMaximum ≤ seasonFee

theorem lowerAgreedMaximumStaysWithinHeatingCap (seasonFee agreedMaximum lowered : Nat)
    (withinCap : specialNonresidentialFeeWithinCap seasonFee agreedMaximum)
    (reduced : lowered ≤ agreedMaximum) :
    specialNonresidentialFeeWithinCap seasonFee lowered :=
  Nat.le_trans reduced withinCap

example : specialNonresidentialFeeWithinCap 1000 1000 := by
  unfold specialNonresidentialFeeWithinCap
  decide

example : ¬ specialNonresidentialFeeWithinCap 1000 1001 := by
  unfold specialNonresidentialFeeWithinCap
  decide

end LocalLaw.«河北省».«邯郸市».«邯郸市城市供热用热条例»
