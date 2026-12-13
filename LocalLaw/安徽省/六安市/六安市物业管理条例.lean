import Std

/- 《六安市物业管理条例》
六安市人民代表大会常务委员会 · 索引公布日 2022-12-02，施行日 2022-12-02
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
-/

namespace LocalLaw.«安徽省».«六安市».«六安市物业管理条例»

/- 原文
第三十六条　物业服务企业利用业主共用部位、共用设施设备从事广告等经营性活动以及利用业主共有的道路或者其他场地停放车辆的，公共经营收益、车辆停放费应当单独列账，前述收益扣除合理成本后，属于业主共有。
建立物业管理区域公共经营收益财务账目审计和公示制度。
-/

/- 物业企业利用业主共有资源所得的分别记账及收益归属。利用共用部位或设施设备经营，或利用共有道路及场地供车辆停放，适用分别记账及扣除合理成本后归业主共有的规则。 -/
def commonRevenueCompliant
    (isPropertyCompany commonSpaceBusiness commonSpaceParking separateAccount netOwnedInCommon : Bool) : Prop :=
  (isPropertyCompany = true ∧ (commonSpaceBusiness = true ∨ commonSpaceParking = true)) →
    separateAccount = true ∧ netOwnedInCommon = true

theorem sharedParking_requires_accounts_and_common_ownership
    {isPropertyCompany business parking separateAccount netOwnedInCommon : Bool}
    (h : commonRevenueCompliant isPropertyCompany business parking separateAccount netOwnedInCommon)
    (hc : isPropertyCompany = true) (hp : parking = true) :
    separateAccount = true ∧ netOwnedInCommon = true :=
  h ⟨hc, Or.inr hp⟩

example : commonRevenueCompliant true true false true true := by
  unfold commonRevenueCompliant
  decide

example : ¬ commonRevenueCompliant true false true true false := by
  unfold commonRevenueCompliant
  decide

/- 原文
第四十四条　物业保修期内，在保修范围内的物业共用部位、共用设施设备需要维修养护的，由物业服务企业告知建设单位；在保修范围内的业主自用部位和自用设备需要维修养护的，由业主告知建设单位，物业服务企业应当予以协助。物业服务合同另有约定的，依据合同约定。
-/

/- 无物业服务合同特别约定时的保修通知与协助。在保修期内、保修范围内且需要维修养护时，共用部分由物业服务企业告知建设单位，自用部分由业主告知且物业服务企业协助。合同另有约定时依约定。 -/
def defaultWarrantyCompliant
    (inPeriod inCoverage needsRepair contractOverrides commonPart
      companyNotified ownerNotified companyAssisted : Bool) : Prop :=
  (inPeriod = true ∧ inCoverage = true ∧ needsRepair = true ∧ contractOverrides = false) →
    (if commonPart then companyNotified = true
     else ownerNotified = true ∧ companyAssisted = true)

theorem privateRepair_requires_owner_notice_and_company_assistance
    {inPeriod inCoverage needsRepair contractOverrides companyNotified ownerNotified companyAssisted : Bool}
    (h : defaultWarrantyCompliant inPeriod inCoverage needsRepair contractOverrides false
      companyNotified ownerNotified companyAssisted)
    (hp : inPeriod = true) (hc : inCoverage = true) (hr : needsRepair = true)
    (ho : contractOverrides = false) :
    ownerNotified = true ∧ companyAssisted = true :=
  h ⟨hp, hc, hr, ho⟩

example : defaultWarrantyCompliant true true true true false false false false := by
  unfold defaultWarrantyCompliant
  decide

example : ¬ defaultWarrantyCompliant true true true false false false true false := by
  unfold defaultWarrantyCompliant
  decide

end LocalLaw.«安徽省».«六安市».«六安市物业管理条例»
