import Std

/-
《北京经济技术开发区条例》 · 1995年4月14日通过，1995年6月1日起施行
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
-/

namespace LocalLaw.«北京市».«经济技术开发区»

/- 原文
第十一条
本市有关部门在开发区设立分支机构，必须经开发区管委会同意，并报市人民政府批准。
-/

-- 适用于本市有关部门在开发区设立分支机构。市政府批准参数表示已报请并获得批准。
@[reducible]
def branchMeetsApprovalRequirements (committeeConsent cityApproval : Bool) : Prop :=
  committeeConsent = true ∧ cityApproval = true

theorem branchRequiresBothApprovals {committeeConsent cityApproval : Bool}
    (h : branchMeetsApprovalRequirements committeeConsent cityApproval) :
    committeeConsent = true ∧ cityApproval = true := h

example : branchMeetsApprovalRequirements true true := by decide
example : ¬ branchMeetsApprovalRequirements true false := by decide
example : ¬ branchMeetsApprovalRequirements false true := by decide

end LocalLaw.«北京市».«经济技术开发区»


/- 《北京经济技术开发区条例》
北京市人民代表大会常务委员会 · 国家库快照版本 2c90e5bb6200722a0164882eac9002eb
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
-/

namespace LocalLaw.«北京市».«本级».«北京经济技术开发区条例».Extra4

/- 原文
第四条　在开发区不得兴办技术落后、设备陈旧、未达到国家和本市有关环境保护标准的项目以及国家和本市禁止的其他项目。
-/

/- 开发区禁止设立的项目。开发区禁止兴办技术落后、设备陈旧、环保不达标或国家和本市禁止项目 -/
def developmentProjectBanned (inZone outdatedTech obsoleteEquipment environmentalFailure otherwiseBanned : Bool) : Bool :=
  inZone && (outdatedTech || obsoleteEquipment || environmentalFailure || otherwiseBanned)

theorem developmentProjectBanTest :
    developmentProjectBanned true false false true false = true := by decide

example : developmentProjectBanned true false true false false = true := by decide
example : developmentProjectBanned true false false false false = false := by decide

/- 原文
第二十条　开发区的生产、经营和生活所需水、电、燃气、热力，纳入本市计划，保证供应。
-/

/- 开发区水电等供给保障。开发区为生活或生产经营所需的水、电、燃气和热力纳入本市计划保障 -/
def developmentUtilitiesGuaranteed (zone listedUtility productiveBusinessUse livingUse : Bool) : Bool :=
  zone && listedUtility && (productiveBusinessUse || livingUse)

theorem developmentUtilitiesCoverage :
    developmentUtilitiesGuaranteed true true true false = true ∧
    developmentUtilitiesGuaranteed true true false true = true := by decide

example : developmentUtilitiesGuaranteed true true false true = true := by decide
example : developmentUtilitiesGuaranteed true true false false = false := by decide

/- 原文
第二十二条　开发区的新增财政收入，自1995年起，五年内全部返还开发区，专项用于开发区建设。
-/

/- 新增收入专项返还期。自1995年起连续五年新增财政收入全部返还开发区专项建设 -/
def developmentRevenueReturn (inZoneIncrement : Bool) (year : Nat) : Bool :=
  inZoneIncrement && decide (1995 ≤ year ∧ year < 2000)

theorem developmentRevenuePeriod :
    developmentRevenueReturn true 1999 = true ∧ developmentRevenueReturn true 2000 = false := by decide

example : developmentRevenueReturn true 1995 = true := by decide
example : developmentRevenueReturn true 1994 = false := by decide

/- 原文
第二十三条　华侨和香港、澳门、台湾同胞在开发区投资兴办企业，除国家另有规定外，享受本条例给予外商投资企业的优惠待遇。
-/

/- 列举投资者优惠范围。列明投资者在开发区投资兴办企业，国家无另外规定时参照外商投资企业优惠 -/
def developmentInvestorPreference (eligibleInvestor enterpriseInZone nationalException : Bool) : Bool :=
  eligibleInvestor && enterpriseInZone && !nationalException

theorem developmentInvestorNationalException :
    developmentInvestorPreference true true true = false := by decide

example : developmentInvestorPreference true true false = true := by decide
example : developmentInvestorPreference true false false = false := by decide

end LocalLaw.«北京市».«本级».«北京经济技术开发区条例».Extra4
