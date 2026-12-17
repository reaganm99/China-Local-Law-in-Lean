# 福州市地方性法规

[返回福建省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 82 件**　共归档 82 件，其中 11 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 2,427 / 2,427 个可计条号，其中 2,357 条涉及具体规则，另有 70 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [福州保税区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75)

国家库快照版本 4028abcc612777930161285e3f131d75。

> 第二条
> 经中华人民共和国国务院批准，在福州市经济技术开发区内设立福州保税区(以下简称保税区)。保税区位于福州市马尾港，是一个封闭式的综合性对外开放区域。
> 保税区与非保税区(指中国境内的其他地区，下同)之间的分界线设置完善的隔离设施。

[第 2 条 · 保税区设区和边界 · 查看 Lean 形式化](福州保税区条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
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
```

</details>

> 第三条　  保税区主要发展对外贸易、转口贸易、出口加工、仓储运输业务。
> 保税区允许从事金融、保险、期货、商品展销及其它为保税区生产生活服务的业务。

[第 3 条 · 业务范围 · 查看 Lean 形式化](福州保税区条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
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
```

</details>

> 第十条
> 转口贸易的货物在保税区内储存不得超过一年。如有特殊情况，经海关批准可适当延长，但延长期限最多不得超过一年。

[第 10 条 · 保税区内转口贸易货物的储存期限 · 查看 Lean 形式化](福州保税区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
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
```

</details>

> 第十一条
> 允许在保税区内进行货物分级、包装、分装、挑选、贴商标等商业性简单加工。

[第 11 条 · 简单加工许可条件 · 查看 Lean 形式化](福州保税区条例.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 简单加工许可条件。区内货物分级、包装、分装、挑选、贴商标等商业性简单加工允许。 -/
def bondedSimpleProcessing (insideBondedZone listedOrSimilarCommercialSimpleProcessing : Bool) : Bool :=
  insideBondedZone && listedOrSimilarCommercialSimpleProcessing

theorem bondedSimpleProcessingIff (insideBondedZone listedOrSimilarCommercialSimpleProcessing : Bool) :
    bondedSimpleProcessing insideBondedZone listedOrSimilarCommercialSimpleProcessing = true ↔ insideBondedZone = true ∧ listedOrSimilarCommercialSimpleProcessing = true := by
  simp [bondedSimpleProcessing, Bool.and_eq_true]

example : bondedSimpleProcessing true true = true := by decide
example : bondedSimpleProcessing false true = false := by decide
example : bondedSimpleProcessing true false = false := by decide
```

</details>

> 第十六条
> 企业可依法自行确定机构、人员编制和工资分配形式；企业所需职工，可自行招收、招聘，也可委托管委会有关部门代为招收、招聘，但须依法与职工签订书面劳动合同，搞好劳动保护，实行劳动保险。

[第 16 条 · 招聘和劳动保护 · 查看 Lean 形式化](福州保税区条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招聘和劳动保护。企业可自行或委托招聘，须与职工书面订立劳动合同并实行劳动保护和劳动保险。 -/
def bondedWorkforceProtection (bondedZoneEnterprise employeeHired lawfulWrittenContract laborProtection laborInsurance : Bool) : Bool :=
  !(bondedZoneEnterprise && employeeHired) || (lawfulWrittenContract && laborProtection && laborInsurance)
theorem bondedWorkforceProtectionRequired (lawfulWrittenContract laborProtection laborInsurance : Bool) :
    bondedWorkforceProtection true true lawfulWrittenContract laborProtection laborInsurance = true ↔ lawfulWrittenContract = true ∧ laborProtection = true ∧ laborInsurance = true := by
  simp [bondedWorkforceProtection, Bool.and_eq_true, and_assoc]
example : bondedWorkforceProtection true true true true true = true := by decide
example : bondedWorkforceProtection true true false true true = false := by decide
```

</details>

> 第二十一条
> 企业经批准，可在境内外发行股票、债券，并可向境外筹借外汇资金。

[第 21 条 · 发行筹资的行政批准条件 · 查看 Lean 形式化](福州保税区条例.lean#L178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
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
```

</details>

> 第二十二条　  保税区内允许以外币计价和结算。

[第 22 条 · 外币计价结算许可条件 · 查看 Lean 形式化](福州保税区条例.lean#L196)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外币计价结算许可条件。保税区内允许外币计价及结算。 -/
def bondedZoneForeignCurrencyPermission (withinZone foreignCurrencyPricingOrSettlement : Bool) : Bool :=
  withinZone && foreignCurrencyPricingOrSettlement

theorem bondedZoneForeignCurrencyPermissionIff (withinZone foreignCurrencyPricingOrSettlement : Bool) :
    bondedZoneForeignCurrencyPermission withinZone foreignCurrencyPricingOrSettlement = true ↔ withinZone = true ∧ foreignCurrencyPricingOrSettlement = true := by
  simp [bondedZoneForeignCurrencyPermission, Bool.and_eq_true]

example : bondedZoneForeignCurrencyPermission true true = true := by decide
example : bondedZoneForeignCurrencyPermission false true = false := by decide
example : bondedZoneForeignCurrencyPermission true false = false := by decide
```

</details>

> 第二十三条
> 从境外运入保税区的货物，除国家另有规定外，免征关税和进口环节增值税、消费税，或者保税。
> 保税区内生产性的基础设施建设项目所需的机器、设备和其他基建物资，区内企业自用的生产、管理设备和自用合理数量的办公用品所需的维修零配件，生产用燃料、建设生产厂房、仓储设施所需的物资、设备，予以免税。
> 保税区内行政管理机构进口自用合理数量的管理设备和办公用品及其所需的维修零配件，予以免税。

[第 23 条 · 境外入区税务和设备用途分类 · 查看 Lean 形式化](福州保税区条例.lean#L212)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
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
```

</details>

> 第二十五条
> 从非保税区进入保税区的货物，符合出口条件的，视同出口，除国家另有规定外，免征生产环节的增值税、消费税或退还已征的增值税、消费税。

[第 25 条 · 境内入区视同出口 · 查看 Lean 形式化](福州保税区条例.lean#L238)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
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
```

</details>

> 第二十七条
> 保税区的土地使用权实行有偿有期出让制度，但地下资源、矿藏物、埋藏物和市政公用设施除外。

[第 27 条 · 土地使用权出让 · 查看 Lean 形式化](福州保税区条例.lean#L254)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地使用权出让。区内土地使用权有偿有期，地下资源矿藏埋藏物及市政公用设施例外。 -/
inductive BondedLandAsset where
  | ordinaryLandRight | undergroundResource | mineral | buriedProperty | municipalUtility
  deriving DecidableEq
def compensatedTermTransfer (asset : BondedLandAsset) : Bool := asset == .ordinaryLandRight
theorem bondedLandTransferIff (asset : BondedLandAsset) :
    compensatedTermTransfer asset = true ↔ asset = .ordinaryLandRight := by simp [compensatedTermTransfer]
example : compensatedTermTransfer .ordinaryLandRight = true := by decide
example : compensatedTermTransfer .municipalUtility = false := by decide
```

</details>

> 第三十二条
> 进出保税区的人员、运输工具和交通工具，凭管委会签发的长期或临时通行证，在指定的出入口通行；进出的货物、物品和运输工具还必须向海关申报，接受海关检查。
> 进出保税区的人员，其携带物品应以自用合理数量为限。

[第 32 条 · 运输工具进出保税区 · 查看 Lean 形式化](福州保税区条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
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
```

</details>

> 第三十三条
> 除经管委会批准并办理有关手续的特定人员外，其它人员不得在保税区内居住留宿。

[第 33 条 · 保税区内居住留宿例外 · 查看 Lean 形式化](福州保税区条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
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
```

</details>

> 第三十四条　  本条例应用解释权属福州市人民政府。

[第 34 条 · 应用解释权限 · 查看 Lean 形式化](福州保税区条例.lean#L269)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应用解释权限。本条例应用解释由福州市政府负责。 -/
def bondedZoneInterpretationAuthority (applicationInterpretationOfThisOrdinance fuzhouMunicipalGovernment : Bool) : Bool :=
  applicationInterpretationOfThisOrdinance && fuzhouMunicipalGovernment

theorem bondedZoneInterpretationAuthorityIff (applicationInterpretationOfThisOrdinance fuzhouMunicipalGovernment : Bool) :
    bondedZoneInterpretationAuthority applicationInterpretationOfThisOrdinance fuzhouMunicipalGovernment = true ↔ applicationInterpretationOfThisOrdinance = true ∧ fuzhouMunicipalGovernment = true := by
  simp [bondedZoneInterpretationAuthority, Bool.and_eq_true]

example : bondedZoneInterpretationAuthority true true = true := by decide
example : bondedZoneInterpretationAuthority false true = false := by decide
example : bondedZoneInterpretationAuthority true false = false := by decide
```

</details>

### [福州市专利保护与促进若干规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328)

国家库快照版本 4028abcc6127779301612812a1115328。

> 第九条　市、县（市、区）人民政府财政资金资助为主的项目所产生的专利，权属归项目承担单位所有，政府主管部门与项目承担单位另有约定的除外。

[第 9 条 · 主要由市、县（市、区）人民政府财政资金资助的项目所产生的专利 · 查看 Lean 形式化](福州市专利保护与促进若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要由市、县（市、区）人民政府财政资金资助的项目所产生的专利。政府主管部门与项目承担单位无另行约定时，权属归项目承担单位 -/
def defaultPatentOwner {Party : Type} (projectUndertaker : Party)
    (mainLocalGovernmentFunding separateAgreement : Bool) : Option Party :=
  if mainLocalGovernmentFunding && !separateAgreement then
    some projectUndertaker
  else
    none

theorem defaultPatentOwnerOfMainPublicFunding {Party : Type} (projectUndertaker : Party) :
    defaultPatentOwner projectUndertaker true false = some projectUndertaker := rfl

example : defaultPatentOwner "项目承担单位" true false = some "项目承担单位" := rfl
example : defaultPatentOwner "项目承担单位" true true = none := rfl
example : defaultPatentOwner "项目承担单位" false false = none := rfl
```

</details>

### [福州市中小学校学生安全防范和伤害事故处理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f)

国家库快照版本 4028abcc6127779301612805e14b478f。

> 第一条　为了加强中小学校学生安全防范，妥善处理学生伤害事故，保护学生合法权益，维护学校正常教育教学秩序，根据国家有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。学生合法权益保护和教学秩序维护均属条例目的。 -/
def rule1 (goal : Nat) : Bool := goal == 0 || goal == 1

theorem studentRightsAndTeachingOrder : rule1 0 = true := by decide

example : rule1 0 = true := by decide
example : rule1 2 = false := by decide
```

</details>

> 第二条　本条例适用于本市行政区域内的中小学校学生安全防范和中小学校教育教学活动期间学生的人身伤害事故处理。
> 中小学校（以下简称学校）是指全日制的普通中学、中等职业学校和小学。
> 学生是指在学校中全日制就读的受教育者。
> 教育教学活动期间是指在校内教育教学活动期间和寄宿制学生住宿期间,学校至学校指定接送点的接送期间，以及学校组织安排的社会实践、校外活动期间。

[第 2 条 · 学校和学生的范围 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校和学生的范围。以0、1、2分别表示普通中学、中职和小学，学校及学生需具备全日制条件。 -/
def rule2 (school : Nat) (fullTimeSchool fullTimeStudent : Bool) : Bool := (school ≤ 2) && fullTimeSchool && fullTimeStudent

theorem fullTimeVocationalStudent : rule2 1 true true = true := by decide

example : rule2 1 true true = true := by decide
example : rule2 1 true false = false := by decide
```

</details>

> 第三条　加强学生安全防范，保障学生人身安全是各级人民政府及教育等有关行政部门、学校举办者、学校、学生及其父母或者其他监护人和社会共同的责任。
> 各级人民政府及其教育等有关行政部门应当构建学校安全工作保障体系，落实学生安全事故责任追究制，按照职责分工，依法负责学校安全工作，履行学校安全管理职责，及时消除安全隐患。

[第 3 条 · 行政责任 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政责任。各级政府与承担相应职责的有关行政部门负有学校安全管理责任。 -/
def rule3 (government assignedDepartment : Bool) : Bool := government || assignedDepartment

theorem assignedDepartmentResponsible : rule3 false true = true := by decide

example : rule3 false true = true := by decide
example : rule3 false false = false := by decide
```

</details>

> 第五条　学生安全防范应当遵循积极预防、依法管理、社会参与、各负其责的方针。
> 处理学生伤害事故应当遵循合法、公正、及时的原则。

[第 5 条 · 伤害事故处理原则 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 伤害事故处理原则。处理应同时符合合法、公正和及时三项原则。 -/
def rule5 (lawful fair timely : Bool) : Bool := lawful && fair && timely

theorem allAccidentHandlingPrinciples : rule5 true true true = true := by decide

example : rule5 true true true = true := by decide
example : rule5 true true false = false := by decide
```

</details>

> 第六条　市、县（市、区）人民政府应当建立和完善由教育、劳动和社会保障、公安、卫生、安全生产监督等有关部门和学校参加的学生安全防范预警和校园周边整治协调工作机制。

[第 6 条 · 政府建立协调机制 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府建立协调机制。市级及县级政府负有建立和完善协调机制的职责。 -/
def rule6 (municipal countyLevel : Bool) : Bool := municipal || countyLevel

theorem countyGovernmentCoordination : rule6 false true = true := by decide

example : rule6 false true = true := by decide
example : rule6 false false = false := by decide
```

</details>

> 第八条　学校的举办者应当提供符合国家安全质量标准的校舍、场地、其他教育教学设施和生活设施，保障学生安全防范工作资金的投入。
>

[第 8 条 · 学校举办者职责 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校举办者职责。举办者应提供符合国家标准的设施并保障相关经费投入。 -/
def rule8 (conformingFacilities funded : Bool) : Bool := conformingFacilities && funded

theorem organizerFacilitiesAndFunding : rule8 true true = true := by decide

example : rule8 true true = true := by decide
example : rule8 false true = false := by decide
```

</details>

> 第十条　学校应当依法建立、健全校内各项安全管理制度和安全应急机制，履行下列安全防范职责：
> （一）定期对校舍、设施设备和接送校车安全进行检查，需要维修的，应当及时予以维修，发现安全隐患的，应当立即停止使用；
> （二）保障配备的消防设施和器材能够有效使用，保持安全出口和疏散通道畅通、应急照明设施齐全；
> （三）实行门卫制度，配备保卫人员，校外人员未经允许不得进入学校区域；
> （四）加强校园食品卫生管理，食堂及食品卫生从业人员应当依法取得有关证照，提供给学生的食品应当符合有关卫生标准，防止食物中毒事件的发生；
> （五）设立医务室，配备常用药品和急救器材，按照国家有关规定配备专职医务保健人员或者兼职卫生保健教师；
> （六）学校区域内易发生事故的场所，应当设置醒目的安全警示标志和防护设施；
> （七）制定火灾、自然灾害、突发公共卫生事件以及其他紧急事件处置预案；
> （八）教育、监督教职工履行安全防范职责，及时告诫、制止学生斗殴等危险性行为，及时制止和处理学生举报的敲诈勒索等违法行为，消除事故隐患；
> （九）对学生进行安全防范、生命教育和自护自救知识的教育;
> （十）组织学生进行社会实践、校外活动时，制定安全防范预案并安排教职工进行陪护和管理；
> （十一）法律、法规规定的其他安全防范措施。

[第 10 条 · 第十项校外活动管理 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十项校外活动管理。组织活动时应同时安排教职工陪护和管理并制定预案。 -/
def rule10 (plan staffedSupervision : Bool) : Bool := plan && staffedSupervision

theorem offCampusPreparation : rule10 true true = true := by decide

example : rule10 true true = true := by decide
example : rule10 false true = false := by decide
```

</details>

> 第十六条　发生学生伤害事故，学校应当及时采取措施救护受伤害学生;无能力自行救护的，学校应当及时将学生送往医院救治，并及时通知受伤害学生的父母或者其他监护人。
> 学生父母或者其他监护人以及与事故发生有关的第三人，应当对受伤害学生采取救护措施，防止伤害扩大。

[第 16 条 · 学校通知监护人 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校通知监护人。学生伤害事故发生后，学校应及时通知父母或者其他监护人。 -/
def rule16 (studentInjuryOccurred notifyParent notifyOtherGuardian timely : Bool) : Bool :=
  !studentInjuryOccurred || ((notifyParent || notifyOtherGuardian) && timely)

theorem notifyGuardianAfterInjury : rule16 true false true true = true := by decide

example : rule16 true false true true = true := by decide
example : rule16 true true false false = false := by decide
```

</details>

> 第二十四条
> 有下列情形之一，造成学生伤害事故的，学校有过错的，应当承担相应的责任;学校无过错的，不承担责任。法律法规另有规定的除外：
> （一）在教育教学活动期间，学校和学生以外的第三人造成事故的;
> （二）在学生自行上学、放学途中发生的；
> （三）在学生擅自离校期间发生的；
> （四）在对抗性或者具有风险性的体育竞赛活动中发生意外伤害的；
> （五）学生自杀、自伤的；
> （六）学生违反学校规定，在放学后，节假日或者假期等学校工作时间以外的非教育教学活动期间自行滞留学校或者自行到校发生的。

[第 24 条 · 所列情形的过错责任 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列情形的过错责任。所列情形且无特别规定时，有过错的学校承担相应责任。 -/
def rule24 (listed fault specialRule : Bool) : Bool := listed && fault && !specialRule

theorem listedCaseSchoolFault : rule24 true true false = true := by decide

example : rule24 true true false = true := by decide
example : rule24 true false false = false := by decide
```

</details>

> 第二十六条
> 学生伤害事故赔偿项目和金额根据国家有关法律、法规，结合人身伤害事故的具体情况确定。

[第 26 条 · 确定赔偿项目和金额的依据 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L145)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确定赔偿项目和金额的依据。确定项目和金额应结合国家法律法规及事故具体情况。 -/
def rule26 (nationalLaw caseFacts : Bool) : Bool := nationalLaw && caseFacts

theorem compensationUsesLawAndFacts : rule26 true true = true := by decide

example : rule26 true true = true := by decide
example : rule26 true false = false := by decide
```

</details>

> 第三十一条
> 在学生伤害事故处理过程中，违反本条例第十九条规定的，由公安机关予以制止，并依法处罚；构成犯罪的，依法追究刑事责任，造成人身伤害及财产损失的，应当依法赔偿。

[第 31 条 · 赔偿责任 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赔偿责任。在事故处理过程中违反第十九条并造成人身伤害或财产损失时应依法赔偿。 -/
def rule31 (violation personalInjury propertyLoss : Bool) : Bool := violation && (personalInjury || propertyLoss)

theorem lossCausedByArticleNineteenViolation : rule31 true false true = true := by decide

example : rule31 true false true = true := by decide
example : rule31 true false false = false := by decide
```

</details>

> 第三十二条
> 技工学校的学生安全防范和伤害事故处理由劳动和社会保障行政部门参照本条例组织实施。
> 学前教育机构中的学龄前儿童、面向少年儿童的校外培训教育机构中的学生安全防范和事故处理可以参照本条例执行。

[第 32 条 · 参照实施范围 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照实施范围。区分劳动和社会保障行政部门组织技工学校参照实施，以及学前和少年儿童校外培训机构可参照执行。 -/
def rule32 (institution : Nat) (administrativeImplementation : Bool) : Bool := if administrativeImplementation then institution == 0 else institution == 1 || institution == 2

theorem preschoolMayRefer : rule32 1 false = true := by decide

example : rule32 1 false = true := by decide
example : rule32 1 true = false := by decide
```

</details>

> 第三十三条　  本条例自2007年5月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](福州市中小学校学生安全防范和伤害事故处理条例.lean#L185)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日数字编码核对2007年5月1日的起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def rule33 (date : Nat) : Bool := date ≥ 20070501

theorem effectiveFromMayFirst2007 : rule33 20070501 = true := by decide

example : rule33 20070501 = true := by decide
example : rule33 20070430 = false := by decide
```

</details>

### [福州市人民代表大会代表建议、批评和意见处理办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9)

国家库快照版本 4028abcc6127779301612807e70949c9。

> 第二条
> 本办法所称的代表建议、批评和意见，是指代表向市人民代表大会及其常务委员会提出的对本市各方面工作的建议、批评和意见。

[第 2 条 · 代表建议、批评和意见的定义 · 查看 Lean 形式化](福州市人民代表大会代表建议、批评和意见处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表建议、批评和意见的定义。定义要求由代表向市人大或其常委会提出并涉及本市工作 -/
def qualifiesAsRepresentativeSubmission
    (representative statutoryRecipient concernsMunicipalWork : Bool) : Bool :=
  representative && statutoryRecipient && concernsMunicipalWork

theorem submissionRequiresRepresentative (recipient municipalWork : Bool) :
    qualifiesAsRepresentativeSubmission false recipient municipalWork = false := rfl

example : qualifiesAsRepresentativeSubmission true true true = true := rfl
example : qualifiesAsRepresentativeSubmission true true false = false := rfl
```

</details>

> 第三条
> 代表在市人民代表大会会议期间和闭会期间分别向市人民代表大会及其常务委员会提出对各方面工作的建议、批评和意见，是执行代表职务，参加管理国家事务、管理经济和文化事业、管理社会事务的一项重要工作。

[第 3 条 · 按会议状态确定接收机关 · 查看 Lean 形式化](福州市人民代表大会代表建议、批评和意见处理办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按会议状态确定接收机关。会议期间向市人大提出，闭会期间向市人大常委会提出 -/
inductive SubmissionRecipient where
  | congress | standingCommittee
  deriving DecidableEq

def representativeDutyRecipient (congressInSession : Bool) : SubmissionRecipient :=
  if congressInSession then .congress else .standingCommittee

theorem recessRoutesToStandingCommittee :
    representativeDutyRecipient false = .standingCommittee := rfl

example : representativeDutyRecipient true = .congress := rfl
example : representativeDutyRecipient true ≠ .standingCommittee := by decide
```

</details>

> 第四条
> 办理代表建议、批评和意见并负责答复，是市人大常委会、市人民政府及其部门、市中级人民法院、市人民检察院和其他机关、组织的法定职责。

[第 4 条 · 承办答复职责 · 查看 Lean 形式化](福州市人民代表大会代表建议、批评和意见处理办法.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承办答复职责。对属于本条规定的承办机关、组织，法定职责包括办理和答复 -/
def fulfillsHandlingAndReplyDuty (handled replied : Bool) : Bool :=
  handled && replied

theorem handlingAloneDoesNotFulfillDuty : fulfillsHandlingAndReplyDuty true false = false := rfl

example : fulfillsHandlingAndReplyDuty true true = true := rfl
example : fulfillsHandlingAndReplyDuty false true = false := rfl
```

</details>

> 第六条
> 代表主要围绕本市改革发展稳定的大局，政治、经济、文化、社会生活中的重大问题和人民群众普遍关心的问题，对市人民代表大会及其常务委员会、市人民政府及其部门、市中级人民法院、市人民检察院和其他机关、组织的各方面工作提出建议、批评和意见。

[第 6 条 · 提出建议的主要议题 · 查看 Lean 形式化](福州市人民代表大会代表建议、批评和意见处理办法.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提出建议的主要议题。重点包括本市改革发展稳定、各领域重大问题和群众普遍关心的问题 -/
def principalSubmissionTopic
    (reformDevelopmentStability majorPublicAffair widespreadPublicConcern : Bool) : Bool :=
  reformDevelopmentStability || majorPublicAffair || widespreadPublicConcern

theorem publicConcernSufficesAsPrincipalTopic (reform major : Bool) :
    principalSubmissionTopic reform major true = true := by
  simp [principalSubmissionTopic]

example : principalSubmissionTopic false true false = true := rfl
example : principalSubmissionTopic false false false = false := rfl
```

</details>

> 第三十条　代表有权了解承办单位办理代表建议、批评和意见的情况，经市人大常委会安排，可以持代表证对承办单位办理代表建议、批评和意见的情况进行视察。

[第 30 条 · 代表持证视察程序 · 查看 Lean 形式化](福州市人民代表大会代表建议、批评和意见处理办法.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表持证视察程序。代表经市人大常委会安排可以持代表证视察承办情况 -/
def mayInspectHandling (isRepresentative committeeArranged hasCredential : Bool) : Bool :=
  isRepresentative && committeeArranged && hasCredential

theorem identificationDoesNotReplaceArrangement :
    mayInspectHandling true false true = false := rfl

example : mayInspectHandling true true true = true := rfl
example : mayInspectHandling true true false = false := rfl
```

</details>

### [福州市人民代表大会常务委员会立法听证办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671)

国家库快照版本 4028abcc6127779301612804ceac4671。

> 第三条
> 组织听证会的市人民代表大会常务委员会(以下简称常委会)、市人民代表大会专门委员会(以下简称专门委员会)、市人民代表大会常务委员会工作机构(以下简称常委会工作机构)统称为听证机构。

[第 3 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市人民代表大会常务委员会立法听证办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。市人大常委会、市人大专门委员会、市人大常委会工作机构在组织听证会时纳入听证机构。 -/
def legislativeHearingInstitution (organizes : Bool) (institution : Nat) : Bool :=
  organizes && decide (1 ≤ institution ∧ institution ≤ 3)
theorem legislativeHearingInstitution_rule : legislativeHearingInstitution true 3 = true := by decide
example : legislativeHearingInstitution true 3 = true := by decide
example : legislativeHearingInstitution false 1 = false := by decide
```

</details>

### [福州市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4)

索引公布日 2023-04-07，施行日 2023-04-07。

> 第八条　临时召集的市人民代表大会会议不适用第六条、第七条规定。

[第 8 条 · 临时会议免按两条程序 · 查看 Lean 形式化](福州市人民代表大会议事规则.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时会议免按两条程序。临时召集市人大会议不适用本规则第六条第七条 -/
def specialCongressSessionException (cityCongressMeeting temporarilyCalled articleSix articleSeven : Bool) : Bool :=
  cityCongressMeeting && temporarilyCalled && (articleSix || articleSeven)

theorem specialCongressSessionExceptionBoundary :
    specialCongressSessionException true true true true = true ∧ specialCongressSessionException true false true true = false := by decide

example : specialCongressSessionException true true true true = true := by decide
example : specialCongressSessionException true false true true = false := by decide
```

</details>

> 第十四条　市人民代表大会会议主席团成员在代表中产生。

[第 14 条 · 主席团成员来源 · 查看 Lean 形式化](福州市人民代表大会议事规则.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团成员来源。市人大会议主席团成员从代表中产生 -/
def congressPresidiumMembershipPool (cityCongressSession presidiumCandidate congressDeputy : Bool) : Bool :=
  cityCongressSession && presidiumCandidate && congressDeputy

theorem congressPresidiumMembershipPoolBoundary :
    congressPresidiumMembershipPool true true true = true ∧ congressPresidiumMembershipPool true true false = false := by decide

example : congressPresidiumMembershipPool true true true = true := by decide
example : congressPresidiumMembershipPool true true false = false := by decide
```

</details>

> 第三十九条　国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请常务委员会审查和批准。

[第 39 条 · 已批准计划或者预算的部分调整 · 查看 Lean 形式化](福州市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准计划或者预算的部分调整。执行中必须作部分调整时，市政府须提请常委会审查和批准 -/
def mustSubmitAdjustment (approved implementing mustPartiallyAdjust : Bool) : Bool :=
  approved && implementing && mustPartiallyAdjust

theorem noStandingReviewWithoutPriorApproval (implementing mustPartiallyAdjust : Bool) :
    mustSubmitAdjustment false implementing mustPartiallyAdjust = false := rfl

example : mustSubmitAdjustment true true true = true := rfl
example : mustSubmitAdjustment true true false = false := rfl
```

</details>

> 第四十四条　市人民代表大会进行选举，采用无记名投票方式，表决人选采用无记名投票方式或者无记名按电子表决器方式，得票数超过全体代表的半数的，始得当选或者通过。
> 大会全体会议选举或者表决人选时，设秘密写票处。
> 选举或者表决结果、候选人的得票数当场宣布。

[第 44 条 · 选举与表决人选的方式和票数 · 查看 Lean 形式化](福州市人民代表大会议事规则.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选举与表决人选的方式和票数。选举使用无记名投票，表决人选还可使用无记名电子表决。得票须超过全体代表半数。另要求同一人选的有效得票不超过全体代表数，排除不可能的输入。 -/
inductive CandidateVotingMethod where
  | secretBallot | secretElectronic | other
  deriving DecidableEq

def candidateVoteMeetsConditions
    (isElection : Bool) (method : CandidateVotingMethod) (votes delegates : Nat) : Prop :=
  (method = .secretBallot ∨ (isElection = false ∧ method = .secretElectronic)) ∧
    votes ≤ delegates ∧ delegates < 2 * votes

theorem halfOfDelegatesNeverQualifies
    (isElection : Bool) (method : CandidateVotingMethod) (votes : Nat) :
    ¬ candidateVoteMeetsConditions isElection method votes (2 * votes) := by
  intro qualification
  have strictMajority := qualification.2.2
  omega

example : candidateVoteMeetsConditions false .secretElectronic 6 10 := by
  unfold candidateVoteMeetsConditions
  decide

example : ¬ candidateVoteMeetsConditions true .secretElectronic 6 10 := by
  unfold candidateVoteMeetsConditions
  decide

example : ¬ candidateVoteMeetsConditions false .secretBallot 11 10 := by
  unfold candidateVoteMeetsConditions
  decide

example : candidateVoteMeetsConditions true .secretBallot 10 10 := by
  unfold candidateVoteMeetsConditions
  decide

example : ¬ candidateVoteMeetsConditions false .secretBallot 0 0 := by
  unfold candidateVoteMeetsConditions
  decide
```

</details>

### [福州市人民防空警报设施管理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356)

国家库快照版本 4028abcc612777930161286465a72356。

> 第一条　为加强人民防空警报设施管理，保障警报信号迅速、准确地传递、发放，根据《中华人民共和国人民防空法》、《福建省人民防空条例》等法律、法规，结合本市实际，制定本办法。

[第 1 条 · 立法依据 · 查看 Lean 形式化](福州市人民防空警报设施管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法依据。办法以国家人民防空法和福建省人民防空条例等法律法规为依据。 -/
def rule1 (source : Nat) : Bool := source == 0 || source == 1

theorem civilDefenseLegislativeBasis : rule1 1 = true := by decide

example : rule1 1 = true := by decide
example : rule1 2 = false := by decide
```

</details>

> 第二条　本办法所称的人民防空警报设施包括固定和移动警报台（站）及其控制设备、供电设备、警报器等设施。

[第 2 条 · 固定和移动警报台站的定义范围 · 查看 Lean 形式化](福州市人民防空警报设施管理办法.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固定和移动警报台站的定义范围。固定或移动台站均纳入所称设施范围。 -/
def rule2 (fixed mobile : Bool) : Bool := fixed || mobile

theorem mobileStationInScope : rule2 false true = true := by decide

example : rule2 false true = true := by decide
example : rule2 false false = false := by decide
```

</details>

> 第六条　市、县（市、区）人民防空主管部门应当按照警报设施建设规划和技术规范确定警报设施设置点，建设警报设施。
> 人民防空主管部门建设警报设施，有关单位或者个人应当提供安装地点和条件，不得阻挠。
> 警报设施建设与维护经费列入同级人民政府财政预算。

[第 6 条 · 财政预算 · 查看 Lean 形式化](福州市人民防空警报设施管理办法.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算。建设和维护经费应列入同级政府财政预算。 -/
def rule6 (construction maintenance sameLevel : Bool) : Bool := (construction || maintenance) && sameLevel

theorem maintenanceBudgetAtSameLevel : rule6 false true true = true := by decide

example : rule6 false true true = true := by decide
example : rule6 false true false = false := by decide
```

</details>

> 第十条　与警报设施使用相关的部门或者单位，按照下列规定保障警报设施使用：
> （一）无线电管理机构对人民防空通信专用频率应当予以保障；
> （二）供电企业应当保障警报设施电力供应，建设或者迁移警报设施时负责架设电力供应线路；
> （三）通信管理部门应当保障警报设施所需的通信线路畅通；
> （四）其他单位应当按照有关规定予以保障。
> 广播电视、报刊等新闻媒体主管部门在平时应当配合人民防空主管部门做好防空警报试鸣的宣传、公告工作，战时新闻媒体应当优先传递、发放防空警报信号信息。

[第 10 条 · 平时试鸣宣传和公告职责 · 查看 Lean 形式化](福州市人民防空警报设施管理办法.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时试鸣宣传和公告职责。平时试鸣时新闻媒体主管部门有配合宣传和公告的职责。 -/
def rule10 (peacetime trial mediaAuthority : Bool) : Bool := peacetime && trial && mediaAuthority

theorem peacetimePublicAnnouncementSupport : rule10 true true true = true := by decide

example : rule10 true true true = true := by decide
example : rule10 true false true = false := by decide
```

</details>

> 第十一条　警报设施维护管理按照下列规定实行分工负责：
> （一）人民防空主管部门负责警报设施的维护管理、检修和故障排除，应当建立健全警报设施维护管理档案，记载维护和检修情况，并负责警报设施所在单位有关人员的培训和技术指导；
> （二）警报设施所在单位应当指定人员负责警报设施的保护，保障通道的畅通，发现警报设施发生故障、损坏丢失的，应当及时报告所在地人民防空主管部门。

[第 11 条 · 维护档案职责 · 查看 Lean 形式化](福州市人民防空警报设施管理办法.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护档案职责。主管部门应建立维护管理档案并记载维护和检修。 -/
def rule11 (archive maintained repaired : Bool) : Bool := archive && maintained && repaired

theorem maintenanceAndRepairRecorded : rule11 true true true = true := by decide

example : rule11 true true true = true := by decide
example : rule11 true true false = false := by decide
```

</details>

> 第十二条　人民防空警报发放由市、县（市）人民防空主管部门按照以下规定组织实施：
> （一）平时每年选择固定时间进行人民防空警报试鸣，经同级人民政府决定后实施，并在试鸣前五日发布公告；
> （二）战时发放防空警报信号的，经福州市人民防空指挥机构决定后实施；
> （三）发生重大自然灾害、突发事件需要发放警报信号的，由事件发生地市、县（市）人民政府决定后实施。

[第 12 条 · 试鸣的行政决定与公告 · 查看 Lean 形式化](福州市人民防空警报设施管理办法.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 试鸣的行政决定与公告。试鸣须经同级政府决定，并于试鸣前五日发布公告。 -/
def rule12 (sameLevelDecision : Bool) (noticeDays : Nat) : Bool := sameLevelDecision && noticeDays == 5

theorem trialApprovedAndAnnounced : rule12 true 5 = true := by decide

example : rule12 true 5 = true := by decide
example : rule12 true 4 = false := by decide
```

</details>

> 第十三条　防空袭警报信号标准分为三类：
> （一）预先警报，鸣36秒，停24秒，重复三遍为一个周期，时间为三分钟；
> （二）空袭警报，鸣6秒，停6秒，重复十五遍为一个周期，时间为三分钟；
> （三）解除警报，连续长鸣一声，时间为三分钟。
> 平时抢险救灾或者遇突发事件发放的警报信号标准由市人民政府确定后向社会公布。

[第 13 条 · 平时应急信号标准公布程序 · 查看 Lean 形式化](福州市人民防空警报设施管理办法.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时应急信号标准公布程序。平时抢险救灾或者突发事件的信号标准由市政府确定后向社会公布。 -/
def rule13 (emergency cityDecision publication : Bool) : Bool := emergency && cityDecision && publication

theorem emergencyStandardPublicized : rule13 true true true = true := by decide

example : rule13 true true true = true := by decide
example : rule13 true false true = false := by decide
```

</details>

> 第十七条　本办法自 2006年1月1日起施行。

[第 17 条 · 何时开始施行 · 查看 Lean 形式化](福州市人民防空警报设施管理办法.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日数字编码核对2006年1月1日的起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def rule17 (date : Nat) : Bool := date ≥ 20060101

theorem effectiveFromJanuaryFirst2006 : rule17 20060101 = true := by decide

example : rule17 20060101 = true := by decide
example : rule17 20051231 = false := by decide
```

</details>

### [福州市住宅专项维修资金管理办法](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e)

索引公布日 2025-08-05，施行日 2025-11-01。

> 第四十一条　本办法所称住宅共用部位，是指根据法律、法规和房屋买卖合同，由单幢住宅内业主或者单幢住宅内业主以及与之结构相连的非住宅业主共用的部位，一般包括：住宅的基础、承重墙体、柱、梁、楼板、屋顶以及户外的墙面、门厅、楼梯间、走廊通道、通风采光井等。
> 本办法所称住宅共用设施设备，是指根据法律、法规和房屋买卖合同，由住宅业主或者住宅业主以及有关非住宅业主共用的附属设施设备，一般包括：电梯、天线、公共照明设施、消防设施、人民防空设施、绿地、道路、沟渠、池、污水井、共用车位、公益性文体设施和共用设施设备使用的建筑物、构筑物等。

[第 41 条 · 共用部位与设施定义 · 查看 Lean 形式化](福州市住宅专项维修资金管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共用部位与设施定义。法律法规及合同确定由住宅业主或有关非住宅业主共用的部位及附属设施依法纳入 -/
def housingCommonAreasAndEquipment (commonUseBasedOnLawOrContract residentialOwners structuralOrPublicArea singleOrConnectedStructure sharedAncillaryEquipment : Bool) : Bool :=
  commonUseBasedOnLawOrContract && residentialOwners && ((structuralOrPublicArea && singleOrConnectedStructure) || sharedAncillaryEquipment)

theorem housingCommonAreasAndEquipmentBoundary :
    housingCommonAreasAndEquipment true true true true true = true ∧ housingCommonAreasAndEquipment true false true true true = false := by decide

example : housingCommonAreasAndEquipment true true true true true = true := by decide
example : housingCommonAreasAndEquipment true false true true true = false := by decide
```

</details>

### [福州市保护城市中学小学幼儿园建设用地若干规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927)

国家库快照版本 4028abcc6127779301612859c6041927。

> 第九条　禁止将中学、小学、幼儿园的规划预留建设用地改作他用。因特殊情况需要调整的，市城乡规划主管部门必须征得市教育主管部门同意后，报市人民政府批准。

[第 9 条 · 规划预留建设用地改作他用 · 查看 Lean 形式化](福州市保护城市中学小学幼儿园建设用地若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划预留建设用地改作他用。特殊情况须先取得教育主管部门同意，再取得市政府批准。 -/
def mayRedesignate (special education government : Bool)
    (consentOrder approvalOrder : Nat) : Prop :=
  special = true ∧ education = true ∧ government = true ∧ consentOrder < approvalOrder

theorem redesignation_requires_prior_education_consent
    {special education government : Bool} {consentOrder approvalOrder : Nat}
    (h : mayRedesignate special education government consentOrder approvalOrder) :
    consentOrder < approvalOrder := h.2.2.2

example : mayRedesignate true true true 1 2 := by
  unfold mayRedesignate
  decide

example : ¬ mayRedesignate true true true 2 1 := by
  unfold mayRedesignate
  decide
```

</details>

> 第十一条　不得在中学、小学、幼儿园的现有用地内兴建教工住宅。
> 不得在中学、小学、幼儿园的现有用地内兴建与教学无关的建筑物、构筑物和其他设施。因特殊情况确需建设的，须征得市教育主管部门和市城乡规划主管部门同意后，报市人民政府批准。

[第 11 条 · 现有用地内的建设活动 · 查看 Lean 形式化](福州市保护城市中学小学幼儿园建设用地若干规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现有用地内的建设活动。教工住宅禁止兴建，与教学无关的设施须满足特殊确需及三方同意或批准。 -/
def mayBuildOnExistingLand
    (staffHousing teachingRelated exceptionalNeed education planning government : Bool) : Prop :=
  staffHousing = false ∧
    (teachingRelated = true ∨
      (exceptionalNeed = true ∧ education = true ∧ planning = true ∧ government = true))

theorem staff_housing_remains_prohibited
    {teachingRelated exceptionalNeed education planning government : Bool} :
    ¬ mayBuildOnExistingLand true teachingRelated exceptionalNeed education planning government := by
  intro h
  cases h.1

example : mayBuildOnExistingLand false false true true true true := by
  unfold mayBuildOnExistingLand
  decide

example : ¬ mayBuildOnExistingLand false false true true false true := by
  unfold mayBuildOnExistingLand
  decide
```

</details>

### [福州市保障台湾同胞投资权益若干规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663)

国家库快照版本 4028abcc6127779301612804c3b34663。

> 第九条
> 台湾同胞投资者及其聘用的台湾员工和子女、眷属在福州市购买商品房、租赁住房以及购物、住宿、就医、参观、旅行、通讯、安装私人付费住宅电话等付费标准与本市居民相同。

[第 9 条 · 非医疗的列举付费事项 · 查看 Lean 形式化](福州市保障台湾同胞投资权益若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非医疗的列举付费事项。符合身份、地域及事项条件时适用本市居民付费标准 -/
inductive CoveredParty where
  | investor | hiredTaiwanEmployee | child | dependent | other
  deriving DecidableEq

inductive PaymentActivity where
  | homePurchase | homeRental | shopping | lodging | visit | travel
  | communications | paidResidentialTelephoneInstallation | other
  deriving DecidableEq

def residentRateApplies (party : CoveredParty) (inFuzhou : Bool)
    (activity : PaymentActivity) : Bool :=
  decide (party ≠ CoveredParty.other) && inFuzhou &&
    decide (activity ≠ PaymentActivity.other)

theorem residentRateForEligibleLocalTransaction (party : CoveredParty)
    (activity : PaymentActivity) (eligible : party ≠ CoveredParty.other)
    (listed : activity ≠ PaymentActivity.other) :
    residentRateApplies party true activity = true := by
  simp [residentRateApplies, eligible, listed]

example : residentRateApplies .hiredTaiwanEmployee true .homeRental = true := rfl
example : residentRateApplies .investor false .shopping = false := rfl
example : residentRateApplies .other true .travel = false := rfl
```

</details>

> 第十六条
> 涉及台湾同胞投资企业的行政、事业性收费，按《福建省行政事业性收费管理条例》执行。

[第 16 条 · 涉及台湾同胞投资企业的行政、事业性收费 · 查看 Lean 形式化](福州市保障台湾同胞投资权益若干规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及台湾同胞投资企业的行政、事业性收费。两类收费适用条文指定的福建省管理条例 -/
inductive FeeKind where
  | administrative | publicInstitution | other

def provincialFeeRegulationApplies (involvesTaiwanInvestedEnterprise : Bool)
    (kind : FeeKind) : Bool :=
  involvesTaiwanInvestedEnterprise && (match kind with
    | .administrative | .publicInstitution => true
    | .other => false)

theorem designatedRegulationForBothFeeKinds :
    provincialFeeRegulationApplies true .administrative = true ∧
      provincialFeeRegulationApplies true .publicInstitution = true := ⟨rfl, rfl⟩

example : provincialFeeRegulationApplies true .publicInstitution = true := rfl
example : provincialFeeRegulationApplies false .administrative = false := rfl
example : provincialFeeRegulationApplies true .other = false := rfl
```

</details>

### [福州市全日制民办教育若干规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798)

国家库快照版本 4028abcc6127779301612805e9da4798。

> 第九条　民办学校的具体办学条件和设置标准由市人民政府参照同级同类公办学校的条件和标准规定。

[第 9 条 · 民办学校具体办学条件和设置标准的制定 · 查看 Lean 形式化](福州市全日制民办教育若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民办学校具体办学条件和设置标准的制定。制定主体为市人民政府，参照同级同类公办学校的条件与标准 -/
def usesPrescribedReference (setByMunicipalGovernment publicReference
    sameLevel sameCategory : Bool) : Bool :=
  setByMunicipalGovernment && publicReference && sameLevel && sameCategory

theorem bothComparabilityRequirementsNeeded (setByMunicipalGovernment publicReference
    sameLevel sameCategory : Bool)
    (complies : usesPrescribedReference setByMunicipalGovernment publicReference
      sameLevel sameCategory = true) : sameLevel = true ∧ sameCategory = true := by
  simp [usesPrescribedReference, Bool.and_eq_true] at complies
  exact ⟨complies.1.2, complies.2⟩

example : usesPrescribedReference true true true true = true := rfl
example : usesPrescribedReference true true true false = false := rfl
example : usesPrescribedReference false true true true = false := rfl
```

</details>

### [福州市农业技术推广若干规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4)

国家库快照版本 4028abcc61277793016128007e7041d4。

> 第三条
> 农业技术推广网络由市、县(市、区)的农业技术推广中心(站)、乡(镇)农业技术推广中心(站)、村农业技术推广组组成。

[第 3 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市农业技术推广若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。市县农业技术推广中心站、乡镇农业技术推广中心站及村农业技术推广组构成网络。 -/
def extensionNetworkMember (institution : Nat) : Bool :=
  decide (1 ≤ institution ∧ institution ≤ 4)
theorem extensionNetworkMember_rule : extensionNetworkMember 4 = true := by decide
example : extensionNetworkMember 4 = true := by decide
example : extensionNetworkMember 5 = false := by decide
```

</details>

> 第十五条
> 在乡(镇)农业技术推广中心(站)从事农业技术推广工作30年(女25年)以上的农业技术人员，退休后享受原标准工资百分之百退休金。

[第 15 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市农业技术推广若干规定.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。乡镇推广中心站从事农业技术推广的退休农业技术人员，女性年限至少二十五年，其他至少三十年，享受原标准工资全额退休金。 -/
def fullOriginalSalaryPension (retiredEligibleTechnician female : Bool) (serviceYears : Nat) : Bool :=
  retiredEligibleTechnician && decide ((if female then 25 else 30) ≤ serviceYears)
theorem fullOriginalSalaryPension_rule : fullOriginalSalaryPension true true 25 = true ∧ fullOriginalSalaryPension true false 25 = false := by decide
example : fullOriginalSalaryPension true true 25 = true := by decide
example : fullOriginalSalaryPension true false 29 = false := by decide
```

</details>

> 第十七条
> 农业技术推广机构、农业科研单位和有关院校可根据农村经济发展的需要，兴办经济实体，开展技术指导与物资供应相结合等多种形式的经营服务，其合法经营和收入受法律保护。

[第 17 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市农业技术推广若干规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。农业推广机构、农业科研单位和有关院校可依农村经济发展需要办实体及开展经营服务，合法经营和收入受保护。 -/
def extensionEnterpriseService (institution : Nat) (ruralNeed lawfulBusiness : Bool) : Bool × Bool :=
  let eligible := decide (1 ≤ institution ∧ institution ≤ 3)
  (eligible && ruralNeed, eligible && lawfulBusiness)
theorem extensionEnterpriseService_rule : extensionEnterpriseService 3 true true = (true, true) := by decide
example : extensionEnterpriseService 3 true true = (true, true) := by decide
example : extensionEnterpriseService 3 true false = (true, false) := by decide
```

</details>

> 第十八条
> 乡、村的农业技术推广站、水技站、林业站、植保站、经管站、水管站、畜牧兽医站、种子站、农机站、气象站，以及农民技术组织、专业合作社和城镇其他各类事业单位为农业生产提供技术服务或劳务所取得的收入，暂免征收所得税。
> 农业机耕、排灌、病虫害防治、植保、农牧保险，以及相关的技术培训业务，禽畜、水生动物的配种和疾病防治免征营业税。

[第 18 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市农业技术推广若干规定.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。所列单位为农业生产提供技术服务或劳务的所得暂免所得税。对本条列举的非敏感业务建模其营业税免征条件。 -/
def agriculturalTaxRelief (listedProvider agriculturalServiceIncome : Bool) (activity : Nat) : Bool × Bool :=
  (listedProvider && agriculturalServiceIncome, decide (1 ≤ activity ∧ activity ≤ 4))
theorem agriculturalTaxRelief_rule : agriculturalTaxRelief true true 4 = (true, true) := by decide
example : agriculturalTaxRelief true true 4 = (true, true) := by decide
example : agriculturalTaxRelief true false 5 = (false, false) := by decide
```

</details>

### [福州市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b)

索引公布日 2021-12-22，施行日 2021-12-22。

> 第十二条　市历史文化名城保护管理机构负责组织编制和调整历史文化名城保护名录。
> 市历史文化名城保护管理机构应当会同自然资源和规划、城乡建设、文化和旅游、文物、住房保障和房产管理等主管部门和园林部门，普查本市的历史文化资源，发现具有保护价值的，及时提出将其列入保护名录的意见。
> 除国务院和福建省人民政府批准公布的保护项目外，对拟列入保护名录的保护项目，市历史文化名城保护管理机构应当会同有关部门组织专家论证并向社会公示，报市人民政府批准后公布。

[第 12 条 · 拟列入保护名录的市级程序 · 查看 Lean 形式化](福州市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拟列入保护名录的市级程序。国务院或省政府批准公布的保护项目除外，其余拟列入项目须组织专家论证、向社会公示并报市政府批准后公布 -/
def requiresMunicipalListingProcedure
    (proposedForListing stateApprovedAndPublished provinceApprovedAndPublished : Bool) : Bool :=
  proposedForListing && !(stateApprovedAndPublished || provinceApprovedAndPublished)

theorem provincialPublicationExemptsMunicipalProcedure (proposed statePublished : Bool) :
    requiresMunicipalListingProcedure proposed statePublished true = false := by
  cases proposed <;> cases statePublished <;> rfl

example : requiresMunicipalListingProcedure true false false = true := rfl
example : requiresMunicipalListingProcedure true true false = false := rfl
```

</details>

> 第十八条　历史文化街区、名镇、名村，历史风貌区、传统村落和历史建筑群的保护范围包括核心保护范围、建设控制地带。必要时，可以在建设控制地带外划定环境协调区，具体范围由市历史文化名城保护管理机构会同自然资源和规划、城乡建设、文物等相关主管部门确定，并列入保护规划，依法报经批准后公布。

[第 18 条 · 环境协调区的划定与公布 · 查看 Lean 形式化](福州市历史文化名城保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境协调区的划定与公布。必要时可在建设控制地带外划定环境协调区，具体范围由有关机构会同确定、列入保护规划并依法报经批准后公布 -/
def canPublishCoordinationZone
    (necessary outsideConstructionControl jointlyDetermined inProtectionPlan approved : Bool) : Prop :=
  necessary = true ∧ outsideConstructionControl = true ∧ jointlyDetermined = true ∧
    inProtectionPlan = true ∧ approved = true

theorem coordinationZonePublicationRequiresApproval
    (necessary outsideControl jointlyDetermined inPlan approved : Bool)
    (conditions : canPublishCoordinationZone necessary outsideControl jointlyDetermined inPlan approved) :
    approved = true :=
  conditions.2.2.2.2

example : canPublishCoordinationZone true true true true true := by
  unfold canPublishCoordinationZone
  decide

example : ¬ canPublishCoordinationZone true false true true true := by
  unfold canPublishCoordinationZone
  decide
```

</details>

### [福州市古树名木保护管理办法](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9)

索引公布日 2023-12-01，施行日 2024-01-01。

> 第二十二条　古树名木按照不小于树冠垂直投影外五米划定保护范围。

[第 22 条 · 古树保护范围最小外延 · 查看 Lean 形式化](福州市古树名木保护管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树保护范围最小外延。保护范围以树冠垂直投影边界向外不小于五米划定 -/
def treeProtectionExtensionAllowed (historicTree : Bool) (metersOutsideCrown : Nat) : Bool :=
  historicTree && decide (5 ≤ metersOutsideCrown)

theorem treeProtectionDistanceBoundary :
    treeProtectionExtensionAllowed true 5 = true ∧ treeProtectionExtensionAllowed true 4 = false := by decide

example : treeProtectionExtensionAllowed true 6 = true := by decide
example : treeProtectionExtensionAllowed false 5 = false := by decide
```

</details>

### [福州市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479)

国家库快照版本 4028abcc6127779301612802d94b4479。

> 第一条　为了加强城乡规划管理，统筹协调城乡空间布局，改善人居环境，保护历史文化和生态环境，促进城乡经济社会全面协调可持续发展，加快建设滨海滨江现代化国际大都市，根据《中华人民共和国城乡规划法》、《福建省实施\<中华人民共和国城乡规划法\>办法》和有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](福州市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。0至3分别表示空间布局统筹、人居环境改善、历史文化保护和生态环境保护。 -/
def rule1 (goal : Nat) : Bool := goal ≤ 3

theorem ecologicalProtectionPlanningGoal : rule1 3 = true := by decide

example : rule1 3 = true := by decide
example : rule1 4 = false := by decide
```

</details>

> 第七条　建立健全城乡规划制定、实施、修改和监督检查的公众参与制度，通过论证会、听证会和其他方式、渠道，广泛听取专家和公众意见。
> 城乡规划主管部门应当建立规划信息公开平台，及时依法公布批准的城乡规划及相关规划信息，但依法不得公开的除外。

[第 7 条 · 获批规划公开 · 查看 Lean 形式化](福州市城乡规划条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 获批规划公开。对已获批且依法可以公开的城乡规划应及时公布。 -/
def rule7 (approved confidentialByLaw : Bool) : Bool := approved && !confidentialByLaw

theorem approvedPlanningInformationPublished : rule7 true false = true := by decide

example : rule7 true false = true := by decide
example : rule7 true true = false := by decide
```

</details>

> 第二十五条　市确定的重大建设项目，确需在城乡规划确定的建设用地范围以外选址的，应当委托具有相应资质的城乡规划编制单位出具选址可行性论证报告后，由城乡规划主管部门组织论证，确定是否核发项目选址意见书。

[第 25 条 · 建设用地范围外重大项目选址论证 · 查看 Lean 形式化](福州市城乡规划条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设用地范围外重大项目选址论证。确需在规划建设用地外选址的市定重大项目，需由有资质单位先出具报告，再由主管部门组织论证。 -/
def rule25 (major outsideNeeded qualifiedReport authorityReview : Bool) : Bool := major && outsideNeeded && qualifiedReport && authorityReview

theorem outsideLandProjectRequiresReport : rule25 true true true true = true := by decide

example : rule25 true true true true = true := by decide
example : rule25 true true false true = false := by decide
```

</details>

> 第三十五条　建设单位应当在建设工地的明显位置公示该建设项目的建设工程规划总平面图及其主要规划技术指标，建设工程竣工前不得损毁公示牌。国家保密工程、军事设施等法律、行政法规规定不得公开的除外。

[第 35 条 · 工地公示 · 查看 Lean 形式化](福州市城乡规划条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工地公示。依法可公开时建设单位应在显著位置公示总平面图与主要技术指标。 -/
def rule35 (disclosable visible sitePlan mainIndicators : Bool) : Bool := disclosable && visible && sitePlan && mainIndicators

theorem visibleSitePlanningDisclosure : rule35 true true true true = true := by decide

example : rule35 true true true true = true := by decide
example : rule35 true true true false = false := by decide
```

</details>

> 第四十三条　除下列情形之外，不得修改控制性详细规划：
> （一）因总体规划发生变化，对规划控制区的功能和布局产生重大影响，确需修改的；
> （二）因基础设施、公共服务设施、国家和省、市重大项目建设对控制性详细规划控制区功能和布局产生重大影响，确需修改的；
> （三）经评估，原控制性详细规划确需修改的；
> （四）法律、法规规定的其他情形。

[第 43 条 · 控制性详细规划修改 · 查看 Lean 形式化](福州市城乡规划条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 控制性详细规划修改。总体规划变化或重大建设影响均需具备重大影响和确需修改，也保留评估和法定事由。 -/
def rule43 (overallChange majorConstruction majorImpact necessary evaluationRequires statutoryGround : Bool) : Bool := ((overallChange || majorConstruction) && majorImpact && necessary) || evaluationRequires || statutoryGround

theorem evaluationSupportsPlanAmendment : rule43 false false false false true false = true := by decide

example : rule43 false false false false true false = true := by decide
example : rule43 true false true false false false = false := by decide
```

</details>

> 第五十条　对违反本条例规定的行为，《中华人民共和国城乡规划法》、《福建省实施\<中华人民共和国城乡规划法\>办法》等有关法律、法规已有规定的，从其规定。
> 城乡规划主管部门对违反本条例规定的行为实施行政处罚。依法由行使相对集中行政处罚权机关实施行政处罚的，从其规定。

[第 50 条 · 相对集中行政处罚权 · 查看 Lean 形式化](福州市城乡规划条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相对集中行政处罚权。依法相对集中时由行使相对集中处罚权的机关实施，否则由规划主管部门实施。 -/
def rule50 (centralized : Bool) (authority : Nat) : Bool := if centralized then authority == 1 else authority == 0

theorem centralizedAuthorityApplies : rule50 true 1 = true := by decide

example : rule50 true 1 = true := by decide
example : rule50 true 0 = false := by decide
```

</details>

> 第五十一条　采取没收违法建筑物、构筑物或者违法收入处罚的，在作出没收处罚决定后，应当将没收的违法建筑物、构筑物或者违法收入按照有关规定处理。

[第 51 条 · 没收物与收入的处置顺序 · 查看 Lean 形式化](福州市城乡规划条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 没收物与收入的处置顺序。应在作出没收处罚决定后依规定处理没收对象。 -/
def rule51 (decisionTime disposalTime : Nat) (accordingToRules : Bool) : Bool := (decisionTime < disposalTime) && accordingToRules

theorem disposalFollowsConfiscationDecision : rule51 1 2 true = true := by decide

example : rule51 1 2 true = true := by decide
example : rule51 2 1 true = false := by decide
```

</details>

> 第五十三条　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的单位或者个人，接到城乡规划主管部门停止建设通知书或者限期拆除的决定书后，当事人不停止建设或者逾期不拆除的，由市、县（市、区）人民政府责成有关部门依法采取查封施工现场、强制拆除等强制措施。

[第 53 条 · 政府责成执行 · 查看 Lean 形式化](福州市城乡规划条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府责成执行。违建在收到相应文书后不停建或逾期不拆除时，由相应政府责成部门依法执行。 -/
def rule53 (unlawfulBuild stopNotice continues demolitionDecision overdue : Bool) : Bool := unlawfulBuild && ((stopNotice && continues) || (demolitionDecision && overdue))

theorem continuedWorkAfterNotice : rule53 true true true false false = true := by decide

example : rule53 true true true false false = true := by decide
example : rule53 true false true false false = false := by decide
```

</details>

> 第五十五条　本条例自2015年12月1日起施行，1997年8月29日福州市第十届人民代表大会常务委员会第三十一次会议通过，1999年10月22日福建省第九届人民代表大会常务委员会第十四次会议批准的《福州市城市规划管理条例》同时废止。

[第 55 条 · 何时开始施行 · 查看 Lean 形式化](福州市城乡规划条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。2015年12月1日同时触发本条例施行及原城市规划管理条例废止。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def rule55 (date : Nat) (event : Nat) : Bool := (date ≥ 20151201) && (event == 0 || event == 1)

theorem newAndFormerOrdinanceTransition : rule55 20151201 1 = true := by decide

example : rule55 20151201 1 = true := by decide
example : rule55 20151130 1 = false := by decide
```

</details>

### [福州市城市供水管理办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c)

索引公布日 2011-07-28。

> 第十九条　工业用水要采取循环用水、一水多用、废水处理综合利用等节约用水措施，不断提高工业用水的重复利用率。

[第 19 条 · 工业用水节约与回用义务 · 查看 Lean 形式化](福州市城市供水管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业用水节约与回用义务。工业用水应采取条列循环复用综合利用等节水措施 -/
def industrialWaterSavingMeasures (industrialWaterUse waterRecirculation sequentialReuse treatedWastewaterReuse : Bool) : Bool :=
  industrialWaterUse && (waterRecirculation || sequentialReuse || treatedWastewaterReuse)

theorem industrialWaterSavingMeasuresBoundary :
    industrialWaterSavingMeasures true true true true = true ∧ industrialWaterSavingMeasures false true true true = false := by decide

example : industrialWaterSavingMeasures true true true true = true := by decide
example : industrialWaterSavingMeasures false true true true = false := by decide
```

</details>

### [福州市城市公园管理办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a)

国家库快照版本 4028abcc6127779301612864a98b239a。

> 第十条　公园建设中的园林绿化部分和非营业性建设项目，依照税法和城市园林绿化法规免收有关税费。

[第 10 条 · 公园建设中有关税费的减免范围 · 查看 Lean 形式化](福州市城市公园管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园建设中有关税费的减免范围。依照税法和城市园林绿化法规对园林绿化部分及非营业性建设项目免收有关税费 -/
def parkConstructionExemptionApplies (parkConstruction landscaping nonBusiness
    meetsTaxAndLandscapingRules : Bool) : Bool :=
  parkConstruction && (landscaping || nonBusiness) && meetsTaxAndLandscapingRules

theorem eitherListedParkConstructionQualifies (landscaping nonBusiness : Bool)
    (listed : landscaping = true ∨ nonBusiness = true) :
    parkConstructionExemptionApplies true landscaping nonBusiness true = true := by
  rcases listed with h | h <;> simp [parkConstructionExemptionApplies, h]

example : parkConstructionExemptionApplies true false true true = true := rfl
example : parkConstructionExemptionApplies true false false true = false := rfl
example : parkConstructionExemptionApplies true true false false = false := rfl
```

</details>

### [福州市城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15)

2023年8月29日通过，2023年9月22日福建省人大常委会批准。

> 第十八条　养犬登记证或者犬牌遗失的，养犬人应当自遗失之日起十五日内向原登记机关申请补发。
> 禁止伪造、变造、涂改、冒用、转让、买卖养犬登记证、犬牌、犬只身份识别信息、犬只狂犬病免疫证明。

[第 18 条 · 第一款 · 查看 Lean 形式化](福州市城市养犬管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def timelyReplacement (days : Nat) (originalAuthority : Bool) : Prop :=
  days ≤ 15 ∧ originalAuthority = true

theorem late_replacement_application (days : Nat) (originalAuthority : Bool)
    (late : 15 < days) : ¬ timelyReplacement days originalAuthority := by
  intro timely
  exact Nat.not_lt_of_ge timely.1 late

example : timelyReplacement 15 true := by unfold timelyReplacement; decide
example : ¬ timelyReplacement 16 true := by unfold timelyReplacement; decide
example : ¬ timelyReplacement 15 false := by unfold timelyReplacement; decide
```

</details>

### [福州市城市内河管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689)

索引公布日 2026-07-29，施行日 2026-08-15。

> 第一条　为了加强本市城市内河管理，发挥城市内河防洪排涝、生态环境、旅游休闲等综合功能，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》、《福建省河道保护管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](福州市城市内河管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。0、1、2分别表示防洪排涝、生态环境和旅游休闲功能。 -/
def rule1 (functionCode : Nat) : Bool := functionCode ≤ 2

theorem recreationAmongRiverFunctions : rule1 2 = true := by decide

example : rule1 2 = true := by decide
example : rule1 3 = false := by decide
```

</details>

> 第五条　城市内河管理实行河长制。本市各级河长负责组织领导相应河段的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作，指导协调和统筹解决相应河段出现的重点难点问题。

[第 5 条 · 河长组织领导责任 · 查看 Lean 形式化](福州市城市内河管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河长组织领导责任。相应河段内河长组织领导保护治理事项。 -/
def rule5 (assignedReach protectedMatter : Bool) : Bool := assignedReach && protectedMatter

theorem riverChiefForAssignedReach : rule5 true true = true := by decide

example : rule5 true true = true := by decide
example : rule5 false true = false := by decide
```

</details>

> 第十六条　城市内河水系实行联排联调，联合调度库湖闸站、联动排水引水，实施排水防涝、生态补水，保证河道畅通、水体质量和合理生态流量，保护城市内河生态环境。

[第 16 条 · 联排联调措施 · 查看 Lean 形式化](福州市城市内河管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联排联调措施。联排联调包含库湖闸站联合调度与排水引水联动。 -/
def rule16 (coordinatedDispatch linkedDrainageDiversion : Bool) : Bool := coordinatedDispatch && linkedDrainageDiversion

theorem jointDispatchAndDrainageDiversion : rule16 true true = true := by decide

example : rule16 true true = true := by decide
example : rule16 false true = false := by decide
```

</details>

> 第十七条　城市内河清淤采取常态化清淤和应急清淤相结合的模式，及时控制和消除内源污染，提升城市内河水体质量，保障河道行洪需求。

[第 17 条 · 清淤模式 · 查看 Lean 形式化](福州市城市内河管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清淤模式。城市内河采用常态化与应急清淤相结合的模式。 -/
def rule17 (routine emergency : Bool) : Bool := routine && emergency

theorem routineAndEmergencyDredging : rule17 true true = true := by decide

example : rule17 true true = true := by decide
example : rule17 true false = false := by decide
```

</details>

> 第二十二条　在城市内河管理范围内，禁止下列行为：
> （一）擅自放养动物、捞取鱼虫、张网捕鱼；
> （二）抛弃、掩埋动物尸体；
> （三）倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾、建筑垃圾等固体废物；
> （四）炸鱼、毒鱼、电鱼；
> （五）未经城镇污水集中处理设施处理直接排放污水；
> （六）擅自建设与防洪、水文、交通、园林景观、取水、排水、排污管网无关的设施；
> （七）损毁坝闸、护坡、码头、驳岸、护栏等城市内河设施；
> （八）弃置、堆放、流放影响行洪、航运和水工程安全的物体；
> （九）从事打井、钻探、爆破、挖筑池塘、采石、取土等危害堤防安全的活动；
> （十）擅自占用城市内河水域从事餐饮、娱乐等经营活动；
> （十一）侵占城市内河规划岸线；
> （十二）擅自截弯取直，擅自填堵、缩窄、硬化城市内河；
> （十三）擅自铺设缆线、管道；
> （十四）法律、法规规定的其他损坏城市内河设施，破坏城市内河生态环境的行为。

[第 22 条 · 第五项排污禁止 · 查看 Lean 形式化](福州市城市内河管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项排污禁止。管理范围内禁止未经城镇集中处理直接排放污水。 -/
def rule22 (withinArea directlyDischarged treatedCentrally : Bool) : Bool := withinArea && directlyDischarged && !treatedCentrally

theorem untreatedDirectDischargeProhibited : rule22 true true false = true := by decide

example : rule22 true true false = true := by decide
example : rule22 true true true = false := by decide
```

</details>

> 第三十一条　本条例所称中心城区包括福州市辖区（不含晋安区宦溪镇、寿山乡和日溪乡）和闽侯县荆溪镇、上街镇、南屿镇、南通镇、尚干镇、祥谦镇、青口镇以及连江县琯头镇。

[第 31 条 · 中心城区范围 · 查看 Lean 形式化](福州市城市内河管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中心城区范围。辖区排除列名三个乡镇，另纳入原文列名的闽侯县乡镇及连江县琯头镇。 -/
def rule31 (withinCityDistrict excludedTown listedMinhouTown guantou : Bool) : Bool := (withinCityDistrict && !excludedTown) || listedMinhouTown || guantou

theorem listedTownsInCenter : rule31 false false false true = true := by decide

example : rule31 false false false true = true := by decide
example : rule31 true true false false = false := by decide
```

</details>

### [福州市城市排水设施建设与管理办法](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第二十二条　城市排水设施管护单位，应当按照有关标准、规范和操作规程对城市排水设施进行维护，定期进行清淤疏浚，确保城市排水设施完好、畅通、安全运行。

[第 22 条 · 城市排水管护单位维护责任 · 查看 Lean 形式化](福州市城市排水设施建设与管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市排水管护单位维护责任。按有关规范维护并定期清淤，保障设施完好畅通安全运行 -/
def urbanDrainageMaintenanceDuty (municipalDrainageCustodian followsMaintenanceStandards periodicMaintenance operatingConditionMaintained : Bool) : Bool :=
  municipalDrainageCustodian && followsMaintenanceStandards && periodicMaintenance && operatingConditionMaintained

theorem urbanDrainageMaintenanceDutyBoundary :
    urbanDrainageMaintenanceDuty true true true true = true ∧ urbanDrainageMaintenanceDuty true true true false = false := by decide

example : urbanDrainageMaintenanceDuty true true true true = true := by decide
example : urbanDrainageMaintenanceDuty true true true false = false := by decide
```

</details>

### [福州市城市部分社会事业设施建设和保护规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d)

国家库快照版本 4028abcc61277793016128637403227d。

> 第十四条　 本规定由福州市人民政府负责应用解释

[第 14 条 · 全文 · 查看 Lean 形式化](福州市城市部分社会事业设施建设和保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。福州市人民政府负责本规定的应用解释。 -/
def cityApplicationInterpretation14 (fuzhouMunicipalGovernment appliesThisRegulation applicationInterpretation : Bool) : Bool := fuzhouMunicipalGovernment && appliesThisRegulation && applicationInterpretation
theorem cityApplicationInterpretation14Positive : cityApplicationInterpretation14 true true true = true := rfl
example : cityApplicationInterpretation14 true true true = true := rfl
example : cityApplicationInterpretation14 false true true = false := rfl
```

</details>

### [福州市寿山石资源保护办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33)

国家库快照版本 4028abcc612777930161285ad4641a33。

> 第十二条
> 除按照国家规定可以转让的情形外，寿山石探矿权、采矿权不得转让。确需转让的，应当经国家规定的行政主管部门批准。禁止将探矿权、采矿权倒卖牟利。

[第 12 条 · 探矿权和采矿权转让 · 查看 Lean 形式化](福州市寿山石资源保护办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 探矿权和采矿权转让。转让须属于国家规定允许的情形、确需转让并经指定主管部门批准，禁止倒卖牟利 -/
def transferMeetsArticle12
    (permittedByNationalRules transferNeeded approved resaleForProfit : Bool) : Bool :=
  permittedByNationalRules && transferNeeded && approved && !resaleForProfit

theorem approvalDoesNotPermitResaleForProfit (nationalException transferNeeded : Bool) :
    transferMeetsArticle12 nationalException transferNeeded true true = false := by
  cases nationalException <;> cases transferNeeded <;> rfl

example : transferMeetsArticle12 true true true false = true := rfl
example : transferMeetsArticle12 true true false false = false := rfl
```

</details>

> 第十五条
> 违反本办法第七条规定，超过批准范围开采寿山石的，由福州市国土资源行政主管部门责令退回批准范围内开采，赔偿损失，没收越界开采的寿山石和违法所得；拒不退回批准范围内开采的，吊销采矿许可证，可以并处三万元以上五万元以下的罚款。

[第 15 条 · 越界开采并拒不退回的并处罚款 · 查看 Lean 形式化](福州市寿山石资源保护办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 越界开采并拒不退回的并处罚款。违反第七条且超批准范围开采并拒不退回时，可以并处三万元以上五万元以下的罚款 -/
def article15FineAvailable
    (violatesArticle7 beyondApprovedArea refusesToReturn : Bool) (yuan : Nat) : Prop :=
  violatesArticle7 = true ∧ beyondApprovedArea = true ∧ refusesToReturn = true ∧
    30000 ≤ yuan ∧ yuan ≤ 50000

theorem refusalFineHasMinimum (violatesArticle7 beyondApprovedArea refusesToReturn : Bool)
    (yuan : Nat)
    (available : article15FineAvailable violatesArticle7 beyondApprovedArea refusesToReturn yuan) :
    30000 ≤ yuan :=
  available.2.2.2.1

example : article15FineAvailable true true true 50000 := by
  unfold article15FineAvailable
  decide

example : ¬ article15FineAvailable true true false 40000 := by
  unfold article15FineAvailable
  decide
```

</details>

### [福州市寿山石雕刻技艺保护规定](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3)

索引公布日 2021-12-22，施行日 2022-03-01。

> 第十七条　市市场监督管理行政主管部门应当依法开展"寿山石雕"地理标志证明商标专用权保护工作。

[第 17 条 · 全文 · 查看 Lean 形式化](福州市寿山石雕刻技艺保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市市场监管部门依法保护寿山石雕地理标志证明商标专用权。 -/
def shoushanMarkProtection17 (cityMarketRegulator shoushanStoneCarving certificationGeographicalMark exclusiveRight : Bool) : Bool := cityMarketRegulator && shoushanStoneCarving && certificationGeographicalMark && exclusiveRight
theorem shoushanMarkProtection17Positive : shoushanMarkProtection17 true true true true = true := rfl
example : shoushanMarkProtection17 true true true true = true := rfl
example : shoushanMarkProtection17 true false true true = false := rfl
```

</details>

### [福州市志愿服务条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276)

国家库快照版本 4028abcc612777930161280105d64276。

> 第十四条　志愿服务组织应当对志愿者的个人信息保密，未经志愿者本人同意，志愿服务组织不得公开或者向第三方提供。

[第 14 条 · 全文 · 查看 Lean 形式化](福州市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。志愿组织对志愿者个人信息保密，未经本人同意禁止公开或向第三方提供。 -/
def volunteerDisclosureBar14 (volunteerOrganization volunteerPersonalInfo consent publicDisclosure thirdPartyProvision : Bool) : Bool := volunteerOrganization && volunteerPersonalInfo && !consent && (publicDisclosure || thirdPartyProvision)
theorem volunteerDisclosureBar14Positive : volunteerDisclosureBar14 true true false false true = true := rfl
example : volunteerDisclosureBar14 true true false false true = true := rfl
example : volunteerDisclosureBar14 true true true false true = false := rfl
```

</details>

> 第二十条　志愿服务范围包括助老扶弱、扶贫济困、社区服务、公共文明引导、大型社会活动、科教服务、环境保护、文化传播传承、抢险救灾、人道服务等关爱他人、关爱社会、关爱自然的社会公益活动。

[第 20 条 · 全文 · 查看 Lean 形式化](福州市志愿服务条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。志愿服务范围包括关爱他人、社会及自然的所列公益活动。 -/
def volunteeringScope20 (publicBenefit assistsVulnerable povertyRelief community publicCivility majorEvents scienceEducation environment culture rescue humanitarian : Bool) : Bool := publicBenefit && (assistsVulnerable || povertyRelief || community || publicCivility || majorEvents || scienceEducation || environment || culture || rescue || humanitarian)
theorem volunteeringScope20Positive : volunteeringScope20 true false false false false false false true false false false = true := rfl
example : volunteeringScope20 true false false false false false false true false false false = true := rfl
example : volunteeringScope20 false true false false false false false false false false false = false := rfl
```

</details>

### [福州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481)

索引公布日 2020-07-31，施行日 2020-10-01。

> 第三十三条　任何单位和个人都有权对不文明行为进行劝阻、制止。不文明行为人应当听从劝阻，不得打击报复劝阻人、制止人。
> 市、县（市、区）人民政府应当通过举报电话、邮箱、微信平台等，受理市民对不文明行为的举报、投诉，并对举报人、投诉人的信息予以保密。

[第 33 条 · 第二款 · 查看 Lean 形式化](福州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。市、县（市、区）人民政府应当受理市民对不文明行为的举报、投诉，并对举报人、投诉人的信息保密。 -/
inductive SubmissionKind where
  | report | complaint | other

def coveredSubmission (localGovernment resident uncivilConduct : Bool)
    (kind : SubmissionKind) : Bool :=
  localGovernment && resident && uncivilConduct &&
    (match kind with
     | .report | .complaint => true
     | .other => false)

def acceptanceRequired := coveredSubmission
def confidentialityRequired := coveredSubmission

theorem complaintTriggersAcceptanceAndConfidentiality
    (localGovernment resident uncivilConduct : Bool)
    (government : localGovernment = true) (citizen : resident = true)
    (conduct : uncivilConduct = true) :
    acceptanceRequired localGovernment resident uncivilConduct .complaint = true ∧
    confidentialityRequired localGovernment resident uncivilConduct .complaint = true := by
  simp [acceptanceRequired, confidentialityRequired, coveredSubmission,
    government, citizen, conduct]

example : confidentialityRequired true true true .report = true := by decide
example : acceptanceRequired true true false .complaint = false := by decide
```

</details>

> 第三十四条　违反本条例规定，实施不文明行为，情节严重或者社会影响恶劣的，相关行政主管部门可以将违法行为通过适当方式予以曝光，但是涉及个人隐私、国家秘密、商业秘密、未成年人个人信息以及法律、法规规定不得曝光的信息除外。

[第 34 条 · 全条 · 查看 Lean 形式化](福州市文明行为促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。违反本条例的不文明行为情节严重或社会影响恶劣时，相关行政主管部门可以通过适当方式曝光。涉及个人隐私、国家秘密、商业秘密、未成年人个人信息或法规禁止曝光的信息除外。 -/
def protectedInformation (privacy stateSecret tradeSecret minorInfo legallyBarred : Bool) :
    Bool :=
  privacy || stateSecret || tradeSecret || minorInfo || legallyBarred

def exposurePermitted (competentDepartment suitableMethod violation serious adverseImpact
    privacy stateSecret tradeSecret minorInfo legallyBarred : Bool) : Bool :=
  competentDepartment && suitableMethod && violation && (serious || adverseImpact) &&
    !(protectedInformation privacy stateSecret tradeSecret minorInfo legallyBarred)

theorem protectedInformationBlocksExposure
    (department suitable violation serious impact privacy state trade minor barred : Bool)
    (hasProtectedInformation : protectedInformation privacy state trade minor barred = true) :
    exposurePermitted department suitable violation serious impact privacy state trade minor barred =
      false := by
  simp [exposurePermitted, hasProtectedInformation]

example : exposurePermitted true true true false true false false false false false = true :=
  by decide
example : exposurePermitted true true true true true false false false true false = false :=
  by decide
```

</details>

> 第四十二条　有本条例第三十五条、第三十六条行为之一，拒不改正或者多次违反的，由有关行政主管部门在法律、法规规定的处罚幅度范围内从重处罚。

[第 42 条 · 全条 · 查看 Lean 形式化](福州市文明行为促进条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。有第三十五条或第三十六条所列行为且拒不改正或者多次违反的，由有关行政主管部门在法定幅度内从重处罚。 -/
def withinRangeAggravationRequired (article35 article36 refusal repeated : Bool) : Bool :=
  (article35 || article36) && (refusal || repeated)

theorem repeatedArticle36ViolationTriggersAggravation (article35 article36 refusal repeated : Bool)
    (trafficConduct : article36 = true) (repetition : repeated = true) :
    withinRangeAggravationRequired article35 article36 refusal repeated = true := by
  simp [withinRangeAggravationRequired, trafficConduct, repetition]

example : withinRangeAggravationRequired true false true false = true := by decide
example : withinRangeAggravationRequired false false true true = false := by decide
```

</details>

### [福州市海上丝绸之路史迹保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea)

索引公布日 2018-08-10，施行日 2018-10-01。

> 第一条　为了加强福州市海上丝绸之路史迹(以下简称"海丝史迹")的保护，促进海丝史迹的合理利用，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《福建省文物保护管理条例》和《福建省历史文化名城名镇名村和传统村落保护条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](福州市海上丝绸之路史迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例同时以史迹保护和合理利用为目标 -/
def heritagePurposeCovered (protects reasonablyUses : Bool) : Bool :=
  protects && reasonablyUses

theorem heritagePurposeIncludesReasonableUse {protects reasonablyUses : Bool}
    (h : heritagePurposeCovered protects reasonablyUses = true) : reasonablyUses = true := by
  cases protects <;> cases reasonablyUses <;> simp_all [heritagePurposeCovered]

example : heritagePurposeCovered true true = true := rfl
example : heritagePurposeCovered true false = false := rfl
```

</details>

> 第四条　市、[县（市、区）人民政府]{.mark}负责本行政区域内海丝史迹保护工作，建立联席会议制度，统筹、协调、解决海丝史迹保护的重大事项及相关工作。

[第 4 条 · 联席会议制度 · 查看 Lean 形式化](福州市海上丝绸之路史迹保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联席会议制度。市、县级政府均对所辖区域承担史迹保护职责并建立联席会议制度 -/
inductive HeritageAuthority where
  | municipal | countyLevel | other

def mustEstablishJointMeeting (authority : HeritageAuthority) (inJurisdiction : Bool) : Bool :=
  match authority with
  | .municipal | .countyLevel => inJurisdiction
  | .other => false

theorem countyEstablishesJointMeeting : mustEstablishJointMeeting .countyLevel true = true := rfl

example : mustEstablishJointMeeting .municipal true = true := rfl
example : mustEstablishJointMeeting .countyLevel false = false := rfl
```

</details>

> 第十五条　海丝史迹保护规划应当分类划定海丝史迹的保护区域：
> （一）对列入世界文化遗产名录和中国世界文化遗产预备名单的，应当划定遗产区和缓冲区，并设立界碑（桩）；
> （二）对未列入世界文化遗产名录或者中国世界文化遗产预备名单，但属于文物保护单位的，应当划定保护范围和建设控制地带；
> （三）对不属于文物保护单位，但列入不可移动文物登记点和历史建筑、传统风貌建筑的，应当划定保护范围。

[第 15 条 · 分类划定保护区域 · 查看 Lean 形式化](福州市海上丝绸之路史迹保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类划定保护区域。保护规划按各项所列的史迹类别要求划界并在适用时设立界碑或界桩 -/
inductive HeritagePlanningClass where
  | listedHeritage | protectedMonument | registeredSiteOrBuilding

def protectionPlanComplete (category : HeritagePlanningClass)
    (heritageArea bufferArea markers protectionArea constructionControlArea : Bool) : Bool :=
  match category with
  | .listedHeritage => heritageArea && bufferArea && markers
  | .protectedMonument => protectionArea && constructionControlArea
  | .registeredSiteOrBuilding => protectionArea

theorem listedHeritageRequiresMarkers (heritageArea bufferArea protectionArea controlArea : Bool) :
    protectionPlanComplete .listedHeritage heritageArea bufferArea false protectionArea controlArea = false := by
  simp [protectionPlanComplete]

example : protectionPlanComplete .protectedMonument false false false true true = true := rfl
example : protectionPlanComplete .protectedMonument false false false true false = false := rfl
example : protectionPlanComplete .registeredSiteOrBuilding false false false true false = true := rfl
```

</details>

### [福州市消防条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601)

索引公布日 2024-12-06，施行日 2025-03-01。

> 第二十四条　在建筑物二层以上设有应急逃生窗口的，鼓励配备逃生绳、逃生缓降器、逃生梯等辅助疏散逃生器材。

[第 24 条 · 楼层和应急窗口条件 · 查看 Lean 形式化](福州市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 楼层和应急窗口条件。建筑二层以上设应急逃生窗口的，鼓励配备辅助疏散用品 -/
def emergencyEscapeAidEncouragement (atOrAboveSecondFloor hasEmergencyExitWindow : Bool) : Bool :=
  atOrAboveSecondFloor && hasEmergencyExitWindow

theorem emergencyEscapeAidEncouragementBoundary :
    emergencyEscapeAidEncouragement true true = true ∧ emergencyEscapeAidEncouragement true false = false := by decide

example : emergencyEscapeAidEncouragement true true = true := by decide
example : emergencyEscapeAidEncouragement true false = false := by decide
```

</details>

### [福州市湿地保护办法](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第十一条　市、县（市、区）林业主管部门组织设立湿地保护专家委员会，为下列活动提供技术咨询以及评估、评审、论证等服务：
> （一）编制湿地保护规划；
> （二）拟定湿地名录、划定湿地保护范围；
> （三）监测评估湿地资源、制定湿地保护修复方案；
> （四）在湿地保护范围内开展建设和利用等活动。

[第 11 条 · 第四项 · 查看 Lean 形式化](福州市湿地保护办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项。市、县（市、区）林业主管部门组织设立的湿地保护专家委员会，为在湿地保护范围内开展的建设和利用等活动提供技术咨询以及评估、评审、论证等服务。 -/
def itemFourExpertServicesApply (insideProtectedArea constructionUseOrSimilarActivity : Bool) :
    Bool :=
  insideProtectedArea && constructionUseOrSimilarActivity

theorem outsideProtectedAreaExcludesItemFour (insideProtectedArea activity : Bool)
    (outside : insideProtectedArea = false) :
    itemFourExpertServicesApply insideProtectedArea activity = false := by
  simp [itemFourExpertServicesApply, outside]

example : itemFourExpertServicesApply true true = true := by decide
example : itemFourExpertServicesApply true false = false := by decide
```

</details>

### [福州市烟花爆竹销售和燃放管理办法](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c)

索引公布日 2019-10-12，施行日 2019-12-01。

> 第三条　本市烟花爆竹的销售和燃放实行严格管理、综合治理的原则，遵守安全环保、文明节俭的要求。

[第 3 条 · 行政管理原则 · 查看 Lean 形式化](福州市烟花爆竹销售和燃放管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政管理原则。管理采取严格管理与综合治理，并遵循安全环保、文明节俭要求。 -/
def principlesSatisfied (strict coordinated safeEnvironmental civilFrugal : Bool) : Bool :=
  strict && coordinated && safeEnvironmental && civilFrugal

theorem strict_management_also_requires_coordinated_governance
    (safeEnvironmental civilFrugal : Bool) :
    principlesSatisfied true false safeEnvironmental civilFrugal = false := by
  cases safeEnvironmental <;> cases civilFrugal <;> decide

example : principlesSatisfied true true true true = true := by decide
example : principlesSatisfied true true false true = false := by decide
```

</details>

> 第七条　本市限制燃放烟花爆竹的区域为鼓楼区、台江区、仓山区、晋安区（不含宦溪镇、寿山乡、日溪乡）、马尾区（不含亭江镇、琅岐镇）。
> 除上述区域外的其他县（市、区）人民政府可以另行规定本辖区范围内限制燃放烟花爆竹的地点、时间等有关事项。

[第 7 条 · 其他县级政府另行规定的属地范围 · 查看 Lean 形式化](福州市烟花爆竹销售和燃放管理办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他县级政府另行规定的属地范围。法定列举区域以外的其他县、市、区人民政府，可在本辖区内另行规定相关事项。 -/
def maySetSupplementalRule
    (otherCountyGovernment outsideStatutoryArea inOwnJurisdiction : Bool) : Bool :=
  otherCountyGovernment && outsideStatutoryArea && inOwnJurisdiction

theorem supplemental_rule_requires_local_jurisdiction :
    maySetSupplementalRule true true false = false := by decide

example : maySetSupplementalRule true true true = true := by decide
example : maySetSupplementalRule true false true = false := by decide
```

</details>

> 第九条　禁止在下列地点燃放烟花爆竹：
> （一）文物保护单位；
> （二）三坊七巷、朱紫坊、上下杭、烟台山、鼓岭等历史文化街区、历史文化风貌区和历史建筑群保护范围内；
> （三）建（构）筑物内，车站、码头、机场等交通枢纽，轨道交通设施以及铁路线路安全保护区内；
> （四）加油站、加气站等易燃易爆危险物品生产、经营、储存场所及其周边一百米范围内；
> （五）城市主次干道及高架桥、立交桥、人行天桥、隧道及地下通道；
> （六）医疗机构、幼儿园、学校、敬（养）老院、图书馆、档案馆、博物馆；
> （七）输变电设施安全保护区内；
> （八）风景名胜区和林地、公共绿地、苗圃等重点防火区；
> （九）市、县（市、区）人民政府确定并公布的其他禁止燃放烟花爆竹的地点。
> 前款规定的禁止燃放地点，其所有权人或者管理人应当在出入口或者显著位置设置禁止燃放标志，明确具体范围并负责管护。

[第 9 条 · 所有权人或者管理人的标识和管护义务 · 查看 Lean 形式化](福州市烟花爆竹销售和燃放管理办法.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所有权人或者管理人的标识和管护义务。所有权人或者管理人应在出入口或显著位置设标志，明确范围并负责管护。 -/
def siteManagementCompliant (atEntrance prominent scopeDefined maintained : Bool) : Bool :=
  (atEntrance || prominent) && scopeDefined && maintained

theorem prominent_sign_also_requires_defined_scope :
    siteManagementCompliant false true false true = false := by decide

example : siteManagementCompliant false true true true = true := by decide
example : siteManagementCompliant true false true false = false := by decide
```

</details>

> 第十条　从事烟花爆竹经营的单位和个人，应当取得应急管理部门核发的烟花爆竹经营许可证件，依照经营许可证件核定的有效期、品种和规格经营。
> 市人民政府应当按照安全、环保的原则，确定本市限制燃放区域内允许销售、燃放的烟花爆竹品种、规格，并于每年春节三十日前向社会公布。

[第 10 条 · 经营许可和市政府年度公告 · 查看 Lean 形式化](福州市烟花爆竹销售和燃放管理办法.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营许可和市政府年度公告。经营者应取得应急管理部门核发的许可证，在核定期限和范围内经营。市政府应在春节前三十日达到公告期限要求。 -/
def operatorCompliant (emergencyDepartmentPermit withinTerm withinScope : Bool) : Bool :=
  emergencyDepartmentPermit && withinTerm && withinScope

def noticeTimely (daysBeforeFestival : Nat) : Bool :=
  decide (30 ≤ daysBeforeFestival)

theorem permit_and_notice_deadline_are_required :
    operatorCompliant false true true = false ∧ noticeTimely 29 = false := by decide

example : operatorCompliant true true true = true := by decide
example : operatorCompliant true false true = false := by decide
example : noticeTimely 30 = true := by decide
example : noticeTimely 29 = false := by decide
```

</details>

> 第十一条　烟花爆竹批发场所、零售经营点的设置应当遵循严格控制、合理布局的原则。
> 禁止在城市市区布设烟花爆竹批发场所。
> 限制燃放区域每个街道（镇）辖区范围内烟花爆竹零售经营点的布设数量不得超过一个。

[第 11 条 · 批发场所和零售经营点的布设限制 · 查看 Lean 形式化](福州市烟花爆竹销售和燃放管理办法.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批发场所和零售经营点的布设限制。城市市区不得设置批发场所，限制区域内每个街道或镇最多布设一个零售经营点。 -/
def layoutCompliant
    (hasUrbanWholesaleSite inRestrictedArea : Bool) (localRetailSites : Nat) : Bool :=
  !hasUrbanWholesaleSite && (!inRestrictedArea || decide (localRetailSites ≤ 1))

theorem two_retail_sites_exceed_local_limit :
    layoutCompliant false true 2 = false := by decide

example : layoutCompliant false true 1 = true := by decide
example : layoutCompliant true false 0 = false := by decide
```

</details>

### [福州市环境噪声污染防治若干规定](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第二十条　本规定下列用语的含义是：
> （一）“噪声敏感建筑物”：是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物。
> （二）“午间”：是指十二时至十四时三十分。
> （三）“夜间”：是指二十二时至次日六时。

[第 20 条 · 午间夜间及噪声敏感建筑 · 查看 Lean 形式化](福州市环境噪声污染防治若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 午间夜间及噪声敏感建筑。午间十二时至十四时三十分，夜间二十二时至次日六时；条列需保持安静的建筑属于敏感建筑 -/
def fuzhouMidday (minutesSinceMidnight : Nat) : Bool :=
  decide (720 ≤ minutesSinceMidnight ∧ minutesSinceMidnight < 870)

def fuzhouNight (minutesSinceMidnight : Nat) : Bool :=
  decide (minutesSinceMidnight < 360 ∨ (1320 ≤ minutesSinceMidnight ∧ minutesSinceMidnight < 1440))

def noiseSensitiveBuilding (listedBuildingUse requiresQuiet : Bool) : Bool :=
  listedBuildingUse && requiresQuiet

theorem fuzhouNoiseTimeBoundaries :
    fuzhouMidday 720 = true ∧ fuzhouMidday 870 = false ∧
    fuzhouNight 1320 = true ∧ fuzhouNight 360 = false := by decide

example : fuzhouNight 0 = true := by decide
example : fuzhouNight 1319 = false := by decide
```

</details>

### [福州市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第三十条　城乡结合部和人口密集区域的农村生活垃圾，纳入城市生活垃圾分类收集运输处理系统。

[第 30 条 · 城乡结合及人口密集地区纳入统一系统 · 查看 Lean 形式化](福州市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡结合及人口密集地区纳入统一系统。所列地区的农村生活垃圾纳入城市分类收集运输处理系统 -/
def ruralWasteUrbanIntegration (ruralHouseholdWaste urbanRuralFringe denselyPopulatedArea : Bool) : Bool :=
  ruralHouseholdWaste && (urbanRuralFringe || denselyPopulatedArea)

theorem ruralWasteUrbanIntegrationBoundary :
    ruralWasteUrbanIntegration true true true = true ∧ ruralWasteUrbanIntegration false true true = false := by decide

example : ruralWasteUrbanIntegration true true true = true := by decide
example : ruralWasteUrbanIntegration false true true = false := by decide
```

</details>

### [福州市私营企业工会若干规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce)

国家库快照版本 4028abcc6127779301612802378e43ce。

> 第八条
> 私营企业工会代表职工与企业签订集体合同，指导和帮助职工与企业签订劳动合同，并监督劳动合同的履行，协同有关方面纠正违反劳动合同的行为。
> 私营企业工会代表职工就企业内部工资分配制度、工资分配形式、工资收入水平等事项与企业法定代表人进行平等协商，签订工资协议。

[第 8 条 · 私营企业工会的劳动合同和工资协商职责 · 查看 Lean 形式化](福州市私营企业工会若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 私营企业工会的劳动合同和工资协商职责。工会代表职工签订集体合同，协助签订劳动合同并监督其履行，协同纠正违约行为，并通过平等协商签订工资协议。 -/
def unionDutiesFulfilled
    (collectiveContract guidesSigning supervisesPerformance coordinatesCorrection
      equalWageNegotiation wageAgreement : Bool) : Bool :=
  collectiveContract && guidesSigning && supervisesPerformance &&
    coordinatesCorrection && equalWageNegotiation && wageAgreement

theorem wage_agreement_does_not_replace_contract_supervision :
    unionDutiesFulfilled true true false true true true = false := by decide

example : unionDutiesFulfilled true true true true true true = true := by decide
example : unionDutiesFulfilled true true true true false true = false := by decide
```

</details>

### [福州市经济技术开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb)

国家库快照版本 4028abcc6127779301612861d79320eb。

> 第二条
> 经中华人民共和国国务院批准，在福州市马尾设立福州市经济技术开发区(简称开发区)。开发区内设台商投资区、科技园区和保税区，享受国家优惠政策。

[第 2 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。国务院批准在马尾设立开发区，区内设台商投资区、科技园区和保税区，适用国家优惠政策。 -/
def maweiZoneStructure (stateCouncilApproved isMawei : Bool) (area : Nat) : Bool × Bool :=
  let established := stateCouncilApproved && isMawei
  (established && decide (1 ≤ area ∧ area ≤ 3), established)
theorem maweiZoneStructure_rule : maweiZoneStructure true true 4 = (false, true) := by decide
example : maweiZoneStructure true true 3 = (true, true) := by decide
example : maweiZoneStructure true false 2 = (false, false) := by decide
```

</details>

> 第八条
> 国内外投资者在开发区内的企业自主权、资产、应得利润和其他合法权益，受中华人民共和国法律、法规和本条例的保护。

[第 8 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市经济技术开发区条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。国内外投资者在开发区内的企业自主权、资产、应得利润和其他合法权益受保护。 -/
def protectedInvestorInterest (isInvestor inZone lawfulOther : Bool) (interest : Nat) : Bool :=
  isInvestor && inZone && (decide (1 ≤ interest ∧ interest ≤ 3) || (interest == 4 && lawfulOther))
theorem protectedInvestorInterest_rule : protectedInvestorInterest true true true 4 = true := by decide
example : protectedInvestorInterest true true true 4 = true := by decide
example : protectedInvestorInterest true true false 4 = false := by decide
```

</details>

> 第十二条
> 从事港口、码头建设的中外合资经营企业，经营期在十五年以上，经企业申请，税务机关批准，从开始获利的年度起，第一年至第五年免征企业所得税，第六年至第十年减半征收企业所得税。

[第 12 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市经济技术开发区条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。港口码头建设中外合资企业经营期至少十五年，经申请及税务机关批准，从首次获利年度起前五年免征、后五年减半。返回免征、减半两项标记。 -/
def portIncomeTaxRelief (qualifyingPortJointVenture applied approved : Bool) (term profitYear : Nat) : Bool × Bool :=
  let eligible := qualifyingPortJointVenture && applied && approved && decide (15 ≤ term)
  (eligible && decide (1 ≤ profitYear ∧ profitYear ≤ 5),
   eligible && decide (6 ≤ profitYear ∧ profitYear ≤ 10))
theorem portIncomeTaxRelief_rule : portIncomeTaxRelief true true true 15 10 = (false, true) ∧ portIncomeTaxRelief true true true 15 11 = (false, false) := by decide
example : portIncomeTaxRelief true true true 15 5 = (true, false) := by decide
example : portIncomeTaxRelief true true true 15 6 = (false, true) := by decide
```

</details>

> 第十三条　  外商投资企业免征地方所得税。

[第 13 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市经济技术开发区条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。企业属于外商投资企业时，地方所得税免征。 -/
def localIncomeTaxExempt (foreignInvested : Bool) : Bool :=
  foreignInvested == true
theorem localIncomeTaxExempt_rule : localIncomeTaxExempt true = true := by decide
example : localIncomeTaxExempt true = true := by decide
example : localIncomeTaxExempt false = false := by decide
```

</details>

> 第十八条
> 从事信贷、租赁等业务的外商投资企业可根据实际需要，经税务机关批准，逐年按年末放款余额(不含银行间拆借)或者年末应收帐款、应收票据款等应收款项的余额，计提不超过3%的坏帐准备金，从该年度应纳税所得额中扣除。外商投资企业实际发生的并经当地税务机关审核认可的坏帐损失，超过上一年度计提的坏帐准备部分，可列为当期损失。

[第 18 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市经济技术开发区条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。按年末合格余额计提的扣除须具业务资格、实际需要、税务批准且不超过百分之三。经当地税务认可的实际损失仅超出上年度准备部分可列当期损失。 -/
def badDebtTreatment (eligibleBusiness needed approved recognized : Bool) (balance reserve actualLoss priorReserve : Nat) : Bool × Nat :=
  (eligibleBusiness && needed && approved && decide (100 * reserve ≤ 3 * balance),
   if recognized then actualLoss - priorReserve else 0)
theorem badDebtTreatment_rule (eligible needed approved : Bool) (balance reserve loss prior : Nat) : (badDebtTreatment eligible needed approved false balance reserve loss prior).2 = 0 := rfl
example : badDebtTreatment true true true true 100 3 9 4 = (true, 5) := by decide
example : badDebtTreatment true true true false 100 4 9 4 = (false, 0) := by decide
```

</details>

> 第二十二条
> 开发区内企业自营或者委托外贸企业代理出口自产货物，除另有规定外，增值税一律实行免抵退。增值税小规模纳税人出口自产货物免征增值税。生产企业出口自产的属于应征消费税的产品，免征消费税。

[第 22 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市经济技术开发区条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。免抵退适用开发区内企业自营或委托外贸企业代理出口自产货物且无另行规定的情形。小规模纳税人出口自产货物免增值税，生产企业出口自产应税品免消费税。 -/
def exportTaxTreatment (inZone ownExports authorizedExportRoute otherRule smallVatPayer producer excisable : Bool) : Bool × Bool × Bool :=
  (inZone && ownExports && authorizedExportRoute && !otherRule,
   ownExports && smallVatPayer, ownExports && producer && excisable)
theorem exportTaxTreatment_rule : exportTaxTreatment true true true false true true true = (true, true, true) := by decide
example : exportTaxTreatment true true true false true true true = (true, true, true) := by decide
example : exportTaxTreatment true true true true false true true = (false, false, true) := by decide
```

</details>

> 第二十四条
> 开发区企业除享受本条例规定的优惠外，还可以享受法律、法规和省、市人民政府规定的其他有关优惠待遇。

[第 24 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市经济技术开发区条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。开发区企业可依法律、法规及省和市人民政府规定享受其他有关优惠。 -/
def additionalIncentiveSource (zoneEnterprise relevant : Bool) (source : Nat) : Bool :=
  zoneEnterprise && relevant && decide (1 ≤ source ∧ source ≤ 4)
theorem additionalIncentiveSource_rule : additionalIncentiveSource true true 4 = true := by decide
example : additionalIncentiveSource true true 4 = true := by decide
example : additionalIncentiveSource true false 2 = false := by decide
```

</details>

> 第二十五条
> 国内外投资者兴办各项企业，可直接向开发区工商行政管理机关申请办理登记注册，并向海关、商检、银行、税务等有关机关办理登记手续。

[第 25 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市经济技术开发区条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。在开发区内兴办企业的国内外投资者可直接向开发区工商行政管理机关申请注册，并需向海关、商检、银行、税务等有关机关登记。 -/
def directEnterpriseRegistration (investor establishingEnterprise : Bool) (office : Nat) : Bool × Bool :=
  let eligible := investor && establishingEnterprise
  (eligible && office == 1, eligible && decide (2 ≤ office ∧ office ≤ 5))
theorem directEnterpriseRegistration_rule : directEnterpriseRegistration true true 1 = (true, false) := by decide
example : directEnterpriseRegistration true true 1 = (true, false) := by decide
example : directEnterpriseRegistration true true 5 = (false, true) := by decide
```

</details>

> 第二十九条　  开发区内的企业经批准，可向社会发行债券和股票。

[第 29 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市经济技术开发区条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。开发区内企业经批准可向社会发行债券和股票。 -/
def publicSecuritiesPermitted (zoneEnterprise approved : Bool) : Bool :=
  zoneEnterprise && approved
theorem publicSecuritiesPermitted_rule : publicSecuritiesPermitted true true = true := by decide
example : publicSecuritiesPermitted true true = true := by decide
example : publicSecuritiesPermitted true false = false := by decide
```

</details>

> 第三十七条　  福州保税区条例另行制定。

[第 37 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市经济技术开发区条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。福州保税区条例另行制定。 -/
def separateBondedZoneLegislation (instrument : String) : Bool :=
  instrument == "福州保税区条例"
theorem separateBondedZoneLegislation_rule : separateBondedZoneLegislation "福州保税区条例" = true := by decide
example : separateBondedZoneLegislation "福州保税区条例" = true := by decide
example : separateBondedZoneLegislation "福州市经济技术开发区条例" = false := by decide
```

</details>

> 第三十八条
> 本条例自公布之日起施行。1986年12月12日省人大常委会批准的《福州市经济技术开发区条例》同时废止。

[第 38 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市经济技术开发区条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。本条例在公布日开始施行，1986年12月12日批准的前条例于同日废止。以公布日序数为参数。 -/
def commencementAndRepeal (publicationDay queriedDay : Nat) : Bool × Bool :=
  let starts := decide (publicationDay ≤ queriedDay)
  (starts, starts)
theorem commencementAndRepeal_rule (publicationDay queriedDay : Nat) : (commencementAndRepeal publicationDay queriedDay).1 = (commencementAndRepeal publicationDay queriedDay).2 := rfl
example : commencementAndRepeal 100 100 = (true, true) := by decide
example : commencementAndRepeal 100 99 = (false, false) := by decide
```

</details>

> 第三十九条　  本条例的应用解释权属福州市人民政府。

[第 39 条 · 所列实体条件及程序 · 查看 Lean 形式化](福州市经济技术开发区条例.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。福州市人民政府行使本条例应用解释权。 -/
def applicationInterpretationAuthority (authority : String) : Bool :=
  authority == "福州市人民政府"
theorem applicationInterpretationAuthority_rule : applicationInterpretationAuthority "福州市人民政府" = true := by decide
example : applicationInterpretationAuthority "福州市人民政府" = true := by decide
example : applicationInterpretationAuthority "福州市人大常委会" = false := by decide
```

</details>

### [福州市结核病防治条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718)

国家库快照版本 4028abcc61277793016127f6b0b13718。

> 第一条
> 为了预防和控制结核病的传染与流行，保障人民身体健康，根据《中华人民共和国传染病防治法》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](福州市结核病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条文并列防治传染流行与保障人民身体健康 -/
def tuberculosisPurposeCovered (preventsTransmissionAndPrevalence protectsHealth : Bool) : Bool :=
  preventsTransmissionAndPrevalence && protectsHealth

theorem healthOnlyOmitsPreventionPurpose : tuberculosisPurposeCovered false true = false := rfl

example : tuberculosisPurposeCovered true true = true := rfl
example : tuberculosisPurposeCovered true false = false := rfl
```

</details>

> 第十条
> 传染性肺结核病人应当避免传播或者可能传播肺结核病的行为，在传染期内应当暂时停止学业或者工作，并及时主动接受结核病防治机构进行的治疗和管理。
> 传染性肺结核病人拒绝接受治疗的，结核病防治机构或者指定的医疗保健机构可以要求病人所在单位督促病人配合治疗。

[第 10 条 · 学业或工作安排 · 查看 Lean 形式化](福州市结核病防治条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学业或工作安排。传染性肺结核病人在传染期内应当暂时停止学业或者工作 -/
def mustTemporarilySuspendAttendance (coveredPerson inInfectiousPeriod : Bool) : Bool :=
  coveredPerson && inInfectiousPeriod

theorem noArticleTenSuspensionOutsidePeriod (coveredPerson : Bool) :
    mustTemporarilySuspendAttendance coveredPerson false = false := by
  simp [mustTemporarilySuspendAttendance]

example : mustTemporarilySuspendAttendance true true = true := rfl
example : mustTemporarilySuspendAttendance false true = false := rfl
```

</details>

> 第十一条
> 结核病防治机构、医疗保健机构和结核病病人，应当按照卫生防疫机构的要求对结核菌污染的场所、污水、排泄物和废弃培养基等进行消毒或者卫生处理。

[第 11 条 · 法定主体遵从卫生主管机构要求 · 查看 Lean 形式化](福州市结核病防治条例.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定主体遵从卫生主管机构要求。结核病防治机构、医疗保健机构及患者须遵从卫生防疫机构对条列污染对象的处理要求 -/
def tuberculosisContaminationAdministrativeDuty (tuberculosisPreventionAgency medicalInstitution patient regulatedContaminatedObject requirementFromHealthPreventionAuthority : Bool) : Bool :=
  (tuberculosisPreventionAgency || medicalInstitution || patient) && regulatedContaminatedObject && requirementFromHealthPreventionAuthority

theorem tuberculosisContaminationAdministrativeDutyBoundary :
    tuberculosisContaminationAdministrativeDuty true true true true true = true ∧ tuberculosisContaminationAdministrativeDuty true true true true false = false := by decide

example : tuberculosisContaminationAdministrativeDuty true true true true true = true := by decide
example : tuberculosisContaminationAdministrativeDuty true true true true false = false := by decide
```

</details>

> 第十二条
> 发生结核病暴发流行的地区，有关单位、个人应当积极配合当地结核病防治机构或者指定的医疗保健机构采取有效措施控制疫情蔓延，对结核病病人进行规范化治疗管理。

[第 12 条 · 配合主体和受配合机构 · 查看 Lean 形式化](福州市结核病防治条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配合主体和受配合机构。在条文所涉地区，有关单位和个人应配合当地结核病防治机构或者指定医疗保健机构 -/
inductive CooperationRecipient where
  | localPreventionInstitution | healthCareInstitution (designated : Bool) | other

def outbreakCooperationRequired (affectedArea relevantParty : Bool)
    (recipient : CooperationRecipient) : Bool :=
  affectedArea && relevantParty &&
    match recipient with
    | .localPreventionInstitution => true
    | .healthCareInstitution designated => designated
    | .other => false

theorem undesignatedInstitutionNotCooperationRecipient (area party : Bool) :
    outbreakCooperationRequired area party (.healthCareInstitution false) = false := by
  simp [outbreakCooperationRequired]

example : outbreakCooperationRequired true true (.healthCareInstitution true) = true := rfl
example : outbreakCooperationRequired true false .localPreventionInstitution = false := rfl
```

</details>

> 第十三条　  肺结核病为乙类传染病，对其实行归口管理和督导治疗。
> 市、县(市)区人民政府对传染性肺结核病人的诊断和治疗费用实行减免，具体办法由市人民政府规定。
> 市、县(市)区卫生行政主管部门和医疗保健机构应当采取严格措施对肺结核病进行重点监控，积极发现传染源，做到早期发现，合理治疗。

[第 13 条 · 费用减免办法制定机关 · 查看 Lean 形式化](福州市结核病防治条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用减免办法制定机关。诊断和治疗费用减免的具体办法由市人民政府规定 -/
inductive FeeReliefAuthority where
  | municipalGovernment | countyGovernment | other

def setsFeeReliefMeasures (authority : FeeReliefAuthority) : Bool :=
  match authority with
  | .municipalGovernment => true
  | _ => false

theorem countyDoesNotSetFeeReliefMeasures : setsFeeReliefMeasures .countyGovernment = false := rfl

example : setsFeeReliefMeasures .municipalGovernment = true := rfl
example : setsFeeReliefMeasures .other = false := rfl
```

</details>

> 第十五条
> 医疗保健机构对诊断为肺结核病人或者疑似肺结核病人的，城镇的应当于12小时内，农村的应当于24小时内，向当地由县(市)区卫生行政主管部门指定的卫生防疫机构报送传染病报告卡并做好疫情登记，同时将病人转至居住地或者暂住地结核病防治机构进行确诊和管理，不得拒转或者截留。
> 医疗保健机构诊治中发现危、急、重症和有严重并发症的肺结核病人，应当积极进行抢救，待病情缓解、稳定后，及时将病人转至居住地或者暂住地结核病防治机构继续进行治疗管理。

[第 15 条 · 传染病报告卡报送期限 · 查看 Lean 形式化](福州市结核病防治条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传染病报告卡报送期限。城镇十二小时内，农村二十四小时内 -/
def reportCardTimely (urban : Bool) (elapsedHours : Nat) : Bool :=
  decide (elapsedHours ≤ if urban then 12 else 24)

theorem reportingDeadlineIncludesBoundary (urban : Bool) :
    reportCardTimely urban (if urban then 12 else 24) = true := by
  cases urban <;> decide

example : reportCardTimely true 13 = false := by decide
example : reportCardTimely false 24 = true := by decide
example : reportCardTimely false 25 = false := by decide
```

</details>

> 第十七条
> 对住院的肺结核病人，指定的医疗保健机构应当进行规范化的治疗和管理，病人出院时应当将治疗结果报告其居住地或者暂住地的结核病防治机构，对其中未愈出院的病人，应当将其转至结核病防治机构继续进行非住院治疗和管理。

[第 17 条 · 出院报告义务 · 查看 Lean 形式化](福州市结核病防治条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出院报告义务。指定医疗保健机构应在适用的住院病人出院时报告治疗结果 -/
def dischargeReportRequired (designatedInstitution coveredInpatient discharged : Bool) : Bool :=
  designatedInstitution && coveredInpatient && discharged

theorem coveredInpatientReportTriggeredByDischarge (discharged : Bool) :
    dischargeReportRequired true true discharged = true ↔ discharged = true := by
  simp [dischargeReportRequired]

example : dischargeReportRequired true true true = true := rfl
example : dischargeReportRequired true true false = false := rfl
example : dischargeReportRequired false true true = false := rfl
```

</details>

> 第二十一条　  本条例的用语含义如下：
> 结核病：指由结核杆菌引起的慢性感染性疾病。
> 肺结核病：指由结核杆菌引起的肺部慢性感染性疾病。
> 传染性肺结核病：指痰结核菌检查阳性的肺结核病。
> 结核病防治机构：本条例中所指的结核病防治机构包括各级结核病防治专业机构、疾病控制机构中的结核病防治部门和县级以上人民政府卫生行政部门指定的承担结核病防治工作的医疗机构。
> 医疗保健机构：指医院、卫生院(所)、门诊部(所)、疗养院(所)、妇幼保健院(站)及与上述机构业务活动相同的单位，包括社区卫生服务中心、站及个体医疗机构等。
> 全程督导化疗：指肺结核病人在接受短程抗结核治疗期间，每次用药均在医务工作者、经过培训的家庭成员或者志愿者的面视下进行服药。
> 基层医疗保健人员：指镇、乡村、街道、社区、机关、企事业单位等的医疗保健人员。

[第 21 条 · 机构定义中的医疗机构指定 · 查看 Lean 形式化](福州市结核病防治条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构定义中的医疗机构指定。医疗机构经县级以上卫生行政部门指定并承担相应防治工作时列入定义 -/
def designatedPreventionInstitution (designated atLeastCounty undertakesPreventionWork : Bool) : Bool :=
  designated && atLeastCounty && undertakesPreventionWork

theorem belowCountyDesignationInsufficient (designated undertakesWork : Bool) :
    designatedPreventionInstitution designated false undertakesWork = false := by
  simp [designatedPreventionInstitution]

example : designatedPreventionInstitution true true true = true := rfl
example : designatedPreventionInstitution true true false = false := rfl
```

</details>

### [福州市统计工作管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e)

国家库快照版本 4028abcc6127779301612869e93e287e。

> 第五条　 市、县(市、区)人民政府各部门、企业事业组织根据统计任务需要设立统计机构，或者在有关机构中设置统计人员，并指定统计负责人。

[第 5 条 · 统计任务所需的机构或者人员设置 · 查看 Lean 形式化](福州市统计工作管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统计任务所需的机构或者人员设置。有统计任务需要时，应设立统计机构或者在有关机构中设置统计人员，并指定统计负责人。 -/
def staffingCompliant (needed agency staff designatedLead : Bool) : Bool :=
  !needed || ((agency || staff) && designatedLead)

theorem statistics_staffing_requires_designated_lead (agency staff : Bool) :
    staffingCompliant true agency staff false = false := by
  cases agency <;> cases staff <;> decide

example : staffingCompliant true false true true = true := by decide
example : staffingCompliant true false false true = false := by decide
```

</details>

### [福州市蔬菜基地保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4)

国家库快照版本 4028abcc612777930161286093da1fb4。

> 第三十一条　  县(市)人民政府可参照本条例划定本级蔬菜基地，予以保护。

[第 31 条 · 县市政府划定蔬菜基地 · 查看 Lean 形式化](福州市蔬菜基地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县市政府划定蔬菜基地。县市政府可参照条例划定本级蔬菜基地予以保护 -/
def countyVegetableBaseDesignation (countyOrCountyLevelCityGovernment vegetableBaseOfSameLevel followsRegulationByReference : Bool) : Bool :=
  countyOrCountyLevelCityGovernment && vegetableBaseOfSameLevel && followsRegulationByReference

theorem countyVegetableBaseDesignationBoundary :
    countyVegetableBaseDesignation true true true = true ∧ countyVegetableBaseDesignation true true false = false := by decide

example : countyVegetableBaseDesignation true true true = true := by decide
example : countyVegetableBaseDesignation true true false = false := by decide
```

</details>

### [福州市轨道交通条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9)

索引公布日 2016-12-02。

> 第三十二条　乘客乘车应当接受、配合安全检查，遵守乘客守则和公共秩序，服从和配合轨道交通运营单位工作人员管理，爱护轨道交通设施，维护公共环境卫生。

[第 32 条 · 乘车的配合管理及公共秩序 · 查看 Lean 形式化](福州市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乘车的配合管理及公共秩序。乘坐轨道交通应配合依法管理、遵守秩序并维护设施环境 -/
def railPassengerPublicDuties (railPassenger cooperatesWithStaff followsPublicOrder protectsFacilitiesAndCleanliness : Bool) : Bool :=
  railPassenger && cooperatesWithStaff && followsPublicOrder && protectsFacilitiesAndCleanliness

theorem railPassengerPublicDutiesBoundary :
    railPassengerPublicDuties true true true true = true ∧ railPassengerPublicDuties true true true false = false := by decide

example : railPassengerPublicDuties true true true true = true := by decide
example : railPassengerPublicDuties true true true false = false := by decide
```

</details>

### [福州市除四害条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77)

国家库快照版本 4028abcc61277793016127f9b7d03a77。

> 第一条
> 为了控制和消灭鼠、蚊、蝇、蟑螂等有害生物(以下统称四害)，防止疾病传播，保障人体健康，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](福州市除四害条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例列明控制和消灭四害、防止疾病传播、保障人体健康 -/
def publicHealthPurposeCovered (pestControl preventsSpread protectsHealth : Bool) : Bool :=
  pestControl && preventsSpread && protectsHealth

theorem pestControlPurposeIncludesHealth (pestControl preventsSpread : Bool) :
    publicHealthPurposeCovered pestControl preventsSpread false = false := by
  simp [publicHealthPurposeCovered]

example : publicHealthPurposeCovered true true true = true := rfl
example : publicHealthPurposeCovered true false true = false := rfl
```

</details>

### [福州市食用农产品质量安全管理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2)

国家库快照版本 4028abcc612777930161286085741fa2。

> 第十一条
> 食用动物饲养场应当对粪便、废水和其他废弃物进行综合利用或者无害化处理，达到国家或者地方规定标准后，方可排放。

[第 11 条 · 全文 · 查看 Lean 形式化](福州市食用农产品质量安全管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。食用动物场废弃物须综合利用或无害化处理，达到国家或地方规定标准后方可排放。 -/
def farmDischargeAllowed11 (foodAnimalFarm coveredWaste reused harmlessTreatment nationalStandard localStandard : Bool) : Bool := foodAnimalFarm && coveredWaste && (reused || harmlessTreatment) && (nationalStandard || localStandard)
theorem farmDischargeAllowed11Positive : farmDischargeAllowed11 true true false true true false = true := rfl
example : farmDischargeAllowed11 true true false true true false = true := rfl
example : farmDischargeAllowed11 true true false true false false = false := rfl
```

</details>

> 第十二条　  食用农产品生产过程不得使用违禁的抗生素类药物及有害激素等。
> 食用动物饲养过程禁止使用盐酸克伦特罗(瘦肉精)等危害人体健康的化合物、饲料和饲料添加剂。

[第 12 条 · 全文 · 查看 Lean 形式化](福州市食用农产品质量安全管理办法.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。食用农产品生产禁止使用违禁抗生素及有害激素，食用动物饲养禁止使用危害人体健康的所列化合物和饲料。 -/
def foodProductionBan12 (edibleAgriculturalProduction livestockFeeding prohibitedAntibiotic harmfulHormone harmfulFeedOrCompound : Bool) : Bool := (edibleAgriculturalProduction && (prohibitedAntibiotic || harmfulHormone)) || (livestockFeeding && harmfulFeedOrCompound)
theorem foodProductionBan12Positive : foodProductionBan12 true false false true false = true := rfl
example : foodProductionBan12 true false false true false = true := rfl
example : foodProductionBan12 true false false false true = false := rfl
```

</details>

> 第二十六条
> 食用农产品质量安全行政管理部门在执法检查中发现生产、加工、经营的食用农产品不符合质量安全标准的，应当依据职责分工，责令生产、加工或者经营者限期进行无害化处理，无法处理或者逾期未作无害化处理的，予以没收销毁，所需费用由责任者承担。

[第 26 条 · 行政处置 · 查看 Lean 形式化](福州市食用农产品质量安全管理办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处置。执法发现不合格产品先责令限期处理，无法处理或逾期未处理则没收销毁，由责任者承担费用。 -/
def confiscateNoncompliantFood26 (competentAuthority inspection unsafeProduct cannotTreat deadlineMissed : Bool) : Bool := competentAuthority && inspection && unsafeProduct && (cannotTreat || deadlineMissed)
theorem confiscateNoncompliantFood26Positive : confiscateNoncompliantFood26 true true true false true = true := rfl
example : confiscateNoncompliantFood26 true true true false true = true := rfl
example : confiscateNoncompliantFood26 true true true false false = false := rfl
def timelyOrder26 (competentAuthority inspection unsafeProduct : Bool) : Bool :=
  competentAuthority && inspection && unsafeProduct
example : timelyOrder26 true true true = true := rfl
example : timelyOrder26 false true true = false := rfl
```

</details>

### [福州长乐国际机场保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48)

国家库快照版本 4028abcc61277793016127ed8d152d48。

> 第八条
> 禁止向机场排水沟排放油类、酸液、碱液以及未经消毒处理的含病原体污水。

[第 8 条 · 机场排水沟保护 · 查看 Lean 形式化](福州长乐国际机场保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机场排水沟保护。禁止向机场排水沟排放油酸碱及未经消毒的含病原体污水，只建模禁止范围。 -/
def airportDrainDischargeBanned (intoAirportDrain oilAcidOrAlkali pathogenWastewater disinfected : Bool) : Bool :=
  intoAirportDrain && (oilAcidOrAlkali || (pathogenWastewater && !disinfected))
theorem airportDrainPollutionBanIff (pathogenWastewater disinfected : Bool) :
    airportDrainDischargeBanned true false pathogenWastewater disinfected = true ↔
    pathogenWastewater = true ∧ disinfected = false := by
  cases pathogenWastewater <;> cases disinfected <;> decide
example : airportDrainDischargeBanned true false true false = true := by decide
example : airportDrainDischargeBanned true false true true = false := by decide
example : airportDrainDischargeBanned true true false true = true := by decide
```

</details>

> 第三十三条　机场管理机构发现违反本条例规定的行为，应当及时报告有关部门，有关行政主管部门应当在接到报告后24小时内到达违法现场，处理违法行为。

[第 33 条 · 机场管理机构报告与行政主管部门到场处理 · 查看 Lean 形式化](福州长乐国际机场保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机场管理机构报告与行政主管部门到场处理。管理机构发现违法后应及时报告，主管部门应在接报后24小时内到达违法现场并处理。 -/
def responseCompliant (promptReport handled : Bool) (elapsedHours : Nat) : Bool :=
  promptReport && decide (elapsedHours ≤ 24) && handled

theorem arrival_at_twenty_four_hours_is_timely :
    responseCompliant true true 24 = true := by decide

example : responseCompliant true true 23 = true := by decide
example : responseCompliant true true 25 = false := by decide
example : responseCompliant true false 24 = false := by decide
```

</details>

### [福清融侨经济技术开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458)

国家库快照版本 4028abcc61277793016128657a262458。

> 第二条
> 本条例适用于经中华人民共和国国务院批准设立的福清融侨经济技术开发区(含宏路中心区、洪宽工业村和康辉工业村)。

[第 2 条 · 所列实体条件及程序 · 查看 Lean 形式化](福清融侨经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。条例适用于国务院批准设立的开发区，含宏路中心区、洪宽工业村和康辉工业村。 -/
def rongqiaoZoneCoverage (stateCouncilApproved : Bool) (place : Nat) : Bool :=
  stateCouncilApproved && decide (1 ≤ place ∧ place ≤ 3)
theorem rongqiaoZoneCoverage_rule : rongqiaoZoneCoverage true 3 = true := by decide
example : rongqiaoZoneCoverage true 3 = true := by decide
example : rongqiaoZoneCoverage false 2 = false := by decide
```

</details>

> 第三条
> 福清融侨经济技术开发区(以下简称开发区)建立适应社会主义市场经济的新型管理体制，通过外引内联，引进国内外资金、先进技术和管理方式，以兴办技术密集型、资金密集型、出口创汇型的工业项目为主，鼓励发展高优创汇农业、兴办对外贸易企业和其他第三产业。

[第 3 条 · 所列实体条件及程序 · 查看 Lean 形式化](福清融侨经济技术开发区条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。开发区建立适应社会主义市场经济的管理体制，引进境内外资金、先进技术和管理方式。技术密集、资金密集和出口创汇型工业项目列为主要发展对象。鼓励高优创汇农业、外贸企业和其他第三产业。本模型核对项目分类。 -/
def rongqiaoDevelopmentPriority (project : Nat) : Bool × Bool :=
  (decide (1 ≤ project ∧ project ≤ 3), decide (4 ≤ project ∧ project ≤ 6))
theorem rongqiaoDevelopmentPriority_rule : rongqiaoDevelopmentPriority 3 = (true, false) := by decide
example : rongqiaoDevelopmentPriority 3 = (true, false) := by decide
example : rongqiaoDevelopmentPriority 4 = (false, true) := by decide
```

</details>

> 第八条
> 国内外投资者在开发区内的投资、收益权和其他合法权益，受中华人民共和国的法律、法规保护。

[第 8 条 · 所列实体条件及程序 · 查看 Lean 形式化](福清融侨经济技术开发区条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。国内外投资者在开发区内的投资、收益权及其他合法权益受保护。 -/
def protectedInvestmentInterest (investor inZone lawfulOther : Bool) (interest : Nat) : Bool :=
  investor && inZone && (decide (1 ≤ interest ∧ interest ≤ 2) || (interest == 3 && lawfulOther))
theorem protectedInvestmentInterest_rule : protectedInvestmentInterest true true false 2 = true := by decide
example : protectedInvestmentInterest true true false 2 = true := by decide
example : protectedInvestmentInterest true true false 3 = false := by decide
```

</details>

> 第十三条
> 投资者在开发区内兴办各类企业，除依法需要向开发区管委会提出申请，经审核转报或批准的外，可直接向工商行政管理机关申请办理登记注册，并向海关、商检、外汇、税务等有关机关办理登记手续。

[第 13 条 · 所列实体条件及程序 · 查看 Lean 形式化](福清融侨经济技术开发区条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。投资者在开发区办企业，依法须经管委会审核转报或批准的应走该程序。其余可直接向工商机关申请，并向海关、商检、外汇、税务等有关机关登记。 -/
def enterpriseRegistrationRoute (zoneEntrepreneur committeeReviewRequired : Bool) : Bool × Bool × Bool :=
  (zoneEntrepreneur && committeeReviewRequired,
   zoneEntrepreneur && !committeeReviewRequired, zoneEntrepreneur)
theorem enterpriseRegistrationRoute_rule : enterpriseRegistrationRoute true false = (false, true, true) := by decide
example : enterpriseRegistrationRoute true false = (false, true, true) := by decide
example : enterpriseRegistrationRoute true true = (true, false, true) := by decide
```

</details>

> 第十七条　  开发区内企业经批准可向社会发行债券和股票。

[第 17 条 · 所列实体条件及程序 · 查看 Lean 形式化](福清融侨经济技术开发区条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。开发区内企业经批准可向社会发行债券和股票。 -/
def publicSecuritiesPermitted (zoneEnterprise approved : Bool) : Bool :=
  zoneEnterprise && approved
theorem publicSecuritiesPermitted_rule (inZone : Bool) : publicSecuritiesPermitted inZone false = false := by cases inZone <;> rfl
example : publicSecuritiesPermitted true true = true := by decide
example : publicSecuritiesPermitted true false = false := by decide
```

</details>

> 第二十五条
> 从事港口码头建设的中外合资经营企业，经营期在15年以上，经企业申请，税务机关批准，从开始获利年度起，第一年至第五年免征企业所得税，第六年至第十年减半征收企业所得税。

[第 25 条 · 所列实体条件及程序 · 查看 Lean 形式化](福清融侨经济技术开发区条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。港口码头建设中外合资企业经营期至少十五年，经申请及税务机关批准，从首次获利年度起前五年免征、后五年减半。返回免征、减半两项标记。 -/
def portIncomeTaxRelief (qualifyingPortJointVenture applied approved : Bool) (term profitYear : Nat) : Bool × Bool :=
  let eligible := qualifyingPortJointVenture && applied && approved && decide (15 ≤ term)
  (eligible && decide (1 ≤ profitYear ∧ profitYear ≤ 5),
   eligible && decide (6 ≤ profitYear ∧ profitYear ≤ 10))
theorem portIncomeTaxRelief_rule : portIncomeTaxRelief true true true 15 10 = (false, true) ∧ portIncomeTaxRelief true true true 15 11 = (false, false) := by decide
example : portIncomeTaxRelief true true true 15 5 = (true, false) := by decide
example : portIncomeTaxRelief true true true 15 6 = (false, true) := by decide
```

</details>

> 第二十六条　  外商投资企业免征地方所得税。

[第 26 条 · 所列实体条件及程序 · 查看 Lean 形式化](福清融侨经济技术开发区条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。企业属于外商投资企业时，地方所得税免征。 -/
def localIncomeTaxExempt (foreignInvested : Bool) : Bool :=
  foreignInvested == true
theorem localIncomeTaxExempt_rule : localIncomeTaxExempt true = true := by decide
example : localIncomeTaxExempt true = true := by decide
example : localIncomeTaxExempt false = false := by decide
```

</details>

> 第二十七条
> 外国企业在中国境内没有设立机构、场所，而有来源于开发区的股息、利息、租金、特许权使用费和其他所得，或虽有设立机构、场所，但上述所得与其机构、场所没有实际联系的，除依法可免征所得税的以外，均减按10%的税率征收所得税。其中，为科学研究、能源开发、发展交通事业、农牧业生产以及开发重要技术提供专有技术所得的特许权使用费，如技术先进或条件优惠的经国务院税务主管部门批准，可免征所得税。

[第 27 条 · 所列实体条件及程序 · 查看 Lean 形式化](福清融侨经济技术开发区条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。外国企业的开发区来源所得没有境内机构场所或与境内机构场所无实际联系时，依法免税者免税，其余减按百分之十。专项用途专有技术特许权使用费在技术先进或条件优惠且经国务院税务主管部门批准时可免征。 -/
def zoneIncomeTaxTreatment (foreignZoneIncome hasDomesticSite linked statutoryExemption eligibleRoyalty advanced favorable approved : Bool) : Option Nat :=
  if foreignZoneIncome && (!hasDomesticSite || !linked) then
    if statutoryExemption || (eligibleRoyalty && (advanced || favorable) && approved) then some 0
    else some 10
  else none
theorem zoneIncomeTaxTreatment_rule : zoneIncomeTaxTreatment true false false false true true false true = some 0 := by decide
example : zoneIncomeTaxTreatment true true false false false false false false = some 10 := by decide
example : zoneIncomeTaxTreatment true true true false false false false false = none := by decide
```

</details>

> 第三十条
> 从事信贷、租赁等业务的外商投资企业可根据实际需要，经税务机关批准，逐年按年末放款余额(不含银行间拆借)或者年末应收帐款、应收票据款等应收款项的余额，计提不超过3%的坏帐准备金，从该年度应纳税所得额中扣除。外商投资企业实际发生的并经当地税务机关审核认可的坏帐损失，超过上一年计提的坏帐准备部分，可列为当期损失。

[第 30 条 · 所列实体条件及程序 · 查看 Lean 形式化](福清融侨经济技术开发区条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。按年末合格余额计提的扣除须具业务资格、实际需要、税务批准且不超过百分之三。经当地税务认可的实际损失仅超出上年度准备部分可列当期损失。 -/
def badDebtTreatment (eligibleBusiness needed approved recognized : Bool) (balance reserve actualLoss priorReserve : Nat) : Bool × Nat :=
  (eligibleBusiness && needed && approved && decide (100 * reserve ≤ 3 * balance),
   if recognized then actualLoss - priorReserve else 0)
theorem badDebtTreatment_rule (eligible needed approved : Bool) (balance reserve loss prior : Nat) : (badDebtTreatment eligible needed approved false balance reserve loss prior).2 = 0 := rfl
example : badDebtTreatment true true true true 100 3 9 4 = (true, 5) := by decide
example : badDebtTreatment true true true false 100 4 9 4 = (false, 0) := by decide
```

</details>

> 第三十七条
> 开发区内企业除享受国家法律、法规和本条例规定的优惠待遇外，还可享受省、福州市及福清市人民政府规定的其他有关优惠待遇。

[第 37 条 · 所列实体条件及程序 · 查看 Lean 形式化](福清融侨经济技术开发区条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列实体条件及程序。开发区企业还可享受省、福州市、福清市人民政府规定的其他有关优惠。 -/
def governmentIncentiveSource (zoneEnterprise relevant : Bool) (source : Nat) : Bool :=
  zoneEnterprise && relevant && decide (1 ≤ source ∧ source ≤ 3)
theorem governmentIncentiveSource_rule : governmentIncentiveSource true true 3 = true := by decide
example : governmentIncentiveSource true true 3 = true := by decide
example : governmentIncentiveSource true true 4 = false := by decide
```

</details>

### [福州市气象灾害防御重点单位管理办法](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2)

索引公布日 2026-05-29。

> 第十九条　本办法自2026年9月1日起施行。

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [福州保税区条例](原文/福州保税区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75) | 35 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [2](福州保税区条例.lean#L106) · [3](福州保税区条例.lean#L127) · [第 4 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 5 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 6 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 8 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 9 条 · 备案报送与收件事实](条文补录11601.lean#L13) · [10](福州保税区条例.lean#L11) · [11](福州保税区条例.lean#L147) · [第 12 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 13 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L10) · [16](福州保税区条例.lean#L164) · [第 17 条 · 行使条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 20 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [21](福州保税区条例.lean#L178) · [22](福州保税区条例.lean#L196) · [23](福州保税区条例.lean#L212) · [第 24 条 · 另有规定例外核对](条文补录8001.lean#L26) · [25](福州保税区条例.lean#L238) · [第 26 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [27](福州保税区条例.lean#L254) · [第 28 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 31 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [32](福州保税区条例.lean#L45) · [33](福州保税区条例.lean#L70) · [34](福州保税区条例.lean#L269) · [第 35 条 · 何时开始施行](条文补录14201.lean#L14) |
| [福州市专利保护与促进若干规定](原文/福州市专利保护与促进若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列三项任务](条文补录1101.lean#L13) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L138) · [第 6 条 · 义务](行为规范001.lean#L142) · [第 7 条 · 制定编制主体](条文补录2201.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [9](福州市专利保护与促进若干规定.lean#L11) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 任一情形](条文补录001.lean#L14) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 14 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L146) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 17 条 · 期限余量](数值规则.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L150) · [第 19 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 20 条 · 当时授权分支核对](条文补录3701.lean#L12) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 22 条 · 何时开始施行](条文补录14201.lean#L31) |
| [福州市中小学校学生安全防范和伤害事故处理条例](原文/福州市中小学校学生安全防范和伤害事故处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f) | 33 | [1](福州市中小学校学生安全防范和伤害事故处理条例.lean#L11) · [2](福州市中小学校学生安全防范和伤害事故处理条例.lean#L23) · [3](福州市中小学校学生安全防范和伤害事故处理条例.lean#L38) · [第 4 条 · 义务](行为规范001.lean#L157) · [5](福州市中小学校学生安全防范和伤害事故处理条例.lean#L51) · [6](福州市中小学校学生安全防范和伤害事故处理条例.lean#L64) · [第 7 条 · 义务](行为规范001.lean#L161) · [8](福州市中小学校学生安全防范和伤害事故处理条例.lean#L76) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [10](福州市中小学校学生安全防范和伤害事故处理条例.lean#L89) · [第 11 条 · 义务与禁止](条文补录601.lean#L14) · [第 12 条 · 两项禁止](条文补录601.lean#L27) · [第 13 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 14 条 · 条件禁止](条文补录401.lean#L28) · [第 15 条 · 直接负责事项](条文补录801.lean#L11) · [16](福州市中小学校学生安全防范和伤害事故处理条例.lean#L112) · [第 17 条 · 分句条件义务](条文补录601.lean#L40) · [第 18 条 · 期限余量](数值规则.lean#L24) · [第 19 条 · 禁止行为](条文补录001.lean#L34) · [第 20 条 · 分句条件义务](条文补录601.lean#L53) · [第 21 条 · 分句条件义务](条文补录601.lean#L66) · [第 22 条 · 任一情形](条文补录001.lean#L50) · [第 23 条 · 任一情形](条文补录001.lean#L74) · [24](福州市中小学校学生安全防范和伤害事故处理条例.lean#L126) · [第 25 条 · 任一情形](条文补录001.lean#L92) · [26](福州市中小学校学生安全防范和伤害事故处理条例.lean#L145) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L39) · [31](福州市中小学校学生安全防范和伤害事故处理条例.lean#L158) · [32](福州市中小学校学生安全防范和伤害事故处理条例.lean#L171) · [33](福州市中小学校学生安全防范和伤害事故处理条例.lean#L185) |
| [福州市人民代表大会代表建议、批评和意见处理办法](原文/福州市人民代表大会代表建议、批评和意见处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](福州市人民代表大会代表建议、批评和意见处理办法.lean#L11) · [3](福州市人民代表大会代表建议、批评和意见处理办法.lean#L27) · [4](福州市人民代表大会代表建议、批评和意见处理办法.lean#L46) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [6](福州市人民代表大会代表建议、批评和意见处理办法.lean#L60) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L168) · [第 9 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L172) · [第 12 条 · 工作日数余量](条文补录001.lean#L108) · [第 13 条 · 期限余量](数值规则.lean#L39) · [第 14 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 15 条 · 工作日数余量](条文补录001.lean#L122) · [第 16 条 · 并列义务](条文补录401.lean#L41) · [第 17 条 · 义务](行为规范001.lean#L176) · [第 18 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 19 条 · 条件义务](条文补录401.lean#L54) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 21 条 · 数量上限](条文补录101.lean#L13) · [第 22 条 · 条件义务](条文补录401.lean#L67) · [第 23 条 · 说明与告知内容核对](条文补录3001.lean#L12) · [第 24 条 · 并列行为核对](条文补录2301.lean#L12) · [第 25 条 · 工作日数余量](条文补录001.lean#L137) · [第 26 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [第 29 条 · 义务](行为规范001.lean#L180) · [30](福州市人民代表大会代表建议、批评和意见处理办法.lean#L77) · [第 31 条 · 并列两项任务](条文补录1101.lean#L26) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 33 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 34 条 · 何时开始施行](条文补录14201.lean#L45) |
| [福州市人民代表大会常务委员会立法听证办法](原文/福州市人民代表大会常务委员会立法听证办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [3](福州市人民代表大会常务委员会立法听证办法.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 任一情形](条文补录001.lean#L180) · [第 6 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 9 条 · 公示公开要求](条文补录2401.lean#L37) · [第 10 条 · 数量下限](条文补录101.lean#L94) · [第 11 条 · 登记备案要求](条文补录2401.lean#L50) · [第 12 条 · 数量下限](条文补录101.lean#L108) · [第 13 条 · 条件许可行为](条文补录901.lean#L64) · [第 14 条 · 条件许可行为](条文补录901.lean#L77) · [第 15 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 17 条 · 条件义务](条文补录401.lean#L171) · [第 18 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 19 条 · 可选行为记录](条文补录9901.lean#L50) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L210) · [第 23 条 · 并列行为核对](条文补录2301.lean#L26) · [第 24 条 · 期限余量](数值规则.lean#L66) · [第 25 条 · 义务](行为规范001.lean#L214) · [第 26 条 · 何时开始施行](条文补录14201.lean#L90) |
| [福州市人民代表大会议事规则](原文/福州市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 3 条 · 可选决策程序](条文补录3101.lean#L166) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 5 条 · 列举事项的分项归属](条文补录14202.lean#L12) · [第 6 条 · 组织职责核对](条文补录2801.lean#L52) · [第 7 条 · 并列义务](条文补录401.lean#L184) · [8](福州市人民代表大会议事规则.lean#L78) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L180) · [第 13 条 · 比例下限](条文补录101.lean#L120) · [14](福州市人民代表大会议事规则.lean#L92) · [第 15 条 · 分项义务](条文补录301.lean#L30) · [第 16 条 · 比例下限](条文补录101.lean#L133) · [第 17 条 · 按项核对审议与决定事项](条文补录9301.lean#L46) · [第 18 条 · 分项义务](条文补录301.lean#L55) · [第 19 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 21 条 · 可选行为记录](条文补录9901.lean#L69) · [第 22 条 · 阶段义务](条文补录501.lean#L41) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 25 条 · 办理程度核对](条文补录2501.lean#L26) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 28 条 · 义务接收对象核对](条文补录2901.lean#L82) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L194) · [第 30 条 · 说明与告知内容核对](条文补录3001.lean#L38) · [第 31 条 · 机关与会议行为对应](条文补录29201.lean#L26) · [第 32 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 34 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 35 条 · 义务](行为规范001.lean#L12) · [第 36 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 37 条 · 阶段义务](条文补录501.lean#L54) · [第 38 条 · 办理场合与履行记录](条文补录10701.lean#L30) · [39](福州市人民代表大会议事规则.lean#L11) · [第 40 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 41 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 43 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [44](福州市人民代表大会议事规则.lean#L25) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 47 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 49 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 50 条 · 登记备案要求](条文补录2401.lean#L63) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 53 条 · 登记备案要求](条文补录2401.lean#L76) · [第 54 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 56 条 · 条件义务](条文补录401.lean#L197) · [第 57 条 · 主体许可行为](条文补录901.lean#L90) · [第 58 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 59 条 · 义务](行为规范001.lean#L16) · [第 60 条 · 代表发言表决范围](条文补录18601.lean#L61) · [第 61 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 62 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 63 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 64 条 · 公告发布主体](条文补录2201.lean#L51) · [第 65 条 · 及时办理](条文补录1201.lean#L26) · [第 66 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 67 条 · 何时开始施行](条文补录14201.lean#L104) |
| [福州市人民防空警报设施管理办法](原文/福州市人民防空警报设施管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356) | 17 | [1](福州市人民防空警报设施管理办法.lean#L11) · [2](福州市人民防空警报设施管理办法.lean#L23) · [第 3 条 · 地域和事项](条文补录301.lean#L75) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 会同办理](条文补录1201.lean#L39) · [6](福州市人民防空警报设施管理办法.lean#L35) · [第 7 条 · 条件义务](条文补录401.lean#L210) · [第 8 条 · 阶段义务](条文补录501.lean#L67) · [第 9 条 · 期限余量](数值规则.lean#L86) · [10](福州市人民防空警报设施管理办法.lean#L49) · [11](福州市人民防空警报设施管理办法.lean#L66) · [12](福州市人民防空警报设施管理办法.lean#L80) · [13](福州市人民防空警报设施管理办法.lean#L95) · [第 14 条 · 禁止行为](条文补录001.lean#L197) · [第 15 条 · 罚款区间](条文补录001.lean#L216) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L52) · [17](福州市人民防空警报设施管理办法.lean#L111) |
| [福州市住宅专项维修资金管理办法](原文/福州市住宅专项维修资金管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 义务](行为规范001.lean#L221) · [第 8 条 · 分句条件义务](条文补录601.lean#L131) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L225) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 13 条 · 日数余量](条文补录001.lean#L231) · [第 14 条 · 所列节点之后的承办核对](条文补录10601.lean#L97) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 日数余量](条文补录001.lean#L246) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 18 条 · 可选行为记录](条文补录9901.lean#L88) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 21 条 · 并列原则核对](条文补录1401.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L229) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 24 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 25 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 26 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 27 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 28 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 29 条 · 期限余量](数值规则.lean#L100) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 31 条 · 义务](行为规范001.lean#L233) · [第 32 条 · 义务与禁止](条文补录601.lean#L144) · [第 33 条 · 条件许可行为](条文补录901.lean#L103) · [第 34 条 · 条件义务](条文补录401.lean#L223) · [第 35 条 · 加强工作](条文补录1701.lean#L12) · [第 36 条 · 并列行为核对](条文补录2301.lean#L40) · [第 37 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 38 条 · 法律法规转致](条文补录1001.lean#L65) · [第 39 条 · 罚款区间](条文补录001.lean#L260) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L78) · [41](福州市住宅专项维修资金管理办法.lean#L11) · [第 42 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 43 条 · 义务](行为规范001.lean#L237) · [第 44 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 45 条 · 何时开始施行](条文补录001.lean#L274) |
| [福州市保护城市中学小学幼儿园建设用地若干规定](原文/福州市保护城市中学小学幼儿园建设用地若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 5 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 6 条 · 指定主体共同办理的核对](条文补录13901.lean#L95) · [第 7 条 · 条件义务](条文补录401.lean#L236) · [第 8 条 · 分句条件义务](条文补录601.lean#L157) · [9](福州市保护城市中学小学幼儿园建设用地若干规定.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L26) · [11](福州市保护城市中学小学幼儿园建设用地若干规定.lean#L33) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 13 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 14 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 16 条 · 何时开始施行](条文补录14201.lean#L121) |
| [福州市保障台湾同胞投资权益若干规定](原文/福州市保障台湾同胞投资权益若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 4 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 5 条 · 可选行为记录](条文补录9901.lean#L107) · [第 6 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 7 条 · 条件许可行为](条文补录901.lean#L116) · [第 8 条 · 条件许可行为](条文补录901.lean#L129) · [9](福州市保障台湾同胞投资权益若干规定.lean#L11) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 11 条 · 可选办理依据核对](条文补录6301.lean#L26) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 15 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [16](福州市保障台湾同胞投资权益若干规定.lean#L41) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 期限余量](数值规则.lean#L119) · [第 19 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 20 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L11) · [第 21 条 · 办理管理主体](条文补录2201.lean#L64) · [第 22 条 · 何时开始施行](条文补录18101.lean#L14) |
| [福州市全日制民办教育若干规定](原文/福州市全日制民办教育若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L114) · [第 3 条 · 各级职责](条文补录701.lean#L27) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 鼓励事项](条文补录1501.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L23) · [第 7 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L27) · [9](福州市全日制民办教育若干规定.lean#L11) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L208) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 13 条 · 分句条件义务](条文补录601.lean#L196) · [第 14 条 · 义务](行为规范001.lean#L31) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 19 条 · 并列义务](条文补录401.lean#L275) · [第 20 条 · 义务](行为规范001.lean#L35) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 22 条 · 义务](行为规范001.lean#L39) · [第 23 条 · 登记备案要求](条文补录2401.lean#L89) · [第 24 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [第 25 条 · 义务](行为规范001.lean#L43) · [第 26 条 · 义务](行为规范001.lean#L47) · [第 27 条 · 禁止](行为规范001.lean#L51) · [第 28 条 · 必经手续要求](条文补录3501.lean#L13) · [第 29 条 · 条件义务](条文补录401.lean#L288) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 32 条 · 责令事项核对](条文补录2601.lean#L26) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 34 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 35 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 36 条 · 何时开始施行](条文补录14201.lean#L138) |
| [福州市农业技术推广若干规定](原文/福州市农业技术推广若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4) | 22 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L30) · [第 2 条 · 遵照依据核对](条文补录2701.lean#L64) · [3](福州市农业技术推广若干规定.lean#L11) · [第 4 条 · 并列三项任务](条文补录1101.lean#L104) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L222) · [第 8 条 · 原则适用核对](条文补录3801.lean#L54) · [第 9 条 · 重复规范词并列义务核对](条文补录8801.lean#L27) · [第 10 条 · 普遍禁止](条文补录701.lean#L40) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 13 条 · 数量下限](条文补录101.lean#L146) · [第 14 条 · 条件下的两项禁止](条文补录601.lean#L209) · [15](福州市农业技术推广若干规定.lean#L23) · [第 16 条 · 条件许可行为](条文补录901.lean#L168) · [17](福州市农业技术推广若干规定.lean#L35) · [18](福州市农业技术推广若干规定.lean#L48) · [第 19 条 · 禁止](行为规范001.lean#L58) · [第 20 条 · 损害赔偿的分支记录](条文补录19101.lean#L10) · [第 21 条 · 办理管理主体](条文补录2201.lean#L77) · [第 22 条 · 何时开始施行](条文补录14201.lean#L166) |
| [福州市历史文化名城保护条例](原文/福州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14804.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 层级职责核对](条文补录4701.lean#L103) · [第 5 条 · 依规办理核对](条文补录3801.lean#L68) · [第 6 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 7 条 · 适用语境与履行义务](条文补录14813.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L294) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 10 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 11 条 · 制度运行与推行核对](条文补录14808.lean#L11) · [12](福州市历史文化名城保护条例.lean#L11) · [第 13 条 · 工作日数余量](条文补录001.lean#L358) · [第 14 条 · 义务](行为规范001.lean#L298) · [第 15 条 · 义务](行为规范001.lean#L302) · [第 16 条 · 义务](行为规范001.lean#L306) · [第 17 条 · 征求职责核对](条文补录2801.lean#L78) · [18](福州市历史文化名城保护条例.lean#L29) · [第 19 条 · 并列行为核对](条文补录2301.lean#L68) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 21 条 · 办理程度核对](条文补录2501.lean#L39) · [第 22 条 · 数量上限](条文补录101.lean#L159) · [第 23 条 · 并列四项任务](条文补录1101.lean#L117) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 26 条 · 开展活动](条文补录1701.lean#L51) · [第 27 条 · 义务](行为规范001.lean#L310) · [第 28 条 · 征求职责核对](条文补录2801.lean#L91) · [第 29 条 · 分句条件义务](条文补录601.lean#L222) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 33 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 34 条 · 分句条件义务](条文补录601.lean#L235) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 36 条 · 征求职责核对](条文补录2801.lean#L104) · [第 37 条 · 鼓励事项](条文补录1501.lean#L54) · [第 38 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 39 条 · 法律法规转致](条文补录1001.lean#L169) · [第 40 条 · 罚款区间](条文补录001.lean#L372) · [第 41 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 42 条 · 罚款区间](数值规则.lean#L159) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 44 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 45 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 46 条 · 义务](行为规范001.lean#L314) · [第 47 条 · 何时开始施行](条文补录14201.lean#L183) |
| [福州市古树名木保护管理办法](原文/福州市古树名木保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L204) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 原则适用核对](条文补录3801.lean#L82) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 并列三项任务](条文补录1101.lean#L130) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 12 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 16 条 · 日数余量](条文补录001.lean#L387) · [第 17 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 18 条 · 列举情形之一](条文补录301.lean#L220) · [第 19 条 · 及时办理](条文补录1201.lean#L104) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L148) · [22](福州市古树名木保护管理办法.lean#L11) · [第 23 条 · 条件义务](条文补录401.lean#L301) · [第 24 条 · 禁止行为](条文补录001.lean#L409) · [第 25 条 · 任一情形](条文补录001.lean#L428) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 27 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 28 条 · 分句条件义务](条文补录601.lean#L248) · [第 29 条 · 条件下的义务与禁止](条文补录601.lean#L261) · [第 30 条 · 为字限定与同案行为核对](条文补录8101.lean#L41) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 32 条 · 法律法规转致](条文补录1001.lean#L195) · [第 33 条 · 罚款区间](条文补录001.lean#L445) · [第 34 条 · 罚款区间](条文补录001.lean#L458) · [第 35 条 · 任一情形](条文补录001.lean#L472) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 37 条 · 罚款区间](数值规则.lean#L172) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 39 条 · 何时开始施行](条文补录001.lean#L491) |
| [福州市城乡规划条例](原文/福州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479) | 55 | [1](福州市城乡规划条例.lean#L11) · [第 2 条 · 办理程度核对](条文补录2501.lean#L52) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 各级职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L355) · [7](福州市城乡规划条例.lean#L23) · [第 8 条 · 普遍义务](条文补录701.lean#L92) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L359) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 12 条 · 组织实施主体](条文补录2201.lean#L116) · [第 13 条 · 阶段义务](条文补录501.lean#L119) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 15 条 · 决定审批主体](条文补录2201.lean#L129) · [第 16 条 · 决定审批主体](条文补录2201.lean#L142) · [第 17 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 18 条 · 可选承办与办理环节](条文补录6501.lean#L186) · [第 19 条 · 义务](行为规范001.lean#L363) · [第 20 条 · 标准规范核对](条文补录1401.lean#L78) · [第 21 条 · 数量下限](条文补录101.lean#L220) · [第 22 条 · 义务](行为规范001.lean#L367) · [第 23 条 · 工作日数余量](条文补录001.lean#L624) · [第 24 条 · 分句条件义务](条文补录601.lean#L326) · [25](福州市城乡规划条例.lean#L36) · [第 26 条 · 日数余量](条文补录001.lean#L640) · [第 27 条 · 期限余量](数值规则.lean#L212) · [第 28 条 · 日数余量](条文补录001.lean#L654) · [第 29 条 · 阶段义务](条文补录501.lean#L132) · [第 30 条 · 日数余量](条文补录001.lean#L667) · [第 31 条 · 条件义务](条文补录401.lean#L340) · [第 32 条 · 数量上限](条文补录101.lean#L231) · [第 33 条 · 条件义务](条文补录401.lean#L353) · [第 34 条 · 条件义务](条文补录401.lean#L366) · [35](福州市城乡规划条例.lean#L48) · [第 36 条 · 阶段义务](条文补录501.lean#L145) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 39 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 40 条 · 阶段义务](条文补录501.lean#L158) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L339) · [43](福州市城乡规划条例.lean#L60) · [第 44 条 · 条件义务](条文补录401.lean#L379) · [第 45 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 46 条 · 数量下限](条文补录101.lean#L242) · [第 47 条 · 分句条件义务](条文补录601.lean#L352) · [第 48 条 · 逐项可选行为核对](条文补录7901.lean#L47) · [第 49 条 · 义务](行为规范001.lean#L371) · [50](福州市城乡规划条例.lean#L76) · [51](福州市城乡规划条例.lean#L89) · [第 52 条 · 罚款上限](条文补录101.lean#L254) · [53](福州市城乡规划条例.lean#L101) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L260) · [55](福州市城乡规划条例.lean#L113) |
| [福州市城市供水管理办法](原文/福州市城市供水管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 加强工作](条文补录1701.lean#L64) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L378) · [第 6 条 · 经准许或通过后的事项时序](条文补录11201.lean#L84) · [第 7 条 · 并列行为核对](条文补录2301.lean#L82) · [第 8 条 · 分句条件义务](条文补录601.lean#L365) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 10 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 11 条 · 义务](行为规范001.lean#L382) · [第 12 条 · 义务](行为规范001.lean#L386) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 16 条 · 义务](行为规范001.lean#L390) · [第 17 条 · 义务](行为规范001.lean#L394) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [19](福州市城市供水管理办法.lean#L11) · [第 20 条 · 条件许可行为](条文补录901.lean#L181) · [第 21 条 · 分句条件义务](条文补录601.lean#L378) · [第 22 条 · 条件义务](条文补录401.lean#L392) · [第 23 条 · 义务](行为规范001.lean#L398) · [第 24 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 25 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 26 条 · 条件许可行为](条文补录901.lean#L194) · [第 27 条 · 禁止](行为规范001.lean#L402) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 29 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 30 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 32 条 · 列举禁令的行为命中](条文补录12801.lean#L46) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 34 条 · 阶段义务](条文补录501.lean#L171) · [第 35 条 · 办理管理主体](条文补录2201.lean#L155) · [第 36 条 · 罚款区间](条文补录001.lean#L682) · [第 37 条 · 罚款区间](条文补录001.lean#L695) · [第 38 条 · 罚款区间](条文补录001.lean#L715) · [第 39 条 · 罚款区间](数值规则.lean#L225) · [第 40 条 · 罚款区间](条文补录001.lean#L740) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 44 条 · 何时开始施行](条文补录14201.lean#L228) |
| [福州市城市公园管理办法](原文/福州市城市公园管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a) | 33 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L29) · [第 2 条 · 公告发布主体](条文补录2201.lean#L168) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 6 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 7 条 · 会同办理](条文补录1201.lean#L117) · [第 8 条 · 义务](行为规范001.lean#L409) · [第 9 条 · 备案报送路径与载明机关](条文补录7801.lean#L55) · [10](福州市城市公园管理办法.lean#L11) · [第 11 条 · 批准或同意等前提](条文补录501.lean#L184) · [第 12 条 · 两项禁止](条文补录601.lean#L404) · [第 13 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 14 条 · 两项禁止](条文补录601.lean#L417) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 16 条 · 两项禁止](条文补录601.lean#L430) · [第 17 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 21 条 · 规定要求核对](条文补录1401.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L413) · [第 23 条 · 决定审批主体](条文补录2201.lean#L181) · [第 24 条 · 禁止行为](条文补录001.lean#L753) · [第 25 条 · 罚款区间](数值规则.lean#L238) · [第 26 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 27 条 · 罚款区间](条文补录001.lean#L777) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 29 条 · 罚款区间](条文补录001.lean#L792) · [第 30 条 · 条件许可行为](条文补录901.lean#L207) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 33 条 · 何时开始施行](条文补录14201.lean#L245) |
| [福州市城市养犬管理条例](原文/福州市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L420) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 8 条 · 社会公开](条文补录1201.lean#L143) · [第 9 条 · 并列两项任务](条文补录1101.lean#L143) · [第 10 条 · 日数余量](条文补录001.lean#L808) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 13 条 · 分项义务](条文补录301.lean#L239) · [第 14 条 · 条件义务](条文补录401.lean#L405) · [第 15 条 · 分句条件义务](条文补录601.lean#L443) · [第 16 条 · 日数余量](条文补录001.lean#L823) · [第 17 条 · 日数余量](条文补录001.lean#L836) · [18](福州市城市养犬管理条例.lean#L16) · [第 19 条 · 日数余量](条文补录001.lean#L853) · [第 20 条 · 义务](行为规范001.lean#L424) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 23 条 · 立即办理](条文补录1201.lean#L156) · [第 24 条 · 分项义务](条文补录301.lean#L259) · [第 25 条 · 禁止行为](条文补录001.lean#L866) · [第 26 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L114) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 28 条 · 分句条件义务](条文补录601.lean#L456) · [第 29 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [第 30 条 · 立即办理](条文补录1201.lean#L169) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 32 条 · 分项义务](条文补录301.lean#L283) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 34 条 · 义务](行为规范001.lean#L428) · [第 35 条 · 条件义务](条文补录401.lean#L418) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 37 条 · 条件义务](条文补录401.lean#L431) · [第 38 条 · 法律法规转致](条文补录1001.lean#L312) · [第 39 条 · 任一情形](条文补录001.lean#L886) · [第 40 条 · 任一情形](条文补录001.lean#L910) · [第 41 条 · 任一情形](条文补录001.lean#L927) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 44 条 · 义务](行为规范001.lean#L432) · [第 45 条 · 义务](行为规范001.lean#L436) · [第 46 条 · 何时开始施行](条文补录001.lean#L944) |
| [福州市城市内河管理条例](原文/福州市城市内河管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689) | 35 | [1](福州市城市内河管理条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [5](福州市城市内河管理条例.lean#L23) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 普遍禁止](条文补录701.lean#L118) · [第 8 条 · 主体权利行使](条文补录901.lean#L220) · [第 9 条 · 义务](行为规范001.lean#L443) · [第 10 条 · 规划方案核对](条文补录1401.lean#L117) · [第 11 条 · 分项义务](条文补录301.lean#L304) · [第 12 条 · 日数余量](条文补录001.lean#L957) · [第 13 条 · 义务](行为规范001.lean#L447) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 15 条 · 并列两项任务](条文补录1101.lean#L156) · [16](福州市城市内河管理条例.lean#L35) · [17](福州市城市内河管理条例.lean#L47) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L130) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 20 条 · 并列三项任务](条文补录1101.lean#L169) · [第 21 条 · 层级履行核对](条文补录4701.lean#L133) · [22](福州市城市内河管理条例.lean#L59) · [第 23 条 · 同一记录可选事项核对](条文补录6701.lean#L123) · [第 24 条 · 法律法规转致](条文补录1001.lean#L351) · [第 25 条 · 罚款区间](数值规则.lean#L251) · [第 26 条 · 罚款区间](条文补录001.lean#L972) · [第 27 条 · 任一情形](条文补录001.lean#L985) · [第 28 条 · 罚款区间](条文补录001.lean#L1004) · [第 29 条 · 任一情形](条文补录001.lean#L1018) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L364) · [31](福州市城市内河管理条例.lean#L85) · [第 32 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 33 条 · 可选参照与事项核对](条文补录8501.lean#L137) · [第 34 条 · 义务](行为规范001.lean#L451) · [第 35 条 · 何时开始施行](条文补录14201.lean#L262) |
| [福州市城市排水设施建设与管理办法](原文/福州市城市排水设施建设与管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 6 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 10 条 · 条件义务](条文补录401.lean#L444) · [第 11 条 · 并列行为核对](条文补录2301.lean#L96) · [第 12 条 · 条件禁止](条文补录401.lean#L457) · [第 13 条 · 期限余量](数值规则.lean#L264) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 15 条 · 分句条件禁止](条文补录601.lean#L495) · [第 16 条 · 并列行为核对](条文补录2301.lean#L110) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 18 条 · 立即办理](条文补录1201.lean#L182) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L199) · [22](福州市城市排水设施建设与管理办法.lean#L11) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 24 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L48) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 26 条 · 禁止行为](条文补录001.lean#L1035) · [第 27 条 · 提前量](条文补录101.lean#L265) · [第 28 条 · 法律法规转致](条文补录1001.lean#L377) · [第 29 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 30 条 · 司法机关追究分支](条文补录1001.lean#L390) · [第 31 条 · 条件许可行为](条文补录901.lean#L233) · [第 32 条 · 办理管理主体](条文补录2201.lean#L194) · [第 33 条 · 何时开始施行](条文补录14201.lean#L276) |
| [福州市城市部分社会事业设施建设和保护规定](原文/福州市城市部分社会事业设施建设和保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 4 条 · 条件授权分支核对](条文补录3701.lean#L110) · [第 5 条 · 前件和对应事项之事后办理](条文补录19501.lean#L98) · [第 6 条 · 禁止事项正反记录核对](条文补录9701.lean#L92) · [第 7 条 · 义务与禁止](条文补录601.lean#L521) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 9 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 10 条 · 决定审批主体](条文补录2201.lean#L207) · [第 11 条 · 禁止](行为规范001.lean#L65) · [第 12 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 13 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [14](福州市城市部分社会事业设施建设和保护规定.lean#L11) · [第 15 条 · 何时开始施行](条文补录14201.lean#L293) |
| [福州市寿山石资源保护办法](原文/福州市寿山石资源保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14804.lean#L29) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14807.lean#L12) · [第 3 条 · 适用语境与履行义务](条文补录14813.lean#L28) · [第 4 条 · 机构身份与职责记录](条文补录14810.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L485) · [第 6 条 · 义务接收对象核对](条文补录2901.lean#L124) · [第 7 条 · 义务](行为规范001.lean#L489) · [第 8 条 · 义务](行为规范001.lean#L493) · [第 9 条 · 适用语境与履行义务](条文补录14813.lean#L45) · [第 10 条 · 完整前件与应办分支](条文补录14802.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L497) · [12](福州市寿山石资源保护办法.lean#L11) · [第 13 条 · 正向行为及其限定核对](条文补录14812.lean#L12) · [第 14 条 · 责令事项及前提核对](条文补录14803.lean#L11) · [15](福州市寿山石资源保护办法.lean#L28) · [第 16 条 · 罚款区间](数值规则.lean#L291) · [第 17 条 · 责令事项及前提核对](条文补录14803.lean#L29) · [第 18 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 19 条 · 处分对象及认定核对](条文补录14803.lean#L47) · [第 20 条 · 何时开始施行](条文补录14201.lean#L324) |
| [福州市寿山石雕刻技艺保护规定](原文/福州市寿山石雕刻技艺保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L344) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 4 条 · 并列四项任务](条文补录1101.lean#L208) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 义务](行为规范001.lean#L504) · [第 8 条 · 义务](行为规范001.lean#L508) · [第 9 条 · 义务](行为规范001.lean#L512) · [第 10 条 · 义务](行为规范001.lean#L516) · [第 11 条 · 鼓励职责核对](条文补录2801.lean#L143) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 13 条 · 义务](行为规范001.lean#L520) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 15 条 · 义务](行为规范001.lean#L524) · [第 16 条 · 两项义务分句核对](条文补录4901.lean#L29) · [17](福州市寿山石雕刻技艺保护规定.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L528) · [第 19 条 · 义务](行为规范001.lean#L532) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 24 条 · 按项核对政策支持](条文补录9301.lean#L216) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 27 条 · 何时开始施行](条文补录001.lean#L1094) |
| [福州市志愿服务条例](原文/福州市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 6 条 · 职责分工事项](条文补录801.lean#L206) · [第 7 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 8 条 · 义务与禁止](条文补录601.lean#L573) · [第 9 条 · 并列两项任务](条文补录1101.lean#L221) · [第 10 条 · 条件义务](条文补录401.lean#L535) · [第 11 条 · 义务](行为规范001.lean#L588) · [第 12 条 · 分项义务](条文补录301.lean#L419) · [第 13 条 · 义务](行为规范001.lean#L592) · [14](福州市志愿服务条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L596) · [第 16 条 · 适应关系核对](条文补录2701.lean#L129) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L236) · [第 18 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 19 条 · 分项义务](条文补录301.lean#L444) · [20](福州市志愿服务条例.lean#L21) · [第 21 条 · 并列行为核对](条文补录2301.lean#L124) · [第 22 条 · 阶段义务](条文补录501.lean#L223) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 24 条 · 阶段义务](条文补录501.lean#L236) · [第 25 条 · 期限余量](数值规则.lean#L346) · [第 26 条 · 任一情形](条文补录001.lean#L1321) · [第 27 条 · 禁止](行为规范001.lean#L600) · [第 28 条 · 义务](行为规范001.lean#L604) · [第 29 条 · 义务](行为规范001.lean#L608) · [第 30 条 · 义务限定核对·处置对象](条文补录10001.lean#L54) · [第 31 条 · 制定编制主体](条文补录2201.lean#L246) · [第 32 条 · 将字限定与同案行为核对](条文补录8101.lean#L101) · [第 33 条 · 责令事项核对](条文补录2601.lean#L68) · [第 34 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L65) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L193) · [第 36 条 · 何时开始施行](条文补录14201.lean#L380) |
| [福州市文明行为促进条例](原文/福州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L482) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 6 条 · 职责分工事项](条文补录801.lean#L251) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 8 条 · 义务](行为规范001.lean#L653) · [第 9 条 · 办理程度核对](条文补录2501.lean#L78) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 19 条 · 条件义务](条文补录401.lean#L574) · [第 20 条 · 鼓励事项](条文补录1501.lean#L152) · [第 21 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 23 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 26 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 27 条 · 支持事项](条文补录1501.lean#L166) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 29 条 · 并列义务](条文补录401.lean#L587) · [第 30 条 · 健全或完善事项](条文补录1601.lean#L233) · [第 31 条 · 并列两项任务](条文补录1101.lean#L247) · [第 32 条 · 并列义务](条文补录401.lean#L600) · [33](福州市文明行为促进条例.lean#L11) · [34](福州市文明行为促进条例.lean#L42) · [第 35 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 37 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 38 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 39 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 40 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 41 条 · 法律法规转致](条文补录1001.lean#L546) · [42](福州市文明行为促进条例.lean#L68) · [第 43 条 · 罚款区间](条文补录001.lean#L1521) · [第 44 条 · 罚款区间](条文补录001.lean#L1536) · [第 45 条 · 罚款区间](数值规则.lean#L385) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 47 条 · 何时开始施行](条文补录001.lean#L1550) |
| [福州市海上丝绸之路史迹保护条例](原文/福州市海上丝绸之路史迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea) | 32 | [1](福州市海上丝绸之路史迹保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L515) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [4](福州市海上丝绸之路史迹保护条例.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 7 条 · 分项义务](条文补录301.lean#L532) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 9 条 · 鼓励事项](条文补录1501.lean#L208) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 12 条 · 并列义务](条文补录401.lean#L665) · [第 13 条 · 义务](行为规范001.lean#L685) · [第 14 条 · 征求职责核对](条文补录2801.lean#L182) · [15](福州市海上丝绸之路史迹保护条例.lean#L44) · [第 16 条 · 义务](行为规范001.lean#L689) · [第 17 条 · 条件义务](条文补录401.lean#L678) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 19 条 · 禁止行为](条文补录001.lean#L1667) · [第 20 条 · 日数余量](条文补录001.lean#L1685) · [第 21 条 · 及时办理](条文补录1201.lean#L299) · [第 22 条 · 并列两项任务](条文补录1101.lean#L260) · [第 23 条 · 组织职责核对](条文补录2801.lean#L195) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 25 条 · 并列两项任务](条文补录1101.lean#L273) · [第 26 条 · 义务](行为规范001.lean#L693) · [第 27 条 · 罚款区间](条文补录001.lean#L1700) · [第 28 条 · 罚款区间](条文补录001.lean#L1715) · [第 29 条 · 罚款区间](数值规则.lean#L426) · [第 30 条 · 法律法规转致](条文补录1001.lean#L650) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 32 条 · 何时开始施行](条文补录001.lean#L1728) |
| [福州市消防条例](原文/福州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L591) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 5 条 · 层级职责核对](条文补录4701.lean#L193) · [第 6 条 · 职责分工事项](条文补录801.lean#L326) · [第 7 条 · 层级履行核对](条文补录4701.lean#L208) · [第 8 条 · 义务](行为规范001.lean#L731) · [第 9 条 · 同一事项的主体范围与行使权利](条文补录23501.lean#L11) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L651) · [第 11 条 · 分句条件义务](条文补录601.lean#L664) · [第 12 条 · 并列义务](条文补录401.lean#L704) · [第 13 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L735) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 16 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 18 条 · 义务](行为规范001.lean#L739) · [第 19 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 20 条 · 同案两步履行核对](条文补录14805.lean#L10) · [第 21 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 22 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 23 条 · 两项禁止](条文补录601.lean#L677) · [24](福州市消防条例.lean#L11) · [第 25 条 · 普遍禁止](条文补录701.lean#L248) · [第 26 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L62) · [第 27 条 · 标准规范核对](条文补录1401.lean#L195) · [第 28 条 · 禁止行为与对象同案核对](条文补录7601.lean#L188) · [第 29 条 · 义务](行为规范001.lean#L743) · [第 30 条 · 及时办理](条文补录1201.lean#L351) · [第 31 条 · 数量下限](条文补录101.lean#L349) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 33 条 · 条件义务](条文补录401.lean#L717) · [第 34 条 · 并列两项任务](条文补录1101.lean#L286) · [第 35 条 · 鼓励事项](条文补录1501.lean#L222) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 37 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 38 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 39 条 · 办理管理主体](条文补录2201.lean#L324) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 41 条 · 日数余量](条文补录001.lean#L1783) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 43 条 · 义务](行为规范001.lean#L747) · [第 44 条 · 指导职责核对](条文补录2801.lean#L221) · [第 45 条 · 法律法规转致](条文补录1001.lean#L702) · [第 46 条 · 罚款区间](条文补录001.lean#L1796) · [第 47 条 · 任一情形](条文补录001.lean#L1812) · [第 48 条 · 罚款区间](条文补录001.lean#L1828) · [第 49 条 · 罚款区间](数值规则.lean#L452) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 51 条 · 何时开始施行](条文补录001.lean#L1841) |
| [福州市湿地保护办法](原文/福州市湿地保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99) | 46 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 数量上限](条文补录101.lean#L361) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 8 条 · 并列三项任务](条文补录1101.lean#L299) · [第 9 条 · 加强工作](条文补录1701.lean#L103) · [第 10 条 · 并列两项任务](条文补录1101.lean#L312) · [11](福州市湿地保护办法.lean#L11) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 13 条 · 并列行为核对](条文补录2301.lean#L208) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 15 条 · 义务与禁止](条文补录601.lean#L690) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 18 条 · 层级履行核对](条文补录4701.lean#L223) · [第 19 条 · 分句条件义务](条文补录601.lean#L703) · [第 20 条 · 普遍禁止](条文补录701.lean#L274) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 22 条 · 加强工作](条文补录1701.lean#L116) · [第 23 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 25 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 26 条 · 明示途径核对](条文补录2701.lean#L181) · [第 27 条 · 组织活动](条文补录1701.lean#L129) · [第 28 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 29 条 · 分项义务](条文补录301.lean#L607) · [第 30 条 · 普遍禁止](条文补录701.lean#L287) · [第 31 条 · 并列行为核对](条文补录2301.lean#L222) · [第 32 条 · 比例下限](条文补录101.lean#L373) · [第 33 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 34 条 · 义务](行为规范001.lean#L754) · [第 35 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L12) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 37 条 · 并列两项任务](条文补录1101.lean#L325) · [第 38 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 39 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 42 条 · 责任转致核对](条文补录3301.lean#L54) · [第 43 条 · 罚款区间](条文补录001.lean#L1854) · [第 44 条 · 罚款区间](数值规则.lean#L465) · [第 45 条 · 任一情形](条文补录001.lean#L1869) · [第 46 条 · 何时开始施行](条文补录14201.lean#L442) |
| [福州市烟花爆竹销售和燃放管理办法](原文/福州市烟花爆竹销售和燃放管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c) | 22 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L629) · [3](福州市烟花爆竹销售和燃放管理办法.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L300) · [第 6 条 · 义务](行为规范001.lean#L761) · [7](福州市烟花爆竹销售和燃放管理办法.lean#L27) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L377) · [9](福州市烟花爆竹销售和燃放管理办法.lean#L43) · [10](福州市烟花爆竹销售和燃放管理办法.lean#L67) · [11](福州市烟花爆竹销售和燃放管理办法.lean#L87) · [第 12 条 · 日数余量](条文补录001.lean#L1887) · [第 13 条 · 条件许可行为](条文补录901.lean#L337) · [第 14 条 · 禁止行为](条文补录001.lean#L1900) · [第 15 条 · 条件义务](条文补录401.lean#L730) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 17 条 · 罚款区间](条文补录001.lean#L1917) · [第 18 条 · 罚款区间](条文补录001.lean#L1932) · [第 19 条 · 罚款区间](数值规则.lean#L478) · [第 20 条 · 罚款区间](条文补录001.lean#L1948) · [第 21 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L79) · [第 22 条 · 何时开始施行](条文补录001.lean#L1961) |
| [福州市环境噪声污染防治若干规定](原文/福州市环境噪声污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 3 条 · 职责分工事项](条文补录801.lean#L401) · [第 4 条 · 义务](行为规范001.lean#L79) · [第 5 条 · 义务](行为规范001.lean#L83) · [第 6 条 · 义务](行为规范001.lean#L87) · [第 7 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 8 条 · 条件义务](条文补录401.lean#L795) · [第 9 条 · 标准规范核对](条文补录1401.lean#L234) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 11 条 · 义务](行为规范001.lean#L91) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 13 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L96) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 15 条 · 提前量](条文补录101.lean#L416) · [第 16 条 · 分句条件义务](条文补录601.lean#L768) · [第 17 条 · 逐项禁令核对](条文补录4301.lean#L92) · [第 18 条 · 责任转致核对](条文补录3301.lean#L68) · [第 19 条 · 列举行为行政处分核对](条文补录3401.lean#L40) · [20](福州市环境噪声污染防治若干规定.lean#L11) · [第 21 条 · 何时开始施行](条文补录14201.lean#L487) |
| [福州市生活垃圾分类管理条例](原文/福州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L704) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 职责分工事项](条文补录801.lean#L431) · [第 7 条 · 义务](行为规范001.lean#L790) · [第 8 条 · 义务](行为规范001.lean#L794) · [第 9 条 · 义务](行为规范001.lean#L798) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 11 条 · 机构身份与应办事项记录](条文补录15001.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L802) · [第 13 条 · 清单义务适用](条文补录2001.lean#L111) · [第 14 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 15 条 · 条件许可行为](条文补录901.lean#L363) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 17 条 · 分句条件义务](条文补录601.lean#L781) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 20 条 · 义务](行为规范001.lean#L806) · [第 21 条 · 分项义务](条文补录301.lean#L721) · [第 22 条 · 义务](行为规范001.lean#L810) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 24 条 · 标准规范核对](条文补录1401.lean#L247) · [第 25 条 · 分项义务](条文补录301.lean#L743) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 28 条 · 层级履行核对](条文补录4701.lean#L238) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [30](福州市生活垃圾分类管理条例.lean#L11) · [第 31 条 · 层级履行核对](条文补录4701.lean#L253) · [第 32 条 · 义务](行为规范001.lean#L814) · [第 33 条 · 并列两项任务](条文补录1101.lean#L338) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 35 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 36 条 · 义务](行为规范001.lean#L818) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 38 条 · 义务](行为规范001.lean#L822) · [第 39 条 · 鼓励事项](条文补录1501.lean#L236) · [第 40 条 · 鼓励事项](条文补录1501.lean#L250) · [第 41 条 · 并列三项任务](条文补录1101.lean#L351) · [第 42 条 · 并列义务](条文补录401.lean#L808) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 45 条 · 义务](行为规范001.lean#L826) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 47 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 48 条 · 义务](行为规范001.lean#L830) · [第 49 条 · 罚款区间](数值规则.lean#L505) · [第 50 条 · 罚款区间](条文补录001.lean#L2086) · [第 51 条 · 任一情形](条文补录001.lean#L2099) · [第 52 条 · 任一情形](条文补录001.lean#L2119) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 54 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 55 条 · 何时开始施行](条文补录14201.lean#L501) |
| [福州市私营企业工会若干规定](原文/福州市私营企业工会若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L768) · [第 3 条 · 主体权利行使](条文补录901.lean#L376) · [第 4 条 · 义务](行为规范001.lean#L98) · [第 5 条 · 条件许可行为](条文补录901.lean#L389) · [第 6 条 · 禁止行为与对象同案核对](条文补录7601.lean#L236) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [8](福州市私营企业工会若干规定.lean#L11) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 10 条 · 协助职责核对](条文补录2801.lean#L234) · [第 11 条 · 协助职责核对](条文补录2801.lean#L247) · [第 12 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 13 条 · 条件权利行使](条文补录901.lean#L402) · [第 14 条 · 通知告知要求](条文补录2401.lean#L115) · [第 15 条 · 完整引文语境下的行使权利](条文补录17801.lean#L65) · [第 16 条 · 行使条件与完整事项](条文补录2101.lean#L220) · [第 17 条 · 数量上限](条文补录101.lean#L427) · [第 18 条 · 条件与行为同案核对](条文补录14809.lean#L11) · [第 19 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 20 条 · 义务](行为规范001.lean#L102) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 23 条 · 何时开始施行](条文补录14201.lean#L515) |
| [福州市经济技术开发区条例](原文/福州市经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb) | 39 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L47) · [2](福州市经济技术开发区条例.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L131) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 7 条 · 可选事项明示除外核对](条文补录8601.lean#L29) · [8](福州市经济技术开发区条例.lean#L24) · [第 9 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 11 条 · 可选办理方式](条文补录3101.lean#L306) · [12](福州市经济技术开发区条例.lean#L36) · [13](福州市经济技术开发区条例.lean#L50) · [第 14 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L28) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 16 条 · 可选行为记录](条文补录9901.lean#L126) · [第 17 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [18](福州市经济技术开发区条例.lean#L61) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 20 条 · 数量上限](条文补录101.lean#L440) · [第 21 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L62) · [22](福州市经济技术开发区条例.lean#L74) · [第 23 条 · 可选组织及规划](条文补录3101.lean#L320) · [24](福州市经济技术开发区条例.lean#L87) · [25](福州市经济技术开发区条例.lean#L99) · [第 26 条 · 可选行为记录](条文补录9901.lean#L145) · [第 27 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L30) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [29](福州市经济技术开发区条例.lean#L112) · [第 30 条 · 明列事项的承办核对](条文补录10601.lean#L148) · [第 31 条 · 完整引文语境下的选择办理](条文补录17801.lean#L83) · [第 32 条 · 规定要求核对](条文补录1401.lean#L260) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 35 条 · 义务](行为规范001.lean#L116) · [第 36 条 · 行使条件与完整事项](条文补录2101.lean#L246) · [37](福州市经济技术开发区条例.lean#L123) · [38](福州市经济技术开发区条例.lean#L134) · [39](福州市经济技术开发区条例.lean#L147) |
| [福州市结核病防治条例](原文/福州市结核病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718) | 22 | [1](福州市结核病防治条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L800) · [第 3 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 职责分工事项](条文补录801.lean#L476) · [第 6 条 · 义务](行为规范001.lean#L848) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 8 条 · 及时办理](条文补录1201.lean#L403) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [10](福州市结核病防治条例.lean#L25) · [11](福州市结核病防治条例.lean#L153) · [12](福州市结核病防治条例.lean#L42) · [13](福州市结核病防治条例.lean#L66) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [15](福州市结核病防治条例.lean#L86) · [第 16 条 · 分句条件义务](条文补录601.lean#L794) · [17](福州市结核病防治条例.lean#L104) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 19 条 · 罚款区间](数值规则.lean#L532) · [第 20 条 · 罚款区间](条文补录001.lean#L2136) · [21](福州市结核病防治条例.lean#L121) · [第 22 条 · 何时开始施行](条文补录14401.lean#L14) |
| [福州市统计工作管理条例](原文/福州市统计工作管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 3 条 · 日数余量](条文补录001.lean#L2154) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L326) · [5](福州市统计工作管理条例.lean#L11) · [第 6 条 · 实际情况和需要核对](条文补录7401.lean#L116) · [第 7 条 · 阶段义务](条文补录501.lean#L327) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 9 条 · 义务](行为规范001.lean#L855) · [第 10 条 · 分句条件义务](条文补录601.lean#L807) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 12 条 · 义务](行为规范001.lean#L859) · [第 13 条 · 主体权利行使](条文补录901.lean#L480) · [第 14 条 · 条件权利行使](条文补录901.lean#L493) · [第 15 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 16 条 · 罚款区间](数值规则.lean#L550) · [第 17 条 · 罚款区间](条文补录001.lean#L2168) · [第 18 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L267) · [第 19 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 20 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L101) · [第 21 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 22 条 · 日数余量](条文补录001.lean#L2187) · [第 23 条 · 何时开始施行](条文补录14201.lean#L566) |
| [福州市蔬菜基地保护条例](原文/福州市蔬菜基地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 义务](行为规范001.lean#L927) · [第 4 条 · 直接负责事项](条文补录801.lean#L536) · [第 5 条 · 并列原则分项复核](条文补录5901.lean#L116) · [第 6 条 · 层级职责核对](条文补录4701.lean#L283) · [第 7 条 · 禁止事项正反记录核对](条文补录9701.lean#L272) · [第 8 条 · 会同分工核对](条文补录4401.lean#L28) · [第 9 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 10 条 · 鼓励事项](条文补录1501.lean#L334) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L335) · [第 14 条 · 明确事项核对](条文补录3001.lean#L103) · [第 15 条 · 普遍禁止](条文补录701.lean#L352) · [第 16 条 · 期限余量](数值规则.lean#L564) · [第 17 条 · 办理管理主体](条文补录2201.lean#L402) · [第 18 条 · 办理管理主体](条文补录2201.lean#L415) · [第 19 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L138) · [第 20 条 · 并列禁止记录核对](条文补录10101.lean#L72) · [第 21 条 · 分项义务](条文补录301.lean#L851) · [第 22 条 · 司法机关追究分支](条文补录1001.lean#L806) · [第 23 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L156) · [第 24 条 · 处分对象及认定核对](条文补录13701.lean#L101) · [第 25 条 · 司法机关追究分支](条文补录1001.lean#L819) · [第 26 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 28 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L96) · [第 29 条 · 司法机关追究分支](条文补录1001.lean#L832) · [第 30 条 · 制定编制主体](条文补录2201.lean#L428) · [31](福州市蔬菜基地保护条例.lean#L11) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 33 条 · 何时开始施行](条文补录14201.lean#L600) |
| [福州市轨道交通条例](原文/福州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L869) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L176) · [第 4 条 · 并列原则核对](条文补录1401.lean#L273) · [第 5 条 · 义务](行为规范001.lean#L934) · [第 6 条 · 直接负责事项](条文补录801.lean#L551) · [第 7 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 8 条 · 鼓励事项](条文补录1501.lean#L348) · [第 9 条 · 并列两项任务](条文补录1101.lean#L429) · [第 10 条 · 义务](行为规范001.lean#L938) · [第 11 条 · 规划方案核对](条文补录1401.lean#L286) · [第 12 条 · 结合情形核对](条文补录2701.lean#L220) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 14 条 · 符合要求核对](条文补录3801.lean#L250) · [第 15 条 · 明示途径核对](条文补录2701.lean#L246) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L820) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 18 条 · 制定编制主体](条文补录2201.lean#L441) · [第 19 条 · 并列行为核对](条文补录2301.lean#L250) · [第 20 条 · 分句条件义务](条文补录601.lean#L833) · [第 21 条 · 义务](行为规范001.lean#L942) · [第 22 条 · 义务](行为规范001.lean#L946) · [第 23 条 · 义务](行为规范001.lean#L950) · [第 24 条 · 工作日数余量](条文补录001.lean#L2247) · [第 25 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L79) · [第 26 条 · 义务](行为规范001.lean#L954) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 28 条 · 并列行为核对](条文补录2301.lean#L264) · [第 29 条 · 擅自行为限制](条文补录1301.lean#L429) · [第 30 条 · 可选申请及提议](条文补录3101.lean#L334) · [第 31 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L45) · [32](福州市轨道交通条例.lean#L11) · [第 33 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L301) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 35 条 · 依法办理主体核对](条文补录5501.lean#L110) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 37 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 38 条 · 阶段义务](条文补录501.lean#L340) · [第 39 条 · 禁止行为](条文补录001.lean#L2268) · [第 40 条 · 禁止行为](条文补录001.lean#L2286) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 42 条 · 条件义务](条文补录401.lean#L847) · [第 43 条 · 前件合读与选择办理](条文补录15301.lean#L407) · [第 44 条 · 及时办理](条文补录1201.lean#L429) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 46 条 · 罚款区间](条文补录001.lean#L2309) · [第 47 条 · 同版引款前件](条文补录10201.lean#L12) · [第 48 条 · 条件权利行使](条文补录901.lean#L506) · [第 49 条 · 罚款区间](条文补录001.lean#L2327) · [第 50 条 · 罚款区间](数值规则.lean#L579) · [第 51 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 52 条 · 罚款区间](条文补录001.lean#L2341) · [第 53 条 · 罚款区间](条文补录001.lean#L2357) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 56 条 · 何时开始施行](条文补录14401.lean#L28) |
| [福州市除四害条例](原文/福州市除四害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77) | 29 | [1](福州市除四害条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L917) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L63) · [第 4 条 · 直接负责事项](条文补录801.lean#L581) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 6 条 · 义务](行为规范001.lean#L1014) · [第 7 条 · 义务](行为规范001.lean#L1018) · [第 8 条 · 义务](行为规范001.lean#L1022) · [第 9 条 · 直接负责事项](条文补录801.lean#L596) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 11 条 · 义务](行为规范001.lean#L1026) · [第 12 条 · 义务](行为规范001.lean#L1030) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L455) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L174) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L192) · [第 16 条 · 义务](行为规范001.lean#L1034) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L369) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 19 条 · 日数余量](条文补录001.lean#L2426) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 21 条 · 日数余量](条文补录001.lean#L2440) · [第 22 条 · 主体许可行为](条文补录901.lean#L519) · [第 23 条 · 义务](行为规范001.lean#L1038) · [第 24 条 · 义务](行为规范001.lean#L1042) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 26 条 · 罚款区间](数值规则.lean#L597) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 29 条 · 何时开始施行](条文补录14201.lean#L617) |
| [福州市食用农产品质量安全管理办法](原文/福州市食用农产品质量安全管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 规定要求核对](条文补录1401.lean#L312) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L278) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 5 条 · 义务](行为规范001.lean#L1087) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 8 条 · 标准规范核对](条文补录1401.lean#L325) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L468) · [11](福州市食用农产品质量安全管理办法.lean#L11) · [12](福州市食用农产品质量安全管理办法.lean#L22) · [第 13 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 15 条 · 同句分段核对义务与义务](条文补录13001.lean#L48) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 18 条 · 并列行动分别核对](条文补录6001.lean#L190) · [第 19 条 · 并列两项任务](条文补录1101.lean#L494) · [第 20 条 · 义务](行为规范001.lean#L1091) · [第 21 条 · 限期指令核对](条文补录2601.lean#L82) · [第 22 条 · 罚款区间](条文补录001.lean#L2575) · [第 23 条 · 罚款区间](数值规则.lean#L657) · [第 24 条 · 罚款区间](条文补录001.lean#L2589) · [第 25 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [26](福州市食用农产品质量安全管理办法.lean#L33) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 28 条 · 何时开始施行](条文补录14201.lean#L659) |
| [福州长乐国际机场保护条例](原文/福州长乐国际机场保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 4 条 · 并列行为核对](条文补录2301.lean#L292) · [第 5 条 · 日数余量](条文补录001.lean#L2603) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L520) · [8](福州长乐国际机场保护条例.lean#L36) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 10 条 · 禁止分支的明文例外](条文补录11501.lean#L30) · [第 11 条 · 义务](行为规范001.lean#L1098) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 13 条 · 书面方式](条文补录1201.lean#L494) · [第 14 条 · 书面方式](条文补录1201.lean#L507) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 19 条 · 条件义务](条文补录401.lean#L912) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 22 条 · 当时履责分支核对](条文补录3701.lean#L194) · [第 23 条 · 罚款区间](数值规则.lean#L671) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 25 条 · 责令停止事项核对](条文补录8901.lean#L26) · [第 26 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 27 条 · 罚款区间](条文补录001.lean#L2617) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 29 条 · 罚款区间](条文补录001.lean#L2630) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 32 条 · 追责前提及认定核对](条文补录13701.lean#L173) · [33](福州长乐国际机场保护条例.lean#L11) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 35 条 · 公告发布主体](条文补录2201.lean#L467) · [第 36 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 37 条 · 何时开始施行](条文补录14201.lean#L673) |
| [福清融侨经济技术开发区条例](原文/福清融侨经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [2](福清融侨经济技术开发区条例.lean#L11) · [3](福清融侨经济技术开发区条例.lean#L23) · [第 4 条 · 列举事项的分项归属](条文补录12801.lean#L165) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L182) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [8](福清融侨经济技术开发区条例.lean#L35) · [第 9 条 · 遵守执行核对](条文补录3801.lean#L292) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 11 条 · 办理程度核对](条文补录2501.lean#L247) · [第 12 条 · 并列行为核对](条文补录2301.lean#L306) · [13](福清融侨经济技术开发区条例.lean#L47) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [17](福清融侨经济技术开发区条例.lean#L60) · [第 18 条 · 义务](行为规范001.lean#L123) · [第 19 条 · 明列事项的承办核对](条文补录10601.lean#L165) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 22 条 · 义务](行为规范001.lean#L127) · [第 23 条 · 义务](行为规范001.lean#L131) · [第 24 条 · 可选办理方式](条文补录3101.lean#L348) · [25](福清融侨经济技术开发区条例.lean#L71) · [26](福清融侨经济技术开发区条例.lean#L85) · [27](福清融侨经济技术开发区条例.lean#L96) · [第 28 条 · 可选行为记录](条文补录9901.lean#L183) · [第 29 条 · 义务分支的明文例外](条文补录11501.lean#L48) · [30](福清融侨经济技术开发区条例.lean#L111) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [第 32 条 · 数量上限](条文补录101.lean#L516) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 35 条 · 决定审批主体](条文补录2201.lean#L480) · [第 36 条 · 可选办理依据核对](条文补录6301.lean#L90) · [37](福清融侨经济技术开发区条例.lean#L124) · [第 38 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 40 条 · 何时开始施行](条文补录14401.lean#L42) |
| [福州市人民代表大会及其常务委员会立法条例](原文/福州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 义务](行为规范001.lean#L187) · [第 6 条 · 义务](行为规范001.lean#L191) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 8 条 · 可选决策程序](条文补录3101.lean#L40) · [第 9 条 · 义务](行为规范001.lean#L195) · [第 10 条 · 义务](行为规范001.lean#L199) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 14 条 · 日数余量](条文补录001.lean#L153) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 16 条 · 明示途径核对](条文补录2701.lean#L25) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 18 条 · 明确事项核对](条文补录3001.lean#L25) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 22 条 · 义务和选项分句分别核对](条文补录10301.lean#L60) · [第 23 条 · 派员职责核对](条文补录2801.lean#L13) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 28 条 · 过半数](条文补录101.lean#L26) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 30 条 · 条件义务](条文补录401.lean#L80) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 32 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 34 条 · 条件许可行为](条文补录901.lean#L12) · [第 35 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [第 36 条 · 派员职责核对](条文补录2801.lean#L26) · [第 37 条 · 分句条件义务](条文补录601.lean#L79) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 39 条 · 征求职责核对](条文补录2801.lean#L39) · [第 40 条 · 报告报送要求](条文补录2401.lean#L11) · [第 41 条 · 数量下限](条文补录101.lean#L39) · [第 42 条 · 条件义务](条文补录401.lean#L93) · [第 43 条 · 过半数](条文补录101.lean#L50) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 45 条 · 可选决策程序](条文补录3101.lean#L110) · [第 46 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 47 条 · 可选决策程序](条文补录3101.lean#L124) · [第 48 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 49 条 · 期限余量](数值规则.lean#L53) · [第 50 条 · 及时办理](条文补录1201.lean#L13) · [第 51 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 52 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 53 条 · 主体许可行为](条文补录901.lean#L25) · [第 54 条 · 过半数](条文补录101.lean#L63) · [第 55 条 · 地方解释的效力层级](条文补录18601.lean#L26) · [第 56 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 57 条 · 条件义务](条文补录401.lean#L106) · [第 58 条 · 日数余量](条文补录001.lean#L166) · [第 59 条 · 义务](行为规范001.lean#L203) · [第 60 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 61 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 62 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 63 条 · 条件许可行为](条文补录901.lean#L38) · [第 64 条 · 提请决定与决定记录](条文补录11601.lean#L30) · [第 65 条 · 公告发布主体](条文补录2201.lean#L25) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 67 条 · 主体许可行为](条文补录901.lean#L51) · [第 68 条 · 条件义务](条文补录401.lean#L119) · [第 69 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 70 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 71 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 72 条 · 何时开始施行](条文补录14201.lean#L59) |
| [福州市人民代表大会常务委员会任免国家机关工作人员条例](原文/福州市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 4 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 5 条 · 办理管理主体](条文补录2201.lean#L38) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 报告报送要求](条文补录2401.lean#L24) · [第 11 条 · 在字限定与同案行为核对](条文补录14801.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L132) · [第 13 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 14 条 · 分句条件义务](条文补录601.lean#L92) · [第 15 条 · 条件义务](条文补录401.lean#L145) · [第 16 条 · 条件义务](条文补录401.lean#L158) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 18 条 · 行使条件与完整事项](条文补录2101.lean#L64) · [第 19 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 20 条 · 撤回后终止审议或质询](条文补录18601.lean#L43) · [第 21 条 · 可选办理方式](条文补录3101.lean#L152) · [第 22 条 · 过半数](条文补录101.lean#L78) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 25 条 · 阶段义务](条文补录501.lean#L28) · [第 26 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 27 条 · 许可条件与方式](条文补录2101.lean#L77) · [第 28 条 · 分句条件义务](条文补录601.lean#L105) · [第 29 条 · 何时开始施行](条文补录14201.lean#L76) |
| [福州市全域治水条例](原文/福州市全域治水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 6 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 7 条 · 分项义务](条文补录301.lean#L91) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 9 条 · 义务](行为规范001.lean#L244) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 12 条 · 主体许可行为](条文补录901.lean#L142) · [第 13 条 · 主体权利行使](条文补录901.lean#L155) · [第 14 条 · 并列义务](条文补录401.lean#L249) · [第 15 条 · 周期办理](条文补录1201.lean#L52) · [第 16 条 · 层级履行核对](条文补录4701.lean#L28) · [第 17 条 · 义务与禁止](条文补录601.lean#L170) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 19 条 · 清单许可适用](条文补录2001.lean#L13) · [第 20 条 · 按项核对明列禁止](条文补录9301.lean#L114) · [第 21 条 · 并列两项任务](条文补录1101.lean#L39) · [第 22 条 · 立即办理](条文补录1201.lean#L65) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 24 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 25 条 · 加强工作](条文补录1701.lean#L25) · [第 26 条 · 禁止行为](条文补录001.lean#L287) · [第 27 条 · 并列三项任务](条文补录1101.lean#L52) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 29 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 30 条 · 并列义务](条文补录401.lean#L262) · [第 31 条 · 义务](行为规范001.lean#L248) · [第 32 条 · 并列公开核对](条文补录2301.lean#L54) · [第 33 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 34 条 · 分句条件义务](条文补录601.lean#L183) · [第 35 条 · 层级履行核对](条文补录4701.lean#L43) · [第 36 条 · 会同办理](条文补录1201.lean#L78) · [第 37 条 · 义务](行为规范001.lean#L252) · [第 38 条 · 制定文件](条文补录1601.lean#L38) · [第 39 条 · 并列两项任务](条文补录1101.lean#L65) · [第 40 条 · 并列两项任务](条文补录1101.lean#L78) · [第 41 条 · 并列两项任务](条文补录1101.lean#L91) · [第 42 条 · 层级履行核对](条文补录4701.lean#L58) · [第 43 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 45 条 · 义务](行为规范001.lean#L256) · [第 46 条 · 义务](行为规范001.lean#L260) · [第 47 条 · 各级职责](条文补录701.lean#L14) · [第 48 条 · 规划方案核对](条文补录1401.lean#L39) · [第 49 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 50 条 · 义务](行为规范001.lean#L264) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 52 条 · 鼓励事项](条文补录1501.lean#L12) · [第 53 条 · 义务](行为规范001.lean#L268) · [第 54 条 · 并列原则核对](条文补录1401.lean#L52) · [第 55 条 · 义务](行为规范001.lean#L272) · [第 56 条 · 加强工作](条文补录1701.lean#L38) · [第 57 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 59 条 · 层级履行核对](条文补录4701.lean#L73) · [第 60 条 · 义务](行为规范001.lean#L276) · [第 61 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 62 条 · 责任转致核对](条文补录3301.lean#L12) · [第 63 条 · 责令事项核对](条文补录2601.lean#L12) · [第 64 条 · 罚款区间](条文补录001.lean#L304) · [第 65 条 · 罚款区间](数值规则.lean#L133) · [第 66 条 · 罚款区间](条文补录001.lean#L317) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 68 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 69 条 · 何时开始施行](条文补录001.lean#L330) |
| [福州市公共场所控制吸烟条例](原文/福州市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L130) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 4 条 · 义务](行为规范001.lean#L283) · [第 5 条 · 分项义务](条文补录301.lean#L146) · [第 6 条 · 选项中的两项关联记录](条文补录14806.lean#L12) · [第 7 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 8 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L80) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 10 条 · 分项义务](条文补录301.lean#L166) · [第 11 条 · 层级权限核对](条文补录4701.lean#L88) · [第 12 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 13 条 · 鼓励事项](条文补录1501.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L287) · [第 15 条 · 分项义务](条文补录301.lean#L185) · [第 16 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L45) · [第 17 条 · 罚款区间](数值规则.lean#L146) · [第 18 条 · 罚款区间](条文补录001.lean#L343) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 21 条 · 何时开始施行](条文补录14201.lean#L152) |
| [福州市园林绿化管理条例](原文/福州市园林绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 相邻行为分别核对义务与权利](条文补录17701.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 8 条 · 阶段义务](条文补录501.lean#L93) · [第 9 条 · 条件义务](条文补录401.lean#L314) · [第 10 条 · 条件义务](条文补录401.lean#L327) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 12 条 · 比例下限](条文补录101.lean#L171) · [第 13 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 14 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 16 条 · 层级履行核对](条文补录4701.lean#L118) · [第 17 条 · 工作日数余量](条文补录001.lean#L504) · [第 18 条 · 比例下限](条文补录101.lean#L192) · [第 19 条 · 分句条件义务](条文补录601.lean#L274) · [第 20 条 · 事前履责分支核对](条文补录3701.lean#L82) · [第 21 条 · 义务](行为规范001.lean#L321) · [第 22 条 · 条件下的义务与禁止](条文补录601.lean#L287) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 24 条 · 义务](行为规范001.lean#L325) · [第 25 条 · 工作日数余量](条文补录001.lean#L520) · [第 26 条 · 禁止行为](条文补录001.lean#L535) · [第 27 条 · 禁止](行为规范001.lean#L329) · [第 28 条 · 工作日数余量](条文补录001.lean#L560) · [第 29 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 30 条 · 分句条件义务](条文补录601.lean#L300) · [第 31 条 · 义务](行为规范001.lean#L333) · [第 32 条 · 义务](行为规范001.lean#L337) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 34 条 · 法律法规转致](条文补录1001.lean#L234) · [第 35 条 · 罚款区间](数值规则.lean#L185) · [第 36 条 · 罚款区间](条文补录001.lean#L577) · [第 37 条 · 罚款区间](条文补录001.lean#L595) · [第 38 条 · 罚款区间](条文补录001.lean#L611) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 40 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 41 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 42 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 43 条 · 何时开始施行](条文补录14201.lean#L197) |
| [福州市地下热水(温泉)管理办法](原文/福州市地下热水%28温泉%29管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 3 条 · 普遍禁止](条文补录701.lean#L66) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 7 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 8 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 11 条 · 义务](行为规范001.lean#L344) · [第 12 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 13 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 14 条 · 阶段义务](条文补录501.lean#L106) · [第 15 条 · 备案报送路径与载明机关](条文补录7801.lean#L40) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 19 条 · 报请批准或通过与结果记录](条文补录11601.lean#L47) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 21 条 · 分句条件义务](条文补录601.lean#L313) · [第 22 条 · 决定审批主体](条文补录2201.lean#L90) · [第 23 条 · 组织与个人的义务适用及履行](条文补录25401.lean#L31) · [第 24 条 · 办理管理主体](条文补录2201.lean#L103) · [第 25 条 · 罚款上限](条文补录101.lean#L205) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 27 条 · 期限余量](数值规则.lean#L198) · [第 28 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 29 条 · 义务](行为规范001.lean#L348) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 31 条 · 何时开始施行](条文补录14201.lean#L211) |
| [福州市大气污染防治办法](原文/福州市大气污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L328) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 7 条 · 并列四项任务](条文补录1101.lean#L182) · [第 8 条 · 并列两项任务](条文补录1101.lean#L195) · [第 9 条 · 主体权利行使](条文补录901.lean#L246) · [第 10 条 · 依规办理核对](条文补录3801.lean#L138) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 12 条 · 层级履行核对](条文补录4701.lean#L148) · [第 13 条 · 义务](行为规范001.lean#L458) · [第 14 条 · 普遍禁止](条文补录701.lean#L131) · [第 15 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 16 条 · 加强工作](条文补录1701.lean#L90) · [第 17 条 · 义务](行为规范001.lean#L462) · [第 18 条 · 义务](行为规范001.lean#L466) · [第 19 条 · 义务](行为规范001.lean#L470) · [第 20 条 · 鼓励事项](条文补录1501.lean#L96) · [第 21 条 · 义务](行为规范001.lean#L474) · [第 22 条 · 义务](行为规范001.lean#L478) · [第 23 条 · 清单义务适用](条文补录2001.lean#L27) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 25 条 · 层级履行核对](条文补录4701.lean#L163) · [第 26 条 · 同一记录可选事项核对](条文补录6701.lean#L155) · [第 27 条 · 周期办理](条文补录1201.lean#L195) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 30 条 · 分句条件义务](条文补录601.lean#L534) · [第 31 条 · 前件和对应事项之同时办理](条文补录19501.lean#L116) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 33 条 · 法律法规转致](条文补录1001.lean#L403) · [第 34 条 · 罚款区间](数值规则.lean#L278) · [第 35 条 · 罚款区间](条文补录001.lean#L1054) · [第 36 条 · 责令事项核对](条文补录2601.lean#L40) · [第 37 条 · 责令事项核对](条文补录2601.lean#L54) · [第 38 条 · 罚款区间](条文补录001.lean#L1067) · [第 39 条 · 罚款区间](条文补录001.lean#L1081) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 41 条 · 何时开始施行](条文补录14201.lean#L310) |
| [福州市市容和环境卫生管理办法](原文/福州市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 直接负责事项](条文补录801.lean#L161) · [第 4 条 · 并列义务](条文补录401.lean#L470) · [第 5 条 · 义务](行为规范001.lean#L539) · [第 6 条 · 义务](行为规范001.lean#L543) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 11 条 · 义务](行为规范001.lean#L547) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 14 条 · 条件义务](条文补录401.lean#L483) · [第 15 条 · 条件义务](条文补录401.lean#L496) · [第 16 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 17 条 · 日数余量](条文补录001.lean#L1107) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 20 条 · 组织实施主体](条文补录2201.lean#L220) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 22 条 · 义务和禁令分句分别核对](条文补录10301.lean#L76) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 24 条 · 释义及其明列示例核对](条文补录9201.lean#L71) · [第 25 条 · 义务](行为规范001.lean#L551) · [第 26 条 · 办理事项与权限核对](条文补录9801.lean#L156) · [第 27 条 · 义务](行为规范001.lean#L555) · [第 28 条 · 明示办理主体与职责范围](条文补录27201.lean#L9) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 30 条 · 法律法规转致](条文补录1001.lean#L442) · [第 31 条 · 罚款区间](数值规则.lean#L305) · [第 32 条 · 罚款区间](条文补录001.lean#L1126) · [第 33 条 · 罚款区间](条文补录001.lean#L1144) · [第 34 条 · 罚款区间](条文补录001.lean#L1169) · [第 35 条 · 任一情形](条文补录001.lean#L1187) · [第 36 条 · 罚款区间](条文补录001.lean#L1202) · [第 37 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 38 条 · 条件许可行为](条文补录901.lean#L259) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 41 条 · 何时开始施行](条文补录14201.lean#L338) |
| [福州市广播电视设施建设与管理若干规定](原文/福州市广播电视设施建设与管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L360) · [第 3 条 · 职责分工事项](条文补录801.lean#L176) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 义务](行为规范001.lean#L562) · [第 6 条 · 义务](行为规范001.lean#L566) · [第 7 条 · 分句条件义务](条文补录601.lean#L547) · [第 8 条 · 办理管理主体](条文补录2201.lean#L233) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 11 条 · 阶段义务](条文补录501.lean#L197) · [第 12 条 · 禁止行为](条文补录001.lean#L1215) · [第 13 条 · 按时办理](条文补录1201.lean#L208) · [第 14 条 · 日数余量](条文补录001.lean#L1234) · [第 15 条 · 义务](行为规范001.lean#L570) · [第 16 条 · 完整引文语境下的行使权利](条文补录17801.lean#L29) · [第 17 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 18 条 · 罚款区间](条文补录001.lean#L1249) · [第 19 条 · 罚款区间](数值规则.lean#L318) · [第 20 条 · 罚款上限](条文补录101.lean#L277) · [第 21 条 · 罚款区间](条文补录001.lean#L1263) · [第 22 条 · 条件许可行为](条文补录901.lean#L272) · [第 23 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 25 条 · 何时开始施行](条文补录14201.lean#L352) |
| [福州市建筑垃圾管理规定](原文/福州市建筑垃圾管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 直接负责事项](条文补录801.lean#L191) · [第 4 条 · 条件义务](条文补录401.lean#L509) · [第 5 条 · 分项义务](条文补录301.lean#L377) · [第 6 条 · 期限余量](数值规则.lean#L332) · [第 7 条 · 分句条件义务](条文补录601.lean#L560) · [第 8 条 · 并列义务](条文补录401.lean#L522) · [第 9 条 · 义务](行为规范001.lean#L577) · [第 10 条 · 任一情形](条文补录001.lean#L1277) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 13 条 · 义务](行为规范001.lean#L581) · [第 14 条 · 普遍禁止](条文补录701.lean#L144) · [第 15 条 · 分项义务](条文补录301.lean#L400) · [第 16 条 · 阶段义务](条文补录501.lean#L210) · [第 17 条 · 鼓励事项](条文补录1501.lean#L110) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 19 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 20 条 · 公示公开要求](条文补录2401.lean#L102) · [第 21 条 · 责任转致核对](条文补录3301.lean#L26) · [第 22 条 · 罚款区间](条文补录001.lean#L1293) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 24 条 · 任一情形](条文补录001.lean#L1306) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 28 条 · 何时开始施行](条文补录14201.lean#L366) |
| [福州市户外广告设置管理办法](原文/福州市户外广告设置管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 4 条 · 并列原则核对](条文补录1401.lean#L130) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 义务](行为规范001.lean#L615) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [第 8 条 · 义务](行为规范001.lean#L619) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 明确事项核对](条文补录3001.lean#L90) · [第 12 条 · 义务](行为规范001.lean#L623) · [第 13 条 · 并列行为核对](条文补录2301.lean#L138) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 15 条 · 任一情形](条文补录001.lean#L1337) · [第 16 条 · 制定编制主体](条文补录2201.lean#L259) · [第 17 条 · 日数余量](条文补录001.lean#L1357) · [第 18 条 · 条件许可行为](条文补录901.lean#L285) · [第 19 条 · 清单义务适用](条文补录2001.lean#L55) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 21 条 · 清单义务适用](条文补录2001.lean#L69) · [第 22 条 · 日数余量](条文补录001.lean#L1371) · [第 23 条 · 日数余量](条文补录001.lean#L1384) · [第 24 条 · 规定要求核对](条文补录1401.lean#L143) · [第 25 条 · 日数余量](条文补录001.lean#L1398) · [第 26 条 · 分项义务](条文补录301.lean#L464) · [第 27 条 · 数量上限](条文补录101.lean#L289) · [第 28 条 · 禁止事项正反记录核对](条文补录9701.lean#L152) · [第 29 条 · 机构定位的正向归入](条文补录21201.lean#L56) · [第 30 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L75) · [第 31 条 · 及时办理](条文补录1201.lean#L221) · [第 32 条 · 立即办理](条文补录1201.lean#L234) · [第 33 条 · 期限余量](数值规则.lean#L359) · [第 34 条 · 义务](行为规范001.lean#L627) · [第 35 条 · 义务](行为规范001.lean#L631) · [第 36 条 · 罚款区间](条文补录001.lean#L1412) · [第 37 条 · 罚款区间](条文补录001.lean#L1425) · [第 38 条 · 罚款区间](条文补录001.lean#L1438) · [第 39 条 · 罚款区间](条文补录001.lean#L1451) · [第 40 条 · 罚款区间](条文补录001.lean#L1465) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 42 条 · 分项释义同一对象核对](条文补录9201.lean#L101) · [第 43 条 · 制定编制主体](条文补录2201.lean#L272) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L221) · [第 45 条 · 何时开始施行](条文补录001.lean#L1478) |
| [福州市摩崖石刻保护规定](原文/福州市摩崖石刻保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 4 条 · 原则适用核对](条文补录3801.lean#L180) · [第 5 条 · 制定文件](条文补录1601.lean#L207) · [第 6 条 · 职责分工事项](条文补录801.lean#L236) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 8 条 · 并列两项任务](条文补录1101.lean#L234) · [第 9 条 · 主体许可行为](条文补录901.lean#L298) · [第 10 条 · 义务](行为规范001.lean#L638) · [第 11 条 · 义务](行为规范001.lean#L642) · [第 12 条 · 并列义务](条文补录401.lean#L548) · [第 13 条 · 经准许或通过后的事项时序](条文补录11201.lean#L102) · [第 14 条 · 可选办理方式](条文补录3101.lean#L250) · [第 15 条 · 首项核对明列职责](条文补录17501.lean#L33) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 17 条 · 及时办理](条文补录1201.lean#L247) · [第 18 条 · 前件合读与禁止行为](条文补录15301.lean#L173) · [第 19 条 · 协调关系核对](条文补录2701.lean#L155) · [第 20 条 · 组织开展职责核对](条文补录2801.lean#L156) · [第 21 条 · 普遍禁止](条文补录701.lean#L183) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 24 条 · 及时办理](条文补录1201.lean#L260) · [第 25 条 · 条件禁止](条文补录401.lean#L561) · [第 26 条 · 义务](行为规范001.lean#L646) · [第 27 条 · 鼓励事项](条文补录1501.lean#L138) · [第 28 条 · 法律法规转致](条文补录1001.lean#L520) · [第 29 条 · 罚款区间](数值规则.lean#L372) · [第 30 条 · 罚款区间](条文补录001.lean#L1491) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L191) · [第 33 条 · 何时开始施行](条文补录001.lean#L1508) |
| [福州市殡葬管理办法](原文/福州市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 3 条 · 义务](行为规范001.lean#L72) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 5 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 8 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 9 条 · 规定要求核对](条文补录1401.lean#L156) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 14 条 · 必经手续要求](条文补录3501.lean#L41) · [第 15 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 16 条 · 并列行为核对](条文补录2301.lean#L152) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 18 条 · 普遍禁止](条文补录701.lean#L209) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 20 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 21 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 22 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 23 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L83) · [第 24 条 · 主体许可行为](条文补录901.lean#L311) · [第 25 条 · 何时开始施行](条文补录14201.lean#L394) |
| [福州市气象灾害防御重点单位管理办法](原文/福州市气象灾害防御重点单位管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2) | 19 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L498) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 6 条 · 会同办理](条文补录1201.lean#L273) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L660) · [第 9 条 · 并列义务](条文补录401.lean#L613) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 11 条 · 清单义务适用](条文补录2001.lean#L83) · [第 12 条 · 并列义务](条文补录401.lean#L626) · [第 13 条 · 事后履责分支核对](条文补录3701.lean#L138) · [第 14 条 · 会同职责核对](条文补录2801.lean#L169) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 16 条 · 法律法规转致](条文补录1001.lean#L572) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L598) · [19](施行日期.lean#L1) |
| [福州市水工程管理条例](原文/福州市水工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69) | 37 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 6 条 · 经准许或通过后的事项时序](条文补录11201.lean#L120) · [第 7 条 · 并列行为核对](条文补录2301.lean#L166) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 10 条 · 条件禁止](条文补录401.lean#L639) · [第 11 条 · 数量下限](条文补录101.lean#L300) · [第 12 条 · 办理管理主体](条文补录2201.lean#L285) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 16 条 · 办理管理主体](条文补录2201.lean#L298) · [第 17 条 · 普遍禁止](条文补录701.lean#L235) · [第 18 条 · 分句条件义务](条文补录601.lean#L599) · [第 19 条 · 禁止行为](条文补录001.lean#L1563) · [第 20 条 · 周期办理](条文补录1201.lean#L286) · [第 21 条 · 层级职责核对](条文补录4701.lean#L178) · [第 22 条 · 未办手续禁止分支](条文补录3501.lean#L69) · [第 23 条 · 事前手续条件分支](条文补录3501.lean#L83) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 25 条 · 禁止](行为规范001.lean#L667) · [第 26 条 · 责任转致核对](条文补录3301.lean#L40) · [第 27 条 · 罚款区间](条文补录001.lean#L1585) · [第 28 条 · 倍数罚款](条文补录101.lean#L311) · [第 29 条 · 罚款区间](条文补录001.lean#L1598) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 31 条 · 罚款上限](条文补录101.lean#L325) · [第 32 条 · 罚款区间](数值规则.lean#L399) · [第 33 条 · 罚款区间](条文补录001.lean#L1611) · [第 34 条 · 罚款区间](条文补录001.lean#L1624) · [第 35 条 · 罚款区间](条文补录001.lean#L1637) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 37 条 · 何时开始施行](条文补录14201.lean#L411) |
| [福州市河道防洪岸线管理若干规定](原文/福州市河道防洪岸线管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 5 条 · 义务](行为规范001.lean#L674) · [第 6 条 · 规划方案核对](条文补录1401.lean#L169) · [第 7 条 · 办理管理主体](条文补录2201.lean#L311) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 9 条 · 向字限定与同案行为核对](条文补录8101.lean#L116) · [第 10 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [第 11 条 · 并列义务](条文补录401.lean#L652) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 13 条 · 义务](行为规范001.lean#L678) · [第 14 条 · 禁止行为](条文补录001.lean#L1650) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 16 条 · 罚款区间](数值规则.lean#L412) · [第 17 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L29) · [第 18 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L45) · [第 19 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L47) · [第 20 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L65) · [第 21 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L83) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 23 条 · 司法机关追究分支](条文补录1001.lean#L637) · [第 24 条 · 条件许可行为](条文补录901.lean#L324) · [第 25 条 · 何时开始施行](条文补录14201.lean#L425) |
| [福州市海上交通安全管理条例](原文/福州市海上交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 原则适用核对](条文补录3801.lean#L194) · [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [第 5 条 · 义务](行为规范001.lean#L700) · [第 6 条 · 义务](行为规范001.lean#L704) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 8 条 · 阶段义务](条文补录501.lean#L249) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 10 条 · 分句条件义务](条文补录601.lean#L625) · [第 11 条 · 分项义务](条文补录301.lean#L552) · [第 12 条 · 分项禁止](条文补录301.lean#L571) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L152) · [第 14 条 · 并列行为核对](条文补录2301.lean#L180) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 17 条 · 义务](行为规范001.lean#L708) · [第 18 条 · 数量上限](条文补录101.lean#L336) · [第 19 条 · 阶段义务](条文补录501.lean#L262) · [第 20 条 · 条件义务](条文补录401.lean#L691) · [第 21 条 · 阶段义务](条文补录501.lean#L275) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 25 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 27 条 · 义务](行为规范001.lean#L712) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 30 条 · 限定方式与履行义务](条文补录13801.lean#L147) · [第 31 条 · 编制文件](条文补录1601.lean#L285) · [第 32 条 · 立即办理](条文补录1201.lean#L312) · [第 33 条 · 并列时效核对](条文补录2301.lean#L194) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 36 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 37 条 · 阶段义务](条文补录501.lean#L288) · [第 38 条 · 义务](行为规范001.lean#L716) · [第 39 条 · 规划方案核对](条文补录1401.lean#L182) · [第 40 条 · 阶段义务](条文补录501.lean#L301) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 42 条 · 及时办理](条文补录1201.lean#L325) · [第 43 条 · 义务](行为规范001.lean#L720) · [第 44 条 · 义务](行为规范001.lean#L724) · [第 45 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 46 条 · 及时办理](条文补录1201.lean#L338) · [第 47 条 · 法律法规转致](条文补录1001.lean#L676) · [第 48 条 · 罚款区间](条文补录001.lean#L1741) · [第 49 条 · 罚款区间](条文补录001.lean#L1757) · [第 50 条 · 罚款区间](数值规则.lean#L439) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 52 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 53 条 · 分项释义同一对象核对](条文补录9201.lean#L131) · [第 54 条 · 何时开始施行](条文补录001.lean#L1770) |
| [福州市燃气管理办法](原文/福州市燃气管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L208) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 6 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 7 条 · 分句条件义务](条文补录601.lean#L716) · [第 8 条 · 前件和对应事项之同时办理](条文补录19501.lean#L188) · [第 9 条 · 标准规范核对](条文补录1401.lean#L208) · [第 10 条 · 全部条件](条文补录001.lean#L1974) · [第 11 条 · 条件禁止](条文补录401.lean#L743) · [第 12 条 · 分句条件禁止](条文补录601.lean#L729) · [第 13 条 · 提前量](条文补录101.lean#L392) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L233) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 18 条 · 禁止事项正反记录核对](条文补录9701.lean#L212) · [第 19 条 · 标准规范核对](条文补录1401.lean#L221) · [第 20 条 · 提前量](条文补录101.lean#L404) · [第 21 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 22 条 · 义务](行为规范001.lean#L768) · [第 23 条 · 义务](行为规范001.lean#L772) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L138) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 28 条 · 分句条件禁止](条文补录601.lean#L742) · [第 29 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 30 条 · 分项义务](条文补录301.lean#L645) · [第 31 条 · 办理管理主体](条文补录2201.lean#L337) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 34 条 · 完整前件与指定办理分支](条文补录14802.lean#L28) · [第 35 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 36 条 · 任一情形](条文补录001.lean#L1993) · [第 37 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 40 条 · 条件许可行为](条文补录901.lean#L350) · [第 41 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 42 条 · 办理管理主体](条文补录2201.lean#L350) · [第 43 条 · 何时开始施行](条文补录14201.lean#L456) |
| [福州市物业管理若干规定](原文/福州市物业管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L249) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L665) · [第 5 条 · 职责分工事项](条文补录801.lean#L371) · [第 6 条 · 分项义务](条文补录301.lean#L684) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 8 条 · 按项核对权利行使](条文补录9301.lean#L250) · [第 9 条 · 清单义务适用](条文补录2001.lean#L97) · [第 10 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 11 条 · 办理程度核对](条文补录2501.lean#L117) · [第 12 条 · 日数余量](条文补录001.lean#L2013) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 14 条 · 逐年办理](条文补录1201.lean#L390) · [第 15 条 · 并列行为核对](条文补录2301.lean#L236) · [第 16 条 · 期限余量](数值规则.lean#L491) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L317) · [第 18 条 · 办理程度核对](条文补录2501.lean#L130) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 20 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 21 条 · 日数余量](条文补录001.lean#L2028) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 24 条 · 并列义务](条文补录401.lean#L756) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 26 条 · 义务](行为规范001.lean#L779) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 28 条 · 可选组织及规划](条文补录3101.lean#L264) · [第 29 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 30 条 · 条件义务](条文补录401.lean#L769) · [第 31 条 · 职责分工事项](条文补录801.lean#L386) · [第 32 条 · 并列分句核对禁止与禁止](条文补录16501.lean#L12) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 35 条 · 条件下的义务与禁止](条文补录601.lean#L755) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L278) · [第 37 条 · 阶段义务](条文补录501.lean#L314) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 39 条 · 义务](行为规范001.lean#L783) · [第 40 条 · 条件义务](条文补录401.lean#L782) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L2047) · [第 43 条 · 罚款区间](条文补录001.lean#L2060) · [第 44 条 · 罚款区间](条文补录001.lean#L2073) · [第 45 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 47 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 48 条 · 何时开始施行](条文补录14201.lean#L473) |
| [福州市私营企业权益保护条例](原文/福州市私营企业权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L146) · [第 3 条 · 义务](行为规范001.lean#L837) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 6 条 · 单独分句中的选择办理](条文补录16401.lean#L65) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 8 条 · 普遍禁止](条文补录701.lean#L313) · [第 9 条 · 禁止](行为规范001.lean#L841) · [第 10 条 · 权利行使正反记录核对](条文补录9701.lean#L252) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L292) · [第 13 条 · 条件许可行为](条文补录901.lean#L415) · [第 14 条 · 可选办理依据核对](条文补录6301.lean#L74) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 16 条 · 主体许可行为](条文补录901.lean#L428) · [第 17 条 · 并列义务](条文补录401.lean#L821) · [第 18 条 · 主体许可行为](条文补录901.lean#L441) · [第 19 条 · 组织实施主体](条文补录2201.lean#L363) · [第 20 条 · 前件合读与选择办理](条文补录15301.lean#L335) · [第 21 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 23 条 · 按项核对明列禁止](条文补录9301.lean#L267) · [第 24 条 · 按项核对明列禁止](条文补录9301.lean#L284) · [第 25 条 · 期限余量](数值规则.lean#L518) · [第 26 条 · 并列两项任务](条文补录1101.lean#L364) · [第 27 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L113) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 29 条 · 条件许可行为](条文补录901.lean#L454) · [第 30 条 · 何时开始施行](条文补录14201.lean#L532) |
| [福州市科学技术进步若干规定](原文/福州市科学技术进步若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L784) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 4 条 · 直接负责事项](条文补录801.lean#L446) · [第 5 条 · 并列四项任务](条文补录1101.lean#L377) · [第 6 条 · 加强工作](条文补录1701.lean#L155) · [第 7 条 · 并列四项任务](条文补录1101.lean#L390) · [第 8 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L33) · [第 9 条 · 鼓励事项](条文补录1501.lean#L264) · [第 10 条 · 鼓励事项](条文补录1501.lean#L278) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L182) · [第 14 条 · 鼓励事项](条文补录1501.lean#L292) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L350) · [第 16 条 · 事项及完整规范内容核对·选择办理](条文补录15201.lean#L11) · [第 17 条 · 支持事项](条文补录1501.lean#L306) · [第 18 条 · 鼓励和支持措施的记录](条文补录21101.lean#L31) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 20 条 · 基金或专项资金的设立记录](条文补录12001.lean#L12) · [第 21 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 22 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L30) · [第 23 条 · 义务](行为规范001.lean#L109) · [第 24 条 · 条件许可行为](条文补录901.lean#L467) · [第 25 条 · 何时开始施行](条文补录14201.lean#L549) |
| [福州市绿化保护带若干规定](原文/福州市绿化保护带若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 办理管理主体](条文补录2201.lean#L376) · [第 7 条 · 行动优先性核对](条文补录2501.lean#L195) · [第 8 条 · 办理程度核对](条文补录2501.lean#L208) · [第 9 条 · 受保护事项及适用前提](条文补录23201.lean#L29) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 11 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 13 条 · 禁止行为](条文补录001.lean#L2201) · [第 14 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 15 条 · 禁止](行为规范001.lean#L866) · [第 16 条 · 明示途径核对](条文补录2701.lean#L194) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 18 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L130) · [第 19 条 · 依法办理主体核对](条文补录5501.lean#L96) · [第 20 条 · 司法机关追究分支](条文补录1001.lean#L754) · [第 21 条 · 办理管理主体](条文补录2201.lean#L389) · [第 22 条 · 何时开始施行](条文补录14201.lean#L583) |
| [福州市老年教育促进规定](原文/福州市老年教育促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L817) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L339) · [第 5 条 · 职责分工事项](条文补录801.lean#L506) · [第 6 条 · 明示途径核对](条文补录2701.lean#L207) · [第 7 条 · 直接负责事项](条文补录801.lean#L521) · [第 8 条 · 层级履行核对](条文补录4701.lean#L268) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 10 条 · 并列行动分别核对](条文补录6001.lean#L145) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 12 条 · 社会公开](条文补录1201.lean#L416) · [第 13 条 · 义务](行为规范001.lean#L873) · [第 14 条 · 义务](行为规范001.lean#L877) · [第 15 条 · 义务](行为规范001.lean#L881) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L307) · [第 17 条 · 禁止](行为规范001.lean#L885) · [第 18 条 · 政策表述与资格](条文补录1901.lean#L321) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L259) · [第 20 条 · 支持事项](条文补录1501.lean#L320) · [第 21 条 · 并列两项任务](条文补录1101.lean#L403) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 24 条 · 并列义务](条文补录401.lean#L834) · [第 25 条 · 法律法规转致](条文补录1001.lean#L767) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 27 条 · 未满周岁](条文补录101.lean#L452) · [第 28 条 · 何时开始施行](条文补录001.lean#L2221) |
| [福州市脱胎漆器技艺保护规定](原文/福州市脱胎漆器技艺保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L835) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L161) · [第 4 条 · 并列三项任务](条文补录1101.lean#L416) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 7 条 · 义务](行为规范001.lean#L892) · [第 8 条 · 义务](行为规范001.lean#L896) · [第 9 条 · 义务](行为规范001.lean#L900) · [第 10 条 · 义务](行为规范001.lean#L904) · [第 11 条 · 义务](行为规范001.lean#L908) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 13 条 · 义务](行为规范001.lean#L912) · [第 14 条 · 会同职责核对](条文补录2801.lean#L260) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 17 条 · 义务](行为规范001.lean#L916) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 19 条 · 义务](行为规范001.lean#L920) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 22 条 · 按项核对政策支持](条文补录9301.lean#L318) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 25 条 · 何时开始施行](条文补录001.lean#L2234) |
| [福州市软木画技艺保护规定](原文/福州市软木画技艺保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L885) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L191) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 5 条 · 并列三项任务](条文补录1101.lean#L442) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 8 条 · 义务](行为规范001.lean#L961) · [第 9 条 · 义务](行为规范001.lean#L965) · [第 10 条 · 义务](行为规范001.lean#L969) · [第 11 条 · 义务](行为规范001.lean#L973) · [第 12 条 · 义务](行为规范001.lean#L977) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 14 条 · 义务](行为规范001.lean#L981) · [第 15 条 · 义务](行为规范001.lean#L985) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 18 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 21 条 · 按项核对政策支持](条文补录9301.lean#L352) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 25 条 · 何时开始施行](条文补录001.lean#L2371) |
| [福州市闽剧保护规定](原文/福州市闽剧保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录301.lean#L901) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 4 条 · 并重原则与两端核对](条文补录7701.lean#L41) · [第 5 条 · 并列三项任务](条文补录1101.lean#L455) · [第 6 条 · 直接负责事项](条文补录801.lean#L566) · [第 7 条 · 层级履行核对](条文补录4701.lean#L298) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L283) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 14 条 · 并列三项任务](条文补录1101.lean#L468) · [第 15 条 · 义务](行为规范001.lean#L992) · [第 16 条 · 层级履行核对](条文补录4701.lean#L313) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 18 条 · 并列三项任务](条文补录1101.lean#L481) · [第 19 条 · 层级履行核对](条文补录4701.lean#L328) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 22 条 · 可选参照与事项核对](条文补录8501.lean#L263) · [第 23 条 · 何时开始施行](条文补录001.lean#L2384) |
| [福州市闽菜技艺文化保护规定](原文/福州市闽菜技艺文化保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 5 条 · 义务](行为规范001.lean#L999) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L1003) · [第 8 条 · 会同办理](条文补录1201.lean#L442) · [第 9 条 · 义务](行为规范001.lean#L1007) · [第 10 条 · 并列公开核对](条文补录2301.lean#L278) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 12 条 · 可选行为记录](条文补录9901.lean#L164) · [第 13 条 · 清单义务适用](条文补录2001.lean#L125) · [第 14 条 · 制定编制主体](条文补录2201.lean#L454) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 19 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 20 条 · 任一情形](条文补录001.lean#L2397) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 22 条 · 何时开始施行](条文补录001.lean#L2413) |
| [福州市非物质文化遗产保护规定](原文/福州市非物质文化遗产保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和事项](条文补录301.lean#L933) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L365) · [第 5 条 · 直接负责事项](条文补录801.lean#L611) · [第 6 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 7 条 · 工作措施与目标分列核对](条文补录14811.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 9 条 · 条件义务](条文补录401.lean#L860) · [第 10 条 · 条件义务](条文补录401.lean#L873) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 13 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 14 条 · 明示途径核对](条文补录2701.lean#L259) · [第 15 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L1049) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 18 条 · 条件义务](条文补录401.lean#L886) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L386) · [第 20 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 21 条 · 组织活动](条文补录1701.lean#L168) · [第 22 条 · 层级履行核对](条文补录4701.lean#L343) · [第 23 条 · 罚款区间](数值规则.lean#L613) · [第 24 条 · 依法办理主体核对](条文补录5501.lean#L124) · [第 25 条 · 法律法规转致](条文补录1001.lean#L910) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 27 条 · 何时开始施行](条文补录001.lean#L2455) |
| [福州市预防和查处窃电行为条例](原文/福州市预防和查处窃电行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 5 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L101) · [第 6 条 · 适用语境与行使权利](条文补录13801.lean#L198) · [第 7 条 · 及时办理](条文补录1201.lean#L468) · [第 8 条 · 数量下限](条文补录101.lean#L463) · [第 9 条 · 条件许可行为](条文补录901.lean#L532) · [第 10 条 · 工作日数余量](条文补录001.lean#L2468) · [第 11 条 · 任一情形](条文补录001.lean#L2487) · [第 12 条 · 日数余量](条文补录001.lean#L2503) · [第 13 条 · 期限余量](数值规则.lean#L626) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L403) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L420) · [第 16 条 · 数量上限](条文补录101.lean#L474) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L242) · [第 18 条 · 倍数罚款](条文补录101.lean#L487) · [第 19 条 · 罚款区间](条文补录001.lean#L2522) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 22 条 · 倍数罚款](条文补录101.lean#L501) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 24 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 25 条 · 何时开始施行](条文补录14201.lean#L631) |
| [福州市风景名胜区管理条例](原文/福州市风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L949) · [第 3 条 · 加强工作](条文补录1701.lean#L181) · [第 4 条 · 分项义务](条文补录301.lean#L966) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 6 条 · 分项义务](条文补录301.lean#L988) · [第 7 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 8 条 · 义务](行为规范001.lean#L1056) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 10 条 · 条件义务](条文补录401.lean#L899) · [第 11 条 · 登记备案要求](条文补录2401.lean#L128) · [第 12 条 · 义务](行为规范001.lean#L1060) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 15 条 · 及时办理](条文补录1201.lean#L481) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 17 条 · 依规办理核对](条文补录3801.lean#L264) · [第 18 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 19 条 · 鼓励事项](条文补录1501.lean#L376) · [第 20 条 · 义务](行为规范001.lean#L1064) · [第 21 条 · 义务](行为规范001.lean#L1068) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 23 条 · 普遍禁止](条文补录701.lean#L378) · [第 24 条 · 义务](行为规范001.lean#L1072) · [第 25 条 · 义务](行为规范001.lean#L1076) · [第 26 条 · 义务](行为规范001.lean#L1080) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 28 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 29 条 · 分项禁止](条文补录301.lean#L1011) · [第 30 条 · 标准规范核对](条文补录1401.lean#L299) · [第 31 条 · 罚款区间](条文补录001.lean#L2535) · [第 32 条 · 罚款区间](条文补录001.lean#L2548) · [第 33 条 · 罚款区间](数值规则.lean#L643) · [第 34 条 · 罚款区间](条文补录001.lean#L2561) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 36 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L137) · [第 37 条 · 何时开始施行](条文补录14201.lean#L645) |
| [关于在中国(福建)自由贸易试验区福州片区暂时调整实施本市有关地方性法规规定的决定](原文/关于在中国%28福建%29自由贸易试验区福州片区暂时调整实施本市有关地方性法规规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807af714989) | 待核 | [原文第 35 行](原文/关于在中国%28福建%29自由贸易试验区福州片区暂时调整实施本市有关地方性法规规定的决定.md?plain=1#L35) · [节选 · 自公布之日起算](条文节选.lean#L8) |
| [福州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/福州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601840df77a447486) | 待核 | [原文第 29 行](原文/福州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md?plain=1#L29) · [节选 · 闽江流域协同保护的四项措施](条文节选.lean#L28) |
| [福州市关于集会游行示威的若干规定](原文/福州市关于集会游行示威的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128109c7d50fe) | 待核 | [原文第 78 行](原文/福州市关于集会游行示威的若干规定.md?plain=1#L78) · [节选 · 自公布之日起算](条文节选.lean#L52) |
| [福州市城市道路建设与管理办法](原文/福州市城市道路建设与管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff28964063) | 待核 | [原文第 44 行](原文/福州市城市道路建设与管理办法.md?plain=1#L44) · [节选 · 适用范围](条文节选.lean#L72) |
| [福州市气象探测环境和设施保护规定](原文/福州市气象探测环境和设施保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128675a942619) | 待核 | [原文第 27 行](原文/福州市气象探测环境和设施保护规定.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L92) |
| [福州市河道采砂管理办法](原文/福州市河道采砂管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128640ca62303) | 待核 | [原文第 30 行](原文/福州市河道采砂管理办法.md?plain=1#L30) · [节选 · 适用范围](条文节选.lean#L112) |
| [福州市法律援助条例](原文/福州市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe385b3f58) | 待核 | [原文第 44 行](原文/福州市法律援助条例.md?plain=1#L44) · [节选 · 适用范围](条文节选.lean#L132) |
| [福州市茉莉花茶保护规定](原文/福州市茉莉花茶保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803125144b7) | 待核 | [原文第 29 行](原文/福州市茉莉花茶保护规定.md?plain=1#L29) · [节选 · 适用范围](条文节选.lean#L152) |
| [福州市荣誉市民称号授予条例](原文/福州市荣誉市民称号授予条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280272b2440c) | 待核 | [原文第 59 行](原文/福州市荣誉市民称号授予条例.md?plain=1#L59) · [节选 · 行为要求](条文节选.lean#L172) |
| [福州市行政服务条例](原文/福州市行政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f30aa4f90) | 待核 | [原文第 115 行](原文/福州市行政服务条例.md?plain=1#L115) · [节选 · 行为要求](条文节选.lean#L197) |
| [福州市闽江河口湿地自然保护区管理办法](原文/福州市闽江河口湿地自然保护区管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018529f59d0801a7) | 待核 | [原文第 116 行](原文/福州市闽江河口湿地自然保护区管理办法.md?plain=1#L116) · [节选 · 行为要求](条文节选.lean#L222) |
