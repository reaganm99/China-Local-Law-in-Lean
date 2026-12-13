import Std

/- 《福州市经济技术开发区条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612861d79320eb
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
-/

namespace LocalLaw.«福建省».«福州市».«福州市经济技术开发区条例»

/- 原文
第二条　 
经中华人民共和国国务院批准，在福州市马尾设立福州市经济技术开发区(简称开发区)。开发区内设台商投资区、科技园区和保税区，享受国家优惠政策。
-/

/- 所列实体条件及程序。国务院批准在马尾设立开发区，区内设台商投资区、科技园区和保税区，适用国家优惠政策。 -/
def maweiZoneStructure (stateCouncilApproved isMawei : Bool) (area : Nat) : Bool × Bool :=
  let established := stateCouncilApproved && isMawei
  (established && decide (1 ≤ area ∧ area ≤ 3), established)
theorem maweiZoneStructure_rule : maweiZoneStructure true true 4 = (false, true) := by decide
example : maweiZoneStructure true true 3 = (true, true) := by decide
example : maweiZoneStructure true false 2 = (false, false) := by decide

/- 原文
第八条　 
国内外投资者在开发区内的企业自主权、资产、应得利润和其他合法权益，受中华人民共和国法律、法规和本条例的保护。
-/

/- 所列实体条件及程序。国内外投资者在开发区内的企业自主权、资产、应得利润和其他合法权益受保护。 -/
def protectedInvestorInterest (isInvestor inZone lawfulOther : Bool) (interest : Nat) : Bool :=
  isInvestor && inZone && (decide (1 ≤ interest ∧ interest ≤ 3) || (interest == 4 && lawfulOther))
theorem protectedInvestorInterest_rule : protectedInvestorInterest true true true 4 = true := by decide
example : protectedInvestorInterest true true true 4 = true := by decide
example : protectedInvestorInterest true true false 4 = false := by decide

/- 原文
第十二条　 
从事港口、码头建设的中外合资经营企业，经营期在十五年以上，经企业申请，税务机关批准，从开始获利的年度起，第一年至第五年免征企业所得税，第六年至第十年减半征收企业所得税。
-/

/- 所列实体条件及程序。港口码头建设中外合资企业经营期至少十五年，经申请及税务机关批准，从首次获利年度起前五年免征、后五年减半。返回免征、减半两项标记。 -/
def portIncomeTaxRelief (qualifyingPortJointVenture applied approved : Bool) (term profitYear : Nat) : Bool × Bool :=
  let eligible := qualifyingPortJointVenture && applied && approved && decide (15 ≤ term)
  (eligible && decide (1 ≤ profitYear ∧ profitYear ≤ 5),
   eligible && decide (6 ≤ profitYear ∧ profitYear ≤ 10))
theorem portIncomeTaxRelief_rule : portIncomeTaxRelief true true true 15 10 = (false, true) ∧ portIncomeTaxRelief true true true 15 11 = (false, false) := by decide
example : portIncomeTaxRelief true true true 15 5 = (true, false) := by decide
example : portIncomeTaxRelief true true true 15 6 = (false, true) := by decide

/- 原文
第十三条　  外商投资企业免征地方所得税。
-/

/- 所列实体条件及程序。企业属于外商投资企业时，地方所得税免征。 -/
def localIncomeTaxExempt (foreignInvested : Bool) : Bool :=
  foreignInvested == true
theorem localIncomeTaxExempt_rule : localIncomeTaxExempt true = true := by decide
example : localIncomeTaxExempt true = true := by decide
example : localIncomeTaxExempt false = false := by decide

/- 原文
第十八条　 
从事信贷、租赁等业务的外商投资企业可根据实际需要，经税务机关批准，逐年按年末放款余额(不含银行间拆借)或者年末应收帐款、应收票据款等应收款项的余额，计提不超过3%的坏帐准备金，从该年度应纳税所得额中扣除。外商投资企业实际发生的并经当地税务机关审核认可的坏帐损失，超过上一年度计提的坏帐准备部分，可列为当期损失。
-/

/- 所列实体条件及程序。按年末合格余额计提的扣除须具业务资格、实际需要、税务批准且不超过百分之三。经当地税务认可的实际损失仅超出上年度准备部分可列当期损失。 -/
def badDebtTreatment (eligibleBusiness needed approved recognized : Bool) (balance reserve actualLoss priorReserve : Nat) : Bool × Nat :=
  (eligibleBusiness && needed && approved && decide (100 * reserve ≤ 3 * balance),
   if recognized then actualLoss - priorReserve else 0)
theorem badDebtTreatment_rule (eligible needed approved : Bool) (balance reserve loss prior : Nat) : (badDebtTreatment eligible needed approved false balance reserve loss prior).2 = 0 := rfl
example : badDebtTreatment true true true true 100 3 9 4 = (true, 5) := by decide
example : badDebtTreatment true true true false 100 4 9 4 = (false, 0) := by decide

/- 原文
第二十二条　 
开发区内企业自营或者委托外贸企业代理出口自产货物，除另有规定外，增值税一律实行免抵退。增值税小规模纳税人出口自产货物免征增值税。生产企业出口自产的属于应征消费税的产品，免征消费税。
-/

