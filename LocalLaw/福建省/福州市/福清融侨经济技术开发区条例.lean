import Std

/- 《福清融侨经济技术开发区条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128657a262458
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
-/

namespace LocalLaw.«福建省».«福州市».«福清融侨经济技术开发区条例»

/- 原文
第二条　 
本条例适用于经中华人民共和国国务院批准设立的福清融侨经济技术开发区(含宏路中心区、洪宽工业村和康辉工业村)。
-/

/- 所列实体条件及程序。条例适用于国务院批准设立的开发区，含宏路中心区、洪宽工业村和康辉工业村。 -/
def rongqiaoZoneCoverage (stateCouncilApproved : Bool) (place : Nat) : Bool :=
  stateCouncilApproved && decide (1 ≤ place ∧ place ≤ 3)
theorem rongqiaoZoneCoverage_rule : rongqiaoZoneCoverage true 3 = true := by decide
example : rongqiaoZoneCoverage true 3 = true := by decide
example : rongqiaoZoneCoverage false 2 = false := by decide

/- 原文
第三条　 
福清融侨经济技术开发区(以下简称开发区)建立适应社会主义市场经济的新型管理体制，通过外引内联，引进国内外资金、先进技术和管理方式，以兴办技术密集型、资金密集型、出口创汇型的工业项目为主，鼓励发展高优创汇农业、兴办对外贸易企业和其他第三产业。
-/

/- 所列实体条件及程序。开发区建立适应社会主义市场经济的管理体制，引进境内外资金、先进技术和管理方式。技术密集、资金密集和出口创汇型工业项目列为主要发展对象。鼓励高优创汇农业、外贸企业和其他第三产业。本模型核对项目分类。 -/
def rongqiaoDevelopmentPriority (project : Nat) : Bool × Bool :=
  (decide (1 ≤ project ∧ project ≤ 3), decide (4 ≤ project ∧ project ≤ 6))
theorem rongqiaoDevelopmentPriority_rule : rongqiaoDevelopmentPriority 3 = (true, false) := by decide
example : rongqiaoDevelopmentPriority 3 = (true, false) := by decide
example : rongqiaoDevelopmentPriority 4 = (false, true) := by decide

/- 原文
第八条　 
国内外投资者在开发区内的投资、收益权和其他合法权益，受中华人民共和国的法律、法规保护。
-/

/- 所列实体条件及程序。国内外投资者在开发区内的投资、收益权及其他合法权益受保护。 -/
def protectedInvestmentInterest (investor inZone lawfulOther : Bool) (interest : Nat) : Bool :=
  investor && inZone && (decide (1 ≤ interest ∧ interest ≤ 2) || (interest == 3 && lawfulOther))
theorem protectedInvestmentInterest_rule : protectedInvestmentInterest true true false 2 = true := by decide
example : protectedInvestmentInterest true true false 2 = true := by decide
example : protectedInvestmentInterest true true false 3 = false := by decide

/- 原文
第十三条　 
投资者在开发区内兴办各类企业，除依法需要向开发区管委会提出申请，经审核转报或批准的外，可直接向工商行政管理机关申请办理登记注册，并向海关、商检、外汇、税务等有关机关办理登记手续。
-/

/- 所列实体条件及程序。投资者在开发区办企业，依法须经管委会审核转报或批准的应走该程序。其余可直接向工商机关申请，并向海关、商检、外汇、税务等有关机关登记。 -/
def enterpriseRegistrationRoute (zoneEntrepreneur committeeReviewRequired : Bool) : Bool × Bool × Bool :=
  (zoneEntrepreneur && committeeReviewRequired,
   zoneEntrepreneur && !committeeReviewRequired, zoneEntrepreneur)
theorem enterpriseRegistrationRoute_rule : enterpriseRegistrationRoute true false = (false, true, true) := by decide
example : enterpriseRegistrationRoute true false = (false, true, true) := by decide
example : enterpriseRegistrationRoute true true = (true, false, true) := by decide

/- 原文
第十七条　  开发区内企业经批准可向社会发行债券和股票。
-/

/- 所列实体条件及程序。开发区内企业经批准可向社会发行债券和股票。 -/
def publicSecuritiesPermitted (zoneEnterprise approved : Bool) : Bool :=
  zoneEnterprise && approved
theorem publicSecuritiesPermitted_rule (inZone : Bool) : publicSecuritiesPermitted inZone false = false := by cases inZone <;> rfl
example : publicSecuritiesPermitted true true = true := by decide
example : publicSecuritiesPermitted true false = false := by decide

