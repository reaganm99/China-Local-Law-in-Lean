import Std

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
克孜勒苏柯尔克孜自治州人民代表大会常务委员会 · 索引公布日 2022-08-24，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州城市供热管理条例»

/- 原文
第九条　州、县（市）人民政府住房和城乡建设主管部门应当会同有关部门，依据国民经济和社会发展规划、国土空间规划，组织编制本行政区域城市供热专项规划，报本级人民政府批准后组织实施。
经批准的城市供热专项规划，任何单位和个人不得擅自变更；确需变更的，应当依法报原批准机关批准。
-/

/- 经批准的城市供热专项规划变更。确需变更已经批准的专项规划时，应依法报原批准机关批准。 -/
def heatingPlanChange (necessary submittedLawfully originalAuthorityApproved : Bool) :
    Bool :=
  necessary && submittedLawfully && originalAuthorityApproved

theorem other_authority_cannot_approve_heating_plan_change (submittedLawfully : Bool) :
    heatingPlanChange true submittedLawfully false = false := by
  cases submittedLawfully <;> rfl

example : heatingPlanChange true true true = true := rfl
example : heatingPlanChange false true true = false := rfl

/- 原文
第三十二条　具备分户控制条件的热用户可以在每年9月15日前申请停热或者恢复用热。供热企业应当办理相应手续，不得设置限制条件拒绝办理停热或者恢复用热手续。
办理停热的热用户应当在供热期开始前向供热企业交纳供热设施运行基础费，供热设施运行基础费不得超过应交纳热费的50％。
-/

/- 停热或恢复申请及停热基础费。具备分户控制条件的热用户可在九月十五日前提出申请。办理停热的，基础费应在供热期开始前交纳，金额不超过应交热费的一半。 -/
def eligibleHeatingServiceApplication (individualControl : Bool) (month day : Nat) :
    Bool :=
  individualControl && (decide (month < 9) || (decide (month = 9) && decide (day < 15)))

def compliantSuspendedHeatingBaseFee (paidBeforeHeatingSeason : Bool)
    (baseFee requiredHeatingFee : Nat) : Bool :=
  paidBeforeHeatingSeason && decide (2 * baseFee ≤ requiredHeatingFee)

theorem half_heating_charge_meets_base_fee_cap (baseFee : Nat) :
    compliantSuspendedHeatingBaseFee true baseFee (2 * baseFee) = true := by
  simp [compliantSuspendedHeatingBaseFee]

example : eligibleHeatingServiceApplication true 9 14 = true := by decide
example : eligibleHeatingServiceApplication true 9 15 = false := by decide
example : compliantSuspendedHeatingBaseFee true 50 100 = true := by decide
example : compliantSuspendedHeatingBaseFee true 51 100 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州城市供热管理条例»
