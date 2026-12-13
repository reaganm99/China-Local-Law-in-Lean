import Std

/- 《福州保税区条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285e3f131d75
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
-/

namespace LocalLaw.«福建省».«福州市».«福州保税区条例»

/- 原文
第十条　 
转口贸易的货物在保税区内储存不得超过一年。如有特殊情况，经海关批准可适当延长，但延长期限最多不得超过一年。
-/

/- 保税区内转口贸易货物的储存期限。以月为单位，储存不超过十二个月，或者存在特殊情况且获海关批准、总储存时间不超过二十四个月。 -/
def reexportStorageAllowed (months : Nat) (specialCase customsApproved : Bool) : Prop :=
  months ≤ 12 ∨ (specialCase = true ∧ customsApproved = true ∧ months ≤ 24)

theorem longerStorageRequiresApprovedException
    {months : Nat} {specialCase customsApproved : Bool}
    (overOneYear : 12 < months)
    (allowed : reexportStorageAllowed months specialCase customsApproved) :
    specialCase = true ∧ customsApproved = true ∧ months ≤ 24 := by
  rcases allowed with ordinary | extended
  · exact False.elim ((Nat.not_le_of_lt overOneYear) ordinary)
  · exact extended

example : reexportStorageAllowed 12 false false := by
  unfold reexportStorageAllowed
  decide

example : reexportStorageAllowed 24 true true := by
  unfold reexportStorageAllowed
  decide

example : ¬ reexportStorageAllowed 13 true false := by
  unfold reexportStorageAllowed
  decide

example : ¬ reexportStorageAllowed 25 true true := by
  unfold reexportStorageAllowed
  decide

/- 原文
第三十二条　 
进出保税区的人员、运输工具和交通工具，凭管委会签发的长期或临时通行证，在指定的出入口通行；进出的货物、物品和运输工具还必须向海关申报，接受海关检查。
进出保税区的人员，其携带物品应以自用合理数量为限。
-/

/- 运输工具进出保税区。运输工具须凭管委会签发的长期或临时通行证从指定出入口通行，并向海关申报及接受海关检查。 -/
def transportCrossingCompliant
    (longTermPass temporaryPass designatedGate customsDeclared customsInspected : Bool) : Prop :=
  (longTermPass = true ∨ temporaryPass = true) ∧ designatedGate = true ∧
    customsDeclared = true ∧ customsInspected = true

theorem vehiclePassCannotReplaceInspection (longTermPass temporaryPass : Bool) :
    ¬ transportCrossingCompliant longTermPass temporaryPass true true false := by
  intro compliant
  exact Bool.noConfusion compliant.2.2.2

example : transportCrossingCompliant false true true true true := by
  unfold transportCrossingCompliant
  decide

example : ¬ transportCrossingCompliant true false false true true := by
  unfold transportCrossingCompliant
  decide

/- 原文
第三十三条　 
除经管委会批准并办理有关手续的特定人员外，其它人员不得在保税区内居住留宿。
-/

/- 保税区内居住留宿例外。属于特定人员范围、获管委会批准且办理有关手续，始符合本条许可例外。 -/
def overnightStayException (designated approved proceduresCompleted : Bool) : Prop :=
  designated = true ∧ approved = true ∧ proceduresCompleted = true

theorem committeeApprovalDoesNotSufficeForOvernightStay :
    ¬ overnightStayException true true false := by
  unfold overnightStayException
  decide

example : overnightStayException true true true := by
  unfold overnightStayException
  decide

example : ¬ overnightStayException true false true := by
  unfold overnightStayException
  decide

example : ¬ overnightStayException false true true := by
  unfold overnightStayException
  decide

end LocalLaw.«福建省».«福州市».«福州保税区条例»


/- 《福州保税区条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285e3f131d75
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
-/

namespace LocalLaw.«福建省».«福州市».«福州保税区条例».Extra2

/- 原文
第二条　 
经中华人民共和国国务院批准，在福州市经济技术开发区内设立福州保税区(以下简称保税区)。保税区位于福州市马尾港，是一个封闭式的综合性对外开放区域。
保税区与非保税区(指中国境内的其他地区，下同)之间的分界线设置完善的隔离设施。
-/

