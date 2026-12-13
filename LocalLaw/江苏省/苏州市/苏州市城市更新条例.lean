import Std

/- 《苏州市城市更新条例》
苏州市人民代表大会 · 索引公布日 2025-04-09，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市城市更新条例»

/- 原文
第二十八条　城市更新项目涉及公有房屋的，经市、县级市（区）人民政府同意，符合条件的实施主体可以归集公有房屋承租权。
公有房屋所有权人可以通过回购承租权、房屋置换等方式，归集公有房屋承租权，实施城市更新。
-/

/- 涉及公有房屋的城市更新项目。符合条件的实施主体须经相应人民政府同意，方可适用首款的承租权归集许可。 -/
def mayCollectPublicTenancies (publicHousing eligibleImplementer governmentConsent : Bool) : Bool :=
  publicHousing && eligibleImplementer && governmentConsent

theorem collection_denied_without_consent (publicHousing eligibleImplementer : Bool) :
    mayCollectPublicTenancies publicHousing eligibleImplementer false = false := by
  cases publicHousing <;> cases eligibleImplementer <;> decide

example : mayCollectPublicTenancies true true true = true := by decide
example : mayCollectPublicTenancies true false true = false := by decide

/- 原文
第三十五条　涉及低效产业用地的城市更新项目，土地使用权人满足自身需要后有节余土地且具备独立分宗条件的，在符合规划、安全、生态环境保护等要求的前提下，经依法批准后，可以对节余土地进行分割转让。
-/

/- 低效产业用地城市更新项目中的节余土地。满足自身需要后存在节余土地、具备独立分宗条件、符合相关要求且依法获批的，适用分割转让许可。 -/
def mayTransferSurplusIndustrialLand
    (lowEfficiencyUpdate surplusAfterOwnNeeds independentlyDivisible planningCompliant
      safetyCompliant environmentalCompliant otherRequirementsMet lawfullyApproved : Bool) : Bool :=
  lowEfficiencyUpdate && surplusAfterOwnNeeds && independentlyDivisible &&
    planningCompliant && safetyCompliant && environmentalCompliant &&
    otherRequirementsMet && lawfullyApproved

theorem surplus_transfer_requires_independent_parcel
    (divisible : Bool) :
    mayTransferSurplusIndustrialLand true true divisible true true true true true = divisible := by
  cases divisible <;> decide

example : mayTransferSurplusIndustrialLand true true true true true true true true = true := by decide
example : mayTransferSurplusIndustrialLand true true true true true true true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市城市更新条例»


/- 《苏州市城市更新条例》
苏州市人民代表大会 · 索引公布日 2025-04-09，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市城市更新条例».Extra36

/- 原文
第三十六条　涉及低效工业用地的城市更新项目，在符合国土空间详细规划、不改变土地用途的前提下，增加容积率和增建结建式地下空间不增收土地价款。
-/

/- 全文。低效工业用地更新符合规划且不改用途的，增容及增建所列地下空间不增收地价。 -/
def landPriceExemption36 (lowEfficiencyIndustrialRenewal conformsDetailedPlan useUnchanged increasedRatio integratedUndergroundAddition : Bool) : Bool := lowEfficiencyIndustrialRenewal && conformsDetailedPlan && useUnchanged && (increasedRatio || integratedUndergroundAddition)
theorem landPriceExemption36Positive : landPriceExemption36 true true true false true = true := rfl
example : landPriceExemption36 true true true false true = true := rfl
example : landPriceExemption36 true true false false true = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市城市更新条例».Extra36
