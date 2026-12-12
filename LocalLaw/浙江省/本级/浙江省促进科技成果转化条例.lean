import Std

/- 《浙江省促进科技成果转化条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-09-30
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
-/

namespace LocalLaw.«浙江省».«本级».«浙江省促进科技成果转化条例»

/- 原文
第三十六条　政府设立的研究开发机构、高等院校可以将科技成果作价投资或者作为注册资本，享有相应的资产权利，承担相应责任，并指定所属专业部门统一管理科技成果作价形成的资产。
-/

/- 政府设立的研发机构、高等院校以科技成果作价。成果作价投资或作为注册资本形成的资产由所属指定专业部门统一管理。 -/
def unifiedAssetManagementRequired
    (eligibleInstitution pricedInvestment registeredCapital : Bool) : Bool :=
  eligibleInstitution && (pricedInvestment || registeredCapital)

theorem capitalization_requires_unified_management (investment capital : Bool)
    (h : investment = true ∨ capital = true) :
    unifiedAssetManagementRequired true investment capital = true := by
  rcases h with h | h <;> simp [unifiedAssetManagementRequired, h]

example : unifiedAssetManagementRequired true false true = true := rfl
example : unifiedAssetManagementRequired true false false = false := rfl

/- 原文
第四十一条　政府设立的研究开发机构、高等院校以市场委托或者政府采购方式取得的技术开发以及在科技成果转化工作中开展的技术咨询、技术服务、技术培训等技术活动收入，纳入单位财务管理，按照协议约定扣除经费支出后，可以根据本单位规定对完成项目的科技人员给予奖励。
前款规定的奖励支出计入当年本单位工资总额，但不受本单位绩效工资总额限制、不纳入本单位绩效工资总额基数。
-/

/- 政府设立的研发机构、高等院校以规定技术活动收入奖励项目科技人员。适用技术活动收入纳入单位财务管理，按协议扣除经费后可以依单位规定奖励项目完成人。 -/
def qualifyingReward
    (eligibleInstitution coveredRevenue costsDeducted permittedByInstitution projectCompleter : Bool) :
    Bool :=
  eligibleInstitution && coveredRevenue && costsDeducted &&
    permittedByInstitution && projectCompleter

structure Article41PayrollTreatment where
  countsInCurrentYearWageTotal : Bool
  subjectToPerformancePayCap : Bool
  includedInPerformancePayBase : Bool

def rewardPayrollTreatment (articleReward : Bool) : Option Article41PayrollTreatment :=
  if articleReward then some ⟨true, false, false⟩ else none

theorem qualifying_reward_counts_in_current_wages
    (eligibleInstitution coveredRevenue costsDeducted permittedByInstitution projectCompleter : Bool)
    (h : qualifyingReward eligibleInstitution coveredRevenue costsDeducted
      permittedByInstitution projectCompleter = true) :
    rewardPayrollTreatment (qualifyingReward eligibleInstitution coveredRevenue costsDeducted
      permittedByInstitution projectCompleter) = some ⟨true, false, false⟩ := by
  simp [h, rewardPayrollTreatment]

example : qualifyingReward true true false true true = false := rfl
example : qualifyingReward true true true true true = true := rfl

end LocalLaw.«浙江省».«本级».«浙江省促进科技成果转化条例»