/- 保税区设区和边界。国务院批准设于福州市经济技术开发区马尾港，作为封闭开放区域与其他境内地区之间设法定隔离。 -/
def fuzhouBondedZoneStatus (stateCouncilApproval inFuzhouDevelopmentZone inMaweiPort closedComprehensiveOpenArea boundaryFacilitiesInPlace : Bool) : Bool :=
  stateCouncilApproval && inFuzhouDevelopmentZone && inMaweiPort && closedComprehensiveOpenArea && boundaryFacilitiesInPlace

theorem fuzhouBondedZoneStatusIff (stateCouncilApproval inFuzhouDevelopmentZone inMaweiPort closedComprehensiveOpenArea boundaryFacilitiesInPlace : Bool) :
    fuzhouBondedZoneStatus stateCouncilApproval inFuzhouDevelopmentZone inMaweiPort closedComprehensiveOpenArea boundaryFacilitiesInPlace = true ↔ stateCouncilApproval = true ∧ inFuzhouDevelopmentZone = true ∧ inMaweiPort = true ∧ closedComprehensiveOpenArea = true ∧ boundaryFacilitiesInPlace = true := by
  simp [fuzhouBondedZoneStatus, Bool.and_eq_true, and_assoc]

example : fuzhouBondedZoneStatus true true true true true = true := by decide
example : fuzhouBondedZoneStatus false true true true true = false := by decide
example : fuzhouBondedZoneStatus true false true true true = false := by decide
example : fuzhouBondedZoneStatus true true false true true = false := by decide
example : fuzhouBondedZoneStatus true true true false true = false := by decide
example : fuzhouBondedZoneStatus true true true true false = false := by decide

/- 原文
第三条　  保税区主要发展对外贸易、转口贸易、出口加工、仓储运输业务。
保税区允许从事金融、保险、期货、商品展销及其它为保税区生产生活服务的业务。
-/

/- 业务范围。对外贸易、转口贸易、出口加工、仓储运输为主要业务；金融保险等服务亦可开展。 -/
inductive BondedBusiness where
  | foreignTrade | entrepotTrade | exportProcessing | warehouseTransport | financeInsuranceFutures
  | businessExhibition | otherSupportingService | unrelated
  deriving DecidableEq
def coreBondedBusiness : BondedBusiness → Bool
  | .foreignTrade | .entrepotTrade | .exportProcessing | .warehouseTransport => true
  | _ => false
def permittedBondedBusiness (business : BondedBusiness) : Bool := business != .unrelated
theorem bondedZoneCoreBusinessIff :
    coreBondedBusiness .financeInsuranceFutures = false ∧
    permittedBondedBusiness .financeInsuranceFutures = true := by decide
example : coreBondedBusiness .exportProcessing = true := by decide
example : permittedBondedBusiness .unrelated = false := by decide

/- 原文
第十一条　 
允许在保税区内进行货物分级、包装、分装、挑选、贴商标等商业性简单加工。
-/

/- 简单加工许可条件。区内货物分级、包装、分装、挑选、贴商标等商业性简单加工允许。 -/
def bondedSimpleProcessing (insideBondedZone listedOrSimilarCommercialSimpleProcessing : Bool) : Bool :=
  insideBondedZone && listedOrSimilarCommercialSimpleProcessing

theorem bondedSimpleProcessingIff (insideBondedZone listedOrSimilarCommercialSimpleProcessing : Bool) :
    bondedSimpleProcessing insideBondedZone listedOrSimilarCommercialSimpleProcessing = true ↔ insideBondedZone = true ∧ listedOrSimilarCommercialSimpleProcessing = true := by
  simp [bondedSimpleProcessing, Bool.and_eq_true]

example : bondedSimpleProcessing true true = true := by decide
example : bondedSimpleProcessing false true = false := by decide
example : bondedSimpleProcessing true false = false := by decide

/- 原文
第十六条　 
企业可依法自行确定机构、人员编制和工资分配形式；企业所需职工，可自行招收、招聘，也可委托管委会有关部门代为招收、招聘，但须依法与职工签订书面劳动合同，搞好劳动保护，实行劳动保险。
-/