/- 原文
第二十五条　 
从事港口码头建设的中外合资经营企业，经营期在15年以上，经企业申请，税务机关批准，从开始获利年度起，第一年至第五年免征企业所得税，第六年至第十年减半征收企业所得税。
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
第二十六条　  外商投资企业免征地方所得税。
-/

/- 所列实体条件及程序。企业属于外商投资企业时，地方所得税免征。 -/
def localIncomeTaxExempt (foreignInvested : Bool) : Bool :=
  foreignInvested == true
theorem localIncomeTaxExempt_rule : localIncomeTaxExempt true = true := by decide
example : localIncomeTaxExempt true = true := by decide
example : localIncomeTaxExempt false = false := by decide

/- 原文
第二十七条　 
外国企业在中国境内没有设立机构、场所，而有来源于开发区的股息、利息、租金、特许权使用费和其他所得，或虽有设立机构、场所，但上述所得与其机构、场所没有实际联系的，除依法可免征所得税的以外，均减按10%的税率征收所得税。其中，为科学研究、能源开发、发展交通事业、农牧业生产以及开发重要技术提供专有技术所得的特许权使用费，如技术先进或条件优惠的经国务院税务主管部门批准，可免征所得税。
-/

/- 所列实体条件及程序。外国企业的开发区来源所得没有境内机构场所或与境内机构场所无实际联系时，依法免税者免税，其余减按百分之十。专项用途专有技术特许权使用费在技术先进或条件优惠且经国务院税务主管部门批准时可免征。 -/
def zoneIncomeTaxTreatment (foreignZoneIncome hasDomesticSite linked statutoryExemption eligibleRoyalty advanced favorable approved : Bool) : Option Nat :=
  if foreignZoneIncome && (!hasDomesticSite || !linked) then
    if statutoryExemption || (eligibleRoyalty && (advanced || favorable) && approved) then some 0
    else some 10
  else none
theorem zoneIncomeTaxTreatment_rule : zoneIncomeTaxTreatment true false false false true true false true = some 0 := by decide
example : zoneIncomeTaxTreatment true true false false false false false false = some 10 := by decide
example : zoneIncomeTaxTreatment true true true false false false false false = none := by decide

/- 原文
第三十条　 
从事信贷、租赁等业务的外商投资企业可根据实际需要，经税务机关批准，逐年按年末放款余额(不含银行间拆借)或者年末应收帐款、应收票据款等应收款项的余额，计提不超过3%的坏帐准备金，从该年度应纳税所得额中扣除。外商投资企业实际发生的并经当地税务机关审核认可的坏帐损失，超过上一年计提的坏帐准备部分，可列为当期损失。
-/

/- 所列实体条件及程序。按年末合格余额计提的扣除须具业务资格、实际需要、税务批准且不超过百分之三。经当地税务认可的实际损失仅超出上年度准备部分可列当期损失。 -/
def badDebtTreatment (eligibleBusiness needed approved recognized : Bool) (balance reserve actualLoss priorReserve : Nat) : Bool × Nat :=
  (eligibleBusiness && needed && approved && decide (100 * reserve ≤ 3 * balance),
   if recognized then actualLoss - priorReserve else 0)
theorem badDebtTreatment_rule (eligible needed approved : Bool) (balance reserve loss prior : Nat) : (badDebtTreatment eligible needed approved false balance reserve loss prior).2 = 0 := rfl
example : badDebtTreatment true true true true 100 3 9 4 = (true, 5) := by decide
example : badDebtTreatment true true true false 100 4 9 4 = (false, 0) := by decide

/- 原文
第三十七条　 
开发区内企业除享受国家法律、法规和本条例规定的优惠待遇外，还可享受省、福州市及福清市人民政府规定的其他有关优惠待遇。
-/

/- 所列实体条件及程序。开发区企业还可享受省、福州市、福清市人民政府规定的其他有关优惠。 -/
def governmentIncentiveSource (zoneEnterprise relevant : Bool) (source : Nat) : Bool :=
  zoneEnterprise && relevant && decide (1 ≤ source ∧ source ≤ 3)
theorem governmentIncentiveSource_rule : governmentIncentiveSource true true 3 = true := by decide
example : governmentIncentiveSource true true 3 = true := by decide
example : governmentIncentiveSource true true 4 = false := by decide

end LocalLaw.«福建省».«福州市».«福清融侨经济技术开发区条例»
