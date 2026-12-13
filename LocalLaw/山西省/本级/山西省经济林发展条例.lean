import Std

/- 《山西省经济林发展条例》
山西省人民代表大会常务委员会 · 索引公布日 2020-05-15，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
-/

namespace LocalLaw.«山西省».«本级».«山西省经济林发展条例»

/- 原文
第二十一条　鼓励实行经济林产业股份制经营模式，可以将经济林、生产工具、技术、资金等要素入股，实行统一经营、风险共担、利益共享。
-/

/- 经济林产业股份制经营。股份制经营可以以经济林、生产工具、技术或资金等要素入股，实行统一经营、风险共担、利益共享 -/
inductive ExpressShareContribution where
  | economicForest | equipment | technology | funds

structure EconomicForestShareArrangement where
  contribution : ExpressShareContribution
  unifiedOperations : Bool
  sharedRisks : Bool
  sharedBenefits : Bool

def followsShareArrangement (arrangement : EconomicForestShareArrangement) : Bool :=
  arrangement.unifiedOperations && arrangement.sharedRisks && arrangement.sharedBenefits

theorem technologyShareUsesCommonArrangement (unifiedOperations sharedRisks sharedBenefits : Bool) :
    followsShareArrangement ⟨.technology, unifiedOperations, sharedRisks, sharedBenefits⟩ = true ↔
      unifiedOperations = true ∧ sharedRisks = true ∧ sharedBenefits = true := by
  cases unifiedOperations <;> cases sharedRisks <;> cases sharedBenefits <;> decide

example : followsShareArrangement ⟨.equipment, true, true, true⟩ = true := by decide
example : followsShareArrangement ⟨.funds, true, false, true⟩ = false := by decide

/- 原文
第二十二条　设区的市、县（市、区）人民政府可以采取政府购买服务的方式，支持有资质的扶贫造林专业合作社参与经济林发展。
鼓励企业、合作社牵头建设经济林基地，推行"企业+合作社+基地+农户"的经济林发展模式。
鼓励实行"专业技术服务队+合作社+农户"的经济林管理模式，实现经济林专业化、标准化管理。
专业技术服务队可以开展有偿技术服务。
-/

/- 政府购买服务支持经济林发展。设区的市或县级人民政府可以通过购买服务支持有资质的扶贫造林专业合作社参与经济林发展 -/
inductive PurchaseGovernmentLevel where
  | cityWithDistricts | countyLevel | other

def mayPurchaseForestrySupport (level : PurchaseGovernmentLevel)
    (isPovertyAlleviationAfforestationCooperative hasQualification : Bool) : Bool :=
  match level with
  | .cityWithDistricts | .countyLevel =>
    isPovertyAlleviationAfforestationCooperative && hasQualification
  | .other => false

theorem unqualifiedCooperativeOutsidePurchaseSupport
    (isPovertyAlleviationAfforestationCooperative : Bool) :
    mayPurchaseForestrySupport .cityWithDistricts
        isPovertyAlleviationAfforestationCooperative false = false ∧
      mayPurchaseForestrySupport .countyLevel
        isPovertyAlleviationAfforestationCooperative false = false := by
  cases isPovertyAlleviationAfforestationCooperative <;> decide

example : mayPurchaseForestrySupport .cityWithDistricts true true = true := by decide
example : mayPurchaseForestrySupport .other true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省经济林发展条例»