/- 所列实体条件及程序。免抵退适用开发区内企业自营或委托外贸企业代理出口自产货物且无另行规定的情形。小规模纳税人出口自产货物免增值税，生产企业出口自产应税品免消费税。 -/
def exportTaxTreatment (inZone ownExports authorizedExportRoute otherRule smallVatPayer producer excisable : Bool) : Bool × Bool × Bool :=
  (inZone && ownExports && authorizedExportRoute && !otherRule,
   ownExports && smallVatPayer, ownExports && producer && excisable)
theorem exportTaxTreatment_rule : exportTaxTreatment true true true false true true true = (true, true, true) := by decide
example : exportTaxTreatment true true true false true true true = (true, true, true) := by decide
example : exportTaxTreatment true true true true false true true = (false, false, true) := by decide

/- 原文
第二十四条　 
开发区企业除享受本条例规定的优惠外，还可以享受法律、法规和省、市人民政府规定的其他有关优惠待遇。
-/

/- 所列实体条件及程序。开发区企业可依法律、法规及省和市人民政府规定享受其他有关优惠。 -/
def additionalIncentiveSource (zoneEnterprise relevant : Bool) (source : Nat) : Bool :=
  zoneEnterprise && relevant && decide (1 ≤ source ∧ source ≤ 4)
theorem additionalIncentiveSource_rule : additionalIncentiveSource true true 4 = true := by decide
example : additionalIncentiveSource true true 4 = true := by decide
example : additionalIncentiveSource true false 2 = false := by decide

/- 原文
第二十五条　 
国内外投资者兴办各项企业，可直接向开发区工商行政管理机关申请办理登记注册，并向海关、商检、银行、税务等有关机关办理登记手续。
-/

/- 所列实体条件及程序。在开发区内兴办企业的国内外投资者可直接向开发区工商行政管理机关申请注册，并需向海关、商检、银行、税务等有关机关登记。 -/
def directEnterpriseRegistration (investor establishingEnterprise : Bool) (office : Nat) : Bool × Bool :=
  let eligible := investor && establishingEnterprise
  (eligible && office == 1, eligible && decide (2 ≤ office ∧ office ≤ 5))
theorem directEnterpriseRegistration_rule : directEnterpriseRegistration true true 1 = (true, false) := by decide
example : directEnterpriseRegistration true true 1 = (true, false) := by decide
example : directEnterpriseRegistration true true 5 = (false, true) := by decide

/- 原文
第二十九条　  开发区内的企业经批准，可向社会发行债券和股票。
-/

/- 所列实体条件及程序。开发区内企业经批准可向社会发行债券和股票。 -/
def publicSecuritiesPermitted (zoneEnterprise approved : Bool) : Bool :=
  zoneEnterprise && approved
theorem publicSecuritiesPermitted_rule : publicSecuritiesPermitted true true = true := by decide
example : publicSecuritiesPermitted true true = true := by decide
example : publicSecuritiesPermitted true false = false := by decide

/- 原文
第三十七条　  福州保税区条例另行制定。
-/

/- 所列实体条件及程序。福州保税区条例另行制定。 -/
def separateBondedZoneLegislation (instrument : String) : Bool :=
  instrument == "福州保税区条例"
theorem separateBondedZoneLegislation_rule : separateBondedZoneLegislation "福州保税区条例" = true := by decide
example : separateBondedZoneLegislation "福州保税区条例" = true := by decide
example : separateBondedZoneLegislation "福州市经济技术开发区条例" = false := by decide

/- 原文
第三十八条　 
本条例自公布之日起施行。1986年12月12日省人大常委会批准的《福州市经济技术开发区条例》同时废止。
-/

/- 所列实体条件及程序。本条例在公布日开始施行，1986年12月12日批准的前条例于同日废止。以公布日序数为参数。 -/
def commencementAndRepeal (publicationDay queriedDay : Nat) : Bool × Bool :=
  let starts := decide (publicationDay ≤ queriedDay)
  (starts, starts)
theorem commencementAndRepeal_rule (publicationDay queriedDay : Nat) : (commencementAndRepeal publicationDay queriedDay).1 = (commencementAndRepeal publicationDay queriedDay).2 := rfl
example : commencementAndRepeal 100 100 = (true, true) := by decide
example : commencementAndRepeal 100 99 = (false, false) := by decide

/- 原文
第三十九条　  本条例的应用解释权属福州市人民政府。
-/

/- 所列实体条件及程序。福州市人民政府行使本条例应用解释权。 -/
def applicationInterpretationAuthority (authority : String) : Bool :=
  authority == "福州市人民政府"
theorem applicationInterpretationAuthority_rule : applicationInterpretationAuthority "福州市人民政府" = true := by decide
example : applicationInterpretationAuthority "福州市人民政府" = true := by decide
example : applicationInterpretationAuthority "福州市人大常委会" = false := by decide

end LocalLaw.«福建省».«福州市».«福州市经济技术开发区条例»