/- 招聘和劳动保护。企业可自行或委托招聘，须与职工书面订立劳动合同并实行劳动保护和劳动保险。 -/
def bondedWorkforceProtection (bondedZoneEnterprise employeeHired lawfulWrittenContract laborProtection laborInsurance : Bool) : Bool :=
  !(bondedZoneEnterprise && employeeHired) || (lawfulWrittenContract && laborProtection && laborInsurance)
theorem bondedWorkforceProtectionRequired (lawfulWrittenContract laborProtection laborInsurance : Bool) :
    bondedWorkforceProtection true true lawfulWrittenContract laborProtection laborInsurance = true ↔ lawfulWrittenContract = true ∧ laborProtection = true ∧ laborInsurance = true := by
  simp [bondedWorkforceProtection, Bool.and_eq_true, and_assoc]
example : bondedWorkforceProtection true true true true true = true := by decide
example : bondedWorkforceProtection true true false true true = false := by decide

/- 原文
第二十一条　 
企业经批准，可在境内外发行股票、债券，并可向境外筹借外汇资金。
-/

/- 发行筹资的行政批准条件。区内企业获批后可在境内外发行股票债券并向境外借汇。 -/
def bondedEnterpriseFinancingPermission (coveredEnterprise requiredApproval coveredSecuritiesIssueOrForeignBorrowing : Bool) : Bool :=
  coveredEnterprise && requiredApproval && coveredSecuritiesIssueOrForeignBorrowing

theorem bondedEnterpriseFinancingPermissionIff (coveredEnterprise requiredApproval coveredSecuritiesIssueOrForeignBorrowing : Bool) :
    bondedEnterpriseFinancingPermission coveredEnterprise requiredApproval coveredSecuritiesIssueOrForeignBorrowing = true ↔ coveredEnterprise = true ∧ requiredApproval = true ∧ coveredSecuritiesIssueOrForeignBorrowing = true := by
  simp [bondedEnterpriseFinancingPermission, Bool.and_eq_true, and_assoc]

example : bondedEnterpriseFinancingPermission true true true = true := by decide
example : bondedEnterpriseFinancingPermission false true true = false := by decide
example : bondedEnterpriseFinancingPermission true false true = false := by decide
example : bondedEnterpriseFinancingPermission true true false = false := by decide

/- 原文
第二十二条　  保税区内允许以外币计价和结算。
-/

/- 外币计价结算许可条件。保税区内允许外币计价及结算。 -/
def bondedZoneForeignCurrencyPermission (withinZone foreignCurrencyPricingOrSettlement : Bool) : Bool :=
  withinZone && foreignCurrencyPricingOrSettlement

theorem bondedZoneForeignCurrencyPermissionIff (withinZone foreignCurrencyPricingOrSettlement : Bool) :
    bondedZoneForeignCurrencyPermission withinZone foreignCurrencyPricingOrSettlement = true ↔ withinZone = true ∧ foreignCurrencyPricingOrSettlement = true := by
  simp [bondedZoneForeignCurrencyPermission, Bool.and_eq_true]

example : bondedZoneForeignCurrencyPermission true true = true := by decide
example : bondedZoneForeignCurrencyPermission false true = false := by decide
example : bondedZoneForeignCurrencyPermission true false = false := by decide

/- 原文
第二十三条　 
从境外运入保税区的货物，除国家另有规定外，免征关税和进口环节增值税、消费税，或者保税。
保税区内生产性的基础设施建设项目所需的机器、设备和其他基建物资，区内企业自用的生产、管理设备和自用合理数量的办公用品所需的维修零配件，生产用燃料、建设生产厂房、仓储设施所需的物资、设备，予以免税。
保税区内行政管理机构进口自用合理数量的管理设备和办公用品及其所需的维修零配件，予以免税。
-/

/- 境外入区税务和设备用途分类。境外货物一般按免税或保税处理，国家另有规定者除外；生产基建、区内企业自用及区内行政机构合理自用的列明设备用品依各自用途归入免税分支。 -/
inductive BondedImportTreatment where
  | listedPurposeExemption | normalExemptOrBonded | noSpecificTreatment
  deriving DecidableEq
