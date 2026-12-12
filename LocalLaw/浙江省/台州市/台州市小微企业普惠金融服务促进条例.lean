import Std

/- 《台州市小微企业普惠金融服务促进条例》
台州市人民代表大会常务委员会 · 索引公布日 2023-05-31，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
-/

namespace LocalLaw.«浙江省».«台州市».«台州市小微企业普惠金融服务促进条例»

/- 原文
第十九条　鼓励银行业金融机构、地方金融组织提升外汇金融服务能力，为小微企业提供便利化的跨境投融资和结算服务，创新汇率避险产品、降低汇率避险成本，引导小微企业提高抵御汇率波动风险能力。
-/

/- 外汇金融服务的鼓励对象。编码银行业金融机构和地方金融组织提供的两类便利化服务，即面向小微企业的跨境投融资和结算。 -/
inductive ForeignExchangeProvider where
  | bankInstitution | localFinancialOrganization | other

inductive ForeignExchangeService where
  | crossBorderInvestmentFinancing | crossBorderSettlement | other

def encouragedCrossBorderService (provider : ForeignExchangeProvider)
    (smallOrMicroClient convenient : Bool) (service : ForeignExchangeService) : Bool :=
  let coveredProvider := match provider with
    | .bankInstitution | .localFinancialOrganization => true
    | .other => false
  let coveredService := match service with
    | .crossBorderInvestmentFinancing | .crossBorderSettlement => true
    | .other => false
  smallOrMicroClient && convenient && coveredProvider && coveredService

theorem otherCustomersOutsideCrossBorderEncouragement
    (provider : ForeignExchangeProvider) (convenient : Bool)
    (service : ForeignExchangeService) :
    encouragedCrossBorderService provider false convenient service = false := rfl

example : encouragedCrossBorderService .localFinancialOrganization true true
    .crossBorderSettlement = true := rfl

example : encouragedCrossBorderService .other true true
    .crossBorderInvestmentFinancing = false := rfl

/- 原文
第三十条　支持非政府性融资担保机构规范可持续发展，鼓励非政府性融资担保机构与政府性融资担保、再担保机构合作开展小微企业政策性融资担保业务。
非政府性融资担保机构与政府性融资担保机构、再担保机构依法平等享有风险补偿和担保费用补贴。
-/

/- 风险补偿和担保费用补贴的平等享有。对非政府性融资担保机构、政府性融资担保机构与再担保机构，分别按依法具备的资格判断风险补偿与担保费补贴。 -/
inductive GuaranteeProvider where
  | nonGovernmentGuarantee | governmentGuarantee | reGuarantee | other

def guaranteeSupport (provider : GuaranteeProvider)
    (lawfulRiskCompensation lawfulFeeSubsidy : Bool) : Bool × Bool :=
  match provider with
  | .nonGovernmentGuarantee | .governmentGuarantee | .reGuarantee =>
    (lawfulRiskCompensation, lawfulFeeSubsidy)
  | .other => (false, false)

theorem equalTreatmentUnderSameEligibility (riskCompensation feeSubsidy : Bool) :
    guaranteeSupport .nonGovernmentGuarantee riskCompensation feeSubsidy =
      guaranteeSupport .governmentGuarantee riskCompensation feeSubsidy := rfl

example : guaranteeSupport .reGuarantee true true = (true, true) := rfl
example : guaranteeSupport .nonGovernmentGuarantee true false = (true, false) := rfl

end LocalLaw.«浙江省».«台州市».«台州市小微企业普惠金融服务促进条例»