inductive BondedGoodsUse where
  | productiveInfrastructure | listedEnterpriseUse | reasonableAgencyUse | other
  deriving DecidableEq
def bondedImportTreatment (entersFromAbroad nationalException : Bool) (use : BondedGoodsUse) : BondedImportTreatment :=
  if use != .other then .listedPurposeExemption
  else if entersFromAbroad && !nationalException then .normalExemptOrBonded
  else .noSpecificTreatment
theorem listedPurposeBondedExemptionIff (entersFromAbroad nationalException : Bool) (use : BondedGoodsUse) :
    bondedImportTreatment entersFromAbroad nationalException use = .listedPurposeExemption ↔
    use = .productiveInfrastructure ∨ use = .listedEnterpriseUse ∨ use = .reasonableAgencyUse := by
  cases entersFromAbroad <;> cases nationalException <;> cases use <;> decide
example : bondedImportTreatment true false .other = .normalExemptOrBonded := by decide
example : bondedImportTreatment true true .other ≠ .normalExemptOrBonded := by decide
example : bondedImportTreatment false false .listedEnterpriseUse = .listedPurposeExemption := by decide

/- 原文
第二十五条　 
从非保税区进入保税区的货物，符合出口条件的，视同出口，除国家另有规定外，免征生产环节的增值税、消费税或退还已征的增值税、消费税。
-/

/- 境内入区视同出口。非保税区进入且符合出口条件，视同出口；无国家另行规定时适用生产环节增值税消费税免退。 -/
def deemedBondedExport (nonBondedOrigin exportConditions : Bool) : Bool :=
  nonBondedOrigin && exportConditions
def bondedProductionTaxRelief (nonBondedOrigin exportConditions nationalException : Bool) : Bool :=
  deemedBondedExport nonBondedOrigin exportConditions && !nationalException
theorem domesticEntryTaxException (nonBondedOrigin exportConditions : Bool) :
    bondedProductionTaxRelief nonBondedOrigin exportConditions true = false := by simp [bondedProductionTaxRelief]
example : bondedProductionTaxRelief true true false = true := by decide
example : bondedProductionTaxRelief true false false = false := by decide
example : deemedBondedExport true true = true := by decide

/- 原文
第二十七条　 
保税区的土地使用权实行有偿有期出让制度，但地下资源、矿藏物、埋藏物和市政公用设施除外。
-/

/- 土地使用权出让。区内土地使用权有偿有期，地下资源矿藏埋藏物及市政公用设施例外。 -/
inductive BondedLandAsset where
  | ordinaryLandRight | undergroundResource | mineral | buriedProperty | municipalUtility
  deriving DecidableEq
def compensatedTermTransfer (asset : BondedLandAsset) : Bool := asset == .ordinaryLandRight
theorem bondedLandTransferIff (asset : BondedLandAsset) :
    compensatedTermTransfer asset = true ↔ asset = .ordinaryLandRight := by simp [compensatedTermTransfer]
example : compensatedTermTransfer .ordinaryLandRight = true := by decide
example : compensatedTermTransfer .municipalUtility = false := by decide

/- 原文
第三十四条　  本条例应用解释权属福州市人民政府。
-/

/- 应用解释权限。本条例应用解释由福州市政府负责。 -/
def bondedZoneInterpretationAuthority (applicationInterpretationOfThisOrdinance fuzhouMunicipalGovernment : Bool) : Bool :=
  applicationInterpretationOfThisOrdinance && fuzhouMunicipalGovernment

theorem bondedZoneInterpretationAuthorityIff (applicationInterpretationOfThisOrdinance fuzhouMunicipalGovernment : Bool) :
    bondedZoneInterpretationAuthority applicationInterpretationOfThisOrdinance fuzhouMunicipalGovernment = true ↔ applicationInterpretationOfThisOrdinance = true ∧ fuzhouMunicipalGovernment = true := by
  simp [bondedZoneInterpretationAuthority, Bool.and_eq_true]

example : bondedZoneInterpretationAuthority true true = true := by decide
example : bondedZoneInterpretationAuthority false true = false := by decide
example : bondedZoneInterpretationAuthority true false = false := by decide

end LocalLaw.«福建省».«福州市».«福州保税区条例».Extra2
