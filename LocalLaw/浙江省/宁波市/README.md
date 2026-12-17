# 宁波市地方性法规

[返回浙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 104 件**　共归档 104 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 4,128 / 4,128 个可计条号，其中 4,026 条涉及具体规则，另有 102 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宁波东钱湖旅游度假区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6)

索引公布日 2008-12-12。

> 第十四条　除规划确定的工业区块外，度假区内不得新建、扩建工业项目。

[第 14 条 · 度假区内工业项目 · 查看 Lean 形式化](宁波东钱湖旅游度假区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 度假区内工业项目。度假区内位于规划确定工业区块以外的新建、扩建工业项目属于本条禁止范围 -/
inductive IndustrialProjectWork where
  | newConstruction | expansion | other
  deriving DecidableEq

def industrialProjectProhibited (inResort inPlannedIndustrialBlock : Bool)
    (work : IndustrialProjectWork) : Prop :=
  inResort = true ∧ inPlannedIndustrialBlock = false ∧
    (work = .newConstruction ∨ work = .expansion)

theorem plannedBlockExcludesArticle14Ban (work : IndustrialProjectWork) :
    ¬ industrialProjectProhibited true true work := by
  intro h
  cases h.2.1

example : industrialProjectProhibited true false .expansion := by
  unfold industrialProjectProhibited
  decide

example : ¬ industrialProjectProhibited true true .newConstruction := by
  unfold industrialProjectProhibited
  decide

example : ¬ industrialProjectProhibited false false .newConstruction := by
  unfold industrialProjectProhibited
  decide
```

</details>

> 第十七条　度假区应当建设和改造排水设施，将污水管道全部接入城市污水集中处理设施。
> 度假区内禁止向东钱湖饮用水水源保护区内排放污水，已经设置的排污口，限期拆除。

[第 17 条 · 第二款禁止排放污水 · 查看 Lean 形式化](宁波东钱湖旅游度假区条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款禁止排放污水。在度假区内向东钱湖饮用水水源保护区排放污水属于本款禁止范围 -/
def sewageDischargeProhibited (inResort intoDrinkingWaterProtectionArea isSewage : Bool) : Prop :=
  inResort = true ∧ intoDrinkingWaterProtectionArea = true ∧ isSewage = true

theorem outsideProtectedAreaExcludesDischargeBan (inResort : Bool) :
    ¬ sewageDischargeProhibited inResort false true := by
  intro h
  cases h.2.1

example : sewageDischargeProhibited true true true := by
  unfold sewageDischargeProhibited
  decide

example : ¬ sewageDischargeProhibited true false true := by
  unfold sewageDischargeProhibited
  decide
```

</details>

### [宁波保税区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5)

索引公布日 2006-04-06。

> 第十二条　在保税区设立公司，可以依法分期缴付注册资本。
> 投资人可以用货币出资，也可以用实物、知识产权、土地使用权等可以用货币估价并可以依法转让的非货币财产作价出资，但法律、行政法规规定不得作为出资的财产除外。对作为出资的非货币财产，应当依法评估作价，核实财产。涉及国有资产的，按照国家有关规定办理。

[第 12 条 · 第二款非货币出资资格 · 查看 Lean 形式化](宁波保税区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款非货币出资资格。非货币财产须可货币估价且可依法转让，并受法律、行政法规规定的禁止性例外限制 -/
def nonMonetaryContributionEligible (valuable transferable legallyBarred : Bool) : Bool :=
  valuable && transferable && !legallyBarred

theorem statutoryBarOverridesContributionEligibility :
    nonMonetaryContributionEligible true true true = false := by decide

example : nonMonetaryContributionEligible true true false = true := by decide
example : nonMonetaryContributionEligible true false false = false := by decide
```

</details>

> 第十六条　有关行政管理部门依法需要对保税区内的企业实施行政执法检查的，除依照规定需要保密等特殊情况外，应当预先告知保税区管委会，保税区管委会应当予以配合。

[第 16 条 · 行政执法检查预先告知 · 查看 Lean 形式化](宁波保税区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法检查预先告知。依法需要检查区内企业时应预先告知保税区管委会，依照规定需要保密等特殊情形除外 -/
def advanceNoticeRequired (lawfulNeed withinZone statutoryException : Bool) : Bool :=
  lawfulNeed && withinZone && !statutoryException

theorem lawfulZoneInspectionNotice (statutoryException : Bool) :
    advanceNoticeRequired true true statutoryException = !statutoryException := by
  rfl

example : advanceNoticeRequired true true false = true := by decide
example : advanceNoticeRequired true true true = false := by decide
example : advanceNoticeRequired true false false = false := by decide
```

</details>

### [宁波国家高新技术产业开发区条例](https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8)

国家库快照版本 2c90e5b9692e82530169c23dc8d86bc8。

> 第七条　市场监督管理、税务、公安、海关、出入境检验检疫、质量技术监督等行政管理部门可以根据需要在高新区设立派出机构或者派出工作人员。

[第 7 条 · 行政部门派出机构或人员的权限 · 查看 Lean 形式化](宁波国家高新技术产业开发区条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政部门派出机构或人员的权限。所列行政管理部门可根据需要在高新区设立派出机构或派出工作人员 -/
def dispatchToDevelopmentZonePermitted (coveredAdministrativeDepartment demonstratedNeed inHighTechZone branchOffice dispatchedStaff : Bool) : Bool :=
  coveredAdministrativeDepartment && demonstratedNeed && inHighTechZone && (branchOffice || dispatchedStaff)

theorem dispatchToDevelopmentZonePermittedBoundary :
    dispatchToDevelopmentZonePermitted true true true true true = true ∧ dispatchToDevelopmentZonePermitted true true false true true = false := by decide

example : dispatchToDevelopmentZonePermitted true true true true true = true := by decide
example : dispatchToDevelopmentZonePermitted true true false true true = false := by decide
```

</details>

> 第九条　组织和个人可以依法在高新区投资、兴办企业。
> 在高新区设立企业，凡具备设立条件的，市场监督管理部门应当依法核准登记。除法律、法规规定限制经营的项目外，对高科技企业的经营范围不作限制。

[第 9 条 · 第九条第二款高科技企业经营范围 · 查看 Lean 形式化](宁波国家高新技术产业开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条第二款高科技企业经营范围。对高科技企业经营范围原则上不设限制，法律、法规限制经营的项目除外 -/
def unrestrictedProjectUnderArticle9 (highTech restrictedByLaw restrictedByRegulation : Bool) :
    Bool :=
  highTech && !(restrictedByLaw || restrictedByRegulation)

theorem statutoryRestrictionPrecludesUnrestrictedScope
    (highTech restrictedByLaw restrictedByRegulation : Bool)
    (h : (restrictedByLaw || restrictedByRegulation) = true) :
    unrestrictedProjectUnderArticle9 highTech restrictedByLaw restrictedByRegulation = false := by
  simp [unrestrictedProjectUnderArticle9, h]

example : unrestrictedProjectUnderArticle9 true false false = true := by decide
example : unrestrictedProjectUnderArticle9 true false true = false := by decide
```

</details>

> 第二十二条　高新区内原以协议方式取得的土地使用权及其地上建筑物，在土地使用权出让合同中有明确限定转让条件的，不得擅自转让。
> 前款规定的土地使用权依法转让的，高新区管理委员会根据国家有关规定享有优先购买权。

[第 22 条 · 第二十二条两款的转让限制及优先购买权 · 查看 Lean 形式化](宁波国家高新技术产业开发区条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条两款的转让限制及优先购买权。高新区内原以协议取得且合同明确限定转让条件的土地使用权及其地上建筑物不得擅自转让。该范围的土地使用权依法转让时，管委会依国家规定享有优先购买权 -/
def inRestrictedTransferScope (inZone acquiredByAgreement contractLimitsTransfer : Bool) :
    Bool :=
  inZone && acquiredByAgreement && contractLimitsTransfer

def unauthorizedTransferProhibited (inZone acquiredByAgreement contractLimitsTransfer
    unauthorized : Bool) : Bool :=
  inRestrictedTransferScope inZone acquiredByAgreement contractLimitsTransfer && unauthorized

def committeePurchasePriority (inZone acquiredByAgreement contractLimitsTransfer
    lawfulTransfer nationalRulesAllow : Bool) : Bool :=
  inRestrictedTransferScope inZone acquiredByAgreement contractLimitsTransfer &&
    lawfulTransfer && nationalRulesAllow

theorem unlawfulTransferDoesNotTriggerPriority
    (inZone acquiredByAgreement contractLimitsTransfer nationalRulesAllow : Bool) :
    committeePurchasePriority inZone acquiredByAgreement contractLimitsTransfer
      false nationalRulesAllow = false := by
  simp [committeePurchasePriority]

example : unauthorizedTransferProhibited true true true true = true := by decide
example : unauthorizedTransferProhibited true true false true = false := by decide
example : committeePurchasePriority true true true true true = true := by decide
example : committeePurchasePriority true true true false true = false := by decide
```

</details>

### [宁波大榭开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e)

索引公布日 2013-06-14。

> 第十一条　开发区内不得举办下列企业：
> （一）技术落后或设备陈旧的；
> （二）污染环境又缺乏有效治理措施的；
> （三）中华人民共和国法律、行政法规不允许的。

[第 11 条 · 开发区内禁止举办企业的条件 · 查看 Lean 形式化](宁波大榭开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区内禁止举办企业的条件。技术落后、设备陈旧、污染环境且缺乏有效治理措施、法律或行政法规不允许，任一条件成立即禁止在开发区内举办。 -/
def prohibitedEnterprise (outdatedTechnology agingEquipment pollutes
    effectiveControls prohibitedByNationalLawOrRegulation : Bool) : Bool :=
  outdatedTechnology || agingEquipment || (pollutes && !effectiveControls) ||
    prohibitedByNationalLawOrRegulation

theorem pollutionBranchRequiresLackOfEffectiveControls (effectiveControls : Bool) :
    prohibitedEnterprise false false true effectiveControls false = !effectiveControls := by
  cases effectiveControls <;> decide

example : prohibitedEnterprise false false true false false = true := by decide
example : prohibitedEnterprise false false true true false = false := by decide
example : prohibitedEnterprise false true false true false = true := by decide
```

</details>

> 第二十四条　开发区内的外商投资企业，可以依法以自有财产或以自有外汇作抵押，向银行或其他金融机构申请外汇抵押贷款。

[第 24 条 · 开发区外商投资企业申请外汇抵押贷款 · 查看 Lean 形式化](宁波大榭开发区条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区外商投资企业申请外汇抵押贷款。开发区内的外商投资企业可以依法以自有财产或自有外汇作抵押，向银行或其他金融机构申请贷款。 -/
def mayApplyForForeignCurrencyMortgage (foreignEnterpriseInZone lawfulApplication
    financialInstitution ownedProperty ownedForeignCurrency : Bool) : Bool :=
  foreignEnterpriseInZone && lawfulApplication && financialInstitution &&
    (ownedProperty || ownedForeignCurrency)

theorem eitherOwnedCollateralSufficesForApplication
    (ownedProperty ownedForeignCurrency : Bool)
    (collateral : ownedProperty = true ∨ ownedForeignCurrency = true) :
    mayApplyForForeignCurrencyMortgage true true true ownedProperty ownedForeignCurrency =
      true := by
  rcases collateral with property | currency
  · simp [mayApplyForForeignCurrencyMortgage, property]
  · simp [mayApplyForForeignCurrencyMortgage, currency]

example : mayApplyForForeignCurrencyMortgage true true true true false = true := by decide
example : mayApplyForForeignCurrencyMortgage true true true false true = true := by decide
example : mayApplyForForeignCurrencyMortgage true true true false false = false := by decide
example : mayApplyForForeignCurrencyMortgage true true false true true = false := by decide
```

</details>

### [宁波市专利管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5)

索引公布日 2012-04-09。

> 第十三条　职务发明创造被授予专利权后二年内未实施的，发明人或者设计人在不改变专利权属的前提下，可以与单位约定自行实施。单位转让专利权的，发明人或者设计人在同等条件下有优先获得受让的权利。

[第 13 条 · 职务发明自行实施与优先受让 · 查看 Lean 形式化](宁波市专利管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务发明自行实施与优先受让。获授专利权后二年内未实施且不改变权属时，发明人或设计人可与单位约定自行实施；单位转让时同等条件下享有优先受让权 -/
def mayAgreeOwnPractice (inventorOrDesigner : Bool) (elapsedYears : Nat)
    (unusedFirstTwoYears ownershipUnchanged : Bool) : Bool :=
  inventorOrDesigner && decide (2 ≤ elapsedYears) && unusedFirstTwoYears && ownershipUnchanged

def hasTransferPriority (inventorOrDesigner unitTransfers equalTerms : Bool) : Bool :=
  inventorOrDesigner && unitTransfers && equalTerms

theorem ownershipChangeBlocksAgreedPractice (eligible unused : Bool) (years : Nat) :
    mayAgreeOwnPractice eligible years unused false = false := by
  simp [mayAgreeOwnPractice]

example : mayAgreeOwnPractice true 2 true true = true := rfl
example : mayAgreeOwnPractice true 1 true true = false := rfl
example : hasTransferPriority true true true = true := rfl
example : hasTransferPriority true true false = false := rfl
```

</details>

> 第十四条　发明人或者设计人需要专利申请、咨询服务，但无能力支付专利服务费用的，可以向管理专利工作的部门申请服务援助。经审查，符合规定条件的，由管理专利工作的部门指定的专利服务机构提供服务援助。

[第 14 条 · 专利服务援助的申请和提供 · 查看 Lean 形式化](宁波市专利管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专利服务援助的申请和提供。需要专利申请或咨询服务且无力支付费用的发明人或设计人，可以申请援助；经审查符合条件，由指定机构提供 -/
def mayRequestPatentAid (inventorOrDesigner needsApplicationService
    needsConsultation unableToPay : Bool) : Bool :=
  inventorOrDesigner && (needsApplicationService || needsConsultation) && unableToPay

def designatedProviderMustAssist (requestMade reviewConfirmsEligibility : Bool) : Bool :=
  requestMade && reviewConfirmsEligibility

theorem aidRequiresQualifiedReview (requestMade : Bool) :
    designatedProviderMustAssist requestMade false = false := by
  simp [designatedProviderMustAssist]

example : mayRequestPatentAid true false true true = true := rfl
example : mayRequestPatentAid true true false false = false := rfl
example : designatedProviderMustAssist true true = true := rfl
example : designatedProviderMustAssist true false = false := rfl
```

</details>

### [宁波市中等职业教育条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c)

索引公布日 2010-08-11。

> 第六条　有关部门和企业事业组织应执行国家关于"先培训、后就业"的就业制度，优先录用和聘用专业对口或专业相近的中等职业学校毕业生。

[第 6 条 · 专业对口或相近毕业生的优先录聘 · 查看 Lean 形式化](宁波市中等职业教育条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业对口或相近毕业生的优先录聘。有关部门和企事业组织优先录聘专业对口或专业相近的中等职业学校毕业生 -/
def vocationalGraduateHiringPreference (coveredEmployer vocationalGraduate matchingSpecialty similarSpecialty : Bool) : Bool :=
  coveredEmployer && vocationalGraduate && (matchingSpecialty || similarSpecialty)

theorem vocationalGraduateHiringPreferenceBoundary :
    vocationalGraduateHiringPreference true true true true = true ∧ vocationalGraduateHiringPreference true false true true = false := by decide

example : vocationalGraduateHiringPreference true true true true = true := by decide
example : vocationalGraduateHiringPreference true false true true = false := by decide
```

</details>

> 第二十条　中等职业学校实行校长负责制。
> 校长的任期一般为三至四年，可以连任。

[第 20 条 · 校长通常任期 · 查看 Lean 形式化](宁波市中等职业教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校长通常任期。校长通常任期为三至四年，连任不改变通常任期期限 -/
def ordinaryPrincipalTerm (years : Nat) : Prop := 3 ≤ years ∧ years ≤ 4
theorem ordinaryPrincipalTermYears (years : Nat) :
    ordinaryPrincipalTerm years ↔ years = 3 ∨ years = 4 := by
  unfold ordinaryPrincipalTerm
  omega
example : ordinaryPrincipalTerm 4 := by unfold ordinaryPrincipalTerm; decide
example : ¬ ordinaryPrincipalTerm 5 := by unfold ordinaryPrincipalTerm; decide
```

</details>

> 第二十二条　中等职业学校的教师应热爱教育事业，具有良好的师德修养，为人师表。
> 中等职业学校的文化和专业理论教师，应具有大学本科毕业及其以上学历。专业理论教师还应具有本专业的生产、业务实践能力。
> 实习、实验指导教师应具有中等职业学校毕业及其以上学历，并具有相应的技术业务水平。
> 不具有规定学历的现任教师，应按照国家规定，通过进修在规定期限内取得合格学历。

[第 22 条 · 专业理论教师学历和实践条件 · 查看 Lean 形式化](宁波市中等职业教育条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业理论教师学历和实践条件。专业理论教师须具备本科及以上学历并具有本专业生产、业务实践能力 -/
def theoryTeacherEducationAndPractice (degreeAtLeastBachelor hasPractice : Bool) : Prop :=
  degreeAtLeastBachelor = true ∧ hasPractice = true
theorem practiceDoesNotReplaceDegree (hasPractice : Bool) :
    ¬ theoryTeacherEducationAndPractice false hasPractice := by
  simp [theoryTeacherEducationAndPractice]
example : theoryTeacherEducationAndPractice true true := by
  unfold theoryTeacherEducationAndPractice
  decide
example : ¬ theoryTeacherEducationAndPractice true false := by
  unfold theoryTeacherEducationAndPractice
  decide
```

</details>

> 第二十三条　中等职业学校可聘请符合条件的在职或离退休科技人员、技能突出的人员担任兼职或专职教师。
> 科技人员在完成本职工作前提下，可在中等职业学校兼职和兼课。

[第 23 条 · 科技人员兼职兼课条件 · 查看 Lean 形式化](宁波市中等职业教育条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技人员兼职兼课条件。科技人员完成本职工作的前提下可在中职学校兼职或兼课 -/
def scientistPartTimeTeaching (scienceProfessional primaryWorkCompleted vocationalSchool : Bool) : Bool :=
  scienceProfessional && primaryWorkCompleted && vocationalSchool

theorem scientistPartTimeTeachingBoundary :
    scientistPartTimeTeaching true true true = true ∧ scientistPartTimeTeaching true true false = false := by decide

example : scientistPartTimeTeaching true true true = true := by decide
example : scientistPartTimeTeaching true true false = false := by decide
```

</details>

> 第二十四条　中等职业学校的教师可根据国家有关规定和工作需要，评聘现岗位的专业技术职务，并可通过参加全国统考，获得其他专业技术资格。

[第 24 条 · 教师取得其他专业资格的考试途径 · 查看 Lean 形式化](宁波市中等职业教育条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教师取得其他专业资格的考试途径。中职教师可通过参加全国统考取得其他专业技术资格 -/
def vocationalTeacherQualificationRoute (vocationalTeacher nationalUnifiedExamRoute : Bool) : Bool :=
  vocationalTeacher && nationalUnifiedExamRoute

theorem vocationalTeacherQualificationRouteBoundary :
    vocationalTeacherQualificationRoute true true = true ∧ vocationalTeacherQualificationRoute true false = false := by decide

example : vocationalTeacherQualificationRoute true true = true := by decide
example : vocationalTeacherQualificationRoute true false = false := by decide
```

</details>

> 第二十六条　中等职业学校主要招收已完成九年制义务教育的毕（结）业生，学制一般为三年，少数专业经批准可适当缩短或延长。

[第 26 条 · 主要招生对象和通常学制 · 查看 Lean 形式化](宁波市中等职业教育条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要招生对象和通常学制。主要招收已完成九年义务教育的毕结业生，学制通常三年，少数专业经批准可变更 -/
def standardVocationalStudyTerm (vocationalSchool completedCompulsoryEducation threeYearTerm approvedExceptionalProgram : Bool) : Bool :=
  vocationalSchool && completedCompulsoryEducation && (threeYearTerm || approvedExceptionalProgram)

theorem standardVocationalStudyTermBoundary :
    standardVocationalStudyTerm true true true true = true ∧ standardVocationalStudyTerm true false true true = false := by decide

example : standardVocationalStudyTerm true true true true = true := by decide
example : standardVocationalStudyTerm true false true true = false := by decide
```

</details>

> 第三十条　中等职业教育所需的经费，通过各级人民政府拨款，行业组织、企业事业组织合理负担，办学单位自筹，受教育者缴费，校办产业创收，社会捐资等多种渠道筹集。

[第 30 条 · 经费来源渠道 · 查看 Lean 形式化](宁波市中等职业教育条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费来源渠道。中等职业教育可通过政府拨款、相关行业企事业负担、办学单位自筹、受教育者交费、产业创收、社会捐资筹集 -/
def vocationalEducationFundingChannels (vocationalEducation publicAppropriation industryContribution schoolSelfFunding studentFees schoolBusinessIncome donation : Bool) : Bool :=
  vocationalEducation && (publicAppropriation || industryContribution || schoolSelfFunding || studentFees || schoolBusinessIncome || donation)

theorem vocationalEducationFundingChannelsBoundary :
    vocationalEducationFundingChannels true true true true true true true = true ∧ vocationalEducationFundingChannels false true true true true true true = false := by decide

example : vocationalEducationFundingChannels true true true true true true true = true := by decide
example : vocationalEducationFundingChannels false true true true true true true = false := by decide
```

</details>

### [宁波市人民代表大会代表建议、批评和意见办理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2)

索引公布日 2017-01-23。

> 第二条　本条例所称代表建议、批评和意见，是指代表在市人民代表大会会议期间和闭会期间向市人民代表大会及其常务委员会提出的对各方面工作的建议、批评和意见，以及市人民代表大会主席团对代表作为议案提出，但不符合议案基本要求，决定作为建议、批评和意见处理的。

[第 2 条 · 代表建议、批评和意见的定义 · 查看 Lean 形式化](宁波市人民代表大会代表建议、批评和意见办理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表建议、批评和意见的定义。代表直接向市人大或其常委会提出，或者由市人大主席团决定转作建议、批评和意见。 -/
def Qualifies (directFromDeputy toCongressOrStandingCommittee
    motionFromDeputy failsMotionRequirements presidiumReclassifies : Bool) : Prop :=
  (directFromDeputy = true ∧ toCongressOrStandingCommittee = true) ∨
  (motionFromDeputy = true ∧ failsMotionRequirements = true ∧ presidiumReclassifies = true)
theorem qualifies_iff (a b c d e : Bool) :
    Qualifies a b c d e ↔ (a && b || c && d && e) = true := by
  unfold Qualifies
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide
example : Qualifies false false true true true := by unfold Qualifies; decide
example : ¬ Qualifies false true true true false := by unfold Qualifies; decide
```

</details>

> 第八条　代表建议、批评和意见应当实事求是，简明扼要，做到有情况、有分析、有具体意见。
> 代表建议、批评和意见应当一事一件，一般应使用统一印制的代表建议、批评和意见专用纸，并由代表亲笔签名；在代表身份得到电子认证前提下，也可以通过市人大常委会代表建议、批评和意见专用网提出。

[第 8 条 · 第二款电子提出方式 · 查看 Lean 形式化](宁波市人民代表大会代表建议、批评和意见办理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款电子提出方式。代表身份得到电子认证时，可以通过市人大常委会代表建议、批评和意见专用网提出 -/
def OnlineSubmissionMeetsChannelRequirements
    (identityElectronicallyAuthenticated viaDesignatedSite : Bool) : Prop :=
  identityElectronicallyAuthenticated = true ∧ viaDesignatedSite = true

theorem no_authentication_blocks_online_submission :
    ¬ OnlineSubmissionMeetsChannelRequirements false true := by
  unfold OnlineSubmissionMeetsChannelRequirements
  decide

example : OnlineSubmissionMeetsChannelRequirements true true := by
  unfold OnlineSubmissionMeetsChannelRequirements
  decide

example : ¬ OnlineSubmissionMeetsChannelRequirements true false := by
  unfold OnlineSubmissionMeetsChannelRequirements
  decide
```

</details>

> 第十三条　代表建议、批评和意见需要两个以上单位共同研究办理的，交办时应当确定主办单位和协办单位，由主办单位会同协办单位研究办理。

[第 13 条 · 共同研究办理的交办要求 · 查看 Lean 形式化](宁波市人民代表大会代表建议、批评和意见办理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共同研究办理的交办要求。需要两个以上单位共同研究办理时，交办须确定主办单位及协办单位 -/
def JointAssignmentMeetsDesignationRequirement
    (requiredUnitCount : Nat) (leadDesignated assistantDesignated : Bool) : Prop :=
  2 ≤ requiredUnitCount → leadDesignated = true ∧ assistantDesignated = true

theorem joint_assignment_requires_assisting_unit
    (requiredUnitCount : Nat) (leadDesignated assistantDesignated : Bool)
    (count : 2 ≤ requiredUnitCount)
    (assignment : JointAssignmentMeetsDesignationRequirement
      requiredUnitCount leadDesignated assistantDesignated) :
    assistantDesignated = true :=
  (assignment count).2

example : JointAssignmentMeetsDesignationRequirement 2 true true := by
  unfold JointAssignmentMeetsDesignationRequirement
  decide

example : ¬ JointAssignmentMeetsDesignationRequirement 2 true false := by
  unfold JointAssignmentMeetsDesignationRequirement
  decide
```

</details>

### [宁波市人民调解条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68)

索引公布日 2015-04-13。

> 第十七条　人民调解委员会受理公民、法人、其他社会组织之间涉及民事权利义务争议的各类民间纠纷，但法律、法规规定只能由专门机关管辖受理或者禁止采用人民调解方式解决的纠纷除外。

[第 17 条 · 民间纠纷的受理范围 · 查看 Lean 形式化](宁波市人民调解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民间纠纷的受理范围。民事权利义务纠纷属于受理范围，但法定专属管辖或者法定禁止人民调解时除外 -/
def disputeWithinAcceptanceScope
    (civilDispute amongListedParties exclusiveJurisdiction mediationProhibited : Bool) : Bool :=
  civilDispute && amongListedParties && !exclusiveJurisdiction && !mediationProhibited

theorem statutoryExceptionExcludesAcceptance
    (civilDispute amongListedParties exclusiveJurisdiction mediationProhibited : Bool)
    (h : exclusiveJurisdiction = true ∨ mediationProhibited = true) :
    disputeWithinAcceptanceScope civilDispute amongListedParties
      exclusiveJurisdiction mediationProhibited = false := by
  rcases h with h | h
  · simp [disputeWithinAcceptanceScope, h]
  · simp [disputeWithinAcceptanceScope, h]

example : disputeWithinAcceptanceScope true true false false = true := by decide
example : disputeWithinAcceptanceScope true true true false = false := by decide
example : disputeWithinAcceptanceScope true true false true = false := by decide
example : disputeWithinAcceptanceScope true false false false = false := by decide
```

</details>

> 第二十九条　民政部门应当为因调解工作致伤致残、生活发生困难且符合救助条件的人民调解员提供生活救助；对在人民调解工作岗位上牺牲的人民调解员的配偶、子女按国家规定给予抚恤和优待。

[第 29 条 · 第一分句，因调解工作致伤致残的人民调解员生活救助 · 查看 Lean 形式化](宁波市人民调解条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一分句，因调解工作致伤致残的人民调解员生活救助。人民调解员因调解工作致伤致残、生活发生困难且符合救助条件的，民政部门应提供生活救助 -/
def mediatorLivingReliefRequired
    (peopleMediator mediationWorkHarm livingHardship meetsReliefConditions : Bool) : Bool :=
  peopleMediator && mediationWorkHarm && livingHardship && meetsReliefConditions

theorem reliefRequiresWorkRelatedHarm (mediationWorkHarm : Bool) :
    mediatorLivingReliefRequired true mediationWorkHarm true true = mediationWorkHarm := by
  simp [mediatorLivingReliefRequired]

example : mediatorLivingReliefRequired true true true true = true := by decide
example : mediatorLivingReliefRequired true false true true = false := by decide
example : mediatorLivingReliefRequired true true false true = false := by decide
example : mediatorLivingReliefRequired true true true false = false := by decide
```

</details>

### [宁波市企业工资集体协商条例](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2)

索引公布日 2014-04-10，施行日 2014-05-01。

> 第十七条　协商双方应当在举行协商会议的七日前，如实向对方提供协商方案以及与协商方案相关的信息和资料。
> 企业方提供的信息和资料应当包括工资集体协商所需的本企业上年度的营业收入、净利润、职工工资总额和职工平均工资水平等。

[第 17 条 · 第一款双方会前提供协商方案和资料 · 查看 Lean 形式化](宁波市企业工资集体协商条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款双方会前提供协商方案和资料。距会议至少七日，并如实提供方案及相关信息和资料 -/
def timelyNegotiationMaterial (daysBefore : Nat)
    (truthful proposal relatedMaterial : Bool) : Prop :=
  7 ≤ daysBefore ∧ truthful = true ∧ proposal = true ∧ relatedMaterial = true

theorem negotiationMaterialLate {daysBefore : Nat}
    {truthful proposal relatedMaterial : Bool} (late : daysBefore < 7) :
    ¬ timelyNegotiationMaterial daysBefore truthful proposal relatedMaterial := by
  intro compliant
  exact (Nat.not_le_of_gt late) compliant.1

example : timelyNegotiationMaterial 7 true true true := by
  unfold timelyNegotiationMaterial
  decide
example : ¬ timelyNegotiationMaterial 6 true true true := by
  unfold timelyNegotiationMaterial
  decide
```

</details>

> 第十八条　协商会议由协商双方共同确定一名记录员，做好会议记录。双方首席代表应当在会议记录上签字确认。
> 记录员应当保持中立、公正，如实记录，不得泄露协商内容和企业商业秘密。

[第 18 条 · 第一款记录员选定及会议记录确认 · 查看 Lean 形式化](宁波市企业工资集体协商条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款记录员选定及会议记录确认。协商双方共同确定一名记录员并制作会议记录，双方首席代表均须签字确认 -/
def meetingRecordConfirmed (recorders : Nat)
    (jointlySelected madeRecord employerSigned employeeSigned : Bool) : Prop :=
  recorders = 1 ∧ jointlySelected = true ∧ madeRecord = true ∧
    employerSigned = true ∧ employeeSigned = true

theorem missingEmployeeSignature {recorders : Nat}
    {jointlySelected madeRecord : Bool} :
    ¬ meetingRecordConfirmed recorders jointlySelected madeRecord true false := by
  intro confirmed
  exact Bool.noConfusion confirmed.2.2.2.2

example : meetingRecordConfirmed 1 true true true true := by
  unfold meetingRecordConfirmed
  decide
example : ¬ meetingRecordConfirmed 1 true true true false := by
  unfold meetingRecordConfirmed
  decide
```

</details>

> 第二十三条　协商双方可以就下列事项进行协商：
> （一）工资分配制度、工资标准、工资分配形式和最低工资；
> （二）职工平均工资水平及其调整幅度；
> （三）劳动定额和计件单价;
> （四）工资支付办法；
> （五）加班加点工资以及津贴、补贴标准和奖金分配办法；
> （六）试用期及病、事假等期间的工资待遇；
> （七）双方确定的其他协商事项。

[第 23 条 · 集体协商事项 · 查看 Lean 形式化](宁波市企业工资集体协商条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体协商事项。工资制度、工资水准、计量定额、支付办法、加班津贴奖金与试用病事假待遇可协商，其他事项由双方确定。 -/
inductive BargainingTopic where
  | wageSystemsAndMinimum | averageWages | quotasAndPieceRates | payment | overtimeAllowanceBonus
  | probationAndLeave | other
def wageTopicCanBeNegotiated (topic : BargainingTopic) (mutuallyAgreed : Bool) : Bool :=
  match topic with
  | .other => mutuallyAgreed
  | _ => true
theorem otherNingboWageTopicsIff (mutuallyAgreed : Bool) :
    wageTopicCanBeNegotiated .other mutuallyAgreed = true ↔ mutuallyAgreed = true := by rfl
example : wageTopicCanBeNegotiated .payment false = true := by decide
example : wageTopicCanBeNegotiated .other false = false := by decide
```

</details>

### [宁波市企业技术秘密保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79)

索引公布日 2023-04-10，施行日 2023-05-01。

> 第五条　企业可以与负有保密义务的员工签订竞业限制协议，并就竞业限制的范围、地域、期限、补偿费等进行约定，但不得违反法律、法规的规定。

[第 5 条 · 竞业限制约定的适用条件 · 查看 Lean 形式化](宁波市企业技术秘密保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竞业限制约定的适用条件。企业可与负有保密义务的员工约定竞业限制，约定内容须符合法律和法规 -/
def noncompeteWithinArticle (hasConfidentialityDuty termsComplyWithLaws : Bool) : Bool :=
  hasConfidentialityDuty && termsComplyWithLaws

theorem noncompete_fails_if_terms_unlawful :
    noncompeteWithinArticle true false = false := rfl

example : noncompeteWithinArticle true true = true := rfl
example : noncompeteWithinArticle false true = false := rfl
```

</details>

> 第六条　企业在引进人才、接受技术转让、接受技术许可或者技术入股等涉及技术秘密的活动中，可以先行开展技术秘密分析评价，防范侵权风险。
> 企业在交易、投资、合作等市场活动中，可以与合同相对方在合同中订立保密条款或者另行签订保密协议，要求合同相对方作出不侵犯他人技术秘密的承诺，并约定相应的违约责任。

[第 6 条 · 先行分析评价的适用活动 · 查看 Lean 形式化](宁波市企业技术秘密保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 先行分析评价的适用活动。引进人才、接受技术转让、接受技术许可和技术入股属于条文列举活动，涉及技术秘密时可以先行开展分析评价 -/
inductive ListedTechnicalActivity where
  | recruitment | transfer | license | equityContribution

def priorAssessmentWithinArticle (_activity : ListedTechnicalActivity)
    (involvesTechnicalSecret : Bool) : Bool :=
  involvesTechnicalSecret

theorem listed_activity_requires_technical_secret
    (activity : ListedTechnicalActivity) :
    priorAssessmentWithinArticle activity false = false := rfl

example : priorAssessmentWithinArticle .license true = true := rfl
example : priorAssessmentWithinArticle .equityContribution false = false := rfl
```

</details>

### [宁波市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b)

索引公布日 2026-04-02，施行日 2026-04-02。

> 第十一条　物业管理区域内应当依照下列规定相对集中配建物业服务办公用房、物业服务经营用房：
> （一）物业服务办公用房按照物业管理区域地上总建筑面积的千分之三配置；其中，业主委员会办公用房由物业主管部门会同自然资源和规划部门根据物业管理区域的建筑规模确定，最低建筑面积为二十平方米；
> （二）物业服务经营用房按照物业管理区域地上总建筑面积的千分之四配置。
> 居家养老服务用房、居民文化体育活动用房等配套用房建设依照相关法律、法规规定执行。

[第 11 条 · 第一款所列用房面积 · 查看 Lean 形式化](宁波市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列用房面积。办公与经营用房按地上总建筑面积分别按千分之三和千分之四配置，业委会办公用房作为办公用房的一部分且至少二十平方米 -/
def roomAllocation (gross office business committee : Nat) : Bool :=
  office * 1000 == gross * 3 && business * 1000 == gross * 4 &&
    decide (20 ≤ committee ∧ committee ≤ office)

theorem roomAllocationAtTenThousand (committee : Nat) :
    roomAllocation 10000 30 40 committee = decide (20 ≤ committee ∧ committee ≤ 30) := by
  rfl

example : roomAllocation 10000 30 40 20 = true := by decide
example : roomAllocation 10000 30 40 19 = false := by decide
example : roomAllocation 10000 30 39 20 = false := by decide
```

</details>

> 第七十二条　物业共用部位、共用设施设备的年度日常小额维修所需资金，可以根据业主大会的决定在专项维修资金中列支。
> 物业服务合同约定日常小额维修所需资金由物业服务企业承担的，从其约定。

[第 72 条 · 年度日常小额维修资金 · 查看 Lean 形式化](宁波市住宅小区物业管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度日常小额维修资金。合同约定由物业企业承担时按约定，其他情形可依业主大会决定从专项维修资金中列支 -/
def mayUseReserveForMinorRepairs (assemblyDecision contractAssignsEnterprise : Bool) : Bool :=
  assemblyDecision && !contractAssignsEnterprise

theorem contractFundingPrecludesFundUse (assemblyDecision : Bool) :
    mayUseReserveForMinorRepairs assemblyDecision true = false := by
  cases assemblyDecision <;> rfl

example : mayUseReserveForMinorRepairs true false = true := by decide
example : mayUseReserveForMinorRepairs false false = false := by decide
example : mayUseReserveForMinorRepairs true true = false := by decide
```

</details>

### [宁波市余姚江水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a)

索引公布日 2024-06-11，施行日 2024-06-11。

> 第九条　禁止新建、扩建向余姚江排放含有国家污水综合排放标准中第一类污染物（总汞、烷基汞、总镉、总铬、六价铬、总砷、总铅、总镍、苯并芘等）的建设项目，以及化学制浆、制革、氰化物生产等严重污染水体的建设项目。

[第 9 条 · 余姚江水污染防治 · 查看 Lean 形式化](宁波市余姚江水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 余姚江水污染防治。新建或扩建项目触及两类水污染禁建情形之一时，适用本条禁止规定。 -/
def projectProhibited (newBuild expansion dischargeFirstClassToRiver severeWaterPollution : Bool) : Bool :=
  (newBuild || expansion) && (dischargeFirstClassToRiver || severeWaterPollution)

theorem expansionWithSeverePollutionProhibited (newBuild discharge : Bool) :
    projectProhibited newBuild true discharge true = true := by
  cases newBuild <;> cases discharge <;> decide

example : projectProhibited true false true false = true := by decide
example : projectProhibited false false true true = false := by decide
```

</details>

> 第十条　严格控制新建、扩建向余姚江排污的造纸、漂染、粘胶纤维、生物发酵、麻类加工、合成化工、有色金属冶炼等建设项目。

[第 10 条 · 建设项目行政管控 · 查看 Lean 形式化](宁波市余姚江水污染防治条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目行政管控。新建扩建且向余姚江排污的明列或相类项目须严格控制。 -/
def yuyaoDischargingProjectControl (newOrExpanded dischargesToYuyaoRiver coveredIndustry strictlyControlled : Bool) : Bool :=
  !(newOrExpanded && dischargesToYuyaoRiver && coveredIndustry) || (strictlyControlled)
theorem yuyaoDischargingProjectControlRequired (strictlyControlled : Bool) :
    yuyaoDischargingProjectControl true true true strictlyControlled = true ↔ strictlyControlled = true := by
  simp [yuyaoDischargingProjectControl]
example : yuyaoDischargingProjectControl true true true true = true := by decide
example : yuyaoDischargingProjectControl true true true false = false := by decide
```

</details>

> 第二十二条　建设项目的水污染防治设施必须与主体工程同时设计、同时施工、同时投产使用。与建设项目有关的原有污染应当同时治理。
> 依法需环境影响评价审批的建设项目竣工后，其水污染防治设施应当按照国家规定的标准和程序验收合格后，方可投入生产或者使用。

[第 22 条 · 建设项目水污染防治设施验收 · 查看 Lean 形式化](宁波市余姚江水污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目水污染防治设施验收。依法需环境影响评价审批的项目竣工后，防治设施须按国家规定的标准和程序验收合格，方可投入生产或者使用。 -/
def acceptanceRequirementMet (completed needsApproval acceptedUnderNationalRules : Bool) : Bool :=
  !(completed && needsApproval) || acceptedUnderNationalRules

theorem requiredAcceptanceMissing :
    acceptanceRequirementMet true true false = false := by decide

example : acceptanceRequirementMet true true true = true := by decide
example : acceptanceRequirementMet true true false = false := by decide
example : acceptanceRequirementMet true false false = true := by decide
```

</details>

### [宁波市供水和节约用水条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b)

索引公布日 2023-04-11，施行日 2023-07-01。

> 第十四条　新建、扩建、改建建设项目，应当制定节水措施方案，配套建设节水设施。节水设施应当与主体工程同时设计、同时施工、同时投产。
> 用水单位应当建立节水设施运行维护管理制度，做好日常维护和管理，保障节水设施正常运行。
> 供水管理

[第 14 条 · 建设项目的节水设施配套 · 查看 Lean 形式化](宁波市供水和节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目的节水设施配套。新建、扩建和改建项目均应制定节水措施方案、建设配套设施，并与主体工程同步完成设计、施工和投产。 -/
inductive ProjectChange where
  | newBuild | expansion | alteration | other

def projectWaterSavingComplies (change : ProjectChange)
    (plan facilities designTogether buildTogether commissionTogether : Bool) : Bool :=
  match change with
  | .newBuild | .expansion | .alteration =>
    plan && facilities && designTogether && buildTogether && commissionTogether
  | .other => true

theorem expansionRequiresSynchronousCommissioning (commissionTogether : Bool) :
    projectWaterSavingComplies .expansion true true true true commissionTogether =
      commissionTogether := by
  rfl

example : projectWaterSavingComplies .alteration true true true true true = true := by decide
example : projectWaterSavingComplies .newBuild true true true false true = false := by decide
```

</details>

> 第二十二条　禁止盗用、转供公共供水或者擅自改变用水性质。

[第 22 条 · 公共供水使用行为 · 查看 Lean 形式化](宁波市供水和节约用水条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共供水使用行为。盗用、转供或擅自改变用水性质任一行为属于本条禁止范围。 -/
def prohibitedPublicWaterUse (stolen transferred unauthorizedUseChange : Bool) : Bool :=
  stolen || transferred || unauthorizedUseChange

theorem unauthorizedUseChangeAloneIsProhibited :
    prohibitedPublicWaterUse false false true = true := by
  decide

example : prohibitedPublicWaterUse false true false = true := by decide
example : prohibitedPublicWaterUse false false false = false := by decide
```

</details>

> 第四十九条　自建设施对外供水，适用本条例有关公共供水的规定。

[第 49 条 · 自建供水适用 · 查看 Lean 形式化](宁波市供水和节约用水条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自建供水适用。自建设施对外供水，适用公共供水规定。 -/
def publicWaterRulesExtend (selfBuiltFacility suppliesOutsideUsers : Bool) : Bool :=
  selfBuiltFacility && suppliesOutsideUsers
theorem selfBuiltWaterRulesIff (selfBuiltFacility suppliesOutsideUsers : Bool) :
    publicWaterRulesExtend selfBuiltFacility suppliesOutsideUsers = true ↔
    selfBuiltFacility = true ∧ suppliesOutsideUsers = true := by
  simp [publicWaterRulesExtend, Bool.and_eq_true]
example : publicWaterRulesExtend true true = true := by decide
example : publicWaterRulesExtend true false = false := by decide
```

</details>

### [宁波市信息化条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6)

索引公布日 2007-04-17。

> 第十二条　政府投资的信息化工程建设应当依法通过招标投标或政府采购进行。
> 信息化行政部门对信息化工程的招标投标活动实施指导和监督。

[第 12 条 · 政府投资的信息化工程建设 · 查看 Lean 形式化](宁波市信息化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资的信息化工程建设。政府投资的信息化工程建设须依法采用招标投标或政府采购。 -/
def projectRouteCompliant (governmentFunded lawfulTender lawfulProcurement : Bool) : Bool :=
  !governmentFunded || lawfulTender || lawfulProcurement

theorem governmentProjectRoute (tender procurement : Bool) :
    projectRouteCompliant true tender procurement = (tender || procurement) := by
  cases tender <;> cases procurement <;> decide

example : projectRouteCompliant true false true = true := by decide
example : projectRouteCompliant true false false = false := by decide
```

</details>

> 第十三条　政府投资的信息化工程，按照有关规定实行项目储备制度。政府年度投资计划内的信息化工程项目一般应当从政府投资项目储备库中选取。
> 有关部门在批复项目建议书、可行性研究报告前应当征询同级信息化行政部门的意见。

[第 13 条 · 政府投资信息化工程的项目审批 · 查看 Lean 形式化](宁波市信息化条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资信息化工程的项目审批。有关部门批复项目建议书或可行性研究报告前须征询同级信息化行政部门意见。 -/
def approvalConsultationCompliant
    (approvesProposal approvesFeasibility consultedSameLevelBefore : Bool) : Bool :=
  !(approvesProposal || approvesFeasibility) || consultedSameLevelBefore

theorem consultBeforeEitherApproval (p f c : Bool) (h : (p || f) = true) :
    approvalConsultationCompliant p f c = c := by
  unfold approvalConsultationCompliant
  rw [h]
  rfl

example : approvalConsultationCompliant false true true = true := by decide
example : approvalConsultationCompliant true false false = false := by decide
```

</details>

### [宁波市停车场规划建设和管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e)

索引公布日 2011-10-13。

> 第三十条　经营性公共停车场不得擅自停止经营，经营者确有特殊原因需要停止经营的，应当报城市管理部门同意，并在停止经营的三十日前向社会公告。

[第 30 条 · 经营性公共停车场特殊停业 · 查看 Lean 形式化](宁波市停车场规划建设和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性公共停车场特殊停业。确有特殊原因需要停业时，须获城管部门同意且至少提前三十日向社会公告 -/
def specialClosureAllowed (specialReason cityConsent : Bool) (noticeDays : Nat) : Bool :=
  specialReason && cityConsent && decide (30 ≤ noticeDays)

theorem earlyNoticeRequired (noticeDays : Nat) (h : noticeDays < 30) :
    specialClosureAllowed true true noticeDays = false := by
  simp [specialClosureAllowed, Nat.not_le_of_lt h]

example : specialClosureAllowed true true 30 = true := by decide
example : specialClosureAllowed true false 40 = false := by decide
example : specialClosureAllowed true true 29 = false := by decide
```

</details>

> 第三十八条　因特殊情况或者举行大型活动，需要临时占用城市道路、广场停放车辆的，应当报经公安机关交通管理部门和市政设施主管部门批准。

[第 38 条 · 特殊情况或大型活动临时占用城市道路、广场停车 · 查看 Lean 形式化](宁波市停车场规划建设和管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊情况或大型活动临时占用城市道路、广场停车。对确需临时占用的情形，须获公安交管部门及市政设施主管部门批准 -/
def temporaryParkingApproved (specialSituation largeEvent trafficConsent municipalConsent : Bool) : Bool :=
  (specialSituation || largeEvent) && trafficConsent && municipalConsent

theorem municipalApprovalRequired (largeEvent : Bool) :
    temporaryParkingApproved true largeEvent true false = false := by
  simp [temporaryParkingApproved]

example : temporaryParkingApproved false true true true = true := by decide
example : temporaryParkingApproved true false false true = false := by decide
```

</details>

### [宁波市全民健身条例](https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76)

索引公布日 2021-06-11，施行日 2021-10-01。

> 第十九条　公共体育设施应当免费向公众开放。管理维护责任单位在提供服务过程中确有服务成本开支的，可以适当收取成本费用，但是应当对未成年人、老年人、残疾人等群体实行减免。收费收入应当专项用于公共体育设施的日常维修、保养和管理，不得挪作他用。具体收费标准应当报经价格行政主管部门批准。
> 公共体育设施因维修等原因需要暂时停止开放的，应当至少提前七日向公众公示停止开放原因以及时间，涉及重大安全隐患整改等紧急情况的除外。

[第 19 条 · 公共体育设施因维修等原因暂时停止开放的公示 · 查看 Lean 形式化](宁波市全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共体育设施因维修等原因暂时停止开放的公示。一般情形须提前至少七日公示原因及时间。紧急情况适用例外。 -/
def closureNoticeCompliant (emergency : Bool) (days : Nat) (reason time : Bool) : Prop :=
  emergency = true ∨ (7 ≤ days ∧ reason = true ∧ time = true)

theorem ordinaryClosureNotice_iff (days : Nat) (reason time : Bool) :
    closureNoticeCompliant false days reason time ↔
      (7 ≤ days ∧ reason = true ∧ time = true) := by
  simp [closureNoticeCompliant]

example : closureNoticeCompliant false 7 true true := by
  unfold closureNoticeCompliant
  decide

example : ¬ closureNoticeCompliant false 6 true true := by
  unfold closureNoticeCompliant
  decide

example : ¬ closureNoticeCompliant false 7 true false := by
  unfold closureNoticeCompliant
  decide

example : closureNoticeCompliant true 0 false false := by
  unfold closureNoticeCompliant
  decide
```

</details>

> 第四十四条　违反本条例第二十九条规定，管理维护责任单位应当及时予以制止，构成违反治安管理处罚行为的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。

[第 44 条 · 违反第二十九条后的处置 · 查看 Lean 形式化](宁波市全民健身条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第二十九条后的处置。管理维护责任单位应及时制止违反第二十九条的行为。其中构成违反治安管理处罚行为的，由公安机关依法处罚。 -/
def requiredResponses (violatesArticle29 publicOrderOffense : Bool) : Bool × Bool :=
  (violatesArticle29, violatesArticle29 && publicOrderOffense)

theorem bothResponses_iff (violation offense : Bool) :
    requiredResponses violation offense = (true, true) ↔
      violation = true ∧ offense = true := by
  cases violation <;> cases offense <;> decide

example : requiredResponses true true = (true, true) := by decide
example : requiredResponses true false = (true, false) := by decide
example : requiredResponses false true ≠ (true, true) := by decide
```

</details>

### [宁波市全民阅读促进条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18)

索引公布日 2019-12-13，施行日 2020-04-01。

> 第十八条　每年4月份为宁波读书月，每年10月31日为书香宁波日。
> 市和区县（市）人民政府及新闻出版、文化旅游等有关主管部门、人民团体、公共图书馆、实体书店和其他阅读服务组织应当在宁波读书月、书香宁波日期间，通过开展主题论坛、演讲诵读、读书沙龙、图书展览、优秀读物推介、阅读品牌展示等途径，组织公众参与具有地方、行业特色的公益性、普惠性阅读活动。

[第 18 条 · 第二款活动日期 · 查看 Lean 形式化](宁波市全民阅读促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款活动日期。年度活动安排的日期条件为四月任意有效日，或者十月三十一日 -/
def isReadingEventDate (month day : Nat) : Prop :=
  (month = 4 ∧ 1 ≤ day ∧ day ≤ 30) ∨ (month = 10 ∧ day = 31)

theorem readingDateOutsideApril {month day : Nat} (outsideApril : month ≠ 4)
    (eventDate : isReadingEventDate month day) : month = 10 ∧ day = 31 := by
  rcases eventDate with april | october
  · exact (outsideApril april.1).elim
  · exact october

example : isReadingEventDate 4 30 := by unfold isReadingEventDate; decide
example : ¬ isReadingEventDate 10 30 := by unfold isReadingEventDate; decide
```

</details>

> 第三十五条　违反本条例第十五条规定，公共阅读服务设施的管理单位未建立公共阅读服务设施管理、维护制度和服务规范、未按服务规范开放公共阅读服务设施或者未明确公共阅读服务设施管理人的，由其主管部门责令限期改正；逾期不改正或者造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 35 条 · 公共阅读服务设施管理单位的处分条件 · 查看 Lean 形式化](宁波市全民阅读促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共阅读服务设施管理单位的处分条件。违反第十五条列明的设施管理要求且逾期不改正或造成严重后果时，直接责任人员依法受处分 -/
def article35Discipline (missingRules notOpened missingManager overdue serious : Bool) : Prop :=
  (missingRules = true ∨ notOpened = true ∨ missingManager = true) ∧
    (overdue = true ∨ serious = true)

theorem seriousConsequenceWithoutOverdue (missingRules notOpened : Bool) :
    article35Discipline missingRules notOpened true false true :=
  ⟨Or.inr (Or.inr rfl), Or.inr rfl⟩

example : article35Discipline false true false true false := by
  unfold article35Discipline
  decide

example : ¬ article35Discipline true false false false false := by
  unfold article35Discipline
  decide
```

</details>

### [宁波市公共汽车客运条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22)

索引公布日 2012-12-11。

> 第二十条　线路计划调整的，公共汽车客运管理机构可以要求经营者实施运营调整，经营者应当执行。
> 道路、地下管线等城市基础设施施工及其他道路状况影响运营的，公共汽车客运管理机构根据公安、建设等部门提出的意见，可以要求经营者实施运营调整，经营者应当执行。
> 经营者根据本条规定实施运营调整的，应当于实施之日的三日前在线路各站点公开告示。

[第 20 条 · 公共汽车运营调整的站点告示期限 · 查看 Lean 形式化](宁波市公共汽车客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共汽车运营调整的站点告示期限。因本条规定实施运营调整时，告示须覆盖线路各站点并至少提前三日。 -/
def routeAdjustmentNoticeComplies
    (adjustsUnderArticle allStops : Bool) (daysBefore : Nat) : Bool :=
  !adjustsUnderArticle || (allStops && decide (3 ≤ daysBefore))

theorem routeAdjustmentNoticeDeadline (daysBefore : Nat) :
    routeAdjustmentNoticeComplies true true daysBefore = true ↔ 3 ≤ daysBefore := by
  simp [routeAdjustmentNoticeComplies]

example : routeAdjustmentNoticeComplies true true 3 = true := by decide
example : routeAdjustmentNoticeComplies true true 2 = false := by decide
example : routeAdjustmentNoticeComplies true false 5 = false := by decide
```

</details>

> 第二十四条　采用装有空调设施的车辆运营的，车厢内温度高于二十八摄氏度或者低于十摄氏度时，经营者应当开启车辆空调设施。
> 除前款规定应当开启车辆空调设施的情形外，经营者应当开启车辆通风换气设施。

[第 24 条 · 公交车辆空调及通风开启条件 · 查看 Lean 形式化](宁波市公共汽车客运条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公交车辆空调及通风开启条件。使用有空调的车辆，车厢温度高于二十八摄氏度或者低于十摄氏度时须开空调，其余情形须开通风换气设施。以十分之一摄氏度为整数单位。 -/
def airConditioningRequired (equipped : Bool) (tenthsCelsius : Int) : Bool :=
  equipped && decide (280 < tenthsCelsius ∨ tenthsCelsius < 100)

def ventilationRequired (equipped : Bool) (tenthsCelsius : Int) : Bool :=
  !airConditioningRequired equipped tenthsCelsius

theorem ventilationAtTemperaturesWithinBounds (tenthsCelsius : Int)
    (lower : 100 ≤ tenthsCelsius) (upper : tenthsCelsius ≤ 280) :
    ventilationRequired true tenthsCelsius = true := by
  simp [ventilationRequired, airConditioningRequired, lower, upper]

example : ventilationRequired true 280 = true := by decide
example : ventilationRequired true 281 = false := by decide
example : airConditioningRequired true 99 = true := by decide
example : airConditioningRequired false 99 = false := by decide
```

</details>

### [宁波市公安机关警务辅助人员管理规定](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4)

索引公布日 2020-12-09，施行日 2021-01-01。

> 第五条　文职辅警依照国家有关规定，协助公安机关人民警察从事行政管理、技术支持、警务保障等工作，主要包括：
> （一）协助开展文书助理、档案管理、接线查询、窗口服务、证件办理、信息采集与录入等行政管理工作；
> （二）协助开展心理咨询、医疗、翻译、计算机网络维护、数据分析、软件研发、安全监测、通讯保障、资金分析、非涉密财务管理、实验室分析等技术支持工作；
> （三）协助开展警用装备保管和维护保养等警务保障工作；
> （四）其他可以由文职辅警协助开展的工作。

[第 5 条 · 文职辅警的补助性行政工作 · 查看 Lean 形式化](宁波市公安机关警务辅助人员管理规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文职辅警的补助性行政工作。文职辅警按国家规定协助人民警察办理列明行政管理事项 -/
def civilianAdministrativeAssistance (civilianAuxiliary assistsPoliceOfficer listedAdministrativeWork underNationalRules : Bool) : Bool :=
  civilianAuxiliary && assistsPoliceOfficer && listedAdministrativeWork && underNationalRules

theorem civilianAdministrativeAssistanceBoundary :
    civilianAdministrativeAssistance true true true true = true ∧ civilianAdministrativeAssistance true true true false = false := by decide

example : civilianAdministrativeAssistance true true true true = true := by decide
example : civilianAdministrativeAssistance true true true false = false := by decide
```

</details>

> 第十一条　市和区县（市）公安机关可以按照国家和省有关规定，招聘下列人员的配偶、子女为辅警；无配偶、子女的，可以招聘其一名兄弟姐妹为辅警：
> （一）烈士；
> （二）公安英雄模范，牺牲或者因公（工）死亡的人民警察、辅警；
> （三）因公（工）导致一至四级伤残的人民警察、辅警。

[第 11 条 · 特定人员亲属的招聘 · 查看 Lean 形式化](宁波市公安机关警务辅助人员管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定人员亲属的招聘。符合规定的特定人员无配偶、子女时，可按有关规定招聘其一名兄弟姐妹 -/
def siblingRecruitmentPermitted (qualifyingRelative hasSpouse hasChildren : Bool)
    (siblingCount : Nat) : Bool :=
  qualifyingRelative && !hasSpouse && !hasChildren && (siblingCount == 1)

theorem siblingRouteRequiresNoSpouseOrChildren (qualifyingRelative hasSpouse hasChildren : Bool)
    (siblingCount : Nat) (h : hasSpouse = true ∨ hasChildren = true) :
    siblingRecruitmentPermitted qualifyingRelative hasSpouse hasChildren siblingCount = false := by
  rcases h with h | h <;> simp [siblingRecruitmentPermitted, h]

example : siblingRecruitmentPermitted true false false 1 = true := by decide
example : siblingRecruitmentPermitted true false false 2 = false := by decide
example : siblingRecruitmentPermitted true false true 1 = false := by decide
```

</details>

> 第十三条　公安机关对辅警管理遵循"谁使用、谁管理、谁负责"原则。上级公安机关指导、监督下级公安机关开展辅警管理工作。
> 公安机关应当参照国家工作人员和人民警察相关管理规定，结合辅警特点，建立健全各项管理制度。
> 公安机关应当对辅警进行岗前培训，定期对辅警进行法律知识培训和业务技能培训，定期开展职业道德和保密教育，提高辅警素质和能力。

[第 13 条 · 辅警管理制度的建设 · 查看 Lean 形式化](宁波市公安机关警务辅助人员管理规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辅警管理制度的建设。机关应参照国家工作人员和人民警察相关管理规定，并结合辅警特点建立健全管理制度 -/
def managementSystemMeetsCriteria
    (referencesStateStaffRules referencesPoliceRules considersAuxiliaryStaff : Bool) : Bool :=
  referencesStateStaffRules && referencesPoliceRules && considersAuxiliaryStaff

theorem managementSystemRequiresBothReferencesAndStaffNeeds
    (referencesStateStaffRules referencesPoliceRules considersAuxiliaryStaff : Bool)
    (h : managementSystemMeetsCriteria referencesStateStaffRules
      referencesPoliceRules considersAuxiliaryStaff = true) :
    referencesStateStaffRules = true ∧ referencesPoliceRules = true ∧
      considersAuxiliaryStaff = true := by
  cases referencesStateStaffRules <;> cases referencesPoliceRules <;>
    cases considersAuxiliaryStaff <;> simp_all [managementSystemMeetsCriteria]

example : managementSystemMeetsCriteria true true true = true := by decide
example : managementSystemMeetsCriteria true true false = false := by decide
```

</details>

### [宁波市公筷使用规定](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f31c72731250)

索引公布日 2022-08-11，施行日 2022-10-01。

> 第四条　在餐饮服务场所，餐饮服务提供者应当为合餐者每人或者每菜配备公筷。
> 公筷应当具备明显标识。餐饮服务提供者配备的公用筷子应当在颜色上区别于其他筷子，并标注"公筷"字样。
> 餐饮服务提供者应当在餐饮服务场所醒目位置设置公筷使用提示，并引导合餐者使用公筷。

[第 4 条 · 共享用餐场所公筷的配置、标识和引导 · 查看 Lean 形式化](宁波市公筷使用规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共享用餐场所公筷的配置、标识和引导。每人或每菜配备公筷，并满足显著标识、颜色区别、字样、醒目提示和引导要求。 -/
def servingChopsticksCompliant (perDiner perDish prominentMark distinctColor requiredLabel visibleNotice guidance : Bool) : Bool :=
  (perDiner || perDish) && prominentMark && distinctColor && requiredLabel && visibleNotice && guidance

theorem byDishProvisionSuffices (perDiner : Bool) :
    servingChopsticksCompliant perDiner true true true true true true = true := by
  cases perDiner <;> decide

example : servingChopsticksCompliant false true true true true true true = true := by decide
example : servingChopsticksCompliant true false true true false true true = false := by decide
```

</details>

> 第七条　任何单位和个人可以对违反本规定的行为进行劝告，并可以通过政务咨询投诉举报平台投诉、举报。

[第 7 条 · 单位和个人对违规行为的劝告、投诉与举报 · 查看 Lean 形式化](宁波市公筷使用规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人对违规行为的劝告、投诉与举报。劝告与投诉举报分别可以进行，投诉举报可经政务咨询投诉举报平台。 -/
inductive ViolationResponse where
  | advise
  | complain
  | report

def responseCovered (violation throughGovernmentPlatform : Bool) (response : ViolationResponse) : Bool :=
  violation && (match response with
  | .advise => true
  | .complain | .report => throughGovernmentPlatform)

theorem adviceNeedsNoPlatform (violation : Bool) :
    responseCovered violation false .advise = responseCovered violation true .advise := by rfl

example : responseCovered true false .advise = true := by decide
example : responseCovered true true .report = true := by decide
example : responseCovered false true .complain = false := by decide
```

</details>

### [宁波市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760)

索引公布日 2020-04-09，施行日 2020-06-01。

> 第二十五条　在重大节日或者举办大型活动期间，市和区县（市）人民政府或者经其授权的部门可以划定临时禁止携犬进入的区域和时间，并设置明显标识。

[第 25 条 · 临时禁犬区域和时段的划定权限及标识 · 查看 Lean 形式化](宁波市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时禁犬区域和时段的划定权限及标识。重大节日或大型活动期间，市、区县（市）人民政府或经授权部门可以划定临时禁入区域及时间，并设置明显标识。 -/
inductive RestrictionAuthority where
  | cityGovernment | countyLevelGovernment | authorizedDepartment | other

def canDesignateTemporaryRestriction (authority : RestrictionAuthority)
    (majorHoliday largeEvent : Bool) : Bool :=
  (majorHoliday || largeEvent) && (match authority with
    | .other => false
    | _ => true)

def owesConspicuousSign (authority : RestrictionAuthority)
    (majorHoliday largeEvent areaDesignated timeDesignated : Bool) : Bool :=
  canDesignateTemporaryRestriction authority majorHoliday largeEvent &&
    areaDesignated && timeDesignated

theorem temporaryRestrictionNeedsOccasion (authority : RestrictionAuthority) :
    canDesignateTemporaryRestriction authority false false = false := rfl

example : owesConspicuousSign .authorizedDepartment false true true true = true := by decide
example : canDesignateTemporaryRestriction .other true false = false := by decide
```

</details>

> 第三十六条　犬只收容留检场所应当建立犬只领养制度。符合养犬准养登记条件的个人，可以领养经检疫合格的遗弃、无主、没收、养犬人自愿送交的犬只。
> 无人领养的犬只，犬只收容留检场所按照有关规定限期处理。

[第 36 条 · 收容留检犬只的个人领养条件 · 查看 Lean 形式化](宁波市养犬管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收容留检犬只的个人领养条件。符合准养登记条件的个人，可领养检疫合格的遗弃、无主、没收或自愿送交犬只。 -/
inductive ShelterDogOrigin where
  | abandoned | ownerless | confiscated | voluntarilySurrendered | other

def mayAdoptShelterDog (origin : ShelterDogOrigin)
    (eligibleIndividual quarantinePassed : Bool) : Bool :=
  (eligibleIndividual && quarantinePassed) && (match origin with
    | .other => false
    | _ => true)

theorem adoptionRequiresQuarantineClearance (origin : ShelterDogOrigin)
    (eligibleIndividual : Bool) :
    mayAdoptShelterDog origin eligibleIndividual false = false := by
  cases eligibleIndividual <;> rfl

example : mayAdoptShelterDog .voluntarilySurrendered true true = true := by decide
example : mayAdoptShelterDog .ownerless false true = false := by decide
```

</details>

### [宁波市再生资源回收利用管理条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5)

索引公布日 2022-03-29，施行日 2022-07-01。

> 第六条　市和区县（市）商务主管部门或者区县（市）人民政府确定的再生资源回收主管部门、经济和信息化主管部门为再生资源回收、利用主管部门，负责本行政区域内再生资源回收、利用的管理工作。
> 发展和改革、科技、公安、财政、自然资源和规划、生态环境保护、住房和城乡建设、农业农村、应急管理、市场监督管理、地方金融监管、市容环境卫生等有关主管部门，按照各自职责做好再生资源回收利用管理相关工作。

[第 6 条 · 再生资源回收属地职责 · 查看 Lean 形式化](宁波市再生资源回收利用管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再生资源回收属地职责。商务主管部门或者区县市政府确定的主管部门负责属地再生资源回收管理 -/
def districtRecyclingAuthority (withinJurisdiction commerceAuthority designatedByDistrictCountyGovernment recyclingCollectionWork : Bool) : Bool :=
  withinJurisdiction && (commerceAuthority || designatedByDistrictCountyGovernment) && recyclingCollectionWork

theorem districtRecyclingAuthorityBoundary :
    districtRecyclingAuthority true true true true = true ∧ districtRecyclingAuthority true true true false = false := by decide

example : districtRecyclingAuthority true true true true = true := by decide
example : districtRecyclingAuthority true true true false = false := by decide
```

</details>

> 第十九条　再生资源回收经营者不得回收下列物品：
> （一）公安机关通报寻查的赃物；
> （二）有赃物嫌疑的物品；
> （三）无合法来源证明的废旧市政公用设施、电力、电信、消防等专用物品；
> （四）法律、法规规定禁止回收的其他物品。
> 再生资源回收经营者发现交售前款规定禁止回收物品的，应当立即向公安机关报告。

[第 19 条 · 禁止回收及报告 · 查看 Lean 形式化](宁波市再生资源回收利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止回收及报告。将前款四类禁止回收事由建模为析取，交售被发现时触发立即报告义务 -/
def recoveryProhibited (listedStolen suspectedStolen specialItem lawfulSource otherBan : Bool) : Bool :=
  listedStolen || suspectedStolen || (specialItem && !lawfulSource) || otherBan

def immediateReport (offerDiscovered listedStolen suspectedStolen specialItem lawfulSource otherBan : Bool) : Bool :=
  offerDiscovered && recoveryProhibited listedStolen suspectedStolen specialItem lawfulSource otherBan

theorem suspectedStolenOfferRequiresReport (listedStolen specialItem lawfulSource otherBan : Bool) :
    immediateReport true listedStolen true specialItem lawfulSource otherBan = true := by
  cases listedStolen <;> rfl

example : immediateReport true false false true false false = true := by decide
example : immediateReport true false false true true false = false := by decide
example : immediateReport false true false false false false = false := by decide
```

</details>

> 第三十六条　违反本条例规定受到行政处罚，依照公共信用信息管理相关规定属于不良信息的，应当记入有关个人、单位信用档案。

[第 36 条 · 信用档案记载 · 查看 Lean 形式化](宁波市再生资源回收利用管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用档案记载。将因违反本条例受行政处罚及属于公共信用不良信息作为本条的共同触发条件 -/
def creditFilingRequired (penaltyForViolation adverseCreditInformation : Bool) : Bool :=
  penaltyForViolation && adverseCreditInformation

theorem qualifyingPenaltyRequiresCreditFiling
    (penaltyForViolation adverseCreditInformation : Bool)
    (hPenalty : penaltyForViolation = true) (hAdverse : adverseCreditInformation = true) :
    creditFilingRequired penaltyForViolation adverseCreditInformation = true := by
  simp [creditFilingRequired, hPenalty, hAdverse]

example : creditFilingRequired true true = true := by decide
example : creditFilingRequired true false = false := by decide
example : creditFilingRequired false true = false := by decide
```

</details>

### [宁波市农业机械管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86)

索引公布日 2020-06-05，施行日 2020-06-05。

> 第九条　市农业机械管理部门会同同级财政等部门，根据国家、省支持推广的先进适用的农业机械产品目录和本市农业生产实际需要，制定和公布市支持推广的先进适用的农业机械产品目录，并定期调整。
> 列入前款目录的产品，应当由农业机械生产者自愿提出申请，并通过具备相应资质的农业机械试验鉴定机构进行的先进性、适用性、安全性和可靠性鉴定。

[第 9 条 · 第二款目录准入条件 · 查看 Lean 形式化](宁波市农业机械管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款目录准入条件。生产者自愿申请，并通过有资质机构对四项性能的鉴定 -/
def meetsCatalogConditions (voluntary qualified advanced suitable safe reliable : Bool) : Bool :=
  voluntary && qualified && advanced && suitable && safe && reliable

theorem catalogRequiresReliability (voluntary qualified advanced suitable safe : Bool) :
    meetsCatalogConditions voluntary qualified advanced suitable safe false = false := by
  simp [meetsCatalogConditions]

example : meetsCatalogConditions true true true true true true = true := by decide
example : meetsCatalogConditions true false true true true true = false := by decide
```

</details>

> 第二十四条　达到国家报废条件的拖拉机、联合收割机，由农业机械管理部门注销其登记，并在农业机械管理部门监督下解体。
> 报废拖拉机、联合收割机的回收办法由市人民政府根据国家有关规定另行制定。

[第 24 条 · 第一款登记注销与监督解体 · 查看 Lean 形式化](宁波市农业机械管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款登记注销与监督解体。拖拉机或联合收割机达到国家报废条件时，触发注销及监督解体 -/
inductive MachineKind where
  | tractor | combine | other

def requiresDeregistrationAndSupervisedDismantling
    (kind : MachineKind) (meetsNationalScrapCriteria : Bool) : Bool :=
  match kind with
  | .tractor | .combine => meetsNationalScrapCriteria
  | .other => false

theorem otherMachinesOutsideScrapRule (meetsCriteria : Bool) :
    requiresDeregistrationAndSupervisedDismantling .other meetsCriteria = false := rfl

example : requiresDeregistrationAndSupervisedDismantling .combine true = true := by decide
example : requiresDeregistrationAndSupervisedDismantling .tractor false = false := by decide
```

</details>

### [宁波市农村绿化条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16)

索引公布日 2010-08-11。

> 第二条　本市行政区域内除宁波市城市规划区、县级市城市规划区、县人民政府所在地镇的城市规划区以及其他建制镇建成区以外区域（以下简称农村）绿化的规划、建设、保护、管理，适用本条例。

[第 2 条 · 适用地域与活动范围 · 查看 Lean 形式化](宁波市农村绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用地域与活动范围。本市农村区域的绿化规划、建设、保护和管理适用条例，条文列明四类地域排除项。 -/
inductive GreeningActivity where
  | planning | construction | protection | management
  deriving DecidableEq

def ruralGreeningApplies (withinCity ningboPlanningZone countyCityPlanningZone
    countySeatPlanningZone otherTownBuiltUpArea : Bool) (_ : GreeningActivity) : Bool :=
  withinCity && !ningboPlanningZone && !countyCityPlanningZone &&
    !countySeatPlanningZone && !otherTownBuiltUpArea

theorem countySeatPlanningZoneExcluded (activity : GreeningActivity) :
    ruralGreeningApplies true false false true false activity = false := rfl

example : ruralGreeningApplies true false false false false .protection = true := by decide
example : ruralGreeningApplies true false false false true .management = false := by decide
```

</details>

> 第三十条　违反本条例第十五条第一款规定，随意侵占绿化用地的，由县级以上林业行政主管部门责令其停止违法行为、赔偿损失、限期恢复植被，并可按侵占面积处每平方米十元至三十元的罚款。

[第 30 条 · 随意侵占绿化用地的处理 · 查看 Lean 形式化](宁波市农村绿化条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 随意侵占绿化用地的处理。以违反第十五条第一款随意侵占为前提，责令停止、赔偿、限期恢复植被；罚款可不处，处以罚款时按每平方米十元至三十元计算。本模型使用整数平方米和整数元。 -/
def encroachmentResponse (violatesArticle15 stop compensate
    restoreByDeadline : Bool) (area : Nat) (fine : Option Nat) : Prop :=
  violatesArticle15 = true ∧ stop = true ∧ compensate = true ∧
    restoreByDeadline = true ∧
    match fine with
    | none => True
    | some amount => 10 * area ≤ amount ∧ amount ≤ 30 * area

theorem imposedFineAtMostThirtyPerSquareMeter {area amount : Nat}
    (h : encroachmentResponse true true true true area (some amount)) :
    amount ≤ 30 * area :=
  h.2.2.2.2.2

example : encroachmentResponse true true true true 8 (some 240) := by
  unfold encroachmentResponse
  decide
example : ¬ encroachmentResponse true true true true 8 (some 241) := by
  unfold encroachmentResponse
  decide
example : encroachmentResponse true true true true 8 none := by
  unfold encroachmentResponse
  decide
```

</details>

### [宁波市出租房安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff)

索引公布日 2023-12-06，施行日 2024-03-01。

> 第二十四条　居住出租房应当符合必要的居住空间标准。其中出租房属于商品房的，除未成年人外，人均租住房屋建筑面积不得低于十平方米；属于商品房外的其他出租房的，除未成年人外，人均租住房屋使用面积不得低于四平方米。
> 区（县、市）人民政府可以结合本地实际，另行规定用于出租的农村自建房人均最低居住面积或者每居室最多居住人数。

[第 24 条 · 第一款居住面积门槛 · 查看 Lean 形式化](宁波市出租房安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款居住面积门槛。未成年人不计入人均标准的适用对象；商品房按建筑面积，其余按使用面积。指标以平方米整数示例。 -/
def rentalAreaMeetsStandard (minor commercial : Bool) (gross usable : Nat) : Bool :=
  minor || (if commercial then decide (10 ≤ gross) else decide (4 ≤ usable))

theorem commercialAreaBoundary (usable : Nat) :
    rentalAreaMeetsStandard false true 10 usable = true ∧
    rentalAreaMeetsStandard false true 9 usable = false := by
  exact ⟨rfl, rfl⟩

example : rentalAreaMeetsStandard false false 20 4 = true := by decide
example : rentalAreaMeetsStandard false false 20 3 = false := by decide
example : rentalAreaMeetsStandard true true 0 0 = true := by decide
```

</details>

> 第三十三条　公安、消防救援、住房和城乡建设、应急管理等部门和镇（乡）人民政府、街道办事处应当将出租房相关安全隐患整改、处置信息录入基层智治系统。有关部门在安全检查中发现应当由其他部门处置的安全隐患的，应当通过基层智治系统送交其他部门处置。
> 有关部门接到送交的安全隐患信息，应当依法处置，并通过基层智治系统及时反馈处置情况。

[第 33 条 · 部门之间送交事项与反馈的行政程序 · 查看 Lean 形式化](宁波市出租房安全管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门之间送交事项与反馈的行政程序。检查发现属于其他部门处置的事项应通过基层智治系统送交，接收部门应依法处置并及时通过系统反馈。 -/
def administrativeReferralComplete (inspectionFound otherDepartment sent handled timelyFeedback : Bool) : Bool :=
  !(inspectionFound && otherDepartment) || (sent && handled && timelyFeedback)

theorem referralRequiresDispositionAndFeedback (sent handled timelyFeedback : Bool)
    (h : administrativeReferralComplete true true sent handled timelyFeedback = true) :
    sent = true ∧ handled = true ∧ timelyFeedback = true := by
  cases sent <;> cases handled <;> cases timelyFeedback <;>
    simp_all [administrativeReferralComplete]

example : administrativeReferralComplete true true true true true = true := by decide
example : administrativeReferralComplete true true true true false = false := by decide
example : administrativeReferralComplete true false false false false = true := by decide
```

</details>

### [宁波市出租汽车客运管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a)

索引公布日 2012-12-11。

> 第十一条　出租汽车营运权应当逐步实行无偿使用。无偿使用的具体实行时间及办法由市和县（市）人民政府另行确定。
> 本条例施行后取得的出租汽车营运权不得转让，法律、法规另有规定的除外。
> 按照规定或者约定不得转让的出租汽车营运权，出租汽车经营者在经营期限内无法继续经营的，由出租汽车管理机构依法收回出租汽车营运权，并按本条例规定重新投放。

[第 11 条 · 第二、三款 · 查看 Lean 形式化](宁波市出租汽车客运管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款。条例施行后取得的营运权原则上不得转让，法律法规另有规定的除外 -/
def transferProhibited (acquiredAfter otherLawProvides : Bool) : Bool :=
  acquiredAfter && !otherLawProvides

theorem transferProhibitedWithoutException :
    transferProhibited true false = true := by decide

example : transferProhibited true true = false := by decide
example : transferProhibited false false = false := by decide

def recoveryRequired (nontransferable withinTerm cannotContinue : Bool) : Bool :=
  nontransferable && withinTerm && cannotContinue

theorem recoveryWhileUnableToContinue :
    recoveryRequired true true true = true := by decide

example : recoveryRequired true true false = false := by decide
example : recoveryRequired false true true = false := by decide
```

</details>

> 第十二条　出租汽车营运权期限为八年，期满后终止，由出租汽车管理机构注销出租汽车营运权证。
> 原出租汽车营运权期限为十五年的，期满后终止，由出租汽车管理机构注销出租汽车营运权证。

[第 12 条 · 营运权期限与期满处理 · 查看 Lean 形式化](宁波市出租汽车客运管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营运权期限与期满处理。一般营运权期限为八年，原十五年期限的营运权按十五年期满处理 -/
def terminationAndCancellationDue (originalFifteenYears : Bool) (elapsedYears : Nat) : Bool :=
  decide ((if originalFifteenYears then 15 else 8) ≤ elapsedYears)

theorem eightYearExpiryDependsOnOriginalTerm :
    terminationAndCancellationDue false 8 = true ∧
    terminationAndCancellationDue true 8 = false := by decide

example : terminationAndCancellationDue false 7 = false := by decide
example : terminationAndCancellationDue true 15 = true := by decide
```

</details>

### [宁波市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5)

索引公布日 2017-06-09，施行日 2017-07-01。

> 第三十六条　地方性法规案的调整事项较为单一或者只作部分修改，且各方面意见比较一致的，经主任会议决定，可以经过一次常务委员会会议审议后即交付表决。
> 实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。

[第 36 条 · 第一款 · 查看 Lean 形式化](宁波市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。调整事项较为单一或者只作部分修改，且意见比较一致并经主任会议决定时，可一次审议后交付表决 -/
def eligibleForSingleReview (narrow partialAmendment consistent approved : Bool) : Bool :=
  (narrow || partialAmendment) && consistent && approved

theorem partialAmendmentEligible (narrow : Bool) :
    eligibleForSingleReview narrow true true true = true := by
  cases narrow <;> decide

example : eligibleForSingleReview true false true true = true := by decide
example : eligibleForSingleReview true true true false = false := by decide
example : eligibleForSingleReview false false true true = false := by decide
```

</details>

> 第四十七条　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该地方性法规案终止审议。

[第 47 条 · 审议终止的两项条件 · 查看 Lean 形式化](宁波市制定地方性法规条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审议终止的两项条件。对已进入常委会审议的法规案，以月计的两年门槛分别适用于因重大意见分歧搁置审议及暂缓表决后未再次列入审议议程 -/
def reviewTerminationRequired (underReview : Bool)
    (shelvedForMajorDisagreement voteDeferred agendaNotRescheduled : Bool)
    (monthsShelved monthsSinceDeferral : Nat) : Bool :=
  underReview &&
    ((shelvedForMajorDisagreement && decide (24 ≤ monthsShelved)) ||
      (voteDeferred && agendaNotRescheduled && decide (24 ≤ monthsSinceDeferral)))

theorem deferredVoteReachesThreshold (disagreement : Bool) (shelvedMonths : Nat) :
    reviewTerminationRequired true disagreement true true shelvedMonths 24 = true := by
  cases disagreement <;> simp [reviewTerminationRequired]

example : reviewTerminationRequired true true false false 24 0 = true := by decide
example : reviewTerminationRequired true false true true 0 23 = false := by decide
example : reviewTerminationRequired true false true false 0 24 = false := by decide
```

</details>

### [宁波市医疗纠纷预防与处置条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e)

索引公布日 2020-08-17，施行日 2020-08-17。

> 第二十一条　因药品、消毒药剂、医疗器械和其他医疗用品的缺陷，或者输入不合格的血液造成患者损害的，患者可以向医疗机构索赔，也可以向生产者或者血液提供机构索赔。患者向医疗机构索赔的，医疗机构赔偿后，有权向负有责任的生产者或者血液提供机构追偿。

[第 21 条 · 缺陷医疗用品及血液损害索赔 · 查看 Lean 形式化](宁波市医疗纠纷预防与处置条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 缺陷医疗用品及血液损害索赔。损害由所列缺陷或不合格血液造成时，可向医疗机构或责任供方索赔，机构赔偿后可向责任方追偿。 -/
def medicalDamageClaim (causedByCoveredDefectOrBlood patientHarmed : Bool) : Bool :=
  causedByCoveredDefectOrBlood && patientHarmed
def providerRecourse (institutionCompensated liableProducerOrBloodSupplier : Bool) : Bool :=
  institutionCompensated && liableProducerOrBloodSupplier
theorem medicalProviderRecourseIff (institutionCompensated liableProducerOrBloodSupplier : Bool) :
    providerRecourse institutionCompensated liableProducerOrBloodSupplier = true ↔
    institutionCompensated = true ∧ liableProducerOrBloodSupplier = true := by
  simp [providerRecourse, Bool.and_eq_true]
example : medicalDamageClaim true true = true := by decide
example : providerRecourse false true = false := by decide
```

</details>

> 第三十一条　医疗纠纷有下列情形之一的，医疗纠纷人民调解委员会不予受理；已经受理的，终止调解：
> （一）一方当事人已向人民法院提起诉讼并且已被受理的；
> （二）一方当事人已向卫生健康主管部门申请行政调解并且已被受理的；
> （三）一方当事人拒绝调解的；
> （四）已经医疗纠纷人民调解委员会调解并达成调解协议，一方当事人拒不履行约定义务的；
> （五）法律、法规规定的其他情形。
> 不予受理或者终止调解的，应当书面通知当事人并说明理由。

[第 31 条 · 人民调解不予受理或终止的事由及告知 · 查看 Lean 形式化](宁波市医疗纠纷预防与处置条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民调解不予受理或终止的事由及告知。已受理的诉讼或行政调解、当事人拒绝调解、人民调解达成协议后一方拒不履行或其他法定情形触发程序处置及书面告知理由 -/
inductive People'sMediationDisposition where
  | denyIntake | terminate
  deriving DecidableEq

def requiredMediationDisposition
    (alreadyAccepted courtAccepted administrativeAccepted refusesMediation
      agreementReached refusesPerformance otherStatutoryGround : Bool) :
    Option (People'sMediationDisposition × Bool) :=
  if courtAccepted || administrativeAccepted || refusesMediation ||
      (agreementReached && refusesPerformance) || otherStatutoryGround then
    some (if alreadyAccepted then .terminate else .denyIntake, true)
  else none

theorem acceptedAdministrativeMediationRequiresDisposition
    (alreadyAccepted courtAccepted refusesMediation agreementReached
      refusesPerformance otherGround : Bool) :
    requiredMediationDisposition alreadyAccepted courtAccepted true refusesMediation
      agreementReached refusesPerformance otherGround =
      some (if alreadyAccepted then .terminate else .denyIntake, true) := by
  cases courtAccepted <;> rfl

example : requiredMediationDisposition true false false false true true false =
    some (.terminate, true) := rfl
example : requiredMediationDisposition true false false false false true false =
    none := rfl
```

</details>

> 第三十二条　医疗纠纷人民调解委员会受理医疗纠纷调解申请后，可以由当事人选择一名或者数名人民调解员进行调解，也可以指定一名或者数名人民调解员进行调解。

[第 32 条 · 受理后人民调解员的选择或指定 · 查看 Lean 形式化](宁波市医疗纠纷预防与处置条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受理后人民调解员的选择或指定。人民调解委员会受理申请后，可由当事人选择或者由委员会指定一名或数名人民调解员 -/
inductive MediatorSelection where
  | chosenByParties | designatedByCommittee | other
  deriving DecidableEq

def maySelectMediators (accepted : Bool) (method : MediatorSelection)
    (count : Nat) : Prop :=
  accepted = true ∧ 0 < count ∧
    (method = .chosenByParties ∨ method = .designatedByCommittee)

theorem eitherSelectionMethodAllowsPositiveCount (count : Nat) (positive : 0 < count) :
    maySelectMediators true .chosenByParties count ∧
    maySelectMediators true .designatedByCommittee count := by
  exact ⟨⟨rfl, positive, Or.inl rfl⟩, ⟨rfl, positive, Or.inr rfl⟩⟩

example : maySelectMediators true .designatedByCommittee 3 := by
  unfold maySelectMediators
  decide
example : ¬ maySelectMediators true .chosenByParties 0 := by
  unfold maySelectMediators
  decide
example : ¬ maySelectMediators false .designatedByCommittee 1 := by
  unfold maySelectMediators
  decide
```

</details>

### [宁波市历史文化名城名镇名村保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df)

索引公布日 2023-12-15，施行日 2024-03-01。

> 第三十四条　申报市历史文化名村，由所在地区（县、市）人民政府提出申请，经市住房和城乡建设主管部门会同市文物主管部门组织有关部门、专家进行论证，征求社会公众意见后提出审查意见，报市人民政府批准公布。
> 对符合本条例第三十三条规定的条件而没有申报市历史文化名村的村庄，市住房和城乡建设主管部门可以会同市文物主管部门直接向该村庄所在地区（县、市）人民政府提出申报建议；仍不申报的，可以直接向市人民政府提出确定该村庄为市历史文化名村的建议。

[第 34 条 · 第二款市历史文化名村建议程序 · 查看 Lean 形式化](宁波市历史文化名城名镇名村保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款市历史文化名村建议程序。市级两主管部门提出申报建议后仍未申报，可以向市人民政府提出确定建议，村庄须符合第三十三条条件 -/
def maySuggestDesignation (eligible jointSuggestion stillUnfiled : Bool) : Bool :=
  eligible && jointSuggestion && stillUnfiled

theorem designationSuggestion (eligible jointSuggestion stillUnfiled : Bool) :
    maySuggestDesignation eligible jointSuggestion stillUnfiled = true ↔
      eligible = true ∧ jointSuggestion = true ∧ stillUnfiled = true := by
  cases eligible <;> cases jointSuggestion <;> cases stillUnfiled <;> decide

example : maySuggestDesignation true true true = true := by decide
example : maySuggestDesignation true true false = false := by decide
```

</details>

> 第五十四条　农村宅基地上历史建筑的所有权人，依法自愿有偿退出宅基地或者同意依法另外安排宅基地建房的，农村集体经济组织可以依法与其订立协议，在保障其居住条件的前提下，将农村宅基地上的历史建筑收归农村集体经济组织所有。
> 农村集体经济组织及其成员可以依法采取投资入股、租赁经营等方式对历史建筑进行盘活利用，但是应当符合历史建筑的保护要求，不得损害其历史文化价值。

[第 54 条 · 第一款农村宅基地上历史建筑收归集体所有 · 查看 Lean 形式化](宁波市历史文化名城名镇名村保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款农村宅基地上历史建筑收归集体所有。依法自愿有偿退出与同意依法另行安排宅基地为择一条件，并须依法订立协议且保障居住条件 -/
def mayTakeCollectiveOwnership (paidVoluntaryExit agreesLawfulReassignment
    lawfulAgreement housingProtected : Bool) : Bool :=
  (paidVoluntaryExit || agreesLawfulReassignment) && lawfulAgreement && housingProtected

theorem collectiveOwnershipConditions (exit reassignment agreement housing : Bool) :
    mayTakeCollectiveOwnership exit reassignment agreement housing = true ↔
      (exit = true ∨ reassignment = true) ∧ agreement = true ∧ housing = true := by
  cases exit <;> cases reassignment <;> cases agreement <;> cases housing <;> decide

example : mayTakeCollectiveOwnership false true true true = true := by decide
example : mayTakeCollectiveOwnership true false true false = false := by decide
```

</details>

### [宁波市古树名木保护规定](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874)

索引公布日 2024-10-11，施行日 2024-11-01。

> 第二十四条　鼓励结合古树名木资源，建设古树名木文化公园，开展旅游、自然教育等活动。
> 在不影响正常生长和不破坏生长环境的前提下，经济树种古树名木的相关权利人可以进行花果叶采摘、施肥、修枝、病虫害防治等活动。
> 利用古树名木资源，应当采取有效保护措施，不得损害古树名木正常生长，并接受古树名木主管部门监督指导。

[第 24 条 · 第三款的监督指导义务 · 查看 Lean 形式化](宁波市古树名木保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的监督指导义务。利用古树名木资源的主体应当接受古树名木主管部门监督指导 -/
def treeResourceSupervisionUnmet (usesResource acceptsSupervision : Bool) : Bool :=
  usesResource && !acceptsSupervision

theorem supervisionRequiredForResourceUse :
    treeResourceSupervisionUnmet true false = true := by decide

example : treeResourceSupervisionUnmet true true = false := by decide
example : treeResourceSupervisionUnmet false false = false := by decide
```

</details>

> 第二十七条　区（县、市）人民政府对不满一百年和其他具有历史价值或者重要纪念意义的树木可以参照本规定实施保护。

[第 27 条 · 地方政府参照保护的裁量 · 查看 Lean 形式化](宁波市古树名木保护规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府参照保护的裁量。区（县、市）人民政府对不满一百年的树木，以及其他具有历史价值或者重要纪念意义的树木，可以参照实施保护 -/
def mayReferenceTreeProtection
    (age : Nat) (hasHistoricalValue hasMemorialSignificance : Bool) : Bool :=
  decide (age < 100) || hasHistoricalValue || hasMemorialSignificance

theorem centuryAgeAloneDoesNotQualify :
    mayReferenceTreeProtection 100 false false = false := by decide

example : mayReferenceTreeProtection 99 false false = true := by decide
example : mayReferenceTreeProtection 120 true false = true := by decide
example : mayReferenceTreeProtection 120 false true = true := by decide
```

</details>

### [宁波市台湾同胞投资保障条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4)

索引公布日 2020-06-05，施行日 2020-06-05。

> 第十八条　除法律、法规另有规定外，任何部门或者单位不得对台湾同胞投资企业另列收费项目或者擅自提高收费标准。\

[第 18 条 · 收费限制 · 查看 Lean 形式化](宁波市台湾同胞投资保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费限制。无另行法律法规规定时，禁止另列收费项目或擅自提高收费标准 -/
def feeProhibited (separateCharge unauthorizedIncrease statutoryException : Bool) : Bool :=
  !statutoryException && (separateCharge || unauthorizedIncrease)

theorem noExtraFeesWithoutException (separateCharge unauthorizedIncrease : Bool)
    (h : feeProhibited separateCharge unauthorizedIncrease false = false) :
    separateCharge = false ∧ unauthorizedIncrease = false := by
  cases separateCharge <;> cases unauthorizedIncrease <;> simp_all [feeProhibited]

example : feeProhibited false true false = true := by decide
example : feeProhibited true true true = false := by decide
```

</details>

> 第十九条　除法律、法规另有规定外，任何部门或者单位不得对台湾同胞投资企业进行检查，不得强制台湾同胞投资企业参加各类培训、评比、展览活动。\

[第 19 条 · 检查及强制参与限制 · 查看 Lean 形式化](宁波市台湾同胞投资保障条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查及强制参与限制。无另行法律法规规定时，禁止检查或强制参加培训、评比、展览 -/
def inspectionOrParticipationProhibited
    (inspection training contest exhibition statutoryException : Bool) : Bool :=
  !statutoryException && (inspection || training || contest || exhibition)

theorem compulsoryParticipationWithoutInspection (training contest exhibition : Bool)
    (h : (training || contest || exhibition) = true) :
    inspectionOrParticipationProhibited false training contest exhibition false = true := by
  simpa [inspectionOrParticipationProhibited] using h

example : inspectionOrParticipationProhibited false false true false false = true := by decide
example : inspectionOrParticipationProhibited false false false false false = false := by decide
```

</details>

> 第二十二条　台湾同胞投资者持《台湾居民来往大陆通行证》来往宁波市。\

[第 22 条 · 来往通行证 · 查看 Lean 形式化](宁波市台湾同胞投资保障条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 来往通行证。台湾投资者来往宁波须持台湾居民来往大陆通行证。 -/
def taiwanInvestorTravelDocument (taiwanInvestor travelsToOrFromNingbo holdsMainlandTravelPermit : Bool) : Bool :=
  !(taiwanInvestor && travelsToOrFromNingbo) || (holdsMainlandTravelPermit)
theorem taiwanInvestorTravelDocumentRequired (holdsMainlandTravelPermit : Bool) :
    taiwanInvestorTravelDocument true true holdsMainlandTravelPermit = true ↔ holdsMainlandTravelPermit = true := by
  simp [taiwanInvestorTravelDocument]
example : taiwanInvestorTravelDocument true true true = true := by decide
example : taiwanInvestorTravelDocument true true false = false := by decide
```

</details>

> 第二十三条　在宁波市投资的台湾同胞和其随行眷属以及受聘于台湾同胞投资企业的台湾员工（以下简称住甬台胞），在宁波市购房、住宿、医疗、交通、通讯等方面的生活消费享有与宁波市居民同等待遇。

[第 23 条 · 生活消费同等待遇 · 查看 Lean 形式化](宁波市台湾同胞投资保障条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活消费同等待遇。在甬投资者、随行眷属及台资企业台湾员工，在所列本地生活消费享同等待遇。 -/
def taiwanResidentEqualTreatment (localConsumption investor accompanyingFamily employeeInTaiwanEnterprise
    coveredConsumption : Bool) : Bool :=
  localConsumption && (investor || accompanyingFamily || employeeInTaiwanEnterprise) && coveredConsumption
theorem accompanyingRelativeEqualTreatment (localConsumption coveredConsumption : Bool) :
    taiwanResidentEqualTreatment localConsumption false true false coveredConsumption = true ↔
    localConsumption = true ∧ coveredConsumption = true := by
  simp [taiwanResidentEqualTreatment, Bool.and_eq_true]
example : taiwanResidentEqualTreatment true false false true true = true := by decide
example : taiwanResidentEqualTreatment true false false false true = false := by decide
```

</details>

### [宁波市国土空间规划条例](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697)

索引公布日 2021-06-11，施行日 2021-12-01。

> 第二十条　本市建立国土空间规划动态监测评估预警制度。
> 国土空间规划的组织编制机关，应当组织有关部门和专家对国土空间规划的实施情况进行动态监测和定期评估，对违反国土空间用途管制的行为及时予以预警。监测工作每年开展一次，评估工作每五年开展一次。

[第 20 条 · 国土空间规划动态监测和定期评估的最低频次 · 查看 Lean 形式化](宁波市国土空间规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国土空间规划动态监测和定期评估的最低频次。每年开展一次监测，每五年开展一次评估。按各自规定期间内的开展次数表示。 -/
def meetsPlanningReviewFrequency (annualMonitoring fiveYearEvaluation : Nat) : Bool :=
  decide (1 ≤ annualMonitoring ∧ 1 ≤ fiveYearEvaluation)

theorem monitoringTwiceAndEvaluationOnce : meetsPlanningReviewFrequency 2 1 = true := by decide

example : meetsPlanningReviewFrequency 1 1 = true := by decide
example : meetsPlanningReviewFrequency 1 0 = false := by decide
example : meetsPlanningReviewFrequency 0 1 = false := by decide
```

</details>

> 第二十六条　城镇开发边界内应当优化建设用地功能结构，推进存量建设用地更新改造，对闲置低效用地再开发，实现建设用地集约高效利用。
> 在城镇开发边界外不得进行城镇集中建设，不得设立各类开发区。

[第 26 条 · 城镇开发边界外的城镇集中建设及开发区限制 · 查看 Lean 形式化](宁波市国土空间规划条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇开发边界外的城镇集中建设及开发区限制。在城镇开发边界外，不得进行城镇集中建设或者设立各类开发区。 -/
def triggersOutsideBoundaryProhibition
    (outside concentratedUrbanConstruction establishesDevelopmentZone : Bool) : Bool :=
  outside && (concentratedUrbanConstruction || establishesDevelopmentZone)

theorem outsideDevelopmentZoneIsProhibited :
    triggersOutsideBoundaryProhibition true false true = true := by decide

example : triggersOutsideBoundaryProhibition true true false = true := by decide
example : triggersOutsideBoundaryProhibition true false false = false := by decide
example : triggersOutsideBoundaryProhibition false true true = false := by decide
```

</details>

### [宁波市地名管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792)

索引公布日 2025-08-18，施行日 2025-08-18。

> 第十四条　除本条例第十二条、第十三条外，其他具有重要地理方位意义的交通运输、水利、电力、通信、气象等设施的命名和更名，在征求所在地县级以上人民政府意见后，由专业主管部门批准。

[第 14 条 · 其他设施的命名和更名 · 查看 Lean 形式化](宁波市地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他设施的命名和更名。设施具有重要地理方位意义且不属于第十二、十三条时，征求所在地县级以上人民政府意见后进入专业主管部门批准环节 -/
def facilityApprovalCondition
    (importantLocation coveredByArticle12 coveredByArticle13 consulted : Bool) : Bool :=
  importantLocation && !coveredByArticle12 && !coveredByArticle13 && consulted

theorem facilityApprovalNeedsConsultation (under12 under13 : Bool) :
    facilityApprovalCondition true under12 under13 false = false := by
  cases under12 <;> cases under13 <;> decide

example : facilityApprovalCondition true false false true = true := by decide
example : facilityApprovalCondition true false true true = false := by decide
```

</details>

> 第十八条　符合本条例规定，经批准和审定的地名为标准地名。
> 本条例实施前已经使用并由市和县（市）地名行政主管部门编入地名志（图、录、典）的地名，视为标准地名。

[第 18 条 · 标准地名及既有地名 · 查看 Lean 形式化](宁波市地名管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准地名及既有地名。经规定程序批准审定或施行前已用且经主管部门纳入地名志图录典者均为标准。 -/
def ningboStandardPlaceName (approvedAndReviewedAsRequired usedBeforeEffective compiledByAuthorities : Bool) : Bool :=
  approvedAndReviewedAsRequired || (usedBeforeEffective && compiledByAuthorities)
theorem ningboLegacyPlaceNameIff (usedBeforeEffective compiledByAuthorities : Bool) :
    ningboStandardPlaceName false usedBeforeEffective compiledByAuthorities = true ↔
    usedBeforeEffective = true ∧ compiledByAuthorities = true := by
  simp [ningboStandardPlaceName, Bool.and_eq_true]
example : ningboStandardPlaceName false true true = true := by decide
example : ningboStandardPlaceName false true false = false := by decide
```

</details>

> 第二十六条　本条例所称历史地名，包括：
> （一）具有历史文化价值的地名；
> （二）具有纪念意义的地名；
> （三）历史悠久或者其他使用五十年以上的地名。

[第 26 条 · 历史地名的认定 · 查看 Lean 形式化](宁波市地名管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史地名的认定。历史文化价值、纪念意义、历史悠久或使用满五十年，任一条件成立即可 -/
def historicalName (culturalValue commemorative longHistory : Bool) (yearsUsed : Nat) : Bool :=
  culturalValue || commemorative || longHistory || decide (50 ≤ yearsUsed)

theorem fiftyYearsQualifies (years : Nat) (h : 50 ≤ years) :
    historicalName false false false years = true := by
  simp [historicalName, h]

example : historicalName false false false 50 = true := by decide
example : historicalName false false false 49 = false := by decide
```

</details>

> 第三十八条　市和区（县、市）地名行政主管部门对地名命名开展监督检查，发现违反本条例规定情形的，及时依法处理，并通过政府网站、政务新媒体以及报刊、广播、电视等便于社会公众知晓的途径向社会公布。

[第 38 条 · 命名监督与披露 · 查看 Lean 形式化](宁波市地名管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 命名监督与披露。主管部门监督检查，违法时及时依法处置，并以公众易知渠道公布。 -/
def placeNameEnforcement (violationFound timelyLawfulHandling publicReleaseThroughAccessibleChannel : Bool) : Bool :=
  !(violationFound) || (timelyLawfulHandling && publicReleaseThroughAccessibleChannel)
theorem placeNameEnforcementRequired (timelyLawfulHandling publicReleaseThroughAccessibleChannel : Bool) :
    placeNameEnforcement true timelyLawfulHandling publicReleaseThroughAccessibleChannel = true ↔ timelyLawfulHandling = true ∧ publicReleaseThroughAccessibleChannel = true := by
  simp [placeNameEnforcement, Bool.and_eq_true]
example : placeNameEnforcement true true true = true := by decide
example : placeNameEnforcement true false true = false := by decide
```

</details>

### [宁波市地理信息资源管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a)

索引公布日 2018-06-15，施行日 2018-09-01。

> 第八条　有关部门和单位应当按照地理信息资源目录，根据规定的职责分工，结合本级人民政府信息化发展规划和其他有关规划以及年度计划，编制地理信息数据年度采集计划，经征求本级政务信息资源主管部门和测绘地理信息主管部门意见后，向本级人民政府报告。法律、法规另有规定的，依照其规定执行。
> 市和区县（市）人民政府应当加强对地理信息数据年度采集计划中采集项目的统筹管理，避免重复采集。

[第 8 条 · 第一款年度采集计划的报告程序 · 查看 Lean 形式化](宁波市地理信息资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款年度采集计划的报告程序。通常程序要求报告前征求本级政务信息资源主管部门和测绘地理信息主管部门意见，法律法规另有规定时适用其规定 -/
def regularPlanConsultationComplete (alternativeRule informationAuthorityConsulted surveyingAuthorityConsulted : Bool) : Bool :=
  !alternativeRule && informationAuthorityConsulted && surveyingAuthorityConsulted

theorem bothAuthoritiesConsulted (information surveying : Bool) :
    regularPlanConsultationComplete false information surveying = true ↔
      information = true ∧ surveying = true := by
  cases information <;> cases surveying <;> decide

example : regularPlanConsultationComplete false true true = true := by decide
example : regularPlanConsultationComplete false true false = false := by decide
example : regularPlanConsultationComplete true true true = false := by decide
```

</details>

> 第二十二条　市和区县（市)人民政府以及有关部门和单位应当及时组织对地理信息资源开发利用、公共服务、产业促进绩效状况等进行全面评估或者委托第三方评估，征求社会公众意见，并根据评估结果完善地理信息资源服务机制，调整优化产业发展重点、政策和措施。

[第 22 条 · 评估路径、公众意见及后续调整 · 查看 Lean 形式化](宁波市地理信息资源管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评估路径、公众意见及后续调整。及时组织全面评估或委托第三方评估，并征求公众意见，按照评估结果完善服务机制及调整优化产业发展重点、政策和措施 -/
def evaluationProcessComplete
    (timelyFullEvaluation timelyThirdPartyEvaluation publicInput serviceUpdated industryAdjusted : Bool) : Bool :=
  (timelyFullEvaluation || timelyThirdPartyEvaluation) && publicInput && serviceUpdated && industryAdjusted

theorem thirdPartyStillRequiresPublicInput (ownEvaluation service industry : Bool) :
    evaluationProcessComplete ownEvaluation true false service industry = false := by
  decide +revert

example : evaluationProcessComplete false true true true true = true := by decide
example : evaluationProcessComplete true false true true false = false := by decide
```

</details>

### [宁波市城乡网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce)

索引公布日 2023-12-04，施行日 2024-04-01。

> 第四条　市和区（县、市）负责网格化服务管理工作的部门或者机构（以下简称网格化主管单位），承担网格化服务管理的组织协调、指挥调度、联动处置、跟踪反馈、监督检查、绩效考评、宣传引导等职责。
> 民政、农业农村、财政、人力资源和社会保障、公安、机构编制、信访、司法行政、应急管理、消防救援、教育、生态环境、卫生健康、综合行政执法、大数据等部门应当按照各自职责做好网格化服务管理工作。

[第 4 条 · 网格化主管单位的职责 · 查看 Lean 形式化](宁波市城乡网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化主管单位的职责。第一款列举组织协调、指挥调度、联动处置、跟踪反馈、监督检查、绩效考评和宣传引导等职责。此处检验七项列举职责的覆盖情况。 -/
def article4EnumeratedDutiesCovered (coordination dispatch linkedHandling feedback oversight assessment communication : Bool) : Bool :=
  coordination && dispatch && linkedHandling && feedback && oversight && assessment && communication

theorem article4_coverage_includes_feedback (coordination dispatch linkedHandling feedback oversight assessment communication : Bool)
    (h : article4EnumeratedDutiesCovered coordination dispatch linkedHandling feedback oversight assessment communication = true) :
    feedback = true := by
  simpa [article4EnumeratedDutiesCovered, Bool.and_eq_true] using (show feedback = true from by
    cases feedback <;> simp_all [article4EnumeratedDutiesCovered])

example : article4EnumeratedDutiesCovered true true true true true true true = true := by decide
example : article4EnumeratedDutiesCovered true true true false true true true = false := by decide
```

</details>

> 第九条　网格、微网格以及网格服务管理人员按照区域、类型等实行统一编码、动态调整。

[第 9 条 · 编码管理 · 查看 Lean 形式化](宁波市城乡网格化服务管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 编码管理。网格、微网格网格人员按区域、类型等统一编码和动态调整。 -/
def gridCodingArrangement (coversGrids coversMicrogrids coversGridStaff accountsForRegionAndType unifiedCoding dynamicAdjustments : Bool) : Bool :=
  coversGrids && coversMicrogrids && coversGridStaff && accountsForRegionAndType && unifiedCoding && dynamicAdjustments

theorem gridCodingArrangementIff (coversGrids coversMicrogrids coversGridStaff accountsForRegionAndType unifiedCoding dynamicAdjustments : Bool) :
    gridCodingArrangement coversGrids coversMicrogrids coversGridStaff accountsForRegionAndType unifiedCoding dynamicAdjustments = true ↔ coversGrids = true ∧ coversMicrogrids = true ∧ coversGridStaff = true ∧ accountsForRegionAndType = true ∧ unifiedCoding = true ∧ dynamicAdjustments = true := by
  simp [gridCodingArrangement, Bool.and_eq_true, and_assoc]

example : gridCodingArrangement true true true true true true = true := by decide
example : gridCodingArrangement false true true true true true = false := by decide
example : gridCodingArrangement true false true true true true = false := by decide
example : gridCodingArrangement true true false true true true = false := by decide
example : gridCodingArrangement true true true false true true = false := by decide
example : gridCodingArrangement true true true true false true = false := by decide
example : gridCodingArrangement true true true true true false = false := by decide
```

</details>

> 第十二条　对纳入清单的事项，有关单位应当会同同级网格化主管单位明确职责范围，确定人员进行业务指导或者共同办理，提供信息技术支持和必要经费等保障，并接受同级网格化主管单位的工作监督。
> 有关单位未落实前款规定的，同级网格化主管单位应当督促其改正；未改正的，按照相关规定对该清单事项作退出处理。

[第 12 条 · 清单事项未落实义务后的程序 · 查看 Lean 形式化](宁波市城乡网格化服务管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清单事项未落实义务后的程序。有关单位未落实清单事项相关义务时由同级网格化主管单位督促改正，未改正的按相关规定作退出处理。 -/
def article12ExitCondition (listed dutyUnfulfilled urgedToCorrect corrected : Bool) : Bool :=
  listed && dutyUnfulfilled && urgedToCorrect && !corrected

theorem article12_correction_blocks_exit (listed dutyUnfulfilled urgedToCorrect : Bool) :
    article12ExitCondition listed dutyUnfulfilled urgedToCorrect true = false := by
  simp [article12ExitCondition]

example : article12ExitCondition true true true false = true := by decide
example : article12ExitCondition true true false false = false := by decide
example : article12ExitCondition true true true true = false := by decide
```

</details>

### [宁波市城市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a)

索引公布日 2015-08-25。

> 第二十四条　非住宅房屋装修涉及房屋建筑主体和承重结构变动，或者超过设计标准加大房屋使用荷载的，房屋使用安全责任人应当在施工前委托原设计单位或者具有相应资质等级的设计单位提出设计方案，由具备相应专业施工资质的施工企业进行施工。
> 对区分所有权建筑物的非住宅房屋实施装修存在前款情形的，还应当经专有部分占本建筑物总面积三分之二以上的所有权人且占总人数三分之二以上的所有权人同意。

[第 24 条 · 第二款的装修同意门槛 · 查看 Lean 形式化](宁波市城市房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的装修同意门槛。区分所有权建筑物的非住宅装修符合第一款情形时，所有权人同意须同时达到专有部分面积和人数各三分之二 -/
def meetsRenovationConsentThreshold
    (approvedArea totalArea approvedOwners totalOwners : Nat) : Prop :=
  2 * totalArea ≤ 3 * approvedArea ∧ 2 * totalOwners ≤ 3 * approvedOwners

theorem renovationConsentRequiresBothThresholds
    {approvedArea totalArea approvedOwners totalOwners : Nat}
    (h : meetsRenovationConsentThreshold approvedArea totalArea approvedOwners totalOwners) :
    2 * totalArea ≤ 3 * approvedArea ∧ 2 * totalOwners ≤ 3 * approvedOwners := by
  exact h

example : meetsRenovationConsentThreshold 60 90 4 6 := by
  unfold meetsRenovationConsentThreshold
  decide

example : ¬ meetsRenovationConsentThreshold 60 90 3 6 := by
  unfold meetsRenovationConsentThreshold
  decide

example : ¬ meetsRenovationConsentThreshold 59 90 4 6 := by
  unfold meetsRenovationConsentThreshold
  decide
```

</details>

> 第二十九条　本条例所称的房屋安全鉴定，除另有规定外，是指依法设立的房屋安全鉴定机构对房屋使用安全状况进行鉴别和判定。

[第 29 条 · 房屋安全鉴定一般定义 · 查看 Lean 形式化](宁波市城市房屋使用安全管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋安全鉴定一般定义。如无另行规定，由依法设立的机构鉴别判定房屋使用安全。 -/
def defaultBuildingSafetyAssessment (exception lawfulAgency assessmentOfSafeUse : Bool) : Bool :=
  !exception && lawfulAgency && assessmentOfSafeUse
theorem defaultBuildingSafetyAssessmentIff (lawfulAgency assessmentOfSafeUse : Bool) :
    defaultBuildingSafetyAssessment false lawfulAgency assessmentOfSafeUse = true ↔
    lawfulAgency = true ∧ assessmentOfSafeUse = true := by
  simp [defaultBuildingSafetyAssessment, Bool.and_eq_true]
example : defaultBuildingSafetyAssessment false true true = true := by decide
example : defaultBuildingSafetyAssessment false false true = false := by decide
```

</details>

> 第三十九条　危险房屋解危可以采取加固处理、原址重建、成片改造等方式进行。
> 解危方案涉及多个房屋使用安全责任人的，由房屋使用安全责任人共同协商、决定。

[第 39 条 · 第二款的解危方案决定程序 · 查看 Lean 形式化](宁波市城市房屋使用安全管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的解危方案决定程序。方案涉及多个房屋使用安全责任人的，由各责任人共同协商、决定 -/
def meetsJointPlanProcedure
    (responsibleParties : Nat) (jointConsultation jointDecision : Bool) : Prop :=
  2 ≤ responsibleParties → jointConsultation = true ∧ jointDecision = true

theorem multiPartyPlanRequiresConsultationAndDecision
    {responsibleParties : Nat} {jointConsultation jointDecision : Bool}
    (h : meetsJointPlanProcedure responsibleParties jointConsultation jointDecision)
    (multiple : 2 ≤ responsibleParties) :
    jointConsultation = true ∧ jointDecision = true := h multiple

example : meetsJointPlanProcedure 2 true true := by
  unfold meetsJointPlanProcedure
  decide

example : ¬ meetsJointPlanProcedure 2 true false := by
  unfold meetsJointPlanProcedure
  decide

example : meetsJointPlanProcedure 1 false false := by
  unfold meetsJointPlanProcedure
  decide
```

</details>

### [宁波市城市排水和再生水利用条例](https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e)

索引公布日 2021-04-02，施行日 2021-07-01。

> 第二十五条　再生水供水管网到达区域内，在再生水水质符合用水标准的前提下，有下列情形的，应当优先使用再生水：
> （一）观赏性景观用水、湿地用水等景观环境用水；
> （二）冷却用水、洗涤用水、工艺用水等工业用水；
> （三）城市绿化、环境卫生、道路清扫、公厕冲洗等城市杂用水；
> （四）建筑施工、车辆冲洗等用水；
> （五）其他适宜使用再生水的情形。

[第 25 条 · 再生水优先使用 · 查看 Lean 形式化](宁波市城市排水和再生水利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再生水优先使用。管网到达且水质达标时，列举用途及其他适宜用途应优先使用再生水 -/
inductive WaterUse
  | landscape | industrial | municipal | constructionOrWashing | other (suitable : Bool)

def reclaimedWaterPriority (networkReach meetsStandard : Bool) (use : WaterUse) : Bool :=
  networkReach && meetsStandard &&
    (match use with
    | .other suitable => suitable
    | _ => true)

theorem noPriorityOutsideNetwork (meetsStandard : Bool) (use : WaterUse) :
    reclaimedWaterPriority false meetsStandard use = false := rfl

example : reclaimedWaterPriority true true .industrial = true := rfl
example : reclaimedWaterPriority true false .industrial = false := rfl
example : reclaimedWaterPriority true true (.other false) = false := rfl
```

</details>

> 第二十七条　排水设施的维护责任主体，按照下列规定确定，法律、法规另有规定的除外：
> （一）公共排水设施的维护，由排水主管部门依法确定的维护运营单位负责；
> （二）公共排水设施未办理移交手续的由建设单位负责，建设单位因撤销、注销等原因终止的，由承受其权利义务的单位负责，其权利义务无承受单位的，由原建设单位的主管部门依法确定维护责任主体；
> （三）专用排水设施的维护，由所有权人或者受其委托的管理人负责；其中，住宅小区的排水设施由业主或者受其委托的管理人负责；
> （四）产权不明或者难以确定责任主体的排水设施，由区县（市）排水主管部门会同所在地镇人民政府（街道办事处）确定维护责任主体。

[第 27 条 · 未移交公共排水设施的维护责任 · 查看 Lean 形式化](宁波市城市排水和再生水利用条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未移交公共排水设施的维护责任。在法律法规没有另作规定且适用未移交情形时，按建设单位存续与权利义务承受情况分配责任 -/
inductive BuilderStatus
  | operating | terminatedWithSuccessor | terminatedWithoutSuccessor

inductive MaintenanceOutcome
  | applyOtherLaw | builder | successor | designationByFormerBuilderAuthority

def untransferredMaintenance (otherLaw : Bool) (status : BuilderStatus) :
    MaintenanceOutcome :=
  if otherLaw then .applyOtherLaw
  else
    match status with
    | .operating => .builder
    | .terminatedWithSuccessor => .successor
    | .terminatedWithoutSuccessor => .designationByFormerBuilderAuthority

theorem noSuccessorRequiresDesignation :
    untransferredMaintenance false .terminatedWithoutSuccessor =
      .designationByFormerBuilderAuthority := rfl

example : untransferredMaintenance false .terminatedWithSuccessor = .successor := rfl
example : untransferredMaintenance true .terminatedWithoutSuccessor = .applyOtherLaw := rfl
```

</details>

### [宁波市城市更新条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3)

索引公布日 2026-06-12，施行日 2026-10-01。

> 第二十五条　对多个城市更新项目或者区域综合类城市更新项目，市、区（县、市）人民政府可以根据城市更新专项规划和片区策划，确定有关部门、街道办事处、镇（乡）人民政府、市场主体等，统筹推进更新意愿达成、资源整合、项目实施等工作。

[第 25 条 · 第二十五条统筹推进 · 查看 Lean 形式化](宁波市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十五条统筹推进。市、区（县、市）政府可以依据城市更新专项规划和片区策划对多个项目或者区域综合类项目确定统筹推进主体。 -/
def mayDesignateCoordinators (multipleProjects regionalComprehensive : Bool)
    (basedOnSpecialPlan basedOnAreaScheme : Bool) : Bool :=
  (multipleProjects || regionalComprehensive) && basedOnSpecialPlan && basedOnAreaScheme

theorem coordinationForEitherProjectScope (multipleProjects regionalComprehensive : Bool) :
    mayDesignateCoordinators multipleProjects regionalComprehensive true true =
      (multipleProjects || regionalComprehensive) := by
  simp [mayDesignateCoordinators]

example : mayDesignateCoordinators false true true true = true := by decide
example : mayDesignateCoordinators true false true false = false := by decide
example : mayDesignateCoordinators false false true true = false := by decide
```

</details>

> 第三十四条　城市更新中难以独立开发的边角地、夹心地、插花地等零星建设用地，符合国土空间规划和低效产业用地再开发条件的，经区（县、市）人民政府批准，可以和邻宗低效产业用地一并更新开发，按照低效用地有关规定办理供地手续。

[第 34 条 · 第三十四条零星建设用地并宗更新 · 查看 Lean 形式化](宁波市城市更新条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十四条零星建设用地并宗更新。难以独立开发的零星建设用地须符合国土空间规划和低效产业用地再开发条件，并取得区（县、市）政府批准，方可与邻宗低效产业用地一并更新。 -/
def mayJointlyRenew (scatteredParcel difficultToDevelopIndependently adjacentLowEfficiencyLand
    spatialPlanConforming meetsRedevelopmentConditions districtGovernmentApproved : Bool) : Bool :=
  scatteredParcel && difficultToDevelopIndependently && adjacentLowEfficiencyLand &&
    spatialPlanConforming && meetsRedevelopmentConditions && districtGovernmentApproved

theorem jointRenewalRequiresBothLandConditions (spatialPlanConforming meetsRedevelopmentConditions : Bool) :
    mayJointlyRenew true true true spatialPlanConforming meetsRedevelopmentConditions true =
      (spatialPlanConforming && meetsRedevelopmentConditions) := by
  simp [mayJointlyRenew]

example : mayJointlyRenew true true true true true true = true := by decide
example : mayJointlyRenew true true true true true false = false := by decide
example : mayJointlyRenew true true true false true true = false := by decide
```

</details>

> 第五十五条　本条例自2026年10月1日起施行。

[第 55 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [宁波市城市绿化条例](https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040)

索引公布日 2017-12-18，施行日 2018-03-01。

> 第十八条　除生产绿地外，建设单位应当委托具有相应资质的设计单位承担城市绿地建设工程的设计。
> 政府投资新建、改（扩）建城市绿地建设工程的，建设单位应当按照规定通过招标方式确定设计单位。
> 附属绿地建设工程应当与其主体工程同步规划、同步设计、同步实施。

[第 18 条 · 第二款设计招标 · 查看 Lean 形式化](宁波市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款设计招标。政府投资实施新建、改建或扩建的城市绿地建设工程应通过招标确定设计单位 -/
inductive GreenProjectKind where
  | newBuild | renovation | expansion | maintenance

def designTenderRequired (governmentFunded : Bool) (kind : GreenProjectKind) : Prop :=
  governmentFunded = true ∧
    (kind = .newBuild ∨ kind = .renovation ∨ kind = .expansion)

theorem designTenderCases (governmentFunded : Bool) (kind : GreenProjectKind) :
    designTenderRequired governmentFunded kind ↔
      (governmentFunded = true ∧ kind = .newBuild) ∨
      (governmentFunded = true ∧ kind = .renovation) ∨
      (governmentFunded = true ∧ kind = .expansion) := by
  unfold designTenderRequired
  constructor
  · rintro ⟨h, k | k | k⟩
    · exact Or.inl ⟨h, k⟩
    · exact Or.inr (Or.inl ⟨h, k⟩)
    · exact Or.inr (Or.inr ⟨h, k⟩)
  · rintro (⟨h, k⟩ | ⟨h, k⟩ | ⟨h, k⟩)
    · exact ⟨h, Or.inl k⟩
    · exact ⟨h, Or.inr (Or.inl k)⟩
    · exact ⟨h, Or.inr (Or.inr k)⟩

example : designTenderRequired true .expansion := ⟨rfl, Or.inr (Or.inr rfl)⟩
example : ¬ designTenderRequired false .newBuild := by
  intro h
  cases h.1
```

</details>

> 第四十三条　违反本条例第二十九条、第三十条的规定，擅自占用城市绿化规划用地、已建城市绿地或者改变其使用性质，或者临时占用城市绿地超过批准期限的，由城市绿化行政主管部门责令限期退还、恢复原状，可以处所占绿化用地面积的城市绿化补偿费一至五倍罚款；造成损失的，依法赔偿损失。

[第 43 条 · 可处罚款金额 · 查看 Lean 形式化](宁波市城市绿化条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可处罚款金额。以所占绿化用地面积对应的城市绿化补偿费为基数，适用一至五倍区间 -/
def occupationFineInRange (compensation fine : Nat) : Prop :=
  compensation ≤ fine ∧ fine ≤ 5 * compensation

theorem sixfoldOutsideOccupationFine (compensation : Nat) (positive : 0 < compensation) :
    ¬ occupationFineInRange compensation (6 * compensation) := by
  unfold occupationFineInRange
  omega

example : occupationFineInRange 100 500 := by
  unfold occupationFineInRange
  decide
example : ¬ occupationFineInRange 100 99 := by
  unfold occupationFineInRange
  decide
```

</details>

### [宁波市基层公共卫生服务条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37)

索引公布日 2024-04-10，施行日 2024-07-01。

> 第八条　工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等群团组织和志愿者协会、社会工作者协会、慈善组织等社会组织应当在各自章程规定的业务范围内，参与基层公共卫生服务相关工作。

[第 8 条 · 群团组织和社会组织的参与义务 · 查看 Lean 形式化](宁波市基层公共卫生服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 群团组织和社会组织的参与义务。参与事项须与基层公共卫生服务有关且在组织章程的业务范围内 -/
inductive CivicOrganization where
  | massOrganization | socialOrganization | other
  deriving DecidableEq
def participationDuty (organization : CivicOrganization)
    (serviceRelated withinCharter : Bool) : Bool :=
  (decide (organization = .massOrganization) || decide (organization = .socialOrganization))
    && serviceRelated && withinCharter

theorem participationDuty_iff (organization : CivicOrganization)
    (serviceRelated withinCharter : Bool) :
    participationDuty organization serviceRelated withinCharter = true ↔
      (organization = .massOrganization ∨ organization = .socialOrganization) ∧
        serviceRelated = true ∧ withinCharter = true := by
  cases organization <;> simp [participationDuty, Bool.and_eq_true]

example : participationDuty .socialOrganization true true = true := by decide
example : participationDuty .massOrganization true false = false := by decide
```

</details>

> 第三十五条　突发公共卫生事件发生时，基层医疗卫生机构应当在相关专业公共卫生机构指导下，按照职责参与公共卫生事件应急处理，采取必要的治疗、卫生防护和控制传播措施，并对被传染病病原体污染的场所、物品以及医疗废物，按照规定实施消毒和无害化处置。

[第 35 条 · 突发公卫事件行政职责 · 查看 Lean 形式化](宁波市基层公共卫生服务条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突发公卫事件行政职责。基层机构受专业机构指导，按职责应急处置，落实所需措施及污染物、医疗废物依法处理。模型核对职责合规。 -/
def primaryCareEmergencyGovernance (publicHealthEmergency primaryCareInstitution professionalPublicHealthGuidance participatesWithinMandate necessaryCareProtectionAndTransmissionControls lawfulDisinfectionAndHarmlessWasteHandling : Bool) : Bool :=
  !(publicHealthEmergency && primaryCareInstitution) || (professionalPublicHealthGuidance && participatesWithinMandate && necessaryCareProtectionAndTransmissionControls && lawfulDisinfectionAndHarmlessWasteHandling)
theorem primaryCareEmergencyGovernanceRequired (professionalPublicHealthGuidance participatesWithinMandate necessaryCareProtectionAndTransmissionControls lawfulDisinfectionAndHarmlessWasteHandling : Bool) :
    primaryCareEmergencyGovernance true true professionalPublicHealthGuidance participatesWithinMandate necessaryCareProtectionAndTransmissionControls lawfulDisinfectionAndHarmlessWasteHandling = true ↔ professionalPublicHealthGuidance = true ∧ participatesWithinMandate = true ∧ necessaryCareProtectionAndTransmissionControls = true ∧ lawfulDisinfectionAndHarmlessWasteHandling = true := by
  simp [primaryCareEmergencyGovernance, Bool.and_eq_true, and_assoc]
example : primaryCareEmergencyGovernance true true true true true true = true := by decide
example : primaryCareEmergencyGovernance true true false true true true = false := by decide
```

</details>

> 第三十八条　市和区（县、市）人民政府应当根据基层公共卫生事业发展和城乡居民公共卫生服务需要，合理配置基层医疗卫生机构中儿童保健、孕产保健、预防保健等公共卫生服务专业技术人员。
> 市和区（县、市）卫生健康、机构编制、人力资源和社会保障、财政等部门应当采取措施，加强基层医疗卫生机构队伍建设与保障：
> （一）按照规定标准落实基层医疗卫生机构编制配备并动态调整，盘活用好存量编制，优先保障基层医疗卫生机构中从事公共卫生服务的人员需求；
> （二）完善农村医疗卫生人才培养机制，支持农村定向医学生培养工作，对定向培养的医学生落实补助，做好就业安置以及履约管理；
> （三）在符合执业准入要求的前提下，可以放宽基层医疗卫生人员招聘报名条件；招聘全科、公共卫生、精神卫生等紧缺专业人员，难以形成竞争比例的，在报经有关部门审批核准后，可以按照实际报名人数组织招聘；
> （四）建立健全县乡村上下贯通的职业发展机制，支持区（县、市）对招聘引进的医疗卫生人员实行县管乡用、乡聘村用；推进市级医疗机构与基层医疗卫生机构医务人员双向流动，建立定期向乡村派驻医务人员工作机制，将基层医疗卫生机构服务经历纳入医务人员职称评定条件，并按照规定适当提高基层医疗卫生机构的中高级专业技术岗位比例；
> （五）建立健全基层医疗卫生机构医疗卫生人员培训制度，加大对村卫生室、社区卫生服务站医疗卫生人员的培训力度；
> （六）完善基层医疗卫生机构补偿补助机制，加大对基层医疗卫生人员激励力度，保障基层医疗卫生人员薪酬水平与县域医共体内部其他同等医疗卫生人员薪酬水平相衔接，在职称评定、职业发展、人才项目、评奖评优等方面给予扶持、倾斜。

[第 38 条 · 第二款第三项中按实际报名人数组织招聘 · 查看 Lean 形式化](宁波市基层公共卫生服务条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款第三项中按实际报名人数组织招聘。紧缺专业人员招聘难以形成竞争比例的，报经有关部门审批核准后可以按照实际报名人数组织招聘 -/
def actualApplicantCountPermitted (shortageSpecialty ratioHardToReach approved : Bool) : Bool :=
  shortageSpecialty && ratioHardToReach && approved

theorem actualApplicantCountPermitted_iff (shortageSpecialty ratioHardToReach approved : Bool) :
    actualApplicantCountPermitted shortageSpecialty ratioHardToReach approved = true ↔
      shortageSpecialty = true ∧ ratioHardToReach = true ∧ approved = true := by
  simp [actualApplicantCountPermitted, Bool.and_eq_true, and_assoc]

example : actualApplicantCountPermitted true true true = true := by decide
example : actualApplicantCountPermitted true true false = false := by decide
example : actualApplicantCountPermitted true false true = false := by decide
```

</details>

### [宁波市大气污染防治条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046)

索引公布日 2016-06-08。

> 第二十二条　本市积极参与长三角区域大气污染防治协作，逐步实现重大监测信息和污染防治技术共享，协商解决跨界大气污染纠纷，做好区域内大气污染防治工作，减少灰霾天气。

[第 22 条 · 长三角区域协作 · 查看 Lean 形式化](宁波市大气污染防治条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 长三角区域协作。参与区域协作，逐步共享监测信息和防治技术，协商跨界纠纷及防治灰霾。 -/
def yangtzeDeltaAirCooperation (regionalParticipation sharesMajorMonitoringInformation sharesPollutionControlTechnology resolvesCrossBoundaryDisputesByConsultation regionalPollutionPrevention reducesHaze : Bool) : Bool :=
  regionalParticipation && sharesMajorMonitoringInformation && sharesPollutionControlTechnology && resolvesCrossBoundaryDisputesByConsultation && regionalPollutionPrevention && reducesHaze

theorem yangtzeDeltaAirCooperationIff (regionalParticipation sharesMajorMonitoringInformation sharesPollutionControlTechnology resolvesCrossBoundaryDisputesByConsultation regionalPollutionPrevention reducesHaze : Bool) :
    yangtzeDeltaAirCooperation regionalParticipation sharesMajorMonitoringInformation sharesPollutionControlTechnology resolvesCrossBoundaryDisputesByConsultation regionalPollutionPrevention reducesHaze = true ↔ regionalParticipation = true ∧ sharesMajorMonitoringInformation = true ∧ sharesPollutionControlTechnology = true ∧ resolvesCrossBoundaryDisputesByConsultation = true ∧ regionalPollutionPrevention = true ∧ reducesHaze = true := by
  simp [yangtzeDeltaAirCooperation, Bool.and_eq_true, and_assoc]

example : yangtzeDeltaAirCooperation true true true true true true = true := by decide
example : yangtzeDeltaAirCooperation false true true true true true = false := by decide
example : yangtzeDeltaAirCooperation true false true true true true = false := by decide
example : yangtzeDeltaAirCooperation true true false true true true = false := by decide
example : yangtzeDeltaAirCooperation true true true false true true = false := by decide
example : yangtzeDeltaAirCooperation true true true true false true = false := by decide
example : yangtzeDeltaAirCooperation true true true true true false = false := by decide
```

</details>

> 第三十三条　本市优先发展轨道交通、公共汽车等公共交通，鼓励公民绿色出行,每年开展城市无车日活动。
> 国家机关、事业单位、国有企业和城市公共交通、环境卫生等行业应当推广使用新能源或者清洁能源机动车。鼓励其他单位和个人使用新能源或者清洁能源机动车。
> 本市每年新增或者更新的城市公共汽车中新能源或者清洁能源汽车的比例应当达到百分之五十以上，并逐步提高。

[第 33 条 · 第三款固定比例下限 · 查看 Lean 形式化](宁波市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款固定比例下限。以本市当年新增或者更新的城市公共汽车数为分母，新能源或者清洁能源汽车数按车辆去重合计 -/
def meetsMinimumBusShare (total qualifying : Nat) : Prop :=
  0 < total ∧ qualifying ≤ total ∧ total ≤ 2 * qualifying

theorem minimumShareAtHalf (half : Nat) (positive : 0 < half) :
    meetsMinimumBusShare (2 * half) half := by
  unfold meetsMinimumBusShare
  omega

example : meetsMinimumBusShare 10 5 := by
  unfold meetsMinimumBusShare
  decide

example : ¬ meetsMinimumBusShare 11 5 := by
  unfold meetsMinimumBusShare
  decide
```

</details>

> 第三十四条　公安、交通运输、环境保护、海事、市场监督管理、商务、农业、出入境检验检疫等部门根据各自职责，对机动车、船舶、非道路移动机械大气污染防治实施监督管理。

[第 34 条 · 移动源部门职责 · 查看 Lean 形式化](宁波市大气污染防治条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移动源部门职责。相关各部门按各自职权监督机动车、船舶和非道路移动机械的污染防治。 -/
def mobileAirSourceOversight (competentDepartment listedMobileSource overseesPollutionPrevention : Bool) : Bool :=
  !(competentDepartment && listedMobileSource) || (overseesPollutionPrevention)
theorem mobileAirSourceOversightRequired (overseesPollutionPrevention : Bool) :
    mobileAirSourceOversight true true overseesPollutionPrevention = true ↔ overseesPollutionPrevention = true := by
  simp [mobileAirSourceOversight]
example : mobileAirSourceOversight true true true = true := by decide
example : mobileAirSourceOversight true true false = false := by decide
```

</details>

> 第三十九条　环境保护、公安、交通运输、海事、海洋渔业等部门，应当加强对机动车、船舶污染物排放的监督检查，发现在用机动车、船舶污染物排放超过规定标准的，应当责令限期维修，经复检达标后方可使用。

[第 39 条 · 在用车船超标后的恢复使用条件 · 查看 Lean 形式化](宁波市大气污染防治条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在用车船超标后的恢复使用条件。对检查发现排放超标的在用机动车或船舶，模型只判断本条所设复检条件 -/
def resumptionBarredByArticle39 (inUseVehicleOrVessel excessFound reinspectionPassed : Bool) : Bool :=
  inUseVehicleOrVessel && excessFound && !reinspectionPassed

theorem failedReinspectionBarsResumption :
    resumptionBarredByArticle39 true true false = true := by
  rfl

example : resumptionBarredByArticle39 true true true = false := by
  rfl

example : resumptionBarredByArticle39 true false false = false := by
  rfl
```

</details>

### [宁波市学前教育促进条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5)

索引公布日 2012-04-09。

> 第九条　学前教育布点不足的已建成住宅小区，当地人民政府应当将中小学布局调整后的富余教育资源和其他资源进行统筹安排，置换、改造为学前教育设施。

[第 9 条 · 已建成住宅小区的学前教育设施补足 · 查看 Lean 形式化](宁波市学前教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建成住宅小区的学前教育设施补足。已建成且布点不足时，当地政府应统筹相关资源，并采取置换或改造措施 -/
def preschoolFacilityDutyMet
    (builtCommunity insufficientCoverage resourcesCoordinated replaced converted : Bool) : Bool :=
  !(builtCommunity && insufficientCoverage) ||
    (resourcesCoordinated && (replaced || converted))

theorem planningAloneInsufficient :
    preschoolFacilityDutyMet true true true false false = false := by
  decide

example : preschoolFacilityDutyMet true true true true false = true := by decide
example : preschoolFacilityDutyMet true true false true false = false := by decide
example : preschoolFacilityDutyMet false true false false false = true := by decide
```

</details>

> 第十一条　举办学前教育机构应当符合本地学前教育发展规划和布局专项规划，并具备下列条件：
> （一）有组织机构、章程和规范的名称；
> （二）有符合规定的场所、配套设施和从业人员；
> （三）有必备的办学资金和稳定的经费来源；
> （四）法律、法规规定的其他条件。

[第 11 条 · 举办学前教育机构的必要条件 · 查看 Lean 形式化](宁波市学前教育促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举办学前教育机构的必要条件。两个规划与四类办学条件须同时满足，四类条件分别按其所列要求合并判定 -/
def preschoolEstablishmentRequirements
    (developmentPlan layoutPlan organizationCharterName premisesFacilitiesStaff
     fundsAndStableFunding otherStatutoryConditions : Bool) : Bool :=
  developmentPlan && layoutPlan && organizationCharterName && premisesFacilitiesStaff &&
    fundsAndStableFunding && otherStatutoryConditions

theorem missingLayoutOrFundingPrecludesEstablishment
    (developmentPlan organizationCharterName premisesFacilitiesStaff
     fundsAndStableFunding otherStatutoryConditions layoutPlan : Bool) :
    preschoolEstablishmentRequirements developmentPlan false organizationCharterName
      premisesFacilitiesStaff fundsAndStableFunding otherStatutoryConditions = false ∧
    preschoolEstablishmentRequirements developmentPlan layoutPlan organizationCharterName
      premisesFacilitiesStaff false otherStatutoryConditions = false := by
  simp [preschoolEstablishmentRequirements, Bool.and_false]

example : preschoolEstablishmentRequirements true true true true true true = true := by decide
example : preschoolEstablishmentRequirements true false true true true true = false := by decide
example : preschoolEstablishmentRequirements true true true true true false = false := by decide
```

</details>

### [宁波市学校安全条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43)

索引公布日 2020-06-05，施行日 2020-06-05。

> 第二十三条　学校在暑假、寒假前应当组织人员进行全面安全检查，对学生进行安全教育。
> 学校在节假日应当安排人员值班，保护学校人员和财产安全。

[第 23 条 · 寒暑假前和节假日 · 查看 Lean 形式化](宁波市学校安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 寒暑假前和节假日。以假期阶段区分全面安全检查、安全教育和安排值班的要求 -/
inductive SchoolCalendarStage where
  | beforeSummerOrWinterBreak
  | holiday
  | other

def schoolCalendarCompliance (stage : SchoolCalendarStage)
    (inspection education staffOnDuty : Bool) : Bool :=
  match stage with
  | .beforeSummerOrWinterBreak => inspection && education
  | .holiday => staffOnDuty
  | .other => true

theorem beforeBreakRequiresBoth (inspection education staffOnDuty : Bool) :
    schoolCalendarCompliance .beforeSummerOrWinterBreak inspection education staffOnDuty = true ↔
      inspection = true ∧ education = true := by
  cases inspection <;> cases education <;> cases staffOnDuty <;> decide

example : schoolCalendarCompliance .holiday false false true = true := by decide
example : schoolCalendarCompliance .beforeSummerOrWinterBreak true false true = false := by decide
```

</details>

> 第四十七条　托儿所、幼儿园发生的幼儿安全事故，应当根据幼儿为完全无行为能力人的特点，参照本条例处理。
> 在学校注册的其他受教育者在学校管理范围内发生的学校安全事故，参照本条例处理。

[第 47 条 · 参照处理的两类事故 · 查看 Lean 形式化](宁波市学校安全条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照处理的两类事故。第一款针对托儿所或幼儿园的幼儿安全事故并要求考虑幼儿行为能力特点；第二款针对在学校注册的其他受教育者在学校管理范围内发生的学校安全事故 -/
inductive ReferenceDisposition where
  | noReference
  | reference
  | referenceWithChildCapacity
  deriving DecidableEq

def schoolAccidentReference (nurseryOrKindergartenChildAccident
    otherLearnerSchoolAccident registered inSchoolManagement : Bool) : ReferenceDisposition :=
  if nurseryOrKindergartenChildAccident then .referenceWithChildCapacity
  else if otherLearnerSchoolAccident && registered && inSchoolManagement then .reference
  else .noReference

theorem otherLearnerReferenceRequirements (registered inSchoolManagement : Bool) :
    schoolAccidentReference false true registered inSchoolManagement = .reference ↔
      registered = true ∧ inSchoolManagement = true := by
  cases registered <;> cases inSchoolManagement <;> decide

example : schoolAccidentReference true false false false = .referenceWithChildCapacity := by decide
example : schoolAccidentReference false true true false = .noReference := by decide
```

</details>

### [宁波市宗教活动场所管理办法](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef)

索引公布日 2021-08-12，施行日 2021-08-12。

> 第十四条　信教公民的集体宗教活动，一般应当在宗教活动场所内举行，由宗教活动场所、宗教团体或者宗教院校组织，由宗教教职人员或者符合本宗教规定的其他人员主持，按照教义教规进行。

[第 14 条 · 集体宗教活动通常安排 · 查看 Lean 形式化](宁波市宗教活动场所管理办法.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体宗教活动通常安排。一般在宗教场所内举行，由所列机构组织，由教职人员或符合宗教规则者主持，并按教义教规进行。 -/
def ordinaryCollectiveReligiousActivity (insideReligiousVenue organizedByEligibleReligiousBody presidedByQualifiedPerson observesDoctrineAndRules : Bool) : Bool :=
  insideReligiousVenue && organizedByEligibleReligiousBody && presidedByQualifiedPerson && observesDoctrineAndRules

theorem ordinaryCollectiveReligiousActivityIff (insideReligiousVenue organizedByEligibleReligiousBody presidedByQualifiedPerson observesDoctrineAndRules : Bool) :
    ordinaryCollectiveReligiousActivity insideReligiousVenue organizedByEligibleReligiousBody presidedByQualifiedPerson observesDoctrineAndRules = true ↔ insideReligiousVenue = true ∧ organizedByEligibleReligiousBody = true ∧ presidedByQualifiedPerson = true ∧ observesDoctrineAndRules = true := by
  simp [ordinaryCollectiveReligiousActivity, Bool.and_eq_true, and_assoc]

example : ordinaryCollectiveReligiousActivity true true true true = true := by decide
example : ordinaryCollectiveReligiousActivity false true true true = false := by decide
example : ordinaryCollectiveReligiousActivity true false true true = false := by decide
example : ordinaryCollectiveReligiousActivity true true false true = false := by decide
example : ordinaryCollectiveReligiousActivity true true true false = false := by decide
```

</details>

> 第十九条　宗教活动场所的财产和收入应当由相应的管理组织依法依规进行管理和使用，其他任何组织和个人不得非法侵占或者无偿调用。
> 宗教活动场所应当在每年第一季度向宗教事务部门报告上一年度的财务收支情况和接受、使用捐赠情况，并以适当方式向信教公民公布。

[第 19 条 · 第二款年度财务报告和公布 · 查看 Lean 形式化](宁波市宗教活动场所管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款年度财务报告和公布。报告应在第一季度提交主管部门，覆盖上年收支和捐赠接受使用情况，并适当向信教公民公布 -/
def AnnualDisclosure (month : Nat)
    (toDepartment previousYear finances donations publication : Prop) : Prop :=
  1 ≤ month ∧ month ≤ 3 ∧ toDepartment ∧ previousYear ∧
    finances ∧ donations ∧ publication

theorem annualDisclosureIncludesDonationsAndPublication {month : Nat}
    {toDepartment previousYear finances donations publication : Prop}
    (h : AnnualDisclosure month toDepartment previousYear finances donations publication) :
    donations ∧ publication :=
  h.2.2.2.2.2

example : AnnualDisclosure 3 True True True True True := by
  unfold AnnualDisclosure
  decide

example : ¬ AnnualDisclosure 4 True True True True True := by
  unfold AnnualDisclosure
  decide

example : ¬ AnnualDisclosure 2 True True True True False := by
  unfold AnnualDisclosure
  decide
```

</details>

> 第二十四条　需购买门票的宗教活动场所和内设有宗教活动场所的旅游景区（点），应当对前往宗教活动场所的以下人员免收门票，但旅游景区（点）内提供索道、观光车、游艇等服务项目的费用可以不予免除：
> （一）该宗教活动场所内的宗教教职人员及其工作人员；
> （二）同一宗教的宗教教职人员；
> （三）国家规定应当免收门票的其他人员。

[第 24 条 · 门票减免及景区服务费例外 · 查看 Lean 形式化](宁波市宗教活动场所管理办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 门票减免及景区服务费例外。收费场所或内设场所的景区对前往场所的三类人员免收门票，景区另行提供的服务费用可不免 -/
inductive VenueCharge where
  | admission
  | scenicService

def WaiverRequired (charge : VenueCharge)
    (ticketedVenue visiting localWorker sameReligionClergy nationalExemption : Bool) : Bool :=
  match charge with
  | .admission =>
    ticketedVenue && visiting && (localWorker || sameReligionClergy || nationalExemption)
  | .scenicService => false

theorem nationalExemptionAppliesToAdmission (localWorker sameReligionClergy : Bool) :
    WaiverRequired .admission true true localWorker sameReligionClergy true = true ∧
    WaiverRequired .scenicService true true localWorker sameReligionClergy true = false := by
  cases localWorker <;> cases sameReligionClergy <;> decide

example : WaiverRequired .admission true true false true false = true := rfl
example : WaiverRequired .admission true false true false false = false := rfl
```

</details>

### [宁波市居家养老服务条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec)

索引公布日 2018-04-28，施行日 2018-10-01。

> 第十六条　居家养老服务用房的设置，应当满足通风、采光、消防安全等条件，方便老年人出入。

[第 16 条 · 所列设置条件 · 查看 Lean 形式化](宁波市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列设置条件。设置居家养老服务用房须兼具通风、采光、消防安全和便于老年人出入 -/
def premisesListedConditions (ventilation light fireSafety accessible : Bool) : Prop :=
  ventilation = true ∧ light = true ∧ fireSafety = true ∧ accessible = true

theorem premises_require_access {v l f a : Bool}
    (h : premisesListedConditions v l f a) : a = true :=
  h.2.2.2

example : premisesListedConditions true true true true := by
  unfold premisesListedConditions
  decide

example : ¬ premisesListedConditions true false true true := by
  unfold premisesListedConditions
  decide
```

</details>

> 第二十九条　居家养老服务机构使用水、电、燃气、有线电视、固定电话、宽带网络等，有关单位应当按照不高于居民用户标准收取费用。
> 前款规定的价格优惠政策适用于民政部门认定的居家养老服务机构，不适用于居家养老服务机构将房屋出租、出借给从事其他经营活动的单位或者个人。

[第 29 条 · 收费优惠的适用和上限 · 查看 Lean 形式化](宁波市居家养老服务条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费优惠的适用和上限。经民政部门认定的机构适用居民收费上限，出租或出借给他人从事其他经营活动时排除优惠 -/
def coveredServiceCharge (recognized rentedForOtherBusiness lentForOtherBusiness : Bool)
    (charge residentialRate : Nat) : Prop :=
  recognized = true ∧ rentedForOtherBusiness = false ∧
    lentForOtherBusiness = false ∧ charge ≤ residentialRate

theorem eligible_charge_at_most_residential {r rent lend : Bool} {charge rate : Nat}
    (h : coveredServiceCharge r rent lend charge rate) : charge ≤ rate :=
  h.2.2.2

example : coveredServiceCharge true false false 20 20 := by
  unfold coveredServiceCharge
  decide

example : ¬ coveredServiceCharge true true false 19 20 := by
  unfold coveredServiceCharge
  decide

example : ¬ coveredServiceCharge true false false 21 20 := by
  unfold coveredServiceCharge
  decide
```

</details>

### [宁波市工会劳动保障法律监督条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded)

索引公布日 2006-12-11。

> 第十一条　工会劳动保障法律监督员应当熟悉劳动保障法律法规，具有履行职责所需的政策水平和工作能力，奉公守法，清正廉洁，热心为职工群众服务，并接受必要的培训。

[第 11 条 · 监督员资格与培训 · 查看 Lean 形式化](宁波市工会劳动保障法律监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督员资格与培训。将法律知识、履职能力、行为要求、服务意愿和培训分别记录。 -/
def qualified (lawKnowledge policyLevel workAbility lawful integrity service training : Bool) : Bool :=
  lawKnowledge && policyLevel && workAbility && lawful && integrity && service && training

theorem trainingRequired (knowledge policy ability lawful integrity service : Bool) :
    qualified knowledge policy ability lawful integrity service false = false := by
  simp [qualified]

example : qualified true true true true true true true = true := by decide
example : qualified true true true true true true false = false := by decide
```

</details>

> 第二十五条　工会及其劳动保障法律监督委员会对有违反劳动保障法律、法规、规章行为，又拒不改正的用人单位，可以通过新闻媒体进行披露、批评，有关新闻单位应当予以支持。

[第 25 条 · 新闻媒体披露与支持 · 查看 Lean 形式化](宁波市工会劳动保障法律监督条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新闻媒体披露与支持。工会及其监督委员会对违法且拒不改正的用人单位有权通过媒体披露、批评，有关新闻单位应予支持。 -/
def mayDisclose (unionOrCommittee employerViolates refusesCorrection : Bool) : Bool :=
  unionOrCommittee && employerViolates && refusesCorrection

def mediaMustSupport (relevantMedia permittedDisclosure : Bool) : Bool :=
  relevantMedia && permittedDisclosure

theorem refusalRequired (supervisor violation : Bool) :
    mayDisclose supervisor violation false = false := by
  simp [mayDisclose]

example : mediaMustSupport true (mayDisclose true true true) = true := by decide
example : mediaMustSupport true (mayDisclose true true false) = false := by decide
```

</details>

### [宁波市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c)

索引公布日 2019-08-20，施行日 2019-08-20。

> 第二十七条　道路上行驶的机动车辆，应当保持外形完好、整洁。
> 装载砂石、渣土、水泥等散装货物和液体、垃圾、粪便的车辆应当采取密闭、覆盖等措施，不得泄漏、散落、飞扬或者带泥运行。

[第 27 条 · 第二款 · 查看 Lean 形式化](宁波市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。特定货物运输须采取密闭、覆盖等措施，且不得出现泄漏、散落、飞扬或带泥运行 -/
def cleanCargoTransport (protects leaks scatters blows carriesMud : Bool) : Bool :=
  protects && !leaks && !scatters && !blows && !carriesMud

theorem coveredLoadFailure (leaks scatters blows carriesMud : Bool)
    (h : leaks || scatters || blows || carriesMud) :
    cleanCargoTransport true leaks scatters blows carriesMud = false := by
  cases leaks <;> cases scatters <;> cases blows <;> cases carriesMud <;>
    simp_all [cleanCargoTransport]

example : cleanCargoTransport true false false false false = true := rfl
example : cleanCargoTransport true false true false false = false := rfl
```

</details>

> 第三十一条　户外广告设施设置人应当与户外广告设施载体的所有权人签订户外广告设施载体使用协议，依法取得设施载体使用权。户外广告设施载体使用协议不得违反户外广告设施设置规划的要求和本条例关于禁止设置户外广告设施情形的规定。
> 利用政府性资金投资建设的公共场地、公共设施等载体设置户外商业广告设施的，其载体使用权应当依法通过招标、拍卖等方式取得，具体办法由市人民政府另行制定。

[第 31 条 · 第二款 · 查看 Lean 形式化](宁波市市容和环境卫生管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。政府性资金投资建设的公共载体用于设置户外商业广告设施时，载体使用权须依法经招标、拍卖等方式取得 -/
def advertisingAwardRequirement (publiclyFunded publicCarrier commercialOutdoor lawfulAward : Bool) :
    Bool :=
  !(publiclyFunded && publicCarrier && commercialOutdoor) || lawfulAward

theorem publicCommercialAdvertisingRequiresLawfulAward (lawfulAward : Bool) :
    advertisingAwardRequirement true true true lawfulAward = lawfulAward := by
  rfl

example : advertisingAwardRequirement true true true true = true := rfl
example : advertisingAwardRequirement true true true false = false := rfl
```

</details>

### [宁波市市政设施管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e)

索引公布日 2016-01-13。

> 第十一条　城市供水、排水、供电、供气、供热、消防、防洪、通信、园林绿化、道路交通管理、公共交通管理等依附于城市道路、桥涵设置的各种管线、杆线的建设计划，应当与市政设施专项规划和年度建设计划相协调,坚持先地下后地上的原则，与城市道路、桥涵建设同步实施。

[第 11 条 · 依附城市道路或桥涵的管线、杆线建设计划 · 查看 Lean 形式化](宁波市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依附城市道路或桥涵的管线、杆线建设计划。专项规划和年度计划均须协调，并实行先地下后地上与同步建设 -/
def article11Compliant (specialPlan annualPlan undergroundFirst synchronized : Bool) : Bool :=
  specialPlan && annualPlan && undergroundFirst && synchronized

theorem Article11RequiresSynchronization (specialPlan annualPlan undergroundFirst : Bool) :
    article11Compliant specialPlan annualPlan undergroundFirst false = false := by
  simp [article11Compliant]

example : article11Compliant true true true true = true := rfl
example : article11Compliant true false true true = false := rfl
```

</details>

> 第五十四条　城市规划区外建制镇的市政设施管理是否适用本条例，由市、县（市）区人民政府决定。

[第 54 条 · 城市规划区外建制镇的市政设施管理 · 查看 Lean 形式化](宁波市市政设施管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市规划区外建制镇的市政设施管理。在该范围内依有权的市、县（市）区人民政府决定判断是否适用 -/
def article54Applies (outsidePlan statutoryTown competentGovernmentApplies : Bool) : Bool :=
  outsidePlan && statutoryTown && competentGovernmentApplies

theorem Article54RespectsNegativeDecision :
    article54Applies true true false = false := rfl

example : article54Applies true true true = true := rfl
example : article54Applies true false true = false := rfl
```

</details>

### [宁波市广播电视管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083)

索引公布日 2018-04-28，施行日 2018-06-01。

> 第三条　广播电视管理应当坚持为人民服务、为社会主义服务的方向，坚持正确的舆论导向，丰富人民群众精神文化生活，弘扬社会主义核心价值观。

[第 3 条 · 广播电视管理的文化服务要求 · 查看 Lean 形式化](宁波市广播电视管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 广播电视管理的文化服务要求。将丰富群众精神文化生活与弘扬社会主义核心价值观作为同时适用的管理要求。 -/
def culturalServiceGoals (enrichPublicCulturalLife promoteCoreValues : Bool) : Bool :=
  enrichPublicCulturalLife && promoteCoreValues

theorem culturalServiceGoals_require_both (life values : Bool) :
    culturalServiceGoals life values = true ↔ life = true ∧ values = true := by
  cases life <;> cases values <;> decide

example : culturalServiceGoals true true = true := by decide
example : culturalServiceGoals true false = false := by decide
example : culturalServiceGoals false true = false := by decide
```

</details>

> 第二十八条　广播电视网络运营单位提供收费服务或者免费使用服务的，应当在合同期满前十五日内向用户作出明确提示，由用户确认是否延续服务。未经用户确认延续提供服务的，广播电视网络运营单位对延续提供的服务不得收取费用。

[第 28 条 · 广播电视网络服务合同到期与续费 · 查看 Lean 形式化](宁波市广播电视管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 广播电视网络服务合同到期与续费。收费或免费使用服务都须在合同期满前十五日内明确提示，延续服务未经用户确认的不得收取费用。 -/
def timelyExpirationNotice (clear : Bool) (daysBeforeExpiration : Nat) : Prop :=
  clear = true ∧ 1 ≤ daysBeforeExpiration ∧ daysBeforeExpiration ≤ 15

def continuationChargeBar (continued userConfirmed : Bool) : Bool :=
  continued && !userConfirmed

theorem unconfirmedContinuation_bars_charge (confirmed : Bool) :
    continuationChargeBar true confirmed = true ↔ confirmed = false := by
  cases confirmed <;> decide

example : timelyExpirationNotice true 15 := by unfold timelyExpirationNotice; decide
example : ¬ timelyExpirationNotice true 16 := by unfold timelyExpirationNotice; decide
example : ¬ timelyExpirationNotice false 10 := by unfold timelyExpirationNotice; decide
example : continuationChargeBar true false = true := by decide
example : continuationChargeBar true true = false := by decide
```

</details>

### [宁波市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd)

索引公布日 2022-03-30，施行日 2022-07-01。

> 第二十五条　已取得核准文件的建设工程垃圾运输单位，应当按照经备案的建设工程垃圾处理方案，向所在地公安机关交通管理部门申请核定运输时间、路线。
> 公安机关交通管理部门应当将核定的建设工程垃圾运输时间、路线以及车辆号牌，推送至建筑垃圾管理服务信息平台。
> 装修垃圾运输单位应当将装修垃圾产生源头、运输时间和资源化利用场所等信息及时在建筑垃圾管理服务信息平台登记。

[第 25 条 · 第一款运输时间、路线核定申请 · 查看 Lean 形式化](宁波市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款运输时间、路线核定申请。已取得核准文件的建设工程垃圾运输单位应按备案方案向所在地公安交管部门申请核定时间和路线。 -/
def transportApplicationApplies (constructionWasteCarrier approvalDocument : Bool) : Bool :=
  constructionWasteCarrier && approvalDocument

def transportApplicationMeetsConditions
    (followsFiledPlan localTrafficAuthority seeksTime seeksRoute : Bool) : Bool :=
  followsFiledPlan && localTrafficAuthority && seeksTime && seeksRoute

def transportApplicationObligationMet
    (constructionWasteCarrier approvalDocument followsFiledPlan localTrafficAuthority
      seeksTime seeksRoute : Bool) : Bool :=
  !transportApplicationApplies constructionWasteCarrier approvalDocument ||
    transportApplicationMeetsConditions followsFiledPlan localTrafficAuthority seeksTime seeksRoute

theorem transportApplicationFields
    (plan authority time route : Bool) :
    transportApplicationObligationMet true true plan authority time route = true ↔
      plan = true ∧ authority = true ∧ time = true ∧ route = true := by
  cases plan <;> cases authority <;> cases time <;> cases route <;> decide

example : transportApplicationObligationMet true true true true true true = true := rfl
example : transportApplicationObligationMet true true true true true false = false := rfl
example : transportApplicationObligationMet true true true false true true = false := rfl
```

</details>

> 第三十九条　市容环境卫生、住房和城乡建设、交通运输、综合行政执法、经济和信息化等部门应当根据公共信用信息管理相关规定，按照各自职责，对施工单位、运输单位、资源化利用企业等单位违反本条例和相关法律、法规等信息依法进行记录，并加强监管，依法实施惩戒。

[第 39 条 · 违反条例或相关法律法规的信息记录与监管 · 查看 Lean 形式化](宁波市建筑垃圾管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反条例或相关法律法规的信息记录与监管。有关部门依公共信用信息规定和职责依法记录所列类型单位的违法信息，并加强监管和依法实施惩戒。 -/
def creditDutiesApply (inDepartmentRemit coveredEntity violation : Bool) : Bool :=
  inDepartmentRemit && coveredEntity && violation

def creditDutiesMet (inDepartmentRemit coveredEntity violation
    lawfulRecord strongerOversight lawfulDiscipline : Bool) : Bool :=
  !creditDutiesApply inDepartmentRemit coveredEntity violation ||
    (lawfulRecord && strongerOversight && lawfulDiscipline)

theorem creditDutiesAllRequired (record oversight discipline : Bool) :
    creditDutiesMet true true true record oversight discipline = true ↔
      record = true ∧ oversight = true ∧ discipline = true := by
  cases record <;> cases oversight <;> cases discipline <;> decide

example : creditDutiesMet true true true true true true = true := rfl
example : creditDutiesMet true true true true false true = false := rfl
example : creditDutiesMet true true true true true false = false := rfl
```

</details>

### [宁波市征收集体所有土地房屋补偿条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d)

索引公布日 2025-12-08，施行日 2026-06-01。

> 第三十条　被补偿人的可安置面积依照本条例第二十四条认定的征地房屋补偿信息确定，但每户可安置面积最高不超过建筑面积二百五十平方米的高限安置标准。
> 区（县、市）人民政府按照每户可安置人口人均建筑面积不少于四十平方米确定低限安置标准。每户可安置人口被征地住宅用房人均建筑面积低于低限安置标准的，按照低限安置标准确定可安置面积，可以不受高限安置标准限制。

[第 30 条 · 第三十条低限例外 · 查看 Lean 形式化](宁波市征收集体所有土地房屋补偿条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十条低限例外。按家庭人均建筑面积判断是否适用低限，例外分支允许突破二百五十平方米 -/
def settlementArea (recognized people localMinimum : Nat) : Nat :=
  if recognized < people * localMinimum then people * localMinimum
  else min recognized 250

theorem areaBelowMinimum (recognized people localMinimum : Nat)
    (h : recognized < people * localMinimum) :
    settlementArea recognized people localMinimum = people * localMinimum := by
  simp [settlementArea, h]

example : settlementArea 280 8 40 = 320 := by decide
example : settlementArea 280 2 40 = 250 := by decide
```

</details>

> 第四十五条　住宅用房被补偿人选择货币补偿方式的，应当根据临时安置费标准，给予其六个月的临时安置费补助；选择提供安置房、迁建安置方式并自行安排过渡的，除给予本条例第三十七条规定的临时安置费外，应当再分别给予其六个月、十二个月的临时安置费补助。

[第 45 条 · 第四十五条补助月数 · 查看 Lean 形式化](宁波市征收集体所有土地房屋补偿条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十五条补助月数。按住宅补偿方式和自行过渡情况确定补助月数 -/
inductive ResidentialCompensation where
  | money | replacementHousing | relocation

def subsidyMonths (method : ResidentialCompensation) (selfArranged : Bool) : Option Nat :=
  match method, selfArranged with
  | .money, _ => some 6
  | .replacementHousing, true => some 6
  | .relocation, true => some 12
  | _, false => none

theorem relocationAddsSixMonths :
    subsidyMonths .relocation true =
      (subsidyMonths .replacementHousing true).map (· + 6) := by rfl

example : subsidyMonths .money false = some 6 := by decide
example : subsidyMonths .relocation false = none := by decide
```

</details>

### [宁波市志愿服务条例](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca)

索引公布日 2021-12-03，施行日 2022-03-01。

> 第十一条　志愿者可以自行或者通过志愿服务组织、志愿服务团队，在统一的志愿服务数字化系统进行注册。志愿者提供的个人基本信息应当真实、准确、完整。
> 志愿服务组织、志愿服务团队应当为志愿者提供注册服务。未经志愿者本人同意，不得公开或者向第三方提供志愿者个人信息，法律、法规另有规定的除外。

[第 11 条 · 个人信息提供 · 查看 Lean 形式化](宁波市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人信息提供。公开或向第三方提供个人信息时，取得同意或有法定例外才通过此条检查。 -/
def disclosurePasses (isPublic toThirdParty consent legalException : Bool) : Bool :=
  !(isPublic || toThirdParty) || consent || legalException

theorem thirdPartyDisclosureNeedsConsent (isPublic consent : Bool) :
    disclosurePasses isPublic true consent false = consent := by
  cases isPublic <;> cases consent <;> decide

example : disclosurePasses true false false true = true := by decide
example : disclosurePasses false true false false = false := by decide
```

</details>

> 第二十八条　每年三月为全市志愿服务主题月，集中开展志愿服务文化宣传、志愿服务活动推广和成果展示等工作。
> 市和区县（市）应当培育和发展具有地域特色的志愿服务文化，弘扬奉献、友爱、互助、进步的志愿服务精神，选树志愿服务先进典型，推进文明宁波、爱心宁波建设。

[第 28 条 · 主题月集中工作 · 查看 Lean 形式化](宁波市志愿服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主题月集中工作。三月主题月的集中工作包括文化宣传、活动推广和成果展示。 -/
def themeMonthWork (month : Nat) (publicity promotion showcase : Bool) : Bool :=
  (month == 3) && publicity && promotion && showcase

theorem themeMonthWorkOccursInMarch (month : Nat) (publicity promotion showcase : Bool)
    (h : themeMonthWork month publicity promotion showcase = true) : month = 3 := by
  simp only [themeMonthWork, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1

example : themeMonthWork 3 true true true = true := by decide
example : themeMonthWork 3 true true false = false := by decide
```

</details>

### [宁波市慈善事业促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff)

索引公布日 2024-12-26，施行日 2025-03-01。

> 第三条　市和区（县、市）人民政府应当将慈善事业纳入国民经济和社会发展规划纲要，统筹、协调、督促和指导有关部门做好慈善事业的扶持发展和规范管理工作，制定相关政策措施，建立健全由民政部门牵头、相关单位参加的慈善工作协调机制，促进慈善事业发展。

[第 3 条 · 慈善工作协调机制 · 查看 Lean 形式化](宁波市慈善事业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 慈善工作协调机制。在市和区（县、市）政府建立的协调机制中，民政部门牵头，相关单位参加 -/
def charityCoordinationOrganized (civilAffairsLeads relevantUnitsParticipate : Bool) : Bool :=
  civilAffairsLeads && relevantUnitsParticipate

theorem charityCoordinationRequiresBoth (leads participates : Bool)
    (h : charityCoordinationOrganized leads participates = true) :
    leads = true ∧ participates = true := by
  cases leads <;> cases participates <;> simp_all [charityCoordinationOrganized]

example : charityCoordinationOrganized true true = true := by decide
example : charityCoordinationOrganized true false = false := by decide
example : charityCoordinationOrganized false true = false := by decide
```

</details>

> 第二十八条　本市建立健全政府救助与慈善帮扶衔接工作机制，推动政府救助与慈善帮扶信息共享、供需对接、资源互补。
> 民政、残疾人联合会等单位对不符合政府救助条件的困难人员或者政府救助后生活仍有困难的人员，在征得其同意的前提下，应当将有关信息提供给慈善组织。
> 慈善组织发现可能符合政府救助条件但未获得相应救助的生活困难人员，可以协助其向有关部门提出救助申请。

[第 28 条 · 政府救助信息转介 · 查看 Lean 形式化](宁波市慈善事业促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府救助信息转介。民政、残联等单位向慈善组织提供有关信息须经本人同意，困难人员不符合政府救助条件或者经政府救助后生活仍有困难 -/
def owesCharityReferral
    (consents ineligibleForGovernmentAid hardshipAfterGovernmentAid : Bool) : Bool :=
  consents && (ineligibleForGovernmentAid || hardshipAfterGovernmentAid)

theorem charityReferralRequiresConsent (ineligible stillInHardship : Bool) :
    owesCharityReferral false ineligible stillInHardship = false := rfl

example : owesCharityReferral true true false = true := by decide
example : owesCharityReferral true false true = true := by decide
example : owesCharityReferral false true true = false := by decide
example : owesCharityReferral true false false = false := by decide
```

</details>

### [宁波市慈城古县城保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8)

索引公布日 2010-08-11。

> 第十一条　在核心保护区内不得进行与古县城保护无关的新建、改建、扩建活动；但是，新建、改建、扩建必要的基础设施和公共服务设施除外。
> 在风貌协调区内新建、改建、扩建建（构）筑物，其高度、体量、外观形象及色彩应当与古县城风貌相协调。现有与古县城风貌不相协调的建（构）筑物应当予以逐步改造或者拆除。
> 在建设控制区内的各项建设，应当与古县城风貌相协调。

[第 11 条 · 核心保护区内新建、改建与扩建活动 · 查看 Lean 形式化](宁波市慈城古县城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护区内新建、改建与扩建活动。与古县城保护无关的活动原则上禁止，必要基础设施和公共服务设施属于例外 -/
def coreConstructionProhibited (inCore coveredActivity relatedToProtection
    necessaryInfrastructure necessaryPublicServiceFacility : Bool) : Bool :=
  inCore && coveredActivity && !relatedToProtection &&
    !(necessaryInfrastructure || necessaryPublicServiceFacility)

theorem necessaryFacilityException (inCore coveredActivity relatedToProtection
    necessaryInfrastructure necessaryPublicServiceFacility : Bool)
    (h : (necessaryInfrastructure || necessaryPublicServiceFacility) = true) :
    coreConstructionProhibited inCore coveredActivity relatedToProtection
      necessaryInfrastructure necessaryPublicServiceFacility = false := by
  simp [coreConstructionProhibited, h]

example : coreConstructionProhibited true true false false false = true := rfl
example : coreConstructionProhibited true true false false true = false := rfl
```

</details>

> 第三十一条　 利用慈城古县城开展大型群众性活动、影视拍摄活动应当依法报有关部门批准，有关部门在批准前应当征求慈城古县城保护管理机构的意见。

[第 31 条 · 利用古县城开展大型群众性活动和影视拍摄 · 查看 Lean 形式化](宁波市慈城古县城保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用古县城开展大型群众性活动和影视拍摄。符合活动条件时须依法报有关部门批准，批准前须征求保护管理机构意见 -/
def heritageEventRequirements (usesAncientCounty largePublicEvent filming : Bool) :
    Bool × Bool :=
  let covered := usesAncientCounty && (largePublicEvent || filming)
  (covered, covered)

theorem coveredActivityRequiresBothSteps (largePublicEvent filming : Bool)
    (h : (largePublicEvent || filming) = true) :
    heritageEventRequirements true largePublicEvent filming = (true, true) := by
  simp [heritageEventRequirements, h]

example : heritageEventRequirements true false true = (true, true) := rfl
example : heritageEventRequirements false true true = (false, false) := rfl
```

</details>

### [宁波市房地产中介服务条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c)

索引公布日 2004-08-20。

> 第十三条　房地产中介合同未能履行或未能完全履行，中介服务机构不能收取或不能全额收取中介服务费，但因委托人过错造成的除外。
> 由于中介人员过错造成委托人经济损失的，由该中介服务机构承担赔偿责任，该机构可以对中介人员追偿。

[第 13 条 · 第一款 · 查看 Lean 形式化](宁波市房地产中介服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。按履行程度和委托人过错区分收费限制 -/
inductive Performance where
  | none | incomplete | complete

inductive FeeRestriction where
  | noFee | noFullFee | unrestrictedByThisClause
  deriving DecidableEq

def feeRestriction (performance : Performance) (causedByClientFault : Bool) :
    FeeRestriction :=
  match causedByClientFault, performance with
  | false, .none => .noFee
  | false, .incomplete => .noFullFee
  | _, _ => .unrestrictedByThisClause

theorem partialPerformancePrecludesFullFee :
    feeRestriction .incomplete false = .noFullFee := rfl

example : feeRestriction .none false = .noFee := rfl
example : feeRestriction .incomplete true = .unrestrictedByThisClause := rfl
example : feeRestriction .complete false = .unrestrictedByThisClause := rfl
```

</details>

> 第十四条　中介服务机构根据房地产中介合同为当事人提供中介服务后，当事人之间是否履约，不影响中介服务机构收取中介服务费，但中介服务机构与当事人另有约定的除外。

[第 14 条 · 中介服务费 · 查看 Lean 形式化](宁波市房地产中介服务条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中介服务费。依合同已提供服务，中介收取服务费不受当事人履约影响；另有约定从其约定。 -/
def brokerageFeeDefaultApplies (serviceProvided alternativeAgreement : Bool) : Bool :=
  serviceProvided && !alternativeAgreement
theorem defaultBrokerageFeeEligibility (serviceProvided : Bool) :
    brokerageFeeDefaultApplies serviceProvided false = true ↔ serviceProvided = true := by
  simp [brokerageFeeDefaultApplies]
example : brokerageFeeDefaultApplies true false = true := by decide
example : brokerageFeeDefaultApplies true true = false := by decide
```

</details>

> 第十五条　中介服务机构与当事人签订房地产中介合同后，转委托他人代理的，应当征得当事人的同意，并不得增收中介服务费。

[第 15 条 · 签约后的转委托 · 查看 Lean 形式化](宁波市房地产中介服务条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 签约后的转委托。转委托须取得当事人同意，并且不得增收服务费 -/
def delegationCompliant (consent : Bool) (additionalFee : Nat) : Prop :=
  consent = true ∧ additionalFee = 0

theorem delegationRequiresConsentAndNoIncrease (consent : Bool)
    (additionalFee : Nat) (compliant : delegationCompliant consent additionalFee) :
    consent = true ∧ additionalFee = 0 := compliant

example : delegationCompliant true 0 := ⟨rfl, rfl⟩
example : ¬ delegationCompliant false 0 := by
  intro compliant
  cases compliant.1
example : ¬ delegationCompliant true 1 := by
  intro compliant
  cases compliant.2
```

</details>

### [宁波市教育督导条例](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d)

索引公布日 2021-12-03，施行日 2022-03-01。

> 第十条　教育督导机构应当对本行政区域内校外培训机构等其他教育机构的下列事项每年至少实施一次专项督导：
> （一）办学资质和教师资格；
> （二）办学场所和设施的安全；
> （三）培训合同的签订、履行以及培训的内容；
> （四）费用的收取、退还；
> （五）广告宣传的真实性、合法性；
> （六）在职教师在培训机构兼职情况；
> （七）其他应当督导的事项。

[第 10 条 · 辖区内其他教育机构的专项督导频次 · 查看 Lean 形式化](宁波市教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辖区内其他教育机构的专项督导频次。对辖区内校外培训机构等其他教育机构的法定事项每年至少专项督导一次 -/
def meetsSpecialSupervisionFrequency (annualCount : Nat) : Prop := 1 ≤ annualCount
theorem zeroSupervisionsFailsMinimum (annualCount : Nat) :
    ¬ meetsSpecialSupervisionFrequency annualCount ↔ annualCount = 0 := by
  unfold meetsSpecialSupervisionFrequency
  omega
example : meetsSpecialSupervisionFrequency 1 := by unfold meetsSpecialSupervisionFrequency; decide
example : ¬ meetsSpecialSupervisionFrequency 0 := by unfold meetsSpecialSupervisionFrequency; decide
```

</details>

> 第十九条　被督导单位对督导意见拒不整改或者整改不力的，教育督导机构应当给予通报批评，向有关人民政府或者主管部门提出责任追究的建议，并向被督导单位下发督办单，督促限期整改，将教育督导结果和整改情况通报被督导单位的主管部门或者同级人民政府。

[第 19 条 · 对督导意见的整改表现及后续处置 · 查看 Lean 形式化](宁波市教育督导条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对督导意见的整改表现及后续处置。被督导单位拒不整改或整改不力时，应通报批评、提出追责建议、下发督办单、督促限期整改并通报结果和整改情况 -/
def meetsRectificationResponse
    (refuses ineffective criticism accountability notice deadline report : Bool) : Prop :=
  (refuses = true ∨ ineffective = true) →
    criticism = true ∧ accountability = true ∧ notice = true ∧ deadline = true ∧ report = true
theorem refusalRequiresSupervisionNotice (ineffective : Bool) :
    ¬ meetsRectificationResponse true ineffective true true false true true := by
  simp [meetsRectificationResponse]
example : meetsRectificationResponse false true true true true true true := by
  simp [meetsRectificationResponse]
example : ¬ meetsRectificationResponse false true false true true true true := by
  simp [meetsRectificationResponse]
```

</details>

### [宁波市数据应用促进条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95)

索引公布日 2026-04-02，施行日 2026-07-01。

> 第十一条　数据处理者所处理的数据应当具有合法来源。
> 数据处理者对其在自身或者共同参与的生产经营活动中，不违反法律、法规和合同约定前提下收集、产生的数据，依法享有持有、使用和经营权益。
> 本条例所称数据处理者，是指在数据收集、使用、加工等处理活动中自主决定处理目的和处理方式的自然人、法人和非法人组织。

[第 11 条 · 第二款的数据权益条件 · 查看 Lean 形式化](宁波市数据应用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的数据权益条件。数据在处理者自身或共同参与的生产经营活动中收集或产生，且收集或产生不违反法律、法规和合同约定时，处理者依法享有持有、使用和经营权益 -/
def MeetsArticleElevenRightsConditions
    (collectedOrGeneratedInOwnOrJointOperations compliesWithLawAndRegulations
      compliesWithContract : Bool) : Prop :=
  collectedOrGeneratedInOwnOrJointOperations = true ∧
  compliesWithLawAndRegulations = true ∧ compliesWithContract = true

theorem contract_violation_blocks_article_eleven_basis :
    ¬ MeetsArticleElevenRightsConditions true true false := by
  unfold MeetsArticleElevenRightsConditions
  decide

example : MeetsArticleElevenRightsConditions true true true := by
  unfold MeetsArticleElevenRightsConditions
  decide

example : ¬ MeetsArticleElevenRightsConditions false true true := by
  unfold MeetsArticleElevenRightsConditions
  decide
```

</details>

> 第十二条　数据处理者委托他人处理数据的，受托方对委托处理的原始数据、处理过程中产生的中间数据、结果数据均不享有使用、经营的权益。法律、法规另有规定或者与委托人另有约定的除外。
> 受托处理结束后，受托方应当按照约定或者根据委托人要求返还、删除数据。

[第 12 条 · 第一款的受托方数据权益限制及例外 · 查看 Lean 形式化](宁波市数据应用促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的受托方数据权益限制及例外。委托处理的原始、中间、结果数据均适用受托方不享有使用和经营权益的默认规则，法律、法规另有规定或者与委托人另有约定的除外 -/
inductive EntrustedDataKind where
  | original
  | intermediate
  | resulting
  deriving DecidableEq

def DefaultUseAndOperationRightsExcluded
    (dataKind : EntrustedDataKind) (separateLegalProvision separateAgreement : Bool) :
    Prop :=
  match dataKind with
  | .original | .intermediate | .resulting =>
    separateLegalProvision = false ∧ separateAgreement = false

theorem default_rights_exclusion_covers_all_entrusted_data (dataKind : EntrustedDataKind) :
    DefaultUseAndOperationRightsExcluded dataKind false false := by
  cases dataKind <;> simp [DefaultUseAndOperationRightsExcluded]

example : DefaultUseAndOperationRightsExcluded .intermediate false false := by
  simp [DefaultUseAndOperationRightsExcluded]

example : ¬ DefaultUseAndOperationRightsExcluded .resulting false true := by
  simp [DefaultUseAndOperationRightsExcluded]
```

</details>

### [宁波市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b)

索引公布日 2023-06-13，施行日 2023-06-13。

> 第三十九条　因违反本条例规定，应当受到行政罚款处罚的，违法行为人可以向行政主管部门自愿申请参加与文明行为促进工作相关的社会服务，行政主管部门可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，经相关行政主管部门认定的，可以依法从轻、减轻或者不予罚款处罚。

[第 39 条 · 社会服务及罚款裁量 · 查看 Lean 形式化](宁波市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会服务及罚款裁量。违反本条例且应受行政罚款处罚的行为人可以自愿申请参加相关社会服务。完成所安排的相应社会服务并获相关行政主管部门认定后，可依法从轻、减轻或者不予罚款处罚 -/
def mayApplyForCivilityService (violatesRegulation subjectToFine : Bool) : Bool :=
  violatesRegulation && subjectToFine

def mayConsiderFineLeniency
    (violatesRegulation subjectToFine completedAssignedService recognizedByAuthority : Bool) :
    Bool :=
  mayApplyForCivilityService violatesRegulation subjectToFine &&
    completedAssignedService && recognizedByAuthority

theorem completedServiceRequiresRecognition (recognizedByAuthority : Bool) :
    mayConsiderFineLeniency true true true recognizedByAuthority = recognizedByAuthority := by
  simp [mayConsiderFineLeniency, mayApplyForCivilityService]

example : mayApplyForCivilityService true true = true := by decide
example : mayApplyForCivilityService true false = false := by decide
example : mayConsiderFineLeniency true true true true = true := by decide
example : mayConsiderFineLeniency true true true false = false := by decide
example : mayConsiderFineLeniency true true false true = false := by decide
```

</details>

> 第四十条　违反本条例规定的行为，属于法律法规规定的失信行为的，有关行政主管部门应当依法将违法行为记入信用档案。

[第 40 条 · 失信行为的信用档案登记 · 查看 Lean 形式化](宁波市文明行为促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 失信行为的信用档案登记。违反本条例且属于法律法规规定的失信行为时，有关行政主管部门应依法记入信用档案 -/
def creditRecordingRequired (violatesRegulation statutoryDishonesty : Bool) : Bool :=
  violatesRegulation && statutoryDishonesty

theorem creditRecordingDependsOnStatutoryClassification (statutoryDishonesty : Bool) :
    creditRecordingRequired true statutoryDishonesty = statutoryDishonesty := by
  rfl

example : creditRecordingRequired true true = true := by decide
example : creditRecordingRequired true false = false := by decide
example : creditRecordingRequired false true = false := by decide
```

</details>

### [宁波市文物保护点保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade)

索引公布日 2007-12-05。

> 第十六条　国有文物保护点修缮经费由管理单位承担。非国有文物保护点的修缮经费由所有人承担。
> 非国有文物保护点有损毁危险，所有人难以承担修缮义务的，可以向市和县（市）、区人民政府申请修缮资助，市和县（市）、区人民政府应当给予资助；所有人有能力承担修缮义务但拒不履行的，当地人民政府应当组织抢救修缮，所需费用由所有人承担，也可以与所有人协商予以置换或者购买。
> 市和县（市）、区人民政府应当安排专项资金用于资助文物保护点的修缮。

[第 16 条 · 第二款非国有文物保护点的修缮资助申请 · 查看 Lean 形式化](宁波市文物保护点保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款非国有文物保护点的修缮资助申请。非国有文物保护点有损毁危险且所有人难以承担修缮义务时，可申请修缮资助 -/
def mayApplyForRepairAid (stateOwned atRisk hardship : Bool) : Prop :=
  stateOwned = false ∧ atRisk = true ∧ hardship = true

theorem repairAidRequiresRisk :
    ¬ mayApplyForRepairAid false false true := by
  intro eligible
  exact Bool.noConfusion eligible.2.1

example : mayApplyForRepairAid false true true := by
  unfold mayApplyForRepairAid
  decide
example : ¬ mayApplyForRepairAid true true true := by
  unfold mayApplyForRepairAid
  decide
```

</details>

> 第十九条　建筑类文物保护点因利用需要，可以进行合理的可恢复性装修和装饰，但不得改变文物原状、建筑主体结构和外观，不得危害文物建筑及附属文物的安全。

[第 19 条 · 建筑类文物保护点因利用需要进行装修和装饰 · 查看 Lean 形式化](宁波市文物保护点保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑类文物保护点因利用需要进行装修和装饰。装修装饰须合理且可恢复，保持文物原状、建筑主体结构及外观，并保障文物建筑及附属文物安全 -/
def mayDecorateProtectedBuilding
    (neededForUse reasonable reversible preservesOriginal preservesStructure
      preservesAppearance buildingSafe ancillaryRelicsSafe : Bool) : Prop :=
  neededForUse = true ∧ reasonable = true ∧ reversible = true ∧
    preservesOriginal = true ∧ preservesStructure = true ∧
    preservesAppearance = true ∧ buildingSafe = true ∧ ancillaryRelicsSafe = true

theorem alteredAppearanceBarsDecoration {neededForUse reasonable reversible
    preservesOriginal preservesStructure buildingSafe ancillaryRelicsSafe : Bool} :
    ¬ mayDecorateProtectedBuilding neededForUse reasonable reversible
      preservesOriginal preservesStructure false buildingSafe ancillaryRelicsSafe := by
  intro permitted
  exact Bool.noConfusion permitted.2.2.2.2.2.1

example : mayDecorateProtectedBuilding true true true true true true true true := by
  unfold mayDecorateProtectedBuilding
  decide
example : ¬ mayDecorateProtectedBuilding true true true true true false true true := by
  unfold mayDecorateProtectedBuilding
  decide
```

</details>

### [宁波市文物保护管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9)

索引公布日 2009-04-10。

> 第十三条　文物保护单位的修缮、保养、迁移等文物保护工程应当按照国家文物保护和工程建设的有关规定办理。\
> 建设单位应当自文物保护工程通过竣工验收之日起六个月内，向所在地文物行政部门提交有关文物保护工程的文件资料。

[第 13 条 · 工程验收后的资料提交期限 · 查看 Lean 形式化](宁波市文物保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程验收后的资料提交期限。通过竣工验收后六个月内向所在地文物行政部门提交资料，以距验收所经过的整月数及是否晚于对应月期限日表示期限 -/
def heritageFilingWithinDeadline (elapsedMonths : Nat) (afterCorrespondingDay : Bool) : Bool :=
  decide (elapsedMonths < 6) || (decide (elapsedMonths = 6) && !afterCorrespondingDay)

theorem six_month_deadline_includes_boundary :
    heritageFilingWithinDeadline 6 false = true ∧
    heritageFilingWithinDeadline 6 true = false := ⟨rfl, rfl⟩

example : heritageFilingWithinDeadline 5 true = true := rfl
example : heritageFilingWithinDeadline 7 false = false := rfl
```

</details>

> 第十四条　文物保护单位应当按下列情形确定保护管理责任人：
> （一）文物保护单位为国有的，管理单位和使用人为责任人；无管理单位和使用人的，由所在地县（市）区人民政府确定责任人；
> （二）文物保护单位为非国有的，所有人为责任人；所有人无法履行保护管理责任的，使用人为责任人。

[第 14 条 · 保护管理责任人的选定 · 查看 Lean 形式化](宁波市文物保护管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护管理责任人的选定。国有文物保护单位以存在的管理单位和使用人为责任人，两者均无时由所在地县级人民政府确定；非国有单位由所有人负责，所有人无法履责时由使用人负责 -/
inductive HeritageResponsibility where
  | managerAndUser | manager | user | localGovernmentDesignation | owner
  deriving DecidableEq

inductive HeritageOwnership where
  | stateOwned (hasManager hasUser : Bool)
  | nonStateOwned (ownerCanPerform : Bool)

def heritageResponsibility : HeritageOwnership → HeritageResponsibility
  | .stateOwned true true => .managerAndUser
  | .stateOwned true false => .manager
  | .stateOwned false true => .user
  | .stateOwned false false => .localGovernmentDesignation
  | .nonStateOwned true => .owner
  | .nonStateOwned false => .user

theorem responsibility_fallbacks_depend_on_ownership :
    heritageResponsibility (.stateOwned false false) = .localGovernmentDesignation ∧
    heritageResponsibility (.nonStateOwned false) = .user := ⟨rfl, rfl⟩

example : heritageResponsibility (.stateOwned true true) = .managerAndUser := rfl
example : heritageResponsibility (.nonStateOwned true) ≠ .user := by decide
```

</details>

### [宁波市施工噪声污染防治规定](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999)

索引公布日 2025-09-30，施行日 2026-01-01。

> 第四条　在噪声敏感建筑物集中区域施工作业，应当优先使用低噪声施工工艺和设备，禁止在二十二时至次日六时进行产生噪声的建筑施工作业，但是有下列情形之一的除外：
> （一）抢修、抢险施工作业的；
> （二）因生产工艺要求必须连续施工作业的；
> （三）国家、省、市重大项目以及法律、法规规定的其他因特殊需要必须连续施工作业的。
> 噪声敏感建筑物集中区域，是指以用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等的建筑物为主的区域。具体范围由区（县、市）人民政府依法划定，并向社会公布。

[第 4 条 · 第一款夜间禁止与例外 · 查看 Lean 形式化](宁波市施工噪声污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款夜间禁止与例外。集中区域内，二十二时起至次日六时前原则上禁止产生噪声的建筑施工，但抢修抢险、工艺要求必须连续施工及有特殊需要必须连续施工的法定项目除外 -/
def nightConstructionBan (hour : Fin 24)
    (sensitiveArea noisyBuildingWork emergency processContinuity specialContinuity : Bool) : Bool :=
  sensitiveArea && noisyBuildingWork && decide (22 ≤ hour.val ∨ hour.val < 6) &&
    !(emergency || processContinuity || specialContinuity)

theorem specialContinuousProjectExemptsBan (hour : Fin 24) :
    nightConstructionBan hour true true false false true = false := by
  unfold nightConstructionBan
  simp

example : nightConstructionBan 22 true true false false false = true := by decide
example : nightConstructionBan 5 true true false false false = true := by decide
example : nightConstructionBan 6 true true false false false = false := by decide
example : nightConstructionBan 23 true true true false false = false := by decide
```

</details>

### [宁波市旅游景区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba)

索引公布日 2010-12-07。

> 第十二条　旅游景区建设应当根据旅游景区规划或者建设方案确定的旅游容量，配备必要的供水、排水、供电、游客服务中心、停车场、环境卫生、通讯、医疗、无障碍设施等配套服务设施，设置游览标识、引导系统。

[第 12 条 · 旅游景区建设 · 查看 Lean 形式化](宁波市旅游景区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游景区建设。旅游容量依据规划或建设方案确定，景区须按容量配备必要设施并设置游览标识和引导系统。 -/
def constructionRequirementsMet
    (capacityFromPlan capacityFromProposal necessaryFacilities signs guidance : Bool) : Bool :=
  (capacityFromPlan || capacityFromProposal) && necessaryFacilities && signs && guidance

theorem missingGuidanceFailsRequirements (plan proposal facilities signs : Bool) :
    constructionRequirementsMet plan proposal facilities signs false = false := by
  cases plan <;> cases proposal <;> cases facilities <;> cases signs <;> decide

example : constructionRequirementsMet false true true true true = true := by decide
example : constructionRequirementsMet true false true true false = false := by decide
```

</details>

> 第三十二条　旅游主管部门在旅游景区监督管理中发现违法行为，依法应当由其他部门处理的，应当及时告知有关部门处理。

[第 32 条 · 旅游景区监督管理 · 查看 Lean 形式化](宁波市旅游景区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游景区监督管理。旅游主管部门在景区监督管理中发现违法行为，依法归其他部门处理的，应当及时告知有关部门。 -/
def timelyNoticeRequired
    (foundDuringScenicSupervision unlawful otherDepartmentHandlesByLaw : Bool) : Bool :=
  foundDuringScenicSupervision && unlawful && otherDepartmentHandlesByLaw

theorem transferDutyDependsOnJurisdiction (otherDepartmentHandlesByLaw : Bool) :
    timelyNoticeRequired true true otherDepartmentHandlesByLaw = otherDepartmentHandlesByLaw := by
  cases otherDepartmentHandlesByLaw <;> decide

example : timelyNoticeRequired true true true = true := by decide
example : timelyNoticeRequired true true false = false := by decide
```

</details>

### [宁波市无居民海岛管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0)

索引公布日 2004-12-20。

> 第四条　无居民海岛属于国家所有，林地或土地依照法律规定已属于集体所有的除外。

[第 4 条 · 无居民海岛所有权 · 查看 Lean 形式化](宁波市无居民海岛管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无居民海岛所有权。无居民海岛的一般所有权归国家，依法已归集体所有的林地或土地除外。 -/
inductive IslandProperty where
  | forestLand | otherLand | remainingIsland
def IsStateOwned : IslandProperty → Bool → Bool
  | .forestLand, collective | .otherLand, collective => !collective
  | .remainingIsland, _ => true
theorem collective_exception_requires_legal_title (kind : IslandProperty) :
    IsStateOwned kind false = true := by cases kind <;> rfl
example : IsStateOwned .remainingIsland true = true := rfl
example : IsStateOwned .forestLand true = false := rfl
```

</details>

> 第十二条　旅游、娱乐项目的无居民海岛使用权最高期限为四十年，其他项目为五十年。

[第 12 条 · 使用权最长期限 · 查看 Lean 形式化](宁波市无居民海岛管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用权最长期限。旅游、娱乐项目的最高期限为四十年，其他项目为五十年。 -/
inductive ProjectKind where
  | tourism | entertainment | other
def MaxYears : ProjectKind → Nat
  | .tourism | .entertainment => 40
  | .other => 50
def WithinMaximum (kind : ProjectKind) (years : Nat) : Prop := years ≤ MaxYears kind
theorem forty_one_year_boundary :
    ¬ WithinMaximum .tourism 41 ∧ ¬ WithinMaximum .entertainment 41 ∧
      WithinMaximum .other 41 := by unfold WithinMaximum; decide
example : WithinMaximum .tourism 40 := by unfold WithinMaximum; decide
example : ¬ WithinMaximum .other 51 := by unfold WithinMaximum; decide
```

</details>

> 第十三条　申请利用无居民海岛应当具备下列条件：
> 1.  利用项目符合无居民海岛保护与利用规划；
> 2.  利用项目已通过环境影响评价；
> 3.  有无居民海岛保护与利用方案；
> 4.  有与利用规模相适应的资金；
> 5.  法律、法规规定的其他条件。

[第 13 条 · 无居民海岛利用申请条件 · 查看 Lean 形式化](宁波市无居民海岛管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无居民海岛利用申请条件。申请须满足规划、环评、保护利用方案、与规模相适应的资金及其他法定条件。 -/
def islandUseConditionsMet (fitsPlan passedAssessment hasProtectionPlan
    sufficientFunds otherLegalConditions : Bool) : Bool :=
  fitsPlan && passedAssessment && hasProtectionPlan && sufficientFunds && otherLegalConditions

theorem fundsMustMatchProjectScale (sufficientFunds : Bool) :
    islandUseConditionsMet true true true sufficientFunds true = sufficientFunds := by
  cases sufficientFunds <;> rfl

example : islandUseConditionsMet true true true true true = true := by decide
example : islandUseConditionsMet true false true true true = false := by decide
```

</details>

> 第十四条　申请人应当提交下列材料：
> 1.  申请书；
> 2.  申请人的资格证明或身份证明、资信证明材料；
> 3.  经批准的环境影响评价文件；
> 4.  利用项目的可行性研究报告；
> 5.  无居民海岛的保护与利用方案；
> 6.  法律、法规规定的其他材料。

[第 14 条 · 无居民海岛利用申请材料 · 查看 Lean 形式化](宁波市无居民海岛管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无居民海岛利用申请材料。材料须包括申请书、资格证明或身份证明、资信证明、经批准的环评文件、可行性报告、保护利用方案及其他法定材料。 -/
def islandUseMaterialsComplete (application qualificationProof identityProof creditProof
    approvedAssessment feasibilityReport protectionPlan otherLegalMaterials : Bool) : Bool :=
  application && (qualificationProof || identityProof) && creditProof &&
    approvedAssessment && feasibilityReport && protectionPlan && otherLegalMaterials

theorem qualificationOrIdentityProofSuffices (qualificationProof identityProof : Bool) :
    islandUseMaterialsComplete true qualificationProof identityProof true true true true true =
      (qualificationProof || identityProof) := by
  cases qualificationProof <;> cases identityProof <;> rfl

example : islandUseMaterialsComplete true false true true true true true true = true := by decide
example : islandUseMaterialsComplete true true false false true true true true = false := by decide
```

</details>

> 第二十条　未经有关行政主管部门依法批准不得在无居民海岛从事下列行为：
> （一）采挖砂石、取土、爆破；
> （二）砍伐林木和垦荒种植；
> （三）捕鸟、采拾鸟蛋、损毁鸟巢。

[第 20 条 · 无居民海岛指定活动的事前批准要求 · 查看 Lean 形式化](宁波市无居民海岛管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无居民海岛指定活动的事前批准要求。本条列举的活动应先获得有关行政主管部门依法批准。以活动种类作为报批判断的输入。 -/
inductive IslandActivity where
  | quarrying | soilRemoval | blasting | treeFelling | clearanceAndCultivation
  | birdCapture | eggCollection | nestDamage | other
def ArticleRestricts : IslandActivity → Bool
  | .other => false
  | _ => true
def Prohibited (activity : IslandActivity) (competentAuthority lawfulApproval : Bool) : Bool :=
  ArticleRestricts activity && !(competentAuthority && lawfulApproval)
theorem listed_activities_require_lawful_approval (activity : IslandActivity)
    (listed : ArticleRestricts activity = true) :
    Prohibited activity true false = true := by simp [Prohibited, listed]
example : Prohibited .treeFelling false true = true := rfl
example : Prohibited .eggCollection true true = false := rfl
```

</details>

### [宁波市档案工作条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff)

索引公布日 2018-08-16，施行日 2018-08-16。

> 第十四条　市和区县（市）人民政府及其工作部门、直属机构和依法进行行政管理的派出机构制定的行政规范性文件，应当按照规定期限送交同级国家综合档案馆。

[第 14 条 · 行政规范性文件送交档案馆 · 查看 Lean 形式化](宁波市档案工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政规范性文件送交档案馆。所列政府机关和机构制定的行政规范性文件须在规定期限内送交同级国家综合档案馆。 -/
def normativeDocumentDepositCompliant
    (coveredIssuer normativeDocument timely sameLevelStateComprehensiveArchive : Bool) : Bool :=
  !(coveredIssuer && normativeDocument) || (timely && sameLevelStateComprehensiveArchive)

theorem coveredDocumentsNeedBothDepositConditions (timely destination : Bool) :
    normativeDocumentDepositCompliant true true timely destination = (timely && destination) := by
  cases timely <;> cases destination <;> decide

example : normativeDocumentDepositCompliant true true true true = true := by decide
example : normativeDocumentDepositCompliant true true true false = false := by decide
```

</details>

> 第二十四条　集体所有的和个人所有的对国家和社会具有保存价值或者应当保密的档案，档案所有者应当妥善保管。
> 前款规定的档案，经协商同意，地方国家档案馆可以采取寄存、代保管等形式提供保管服务。

[第 24 条 · 集体和个人所有档案的保管义务 · 查看 Lean 形式化](宁波市档案工作条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体和个人所有档案的保管义务。集体或个人所有且具有保存价值或应当保密的档案，由所有者妥善保管。 -/
def archiveSafekeepingRequired
    (collectiveOrIndividualOwner preservationValue mustRemainConfidential : Bool) : Bool :=
  collectiveOrIndividualOwner && (preservationValue || mustRemainConfidential)

theorem coveredPrivateArchivesRequireSafekeeping (value confidential : Bool) :
    archiveSafekeepingRequired true value confidential = (value || confidential) := by
  cases value <;> cases confidential <;> decide

example : archiveSafekeepingRequired true true false = true := by decide
example : archiveSafekeepingRequired true false false = false := by decide
```

</details>

### [宁波市殡葬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd)

索引公布日 2002-11-29。

> 第六条　出具火化遗体的死亡证明，按下列规定办理：
> （一）在医院死亡的，由医院（含卫生行政部门规定的医疗机构，下同）出具死亡证明；
> （二）其他正常死亡、非正常死亡（指交通事故，自然灾害等以及犯罪行为造成的死亡）和无名、无主遗体，由死亡地或遗体所在地公安部门出具死亡证明。
> 殡仪馆应当凭死亡证明接收和火化遗体。

[第 6 条 · 殡仪馆接收遗体时的死亡证明 · 查看 Lean 形式化](宁波市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 殡仪馆接收遗体时的死亡证明。医院死亡由医院出具死亡证明，条文列举的其他遗体由死亡地或遗体所在地公安部门出具死亡证明 -/
inductive DeathCertificateIssuer where
  | hospital | deathPlacePolice | bodyLocationPolice | other
  deriving DecidableEq

def validDeathCertificate (hospitalDeath : Bool) (issuer : DeathCertificateIssuer) : Bool :=
  if hospitalDeath then
    decide (issuer = .hospital)
  else
    decide (issuer = .deathPlacePolice ∨ issuer = .bodyLocationPolice)

theorem eitherLocalPoliceCertificate :
    validDeathCertificate false .deathPlacePolice = true ∧
      validDeathCertificate false .bodyLocationPolice = true := by decide

example : validDeathCertificate true .hospital = true := by decide
example : validDeathCertificate true .deathPlacePolice = false := by decide
example : validDeathCertificate false .other = false := by decide
```

</details>

> 第二十二条　除按本条例规定批准的公墓、公益性墓地外，其他地域或场所均为禁坟区。禁坟区内禁止建立墓园和墓区以及新建、扩建坟墓。

[第 22 条 · 禁坟区和区内禁止的行为 · 查看 Lean 形式化](宁波市殡葬管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁坟区和区内禁止的行为。条例批准的公墓、公益性墓地以外为禁坟区，区内禁止建立墓园和墓区以及新建、扩建坟墓 -/
inductive CemeteryAction where
  | establishCemetery | establishBurialArea | buildGrave | expandGrave | other

def prohibitedBurialAction (approvedCemetery approvedPublicBurialGround : Bool)
    (action : CemeteryAction) : Bool :=
  !(approvedCemetery || approvedPublicBurialGround) &&
    (match action with
     | .establishCemetery | .establishBurialArea | .buildGrave | .expandGrave => true
     | .other => false)

theorem unapprovedExpansionProhibited :
    prohibitedBurialAction false false .expandGrave = true := by decide

example : prohibitedBurialAction true false .buildGrave = false := by decide
example : prohibitedBurialAction false false .establishBurialArea = true := by decide
example : prohibitedBurialAction false false .other = false := by decide
```

</details>

### [宁波市民办教育促进条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5)

索引公布日 2006-10-26。

> 第十四条　民办学校享有与同级同类公办学校同等的招生权，可以自主确定招生范围、标准和方式。
> 实施高级中等教育的民办学校在本区域内招收新生，应当列入当地教育行政部门招生计划，在招生计划执行过程中，经教育行政部门同意，可以对招生计划作适当调整。

[第 14 条 · 实施高级中等教育的民办学校在本区域招收新生 · 查看 Lean 形式化](宁波市民办教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施高级中等教育的民办学校在本区域招收新生。招生须列入当地教育行政部门计划。计划执行中，经教育行政部门同意，可作适当调整。 -/
def planAdjustmentPermitted (listed executing approved appropriate : Bool) : Bool :=
  listed && executing && approved && appropriate

theorem planAdjustment_iff (listed executing approved appropriate : Bool) :
    planAdjustmentPermitted listed executing approved appropriate = true ↔
      listed = true ∧ executing = true ∧ approved = true ∧ appropriate = true := by
  cases listed <;> cases executing <;> cases approved <;> cases appropriate <;> decide

example : planAdjustmentPermitted true true true true = true := by decide
example : planAdjustmentPermitted true true false true = false := by decide
example : planAdjustmentPermitted true false true true = false := by decide
```

</details>

> 第十九条　民办学校的教职工在资格认定、专业技术职务评定、业务培训、表彰奖励、教龄和工龄计算、社会活动等方面，依法享有与公办学校教职工同等的权利。

[第 19 条 · 民办教职工同等权利 · 查看 Lean 形式化](宁波市民办教育促进条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民办教职工同等权利。资格、职务、培训、奖励、教龄工龄和社会活动等方面，民办和公办教职工同等。 -/
inductive FacultyRightCategory where
  | qualification | professionalRank | training | recognition | teachingAndServiceYears | socialActivity
  | similar | unrelated
  deriving DecidableEq
def sameFacultyRights (privateSchoolEmployee : Bool) (category : FacultyRightCategory) : Bool :=
  privateSchoolEmployee && (category != .unrelated)
theorem privateFacultyTrainingEqualityIff (privateSchoolEmployee : Bool) :
    sameFacultyRights privateSchoolEmployee .training = true ↔ privateSchoolEmployee = true := by
  cases privateSchoolEmployee <;> decide
example : sameFacultyRights true .recognition = true := by decide
example : sameFacultyRights true .unrelated = false := by decide
```

</details>

> 第二十条　民办学校的受教育者在升学、就业、社会优待、先进评选、医疗保险、助学贷款等方面，享有与同级同类公办学校受教育者同等的权利。
> 本省户籍在本市民办学校接受初级、高级中等教育的毕业生，可以在其就读学校所在地参加高级中等教育、高等教育入学考试。
> 在民办学校接受义务教育的学生，按照规定享受与公办学校同类学生同等标准的免除学杂费待遇。

[第 20 条 · 民办学校毕业生在就读学校所在地参加指定入学考试 · 查看 Lean 形式化](宁波市民办教育促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民办学校毕业生在就读学校所在地参加指定入学考试。本省户籍的毕业生在本市民办学校接受初级或高级中等教育的，可以在学校所在地参加高级中等教育或高等教育入学考试。 -/
def localExamEligible (provinceResident cityPrivate graduate lowerSecondary upperSecondary
    atSchoolLocality : Bool) : Bool :=
  provinceResident && cityPrivate && graduate && (lowerSecondary || upperSecondary) &&
    atSchoolLocality

theorem localExamEligibility_iff (resident school graduate lower upper locality : Bool) :
    localExamEligible resident school graduate lower upper locality = true ↔
      resident = true ∧ school = true ∧ graduate = true ∧
        (lower = true ∨ upper = true) ∧ locality = true := by
  simp [localExamEligible, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : localExamEligible true true true true false true = true := by decide
example : localExamEligible true true true false true true = true := by decide
example : localExamEligible false true true true false true = false := by decide
example : localExamEligible true true true false false true = false := by decide
```

</details>

### [宁波市气候资源开发利用和保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1)

索引公布日 2017-06-09，施行日 2017-07-01。

> 第十三条　市和区县（市）人民政府负责组织气象、发展和改革、城乡规划、国土资源、环境保护、农业、林业、海洋与渔业等机构和部门，根据国民经济和社会发展规划和气候资源区划，编制气候资源开发利用和保护规划，并予以公布。
> 气候资源开发利用和保护规划应当包括下列内容:
> （一）气候资源监测、分析、评价系统建设；
> （二）气候资源开发利用的方向和重点；
> （三）气候资源保护的范围；
> （四）气候资源开发利用项目适合建设的范围；
> （五）气候资源开发利用和保护措施。

[第 13 条 · 第二款规划内容 · 查看 Lean 形式化](宁波市气候资源开发利用和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款规划内容。规划应包括监测分析评价系统建设、开发利用的方向和重点、保护范围、项目适建范围及开发利用和保护措施 -/
def hasRequiredPlanContents (monitoringSystem priorities protectionAreas suitableAreas measures : Bool) :
    Prop :=
  monitoringSystem = true ∧ priorities = true ∧ protectionAreas = true ∧
    suitableAreas = true ∧ measures = true

theorem missingSuitableProjectAreas : ¬ hasRequiredPlanContents true true true false true := by
  intro contents
  cases contents.2.2.2.1

example : hasRequiredPlanContents true true true true true := by
  unfold hasRequiredPlanContents
  decide

example : ¬ hasRequiredPlanContents true true false true true := by
  unfold hasRequiredPlanContents
  decide
```

</details>

> 第三十一条　经气候可行性论证的气候资源开发利用项目，建设单位应当根据气候可行性论证报告，采取相应对策和措施，预防项目风险，减轻不利影响，提高气候资源利用效率。
> 已经实施的建设项目对气候资源造成了重大不利影响的，气象主管机构应当向建设项目所在地的区县（市）人民政府提出建议，区县（市）人民政府应当责成有关部门和建设单位采取相应的补救措施。

[第 31 条 · 第二款重大不利影响的补救 · 查看 Lean 形式化](宁波市气候资源开发利用和保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款重大不利影响的补救。项目已经实施且对气候资源造成重大不利影响时，气象主管机构应提出建议，项目所在地的区县（市）政府应责成补救 -/
def meetsRemedialDuties (implemented seriousImpact recommendation remedyOrdered : Bool) : Prop :=
  implemented = true ∧ seriousImpact = true → recommendation = true ∧ remedyOrdered = true

theorem recommendationAloneInsufficient : ¬ meetsRemedialDuties true true true false := by
  intro meetsDuties
  have ordered := (meetsDuties ⟨rfl, rfl⟩).2
  cases ordered

example : meetsRemedialDuties true true true true := by
  unfold meetsRemedialDuties
  decide

example : meetsRemedialDuties false true false false := by
  unfold meetsRemedialDuties
  decide

example : ¬ meetsRemedialDuties true true false false := by
  unfold meetsRemedialDuties
  decide
```

</details>

### [宁波市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba)

索引公布日 2018-08-16，施行日 2018-08-16。

> 第二十一条　台风可能登陆的地区和可能严重影响的地区，当地人民政府应当根据台风警报和预警信号，及时启动台风应急预案，组织有关部门和单位做好各项防御工作。

[第 21 条 · 台风可能登陆或严重影响地区的政府义务 · 查看 Lean 形式化](宁波市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 台风可能登陆或严重影响地区的政府义务。对可能登陆的地区或可能严重影响的地区，当地政府应根据警报和预警信号及时启动预案并组织相关部门和单位开展防御。 -/
def typhoonResponseComplies
    (possibleLandfall possibleSevereImpact timelyPlan organizedDefense : Bool) : Bool :=
  !(possibleLandfall || possibleSevereImpact) || (timelyPlan && organizedDefense)

theorem typhoonResponseRequiresBothActions
    (landfall impact plan defense : Bool)
    (affected : (landfall || impact) = true) :
    typhoonResponseComplies landfall impact plan defense = true ↔
      plan = true ∧ defense = true := by
  have applicable : (landfall || impact) = true := affected
  change (!(landfall || impact) || (plan && defense)) = true ↔ _
  simp [applicable]

example : typhoonResponseComplies false true true true = true := by decide
example : typhoonResponseComplies true false true false = false := by decide
```

</details>

> 第二十七条　各类建（构）筑物、场所或者设施安装的雷电防护装置（以下简称防雷装置）应当符合国家有关防雷标准的规定，并与主体工程同时设计、同时施工、同时投入使用。

[第 27 条 · 防雷装置与主体工程同步要求 · 查看 Lean 形式化](宁波市气象灾害防御条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防雷装置与主体工程同步要求。安装的防雷装置须符合国家有关防雷标准，且设计、施工和投入使用三个环节均须与主体工程同步。 -/
def lightningProtectionComplies
    (meetsNationalStandards concurrentDesign concurrentConstruction concurrentCommissioning : Bool) :
    Bool :=
  meetsNationalStandards && concurrentDesign && concurrentConstruction && concurrentCommissioning

theorem lightningProtectionNeedsConcurrentCommissioning :
    lightningProtectionComplies true true true false = false := by decide

example : lightningProtectionComplies true true true true = true := by decide
example : lightningProtectionComplies true false true true = false := by decide
example : lightningProtectionComplies false true true true = false := by decide
```

</details>

### [宁波市水资源管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80)

索引公布日 2010-08-11。

> 第三条　水资源属于国家所有。农村集体经济组织的水塘和由农村集体经济组织修建管理的水库中的水，归该农村集体经济组织使用。

[第 3 条 · 水资源所有权及农村集体经济组织使用权 · 查看 Lean 形式化](宁波市水资源管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水资源所有权及农村集体经济组织使用权。水资源属国家所有。对组织水塘及由同一组织修建且管理的水库，规定该组织的使用权。 -/
inductive WaterOwner where
  | state | collective | other
  deriving DecidableEq

def ownershipRecordMatches (resourceInScope : Bool) (recordedOwner : WaterOwner) : Bool :=
  resourceInScope && recordedOwner == .state

example : ownershipRecordMatches true .state = true := rfl
example : ownershipRecordMatches true .collective = false := rfl
example : ownershipRecordMatches false .state = false := rfl
-- 使用权和所有权分别核对。下列三个输入须针对同一农村集体经济组织。
def CollectiveUse (ownPond builtReservoir managesReservoir : Bool) : Prop :=
  ownPond = true ∨ (builtReservoir = true ∧ managesReservoir = true)
theorem management_alone_insufficient : ¬ CollectiveUse false false true := by
  unfold CollectiveUse
  decide
example : CollectiveUse false true true := by unfold CollectiveUse; decide
example : ¬ CollectiveUse false true false := by unfold CollectiveUse; decide
```

</details>

> 第十七条　凡利用水工程或机械提水设施直接从江河、溪流、渠道、湖泊、水库取水或开采地下水的单位和个人，除法律、法规规定不需要申请或免予申请取水许可证的以外，均应当执行取水许可制度，按照国家规定的程序向取水口所在地县（市）、区水行政主管部门申请办理取水许可证。

[第 17 条 · 取水许可申请的范围与例外 · 查看 Lean 形式化](宁波市水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取水许可申请的范围与例外。利用规定设施直接从列举地表水源取水或开采地下水时，依法无须申请或免予申请的除外 -/
def waterPermitApplicationRequired
    (usesWaterProject usesMechanicalLifting directlyTakesListedSurfaceWater
      extractsGroundwater applicationNotRequired applicationExempt : Bool) : Bool :=
  (usesWaterProject || usesMechanicalLifting) &&
    (directlyTakesListedSurfaceWater || extractsGroundwater) &&
    !applicationNotRequired && !applicationExempt

theorem statutoryExceptionsRemoveApplicationRequirement
    (usesWaterProject usesMechanicalLifting directlyTakesListedSurfaceWater
      extractsGroundwater applicationNotRequired applicationExempt : Bool)
    (h : applicationNotRequired = true ∨ applicationExempt = true) :
    waterPermitApplicationRequired usesWaterProject usesMechanicalLifting
      directlyTakesListedSurfaceWater extractsGroundwater applicationNotRequired
      applicationExempt = false := by
  rcases h with h | h <;> simp [waterPermitApplicationRequired, h]

example : waterPermitApplicationRequired false true false true false false = true := by decide
example : waterPermitApplicationRequired true false true false true false = false := by decide
example : waterPermitApplicationRequired false false true false false false = false := by decide
```

</details>

> 第二十一条　持有取水许可证的单位和个人，除国家规定免缴外，均应向水行政主管部门缴纳水资源费。使用供水工程供应的水，应向供水单位缴纳水费。
> 水资源费、水费的收取、管理和使用，按照国家、省、市有关规定执行。

[第 21 条 · 水资源费和水费的缴纳 · 查看 Lean 形式化](宁波市水资源管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水资源费和水费的缴纳。持证取水人除国家规定免缴外向水行政主管部门缴纳水资源费，使用供水工程供水的向供水单位缴纳水费 -/
def waterFeeObligations (holdsPermit nationalResourceFeeExemption usesSupplyProject : Bool) :
    Bool × Bool :=
  (holdsPermit && !nationalResourceFeeExemption, usesSupplyProject)

theorem resourceFeeExemptionPreservesSupplyFee (holdsPermit : Bool) :
    waterFeeObligations holdsPermit true true = (false, true) := by
  simp [waterFeeObligations]

example : waterFeeObligations true false true = (true, true) := by decide
example : waterFeeObligations true false false = (true, false) := by decide
example : waterFeeObligations true true true = (false, true) := by decide
```

</details>

### [宁波市河道管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe)

索引公布日 2019-08-20，施行日 2019-10-01。

> 第十条　因城市新区和各类开发区等区域性建设的需要，确需占用相关区域河道水域的，相关区域建设管理机构应当按照先补后占和占补平衡的原则事先编制水域调整方案，报原组织编制河道水域保护规划的水行政主管部门审核后，依照本条例第七条第一款规定的程序办理。

[第 10 条 · 区域性建设确需占用河道水域时的水域调整 · 查看 Lean 形式化](宁波市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域性建设确需占用河道水域时的水域调整。对确需占用的情形，核对事先编制、先补后占、占补平衡、原编制机关审核与后续办理程序。 -/
def waterAdjustmentCompliant (advancePlan compensationFirst compensationBalanced originalAgencyReview articleSevenProcedure : Bool) : Bool :=
  advancePlan && compensationFirst && compensationBalanced && originalAgencyReview && articleSevenProcedure

theorem waterAdjustmentRequiresOriginalAgencyReview
    (advancePlan compensationFirst compensationBalanced articleSevenProcedure : Bool) :
    waterAdjustmentCompliant advancePlan compensationFirst compensationBalanced false articleSevenProcedure = false := by
  simp [waterAdjustmentCompliant]

example : waterAdjustmentCompliant true true true true true = true := by decide
example : waterAdjustmentCompliant true false true true true = false := by decide
```

</details>

> 第三十二条　本市涉河建设项目的审批涉及多个部门的，由确定的行政机关或者综合行政服务机构统一受理，并转告有关部门分别提出意见后统一办理、答复。
> 相关行政机关、综合行政服务机构应当优化办事流程、减少办事环节、缩短办事时限、减免办事费用，提高涉河建设项目审批工作效率，方便涉河建设项目申请人办理审批手续。

[第 32 条 · 多部门审批的涉河建设项目统一办理程序 · 查看 Lean 形式化](宁波市河道管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 多部门审批的涉河建设项目统一办理程序。适用多部门审批时，由指定机构统一受理，转告各有关部门分别提出意见，统一办理和答复。 -/
def coordinatedProcessing (centralizedIntake forwarded : Bool) (departmentOpinions : List Bool)
    (centralizedHandling centralizedReply : Bool) : Bool :=
  centralizedIntake && forwarded && departmentOpinions.all id && centralizedHandling && centralizedReply

theorem oneMissingDepartmentOpinionBlocksProcedure (remainingOpinions : List Bool) :
    coordinatedProcessing true true (false :: remainingOpinions) true true = false := by rfl

example : coordinatedProcessing true true [true, true] true true = true := by decide
example : coordinatedProcessing true true [true, false] true true = false := by decide
```

</details>

### [宁波市法制宣传教育条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26)

索引公布日 2010-04-12。

> 第二十一条　各部门各单位应当根据法制宣传教育工作的安排，在每年"12·4"全国法制宣传日期间开展法制宣传教育专题活动。

[第 21 条 · 全国法制宣传日期间的专题活动 · 查看 Lean 形式化](宁波市法制宣传教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全国法制宣传日期间的专题活动。各部门各单位按照法制宣传教育工作安排，在年度全国法制宣传日期间开展专题活动。 -/
def countsAsPublicityDayActivity (coveredBody withinPublicityPeriod
    followsWorkArrangement isThemedActivity : Bool) : Bool :=
  withinPublicityPeriod && coveredBody && followsWorkArrangement && isThemedActivity

theorem activityOutsidePublicityPeriodDoesNotQualify
    (coveredBody followsWorkArrangement isThemedActivity : Bool) :
    countsAsPublicityDayActivity coveredBody false followsWorkArrangement isThemedActivity =
      false := rfl

example : countsAsPublicityDayActivity true true true true = true := by decide
example : countsAsPublicityDayActivity true true true false = false := by decide
```

</details>

> 第二十四条　法制宣传教育实行考核、考试制度。
> 法制宣传教育工作应当列入各地区各部门各单位年度工作目标管理考核内容。
> 司法行政部门对各单位法制宣传教育年度计划落实情况进行监督检查。
> 司法行政部门会同有关部门负责并组织实施本辖区的法制宣传教育考试工作。
> 公务员和社会团体、企事业单位及其他组织的管理人员应当参加法律知识考试，考试情况作为选拔任用、晋升、奖惩的条件之一。

[第 24 条 · 法律知识考试的人员范围及结果用途 · 查看 Lean 形式化](宁波市法制宣传教育条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律知识考试的人员范围及结果用途。公务员和社会团体、企事业单位及其他组织的管理人员应参加法律知识考试，考试情况作为选拔任用、晋升、奖惩的条件之一。 -/
inductive PersonnelDecision where
  | selectionAndAppointment | promotion | rewardsAndSanctions | other

def mustTakeLegalKnowledgeExam (civilServant organizationManager : Bool) : Bool :=
  civilServant || organizationManager

def examResultIsOneFactor (decision : PersonnelDecision)
    (civilServant organizationManager : Bool) : Bool :=
  mustTakeLegalKnowledgeExam civilServant organizationManager && (match decision with
    | .other => false
    | _ => true)

theorem civilServantPromotionUsesExamResult :
    examResultIsOneFactor .promotion true false = true := rfl

example : examResultIsOneFactor .rewardsAndSanctions false true = true := by decide
example : examResultIsOneFactor .selectionAndAppointment false false = false := by decide
```

</details>

### [宁波市法治乡村建设促进条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a)

索引公布日 2021-04-08，施行日 2021-05-01。

> 第十条　市和区县（市）人民政府以及乡（镇）人民政府应当规范村级组织协助政府工作事项，需要村民委员会协助的事项应当实行清单化管理，不得随意增加。
> 已经纳入清单需要村民委员会协助的工作事项，各级人民政府提供必要条件和经费保障。

[第 10 条 · 村民委员会协助政府工作 · 查看 Lean 形式化](宁波市法治乡村建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会协助政府工作。区分需要协助时的清单管理与纳入清单后必要条件和经费的保障 -/
def listManagementRequired (needsCommitteeAssistance : Bool) : Bool :=
  needsCommitteeAssistance

def assistanceSupportRequired (needsCommitteeAssistance alreadyListed : Bool) : Bool :=
  needsCommitteeAssistance && alreadyListed

theorem unlistedAssistanceNeedsListManagement (needsCommitteeAssistance alreadyListed : Bool)
    (hNeeds : needsCommitteeAssistance = true) (hUnlisted : alreadyListed = false) :
    listManagementRequired needsCommitteeAssistance = true ∧
    assistanceSupportRequired needsCommitteeAssistance alreadyListed = false := by
  simp [listManagementRequired, assistanceSupportRequired, hNeeds, hUnlisted]

example : assistanceSupportRequired true true = true := by decide
example : assistanceSupportRequired true false = false := by decide
```

</details>

> 第十二条　乡（镇）人民政府作出和调整重大行政决策，遵循公众参与、专家论证、风险评估、合法性审查、集体讨论决定等决策程序，并根据本地实际制定重大行政决策事项目录。
> 乡（镇）人民政府应当通过政府网站、政务新媒体等方式及时公布重大行政决策事项目录、决策依据、决策结果等信息，为公众查询、提出意见或者建议提供便利，依法不予公开的除外。

[第 12 条 · 重大行政决策信息公开 · 查看 Lean 形式化](宁波市法治乡村建设促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大行政决策信息公开。将乡镇政府重大行政决策信息的及时公开义务与依法不予公开的例外合并建模 -/
def timelyPublicationRequired (townshipMajorDecisionInfo lawfullyWithheld : Bool) : Bool :=
  townshipMajorDecisionInfo && !lawfullyWithheld

theorem lawfulNondisclosureOverridesPublication (townshipMajorDecisionInfo : Bool) :
    timelyPublicationRequired townshipMajorDecisionInfo true = false := by
  cases townshipMajorDecisionInfo <;> rfl

example : timelyPublicationRequired true false = true := by decide
example : timelyPublicationRequired true true = false := by decide
example : timelyPublicationRequired false false = false := by decide
```

</details>

### [宁波市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895)

索引公布日 2020-08-17，施行日 2020-08-17。

> 第二条　本市行政区域内燃气规划和建设，燃气经营和使用，燃气设施保护和燃气燃烧器具管理，燃气安全和应急管理及相关管理活动，适用本条例。
> 天然气、液化石油气的生产和进口，城市门站以外的天然气管道输送，燃气作为工业生产原料使用，沼气、秸秆气的生产和使用，不适用本条例。

[第 2 条 · 地域范围和第二款例外 · 查看 Lean 形式化](宁波市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域范围和第二款例外。本市列举的管理活动适用条例，第二款明定的活动排除适用 -/
def ordinanceApplies (withinCity listedActivity excludedActivity : Bool) : Bool :=
  withinCity && listedActivity && !excludedActivity

theorem excludedActivityOutsideScope (withinCity listedActivity : Bool) :
    ordinanceApplies withinCity listedActivity true = false := by
  simp [ordinanceApplies]

example : ordinanceApplies true true false = true := by decide
example : ordinanceApplies false true false = false := by decide
```

</details>

> 第二十九条　在本市从事燃气燃烧器具生产、销售单位应当在本市设立或者委托设立售后服务点。
> 燃气燃烧器具生产、销售单位应当告知消费者燃气燃烧器具的气源适配范围、安装和安全使用说明等内容，并按照规定或者约定向燃气用户提供售后服务。

[第 29 条 · 第一款售后服务点 · 查看 Lean 形式化](宁波市燃气管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款售后服务点。在本市从事燃气燃烧器具生产或销售的单位可自行或委托在本市设立服务点 -/
def meetsServicePointDuty
    (producesLocally sellsLocally ownLocalPoint entrustedLocalPoint : Bool) : Bool :=
  !(producesLocally || sellsLocally) || ownLocalPoint || entrustedLocalPoint

theorem noLocalPointFailsDuty (producesLocally sellsLocally : Bool)
    (covered : (producesLocally || sellsLocally) = true) :
    meetsServicePointDuty producesLocally sellsLocally false false = false := by
  simp [meetsServicePointDuty, covered]

example : meetsServicePointDuty true false true false = true := by decide
example : meetsServicePointDuty false true false true = true := by decide
example : meetsServicePointDuty false true false false = false := by decide
```

</details>

### [宁波市爱国卫生条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29)

索引公布日 2012-04-09。

> 第二十二条　市和县（市）、区爱卫会可以聘任志愿者担任爱国卫生监督员，开展所在区域的社会卫生监督，对违法行为进行制止并协助有关部门查处。
> 爱国卫生监督员在执行监督检查时应当佩带标志并出示证件。

[第 22 条 · 爱国卫生监督员检查要求 · 查看 Lean 形式化](宁波市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱国卫生监督员检查要求。获聘志愿者担任爱国卫生监督员，在执行监督检查时须同时佩带标志和出示证件。 -/
def inspectionCredentialsCompliant (inspecting wearingBadge showingCredentials : Bool) : Bool :=
  !inspecting || (wearingBadge && showingCredentials)

theorem badgeAloneInsufficientDuringInspection :
    inspectionCredentialsCompliant true true false = false := by decide

example : inspectionCredentialsCompliant true true true = true := by decide
example : inspectionCredentialsCompliant true false true = false := by decide
```

</details>

> 第二十七条　违反本条例，其他法律、法规已有规定的，由有关部门依照其规定处理。有关部门未处理的，市和县（市）、区爱卫会应当督促其及时处理；有关部门拒不处理的，由同级人民政府通报批评并责令处理。

[第 27 条 · 其他法律法规已有规定时的处理顺序 · 查看 Lean 形式化](宁波市爱国卫生条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他法律法规已有规定时的处理顺序。已有其他法律法规规定时，有关部门依其规定处理；未处理则由爱卫会督促，拒不处理则由同级政府通报批评并责令处理。模型以部门处理状态表示本条中的监督措施触发条件。 -/
inductive DepartmentHandling where
  | handled | unresolved | refused
  deriving DecidableEq

inductive SupervisoryAction where
  | urgeTimelyHandling | reprimandAndOrderHandling
  deriving DecidableEq

def supervisoryActions (otherLawApplies : Bool) (status : DepartmentHandling) :
    List SupervisoryAction :=
  if otherLawApplies then
    match status with
    | .handled => []
    | .unresolved => [.urgeTimelyHandling]
    | .refused => [.urgeTimelyHandling, .reprimandAndOrderHandling]
  else []

theorem refusalTriggersReprimandAndOrder :
    SupervisoryAction.reprimandAndOrderHandling ∈ supervisoryActions true .refused := by
  decide

example : SupervisoryAction.urgeTimelyHandling ∈ supervisoryActions true .unresolved := by
  decide
example : SupervisoryAction.reprimandAndOrderHandling ∉ supervisoryActions true .unresolved := by
  decide
```

</details>

### [宁波市献血条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1)

索引公布日 2020-06-05，施行日 2020-06-05。

> 第十九条　本市为献血者提供献血保险。献血保险费从献血工作经费中列支。
> 血站和献血者所在单位应当给予献血者人文关怀。

[第 19 条 · 献血者保险、经费和人文关怀 · 查看 Lean 形式化](宁波市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血者保险、经费和人文关怀。本市提供保险，以献血工作经费列支保费。血站和所在单位均应给予人文关怀。 -/
def donorSupportCompliant (insurance fundedFromProgram stationCare employerCare : Bool) : Bool :=
  insurance && fundedFromProgram && stationCare && employerCare

theorem donorInsuranceFundingRequired (fundedFromProgram : Bool)
    (h : donorSupportCompliant true fundedFromProgram true true = true) :
    fundedFromProgram = true := by
  simpa [donorSupportCompliant] using h

example : donorSupportCompliant true true true true = true := by decide
example : donorSupportCompliant true false true true = false := by decide
example : donorSupportCompliant true true true false = false := by decide
```

</details>

> 第二十条　血站应当定期向社会公开采供血信息，供公众查询，但对献血者个人信息应当予以保密。

[第 20 条 · 信息公开和献血者个人信息保密 · 查看 Lean 形式化](宁波市献血条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息公开和献血者个人信息保密。血站定期向社会公开相应信息并供公众查询，同时应保密献血者个人信息。 -/
def donorDisclosureCompliant (periodic publicAccess keepsPersonalDataPrivate : Bool) : Bool :=
  periodic && publicAccess && keepsPersonalDataPrivate

theorem disclosureRequiresAccessAndPrivacy (publicAccess keepsPersonalDataPrivate : Bool)
    (h : donorDisclosureCompliant true publicAccess keepsPersonalDataPrivate = true) :
    publicAccess = true ∧ keepsPersonalDataPrivate = true := by
  cases publicAccess <;> cases keepsPersonalDataPrivate <;>
    simp_all [donorDisclosureCompliant]

example : donorDisclosureCompliant true true true = true := by decide
example : donorDisclosureCompliant true true false = false := by decide
example : donorDisclosureCompliant true false true = false := by decide
```

</details>

> 第二十七条　本市建立血液管理信息网络系统，为献血和用血提供信息服务。

[第 27 条 · 血液信息服务 · 查看 Lean 形式化](宁波市献血条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 血液信息服务。建立管理信息网络，为献血和用血分别提供信息。 -/
def bloodInformationServices (networkManagementSystem informationForDonation informationForBloodUse : Bool) : Bool :=
  networkManagementSystem && informationForDonation && informationForBloodUse

theorem bloodInformationServicesIff (networkManagementSystem informationForDonation informationForBloodUse : Bool) :
    bloodInformationServices networkManagementSystem informationForDonation informationForBloodUse = true ↔ networkManagementSystem = true ∧ informationForDonation = true ∧ informationForBloodUse = true := by
  simp [bloodInformationServices, Bool.and_eq_true, and_assoc]

example : bloodInformationServices true true true = true := by decide
example : bloodInformationServices false true true = false := by decide
example : bloodInformationServices true false true = false := by decide
example : bloodInformationServices true true false = false := by decide
```

</details>

> 第三十二条　本条例施行前在本市无偿献血和义务献血的公民，本条例施行后其本人、配偶和直系亲属需要医疗临床用血的，按照本条例的规定执行。

[第 32 条 · 施行前献血的待遇衔接 · 查看 Lean 形式化](宁波市献血条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行前献血的待遇衔接。此前在本市无偿或义务献血者及配偶直系亲属，实施后需临床用血时适用条例。 -/
def legacyDonationRule (cityEligibleDonation coveredRelative clinicalUse : Bool) (donation effective patientUse : Nat) : Bool :=
  cityEligibleDonation && coveredRelative && clinicalUse && decide (donation < effective ∧ effective ≤ patientUse)
theorem legacyBloodDonationTransition (donation effective patientUse : Nat) :
    legacyDonationRule true true true donation effective patientUse = true ↔
    donation < effective ∧ effective ≤ patientUse := by simp [legacyDonationRule]
example : legacyDonationRule true true true 9 10 10 = true := by decide
example : legacyDonationRule true true true 10 10 10 = false := by decide
```

</details>

### [宁波市环境污染防治规定](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2)

索引公布日 2019-04-18，施行日 2019-07-01。

> 第二十七条　违反本规定的行为，法律、法规已有法律责任规定的，依照其规定处理。
> 经法定程序，本市对建筑施工噪声污染、社会生活噪声污染和娱乐、饮食服务业油烟污染等污染防治事项实行综合行政执法的，相关行政处罚及相关行政监督检查、行政强制措施由综合行政执法部门实施。

[第 27 条 · 第二款 · 查看 Lean 形式化](宁波市环境污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。事项经法定程序纳入本市综合行政执法时，相关处罚、监督检查和强制措施由综合行政执法部门实施 -/
def integratedDepartmentHandles (lawfulIntegration measureRelated : Bool) : Bool :=
  lawfulIntegration && measureRelated

theorem integratedDepartmentHandlesRelatedMeasure :
    integratedDepartmentHandles true true = true := by decide

example : integratedDepartmentHandles false true = false := by decide
example : integratedDepartmentHandles true false = false := by decide
```

</details>

> 第三十五条　企业事业单位和其他生产经营者拒不履行市和区县（市）人民政府及有关部门依法作出的责令停产、停业、关闭或者停产整顿决定，继续违法生产的，市和区县（市）人民政府可以作出停止或者限制向其供水、供电、供气的决定。供电、供水、供气企业应当予以配合。

[第 35 条 · 市和区县（市）政府决定条件 · 查看 Lean 形式化](宁波市环境污染防治规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和区县（市）政府决定条件。适用主体拒不履行依法作出的列举决定并继续违法生产时，政府可以作出停止或限制供水、供电、供气的决定 -/
def mayDecideUtilityRestriction
    (coveredOperator lawfulListedDecision refuses continuedUnlawfulProduction : Bool) : Bool :=
  coveredOperator && lawfulListedDecision && refuses && continuedUnlawfulProduction

theorem utilityDecisionRequiresContinuedProduction
    (coveredOperator lawfulListedDecision refuses : Bool) :
    mayDecideUtilityRestriction coveredOperator lawfulListedDecision refuses false = false := by
  simp [mayDecideUtilityRestriction]

example : mayDecideUtilityRestriction true true true true = true := by decide
example : mayDecideUtilityRestriction true false true true = false := by decide
example : mayDecideUtilityRestriction true true false true = false := by decide
```

</details>

### [宁波市生产经营单位安全生产主体责任规定](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98)

索引公布日 2021-04-02，施行日 2021-07-01。

> 第二十二条　生产经营单位的工会依法对本单位的安全生产工作实施监督，组织从业人员参加安全生产监督管理工作，督促建立和落实安全生产责任制，维护从业人员在安全生产方面的合法权益。

[第 22 条 · 工会职责 · 查看 Lean 形式化](宁波市生产经营单位安全生产主体责任规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会职责。按本条分别记录工会依法监督、组织从业人员参与、督促建立和落实责任制、维护从业人员合法权益 -/
def unionDutiesFulfilled (lawfulOversight workerParticipation
    urgedEstablishment urgedImplementation defendedWorkerRights : Bool) : Bool :=
  lawfulOversight && workerParticipation && urgedEstablishment &&
    urgedImplementation && defendedWorkerRights

theorem workerParticipationRequired (oversight establishment implementation rights : Bool) :
    unionDutiesFulfilled oversight false establishment implementation rights = false := by
  simp [unionDutiesFulfilled]

example : unionDutiesFulfilled true true true true true = true := by decide
example : unionDutiesFulfilled true false true true true = false := by decide
example : unionDutiesFulfilled true true true false true = false := by decide
```

</details>

> 第三十二条　本规定下列用语的含义为：
> （一）生产经营单位的主要负责人，是指对本单位生产经营活动负有全面领导责任、具有最终决策权的法定代表人、实际控制人或者其他主要决策人。
> （二）生产经营单位的从业人员,是指生产经营单位中从事生产经营活动的所有人员，包括劳动合同制员工、被派遣劳动者、临时聘用人员、中等职业学校以及高等学校的实习学生等。

[第 32 条 · 第一项 · 查看 Lean 形式化](宁波市生产经营单位安全生产主体责任规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项。主要负责人属于法定代表人、实际控制人或其他主要决策人，并对本单位生产经营活动负有全面领导责任且有最终决策权 -/
def isPrincipalResponsiblePerson (legalRepresentative actualController
    otherPrincipalDecisionMaker comprehensiveLeadership finalDecisionAuthority : Bool) : Bool :=
  (legalRepresentative || actualController || otherPrincipalDecisionMaker) &&
    comprehensiveLeadership && finalDecisionAuthority

theorem finalDecisionAuthorityRequired (representative controller decisionMaker leadership : Bool) :
    isPrincipalResponsiblePerson representative controller decisionMaker leadership false = false := by
  simp [isPrincipalResponsiblePerson]

example : isPrincipalResponsiblePerson false true false true true = true := by decide
example : isPrincipalResponsiblePerson true false false true false = false := by decide
example : isPrincipalResponsiblePerson true false false false true = false := by decide
```

</details>

### [宁波市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f)

索引公布日 2019-06-13，施行日 2019-10-01。

> 第五十一条　违反本条例第十六条规定，应当受到行政罚款处罚的，违法行为人可以向市容环境卫生主管部门自愿申请参加与生活垃圾分类工作相关的社会服务，市容环境卫生主管部门可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，市容环境卫生主管部门可以依法从轻、减轻或者不予处罚。

[第 51 条 · 违反第十六条后的社会服务及处罚裁量 · 查看 Lean 形式化](宁波市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十六条后的社会服务及处罚裁量。在应受行政罚款时可自愿申请相关社会服务，主管部门裁量安排，参加并完成相应服务后可依法从轻、减轻或者不予处罚 -/
def mayApplyForWasteService (violatedArticle16 subjectToFine : Bool) : Bool :=
  violatedArticle16 && subjectToFine

def mayArrangeWasteService (violatedArticle16 subjectToFine appliedVoluntarily
    circumstancesSupportArrangement : Bool) : Bool :=
  mayApplyForWasteService violatedArticle16 subjectToFine &&
    appliedVoluntarily && circumstancesSupportArrangement

def mayConsiderWastePenaltyRelief (violatedArticle16 subjectToFine participated
    completedCorrespondingService : Bool) : Bool :=
  mayApplyForWasteService violatedArticle16 subjectToFine &&
    participated && completedCorrespondingService

theorem applicationDoesNotSatisfyCompletionCondition
    (circumstancesSupportArrangement participated : Bool)
    (_arrangementPossible : mayArrangeWasteService true true true
      circumstancesSupportArrangement = true) :
    mayConsiderWastePenaltyRelief true true participated false = false := by
  cases participated <;> rfl

example : mayConsiderWastePenaltyRelief true true true true = true := rfl
example : mayConsiderWastePenaltyRelief false true true true = false := rfl
example : mayArrangeWasteService true true false true = false := rfl
```

</details>

> 第五十六条　违反本条例规定受到行政处罚的，依照《浙江省公共信用信息管理条例》规定属于不良信息的，应当记入有关个人、单位信用档案。

[第 56 条 · 行政处罚信息记入信用档案的条件 · 查看 Lean 形式化](宁波市生活垃圾分类管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚信息记入信用档案的条件。违反本条例受到行政处罚且依省公共信用信息管理条例属于不良信息的，应记入有关个人或单位信用档案 -/
def mustRecordWastePenaltyCredit (violatedRegulation receivedAdministrativePenalty
    adverseUnderProvincialRegulation : Bool) : Bool :=
  violatedRegulation && receivedAdministrativePenalty && adverseUnderProvincialRegulation

theorem penaltyWithoutAdverseClassificationDoesNotRequireEntry :
    mustRecordWastePenaltyCredit true true false = false := rfl

example : mustRecordWastePenaltyCredit true true true = true := rfl
example : mustRecordWastePenaltyCredit true false true = false := rfl
example : mustRecordWastePenaltyCredit false true true = false := rfl
```

</details>

### [宁波市甬江奉化江余姚江河道管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508)

索引公布日 2019-08-20，施行日 2019-08-20。

> 第二条　本条例适用于甬江、奉化江、余姚江河道（以下简称三江河道）及其配套工程的规划、整治、利用、保护和其他相关管理活动。
> 河道内的航道，同时适用有关航道管理的法律、法规。

[第 2 条 · 适用范围和河道内航道的并行适用 · 查看 Lean 形式化](宁波市甬江奉化江余姚江河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围和河道内航道的并行适用。三江河道及其配套工程的相关活动纳入条例范围，涉及三江河道内航道的同时适用航道管理法律法规 -/
inductive ManagedActivity where
  | river
  | supportingWorks
  | outside
  deriving DecidableEq

def applyRiverOrdinance : ManagedActivity → Bool
  | .river | .supportingWorks => true
  | .outside => false

def applyConcurrentChannelRules (activity : ManagedActivity) (inRiverChannel : Bool) : Bool :=
  applyRiverOrdinance activity && inRiverChannel

theorem concurrentChannelRules (activity : ManagedActivity) (inRiverChannel : Bool) :
    applyConcurrentChannelRules activity inRiverChannel = true ↔
      (activity = .river ∨ activity = .supportingWorks) ∧ inRiverChannel = true := by
  cases activity <;> cases inRiverChannel <;> decide

example : applyConcurrentChannelRules .river true = true := by decide
example : applyConcurrentChannelRules .supportingWorks false = false := by decide
```

</details>

> 第四条　市水行政主管部门是三江河道的主管机关，负责三江河道的监督管理,其所属的市三江河道管理机构具体承担三江河道的相关管理工作。
> 沿江区（市）水行政主管部门按照规定的职责负责本行政区域内三江河道的相关管理工作。

[第 4 条 · 第二款沿江区（市）水行政主管部门职责 · 查看 Lean 形式化](宁波市甬江奉化江余姚江河道管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款沿江区（市）水行政主管部门职责。沿江区（市）水行政主管部门按规定的职责处理本行政区域内的三江河道相关管理工作 -/
def districtWaterAuthorityResponsible (assignedDuty inDistrict threeRiverMatter : Bool) : Bool :=
  assignedDuty && inDistrict && threeRiverMatter

theorem districtWaterAuthorityConditions (assignedDuty inDistrict threeRiverMatter : Bool) :
    districtWaterAuthorityResponsible assignedDuty inDistrict threeRiverMatter = true ↔
      assignedDuty = true ∧ inDistrict = true ∧ threeRiverMatter = true := by
  cases assignedDuty <;> cases inDistrict <;> cases threeRiverMatter <;> decide

example : districtWaterAuthorityResponsible true true true = true := by decide
example : districtWaterAuthorityResponsible true false true = false := by decide
```

</details>

> 第三十四条　本条例所称的三江河道为甬江、奉化江、余姚江中的下列河段：甬江自宁波市区三江口至镇海出海口河段，奉化江自奉化方桥三江交汇处至宁波市区三江口河段，余姚江自余姚蜀山大闸至宁波市区三江口河段。
> 前款所称宁波市区三江口为新江桥、甬江大桥、江厦桥之间的水域；镇海出海口为镇海外游山东长跳咀与北仑夏老太婆礁灯连线。

[第 34 条 · 三江河段及地理边界 · 查看 Lean 形式化](宁波市甬江奉化江余姚江河道管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三江河段及地理边界。分别记录甬江、奉化江和余姚江法定河段端点，并标识两个术语的地理构成。 -/
inductive River where
  | yong | fenghua | yuyao
def threeRiverEndpoints : River → String × String
  | .yong => ("宁波市区三江口", "镇海出海口")
  | .fenghua => ("奉化方桥三江交汇处", "宁波市区三江口")
  | .yuyao => ("余姚蜀山大闸", "宁波市区三江口")
def cityConfluenceBridges : List String := ["新江桥", "甬江大桥", "江厦桥"]
def zhenhaiEstuaryLine : String × String := ("镇海外游山东长跳咀", "北仑夏老太婆礁灯")
theorem allThreeRiversReachCityConfluence (river : River) :
    (threeRiverEndpoints river).1 = "宁波市区三江口" ∨
    (threeRiverEndpoints river).2 = "宁波市区三江口" := by
  cases river <;> decide
example : (threeRiverEndpoints .yuyao).1 = "余姚蜀山大闸" := by decide
example : (threeRiverEndpoints .yuyao).1 ≠ "镇海出海口" := by decide
```

</details>

> 第三十五条　本条例所称的护堤地为三江河道堤防背水坡脚起向外延伸十米的地带；有护塘河的，以护塘河为界。

[第 35 条 · 护堤地界线 · 查看 Lean 形式化](宁波市甬江奉化江余姚江河道管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 护堤地界线。从堤防背水坡脚外延十米，有护塘河的改以护塘河为界。 -/
def withinLeveeProtection (hasProtectiveRiver withinProtectiveRiverBoundary : Bool)
    (distanceFromLandsideFoot : Nat) : Bool :=
  if hasProtectiveRiver then withinProtectiveRiverBoundary else decide (distanceFromLandsideFoot ≤ 10)
theorem leveeDefaultBoundary (withinProtectiveRiverBoundary : Bool) (distanceFromLandsideFoot : Nat) :
    withinLeveeProtection false withinProtectiveRiverBoundary distanceFromLandsideFoot = true ↔
    distanceFromLandsideFoot ≤ 10 := by simp [withinLeveeProtection]
example : withinLeveeProtection false false 10 = true := by decide
example : withinLeveeProtection false false 11 = false := by decide
example : withinLeveeProtection true true 11 = true := by decide
```

</details>

### [宁波市电动自行车充电安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3)

索引公布日 2023-10-11，施行日 2024-01-01。

> 第五条　机关、团体、企业、事业等单位，住宅小区以外居住人员较为集中的集体宿舍、公寓等场所的管理责任人应当设置符合安全要求的充电设施。
> 公共场所设置的集中充电设施，应当具备过充断开、过流保护、短路保护等功能，按照规范配备监控、报警、灭火等设备；在室内场所设置的，还应当采取防火防烟分隔措施。

[第 5 条 · 第一款中集中居住场所的管理责任 · 查看 Lean 形式化](宁波市电动自行车充电安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款中集中居住场所的管理责任。住宅小区以外且居住人员较为集中的集体宿舍、公寓等场所，其管理责任人负有设置充电设施的义务 -/
def residentialSiteProvisionDuty
    (isSiteManager isCollectiveResidence outsideResidentialCompound residentsConcentrated : Bool) :
    Bool :=
  isSiteManager && isCollectiveResidence && outsideResidentialCompound && residentsConcentrated

theorem responsibleManagerOfConcentratedResidence :
    residentialSiteProvisionDuty true true true true = true := by decide

example : residentialSiteProvisionDuty true true true false = false := by decide
example : residentialSiteProvisionDuty true true false true = false := by decide
example : residentialSiteProvisionDuty false true true true = false := by decide
```

</details>

> 第十条　电动三轮车、电动摩托车的充电行为及其监督管理，依照本规定执行。

[第 10 条 · 参照车型的适用事项 · 查看 Lean 形式化](宁波市电动自行车充电安全管理规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照车型的适用事项。电动三轮车和电动摩托车的充电行为及充电监督管理适用本规定 -/
inductive VehicleForExtension where
  | electricTricycle
  | electricMotorcycle
  | other
  deriving DecidableEq

inductive MatterForExtension where
  | charging
  | chargingOversight
  | other
  deriving DecidableEq

def appliesByChargingExtension (vehicle : VehicleForExtension) (matter : MatterForExtension) :
    Bool :=
  (decide (vehicle = .electricTricycle) || decide (vehicle = .electricMotorcycle)) &&
    (decide (matter = .charging) || decide (matter = .chargingOversight))

theorem chargingOversightIncludedForBoth :
    appliesByChargingExtension .electricTricycle .chargingOversight = true ∧
    appliesByChargingExtension .electricMotorcycle .chargingOversight = true := by decide

example : appliesByChargingExtension .electricMotorcycle .charging = true := by decide
example : appliesByChargingExtension .electricTricycle .other = false := by decide
example : appliesByChargingExtension .other .charging = false := by decide
```

</details>

### [宁波市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c)

索引公布日 2020-10-10，施行日 2021-01-01。

> 第二条　本市行政区域内电梯的生产（包括设计、制造、安装、改造、修理）、使用、维护保养、检验、检测、监测、应急救援和监督管理等活动，适用本条例。
> 本条例所称电梯，包括乘客电梯、载货电梯、自动扶梯、自动人行道等，具体范围按照国家规定的特种设备目录执行。
> 非公共场所安装且仅供单一家庭使用的电梯，不适用本条例。

[第 2 条 · 条例适用范围及家用例外 · 查看 Lean 形式化](宁波市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围及家用例外。对本市行政区域内目录所及电梯的列举活动，非公共场所与单一家庭专用同时成立时排除适用 -/
def elevatorRegulationApplies
    (inCity coveredElevatorActivity nonpublicLocation singleHousehold : Bool) : Bool :=
  inCity && coveredElevatorActivity && !(nonpublicLocation && singleHousehold)

theorem residentialExceptionRequiresBoth (nonpublicLocation singleHousehold : Bool)
    (h : elevatorRegulationApplies true true nonpublicLocation singleHousehold = false) :
    nonpublicLocation = true ∧ singleHousehold = true := by
  cases nonpublicLocation <;> cases singleHousehold <;>
    simp_all [elevatorRegulationApplies]

example : elevatorRegulationApplies true true true true = false := by decide
example : elevatorRegulationApplies true true true false = true := by decide
```

</details>

> 第二十二条　电梯使用单位对电梯进行修理、改造、更新的，应当事先编制施工方案，明确施工理由、内容、经费预算以及分摊比例、施工单位选择方式等，征得电梯所有权人同意后方可施工；电梯使用单位与电梯所有权人意见不一致的，由区县（市）市场监督管理部门或者当地镇（乡）人民政府、街道办事处协调处理。
> 电梯所有权人可以查阅电梯相关费用收支情况，电梯使用管理、维护保养记录和检验、检测、安全评估报告，监督电梯使用单位、维护保养单位等履行电梯安全相关义务。

[第 22 条 · 施工前方案与同意 · 查看 Lean 形式化](宁波市电梯安全条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工前方案与同意。电梯使用单位修理、改造、更新时，施工前须编制具备所列要素的施工方案并征得所有权人同意 -/
structure ElevatorWorkPlan where
  hasReason : Bool
  hasScope : Bool
  hasBudget : Bool
  hasCostShares : Bool
  hasContractorSelectionMethod : Bool

def satisfiesPriorWorkConditions (plan : ElevatorWorkPlan) (ownerConsent : Bool) : Bool :=
  plan.hasReason && plan.hasScope && plan.hasBudget && plan.hasCostShares &&
    plan.hasContractorSelectionMethod && ownerConsent

theorem completePlanStillRequiresOwnerConsent (plan : ElevatorWorkPlan)
    (h : satisfiesPriorWorkConditions plan true = true) :
    satisfiesPriorWorkConditions plan false = false ∧
      ∀ consent, satisfiesPriorWorkConditions plan consent = consent := by
  unfold satisfiesPriorWorkConditions at h ⊢
  simp only [Bool.and_true] at h
  simp [h]

example : satisfiesPriorWorkConditions ⟨true, true, true, true, true⟩ true = true := by decide
example : satisfiesPriorWorkConditions ⟨true, true, true, true, false⟩ true = false := by decide
example : satisfiesPriorWorkConditions ⟨true, true, true, true, true⟩ false = false := by decide
```

</details>

### [宁波市矛盾纠纷多元化解条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c)

索引公布日 2025-04-08，施行日 2025-06-01。

> 第二十一条　具有行政调解职责的行政机关应当规范行政调解程序，可以设立行政调解组织，在司法行政部门指导下建立并公开行政调解事项清单，明确依法可以调解的纠纷范围，化解相关行政争议和民事纠纷。

[第 21 条 · 行政调解事项清单程序 · 查看 Lean 形式化](宁波市矛盾纠纷多元化解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政调解事项清单程序。具有行政调解职责的行政机关应当在司法行政部门指导下建立并公开行政调解事项清单。 -/
def administrativeMediationListDutyUnmet
    (hasMediationDuty guided listEstablished listPublished : Bool) : Bool :=
  hasMediationDuty && !(guided && listEstablished && listPublished)

theorem unpublishedListLeavesDutyUnmet :
    administrativeMediationListDutyUnmet true true true false = true := by decide

example : administrativeMediationListDutyUnmet true false true true = true := by decide
example : administrativeMediationListDutyUnmet true true true true = false := by decide
example : administrativeMediationListDutyUnmet false false false false = false := by decide
```

</details>

> 第二十八条　人民检察院在办理案件过程中，对符合和解法定条件或者依法可以调解的案件，可以引导当事人通过和解或者调解方式化解，必要时可以组织召开听证会，邀请相关组织、人员参与，促成矛盾纠纷化解。
> 人民检察院依法通过提出检察建议、支持起诉、提起诉讼等方式履行公益诉讼职能，预防和化解矛盾纠纷。

[第 28 条 · 人民检察院办理案件时引导当事人和解或者调解 · 查看 Lean 形式化](宁波市矛盾纠纷多元化解条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民检察院办理案件时引导当事人和解或者调解。办理案件过程中，符合和解法定条件或者依法可以调解的案件，可以引导当事人通过相应方式化解。 -/
def mayGuideResolution (handlingCase legallyEligibleForSettlement legallyMediable : Bool) :
    Bool :=
  handlingCase && (legallyEligibleForSettlement || legallyMediable)

theorem mediationAloneCanQualifyDuringCaseHandling :
    mayGuideResolution true false true = true := by decide

example : mayGuideResolution true true false = true := by decide
example : mayGuideResolution true false false = false := by decide
example : mayGuideResolution false true true = false := by decide
```

</details>

### [宁波市社会信用条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4)

索引公布日 2023-04-11，施行日 2023-07-01。

> 第十二条　市公共信用信息补充目录应当限制在下列范围内：
> （一）信用主体获得县级以上公共管理机构和群团组织给予表彰奖励等信息；
> （二）经有关机关认定的志愿服务、见义勇为、慈善捐赠等公益服务信息；
> （三）信用主体骗取政府荣誉、项目、专业技术资格等的信息；
> （四）监察、审计等依法履行监督职责的机关在对公共管理机构及其工作人员进行监督检查中产生、获取的信用信息；
> （五）本市地方性法规规定的其他信息。

[第 12 条 · 补充目录中的表彰奖励和公益服务信息 · 查看 Lean 形式化](宁波市社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补充目录中的表彰奖励和公益服务信息。表彰奖励项核对授予机关或组织的类型与层级，公益服务项核对是否经有关机关认定 -/
inductive CatalogAwardIssuer where
  | publicManagementBody
  | massOrganization
  | other

def awardFitsCatalogItem (issuer : CatalogAwardIssuer) (countyLevelOrAbove : Bool) : Bool :=
  match issuer with
  | .publicManagementBody | .massOrganization => countyLevelOrAbove
  | .other => false

def publicServiceFitsCatalogItem (recognizedByRelevantAuthority : Bool) : Bool :=
  recognizedByRelevantAuthority

theorem belowCountyLevelOutsideAwardItem (issuer : CatalogAwardIssuer) :
    awardFitsCatalogItem issuer false = false := by
  cases issuer <;> decide

example : publicServiceFitsCatalogItem true = true := by decide
example : publicServiceFitsCatalogItem false = false := by decide
example : awardFitsCatalogItem .massOrganization true = true := by decide
example : awardFitsCatalogItem .publicManagementBody false = false := by decide
```

</details>

> 第三十三条　被公共管理机构认定为失信行为的信用主体具有主动改正违法行为、消除不良影响等情形的，可以向信用信息认定单位、市信用工作机构提出修复申请；符合国家和省信用修复有关规定的，信用信息认定单位应当作出信用修复决定。市信用工作机构根据信用修复决定删除失信信息或者对修复情况予以标注。
> 信用主体被列入严重失信名单的，不适用前款规定。严重失信名单移出的具体条件、程序以及救济措施按照国家和省有关规定执行。

[第 33 条 · 第一款所定信用修复申请和决定 · 查看 Lean 形式化](宁波市社会信用条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所定信用修复申请和决定。公共管理机构作出失信认定、具备修复情形且未列入严重失信名单时可提出申请，符合国家和省规定时认定单位应作出信用修复决定 -/
def canApplyForCreditRepair (publicBodyDetermination repairCircumstances seriouslyListed : Bool) :
    Bool :=
  publicBodyDetermination && repairCircumstances && !seriouslyListed

def mustDecideCreditRepair
    (publicBodyDetermination repairCircumstances seriouslyListed compliesWithRules : Bool) :
    Bool :=
  canApplyForCreditRepair publicBodyDetermination repairCircumstances seriouslyListed &&
    compliesWithRules

theorem seriousListingExcludesFirstParagraph (determination circumstances complies : Bool) :
    canApplyForCreditRepair determination circumstances true = false ∧
    mustDecideCreditRepair determination circumstances true complies = false := by
  cases determination <;> cases circumstances <;> cases complies <;> decide

example : canApplyForCreditRepair true true false = true := by decide
example : canApplyForCreditRepair true true true = false := by decide
example : mustDecideCreditRepair true true false true = true := by decide
example : mustDecideCreditRepair true true false false = false := by decide
```

</details>

### [宁波市科学技术普及条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56)

索引公布日 2018-12-19，施行日 2019-03-01。

> 第十四条　对纳入名录的市科普教育基地，市科学技术协会应当设置统一标志，并会同市科学技术、教育等部门组织有关专家每两年一次进行评估。
> 经评估后发现科普教育基地不再符合本条例第十三条第一款规定条件的，由市科学技术协会将其从名录中删除并撤除相关标志后，向社会公布。

[第 14 条 · 名录基地的周期评估与不合条件后的处置 · 查看 Lean 形式化](宁波市科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 名录基地的周期评估与不合条件后的处置。对纳入名录的市科普教育基地每两年评估一次，经评估发现不再符合条件的，删除名录记录并撤除标志后向社会公布 -/
def biennialEvaluationTriggered (listed : Bool) (elapsedYears : Nat) : Bool :=
  listed && decide (2 ≤ elapsedYears)

def readyToAnnounceRemoval
    (listedBeforeEvaluation failedEvaluation removedFromList signRemoved : Bool) : Bool :=
  listedBeforeEvaluation && failedEvaluation && removedFromList && signRemoved

theorem removalAloneInsufficient (listed failed : Bool) :
    readyToAnnounceRemoval listed failed true false = false := by
  simp [readyToAnnounceRemoval]

example : biennialEvaluationTriggered true 2 = true := by decide
example : biennialEvaluationTriggered true 1 = false := by decide
example : readyToAnnounceRemoval true true true true = true := by decide
example : readyToAnnounceRemoval true true true false = false := by decide
```

</details>

> 第十八条　每年5月的第三周为宁波科技活动周，每年9月的第三周为宁波科普宣传周。
> 科普场馆、科普教育基地应当在宁波科技活动周、宁波科普宣传周期间向公众免费或者优惠开放。
> 科学技术主管部门、科学技术协会应当在宁波科技活动周、宁波科普宣传周期间会同相关部门和单位，组织开展各项公益性、普惠性主题科普活动。

[第 18 条 · 科技活动周和科普宣传周期间的开放 · 查看 Lean 形式化](宁波市科学技术普及条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技活动周和科普宣传周期间的开放。每年五月第三周和九月第三周，科普场馆与科普教育基地应免费或优惠向公众开放 -/
def designatedScienceWeek (month week : Nat) : Bool :=
  decide ((month = 5 ∨ month = 9) ∧ week = 3)

def meetsScienceWeekOpening
    (coveredVenue : Bool) (month week : Nat) (openToPublic free discounted : Bool) : Bool :=
  coveredVenue && designatedScienceWeek month week && openToPublic && (free || discounted)

theorem discountedOpeningInDesignatedWeek (month week : Nat) (free : Bool)
    (scheduled : designatedScienceWeek month week = true) :
    meetsScienceWeekOpening true month week true free true = true := by
  simp [meetsScienceWeekOpening, scheduled]

example : meetsScienceWeekOpening true 5 3 true false true = true := by decide
example : meetsScienceWeekOpening true 9 3 true false false = false := by decide
example : meetsScienceWeekOpening true 9 3 false true false = false := by decide
```

</details>

### [宁波市科技创新条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c)

索引公布日 2025-04-14，施行日 2025-06-01。

> 第三十九条　鼓励企业采取股权、期权、分红等方式，激励科学技术人员和经营管理人员开展科技创新活动；对在科技成果研发、转化中作出贡献的人员，企业可以按照约定给予科技成果入股后的股权、期权和分红激励。
> 支持高等学校、科研机构、企业建立和完善职务科技成果资产单列管理制度。成果完成单位可以对利用财政性资金和本单位资金形成的职务科技成果，赋予成果完成人、团队一定比例的科技成果所有权或者长期使用权。

[第 39 条 · 职务科技成果权利赋予 · 查看 Lean 形式化](宁波市科技创新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务科技成果权利赋予。第二款规定成果完成单位可以对利用财政性资金和本单位资金形成的职务科技成果，向成果完成人或团队赋予一定比例的所有权或者长期使用权。 -/
def article39GrantRoute (dutyResult fiscalFunding unitFunding isCompletionUnit isCompleterOrTeam : Bool) : Bool :=
  dutyResult && fiscalFunding && unitFunding && isCompletionUnit && isCompleterOrTeam

theorem article39_requires_unit_funding (dutyResult fiscalFunding isCompletionUnit isCompleterOrTeam : Bool)
    (h : article39GrantRoute dutyResult fiscalFunding false isCompletionUnit isCompleterOrTeam = true) : False := by
  simp [article39GrantRoute] at h

example : article39GrantRoute true true true true true = true := by decide
example : article39GrantRoute true true false true true = false := by decide
example : article39GrantRoute true true true true false = false := by decide
```

</details>

> 第四十八条　本市建立政府投入为引导、企业投入为主体、社会资本广泛参与的多层次、多元化科技投入体系，逐步提高全社会科学技术研究开发经费占地区生产总值的比重。
> 市和区（县、市）人民政府财政性科学技术资金投入的增长幅度应当高于同级财政经常性收入的增长幅度。财政性科学技术资金投入用途按照国家和省、市相关规定执行。

[第 48 条 · 同级科技资金投入增长幅度 · 查看 Lean 形式化](宁波市科技创新条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级科技资金投入增长幅度。第二款要求财政性科学技术资金投入的增长幅度严格高于同级财政经常性收入的增长幅度。以相同单位的有符号整数示例表示增长幅度。 -/
def article48GrowthRequirement (scienceFundingGrowth recurringRevenueGrowth : Int) : Prop :=
  recurringRevenueGrowth < scienceFundingGrowth

theorem article48_equal_growth_fails (growth : Int) : ¬ article48GrowthRequirement growth growth := by
  exact Int.lt_irrefl growth

example : article48GrowthRequirement 7 5 := by
  unfold article48GrowthRequirement
  decide
example : ¬ article48GrowthRequirement 5 5 := by
  unfold article48GrowthRequirement
  decide
example : ¬ article48GrowthRequirement 4 5 := by
  unfold article48GrowthRequirement
  decide
```

</details>

### [宁波市精神卫生条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25)

索引公布日 2012-04-09。

> 第八条　市和县（市）、区卫生行政部门应当设立专门机构或者配备专职人员，具体承办精神卫生工作管理业务。

[第 8 条 · 市和县（市）、区卫生行政部门的管理业务设置 · 查看 Lean 形式化](宁波市精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和县（市）、区卫生行政部门的管理业务设置。有关部门应设立专门机构或者配备专职人员 -/
def meetsAdministrativeStaffingRule (hasSpecialUnit hasDedicatedStaff : Bool) : Bool :=
  hasSpecialUnit || hasDedicatedStaff

theorem dedicatedStaffRequiredWithoutSpecialUnit (hasDedicatedStaff : Bool)
    (h : meetsAdministrativeStaffingRule false hasDedicatedStaff = true) :
    hasDedicatedStaff = true := by
  simpa [meetsAdministrativeStaffingRule] using h

example : meetsAdministrativeStaffingRule true false = true := by decide
example : meetsAdministrativeStaffingRule false true = true := by decide
example : meetsAdministrativeStaffingRule false false = false := by decide
```

</details>

> 第四十四条　精神障碍者病愈后，依法享有入学、应试、就业等方面的权利，除国家另有规定外，有关单位不得以其曾患精神障碍为由，取消其入学、应试、就业等方面的资格。
> 精神障碍者病愈后，有权参加各种形式的职业技能培训，提高就业能力。劳动和社会保障部门、残联应当为精神障碍者提供就业培训和推荐就业服务。
> 精神障碍者病愈后，在劳动关系存续期间或者聘用合同期内，其所在单位应当为其安排适当的工种和岗位，在待遇和福利等方面不得歧视。

[第 44 条 · 第一款的入学、应试、就业资格保护 · 查看 Lean 形式化](宁波市精神卫生条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的入学、应试、就业资格保护。病愈后，除国家另有规定外，有关单位不得因曾患精神障碍而取消这三类资格 -/
inductive Eligibility where
  | schoolAdmission
  | examination
  | employment
  | other

def protectedFromCancellation
    (eligibility : Eligibility) (recovered separateNationalRule basedOnHistory : Bool) :
    Bool :=
  match eligibility with
  | .schoolAdmission | .examination | .employment =>
      recovered && !separateNationalRule && basedOnHistory
  | .other => false

theorem protectsEligibilityAfterRecovery (eligibility : Eligibility)
    (listed : eligibility ≠ .other) :
    protectedFromCancellation eligibility true false true = true := by
  cases eligibility <;> simp_all [protectedFromCancellation]

example : protectedFromCancellation .schoolAdmission true false true = true := by decide
example : protectedFromCancellation .examination true true true = false := by decide
example : protectedFromCancellation .employment true false false = false := by decide
```

</details>

### [宁波市终身教育促进条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44)

索引公布日 2014-12-09。

> 第十三条　教育、人力资源和社会保障、经济和信息化等部门和工会组织等单位在职责范围内负责在职人员教育培训工作。

[第 13 条 · 在职人员教育培训责任 · 查看 Lean 形式化](宁波市终身教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在职人员教育培训责任。适用部门和组织在自身职责范围内负责在职人员教育培训 -/
inductive TrainingBody
  | education | humanResourcesAndSocialSecurity | industryAndInformation
  | tradeUnion | other (covered : Bool)

def incumbentTrainingDuty (body : TrainingBody) (inRemit : Bool) : Bool :=
  inRemit &&
    (match body with
    | .other covered => covered
    | _ => true)

theorem outsideRemitNoDuty (body : TrainingBody) :
    incumbentTrainingDuty body false = false := rfl

example : incumbentTrainingDuty .tradeUnion true = true := rfl
example : incumbentTrainingDuty (.other false) true = false := rfl
```

</details>

> 第二十六条　图书馆、博物馆、文化馆、体育馆、科技馆、工人文化宫、美术馆等社会公共设施应当采取免费或者优惠的方式向市民开放，开展有益于提高市民素质的公益活动，满足市民接受终身教育的需求。

[第 26 条 · 社会公共设施开放及公益活动 · 查看 Lean 形式化](宁波市终身教育促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会公共设施开放及公益活动。适用的设施须以免费或优惠方式向市民开放，并开展有益于提高市民素质的公益活动 -/
inductive PublicAdmission
  | closedToResidents | free | discounted | regularPrice

def fulfillsPublicFacilityDuties (admission : PublicAdmission)
    (beneficialPublicActivity : Bool) : Bool :=
  (match admission with
    | .free | .discounted => true
    | _ => false) && beneficialPublicActivity

theorem regularAdmissionFailsOpeningDuty (beneficialPublicActivity : Bool) :
    fulfillsPublicFacilityDuties .regularPrice beneficialPublicActivity = false := rfl

example : fulfillsPublicFacilityDuties .discounted true = true := rfl
example : fulfillsPublicFacilityDuties .free false = false := rfl
```

</details>

### [宁波市经营燃放烟花爆竹安全管理规定](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4)

索引公布日 2021-04-08，施行日 2021-07-01。

> 第三条　本市海曙区、江北区、鄞州区内实行城市化管理的区域为禁止经营、燃放烟花爆竹地区，具体范围的确定或者调整由市人民政府依法决定，并向社会公告。
> 县（市）和镇海区、北仑区、奉化区禁止经营、燃放烟花爆竹的区域或者限制经营、燃放烟花爆竹的区域、期限，由当地人民政府根据本地实际依法决定，并向社会公告。
> 在春节、重大庆典活动或者重大公共活动期间，需要在禁止或者限制经营、燃放烟花爆竹的地区举行焰火燃放活动的，由市或者区县（市）人民政府依法决定，并向社会公告。

[第 3 条 · 区域决定和公告职责 · 查看 Lean 形式化](宁波市经营燃放烟花爆竹安全管理规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域决定和公告职责。市政府决定或调整三个区内实行城市化管理的禁区具体范围，其他区县（市）对其管辖区域的禁限区和期限依法决定。节庆等特别活动由市或区县（市）政府依法决定。各类决定向社会公告。 -/
inductive AreaDecision where
  | urbanBoundary | localRestriction | specialEvent
inductive GovernmentLevel where
  | municipal | countyLevel
def HasAuthority : AreaDecision → GovernmentLevel → Bool
  | .urbanBoundary, .municipal | .localRestriction, .countyLevel | .specialEvent, _ => true
  | _, _ => false
def MeetsProcedure (decision : AreaDecision) (level : GovernmentLevel)
    (lawful publiclyAnnounced : Bool) : Bool :=
  HasAuthority decision level && lawful && publiclyAnnounced
theorem announcement_required (decision level lawful) :
    MeetsProcedure decision level lawful false = false := by simp [MeetsProcedure]
example : MeetsProcedure .specialEvent .countyLevel true true = true := rfl
example : MeetsProcedure .urbanBoundary .countyLevel true true = false := rfl
```

</details>

> 第四条　禁止在下列地点燃放烟花爆竹：
> （一）文物保护单位；
> （二）车站、码头、机场等交通枢纽以及铁路线路安全保护区内；
> （三）易燃易爆物品生产、储存单位；
> （四）输变电设施安全保护区内；
> （五）机关、中小学校、幼儿园、医疗机构、养老服务机构；
> （六）山林、草原等重点防火区；
> （七）商品交易市场；
> （八）高层建筑；
> （九）市和区县（市）人民政府确定并公布的其他地点。
> 前款规定的禁止燃放烟花爆竹的具体范围，由公安机关会同有关部门划定，并设置警示标志。禁止燃放烟花爆竹地点的有关单位，应当做好本单位的安全看护工作。

[第 4 条 · 法定禁放地点和范围划定职责 · 查看 Lean 形式化](宁波市经营燃放烟花爆竹安全管理规定.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定禁放地点和范围划定职责。枚举本条明确列示的地点类别，其他地点须经有权政府确定并公布。公安机关会同有关部门划定具体范围并设置警示标志，有关单位承担本单位安全看护。 -/
inductive SiteKind where
  | heritage | transportHubOrRailZone | flammableOrExplosiveFacility
  | powerProtectionZone | publicServiceInstitution | firePreventionZone
  | commodityMarket | highRise | other
def ListedSite : SiteKind → Bool → Bool → Bool
  | .other, designated, published => designated && published
  | _, _, _ => true
def BoundaryDutiesMet (policeDelineated consultedDepartments warningSigns : Bool) : Bool :=
  policeDelineated && consultedDepartments && warningSigns
def SiteDutyMet (covered safetyCare : Bool) : Bool := !covered || safetyCare
theorem other_requires_publication (designated : Bool) :
    ListedSite .other designated false = false := by simp [ListedSite]
example : ListedSite .commodityMarket false false = true := rfl
example : BoundaryDutiesMet true false true = false := rfl
example : SiteDutyMet true false = false := rfl
```

</details>

> 第五条　市人民政府发布重污染天气预警期间，本市行政区域内一律禁止燃放烟花爆竹。

[第 5 条 · 重污染天气预警期间的禁放条件 · 查看 Lean 形式化](宁波市经营燃放烟花爆竹安全管理规定.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气预警期间的禁放条件。市政府发布的重污染天气预警生效期间，禁放规则适用于宁波全市行政区域。 -/
def WarningProhibition (inCity municipalAlertActive : Bool) : Bool :=
  inCity && municipalAlertActive
theorem warning_and_location_required (inCity alert : Bool) :
    WarningProhibition inCity alert = true ↔ inCity = true ∧ alert = true := by
  cases inCity <;> cases alert <;> decide
example : WarningProhibition true true = true := rfl
example : WarningProhibition true false = false := rfl
```

</details>

> 第七条　机关、团体、企事业单位和其他组织，应当开展依法、文明、安全燃放烟花爆竹的宣传教育活动。
> 中小学校应当对学生进行文明、安全燃放烟花爆竹的教育。
> 广播、电视、报刊等新闻媒体，应当做好烟花爆竹安全管理的公益性宣传教育工作。
> 基层群众性自治组织应当协助有关部门做好经营、燃放烟花爆竹的安全管理工作，及时向有关部门报告烟花爆竹安全隐患。

[第 7 条 · 第七条前三款宣传教育 · 查看 Lean 形式化](宁波市经营燃放烟花爆竹安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条前三款宣传教育。按组织、中小学校、新闻媒体三类主体分别建模一般宣传教育、学生教育和公益宣传教育，主体可以兼具多个身份。 -/
structure PublicityDuties where
  generalEducation : Bool
  studentEducation : Bool
  publicInterestEducation : Bool
  deriving DecidableEq

def publicityDuties (isOrganization isPrimaryOrSecondarySchool isNewsMedia : Bool) :
    PublicityDuties :=
  ⟨isOrganization, isPrimaryOrSecondarySchool, isNewsMedia⟩

theorem mediaOrganizationKeepsBothDuties (isPrimaryOrSecondarySchool : Bool) :
    publicityDuties true isPrimaryOrSecondarySchool true =
      ⟨true, isPrimaryOrSecondarySchool, true⟩ := rfl

example : (publicityDuties true false true).publicInterestEducation = true := by decide
example : (publicityDuties true false true).studentEducation = false := by decide
example : (publicityDuties true true false).studentEducation = true := by decide
```

</details>

> 第八条　烟花爆竹的批发、零售经营业务，由应急管理部门依法予以许可。
> 应急管理部门应当按照总量控制、保障安全、合理布局的原则设置烟花爆竹零售网点。
> 烟花爆竹批发经营企业应当在经营许可证规定的区域范围内从事经营活动。
> 烟花爆竹零售经营者应当在规定的经营时间或者许可的经营期限届满后停止经营，其未销售的烟花爆竹应当由批发企业回购或者代为保管，不得自行存放。

[第 8 条 · 经营许可和经营期限等行政条件 · 查看 Lean 形式化](宁波市经营燃放烟花爆竹安全管理规定.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营许可和经营期限等行政条件。应急管理部门依法许可并按总量控制、保障安全和合理布局设置零售网点。批发须在许可区域内，零售经营时间或许可期限届满后应停止。剩余库存须由批发企业回购或代管，零售经营者不得自行存放。 -/
def PermitCondition (emergencyDepartment lawfulPermit : Bool) : Bool :=
  emergencyDepartment && lawfulPermit
def OutletPlacement (quantityControlled safetyEnsured reasonablyLocated : Bool) : Bool :=
  quantityControlled && safetyEnsured && reasonablyLocated
def WholesaleCondition (permitted withinPermittedArea : Bool) : Bool :=
  permitted && withinPermittedArea
def RetailMustStop (operatingTimeEnded permitPeriodEnded : Bool) : Bool :=
  operatingTimeEnded || permitPeriodEnded
def StockDisposition (hasRemaining wholesalerRepurchased wholesalerHolds selfStored : Bool) : Bool :=
  !hasRemaining || ((wholesalerRepurchased || wholesalerHolds) && !selfStored)
theorem either_expiry_requires_stop (timeTerm permitTerm : Bool)
    (expired : timeTerm = true ∨ permitTerm = true) :
    RetailMustStop timeTerm permitTerm = true := by
  rcases expired with h | h <;> simp [RetailMustStop, h]
example : WholesaleCondition true true = true := rfl
example : RetailMustStop false true = true := rfl
example : StockDisposition true true false true = false := rfl
```

</details>

> 第十条　应急管理、公安、市场监督管理等部门应当根据烟花爆竹安全质量的国家标准和实际情况，确定禁止在本市经营、燃放的烟花爆竹的种类，经市人民政府批准后予以公布。

[第 10 条 · 禁止种类的确定、批准和公布程序 · 查看 Lean 形式化](宁波市经营燃放烟花爆竹安全管理规定.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止种类的确定、批准和公布程序。有关部门按照国家安全质量标准及实际情况确定禁止种类，报市人民政府批准后公布。 -/
def PublicationPrerequisites (departmentsDetermined nationalStandards
    actualCircumstances municipalApproval : Bool) : Bool :=
  departmentsDetermined && nationalStandards && actualCircumstances && municipalApproval
theorem approval_required_for_publication (determined standards circumstances) :
    PublicationPrerequisites determined standards circumstances false = false := by
  simp [PublicationPrerequisites]
example : PublicationPrerequisites true true true true = true := rfl
example : PublicationPrerequisites true true true false = false := rfl
```

</details>

> 第十五条　单位和个人违法生产、运输、储存烟花爆竹的，由应急管理、公安、市场监督管理、交通运输等部门根据各自职责依照有关法律、法规的规定处理。

[第 15 条 · 违法行为处理的部门职责 · 查看 Lean 形式化](宁波市经营燃放烟花爆竹安全管理规定.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为处理的部门职责。对单位或个人被认定的违法生产、运输或储存，由相关部门在职责范围内依法处理。 -/
def AdministrativeHandling (unlawfulProduction unlawfulTransport unlawfulStorage
    withinDepartmentRemit legalBasis : Bool) : Bool :=
  (unlawfulProduction || unlawfulTransport || unlawfulStorage) &&
    withinDepartmentRemit && legalBasis
theorem no_handling_outside_remit (production transport storage basis : Bool) :
    AdministrativeHandling production transport storage false basis = false := by
  simp [AdministrativeHandling]
example : AdministrativeHandling false true false true true = true := rfl
example : AdministrativeHandling true false false false true = false := rfl
```

</details>

> 第十六条　违反本规定受到行政处罚，依照《浙江省公共信用信息管理条例》规定属于不良信息的，应当记入有关单位、个人信用档案。

[第 16 条 · 第十六条行政处罚信用记录 · 查看 Lean 形式化](宁波市经营燃放烟花爆竹安全管理规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条行政处罚信用记录。违反本规定受到行政处罚且依法属于不良信息的，须记入有关单位、个人信用档案。 -/
def mustRecordInCreditFile (violation penalized adverseUnderCreditRules : Bool) : Bool :=
  violation && penalized && adverseUnderCreditRules

theorem creditEntryRequiresPenaltyAndClassification (violation penalized adverseUnderCreditRules : Bool)
    (recordRequired : mustRecordInCreditFile violation penalized adverseUnderCreditRules = true) :
    penalized = true ∧ adverseUnderCreditRules = true := by
  simp [mustRecordInCreditFile, Bool.and_eq_true] at recordRequired
  exact ⟨recordRequired.1.2, recordRequired.2⟩

example : mustRecordInCreditFile true true true = true := by decide
example : mustRecordInCreditFile true true false = false := by decide
example : mustRecordInCreditFile true false true = false := by decide
```

</details>

### [宁波市职业技能培训条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275)

索引公布日 2025-12-08，施行日 2026-01-01。

> 第十七条　市人力社保部门应当会同有关部门，围绕先进制造业、现代服务业、现代农业等领域，聚焦本区域重点产业、新兴产业、与民生密切相关服务业等，组织开展技能人才需求预测，定期发布职业技能培训需求指导目录和紧缺职业（工种）目录，引导企业、职业学校、职业技能培训机构、行业组织等开展针对性培训，推动技能人才队伍建设与产业转型升级深度融合。
> 有条件的区（县、市）可以根据本地实际，在前款规定的目录外发布本地紧缺职业（工种）补充目录。

[第 17 条 · 第二款地方紧缺职业补充目录 · 查看 Lean 形式化](宁波市职业技能培训条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款地方紧缺职业补充目录。有条件的区县市可以依据本地实际，在市级目录外发布本地紧缺职业补充目录 -/
def supplementAllowed (hasCapacity reflectsLocalNeeds listedByCity : Bool) : Prop :=
  hasCapacity = true ∧ reflectsLocalNeeds = true ∧ listedByCity = false

theorem listedOccupationBlocksSupplement (capacity localNeeds : Bool) :
    ¬ supplementAllowed capacity localNeeds true := by
  intro h
  cases h.2.2

example : supplementAllowed true true false := by
  unfold supplementAllowed
  decide
example : ¬ supplementAllowed true false false := by
  unfold supplementAllowed
  decide
```

</details>

> 第三十五条　职业学校开展面向社会的职业技能培训，所取得的收入可以按照一定比例作为办学经费自主安排使用；公办职业学校所取得的收入按照一定比例提取，可以用于支付本校教师和其他培训教师的劳动报酬，也可以作为绩效工资来源，符合国家规定的可以不受绩效工资总量限制。

[第 35 条 · 公办职业学校绩效工资总量例外 · 查看 Lean 形式化](宁波市职业技能培训条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公办职业学校绩效工资总量例外。公办职业学校按一定比例提取的社会职业技能培训收入用作绩效工资来源且符合国家规定时，可以不受绩效工资总量限制 -/
inductive TrainingReceiptUse where
  | teacherPay | performancePay

def bonusCapException (publicSchool qualifyingWithdrawal meetsNationalRules : Bool)
    (use : TrainingReceiptUse) : Prop :=
  publicSchool = true ∧ qualifyingWithdrawal = true ∧ meetsNationalRules = true ∧
    use = .performancePay

theorem teacherPayDoesNotTriggerBonusException (publicSchool withdrawal nationalRules : Bool) :
    ¬ bonusCapException publicSchool withdrawal nationalRules .teacherPay := by
  intro h
  cases h.2.2.2

example : bonusCapException true true true .performancePay :=
  ⟨rfl, rfl, rfl, rfl⟩
example : ¬ bonusCapException true true false .performancePay := by
  intro h
  cases h.2.2.1
```

</details>

### [宁波市职业教育校企合作促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad)

索引公布日 2020-10-10，施行日 2020-10-10。

> 第十四条　市和区县（市）人民政府应当设立职业教育校企合作专项资金。校企合作专项资金应当在年度教育经费预算中单独列支，并用于资助以下校企合作项目或者活动：
> （一）合作设置学科专业，研究制定学科专业标准，开发课程体系、教学标准以及教材、教学辅助产品；
> （二）联合建立实习实训基地、实验室、生产车间、技能大师工作室等产教联合体，共同参与新兴产业基地、产业技术联盟、技术研究院、产教融合示范园区等协同创新组织建设；
> （三）职业院校、企业为学生办理实习、实践期间的意外伤害保险或者实习责任保险；
> （四）企业接纳职业院校学生和教师开展实习、实践发生的必要成本支出；
> （五）联合开展技术改造、产品研发、科技攻关、科技成果推广和转移转化等活动；
> （六）职业院校、企业为学生、教师、员工提供与校企合作相关的培养培训等服务性活动；
> （七）其他促进职业教育校企合作的项目或者活动。
> 职业教育校企合作发展专项资金应当随着经济和社会的发展逐步增长。
> 职业教育校企合作专项资金用于资助相关合作项目或者活动的，应当由达成合作协议的校企双方通过校企合作信息服务平台共同申报，并向社会公开。市和区县（市）人民政府财政部门应当会同发展改革、教育、审计等行政部门对专项资金的使用情况进行绩效评价监督，并根据评价监督情况对资金投入和使用进行调整。绩效评价监督情况应当向社会公布。
> 校企合作专项资金使用管理和绩效评价监督的具体办法，由市和区县（市）人民政府另行制定。

[第 14 条 · 第三款专项资金资助项目或者活动的申报和公开 · 查看 Lean 形式化](宁波市职业教育校企合作促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款专项资金资助项目或者活动的申报和公开。达成合作协议的校企双方通过校企合作信息服务平台共同申报，并向社会公开 -/
def fundApplicationMeetsRequirements
    (agreement jointApplication viaServicePlatform publicDisclosure : Bool) : Bool :=
  agreement && jointApplication && viaServicePlatform && publicDisclosure

theorem fundApplicationMeetsRequirements_iff
    (agreement jointApplication viaServicePlatform publicDisclosure : Bool) :
    fundApplicationMeetsRequirements agreement jointApplication viaServicePlatform
      publicDisclosure = true ↔
    agreement = true ∧ jointApplication = true ∧ viaServicePlatform = true ∧
      publicDisclosure = true := by
  simp [fundApplicationMeetsRequirements, Bool.and_eq_true, and_assoc]

example : fundApplicationMeetsRequirements true true true true = true := by decide
example : fundApplicationMeetsRequirements true true false true = false := by decide
example : fundApplicationMeetsRequirements true false true true = false := by decide
```

</details>

> 第十七条　职业院校通过校企合作向企业提供技术服务、培训等取得的收入应当纳入学校财务统一核算，并可以按照国家、省、市规定的比例作为绩效工资来源。
> 职业院校的教师、专业技术人员依法取得的科技成果转化奖励收入不纳入绩效工资和单位工资总额基数。
> 职业院校及其教师、学生可以将拥有知识产权的技术开发、产品设计等成果，依法在企业作价出资或者入股。

[第 17 条 · 第三款知识产权成果作价出资或者入股 · 查看 Lean 形式化](宁波市职业教育校企合作促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款知识产权成果作价出资或者入股。职业院校及其教师、学生可以依法将其拥有知识产权的成果在企业作价出资或者入股 -/
inductive Contributor where
  | vocationalSchool | teacher | student | other
  deriving DecidableEq

def contributionInKindPermitted (contributor : Contributor)
    (ownsIntellectualProperty lawful : Bool) : Bool :=
  (!decide (contributor = .other)) && ownsIntellectualProperty && lawful

theorem contributionInKindPermitted_iff (contributor : Contributor)
    (ownsIntellectualProperty lawful : Bool) :
    contributionInKindPermitted contributor ownsIntellectualProperty lawful = true ↔
      (contributor = .vocationalSchool ∨ contributor = .teacher ∨ contributor = .student) ∧
        ownsIntellectualProperty = true ∧ lawful = true := by
  cases contributor <;> simp [contributionInKindPermitted, Bool.and_eq_true]

example : contributionInKindPermitted .student true true = true := by decide
example : contributionInKindPermitted .teacher false true = false := by decide
example : contributionInKindPermitted .other true true = false := by decide
```

</details>

### [宁波市节约能源条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe)

国家库快照版本 4028abcc612777930161280e576f4ebe。

> 第十一条　依法实行固定资产投资项目节能评估和审查制度。对年综合耗能超过国家和省、市规定限额的新建、改建、扩建和更新改造的固定资产投资项目，应当进行节能评估和审查。未经节能评估和审查的项目以及不符合强制性节能标准的项目，投资主管部门不得批准或者核准建设。

[第 11 条 · 建设批准或者核准的节能限制 · 查看 Lean 形式化](宁波市节约能源条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设批准或者核准的节能限制。将节能评估、节能审查和符合强制性节能标准分别设为条件，适用于应进行节能评估和审查的固定资产投资项目 -/
def approvalBarredByArticle11 (assessmentRequired assessed reviewed standardsMet : Bool) : Bool :=
  !standardsMet || (assessmentRequired && (!assessed || !reviewed))

theorem mandatoryStandardsStillRequired (assessmentRequired : Bool) :
    approvalBarredByArticle11 assessmentRequired true true false = true := by
  rfl

example : approvalBarredByArticle11 true true false true = true := by
  rfl

example : approvalBarredByArticle11 true true true true = false := by
  rfl
```

</details>

> 第四十四条　违反本条例第二十六条第二款规定，商品房业主或非业主使用人未按照住宅使用说明书的要求使用房屋，在装修时损坏住宅保温层等节能设施的，由建设行政主管部门责令其限期改正。

[第 44 条 · 装修损坏节能设施的责令限期改正 · 查看 Lean 形式化](宁波市节约能源条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 装修损坏节能设施的责令限期改正。限于商品房业主或者非业主使用人，合并未按住宅使用说明书使用及装修时损坏节能设施两项事实 -/
def correctionOrderRequired (commercialHousingOwnerOrUser followedInstructions
    damagedDuringRenovation : Bool) : Bool :=
  commercialHousingOwnerOrUser && !followedInstructions && damagedDuringRenovation

theorem coveredRenovationRequiresCorrectionOrder :
    correctionOrderRequired true false true = true := by
  rfl

example : correctionOrderRequired true false false = false := by
  rfl

example : correctionOrderRequired true true true = false := by
  rfl
```

</details>

### [宁波市菜市场管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c)

索引公布日 2021-04-08，施行日 2021-08-01。

> 第十二条　菜市场举办者应当具有法律、法规规定的市场主体资格，在招商前，应当依法向市场监督管理部门申请市场名称登记。
> 市场监督管理部门核发市场名称登记证所需的相关证明材料，可以通过本市公共数据信息共享或者核实获取的，不得要求申请人提交。
> 菜市场名称登记证上的营业面积，应当符合建设工程规划核实确认书等法定证明文件载明的相关面积。

[第 12 条 · 市场名称登记证明材料的提交限制 · 查看 Lean 形式化](宁波市菜市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场名称登记证明材料的提交限制。登记证所需材料能够通过本市公共数据信息共享或核实获取时，主管部门不得要求申请人提交 -/
def proofRequestViolates
    (requiredForCertificate availableBySharing availableByVerification requested : Bool) : Bool :=
  requiredForCertificate && (availableBySharing || availableByVerification) && requested

theorem requestViolatesWhenEitherChannelAvailable (sharing verification : Bool) :
    proofRequestViolates true true verification true = true ∧
    proofRequestViolates true sharing true true = true := by
  simp [proofRequestViolates]

example : proofRequestViolates true false true true = true := by decide
example : proofRequestViolates true false false true = false := by decide
example : proofRequestViolates true true false false = false := by decide
```

</details>

> 第十四条　菜市场经营者的确定，应当遵循公平、公开、公正的要求，申请商位的经营者数量超过市场商位实际数量的，应当采用公平竞争的方式确定，并将结果在市场显著位置和其他适当场所予以公开，接受监督。\
> 举办者不得对进场交易的经营者实行歧视性待遇，不得通过设置限制性条件等形式，阻碍或者排斥经营者进场交易。

[第 14 条 · 商位申请人数超过商位数时的确定方式与公开 · 查看 Lean 形式化](宁波市菜市场管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商位申请人数超过商位数时的确定方式与公开。经营者申请人数超过实际商位数时，应公平竞争确定，并在市场显著位置和其他适当场所公开结果 -/
def stallOversubscriptionDutyMet (applicants stalls : Nat)
    (fairCompetition postedAtMarket postedElsewhere : Bool) : Bool :=
  if stalls < applicants then fairCompetition && postedAtMarket && postedElsewhere
  else true

theorem marketOnlyDisclosureInsufficientWhenOversubscribed
    {applicants stalls : Nat} (oversubscribed : stalls < applicants) :
    stallOversubscriptionDutyMet applicants stalls true true false = false := by
  simp [stallOversubscriptionDutyMet, oversubscribed]

example : stallOversubscriptionDutyMet 11 10 true true true = true := by decide
example : stallOversubscriptionDutyMet 11 10 false true true = false := by decide
example : stallOversubscriptionDutyMet 10 10 false false false = true := by decide
```

</details>

### [宁波市象山港海洋环境和渔业资源保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94)

索引公布日 2005-05-12。

> 第二十二条　禁止向象山港排放油类、酸液、碱液、剧毒废液、含重金属废水、含病原体的医疗废水和高、中水平放射性废水。
> 严格控制向象山港排放低水平放射性废水，确需排放的，应当严格执行国家辐射防护规定。

[第 22 条 · 象山港排放管制 · 查看 Lean 形式化](宁波市象山港海洋环境和渔业资源保护条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 象山港排放管制。禁止明列物质排放，低水平放射性废水严格控制、确需时须严格符合国家辐射防护规定。 -/
inductive XiangshanDischarge where
  | listedProhibitedWaste | lowLevelRadioactiveWastewater | other
def xiangshanDischargeCompliance (intoHarbor : Bool) (kind : XiangshanDischarge)
    (necessary nationalProtectionCompliant : Bool) : Bool :=
  !intoHarbor || match kind with
  | .listedProhibitedWaste => false
  | .lowLevelRadioactiveWastewater => necessary && nationalProtectionCompliant
  | .other => true
theorem lowLevelDischargeConditions (necessary nationalProtectionCompliant : Bool) :
    xiangshanDischargeCompliance true .lowLevelRadioactiveWastewater necessary nationalProtectionCompliant = true ↔
    necessary = true ∧ nationalProtectionCompliant = true := by simp [xiangshanDischargeCompliance, Bool.and_eq_true]
example : xiangshanDischargeCompliance true .lowLevelRadioactiveWastewater true true = true := by decide
example : xiangshanDischargeCompliance true .listedProhibitedWaste true true = false := by decide
```

</details>

> 第二十七条　可能对象山港海洋环境造成较大影响的项目，建设单位应当在报批建设项目环境影响评价文件前举行论证会、听证会，征求有关单位、专家和公众的意见。建设单位报批的环境影响评价文件，应当附具对听证意见采纳或者不采纳的说明。

[第 27 条 · 可能造成较大海洋环境影响的项目 · 查看 Lean 形式化](宁波市象山港海洋环境和渔业资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可能造成较大海洋环境影响的项目。报批前举行论证会和听证会，并征求有关单位、专家和公众意见；报批文件附具听证意见采纳情况说明 -/
def environmentalFilingCompliance (possibleMajorImpact deliberationBeforeFiling hearingBeforeFiling
    contactedUnits consultedExperts consultedPublic explainedHearingResponses : Bool) : Bool :=
  !possibleMajorImpact ||
    (deliberationBeforeFiling && hearingBeforeFiling && contactedUnits &&
      consultedExperts && consultedPublic && explainedHearingResponses)

theorem filingRequiresHearingResponse (explainedHearingResponses : Bool) :
    environmentalFilingCompliance true true true true true true explainedHearingResponses =
      explainedHearingResponses := by
  rfl

example : environmentalFilingCompliance true true true true true true true = true := by decide
example : environmentalFilingCompliance true true true true true false true = false := by decide
```

</details>

> 第二十九条　沿象山港县（市）、区人民政府应当加强对下列区域的保护：
> （一）西沪港、鸿屿双山港、西店、鲒埼、瞻岐、横里等养殖区；
> （二）万礁东、小狮子口、南沙、铜山、白石山等准养区；
> （三）白石山列岛鱼类繁殖区；
> （四）铁港、黄墩港的菲律宾蛤子贝类苗种区。

[第 29 条 · 沿象山港地方政府对列举区域的保护 · 查看 Lean 形式化](宁波市象山港海洋环境和渔业资源保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿象山港地方政府对列举区域的保护。本条列出养殖区、准养区、白石山列岛鱼类繁殖区和铁港、黄墩港的菲律宾蛤子贝类苗种区；由沿象山港县市区政府加强保护 -/
inductive ListedProtectionArea where
  | cultivationArea
  | approvedCultivationArea
  | baishishanFishBreedingArea
  | tiegangOrHuangdungangClamSeedArea
  | outsideListedCategories

def enhancedProtectionRequired (localGovernmentAlongHarbor : Bool)
    (area : ListedProtectionArea) : Bool :=
  localGovernmentAlongHarbor &&
    match area with
    | .cultivationArea | .approvedCultivationArea | .baishishanFishBreedingArea
    | .tiegangOrHuangdungangClamSeedArea => true
    | .outsideListedCategories => false

theorem approvedCultivationProtectionByLocalGovernment (localGovernmentAlongHarbor : Bool) :
    enhancedProtectionRequired localGovernmentAlongHarbor .approvedCultivationArea =
      localGovernmentAlongHarbor := by
  cases localGovernmentAlongHarbor <;> rfl

example : enhancedProtectionRequired true .tiegangOrHuangdungangClamSeedArea = true := by decide
example : enhancedProtectionRequired true .outsideListedCategories = false := by decide
```

</details>

> 第五十一条　本条例所称的横山至西泽连线是指下列两点连线：西泽（东经121°50′08″，北纬29°37′00\"）；横山（东经121°47′54″，北纬29°40′05\"）。

[第 51 条 · 二点连线定义 · 查看 Lean 形式化](宁波市象山港海洋环境和渔业资源保护条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二点连线定义。连线端点为所示西泽和横山，记录东经北纬的度分秒。 -/
structure MarineCoordinate where
  east : Nat × Nat × Nat
  north : Nat × Nat × Nat
  deriving DecidableEq
def xizeCoordinate : MarineCoordinate := ⟨(121, 50, 8), (29, 37, 0)⟩
def hengshanCoordinate : MarineCoordinate := ⟨(121, 47, 54), (29, 40, 5)⟩
def xiangshanLine : MarineCoordinate × MarineCoordinate := (xizeCoordinate, hengshanCoordinate)
theorem xiangshanLineUsesBothEndpoints :
    xiangshanLine.1 = xizeCoordinate ∧ xiangshanLine.2 = hengshanCoordinate := by decide
example : xiangshanLine.2.north = (29, 40, 5) := by decide
example : xiangshanLine.2 ≠ xizeCoordinate := by decide
```

</details>

### [宁波市轨道交通运营管理条例](https://www.nbrd.gov.cn/art/2021/10/9/art_1229578104_28178.html)

2020年6月29日市人大常委会通过修正决定，7月31日省人大常委会批准。

> 第二十一条　对运行中发生设备设施故障而影响轨道交通运营的，运营单位应当及时排除。暂时无法恢复运行的，应当及时组织乘客换乘或者疏散，并向市交通运输主管部门报告。
> 轨道交通因设备设施故障不能正常运行十五分钟以上的，运营单位应当免收票款或者向乘客退还票款。乘客可以要求运营单位书面出具延误证明。

[第 21 条 · 第二款首句 · 查看 Lean 形式化](宁波市轨道交通运营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条第二款首句。equipmentStop 表示设备设施故障已经导致不能正常运行，
seconds 为该状态持续的完整秒数。只检验免收或退还票款这一项义务的触发条件。
不满足本款不能排除其他依据下的退票，也不能据此判定实际退票方式。 -/
def fareRelief (equipmentStop : Prop) (seconds : Nat) : Prop :=
  equipmentStop ∧ 15 * 60 ≤ seconds

theorem waiverBoundary (seconds : Nat) :
    (¬ fareRelief True seconds ∧ fareRelief True (seconds + 1)) ↔ seconds = 899 := by
  simp only [fareRelief, true_and]
  omega

theorem stillEligible (fault : Prop) (s t : Nat)
    (h : fareRelief fault s) (le : s ≤ t) : fareRelief fault t :=
  ⟨h.1, Nat.le_trans h.2 le⟩

example : ¬ fareRelief True 899 ∧ fareRelief True 900 := by simp [fareRelief]
example : ¬ fareRelief False 1000 := by simp [fareRelief]
```

</details>

> 第二十三条　运营单位应当建立投诉受理、建议收集制度，公开投诉、建议受理方式，方便乘客投诉、建议。
> 运营单位对乘客投诉应当及时予以答复，需要调查的，运营单位应当自受理投诉之日起五日内予以答复。对运营单位未作出答复或者对答复有异议的，乘客可以向运营管理机构申诉。
> 运营管理机构应当自受理乘客申诉之日起十日内作出答复。

[第 23 条 · 第二、三款中的期限 · 查看 Lean 形式化](宁波市轨道交通运营管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条第二、三款。第一种限于需要调查的投诉，第二种限于已受理的申诉。
分别从各自起点按适用计日规则获得天数，未将两段期限拼成统一的十五日期限。 -/
def investigatedReply (days : Nat) : Prop := days ≤ 5
def appealReply (days : Nat) : Prop := days ≤ 10

theorem differentWindows (days : Nat) :
    (¬ investigatedReply days ∧ appealReply days) ↔ 6 ≤ days ∧ days ≤ 10 := by
  unfold investigatedReply appealReply
  omega

example : ¬ investigatedReply 6 ∧ appealReply 6 := by simp [investigatedReply, appealReply]
```

</details>

### [宁波市遗体捐献条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5)

索引公布日 2020-08-17，施行日 2020-08-17。

> 第十一条　办理遗体捐献登记手续时应当填写遗体捐献登记表。遗体捐献登记表应当载明下列主要事项：
> （一）捐献遗体全部或者角膜及其用途；
> （二）遗体捐献执行人的姓名、联系方式及同意执行的意见；
> （三）遗体捐献的接受单位；
> （四）遗体利用后的火化及处理。
> 捐献人可以在遗体捐献登记表上注明遗体捐献保密的要求，登记机构应当履行保密义务。
> 登记机构应当告知捐献人和执行人有关遗体捐献的程序与事项，指导填写表格，发放捐献登记卡，捐献后颁发捐献纪念证书。

[第 11 条 · 第二款保密义务 · 查看 Lean 形式化](宁波市遗体捐献条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款保密义务。捐献人在登记表上注明保密要求时，登记机构应履行保密义务 -/
def RegistrationConfidentialitySatisfied
    (recordedRequest institutionKeptConfidential : Prop) : Prop :=
  recordedRequest → institutionKeptConfidential

theorem recordedRequestRequiresConfidentiality
    {recordedRequest institutionKeptConfidential : Prop}
    (request : recordedRequest)
    (h : RegistrationConfidentialitySatisfied recordedRequest institutionKeptConfidential) :
    institutionKeptConfidential :=
  h request

example : RegistrationConfidentialitySatisfied True True := by
  intro _
  trivial

example : ¬ RegistrationConfidentialitySatisfied True False := by
  intro h
  exact h trivial
```

</details>

> 第十二条　遗体捐献的执行人由捐献人的近亲属担任，没有近亲属或者近亲属不愿担任执行人的，也可以由在工作上、生活上有密切关系的其他自然人或者捐献人生前所在单位、居住地的居(村)民委员会、养老机构和其他有关单位担任执行人。
> 自然人生前未表示不同意捐献，该自然人死亡后，其配偶、成年子女、父母共同决定捐献遗体的，遗体捐献的执行人由其配偶、成年子女、父母担任。

[第 12 条 · 第一款执行人备选资格 · 查看 Lean 形式化](宁波市遗体捐献条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款执行人备选资格。在没有近亲属或近亲属不愿担任时，符合关系或单位类别的备选人可以担任执行人 -/
def AlternativeExecutorEligible
    (hasRelative relativeDeclines closeNaturalPerson qualifyingOrganization : Bool) : Bool :=
  (!hasRelative || relativeDeclines) && (closeNaturalPerson || qualifyingOrganization)

theorem willingRelativeClosesFallback (closeNaturalPerson qualifyingOrganization : Bool) :
    AlternativeExecutorEligible true false closeNaturalPerson qualifyingOrganization = false :=
  rfl

example : AlternativeExecutorEligible false false true false = true := rfl
example : AlternativeExecutorEligible true true false true = true := rfl
example : AlternativeExecutorEligible false false false false = false := rfl
```

</details>

> 第十七条　从事遗体捐献登记、接受工作的人员应当具备有关法律知识和专业知识，遵守操作规程和职业道德，实行规范、文明服务。

[第 17 条 · 捐献登记接收人员要求 · 查看 Lean 形式化](宁波市遗体捐献条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献登记接收人员要求。从事登记和接受者须具备法律专业知识、遵守规程与职业道德并规范文明服务。 -/
def bodyDonationPersonnelCompliance (handlesDonationRegistrationOrAcceptance relevantLegalKnowledge professionalKnowledge followsProcedures professionalEthics standardCivilService : Bool) : Bool :=
  !(handlesDonationRegistrationOrAcceptance) || (relevantLegalKnowledge && professionalKnowledge && followsProcedures && professionalEthics && standardCivilService)
theorem bodyDonationPersonnelComplianceRequired (relevantLegalKnowledge professionalKnowledge followsProcedures professionalEthics standardCivilService : Bool) :
    bodyDonationPersonnelCompliance true relevantLegalKnowledge professionalKnowledge followsProcedures professionalEthics standardCivilService = true ↔ relevantLegalKnowledge = true ∧ professionalKnowledge = true ∧ followsProcedures = true ∧ professionalEthics = true ∧ standardCivilService = true := by
  simp [bodyDonationPersonnelCompliance, Bool.and_eq_true, and_assoc]
example : bodyDonationPersonnelCompliance true true true true true true = true := by decide
example : bodyDonationPersonnelCompliance true false true true true true = false := by decide
```

</details>

### [宁波市防洪条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527)

索引公布日 2019-08-20，施行日 2019-08-20。

> 第二十四条　本市的汛期为每年的4月15日至10月15日。遇有特殊情况，县级以上人民政府防汛指挥机构可以宣布汛期提前或者延长。

[第 24 条 · 通常汛期和调整权限 · 查看 Lean 形式化](宁波市防洪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通常汛期和调整权限。通常汛期从4月15日至10月15日，特殊情况下县级以上人民政府防汛指挥机构可以宣布提前或延长 -/
def ordinaryFloodSeason (date : Nat) : Prop :=
  415 ≤ date ∧ date ≤ 1015

def mayAnnounceFloodSeasonAdjustment (specialCase competentCommand : Bool) : Prop :=
  specialCase = true ∧ competentCommand = true

theorem ordinary_season_bounds_and_adjustment {special competent : Bool}
    (h : mayAnnounceFloodSeasonAdjustment special competent) :
    ordinaryFloodSeason 415 ∧ ordinaryFloodSeason 1015 ∧ special = true ∧ competent = true :=
  ⟨⟨Nat.le_refl _, by decide⟩, ⟨by decide, Nat.le_refl _⟩, h⟩

example : ordinaryFloodSeason 601 := by
  unfold ordinaryFloodSeason
  decide

example : ¬ ordinaryFloodSeason 1016 := by
  unfold ordinaryFloodSeason
  decide

example : ¬ mayAnnounceFloodSeasonAdjustment true false := by
  unfold mayAnnounceFloodSeasonAdjustment
  decide
```

</details>

> 第三十一条　受洪水威胁的沿海、沿江的企事业单位应当自筹资金，兴建必要的防洪自保工程。

[第 31 条 · 企事业单位的防洪自保义务 · 查看 Lean 形式化](宁波市防洪条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企事业单位的防洪自保义务。受洪水威胁且处于沿海或沿江的企事业单位须自筹资金兴建必要的防洪自保工程 -/
def mustFundAndBuildFloodProtection (enterpriseOrInstitution threatened coastal riverside : Bool) :
    Prop :=
  enterpriseOrInstitution = true ∧ threatened = true ∧
    (coastal = true ∨ riverside = true)

theorem flood_threatened_riverside_unit_has_duty {coastal : Bool} :
    mustFundAndBuildFloodProtection true true coastal true :=
  ⟨rfl, rfl, Or.inr rfl⟩

example : mustFundAndBuildFloodProtection true true true false := by
  unfold mustFundAndBuildFloodProtection
  decide

example : ¬ mustFundAndBuildFloodProtection true false true true := by
  unfold mustFundAndBuildFloodProtection
  decide
```

</details>

### [宁波市院前医疗急救服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0)

索引公布日 2024-10-14，施行日 2025-01-01。

> 第五条　镇（乡）人民政府、街道办事处应当按照职责为辖区内急救点设置、相关急救设备配置等提供支持。
> 村（居）民委员会协助做好急救公益性宣传等相关工作。

[第 5 条 · 基层行政机关与自治组织职责 · 查看 Lean 形式化](宁波市院前医疗急救服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层行政机关与自治组织职责。乡镇政府和街道办对辖区且职责范围内的急救点设置及设备配置提供支持，村居委会协助公益宣传。 -/
inductive LocalActor where
  | township | subdistrict | villageCommittee | residentsCommittee

def mustSupportSetup (actor : LocalActor) (inDistrict withinDuties : Bool) : Bool :=
  match actor with
  | .township | .subdistrict => inDistrict && withinDuties
  | .villageCommittee | .residentsCommittee => false

def mustAssistPublicity (actor : LocalActor) : Bool :=
  match actor with
  | .villageCommittee | .residentsCommittee => true
  | .township | .subdistrict => false

theorem outsideDistrict (withinDuties : Bool) :
    mustSupportSetup .subdistrict false withinDuties = false := by
  rfl

example : mustSupportSetup .township true true = true := by decide
example : mustSupportSetup .township true false = false := by decide
example : mustAssistPublicity .villageCommittee = true := by decide
example : mustAssistPublicity .subdistrict = false := by decide
```

</details>

> 第十五条　任何单位和个人不得侵占、挪用院前医疗急救服务设施，不得擅自拆除院前医疗急救服务设施，不得擅自改变该设施的功能、用途或者妨碍其正常运行。
> 院前医疗急救服务设施确需拆除或者改变其功能、用途的，应当按照先建设后拆除的原则实施，且设施配置标准不得降低。

[第 15 条 · 急救服务设施的保护与调整 · 查看 Lean 形式化](宁波市院前医疗急救服务条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救服务设施的保护与调整。确需拆除或改变功能用途时，检查先建设后拆除与配置标准不降低两项要求。另列禁止侵占、挪用、擅自拆除或改变以及妨碍运行。 -/
def compliesWithAdjustmentRequirements (genuineNeed buildBeforeRemoval standardsRetained : Bool) : Bool :=
  genuineNeed && buildBeforeRemoval && standardsRetained

def prohibitedFacilityConduct
    (occupation diversion unauthorizedRemoval unauthorizedChange obstruction : Bool) : Bool :=
  occupation || diversion || unauthorizedRemoval || unauthorizedChange || obstruction

theorem lowerStandardFails (genuineNeed buildBeforeRemoval : Bool) :
    compliesWithAdjustmentRequirements genuineNeed buildBeforeRemoval false = false := by
  simp [compliesWithAdjustmentRequirements]

example : compliesWithAdjustmentRequirements true true true = true := by decide
example : compliesWithAdjustmentRequirements true true false = false := by decide
example : prohibitedFacilityConduct false false false true false = true := by decide
example : prohibitedFacilityConduct false false false false false = false := by decide
```

</details>

> 第三十一条　教育、公安、民政、交通运输、文广旅游、体育、商务、综合行政执法、应急管理、消防救援等部门，以及医疗卫生、养老服务、婴幼儿照护、快递物流、外卖配送、物业管理、矿山、建筑、电力、危险化学品等行业单位，应当组织重点岗位人员参加社会公众急救培训，并按照相关规定达到救护员持证比例。

[第 31 条 · 重点岗位应急培训责任 · 查看 Lean 形式化](宁波市院前医疗急救服务条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点岗位应急培训责任。所列部门和行业单位组织重点岗位公共急救培训并达到规定持证比例。 -/
def emergencyTrainingCompliance (listedDepartmentOrIndustry keyJobPosition organizesPublicFirstAidTraining achievesRequiredCertificateRatio : Bool) : Bool :=
  !(listedDepartmentOrIndustry && keyJobPosition) || (organizesPublicFirstAidTraining && achievesRequiredCertificateRatio)
theorem emergencyTrainingComplianceRequired (organizesPublicFirstAidTraining achievesRequiredCertificateRatio : Bool) :
    emergencyTrainingCompliance true true organizesPublicFirstAidTraining achievesRequiredCertificateRatio = true ↔ organizesPublicFirstAidTraining = true ∧ achievesRequiredCertificateRatio = true := by
  simp [emergencyTrainingCompliance, Bool.and_eq_true]
example : emergencyTrainingCompliance true true true true = true := by decide
example : emergencyTrainingCompliance true true false true = false := by decide
```

</details>

### [宁波市非机动车管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515)

索引公布日 2019-06-13，施行日 2019-07-01。

> 第二十三条　非机动车驾驶人应当将非机动车停放在非机动车停车设施内；没有设置非机动车停车设施的，车辆停放不得影响道路通行和其他公共设施的使用，不得占用人行道、盲道、消防通道、疏散通道、安全出口等公共设施。

[第 23 条 · 非机动车停放 · 查看 Lean 形式化](宁波市非机动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非机动车停放。有非机动车停车设施时应在设施内停放；没有设施时不得妨碍通行、其他公共设施使用或占用所列公共设施 -/
def permittedNonmotorParking
    (facilityAvailable withinFacility impedesTraffic impedesFacilityUse occupiesListedFacility : Bool) :
    Bool :=
  if facilityAvailable then withinFacility
  else !impedesTraffic && !impedesFacilityUse && !occupiesListedFacility

theorem occupiedPublicFacilityDisallowsParking
    (withinFacility impedesTraffic impedesFacilityUse : Bool) :
    permittedNonmotorParking false withinFacility impedesTraffic impedesFacilityUse true = false := by
  cases impedesTraffic <;> cases impedesFacilityUse <;> rfl

example : permittedNonmotorParking false false false false false = true := rfl
example : permittedNonmotorParking true false false false false = false := rfl
```

</details>

> 第三十八条　非机动车驾驶人违反道路通行规定，应当受到行政罚款处罚，但未发生交通事故且违法行为人自愿接受道路交通安全学习教育或者协助交通警察维护交通秩序的，经公安机关交通管理部门认定后，可以依法从轻、减轻或者不予罚款处罚。

[第 38 条 · 罚款裁量入口 · 查看 Lean 形式化](宁波市非机动车管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款裁量入口。原应受罚款处罚且未发生事故时，自愿接受学习教育或协助维护交通秩序，经公安机关交通管理部门认定后，可依法从轻、减轻或者不予罚款处罚 -/
def fineDiscretionAvailable
    (otherwiseFined accident volunteersForEducation assistsTrafficOrder recognized : Bool) : Bool :=
  otherwiseFined && !accident && (volunteersForEducation || assistsTrafficOrder) && recognized

theorem accidentExcludesFineDiscretion (otherwiseFined education assistance recognized : Bool) :
    fineDiscretionAvailable otherwiseFined true education assistance recognized = false := by
  cases otherwiseFined <;> rfl

example : fineDiscretionAvailable true false false true true = true := rfl
example : fineDiscretionAvailable true false true false false = false := rfl
```

</details>

### [宁波市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b)

索引公布日 2022-03-30，施行日 2022-06-01。

> 第七条　本市非物质文化遗产实行名录保护、属地管理。
> 市和区县（市）人民政府负责编制本级非物质文化遗产代表性项目名录（以下简称代表性项目名录），并将符合下列条件的非物质文化遗产项目，列入代表性项目名录：
> （一）符合社会主义核心价值观，对增强中华民族的文化认同、维护国家统一和民族团结、促进社会和谐和可持续发展有积极作用；
> （二）具有历史、文学、艺术、科学价值；
> （三）具有世代传承传播、活态存在的特点；
> （四）具有鲜明的民族或者区域特色，已存在一定年限，并在本地有较大影响。
> 市和区县（市）人民政府应当从本级代表性项目名录中遴选项目，推荐列入上一级代表性项目名录。
> 对列入国家级、省级、市级、县级代表性项目名录的非物质文化遗产项目，市和区县（市）人民政府文化主管部门应当按照非物质文化遗产保护规划及其年度工作计划的要求实行严格保护。
> 市和区县（市）文化主管部门可以编制代表性项目备选名录，将尚不符合第二款规定条件，但具有保护价值、有待发掘整理的非物质文化遗产项目列入备选名录。

[第 7 条 · 代表性项目备选名录 · 查看 Lean 形式化](宁波市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表性项目备选名录。文化主管部门可以将尚未满足正式列入条件而有保护价值、待发掘整理的项目列入备选名录 -/
def article7ReserveEligible (meetsMainCriteria preservationValue needsFurtherResearch : Bool) : Bool :=
  !meetsMainCriteria && preservationValue && needsFurtherResearch

theorem Article7RequiresFurtherResearchForReserve
    (meetsMainCriteria preservationValue needsFurtherResearch : Bool)
    (eligible : article7ReserveEligible meetsMainCriteria preservationValue needsFurtherResearch = true) :
    needsFurtherResearch = true := by
  cases needsFurtherResearch <;> simp_all [article7ReserveEligible]

example : article7ReserveEligible false true true = true := rfl
example : article7ReserveEligible true true true = false := rfl
```

</details>

> 第十三条　市和区县（市）人民政府应当根据代表性项目的属性、特点以及存续状况，对其实行分类保护：
> （一）对客观存续条件已经消失或者基本消失的代表性项目，应当组织调查，收集相关资料和实物，建立图片、文字、录音、录像、多媒体等资料档案库，实行记忆性保护；
> （二）对濒临消失、活态传承较为困难的代表性项目，应当通过制定抢救保护方案，对重点扶持代表性传承人给予重点扶持、安排或者招募人员学艺、提供和改善传承条件、记录并保存代表性传承人技艺和项目技艺流程，实行抢救性保护；
> （三）对受众较为广泛、活态传承基础较好的代表性项目，应当通过培养后继人才、提供必要场所和资金、开展项目保护优秀实践案例和创新案例遴选、加强宣传推广等方式，实行传承性保护；
> （四）对具有生产性技艺和社会需求，能够转化为文化产品或者文化服务的代表性项目，应当通过培育和开发市场、完善和创新产品或者服务、引导金融机构提供金融支持等方式，实行生产性保护。

[第 13 条 · 代表性项目的生产性保护 · 查看 Lean 形式化](宁波市非物质文化遗产保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表性项目的生产性保护。生产性保护要求具有生产性技艺和社会需求，并能形成文化产品或服务 -/
def article13ProductiveProtection
    (productiveSkill demand culturalProduct culturalService : Bool) : Bool :=
  productiveSkill && demand && (culturalProduct || culturalService)

theorem Article13AlternativeConversionPaths (culturalProduct culturalService : Bool) :
    article13ProductiveProtection true true culturalProduct culturalService = true ↔
      culturalProduct = true ∨ culturalService = true := by
  cases culturalProduct <;> cases culturalService <;> decide

example : article13ProductiveProtection true true false true = true := rfl
example : article13ProductiveProtection true false true false = false := rfl
```

</details>

### [宁波市韭山列岛海洋生态自然保护区条例](https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e)

索引公布日 2017-12-16，施行日 2017-12-16。

> 第二条　韭山列岛海洋生态自然保护区（以下简称保护区），是指北纬29°32.4′、东经122°3.3′，北纬29°32.4′、
> 东经122°29.2′，北纬29°16.2′、东经122°3.3′，北纬29°16.2′、东经122°23.5′四点连线之间的陆域和海域，总面积114950公顷。
> 保护区范围和界线需要调整的，经由有权限的人民政府批准后予以公布。

[第 2 条 · 保护区范围与界线调整的公布条件 · 查看 Lean 形式化](宁波市韭山列岛海洋生态自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区范围与界线调整的公布条件。范围或者界线需要调整时，公布前须经有权限的人民政府批准。 -/
def boundaryPublicationConditions (adjustmentNeeded competentGovernmentApproved : Bool) : Bool :=
  adjustmentNeeded && competentGovernmentApproved

theorem boundaryPublication_needs_competent_approval (needed approved : Bool)
    (publicationConditions : boundaryPublicationConditions needed approved = true) :
    approved = true := by
  cases needed <;> cases approved <;> simp_all [boundaryPublicationConditions]

example : boundaryPublicationConditions true true = true := by decide
example : boundaryPublicationConditions true false = false := by decide
```

</details>

> 第八条　保护区重点保护江豚、大黄鱼、曼氏无针乌贼、珍稀鸟类等生物资源和海洋生态环境。

[第 8 条 · 重点保护范围 · 查看 Lean 形式化](宁波市韭山列岛海洋生态自然保护区条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护范围。保护区内重点保护点名生物资源、同类纳入资源及海洋生态环境。 -/
inductive MarineResource where
  | finlessPorpoise | largeYellowCroaker | spinelessCuttlefish | rareBirds | similarProtectedResource
  | marineEcosystem | unrelated
  deriving DecidableEq
def priorityMarineProtection (resource : MarineResource) : Bool := resource != .unrelated
theorem marineProtectedResources :
    priorityMarineProtection .finlessPorpoise = true ∧ priorityMarineProtection .marineEcosystem = true := by decide
example : priorityMarineProtection .rareBirds = true := by decide
example : priorityMarineProtection .unrelated = false := by decide
```

</details>

> 第十四条　经批准在核心区和缓冲区从事科学研究、教学实习等活动的单位和个人，应当在活动结束之日起六个月内将其活动成果（包括照片、录像、资料、论文、图表等）的副本提交保护区管理机构；因特殊情况不能按期提交的，可以适当延长提交期限，并将延长期限的理由告知保护区管理机构。

[第 14 条 · 经批准开展活动后的成果副本报送 · 查看 Lean 形式化](宁波市韭山列岛海洋生态自然保护区条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准开展活动后的成果副本报送。应向管理机构在活动结束后六个月内提交成果副本。因特殊情况不能如期提交时，可适当延长期限，并须告知理由。 -/
def resultsSubmissionComplies
    (submittedToManagement specialCircumstances appropriateExtension reasonNotified
      withinExtendedDeadline : Bool) (monthsAfterEnd : Nat) : Prop :=
  submittedToManagement = true ∧
    (monthsAfterEnd ≤ 6 ∨
      (specialCircumstances = true ∧ appropriateExtension = true ∧
        reasonNotified = true ∧ withinExtendedDeadline = true))

theorem lateResults_require_extension_conditions (submitted special extended notified inTime : Bool)
    (months : Nat) (late : 6 < months) :
    resultsSubmissionComplies submitted special extended notified inTime months ↔
      submitted = true ∧ special = true ∧ extended = true ∧ notified = true ∧ inTime = true := by
  simp [resultsSubmissionComplies, Nat.not_le.mpr late]

example : resultsSubmissionComplies true false false false false 6 := by
  unfold resultsSubmissionComplies
  decide

example : resultsSubmissionComplies true true true true true 7 := by
  unfold resultsSubmissionComplies
  decide

example : ¬ resultsSubmissionComplies true true true false true 7 := by
  unfold resultsSubmissionComplies
  decide
```

</details>

> 第二十二条　因海上救助或者紧急避险，不适用本条例有关保护区禁入的规定。但在停留期间，超过救助或者紧急避险必需限度，违反本条例规定的行为，应当依照本条例的有关规定予以处罚。

[第 22 条 · 救助避险与处罚 · 查看 Lean 形式化](宁波市韭山列岛海洋生态自然保护区条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 救助避险与处罚。海上救助、紧急避险不受禁入规定；停留期间超过必要限度且有违法行为时依条例处罚。 -/
def exemptFromReserveEntryBan (seaRescue urgentAvoidance : Bool) : Bool := seaRescue || urgentAvoidance
def rescueStayPenalty (duringStay exceedsNecessaryLimit violatesRegulation : Bool) : Bool :=
  duringStay && exceedsNecessaryLimit && violatesRegulation
theorem rescueStayExcessPenaltyIff (exceedsNecessaryLimit violatesRegulation : Bool) :
    rescueStayPenalty true exceedsNecessaryLimit violatesRegulation = true ↔
    exceedsNecessaryLimit = true ∧ violatesRegulation = true := by
  simp [rescueStayPenalty, Bool.and_eq_true]
example : exemptFromReserveEntryBan true false = true := by decide
example : rescueStayPenalty true true false = false := by decide
```

</details>

### [宁波市预防和制止家庭暴力条例](https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8)

索引公布日 2022-12-30，施行日 2023-01-01。

> 第十六条　受害人及其法定代理人、近亲属可以向加害人或者受害人所在单位、镇（乡）人民政府、街道办事处、村（居）民委员会、工会、共产主义青年团、妇女联合会、残疾人联合会以及老龄工作委员会等单位投诉、反映或者求助。
> 受害人及其法定代理人、近亲属也可以向公安机关报案或者依法向人民法院提起诉讼。

[第 16 条 · 第二款报案和起诉权 · 查看 Lean 形式化](宁波市预防和制止家庭暴力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款报案和起诉权。受害人及其法定代理人、近亲属均可向公安机关报案，也可依法向人民法院起诉。 -/
inductive Applicant16 where
  | victim | legalRepresentative | closeRelative | other

inductive Route16 where
  | policeReport | courtAction (meetsLegalRequirements : Bool)

def routePermitted16 (applicant : Applicant16) (route : Route16) : Bool :=
  match applicant, route with
  | .other, _ => false
  | _, .policeReport => true
  | _, .courtAction meetsLegalRequirements => meetsLegalRequirements

theorem eligiblePersonMayChooseRoute (applicant : Applicant16)
    (eligible : applicant ≠ .other) (legal : Bool) :
    routePermitted16 applicant .policeReport = true ∧
      routePermitted16 applicant (.courtAction legal) = legal := by
  cases applicant with
  | other => exact (eligible rfl).elim
  | victim => exact ⟨rfl, rfl⟩
  | legalRepresentative => exact ⟨rfl, rfl⟩
  | closeRelative => exact ⟨rfl, rfl⟩

example : routePermitted16 .closeRelative .policeReport = true := rfl
example : routePermitted16 .legalRepresentative (.courtAction true) = true := rfl
example : routePermitted16 .victim (.courtAction false) = false := rfl
```

</details>

> 第二十条　具有下列情形之一的,公安机关应当对加害人出具家庭暴力告诫书:
> （一）加害人拒不接受批评教育的；
> （二）因实施家庭暴力曾被公安机关批评教育的；
> （三）未能取得受害人谅解并且受害人要求出具的；
> （四）对未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者实施家庭暴力，情节轻微的；
> （五）其他依法应当出具家庭暴力告诫书的情形。
> 家庭暴力告诫书应当包括加害人的身份信息、家庭暴力的事实陈述、禁止加害人实施家庭暴力,以及实施家庭暴力行为的法律后果等内容。
> 家庭暴力告诫书由公安机关在结案当日出具并送交加害人、受害人,同时书面通知村（居）民委员会、妇女联合会等有关组织,并做好记录。

[第 20 条 · 家庭暴力告诫书 · 查看 Lean 形式化](宁波市预防和制止家庭暴力条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭暴力告诫书。有任一法定情形应当出具；应有身份、事实、禁令与后果，结案当日出具并送达双方、通知组织及记录。 -/
def domesticViolenceWarningRequired (refusesEducation previouslyEducated noForgiveness victimRequests
    minorAgainstProtectedPerson otherStatutoryTrigger : Bool) : Bool :=
  refusesEducation || previouslyEducated || (noForgiveness && victimRequests) ||
  minorAgainstProtectedPerson || otherStatutoryTrigger
def domesticViolenceWarningProcess (identity facts prohibition consequences sameDay deliveredBoth
    notifiesOrganizations logged : Bool) : Bool :=
  identity && facts && prohibition && consequences && sameDay && deliveredBoth && notifiesOrganizations && logged
theorem warningOnVictimRequestWithoutForgiveness (noForgiveness victimRequests : Bool) :
    domesticViolenceWarningRequired false false noForgiveness victimRequests false false = true ↔
    noForgiveness = true ∧ victimRequests = true := by
  simp [domesticViolenceWarningRequired, Bool.and_eq_true]
example : domesticViolenceWarningRequired false false true true false false = true := by decide
example : domesticViolenceWarningRequired false false true false false false = false := by decide
example : domesticViolenceWarningProcess true true true true false true true true = false := by decide
```

</details>

> 第二十三条　支持遭受家庭暴力或者面临家庭暴力现实危险的当事人收集、保存下列材料:
> （一）公安机关出具的出警记录、询（讯）问笔录、接警记录、报警回执、家庭暴力告诫书、行政处罚决定书等；
> （二）加害人曾出具的保证书或者悔过书等；
> （三）记录家庭暴力发生或者解决过程等的视听资料；
> （四）加害人与受害人或者其近亲属之间的电话录音、短信、即时通讯信息、电子邮件等；
> （五）医疗机构的诊疗记录；
> （六）受害人的投诉、反映或者求助的记录；
> （七）证人证言；
> （八）伤情鉴定意见；
> （九）其他能够证明受害人遭受家庭暴力或者面临家庭暴力现实危险的材料。

[第 23 条 · 当事人证据保存支持 · 查看 Lean 形式化](宁波市预防和制止家庭暴力条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 当事人证据保存支持。遭受家暴或面临现实危险的当事人可收集保存明列材料以及能证明事实或危险的其他材料。 -/
inductive DomesticViolenceEvidence where
  | policeRecord | apologyOrGuarantee | audiovisual | communications | medicalRecord
  | complaintOrHelpRecord | witness | injuryAssessment | otherProbative | unrelated
  deriving DecidableEq
def supportsEvidencePreservation (experiencedViolence realDanger : Bool) (material : DomesticViolenceEvidence) : Bool :=
  (experiencedViolence || realDanger) && (material != .unrelated)
theorem witnessEvidenceSupportedIff (experiencedViolence realDanger : Bool) :
    supportsEvidencePreservation experiencedViolence realDanger .witness = true ↔
    experiencedViolence = true ∨ realDanger = true := by
  simp [supportsEvidencePreservation, Bool.or_eq_true]
example : supportsEvidencePreservation false true .medicalRecord = true := by decide
example : supportsEvidencePreservation false false .medicalRecord = false := by decide
```

</details>

> 第三十二条　有关单位和组织及其工作人员在处理家庭暴力案件及其相关事务时,应当尊重受害人真实意愿,保护当事人隐私。
> 侵犯家庭暴力当事人隐私的,当事人可以要求有权机关依法处理。

[第 32 条 · 第一款案件及相关事务办理义务 · 查看 Lean 形式化](宁波市预防和制止家庭暴力条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款案件及相关事务办理义务。有关单位、组织及其工作人员办理案件和相关事务时，应同时尊重受害人真实意愿、保护当事人隐私。 -/
def caseHandlingDutyMet (coveredHandler handlingCaseOrRelatedAffair
    respectsVictimWishes protectsPartyPrivacy : Bool) : Bool :=
  !(coveredHandler && handlingCaseOrRelatedAffair) ||
    (respectsVictimWishes && protectsPartyPrivacy)

theorem caseHandlingRequiresBothProtections (respect privacy : Bool) :
    caseHandlingDutyMet true true respect privacy = true ↔
      respect = true ∧ privacy = true := by
  cases respect <;> cases privacy <;> decide

example : caseHandlingDutyMet true true true true = true := rfl
example : caseHandlingDutyMet true true true false = false := rfl
example : caseHandlingDutyMet true true false true = false := rfl
```

</details>

### [宁波杭州湾新区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c)

索引公布日 2015-04-13。

> 第七条　宁波市、慈溪市行政机关和法律、法规授权组织在新区设立的派出机构，符合条件的，应当按照精简、效能的原则，与新区管委会行政管理职能机构合署办公。

[第 7 条 · 合署办公 · 查看 Lean 形式化](宁波杭州湾新区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合署办公。在新区设立且符合条件的有关派出机构应当合署办公。 -/
inductive BranchAuthority where
  | ningboAgency | cixiAgency | legallyAuthorizedOrganization | other
  deriving DecidableEq

def jointOfficeRequired (authority : BranchAuthority) (inZone eligible : Bool) : Prop :=
  authority ≠ .other ∧ inZone = true ∧ eligible = true

theorem jointOfficeNeedsLocalEligibleBranch (authority : BranchAuthority)
    (inZone eligible : Bool) (h : jointOfficeRequired authority inZone eligible) :
    inZone = true ∧ eligible = true := h.2

example : jointOfficeRequired .legallyAuthorizedOrganization true true := by
  unfold jointOfficeRequired
  decide

example : ¬ jointOfficeRequired .cixiAgency true false := by
  unfold jointOfficeRequired
  decide
```

</details>

> 第十三条　新区的建设活动确需征收国有土地上房屋的，由慈溪市人民政府依法作出房屋征收决定。
> 新区管委会应当确定房屋征收实施单位，受慈溪市房屋征收部门委托，负责国有土地上房屋征收和补偿的具体工作。

[第 13 条 · 国有土地上房屋征收 · 查看 Lean 形式化](宁波杭州湾新区条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有土地上房屋征收。新区建设活动确需征收国有土地上房屋时，由慈溪市人民政府依法作出决定。 -/
def cixiDecisionRequired (zoneConstruction necessary stateLandHouse : Bool) : Bool :=
  zoneConstruction && necessary && stateLandHouse

theorem stateLandHouseAloneInsufficient (zoneConstruction : Bool) :
    cixiDecisionRequired zoneConstruction false true = false := by
  cases zoneConstruction <;> decide

example : cixiDecisionRequired true true true = true := by decide
example : cixiDecisionRequired true true false = false := by decide
```

</details>

> 第三十条　新区管理范围为：东至水云浦江，南至慈溪市庵东镇行政区域南分界线，西至建塘江和沿建塘江直线延伸段，北至宁波与嘉兴海域分界线的陆域和海域，包括建塘江以西庵东镇西三村行政区域，但四灶浦江以东、四灶浦水库以北已围滩涂及未围海域和建塘江以东慈溪农垦场区域除外。
> 宁波市人民政府可以按照省人民政府的决定，调整新区的管理范围。

[第 30 条 · 条例列明的管理范围 · 查看 Lean 形式化](宁波杭州湾新区条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例列明的管理范围。按条例列明的一般四至和附加纳入区域判断，并扣除列明的两类除外区域。 -/
def inListedZone (withinBounds westThreeVillages eastSizaopuCoastalArea
    eastJiantangFarm : Bool) : Bool :=
  (withinBounds || westThreeVillages) && !eastSizaopuCoastalArea && !eastJiantangFarm

theorem listedExclusionsOverrideInclusion (withinBounds westThreeVillages coastal farm : Bool)
    (h : coastal = true ∨ farm = true) :
    inListedZone withinBounds westThreeVillages coastal farm = false := by
  cases h with
  | inl hc => simp [inListedZone, hc]
  | inr hf => simp [inListedZone, hf]

example : inListedZone false true false false = true := by decide
example : inListedZone true false true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [宁波东钱湖旅游度假区条例](原文/宁波东钱湖旅游度假区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 鼓励事项](条文补录1501.lean#L12) · [第 5 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 7 条 · 清单职权适用](条文补录2001.lean#L13) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 并列两项任务](条文补录1101.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 并列原则核对](条文补录1401.lean#L13) · [第 13 条 · 按项核对政策支持](条文补录9301.lean#L12) · [14](宁波东钱湖旅游度假区条例.lean#L11) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L13) · [17](宁波东钱湖旅游度假区条例.lean#L42) · [第 18 条 · 规定要求核对](条文补录1401.lean#L26) · [第 19 条 · 必经手续要求](条文补录3501.lean#L13) · [第 20 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 21 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 23 条 · 另有规定分支的适用入口](条文补录30501.lean#L8) · [第 24 条 · 何时开始施行](条文补录14201.lean#L14) |
| [宁波保税区条例](原文/宁波保税区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5) | 20 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 3 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 4 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 5 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L191) · [第 8 条 · 并列三项任务](条文补录1101.lean#L26) · [第 9 条 · 期限余量](数值规则.lean#L11) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L26) · [12](宁波保税区条例.lean#L11) · [第 13 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 15 条 · 规划方案核对](条文补录1401.lean#L39) · [16](宁波保税区条例.lean#L26) · [第 17 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 19 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 20 条 · 何时开始施行](条文补录14201.lean#L28) |
| [宁波国家高新技术产业开发区条例](原文/宁波国家高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 5 条 · 分项义务](条文补录301.lean#L14) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [7](宁波国家高新技术产业开发区条例.lean#L70) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L25) · [9](宁波国家高新技术产业开发区条例.lean#L11) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 11 条 · 主体许可行为](条文补录901.lean#L12) · [第 12 条 · 可选办理方式](条文补录3101.lean#L12) · [第 13 条 · 可选办理方式](条文补录3101.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L23) · [第 15 条 · 义务](行为规范001.lean#L27) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 19 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L50) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 21 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [22](宁波国家高新技术产业开发区条例.lean#L30) · [第 23 条 · 规划方案核对](条文补录1401.lean#L52) · [第 24 条 · 规划方案核对](条文补录1401.lean#L65) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 26 条 · 义务](行为规范001.lean#L31) · [第 27 条 · 并列三项任务](条文补录1101.lean#L39) · [第 28 条 · 义务](行为规范001.lean#L35) · [第 29 条 · 鼓励事项](条文补录1501.lean#L26) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 31 条 · 及时办理](条文补录1201.lean#L13) · [第 32 条 · 义务](行为规范001.lean#L39) · [第 33 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 34 条 · 并列三项任务](条文补录1101.lean#L52) · [第 35 条 · 制定编制主体](条文补录2201.lean#L12) · [第 36 条 · 主体许可行为](条文补录901.lean#L25) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 40 条 · 何时开始施行](条文补录14201.lean#L42) |
| [宁波大榭开发区条例](原文/宁波大榭开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e) | 29 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L11) · [第 2 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 5 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 9 条 · 特定区域内外与界线核定](条文补录31601.lean#L8) · [第 10 条 · 按项核对政策支持](条文补录9301.lean#L29) · [11](宁波大榭开发区条例.lean#L11) · [第 12 条 · 清单许可适用](条文补录2001.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L46) · [第 14 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L50) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 19 条 · 鼓励事项](条文补录1501.lean#L40) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 21 条 · 并列行为核对](条文补录2301.lean#L12) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 23 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [24](宁波大榭开发区条例.lean#L32) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 26 条 · 义务](行为规范001.lean#L54) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 28 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 29 条 · 何时开始施行](条文补录14201.lean#L59) |
| [宁波市专利管理条例](原文/宁波市专利管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 加强工作](条文补录1701.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 6 条 · 并列三项任务](条文补录1101.lean#L65) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 9 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 10 条 · 须事先办理手续](条文补录1301.lean#L52) · [第 11 条 · 期限余量](数值规则.lean#L26) · [第 12 条 · 比例下限](条文补录101.lean#L13) · [13](宁波市专利管理条例.lean#L11) · [14](宁波市专利管理条例.lean#L32) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 17 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 18 条 · 条件义务](条文补录401.lean#L28) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [第 20 条 · 分句条件禁止](条文补录601.lean#L14) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 22 条 · 义务与禁止](条文补录601.lean#L27) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 24 条 · 直接负责事项](条文补录801.lean#L26) · [第 25 条 · 政策表述与事项](条文补录14816.lean#L13) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 27 条 · 罚款区间](条文补录001.lean#L14) · [第 28 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 30 条 · 何时开始施行](条文补录14201.lean#L76) |
| [宁波市中等职业教育条例](原文/宁波市中等职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 4 条 · 鼓励事项](条文补录1501.lean#L54) · [第 5 条 · 义务](行为规范001.lean#L61) · [6](宁波市中等职业教育条例.lean#L55) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 8 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 9 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 10 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 11 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 12 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 15 条 · 义务](行为规范001.lean#L65) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 17 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 18 条 · 两项禁止](条文补录601.lean#L40) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [20](宁波市中等职业教育条例.lean#L11) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L42) · [22](宁波市中等职业教育条例.lean#L25) · [23](宁波市中等职业教育条例.lean#L69) · [24](宁波市中等职业教育条例.lean#L84) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [26](宁波市中等职业教育条例.lean#L98) · [第 27 条 · 组织实施主体](条文补录2201.lean#L25) · [第 28 条 · 职责分工事项](条文补录801.lean#L41) · [第 29 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [30](宁波市中等职业教育条例.lean#L112) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 33 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 34 条 · 鼓励事项](条文补录1501.lean#L68) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 36 条 · 列举条件择一核对](条文补录4201.lean#L67) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 38 条 · 赔偿和致损归属核对](条文补录13701.lean#L11) · [第 39 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 41 条 · 何时开始施行](条文补录14201.lean#L90) |
| [宁波市人民代表大会代表建议、批评和意见办理条例](原文/宁波市人民代表大会代表建议、批评和意见办理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [2](宁波市人民代表大会代表建议、批评和意见办理条例.lean#L69) · [第 3 条 · 并列两项任务](条文补录1101.lean#L78) · [第 4 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L198) · [第 6 条 · 主体权利行使](条文补录901.lean#L38) · [第 7 条 · 明示途径核对](条文补录2701.lean#L38) · [8](宁波市人民代表大会代表建议、批评和意见办理条例.lean#L11) · [第 9 条 · 办理管理主体](条文补录2201.lean#L38) · [第 10 条 · 分句条件义务](条文补录601.lean#L53) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L202) · [13](宁波市人民代表大会代表建议、批评和意见办理条例.lean#L34) · [第 14 条 · 日数余量](条文补录001.lean#L27) · [第 15 条 · 期限余量](数值规则.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L206) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L210) · [第 19 条 · 条件义务](条文补录401.lean#L54) · [第 20 条 · 分句条件义务](条文补录601.lean#L66) · [第 21 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L214) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 24 条 · 并列义务](条文补录401.lean#L67) · [第 25 条 · 义务](行为规范001.lean#L218) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 办理管理主体](条文补录2201.lean#L51) · [第 28 条 · 义务](行为规范001.lean#L222) · [第 29 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 31 条 · 组织职责核对](条文补录2801.lean#L13) · [第 32 条 · 及时办理](条文补录1201.lean#L39) · [第 33 条 · 逐年办理](条文补录1201.lean#L52) · [第 34 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 35 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 36 条 · 何时开始施行](条文补录14201.lean#L107) |
| [宁波市人民调解条例](原文/宁波市人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68) | 36 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L40) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 并列两项任务](条文补录1101.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 清单职责适用](条文补录2001.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L229) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 9 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 11 条 · 义务](行为规范001.lean#L233) · [第 12 条 · 主体许可行为](条文补录901.lean#L51) · [第 13 条 · 期限余量](数值规则.lean#L54) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L237) · [第 16 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [17](宁波市人民调解条例.lean#L11) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [第 19 条 · 阶段义务](条文补录501.lean#L28) · [第 20 条 · 条件许可行为](条文补录901.lean#L64) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 23 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 24 条 · 列举情形之一](条文补录301.lean#L57) · [第 25 条 · 主体许可行为](条文补录901.lean#L77) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 28 条 · 义务](行为规范001.lean#L241) · [29](宁波市人民调解条例.lean#L34) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 32 条 · 任一情形](条文补录001.lean#L40) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 36 条 · 何时开始施行](条文补录14201.lean#L124) |
| [宁波市企业工资集体协商条例](原文/宁波市企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 义务](行为规范001.lean#L248) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 并列义务](条文补录401.lean#L93) · [第 8 条 · 数量下限](条文补录101.lean#L29) · [第 9 条 · 过半数](条文补录101.lean#L42) · [第 10 条 · 工作日数余量](条文补录001.lean#L56) · [第 11 条 · 明示同意或批准门槛核对](条文补录6901.lean#L10) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 14 条 · 工作日数余量](条文补录001.lean#L69) · [第 15 条 · 条件许可行为](条文补录901.lean#L90) · [第 16 条 · 工作日数余量](条文补录001.lean#L82) · [17](宁波市企业工资集体协商条例.lean#L11) · [18](宁波市企业工资集体协商条例.lean#L34) · [第 19 条 · 数量上限](条文补录101.lean#L56) · [第 20 条 · 工作日数余量](条文补录001.lean#L96) · [第 21 条 · 禁止行为](条文补录001.lean#L110) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [23](宁波市企业工资集体协商条例.lean#L68) · [第 24 条 · 加强工作](条文补录1701.lean#L25) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 26 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 27 条 · 主体许可行为](条文补录901.lean#L103) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 29 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [第 31 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 32 条 · 前件合读与禁止行为](条文补录15301.lean#L29) · [第 33 条 · 义务](行为规范001.lean#L252) · [第 34 条 · 日数余量](条文补录001.lean#L128) · [第 35 条 · 期限余量](数值规则.lean#L69) · [第 36 条 · 条件义务](条文补录401.lean#L106) · [第 37 条 · 条件许可行为](条文补录901.lean#L116) · [第 38 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 39 条 · 条件许可行为](条文补录901.lean#L129) · [第 40 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 41 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 42 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 44 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 45 条 · 何时开始施行](条文补录001.lean#L142) |
| [宁波市企业技术秘密保护条例](原文/宁波市企业技术秘密保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L76) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [5](宁波市企业技术秘密保护条例.lean#L11) · [6](宁波市企业技术秘密保护条例.lean#L25) · [第 7 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 8 条 · 条件义务](条文补录401.lean#L119) · [第 9 条 · 义务](行为规范001.lean#L259) · [第 10 条 · 义务](行为规范001.lean#L263) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 12 条 · 义务](行为规范001.lean#L267) · [第 13 条 · 支持事项](条文补录1501.lean#L96) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 15 条 · 及时办理](条文补录1201.lean#L65) · [第 16 条 · 许可条件与方式](条文补录2101.lean#L90) · [第 17 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L83) · [第 18 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 19 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 20 条 · 何时开始施行](条文补录001.lean#L155) |
| [宁波市住宅小区物业管理条例](原文/宁波市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b) | 98 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L93) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 并列四项任务](条文补录1101.lean#L104) · [第 5 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 8 条 · 日数余量](条文补录001.lean#L168) · [第 9 条 · 日数余量](条文补录001.lean#L184) · [第 10 条 · 办理管理主体](条文补录2201.lean#L64) · [11](宁波市住宅小区物业管理条例.lean#L11) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 13 条 · 数量上限](条文补录101.lean#L67) · [第 14 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 15 条 · 日数余量](条文补录001.lean#L200) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 19 条 · 及时办理](条文补录1201.lean#L91) · [第 20 条 · 日数余量](条文补录001.lean#L215) · [第 21 条 · 办理管理主体](条文补录2201.lean#L77) · [第 22 条 · 日数余量](条文补录001.lean#L229) · [第 23 条 · 日数余量](条文补录001.lean#L246) · [第 24 条 · 列举情形之一](条文补录301.lean#L109) · [第 25 条 · 免费办理](条文补录1201.lean#L104) · [第 26 条 · 期限余量](数值规则.lean#L83) · [第 27 条 · 分项义务](条文补录301.lean#L128) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 30 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 31 条 · 数量下限](条文补录101.lean#L80) · [第 32 条 · 列举情形之一](条文补录301.lean#L157) · [第 33 条 · 日数余量](条文补录001.lean#L260) · [第 34 条 · 禁止行为](条文补录001.lean#L275) · [第 35 条 · 列举情形之一](条文补录301.lean#L175) · [第 36 条 · 日数余量](条文补录001.lean#L297) · [第 37 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 38 条 · 条件禁止](条文补录401.lean#L132) · [第 39 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 40 条 · 义务](行为规范001.lean#L274) · [第 41 条 · 义务](行为规范001.lean#L278) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 43 条 · 分项义务](条文补录301.lean#L196) · [第 44 条 · 条件义务](条文补录401.lean#L145) · [第 45 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 46 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 47 条 · 义务](行为规范001.lean#L282) · [第 48 条 · 日数余量](条文补录001.lean#L312) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 50 条 · 条件下的义务与禁止](条文补录601.lean#L131) · [第 51 条 · 周期办理](条文补录1201.lean#L117) · [第 52 条 · 分项义务](条文补录301.lean#L216) · [第 53 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 54 条 · 条件义务](条文补录401.lean#L158) · [第 55 条 · 列举前两项分别核对](条文补录14202.lean#L11) · [第 56 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 57 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 59 条 · 分项禁止](条文补录301.lean#L241) · [第 60 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 61 条 · 禁止行为](条文补录001.lean#L328) · [第 62 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 63 条 · 分项义务](条文补录301.lean#L263) · [第 64 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 65 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 66 条 · 逐项履行和适用性核对](条文补录7901.lean#L29) · [第 67 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 68 条 · 条件义务](条文补录401.lean#L171) · [第 69 条 · 义务](行为规范001.lean#L286) · [第 70 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 71 条 · 列举情形之一](条文补录301.lean#L283) · [72](宁波市住宅小区物业管理条例.lean#L31) · [第 73 条 · 逐年办理](条文补录1201.lean#L130) · [第 74 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 75 条 · 会同办理](条文补录1201.lean#L143) · [第 76 条 · 条件义务](条文补录401.lean#L184) · [第 77 条 · 分句条件义务](条文补录601.lean#L157) · [第 78 条 · 条件义务](条文补录401.lean#L197) · [第 79 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 80 条 · 条件义务](条文补录401.lean#L210) · [第 81 条 · 条件许可行为](条文补录901.lean#L142) · [第 82 条 · 列举情形之一](条文补录301.lean#L304) · [第 83 条 · 数量上限](条文补录101.lean#L93) · [第 84 条 · 阶段义务](条文补录501.lean#L41) · [第 85 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 86 条 · 责任转致核对](条文补录3301.lean#L26) · [第 87 条 · 任一情形](条文补录001.lean#L352) · [第 88 条 · 罚款区间](条文补录001.lean#L368) · [第 89 条 · 罚款区间](条文补录001.lean#L383) · [第 90 条 · 罚款区间](条文补录001.lean#L396) · [第 91 条 · 罚款区间](条文补录001.lean#L409) · [第 92 条 · 罚款区间](条文补录001.lean#L425) · [第 93 条 · 罚款区间](条文补录001.lean#L439) · [第 94 条 · 罚款区间](条文补录001.lean#L452) · [第 95 条 · 责令事项核对](条文补录2601.lean#L12) · [第 96 条 · 任一情形](条文补录001.lean#L465) · [第 97 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 98 条 · 何时开始施行](条文补录14201.lean#L138) |
| [宁波市余姚江水污染防治条例](原文/宁波市余姚江水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 决定审批主体](条文补录2201.lean#L90) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 并列行为核对](条文补录2301.lean#L26) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [9](宁波市余姚江水污染防治条例.lean#L11) · [10](宁波市余姚江水污染防治条例.lean#L52) · [第 11 条 · 并列义务](条文补录401.lean#L223) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 13 条 · 并列行为核对](条文补录2301.lean#L40) · [第 14 条 · 禁止行为](条文补录001.lean#L484) · [第 15 条 · 分项义务](条文补录301.lean#L322) · [第 16 条 · 分项义务](条文补录301.lean#L343) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [第 19 条 · 标准规范核对](条文补录1401.lean#L91) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 21 条 · 办理程度核对](条文补录2501.lean#L39) · [22](宁波市余姚江水污染防治条例.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L293) · [第 24 条 · 周期办理](条文补录1201.lean#L156) · [第 25 条 · 立即办理](条文补录1201.lean#L169) · [第 26 条 · 办理管理主体](条文补录2201.lean#L103) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 28 条 · 义务](行为规范001.lean#L297) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 30 条 · 罚款区间](数值规则.lean#L96) · [第 31 条 · 罚款区间](条文补录001.lean#L501) · [第 32 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 33 条 · 何时开始施行](条文补录14201.lean#L152) |
| [宁波市供水和节约用水条例](原文/宁波市供水和节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L363) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 7 条 · 开展活动](条文补录1701.lean#L51) · [第 8 条 · 并列三项任务](条文补录1101.lean#L117) · [第 9 条 · 义务](行为规范001.lean#L304) · [第 10 条 · 明确事项核对](条文补录3001.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L308) · [第 12 条 · 条件义务](条文补录401.lean#L236) · [第 13 条 · 条件禁止](条文补录401.lean#L249) · [14](宁波市供水和节约用水条例.lean#L11) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 17 条 · 义务](行为规范001.lean#L312) · [第 18 条 · 义务](行为规范001.lean#L316) · [第 19 条 · 义务](行为规范001.lean#L320) · [第 20 条 · 义务](行为规范001.lean#L324) · [第 21 条 · 工作日数余量](条文补录001.lean#L516) · [22](宁波市供水和节约用水条例.lean#L36) · [第 23 条 · 及时办理](条文补录1201.lean#L182) · [第 24 条 · 会同办理](条文补录1201.lean#L195) · [第 25 条 · 义务](行为规范001.lean#L328) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 28 条 · 义务](行为规范001.lean#L332) · [第 29 条 · 工作日数余量](条文补录001.lean#L531) · [第 30 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 31 条 · 分句条件义务](条文补录601.lean#L209) · [第 32 条 · 任一情形](条文补录001.lean#L545) · [第 33 条 · 义务](行为规范001.lean#L336) · [第 34 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 36 条 · 义务](行为规范001.lean#L340) · [第 37 条 · 并列两项任务](条文补录1101.lean#L130) · [第 38 条 · 并列两项任务](条文补录1101.lean#L143) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 40 条 · 并列两项任务](条文补录1101.lean#L156) · [第 41 条 · 许可条件与方式](条文补录2101.lean#L116) · [第 42 条 · 责任转致核对](条文补录3301.lean#L54) · [第 43 条 · 罚款区间](数值规则.lean#L111) · [第 44 条 · 罚款区间](条文补录001.lean#L565) · [第 45 条 · 罚款区间](条文补录001.lean#L585) · [第 46 条 · 罚款区间](条文补录001.lean#L605) · [第 47 条 · 罚款区间](条文补录001.lean#L618) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [49](宁波市供水和节约用水条例.lean#L61) · [第 50 条 · 何时开始施行](条文补录14201.lean#L166) |
| [宁波市信息化条例](原文/宁波市信息化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L379) · [第 3 条 · 加强工作](条文补录1701.lean#L64) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 6 条 · 规划方案核对](条文补录1401.lean#L117) · [第 7 条 · 条件义务](条文补录401.lean#L262) · [第 8 条 · 符合要求核对](条文补录3801.lean#L26) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 11 条 · 并列义务](条文补录401.lean#L275) · [12](宁波市信息化条例.lean#L11) · [13](宁波市信息化条例.lean#L27) · [第 14 条 · 登记备案要求](条文补录2401.lean#L11) · [第 15 条 · 事后履责分支核对](条文补录3701.lean#L54) · [第 16 条 · 义务](行为规范001.lean#L347) · [第 17 条 · 制定文件](条文补录1601.lean#L116) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 19 条 · 标准规范核对](条文补录1401.lean#L130) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 22 条 · 义务](行为规范001.lean#L351) · [第 23 条 · 义务](行为规范001.lean#L355) · [第 24 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 25 条 · 制定编制主体](条文补录2201.lean#L116) · [第 26 条 · 期限余量](数值规则.lean#L124) · [第 27 条 · 并列三项任务](条文补录1101.lean#L169) · [第 28 条 · 制定文件](条文补录1601.lean#L129) · [第 29 条 · 并列两项任务](条文补录1101.lean#L182) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 31 条 · 义务](行为规范001.lean#L359) · [第 32 条 · 义务](行为规范001.lean#L363) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 36 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 38 条 · 责令事项核对](条文补录2601.lean#L26) · [第 39 条 · 责令事项核对](条文补录2601.lean#L40) · [第 40 条 · 罚款区间](条文补录001.lean#L631) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 42 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 43 条 · 何时开始施行](条文补录14201.lean#L180) |
| [宁波市停车场规划建设和管理条例](原文/宁波市停车场规划建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L395) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 义务](行为规范001.lean#L370) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 阶段义务](条文补录501.lean#L67) · [第 7 条 · 义务](行为规范001.lean#L374) · [第 8 条 · 并列行为核对](条文补录2301.lean#L54) · [第 9 条 · 条件禁止](条文补录401.lean#L288) · [第 10 条 · 分句条件义务](条文补录601.lean#L222) · [第 11 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 12 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 13 条 · 可选办理方式](条文补录3101.lean#L110) · [第 14 条 · 义务](行为规范001.lean#L378) · [第 15 条 · 义务](行为规范001.lean#L382) · [第 16 条 · 会同办理](条文补录1201.lean#L208) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 18 条 · 义务](行为规范001.lean#L386) · [第 19 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 20 条 · 阶段义务](条文补录501.lean#L80) · [第 21 条 · 义务](行为规范001.lean#L390) · [第 22 条 · 禁止事项正反记录核对](条文补录9701.lean#L112) · [第 23 条 · 日数余量](条文补录001.lean#L644) · [第 24 条 · 分项义务](条文补录301.lean#L413) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 26 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 27 条 · 制定文件](条文补录1601.lean#L168) · [第 28 条 · 分项义务](条文补录301.lean#L431) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [30](宁波市停车场规划建设和管理条例.lean#L11) · [第 31 条 · 鼓励事项](条文补录1501.lean#L110) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 33 条 · 阶段义务](条文补录501.lean#L93) · [第 34 条 · 义务](行为规范001.lean#L394) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 36 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 37 条 · 条件义务](条文补录401.lean#L301) · [38](宁波市停车场规划建设和管理条例.lean#L27) · [第 39 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 40 条 · 限期指令核对](条文补录2601.lean#L54) · [第 41 条 · 限期指令核对](条文补录2601.lean#L68) · [第 42 条 · 罚款区间](条文补录001.lean#L657) · [第 43 条 · 罚款区间](数值规则.lean#L138) · [第 44 条 · 罚款区间](条文补录001.lean#L670) · [第 45 条 · 罚款区间](条文补录001.lean#L683) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 47 条 · 何时开始施行](条文补录14201.lean#L194) |
| [宁波市全民健身条例](原文/宁波市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L453) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 义务](行为规范001.lean#L401) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 义务](行为规范001.lean#L405) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 10 条 · 明确事项核对](条文补录3001.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L409) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 13 条 · 分句条件义务](条文补录601.lean#L235) · [第 14 条 · 阶段义务](条文补录501.lean#L106) · [第 15 条 · 办理程度核对](条文补录2501.lean#L65) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 18 条 · 分项义务](条文补录301.lean#L469) · [19](宁波市全民健身条例.lean#L11) · [第 20 条 · 数量下限](条文补录101.lean#L105) · [第 21 条 · 条件许可行为](条文补录901.lean#L155) · [第 22 条 · 鼓励事项](条文补录1501.lean#L124) · [第 23 条 · 义务](行为规范001.lean#L413) · [第 24 条 · 义务](行为规范001.lean#L417) · [第 25 条 · 义务](行为规范001.lean#L421) · [第 26 条 · 义务](行为规范001.lean#L425) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 28 条 · 并列三项任务](条文补录1101.lean#L195) · [第 29 条 · 禁止行为](条文补录001.lean#L696) · [第 30 条 · 义务](行为规范001.lean#L429) · [第 31 条 · 义务](行为规范001.lean#L433) · [第 32 条 · 并列四项任务](条文补录1101.lean#L208) · [第 33 条 · 制定文件](条文补录1601.lean#L181) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 35 条 · 义务](行为规范001.lean#L437) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 37 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 38 条 · 义务](行为规范001.lean#L441) · [第 39 条 · 义务](行为规范001.lean#L445) · [第 40 条 · 鼓励事项](条文补录1501.lean#L138) · [第 41 条 · 责任转致核对](条文补录3301.lean#L68) · [第 42 条 · 罚款区间](数值规则.lean#L151) · [第 43 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [44](宁波市全民健身条例.lean#L41) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 46 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 47 条 · 何时开始施行](条文补录001.lean#L713) |
| [宁波市全民阅读促进条例](原文/宁波市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L491) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 4 条 · 义务](行为规范001.lean#L452) · [第 5 条 · 明确事项核对](条文补录3001.lean#L38) · [第 6 条 · 义务](行为规范001.lean#L456) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 8 条 · 义务](行为规范001.lean#L460) · [第 9 条 · 义务](行为规范001.lean#L464) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 11 条 · 义务](行为规范001.lean#L468) · [第 12 条 · 义务](行为规范001.lean#L472) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 15 条 · 义务](行为规范001.lean#L476) · [第 16 条 · 两项禁止](条文补录601.lean#L248) · [第 17 条 · 义务](行为规范001.lean#L480) · [18](宁波市全民阅读促进条例.lean#L11) · [第 19 条 · 会同办理](条文补录1201.lean#L221) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 21 条 · 义务](行为规范001.lean#L484) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 23 条 · 义务](行为规范001.lean#L488) · [第 24 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 25 条 · 适用语境与选择办理](条文补录13801.lean#L79) · [第 26 条 · 主体许可行为](条文补录901.lean#L168) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 28 条 · 明示途径核对](条文补录2701.lean#L77) · [第 29 条 · 义务](行为规范001.lean#L492) · [第 30 条 · 义务](行为规范001.lean#L496) · [第 31 条 · 主体许可行为](条文补录901.lean#L181) · [第 32 条 · 义务](行为规范001.lean#L500) · [第 33 条 · 义务](行为规范001.lean#L504) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [35](宁波市全民阅读促进条例.lean#L29) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 38 条 · 何时开始施行](条文补录001.lean#L726) |
| [宁波市公共汽车客运条例](原文/宁波市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22) | 45 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 适应关系核对](条文补录2701.lean#L90) · [第 5 条 · 并列原则核对](条文补录1401.lean#L156) · [第 6 条 · 会同办理](条文补录1201.lean#L234) · [第 7 条 · 义务](行为规范001.lean#L511) · [第 8 条 · 禁止事项正反记录核对](条文补录9701.lean#L132) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 11 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 12 条 · 分句条件义务](条文补录601.lean#L261) · [第 13 条 · 阶段义务](条文补录501.lean#L119) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L130) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 16 条 · 日数余量](条文补录001.lean#L739) · [第 17 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L63) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 19 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [20](宁波市公共汽车客运条例.lean#L11) · [第 21 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 22 条 · 阶段义务](条文补录501.lean#L132) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L28) · [24](宁波市公共汽车客运条例.lean#L30) · [第 25 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 26 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 27 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 29 条 · 义务](行为规范001.lean#L515) · [第 30 条 · 期限余量](数值规则.lean#L166) · [第 31 条 · 义务](行为规范001.lean#L519) · [第 32 条 · 制定文件](条文补录1601.lean#L194) · [第 33 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 34 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 35 条 · 禁止](行为规范001.lean#L523) · [第 36 条 · 规定要求核对](条文补录1401.lean#L169) · [第 37 条 · 罚款区间](条文补录001.lean#L758) · [第 38 条 · 罚款区间](条文补录001.lean#L774) · [第 39 条 · 罚款区间](条文补录001.lean#L790) · [第 40 条 · 罚款区间](条文补录001.lean#L806) · [第 41 条 · 罚款区间](条文补录001.lean#L819) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 43 条 · 罚款区间](条文补录001.lean#L835) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 45 条 · 何时开始施行](条文补录14201.lean#L208) |
| [宁波市公安机关警务辅助人员管理规定](原文/宁波市公安机关警务辅助人员管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4) | 26 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L507) · [第 3 条 · 职责分工事项](条文补录801.lean#L131) · [第 4 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [5](宁波市公安机关警务辅助人员管理规定.lean#L65) · [第 6 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 7 条 · 禁止行为](条文补录001.lean#L848) · [第 8 条 · 并列义务](条文补录401.lean#L314) · [第 9 条 · 义务](行为规范001.lean#L530) · [第 10 条 · 年满周岁](条文补录101.lean#L122) · [11](宁波市公安机关警务辅助人员管理规定.lean#L11) · [第 12 条 · 任一情形](条文补录001.lean#L867) · [13](宁波市公安机关警务辅助人员管理规定.lean#L32) · [第 14 条 · 义务](行为规范001.lean#L534) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 16 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L80) · [第 17 条 · 任一情形](条文补录001.lean#L887) · [第 18 条 · 义务](行为规范001.lean#L538) · [第 19 条 · 义务](行为规范001.lean#L542) · [第 20 条 · 义务](行为规范001.lean#L546) · [第 21 条 · 并列义务](条文补录401.lean#L327) · [第 22 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L101) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 24 条 · 罚款区间](数值规则.lean#L180) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 26 条 · 何时开始施行](条文补录001.lean#L906) |
| [宁波市公筷使用规定](原文/宁波市公筷使用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f31c72731250) | 9 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L524) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L181) · [4](宁波市公筷使用规定.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L553) · [7](宁波市公筷使用规定.lean#L28) · [第 8 条 · 罚款区间](数值规则.lean#L193) · [第 9 条 · 何时开始施行](条文补录001.lean#L919) |
| [宁波市养犬管理条例](原文/宁波市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 公示公开要求](条文补录2401.lean#L24) · [第 5 条 · 义务](行为规范001.lean#L560) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 8 条 · 并列三项任务](条文补录1101.lean#L221) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 11 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 12 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 13 条 · 制度运行与推行核对](条文补录14810.lean#L11) · [第 14 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 15 条 · 数量上限](条文补录101.lean#L140) · [第 16 条 · 义务](行为规范001.lean#L564) · [第 17 条 · 会同办理](条文补录1201.lean#L247) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 19 条 · 期限余量](数值规则.lean#L206) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 21 条 · 禁令中的两个并列分支](条文补录11801.lean#L12) · [第 22 条 · 数量上限](条文补录101.lean#L153) · [第 23 条 · 完整前件与应办分支](条文补录14803.lean#L11) · [第 24 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [25](宁波市养犬管理条例.lean#L11) · [第 26 条 · 立即办理](条文补录1201.lean#L260) · [第 27 条 · 条件义务](条文补录401.lean#L340) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 29 条 · 义务](行为规范001.lean#L568) · [第 30 条 · 分项义务](条文补录301.lean#L541) · [第 31 条 · 分项义务](条文补录301.lean#L559) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 33 条 · 义务与禁止](条文补录601.lean#L274) · [第 34 条 · 义务](行为规范001.lean#L572) · [第 35 条 · 条件义务](条文补录401.lean#L353) · [36](宁波市养犬管理条例.lean#L36) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 38 条 · 义务](行为规范001.lean#L576) · [第 39 条 · 并列义务](条文补录401.lean#L366) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 41 条 · 并列义务](条文补录401.lean#L379) · [第 42 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 43 条 · 罚款区间](条文补录001.lean#L932) · [第 44 条 · 罚款区间](条文补录001.lean#L946) · [第 45 条 · 罚款区间](条文补录001.lean#L959) · [第 46 条 · 罚款区间](条文补录001.lean#L972) · [第 47 条 · 罚款区间](条文补录001.lean#L985) · [第 48 条 · 罚款区间](条文补录001.lean#L1003) · [第 49 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 50 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 52 条 · 释义及其明列示例核对](条文补录9201.lean#L71) · [第 53 条 · 何时开始施行](条文补录14201.lean#L222) |
| [宁波市再生资源回收利用管理条例](原文/宁波市再生资源回收利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L577) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 5 条 · 义务](行为规范001.lean#L583) · [6](宁波市再生资源回收利用管理条例.lean#L63) · [第 7 条 · 义务](行为规范001.lean#L587) · [第 8 条 · 义务](行为规范001.lean#L591) · [第 9 条 · 并列行为核对](条文补录2301.lean#L68) · [第 10 条 · 阶段义务](条文补录501.lean#L145) · [第 11 条 · 义务](行为规范001.lean#L595) · [第 12 条 · 义务](行为规范001.lean#L599) · [第 13 条 · 规定要求核对](条文补录1401.lean#L182) · [第 14 条 · 阶段义务](条文补录501.lean#L158) · [第 15 条 · 日数余量](条文补录001.lean#L1017) · [第 16 条 · 分项义务](条文补录301.lean#L593) · [第 17 条 · 分项义务](条文补录301.lean#L613) · [第 18 条 · 明示途径核对](条文补录2701.lean#L103) · [19](宁波市再生资源回收利用管理条例.lean#L11) · [第 20 条 · 鼓励事项](条文补录1501.lean#L166) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L273) · [第 22 条 · 义务](行为规范001.lean#L603) · [第 23 条 · 义务](行为规范001.lean#L607) · [第 24 条 · 义务](行为规范001.lean#L611) · [第 25 条 · 义务](行为规范001.lean#L615) · [第 26 条 · 义务](行为规范001.lean#L619) · [第 27 条 · 义务](行为规范001.lean#L623) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 29 条 · 义务](行为规范001.lean#L627) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 31 条 · 义务](行为规范001.lean#L631) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 33 条 · 责任转致核对](条文补录3301.lean#L82) · [第 34 条 · 同版引条前件](条文补录10201.lean#L12) · [第 35 条 · 罚款区间](数值规则.lean#L222) · [36](宁波市再生资源回收利用管理条例.lean#L35) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 38 条 · 何时开始施行](条文补录001.lean#L1030) |
| [宁波市农业机械管理条例](原文/宁波市农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L633) · [第 3 条 · 义务](行为规范001.lean#L638) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 5 条 · 义务](行为规范001.lean#L642) · [第 6 条 · 义务](行为规范001.lean#L646) · [第 7 条 · 义务](行为规范001.lean#L650) · [第 8 条 · 普遍禁止](条文补录701.lean#L27) · [9](宁波市农业机械管理条例.lean#L11) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L142) · [第 11 条 · 义务](行为规范001.lean#L654) · [第 12 条 · 义务](行为规范001.lean#L658) · [第 13 条 · 义务](行为规范001.lean#L662) · [第 14 条 · 义务](行为规范001.lean#L666) · [第 15 条 · 义务](行为规范001.lean#L670) · [第 16 条 · 义务](行为规范001.lean#L674) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L220) · [第 20 条 · 义务](行为规范001.lean#L678) · [第 21 条 · 条件义务](条文补录401.lean#L392) · [第 22 条 · 期限余量](数值规则.lean#L237) · [第 23 条 · 分句条件禁止](条文补录601.lean#L313) · [24](宁波市农业机械管理条例.lean#L27) · [第 25 条 · 工作日数余量](条文补录001.lean#L1043) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 27 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 29 条 · 罚款区间](条文补录001.lean#L1057) · [第 30 条 · 罚款区间](条文补录001.lean#L1070) · [第 31 条 · 罚款区间](条文补录001.lean#L1083) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 33 条 · 何时开始施行](条文补录14201.lean#L236) |
| [宁波市农村绿化条例](原文/宁波市农村绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16) | 38 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [2](宁波市农村绿化条例.lean#L11) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 职责分工事项](条文补录801.lean#L161) · [第 5 条 · 义务](行为规范001.lean#L685) · [第 6 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 7 条 · 分句条件义务](条文补录601.lean#L326) · [第 8 条 · 数量上限](条文补录101.lean#L169) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 10 条 · 并列行为核对](条文补录2301.lean#L82) · [第 11 条 · 并列行为核对](条文补录2301.lean#L96) · [第 12 条 · 办理管理主体](条文补录2201.lean#L129) · [第 13 条 · 义务](行为规范001.lean#L689) · [第 14 条 · 义务](行为规范001.lean#L693) · [第 15 条 · 禁止](行为规范001.lean#L697) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 17 条 · 各级职责](条文补录701.lean#L40) · [第 18 条 · 并列行为核对](条文补录2301.lean#L110) · [第 19 条 · 加强工作](条文补录1701.lean#L77) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 21 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L701) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 27 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 28 条 · 罚款上限](条文补录101.lean#L189) · [第 29 条 · 倍数罚款](条文补录101.lean#L200) · [30](宁波市农村绿化条例.lean#L31) · [第 31 条 · 罚款区间](数值规则.lean#L255) · [第 32 条 · 倍数罚款](条文补录101.lean#L214) · [第 33 条 · 倍数罚款](条文补录101.lean#L228) · [第 34 条 · 倍数罚款](条文补录101.lean#L242) · [第 35 条 · 罚款区间](条文补录001.lean#L1096) · [第 36 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [第 37 条 · 列举行为行政处分核对](条文补录3401.lean#L40) · [第 38 条 · 何时开始施行](条文补录14201.lean#L250) |
| [宁波市出租房安全管理条例](原文/宁波市出租房安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff) | 47 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L650) · [第 3 条 · 多项原则分项复核](条文补录14203.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 8 条 · 并列两项任务](条文补录1101.lean#L234) · [第 9 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 10 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 11 条 · 义务与禁止](条文补录601.lean#L339) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 13 条 · 分项义务](条文补录301.lean#L667) · [第 14 条 · 阶段义务](条文补录501.lean#L171) · [第 15 条 · 首项核对办理要求](条文补录17501.lean#L96) · [第 16 条 · 条件义务](条文补录401.lean#L405) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 18 条 · 义务](行为规范001.lean#L708) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 20 条 · 条件禁止](条文补录401.lean#L418) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L352) · [24](宁波市出租房安全管理条例.lean#L11) · [第 25 条 · 法律法规转致](条文补录1001.lean#L182) · [第 26 条 · 并列行为核对](条文补录2301.lean#L124) · [第 27 条 · 鼓励事项](条文补录1501.lean#L180) · [第 28 条 · 推进职责核对](条文补录2801.lean#L52) · [第 29 条 · 分句条件义务](条文补录601.lean#L365) · [第 30 条 · 并列义务](条文补录401.lean#L431) · [第 31 条 · 义务](行为规范001.lean#L712) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [33](宁波市出租房安全管理条例.lean#L29) · [第 34 条 · 工作日数余量](条文补录001.lean#L1109) · [第 35 条 · 条件义务](条文补录401.lean#L444) · [第 36 条 · 义务](行为规范001.lean#L716) · [第 37 条 · 分句条件义务](条文补录601.lean#L378) · [第 38 条 · 工作日数余量](条文补录001.lean#L1124) · [第 39 条 · 及时办理](条文补录1201.lean#L286) · [第 40 条 · 责任转致核对](条文补录3301.lean#L96) · [第 41 条 · 罚款区间](条文补录001.lean#L1138) · [第 42 条 · 罚款上限](条文补录101.lean#L256) · [第 43 条 · 罚款区间](数值规则.lean#L268) · [第 44 条 · 任一情形](条文补录001.lean#L1151) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 46 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 47 条 · 何时开始施行](条文补录001.lean#L1172) |
| [宁波市出租汽车客运管理条例](原文/宁波市出租汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 直接负责事项](条文补录801.lean#L191) · [第 4 条 · 并列原则核对](条文补录1401.lean#L195) · [第 5 条 · 义务](行为规范001.lean#L723) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 8 条 · 义务](行为规范001.lean#L727) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 10 条 · 分项义务](条文补录301.lean#L688) · [11](宁波市出租汽车客运管理条例.lean#L11) · [12](宁波市出租汽车客运管理条例.lean#L36) · [第 13 条 · 条件义务](条文补录401.lean#L457) · [第 14 条 · 列举情形之一](条文补录301.lean#L707) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 16 条 · 制度运行与推行核对](条文补录14810.lean#L26) · [第 17 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 18 条 · 禁止行为](条文补录001.lean#L1185) · [第 19 条 · 义务](行为规范001.lean#L731) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 21 条 · 数量上限](条文补录101.lean#L267) · [第 22 条 · 分项义务](条文补录301.lean#L728) · [第 23 条 · 任一情形](条文补录001.lean#L1202) · [第 24 条 · 分项义务](条文补录301.lean#L756) · [第 25 条 · 及时办理](条文补录1201.lean#L299) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 27 条 · 任一情形](条文补录001.lean#L1219) · [第 28 条 · 阶段义务](条文补录501.lean#L184) · [第 29 条 · 分句条件义务](条文补录601.lean#L391) · [第 30 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 31 条 · 义务](行为规范001.lean#L735) · [第 32 条 · 明示途径核对](条文补录2701.lean#L155) · [第 33 条 · 义务](行为规范001.lean#L739) · [第 34 条 · 期限余量](数值规则.lean#L281) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 36 条 · 任一情形](条文补录001.lean#L1236) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 38 条 · 任一情形](条文补录001.lean#L1254) · [第 39 条 · 任一情形](条文补录001.lean#L1271) · [第 40 条 · 罚款区间](条文补录001.lean#L1286) · [第 41 条 · 任一情形](条文补录001.lean#L1302) · [第 42 条 · 罚款区间](条文补录001.lean#L1320) · [第 43 条 · 罚款区间](条文补录001.lean#L1333) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 46 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 47 条 · 何时开始施行](条文补录14201.lean#L267) |
| [宁波市制定地方性法规条例](原文/宁波市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 5 条 · 义务](行为规范001.lean#L746) · [第 6 条 · 及时办理](条文补录1201.lean#L312) · [第 7 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 8 条 · 条件义务](条文补录401.lean#L470) · [第 9 条 · 条件义务](条文补录401.lean#L483) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L168) · [第 11 条 · 条件义务](条文补录401.lean#L496) · [第 12 条 · 阶段禁止](条文补录501.lean#L197) · [第 13 条 · 行动时效性核对](条文补录2501.lean#L78) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 15 条 · 并列行为核对](条文补录2301.lean#L138) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 17 条 · 条件义务](条文补录401.lean#L509) · [第 18 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 派员职责核对](条文补录2801.lean#L78) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 23 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L152) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 27 条 · 过半数](条文补录101.lean#L279) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 29 条 · 层级履行核对](条文补录4701.lean#L13) · [第 30 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 31 条 · 条件许可行为](条文补录901.lean#L194) · [第 32 条 · 条件义务](条文补录401.lean#L522) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 34 条 · 义务分支的明文例外](条文补录11501.lean#L30) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L26) · [36](宁波市制定地方性法规条例.lean#L11) · [第 37 条 · 可选议事与提交程序](条文补录3101.lean#L180) · [第 38 条 · 派员职责核对](条文补录2801.lean#L91) · [第 39 条 · 邀请职责核对](条文补录2801.lean#L104) · [第 40 条 · 数量下限](条文补录101.lean#L292) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 42 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L96) · [第 44 条 · 条件义务](条文补录401.lean#L535) · [第 45 条 · 过半数](条文补录101.lean#L305) · [第 46 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [47](宁波市制定地方性法规条例.lean#L28) · [第 48 条 · 可选办理方式](条文补录3101.lean#L194) · [第 49 条 · 条件许可行为](条文补录901.lean#L207) · [第 50 条 · 阶段义务](条文补录501.lean#L210) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 52 条 · 期限余量](数值规则.lean#L296) · [第 53 条 · 清单义务适用](条文补录2001.lean#L55) · [第 54 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 55 条 · 条件义务](条文补录401.lean#L548) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 57 条 · 主体许可行为](条文补录901.lean#L220) · [第 58 条 · 条件授权分支核对](条文补录3701.lean#L110) · [第 59 条 · 义务](行为规范001.lean#L750) · [第 60 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 61 条 · 过半数](条文补录101.lean#L321) · [第 62 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 63 条 · 及时办理](条文补录1201.lean#L325) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 65 条 · 何时开始施行](条文补录14201.lean#L281) |
| [宁波市医疗纠纷预防与处置条例](原文/宁波市医疗纠纷预防与处置条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e) | 45 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L778) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 4 条 · 义务](行为规范001.lean#L757) · [第 5 条 · 配合职责核对](条文补录2801.lean#L117) · [第 6 条 · 办理管理主体](条文补录2201.lean#L142) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L338) · [第 8 条 · 明示主体的整句选择办理](条文补录14901.lean#L62) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 10 条 · 义务](行为规范001.lean#L761) · [第 11 条 · 义务](行为规范001.lean#L765) · [第 12 条 · 义务](行为规范001.lean#L769) · [第 13 条 · 义务](行为规范001.lean#L773) · [第 14 条 · 义务](行为规范001.lean#L777) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 16 条 · 义务](行为规范001.lean#L781) · [第 17 条 · 分句条件义务](条文补录601.lean#L417) · [第 18 条 · 义务](行为规范001.lean#L785) · [第 19 条 · 分句条件义务](条文补录601.lean#L430) · [第 20 条 · 数量上限](条文补录101.lean#L338) · [21](宁波市医疗纠纷预防与处置条例.lean#L87) · [第 22 条 · 任一情形](条文补录001.lean#L1346) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 25 条 · 数量上限](条文补录101.lean#L355) · [第 26 条 · 条件义务](条文补录401.lean#L561) · [第 27 条 · 工作日数余量](条文补录001.lean#L1363) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 30 条 · 工作日数余量](条文补录001.lean#L1378) · [31](宁波市医疗纠纷预防与处置条例.lean#L11) · [32](宁波市医疗纠纷预防与处置条例.lean#L48) · [第 33 条 · 条件义务](条文补录401.lean#L574) · [第 34 条 · 期限余量](数值规则.lean#L309) · [第 35 条 · 条件义务](条文补录401.lean#L587) · [第 36 条 · 分句条件义务](条文补录601.lean#L443) · [第 37 条 · 条件许可行为](条文补录901.lean#L233) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 39 条 · 条件或办理时点对应的完整前件与禁止分支](条文补录17401.lean#L11) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 45 条 · 何时开始施行](条文补录14401.lean#L14) |
| [宁波市历史文化名城名镇名村保护条例](原文/宁波市历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df) | 62 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 主体许可行为](条文补录901.lean#L246) · [第 6 条 · 依规办理核对](条文补录3801.lean#L40) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 8 条 · 并列四项任务](条文补录1101.lean#L247) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 10 条 · 并列三项任务](条文补录1101.lean#L260) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 13 条 · 周期办理](条文补录1201.lean#L351) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 16 条 · 条件义务](条文补录401.lean#L600) · [第 17 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 18 条 · 规划方案核对](条文补录1401.lean#L208) · [第 19 条 · 并列行为核对](条文补录2301.lean#L152) · [第 20 条 · 职责分工事项](条文补录801.lean#L206) · [第 21 条 · 会同分工核对](条文补录4401.lean#L12) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 23 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 24 条 · 清单义务适用](条文补录2001.lean#L69) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 28 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 30 条 · 编制文件](条文补录1601.lean#L246) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 33 条 · 列举条件择一核对](条文补录4201.lean#L137) · [34](宁波市历史文化名城名镇名村保护条例.lean#L11) · [第 35 条 · 层级履行核对](条文补录4701.lean#L28) · [第 36 条 · 阶段义务](条文补录501.lean#L223) · [第 37 条 · 期限余量](数值规则.lean#L322) · [第 38 条 · 普遍禁止](条文补录701.lean#L53) · [第 39 条 · 清单职责适用](条文补录2001.lean#L83) · [第 40 条 · 按引导语核对前两项义务](条文补录16301.lean#L215) · [第 41 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L232) · [第 42 条 · 规划方案核对](条文补录1401.lean#L221) · [第 43 条 · 阶段义务](条文补录501.lean#L236) · [第 44 条 · 可选行为记录](条文补录9901.lean#L12) · [第 45 条 · 并列义务](条文补录401.lean#L613) · [第 46 条 · 会同办理](条文补录1201.lean#L364) · [第 47 条 · 分项义务](条文补录301.lean#L794) · [第 48 条 · 可选行为及其限定核对](条文补录7601.lean#L156) · [第 49 条 · 条件义务](条文补录401.lean#L626) · [第 50 条 · 会同办理](条文补录1201.lean#L377) · [第 51 条 · 条件义务](条文补录401.lean#L639) · [第 52 条 · 条件义务](条文补录401.lean#L652) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [54](宁波市历史文化名城名镇名村保护条例.lean#L28) · [第 55 条 · 原则适用核对](条文补录3801.lean#L54) · [第 56 条 · 责任转致核对](条文补录3301.lean#L124) · [第 57 条 · 罚款区间](条文补录001.lean#L1393) · [第 58 条 · 罚款区间](条文补录001.lean#L1406) · [第 59 条 · 罚款区间](条文补录001.lean#L1420) · [第 60 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 61 条 · 按参照援引核对办理](条文补录9401.lean#L69) · [第 62 条 · 何时开始施行](条文补录001.lean#L1433) |
| [宁波市古树名木保护规定](原文/宁波市古树名木保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L814) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 职责分工事项](条文补录801.lean#L221) · [第 6 条 · 义务](行为规范001.lean#L792) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 8 条 · 义务](行为规范001.lean#L796) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 10 条 · 义务](行为规范001.lean#L800) · [第 11 条 · 制定编制主体](条文补录2201.lean#L155) · [第 12 条 · 义务](行为规范001.lean#L804) · [第 13 条 · 义务](行为规范001.lean#L808) · [第 14 条 · 禁止行为](条文补录001.lean#L1446) · [第 15 条 · 办理管理主体](条文补录2201.lean#L168) · [第 16 条 · 列举情形之一](条文补录301.lean#L832) · [第 17 条 · 义务](行为规范001.lean#L812) · [第 18 条 · 决定审批主体](条文补录2201.lean#L181) · [第 19 条 · 义务](行为规范001.lean#L816) · [第 20 条 · 工作日数余量](条文补录001.lean#L1464) · [第 21 条 · 并列行为核对](条文补录2301.lean#L166) · [第 22 条 · 及时办理](条文补录1201.lean#L390) · [第 23 条 · 政策表述与方式](条文补录1901.lean#L209) · [24](宁波市古树名木保护规定.lean#L11) · [第 25 条 · 责任转致核对](条文补录3301.lean#L138) · [第 26 条 · 罚款区间](数值规则.lean#L336) · [27](宁波市古树名木保护规定.lean#L27) · [第 28 条 · 何时开始施行](条文补录001.lean#L1478) |
| [宁波市台湾同胞投资保障条例](原文/宁波市台湾同胞投资保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14806.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14808.lean#L12) · [第 3 条 · 适用语境与履行义务](条文补录14821.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L823) · [第 5 条 · 同句分段核对可选行为与义务](条文补录14814.lean#L12) · [第 6 条 · 同句分段核对可选行为与可选行为](条文补录14814.lean#L30) · [第 7 条 · 主语或事项与履行记录](条文补录14805.lean#L12) · [第 8 条 · 可选行为记录](条文补录9901.lean#L31) · [第 9 条 · 适用语境与选择办理](条文补录14821.lean#L28) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 11 条 · 办理管理主体](条文补录2201.lean#L194) · [第 12 条 · 可选行为记录](条文补录14812.lean#L12) · [第 13 条 · 主体许可行为](条文补录901.lean#L259) · [第 14 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 15 条 · 可选行为中的两个分支](条文补录14813.lean#L12) · [第 16 条 · 适用语境与禁止行为](条文补录14821.lean#L45) · [第 17 条 · 可选行为记录](条文补录14812.lean#L31) · [18](宁波市台湾同胞投资保障条例.lean#L11) · [19](宁波市台湾同胞投资保障条例.lean#L27) · [第 20 条 · 受保护事项及适用前提](条文补录23201.lean#L8) · [第 21 条 · 适用语境与选择办理](条文补录14821.lean#L62) · [22](宁波市台湾同胞投资保障条例.lean#L54) · [23](宁波市台湾同胞投资保障条例.lean#L67) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L191) · [第 26 条 · 条件授权分支核对](条文补录3701.lean#L124) · [第 27 条 · 期限余量](数值规则.lean#L355) · [第 28 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 30 条 · 何时开始施行](条文补录14201.lean#L295) |
| [宁波市国土空间规划条例](原文/宁波市国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L853) · [第 3 条 · 主体许可行为](条文补录901.lean#L272) · [第 4 条 · 职责分工事项](条文补录801.lean#L236) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 6 条 · 普遍义务](条文补录701.lean#L66) · [第 7 条 · 主体权利行使](条文补录901.lean#L285) · [第 8 条 · 主体权利行使](条文补录901.lean#L298) · [第 9 条 · 义务](行为规范001.lean#L830) · [第 10 条 · 规定要求核对](条文补录1401.lean#L234) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L259) · [第 12 条 · 阶段义务](条文补录501.lean#L249) · [第 13 条 · 阶段义务](条文补录501.lean#L262) · [第 14 条 · 分项义务](条文补录301.lean#L870) · [第 15 条 · 规划方案核对](条文补录1401.lean#L247) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 17 条 · 另有规定转致核对](条文补录3301.lean#L152) · [第 18 条 · 并列三项任务](条文补录1101.lean#L273) · [第 19 条 · 数量下限](条文补录101.lean#L368) · [20](宁波市国土空间规划条例.lean#L11) · [第 21 条 · 任一情形](条文补录001.lean#L1491) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 23 条 · 明确事项核对](条文补录3001.lean#L51) · [第 24 条 · 鼓励事项](条文补录1501.lean#L194) · [第 25 条 · 前件合读与禁止行为](条文补录15301.lean#L209) · [26](宁波市国土空间规划条例.lean#L26) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 28 条 · 转引依据与办理记录](条文补录15001.lean#L10) · [第 29 条 · 义务](行为规范001.lean#L834) · [第 30 条 · 义务](行为规范001.lean#L838) · [第 31 条 · 义务](行为规范001.lean#L842) · [第 32 条 · 义务](行为规范001.lean#L846) · [第 33 条 · 及时办理](条文补录1201.lean#L416) · [第 34 条 · 各级职责](条文补录701.lean#L79) · [第 35 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 36 条 · 义务](行为规范001.lean#L850) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 39 条 · 会同办理事项与权限核对](条文补录9801.lean#L48) · [第 40 条 · 列举情形之一](条文补录301.lean#L891) · [第 41 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 42 条 · 数量上限](条文补录101.lean#L381) · [第 43 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 44 条 · 工作日数余量](条文补录001.lean#L1508) · [第 45 条 · 按项核对列明范围](条文补录9301.lean#L199) · [第 46 条 · 条件义务](条文补录401.lean#L665) · [第 47 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 49 条 · 数量上限](条文补录101.lean#L394) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 51 条 · 条件义务](条文补录401.lean#L678) · [第 52 条 · 加强工作](条文补录1701.lean#L129) · [第 53 条 · 阶段义务](条文补录501.lean#L275) · [第 54 条 · 义务](行为规范001.lean#L854) · [第 55 条 · 条件义务](条文补录401.lean#L691) · [第 56 条 · 义务](行为规范001.lean#L858) · [第 57 条 · 义务](行为规范001.lean#L862) · [第 58 条 · 义务](行为规范001.lean#L866) · [第 59 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 60 条 · 及时办理](条文补录1201.lean#L429) · [第 61 条 · 义务](行为规范001.lean#L870) · [第 62 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 63 条 · 有外部责任规定时转引](条文补录10501.lean#L126) · [第 64 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 66 条 · 罚款区间](条文补录001.lean#L1522) · [第 67 条 · 条件许可行为](条文补录901.lean#L311) · [第 68 条 · 罚款区间](条文补录001.lean#L1535) · [第 69 条 · 罚款区间](数值规则.lean#L374) · [第 70 条 · 任一情形](条文补录001.lean#L1548) · [第 71 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 72 条 · 何时开始施行](条文补录14201.lean#L312) |
| [宁波市地名管理条例](原文/宁波市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L166) · [第 3 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 5 条 · 加强工作](条文补录1701.lean#L142) · [第 6 条 · 直接负责事项](条文补录801.lean#L251) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 8 条 · 义务](行为规范001.lean#L877) · [第 9 条 · 分项义务](条文补录301.lean#L911) · [第 10 条 · 分项义务](条文补录301.lean#L930) · [第 11 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 12 条 · 主体许可行为](条文补录901.lean#L324) · [第 13 条 · 义务](行为规范001.lean#L881) · [14](宁波市地名管理条例.lean#L11) · [第 15 条 · 工作日数余量](条文补录001.lean#L1567) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 17 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [18](宁波市地名管理条例.lean#L55) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 21 条 · 日数余量](条文补录001.lean#L1583) · [第 22 条 · 期限余量](数值规则.lean#L387) · [第 23 条 · 分项义务](条文补录301.lean#L950) · [第 24 条 · 任一情形](条文补录001.lean#L1601) · [第 25 条 · 分项禁止](条文补录301.lean#L969) · [26](宁波市地名管理条例.lean#L27) · [第 27 条 · 义务](行为规范001.lean#L885) · [第 28 条 · 条件义务](条文补录401.lean#L704) · [第 29 条 · 会同办理](条文补录1201.lean#L442) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 31 条 · 义务](行为规范001.lean#L889) · [第 32 条 · 并列两项任务](条文补录1101.lean#L286) · [第 33 条 · 工作日数余量](条文补录001.lean#L1620) · [第 34 条 · 义务](行为规范001.lean#L893) · [第 35 条 · 义务](行为规范001.lean#L897) · [第 36 条 · 义务](行为规范001.lean#L901) · [第 37 条 · 义务](行为规范001.lean#L905) · [38](宁波市地名管理条例.lean#L70) · [第 39 条 · 义务](行为规范001.lean#L909) · [第 40 条 · 向字限定与同案行为核对](条文补录8101.lean#L56) · [第 41 条 · 责任转致核对](条文补录3301.lean#L180) · [第 42 条 · 罚款区间](条文补录001.lean#L1635) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 44 条 · 何时开始施行](条文补录14201.lean#L326) |
| [宁波市地理信息资源管理条例](原文/宁波市地理信息资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L990) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L86) · [第 4 条 · 并列原则核对](条文补录1401.lean#L260) · [第 5 条 · 义务](行为规范001.lean#L916) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 7 条 · 组织实施事项](条文补录1701.lean#L155) · [8](宁波市地理信息资源管理条例.lean#L11) · [第 9 条 · 规定要求核对](条文补录1401.lean#L273) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L455) · [第 11 条 · 期限余量](数值规则.lean#L403) · [第 12 条 · 并列原则核对](条文补录1401.lean#L286) · [第 13 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 14 条 · 义务](行为规范001.lean#L920) · [第 15 条 · 义务](行为规范001.lean#L924) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 17 条 · 义务](行为规范001.lean#L928) · [第 18 条 · 义务](行为规范001.lean#L932) · [第 19 条 · 义务](行为规范001.lean#L936) · [第 20 条 · 义务](行为规范001.lean#L940) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [22](宁波市地理信息资源管理条例.lean#L29) · [第 23 条 · 并列三项任务](条文补录1101.lean#L299) · [第 24 条 · 义务](行为规范001.lean#L944) · [第 25 条 · 义务](行为规范001.lean#L948) · [第 26 条 · 义务](行为规范001.lean#L952) · [第 27 条 · 对应履行行为与禁止行为](条文补录9501.lean#L75) · [第 28 条 · 及时办理](条文补录1201.lean#L468) · [第 29 条 · 有外部责任规定时转引](条文补录10501.lean#L145) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 31 条 · 何时开始施行](条文补录001.lean#L1648) |
| [宁波市城乡网格化服务管理条例](原文/宁波市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L1006) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [4](宁波市城乡网格化服务管理条例.lean#L11) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 6 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 8 条 · 制定编制主体](条文补录2201.lean#L207) · [9](宁波市城乡网格化服务管理条例.lean#L56) · [第 10 条 · 列举前两项归类核对](条文补录14202.lean#L28) · [第 11 条 · 并列公开核对](条文补录2301.lean#L180) · [12](宁波市城乡网格化服务管理条例.lean#L29) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L250) · [第 14 条 · 明示途径核对](条文补录2701.lean#L233) · [第 15 条 · 分项禁止](条文补录301.lean#L1024) · [第 16 条 · 义务与禁止](条文补录601.lean#L495) · [第 17 条 · 会同办理](条文补录1201.lean#L481) · [第 18 条 · 普遍禁止](条文补录701.lean#L92) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 22 条 · 义务](行为规范001.lean#L959) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 25 条 · 责任转致核对](条文补录3301.lean#L194) · [第 26 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 28 条 · 任一情形](条文补录001.lean#L1661) · [第 29 条 · 何时开始施行](条文补录001.lean#L1677) |
| [宁波市城市房屋使用安全管理条例](原文/宁波市城市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 单独分句中的选择办理](条文补录16401.lean#L83) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 义务](行为规范001.lean#L966) · [第 5 条 · 职责分工事项](条文补录801.lean#L266) · [第 6 条 · 义务](行为规范001.lean#L970) · [第 7 条 · 鼓励事项](条文补录1501.lean#L236) · [第 8 条 · 义务](行为规范001.lean#L974) · [第 9 条 · 义务](行为规范001.lean#L978) · [第 10 条 · 工作日数余量](条文补录001.lean#L1690) · [第 11 条 · 分句条件义务](条文补录601.lean#L508) · [第 12 条 · 任一情形](条文补录001.lean#L1705) · [第 13 条 · 办理程度核对](条文补录14818.lean#L13) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 15 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 16 条 · 分句条件义务](条文补录601.lean#L521) · [第 17 条 · 免费办理](条文补录1201.lean#L494) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 19 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 22 条 · 鼓励事项](条文补录1501.lean#L250) · [第 23 条 · 分项禁止](条文补录301.lean#L1046) · [24](宁波市城市房屋使用安全管理条例.lean#L11) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 26 条 · 禁止事项正反记录核对](条文补录9701.lean#L212) · [第 27 条 · 义务](行为规范001.lean#L982) · [第 28 条 · 条件义务](条文补录401.lean#L717) · [29](宁波市城市房屋使用安全管理条例.lean#L77) · [第 30 条 · 列举情形之一](条文补录301.lean#L1068) · [第 31 条 · 当时履责分支核对](条文补录3701.lean#L152) · [第 32 条 · 列举情形之一](条文补录301.lean#L1090) · [第 33 条 · 及时办理](条文补录1201.lean#L507) · [第 34 条 · 工作日数余量](条文补录001.lean#L1723) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 36 条 · 条件义务](条文补录401.lean#L730) · [第 37 条 · 工作日数余量](条文补录001.lean#L1738) · [第 38 条 · 分句条件义务](条文补录601.lean#L534) · [39](宁波市城市房屋使用安全管理条例.lean#L39) · [第 40 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 41 条 · 标准规范核对](条文补录1401.lean#L299) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L180) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 44 条 · 阶段禁止](条文补录501.lean#L288) · [第 45 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 46 条 · 义务](行为规范001.lean#L986) · [第 47 条 · 立即办理](条文补录1201.lean#L520) · [第 48 条 · 条件义务](条文补录401.lean#L743) · [第 49 条 · 有外部责任规定时转引](条文补录10501.lean#L164) · [第 50 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L173) · [第 51 条 · 罚款区间](条文补录001.lean#L1752) · [第 52 条 · 罚款区间](条文补录001.lean#L1768) · [第 53 条 · 罚款区间](数值规则.lean#L419) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 55 条 · 罚款区间](条文补录001.lean#L1782) · [第 56 条 · 罚款区间](条文补录001.lean#L1795) · [第 57 条 · 罚款区间](条文补录001.lean#L1808) · [第 58 条 · 罚款区间](条文补录001.lean#L1821) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 60 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 62 条 · 何时开始施行](条文补录14201.lean#L340) |
| [宁波市城市排水和再生水利用条例](原文/宁波市城市排水和再生水利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 4 条 · 义务](行为规范001.lean#L993) · [第 5 条 · 职责分工事项](条文补录801.lean#L281) · [第 6 条 · 义务](行为规范001.lean#L997) · [第 7 条 · 阶段义务](条文补录501.lean#L301) · [第 8 条 · 义务](行为规范001.lean#L1001) · [第 9 条 · 阶段义务](条文补录501.lean#L314) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 11 条 · 义务](行为规范001.lean#L1005) · [第 12 条 · 并列行为核对](条文补录2301.lean#L194) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L101) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 16 条 · 义务](行为规范001.lean#L1009) · [第 17 条 · 提前量](条文补录101.lean#L408) · [第 18 条 · 义务](行为规范001.lean#L1013) · [第 19 条 · 义务](行为规范001.lean#L1017) · [第 20 条 · 义务](行为规范001.lean#L1021) · [第 21 条 · 义务](行为规范001.lean#L1025) · [第 22 条 · 列举情形之一](条文补录301.lean#L1109) · [第 23 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L273) · [25](宁波市城市排水和再生水利用条例.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L1029) · [27](宁波市城市排水和再生水利用条例.lean#L37) · [第 28 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 29 条 · 分项义务](条文补录301.lean#L1129) · [第 30 条 · 阶段义务](条文补录501.lean#L327) · [第 31 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 32 条 · 义务](行为规范001.lean#L1033) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 34 条 · 许可条件与方式](条文补录2101.lean#L298) · [第 35 条 · 义务](行为规范001.lean#L1037) · [第 36 条 · 义务](行为规范001.lean#L1041) · [第 37 条 · 制定编制主体](条文补录2201.lean#L220) · [第 38 条 · 义务](行为规范001.lean#L1045) · [第 39 条 · 会同办理](条文补录1201.lean#L533) · [第 40 条 · 及时办理](条文补录1201.lean#L546) · [第 41 条 · 义务](行为规范001.lean#L1049) · [第 42 条 · 义务](行为规范001.lean#L1053) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L183) · [第 44 条 · 罚款区间](条文补录001.lean#L1835) · [第 45 条 · 罚款区间](条文补录001.lean#L1848) · [第 46 条 · 罚款区间](数值规则.lean#L432) · [第 47 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 48 条 · 分项释义同一对象核对](条文补录9201.lean#L101) · [第 49 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 50 条 · 何时开始施行](条文补录001.lean#L1861) |
| [宁波市城市更新条例](原文/宁波市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L1151) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 7 条 · 同一主体整组行为的行使权利](条文补录17001.lean#L45) · [第 8 条 · 并列两项任务](条文补录1101.lean#L312) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 10 条 · 义务](行为规范001.lean#L1060) · [第 11 条 · 义务](行为规范001.lean#L1064) · [第 12 条 · 条件义务](条文补录401.lean#L756) · [第 13 条 · 义务](行为规范001.lean#L1068) · [第 14 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 15 条 · 义务](行为规范001.lean#L1072) · [第 16 条 · 阶段义务](条文补录501.lean#L340) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 18 条 · 数量下限](条文补录101.lean#L420) · [第 19 条 · 条件义务](条文补录401.lean#L769) · [第 20 条 · 分句条件义务](条文补录601.lean#L547) · [第 21 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L131) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L181) · [25](宁波市城市更新条例.lean#L11) · [第 26 条 · 并列行为核对](条文补录2301.lean#L208) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 28 条 · 禁止分支的明文例外](条文补录11501.lean#L48) · [第 29 条 · 并列两项任务](条文补录1101.lean#L325) · [第 30 条 · 制定编制主体](条文补录2201.lean#L233) · [第 31 条 · 鼓励事项](条文补录1501.lean#L264) · [第 32 条 · 可选申请及提议](条文补录3101.lean#L208) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [34](宁波市城市更新条例.lean#L29) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 36 条 · 义务](行为规范001.lean#L1076) · [第 37 条 · 可选办理方式](条文补录3101.lean#L222) · [第 38 条 · 阶段义务](条文补录501.lean#L353) · [第 39 条 · 义务](行为规范001.lean#L1080) · [第 40 条 · 并列两项任务](条文补录1101.lean#L338) · [第 41 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 43 条 · 可选办理依据核对](条文补录6301.lean#L26) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 45 条 · 可选行为记录](条文补录9901.lean#L50) · [第 46 条 · 条件义务](条文补录401.lean#L782) · [第 47 条 · 义务](行为规范001.lean#L1084) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 50 条 · 可选手段及所属事项核对](条文补录9001.lean#L26) · [第 51 条 · 义务](行为规范001.lean#L1088) · [第 52 条 · 并列行为核对](条文补录2301.lean#L222) · [第 53 条 · 义务](行为规范001.lean#L1092) · [第 54 条 · 法律法规转致](条文补录1001.lean#L260) · [55](施行日期.lean#L1) |
| [宁波市城市绿化条例](原文/宁波市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 5 条 · 主体许可行为](条文补录901.lean#L337) · [第 6 条 · 日数余量](条文补录001.lean#L1874) · [第 7 条 · 比例下限](条文补录101.lean#L433) · [第 8 条 · 比例下限](条文补录101.lean#L449) · [第 9 条 · 比例下限](条文补录101.lean#L465) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 11 条 · 比例上限](条文补录101.lean#L478) · [第 12 条 · 比例上限](条文补录101.lean#L500) · [第 13 条 · 义务](行为规范001.lean#L1099) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 15 条 · 条件义务](条文补录401.lean#L795) · [第 16 条 · 组织活动](条文补录1701.lean#L181) · [第 17 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [18](宁波市城市绿化条例.lean#L11) · [第 19 条 · 标准规范核对](条文补录1401.lean#L312) · [第 20 条 · 阶段义务](条文补录501.lean#L366) · [第 21 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 22 条 · 义务](行为规范001.lean#L1103) · [第 23 条 · 工作日数余量](条文补录001.lean#L1889) · [第 24 条 · 阶段义务](条文补录501.lean#L379) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 26 条 · 条件义务](条文补录401.lean#L808) · [第 27 条 · 指定事项与负责主体](条文补录19601.lean#L7) · [第 28 条 · 并列义务](条文补录401.lean#L821) · [第 29 条 · 分句条件义务](条文补录601.lean#L560) · [第 30 条 · 数量上限](条文补录101.lean#L516) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 33 条 · 禁止](行为规范001.lean#L1107) · [第 34 条 · 期限余量](数值规则.lean#L445) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 36 条 · 禁止行为](条文补录001.lean#L1903) · [第 37 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 38 条 · 义务](行为规范001.lean#L1111) · [第 39 条 · 义务](行为规范001.lean#L1115) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 41 条 · 责令事项核对](条文补录2601.lean#L82) · [第 42 条 · 罚款区间](条文补录001.lean#L1925) · [43](宁波市城市绿化条例.lean#L46) · [第 44 条 · 责令事项核对](条文补录2601.lean#L96) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 46 条 · 罚款区间](条文补录001.lean#L1938) · [第 47 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 49 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 50 条 · 何时开始施行](条文补录001.lean#L1953) |
| [宁波市基层公共卫生服务条例](原文/宁波市基层公共卫生服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37) | 46 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L1176) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 并列两项任务](条文补录1101.lean#L351) · [第 5 条 · 职责分工事项](条文补录801.lean#L296) · [第 6 条 · 村居委员会职责](条文补录701.lean#L105) · [第 7 条 · 并列义务](条文补录401.lean#L834) · [8](宁波市基层公共卫生服务条例.lean#L11) · [第 9 条 · 并列三项任务](条文补录1101.lean#L364) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 11 条 · 条件许可行为](条文补录901.lean#L350) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 14 条 · 逐年办理](条文补录1201.lean#L559) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 17 条 · 义务](行为规范001.lean#L1122) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 20 条 · 并列两项任务](条文补录1101.lean#L377) · [第 21 条 · 义务](行为规范001.lean#L1126) · [第 22 条 · 义务](行为规范001.lean#L1130) · [第 23 条 · 根据实际情况办理](条文补录1801.lean#L259) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 25 条 · 鼓励事项](条文补录1501.lean#L278) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 27 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 28 条 · 义务](行为规范001.lean#L1134) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 30 条 · 并列义务](条文补录401.lean#L847) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L350) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 33 条 · 前件合读与行使权利](条文补录15301.lean#L317) · [第 34 条 · 村居委员会职责](条文补录701.lean#L118) · [35](宁波市基层公共卫生服务条例.lean#L68) · [第 36 条 · 并列行为核对](条文补录2301.lean#L236) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [38](宁波市基层公共卫生服务条例.lean#L34) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 40 条 · 义务](行为规范001.lean#L1138) · [第 41 条 · 义务](行为规范001.lean#L1142) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 43 条 · 责任转致核对](条文补录3301.lean#L208) · [第 44 条 · 任一情形](条文补录001.lean#L1966) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 46 条 · 何时开始施行](条文补录001.lean#L1984) |
| [宁波市大气污染防治条例](原文/宁波市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域边界与适用事项比对](条文补录14820.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 4 条 · 层级履行核对](条文补录4701.lean#L43) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 7 条 · 并列两项任务](条文补录1101.lean#L390) · [第 8 条 · 义务](行为规范002.lean#L12) · [第 9 条 · 义务](行为规范002.lean#L16) · [第 10 条 · 义务](行为规范002.lean#L20) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L272) · [第 13 条 · 会同办理](条文补录1201.lean#L572) · [第 14 条 · 并列三项任务](条文补录1101.lean#L403) · [第 15 条 · 义务](行为规范002.lean#L24) · [第 16 条 · 义务](行为规范002.lean#L28) · [第 17 条 · 义务](行为规范002.lean#L32) · [第 18 条 · 义务](行为规范002.lean#L36) · [第 19 条 · 义务](行为规范002.lean#L40) · [第 20 条 · 立即办理](条文补录1201.lean#L585) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [22](宁波市大气污染防治条例.lean#L62) · [第 23 条 · 数量上限](条文补录101.lean#L529) · [第 24 条 · 层级履行核对](条文补录4701.lean#L58) · [第 25 条 · 适用语境与履行义务](条文补录15003.lean#L11) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 27 条 · 办理程度核对](条文补录2501.lean#L117) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 31 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 32 条 · 义务](行为规范002.lean#L44) · [33](宁波市大气污染防治条例.lean#L11) · [34](宁波市大气污染防治条例.lean#L82) · [第 35 条 · 办理程度核对](条文补录2501.lean#L130) · [第 36 条 · 层级履行核对](条文补录4701.lean#L73) · [第 37 条 · 层级权限核对](条文补录4701.lean#L88) · [第 38 条 · 普遍禁止](条文补录701.lean#L144) · [39](宁波市大气污染防治条例.lean#L34) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 41 条 · 义务与禁止](条文补录601.lean#L586) · [第 42 条 · 加强工作](条文补录1701.lean#L194) · [第 43 条 · 并列义务](条文补录401.lean#L860) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 45 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 47 条 · 及时办理](条文补录1201.lean#L611) · [第 48 条 · 直接负责事项](条文补录801.lean#L311) · [第 49 条 · 并列义务](条文补录401.lean#L873) · [第 50 条 · 层级履行核对](条文补录4701.lean#L103) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 53 条 · 罚款区间](条文补录001.lean#L1997) · [第 54 条 · 罚款区间](条文补录001.lean#L2013) · [第 55 条 · 罚款区间](数值规则.lean#L460) · [第 56 条 · 罚款区间](条文补录001.lean#L2033) · [第 57 条 · 罚款区间](条文补录001.lean#L2046) · [第 58 条 · 罚款区间](条文补录001.lean#L2059) · [第 59 条 · 罚款区间](条文补录001.lean#L2072) · [第 60 条 · 罚款区间](条文补录001.lean#L2086) · [第 61 条 · 罚款区间](条文补录001.lean#L2099) · [第 62 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 63 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L12) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 65 条 · 何时开始施行](条文补录14201.lean#L354) |
| [宁波市学前教育促进条例](原文/宁波市学前教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L1195) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 4 条 · 义务](行为规范002.lean#L51) · [第 5 条 · 义务](行为规范002.lean#L55) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 7 条 · 分句条件义务](条文补录601.lean#L599) · [第 8 条 · 普遍禁止](条文补录701.lean#L157) · [9](宁波市学前教育促进条例.lean#L11) · [第 10 条 · 义务](行为规范002.lean#L59) · [11](宁波市学前教育促进条例.lean#L29) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L624) · [第 13 条 · 期限余量](数值规则.lean#L473) · [第 14 条 · 条件义务](条文补录401.lean#L886) · [第 15 条 · 义务](行为规范002.lean#L63) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 18 条 · 义务](行为规范002.lean#L67) · [第 19 条 · 义务与禁止](条文补录601.lean#L612) · [第 20 条 · 义务](行为规范002.lean#L71) · [第 21 条 · 义务](行为规范002.lean#L75) · [第 22 条 · 义务](行为规范002.lean#L79) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 25 条 · 义务](行为规范002.lean#L83) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 27 条 · 义务](行为规范002.lean#L87) · [第 28 条 · 义务](行为规范002.lean#L91) · [第 29 条 · 鼓励事项](条文补录1501.lean#L292) · [第 30 条 · 义务](行为规范002.lean#L95) · [第 31 条 · 义务](行为规范002.lean#L99) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 33 条 · 许可条件与方式](条文补录2101.lean#L311) · [第 34 条 · 义务](行为规范002.lean#L103) · [第 35 条 · 义务](行为规范002.lean#L107) · [第 36 条 · 义务](行为规范002.lean#L111) · [第 37 条 · 并列行为核对](条文补录2301.lean#L250) · [第 38 条 · 义务](行为规范002.lean#L115) · [第 39 条 · 义务](行为规范002.lean#L119) · [第 40 条 · 义务](行为规范002.lean#L123) · [第 41 条 · 条件许可行为](条文补录901.lean#L363) · [第 42 条 · 义务](行为规范002.lean#L127) · [第 43 条 · 两项禁止](条文补录601.lean#L625) · [第 44 条 · 义务](行为规范002.lean#L131) · [第 45 条 · 有外部责任规定时转引](条文补录10501.lean#L202) · [第 46 条 · 限期指令核对](条文补录2601.lean#L110) · [第 47 条 · 罚款区间](条文补录001.lean#L2114) · [第 48 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 50 条 · 何时开始施行](条文补录14201.lean#L368) |
| [宁波市学校安全条例](原文/宁波市学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L1213) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 分项义务](条文补录301.lean#L1229) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L311) · [第 6 条 · 职责分工事项](条文补录801.lean#L326) · [第 7 条 · 奖励适用对象核对](条文补录4801.lean#L42) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 9 条 · 义务](行为规范002.lean#L138) · [第 10 条 · 数量下限](条文补录101.lean#L543) · [第 11 条 · 义务](行为规范002.lean#L142) · [第 12 条 · 义务](行为规范002.lean#L146) · [第 13 条 · 义务](行为规范002.lean#L150) · [第 14 条 · 标准规范核对](条文补录1401.lean#L325) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 16 条 · 义务](行为规范002.lean#L154) · [第 17 条 · 标准规范核对](条文补录1401.lean#L338) · [第 18 条 · 义务](行为规范002.lean#L158) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L324) · [第 20 条 · 禁止](行为规范002.lean#L162) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 22 条 · 条文主体的权限与职责类型](条文补录32401.lean#L8) · [23](宁波市学校安全条例.lean#L11) · [第 24 条 · 义务](行为规范002.lean#L166) · [第 25 条 · 义务](行为规范002.lean#L170) · [第 26 条 · 义务](行为规范002.lean#L174) · [第 27 条 · 两项禁止](条文补录601.lean#L638) · [第 28 条 · 会同办理](条文补录1201.lean#L637) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 31 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 33 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L209) · [第 34 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 35 条 · 根据实际情况办理](条文补录1801.lean#L298) · [第 36 条 · 分句条件义务](条文补录601.lean#L651) · [第 37 条 · 日数余量](条文补录001.lean#L2130) · [第 38 条 · 期限余量](数值规则.lean#L488) · [第 39 条 · 及时办理](条文补录1201.lean#L650) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 41 条 · 条件许可行为](条文补录901.lean#L376) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L193) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 46 条 · 分项释义同一对象核对](条文补录9201.lean#L116) · [47](宁波市学校安全条例.lean#L37) · [第 48 条 · 何时开始施行](条文补录14201.lean#L382) |
| [宁波市宗教活动场所管理办法](原文/宁波市宗教活动场所管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L1248) · [第 3 条 · 规定要求核对](条文补录1401.lean#L351) · [第 4 条 · 受保护事项及适用前提](条文补录23201.lean#L29) · [第 5 条 · 分句条件义务](条文补录601.lean#L664) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 7 条 · 条件义务](条文补录401.lean#L899) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 9 条 · 规定要求核对](条文补录1401.lean#L364) · [第 10 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 11 条 · 义务](行为规范002.lean#L181) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L376) · [第 13 条 · 对应履行行为与禁止行为](条文补录9501.lean#L96) · [14](宁波市宗教活动场所管理办法.lean#L77) · [第 15 条 · 普遍禁止](条文补录701.lean#L170) · [第 16 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L162) · [19](宁波市宗教活动场所管理办法.lean#L11) · [第 20 条 · 登记备案要求](条文补录2401.lean#L37) · [第 21 条 · 条件义务](条文补录401.lean#L912) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 23 条 · 须事先取得同意](条文补录1301.lean#L364) · [24](宁波市宗教活动场所管理办法.lean#L40) · [第 25 条 · 责任转致核对](条文补录3301.lean#L222) · [第 26 条 · 责令事项核对](条文补录2601.lean#L124) · [第 27 条 · 罚款区间](数值规则.lean#L502) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 29 条 · 何时开始施行](条文补录14201.lean#L396) |
| [宁波市居家养老服务条例](原文/宁波市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和事项](条文补录301.lean#L1265) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 6 条 · 分项义务](条文补录301.lean#L1281) · [第 7 条 · 职责分工事项](条文补录801.lean#L341) · [第 8 条 · 分项义务](条文补录301.lean#L1302) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L267) · [第 10 条 · 义务](行为规范002.lean#L188) · [第 11 条 · 义务](行为规范002.lean#L192) · [第 12 条 · 义务](行为规范002.lean#L196) · [第 13 条 · 阶段义务](条文补录501.lean#L392) · [第 14 条 · 可选行为逐份记录核对](条文补录9101.lean#L120) · [第 15 条 · 事后履责分支核对](条文补录3701.lean#L222) · [16](宁波市居家养老服务条例.lean#L11) · [第 17 条 · 义务](行为规范002.lean#L200) · [第 18 条 · 义务](行为规范002.lean#L204) · [第 19 条 · 鼓励事项](条文补录1501.lean#L306) · [第 20 条 · 义务](行为规范002.lean#L208) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 22 条 · 数量下限](条文补录101.lean#L555) · [第 23 条 · 义务](行为规范002.lean#L212) · [第 24 条 · 义务](行为规范002.lean#L216) · [第 25 条 · 义务](行为规范002.lean#L220) · [第 26 条 · 义务](行为规范002.lean#L224) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 28 条 · 鼓励事项](条文补录1501.lean#L320) · [29](宁波市居家养老服务条例.lean#L31) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 31 条 · 义务](行为规范002.lean#L228) · [第 32 条 · 义务](行为规范002.lean#L232) · [第 33 条 · 义务](行为规范002.lean#L236) · [第 34 条 · 及时办理](条文补录1201.lean#L663) · [第 35 条 · 义务](行为规范002.lean#L240) · [第 36 条 · 义务](行为规范002.lean#L244) · [第 37 条 · 义务](行为规范002.lean#L248) · [第 38 条 · 义务](行为规范002.lean#L252) · [第 39 条 · 法律法规转致](条文补录1001.lean#L351) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 41 条 · 罚款区间](数值规则.lean#L515) · [第 42 条 · 罚款区间](条文补录001.lean#L2144) · [第 43 条 · 倍数罚款](条文补录101.lean#L572) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L124) · [第 45 条 · 分项释义同一对象核对](条文补录9201.lean#L131) · [第 46 条 · 义务](行为规范002.lean#L256) · [第 47 条 · 何时开始施行](条文补录001.lean#L2157) |
| [宁波市工会劳动保障法律监督条例](原文/宁波市工会劳动保障法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L146) · [第 3 条 · 地域和事项](条文补录301.lean#L1323) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 6 条 · 义务](行为规范002.lean#L263) · [第 7 条 · 原则适用核对](条文补录3801.lean#L124) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 10 条 · 登记备案要求](条文补录2401.lean#L50) · [11](宁波市工会劳动保障法律监督条例.lean#L11) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L677) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 14 条 · 阶段义务](条文补录501.lean#L405) · [第 15 条 · 可选行为及其限定核对](条文补录7601.lean#L204) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L337) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 18 条 · 期限余量](数值规则.lean#L528) · [第 19 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 20 条 · 如实提供](条文补录1201.lean#L676) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 23 条 · 并列行为核对](条文补录2301.lean#L264) · [第 24 条 · 及时办理](条文补录1201.lean#L689) · [25](宁波市工会劳动保障法律监督条例.lean#L26) · [第 26 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 29 条 · 制定编制主体](条文补录2201.lean#L246) · [第 30 条 · 何时开始施行](条文补录14201.lean#L413) |
| [宁波市市容和环境卫生管理条例](原文/宁波市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 4 条 · 义务](行为规范002.lean#L270) · [第 5 条 · 直接负责事项](条文补录801.lean#L356) · [第 6 条 · 明示承办与办理环节](条文补录14802.lean#L10) · [第 7 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 8 条 · 义务](行为规范002.lean#L274) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 11 条 · 两项政策用词核对](条文补录6401.lean#L67) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 14 条 · 决定审批主体](条文补录2201.lean#L259) · [第 15 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 16 条 · 依规办理核对](条文补录3801.lean#L138) · [第 17 条 · 周期办理](条文补录1201.lean#L702) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L729) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L715) · [第 22 条 · 分句条件义务](条文补录601.lean#L742) · [第 23 条 · 禁止](行为规范002.lean#L278) · [第 24 条 · 标准规范核对](条文补录1401.lean#L377) · [第 25 条 · 禁止](行为规范002.lean#L282) · [第 26 条 · 标准规范核对](条文补录1401.lean#L390) · [27](宁波市市容和环境卫生管理条例.lean#L11) · [第 28 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 29 条 · 义务](行为规范002.lean#L286) · [第 30 条 · 任一情形](条文补录001.lean#L2170) · [31](宁波市市容和环境卫生管理条例.lean#L29) · [第 32 条 · 制定编制主体](条文补录2201.lean#L272) · [第 33 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 34 条 · 报告报送要求](条文补录2401.lean#L63) · [第 35 条 · 数量上限](条文补录101.lean#L586) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 37 条 · 条件义务](条文补录401.lean#L925) · [第 38 条 · 禁止](行为规范002.lean#L290) · [第 39 条 · 禁止行为](条文补录001.lean#L2191) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 41 条 · 义务](行为规范002.lean#L294) · [第 42 条 · 条件义务](条文补录401.lean#L938) · [第 43 条 · 并列原则核对](条文补录1401.lean#L403) · [第 44 条 · 并列义务](条文补录401.lean#L951) · [第 45 条 · 义务](行为规范002.lean#L298) · [第 46 条 · 条件义务](条文补录401.lean#L964) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 48 条 · 义务与禁止](条文补录601.lean#L755) · [第 49 条 · 主体许可行为](条文补录901.lean#L389) · [第 50 条 · 并列原则核对](条文补录1401.lean#L416) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 53 条 · 义务与禁止](条文补录601.lean#L781) · [第 54 条 · 义务](行为规范002.lean#L302) · [第 55 条 · 条件禁止](条文补录401.lean#L977) · [第 56 条 · 普遍禁止](条文补录701.lean#L183) · [第 57 条 · 条件下的两项义务](条文补录601.lean#L794) · [第 58 条 · 并列行为核对](条文补录2301.lean#L278) · [第 59 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 60 条 · 两项禁止](条文补录601.lean#L807) · [第 61 条 · 日数余量](条文补录001.lean#L2209) · [第 62 条 · 并列六项任务](条文补录1101.lean#L416) · [第 63 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 64 条 · 有外部责任规定时转引](条文补录10501.lean#L221) · [第 65 条 · 罚款区间](数值规则.lean#L542) · [第 66 条 · 罚款区间](条文补录001.lean#L2223) · [第 67 条 · 罚款区间](条文补录001.lean#L2238) · [第 68 条 · 罚款区间](条文补录001.lean#L2253) · [第 69 条 · 罚款区间](条文补录001.lean#L2271) · [第 70 条 · 条件下的两项义务](条文补录601.lean#L820) · [第 71 条 · 对应履行行为与禁止行为](条文补录9501.lean#L117) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 73 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 74 条 · 何时开始施行](条文补录14201.lean#L427) |
| [宁波市市政设施管理条例](原文/宁波市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L236) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [第 5 条 · 义务](行为规范002.lean#L309) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 7 条 · 义务](行为规范002.lean#L313) · [第 8 条 · 并列原则核对](条文补录1401.lean#L429) · [第 9 条 · 义务](行为规范002.lean#L317) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L415) · [11](宁波市市政设施管理条例.lean#L11) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L728) · [第 13 条 · 阶段义务](条文补录501.lean#L418) · [第 14 条 · 及时办理](条文补录1201.lean#L741) · [第 15 条 · 条件义务](条文补录401.lean#L990) · [第 16 条 · 义务](行为规范002.lean#L321) · [第 17 条 · 条件义务](条文补录401.lean#L1003) · [第 18 条 · 义务](行为规范002.lean#L325) · [第 19 条 · 条件义务](条文补录401.lean#L1016) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 22 条 · 禁止行为](条文补录001.lean#L2288) · [第 23 条 · 条件义务](条文补录401.lean#L1029) · [第 24 条 · 数量上限](条文补录101.lean#L599) · [第 25 条 · 阶段义务](条文补录501.lean#L431) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 27 条 · 必经手续要求](条文补录3501.lean#L41) · [第 28 条 · 事前手续条件分支](条文补录3501.lean#L55) · [第 29 条 · 清单义务适用](条文补录2001.lean#L97) · [第 30 条 · 条件义务](条文补录401.lean#L1042) · [第 31 条 · 分句条件义务](条文补录601.lean#L846) · [第 32 条 · 条件义务](条文补录401.lean#L1055) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L859) · [第 35 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L300) · [第 36 条 · 阶段义务](条文补录501.lean#L444) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 39 条 · 及时办理](条文补录1201.lean#L754) · [第 40 条 · 限定方式与履行义务](条文补录13801.lean#L147) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 42 条 · 义务](行为规范002.lean#L329) · [第 43 条 · 规定要求核对](条文补录1401.lean#L442) · [第 44 条 · 禁止行为](条文补录001.lean#L2312) · [第 45 条 · 办理管理主体](条文补录2201.lean#L285) · [第 46 条 · 条件义务](条文补录401.lean#L1068) · [第 47 条 · 有外部责任规定时转引](条文补录10501.lean#L240) · [第 48 条 · 罚款上限](条文补录101.lean#L611) · [第 49 条 · 罚款区间](数值规则.lean#L555) · [第 50 条 · 罚款区间](条文补录001.lean#L2330) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 52 条 · 对应履行行为与禁止行为](条文补录9501.lean#L138) · [第 53 条 · 分项释义同一对象核对](条文补录9201.lean#L161) · [54](宁波市市政设施管理条例.lean#L26) · [第 55 条 · 何时开始施行](条文补录14201.lean#L441) |
| [宁波市广播电视管理条例](原文/宁波市广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L1339) · [3](宁波市广播电视管理条例.lean#L11) · [第 4 条 · 义务](行为规范002.lean#L336) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 义务](行为规范002.lean#L340) · [第 7 条 · 条件义务](条文补录401.lean#L1081) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 9 条 · 工作日数余量](条文补录001.lean#L2343) · [第 10 条 · 禁止行为](条文补录001.lean#L2359) · [第 11 条 · 条件义务](条文补录401.lean#L1094) · [第 12 条 · 条件下的两项禁止](条文补录601.lean#L872) · [第 13 条 · 义务](行为规范002.lean#L344) · [第 14 条 · 义务](行为规范002.lean#L348) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L334) · [第 17 条 · 义务](行为规范002.lean#L352) · [第 18 条 · 规定要求核对](条文补录1401.lean#L455) · [第 19 条 · 义务](行为规范002.lean#L356) · [第 20 条 · 并列两项任务](条文补录1101.lean#L429) · [第 21 条 · 立即办理](条文补录1201.lean#L767) · [第 22 条 · 义务](行为规范002.lean#L360) · [第 23 条 · 义务](行为规范002.lean#L364) · [第 24 条 · 并列义务](条文补录401.lean#L1107) · [第 25 条 · 并列三项任务](条文补录1101.lean#L442) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 27 条 · 条件义务](条文补录401.lean#L1120) · [28](宁波市广播电视管理条例.lean#L27) · [第 29 条 · 义务](行为规范002.lean#L368) · [第 30 条 · 有外部责任规定时转引](条文补录10501.lean#L259) · [第 31 条 · 罚款区间](条文补录001.lean#L2377) · [第 32 条 · 罚款区间](数值规则.lean#L568) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 35 条 · 何时开始施行](条文补录14201.lean#L455) |
| [宁波市建筑垃圾管理条例](原文/宁波市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L1355) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 4 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 5 条 · 义务](行为规范002.lean#L375) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 7 条 · 禁止](行为规范002.lean#L379) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 9 条 · 义务](行为规范002.lean#L383) · [第 10 条 · 义务](行为规范002.lean#L387) · [第 11 条 · 义务](行为规范002.lean#L391) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 14 条 · 义务](行为规范002.lean#L395) · [第 15 条 · 义务](行为规范002.lean#L399) · [第 16 条 · 分项义务](条文补录301.lean#L1371) · [第 17 条 · 期限余量](数值规则.lean#L581) · [第 18 条 · 及时办理](条文补录1201.lean#L780) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L898) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 21 条 · 清单义务适用](条文补录2001.lean#L111) · [第 22 条 · 分项义务](条文补录301.lean#L1391) · [第 23 条 · 日数余量](条文补录001.lean#L2390) · [第 24 条 · 禁止](行为规范002.lean#L403) · [25](宁波市建筑垃圾管理条例.lean#L11) · [第 26 条 · 分项义务](条文补录301.lean#L1411) · [第 27 条 · 义务](行为规范002.lean#L407) · [第 28 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 29 条 · 并列行为核对](条文补录2301.lean#L292) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L284) · [第 31 条 · 及时办理](条文补录1201.lean#L793) · [第 32 条 · 分项义务](条文补录301.lean#L1432) · [第 33 条 · 制定编制主体](条文补录2201.lean#L298) · [第 34 条 · 义务](行为规范002.lean#L411) · [第 35 条 · 义务](行为规范002.lean#L415) · [第 36 条 · 及时办理](条文补录1201.lean#L806) · [第 37 条 · 义务](行为规范002.lean#L419) · [第 38 条 · 任一情形](条文补录001.lean#L2406) · [39](宁波市建筑垃圾管理条例.lean#L41) · [第 40 条 · 主体权利行使](条文补录901.lean#L402) · [第 41 条 · 标准规范核对](条文补录1401.lean#L468) · [第 42 条 · 义务](行为规范002.lean#L423) · [第 43 条 · 义务](行为规范002.lean#L427) · [第 44 条 · 责任转致核对](条文补录3301.lean#L250) · [第 45 条 · 罚款区间](条文补录001.lean#L2421) · [第 46 条 · 罚款区间](条文补录001.lean#L2434) · [第 47 条 · 罚款区间](条文补录001.lean#L2447) · [第 48 条 · 罚款区间](条文补录001.lean#L2460) · [第 49 条 · 罚款区间](条文补录001.lean#L2473) · [第 50 条 · 罚款区间](条文补录001.lean#L2486) · [第 51 条 · 责令事项核对](条文补录2601.lean#L138) · [第 52 条 · 罚款区间](条文补录001.lean#L2499) · [第 53 条 · 罚款区间](条文补录001.lean#L2512) · [第 54 条 · 罚款区间](条文补录001.lean#L2529) · [第 55 条 · 罚款区间](条文补录001.lean#L2542) · [第 56 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 57 条 · 分项释义同一对象核对](条文补录9201.lean#L176) · [第 58 条 · 何时开始施行](条文补录001.lean#L2555) |
| [宁波市征收集体所有土地房屋补偿条例](原文/宁波市征收集体所有土地房屋补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d) | 54 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L1451) · [第 3 条 · 并列原则核对](条文补录1401.lean#L481) · [第 4 条 · 加强工作](条文补录1701.lean#L207) · [第 5 条 · 直接负责事项](条文补录801.lean#L401) · [第 6 条 · 配合职责核对](条文补录2801.lean#L169) · [第 7 条 · 加强工作](条文补录1701.lean#L220) · [第 8 条 · 数量下限](条文补录101.lean#L622) · [第 9 条 · 数量上限](条文补录101.lean#L634) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 11 条 · 条件义务](条文补录401.lean#L1133) · [第 12 条 · 数量下限](条文补录101.lean#L650) · [第 13 条 · 事项发生阶段核对](条文补录7001.lean#L71) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L324) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L819) · [第 16 条 · 期限余量](数值规则.lean#L596) · [第 17 条 · 义务](行为规范002.lean#L434) · [第 18 条 · 条件许可行为](条文补录901.lean#L415) · [第 19 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [第 21 条 · 择一事由和适用性核对](条文补录7901.lean#L45) · [第 22 条 · 条件义务](条文补录401.lean#L1146) · [第 23 条 · 择一事由和适用性核对](条文补录7901.lean#L62) · [第 24 条 · 数量下限](条文补录101.lean#L664) · [第 25 条 · 并列义务](条文补录401.lean#L1159) · [第 26 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 27 条 · 日数余量](条文补录002.lean#L14) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 29 条 · 条件义务](条文补录401.lean#L1172) · [30](宁波市征收集体所有土地房屋补偿条例.lean#L11) · [第 31 条 · 任一情形](条文补录002.lean#L29) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 34 条 · 释义的正向归入](条文补录21201.lean#L34) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 36 条 · 条件义务](条文补录401.lean#L1185) · [第 37 条 · 数量上限](条文补录101.lean#L676) · [第 38 条 · 适用语境与履行义务](条文补录14821.lean#L79) · [第 39 条 · 规划方案核对](条文补录1401.lean#L494) · [第 40 条 · 条件义务](条文补录401.lean#L1198) · [第 41 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 42 条 · 条件义务](条文补录401.lean#L1211) · [第 43 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L30) · [第 44 条 · 条件许可行为](条文补录901.lean#L428) · [45](宁波市征收集体所有土地房屋补偿条例.lean#L29) · [第 46 条 · 条件义务](条文补录401.lean#L1224) · [第 47 条 · 条件义务](条文补录401.lean#L1237) · [第 48 条 · 可选办理方式](条文补录3101.lean#L236) · [第 49 条 · 责任转致核对](条文补录3301.lean#L264) · [第 50 条 · 任一情形](条文补录002.lean#L44) · [第 51 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 52 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L227) · [第 53 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 54 条 · 何时开始施行](条文补录14201.lean#L469) |
| [宁波市志愿服务条例](原文/宁波市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1468) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 4 条 · 义务](行为规范002.lean#L441) · [第 5 条 · 义务](行为规范002.lean#L445) · [第 6 条 · 直接负责事项](条文补录801.lean#L416) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L403) · [11](宁波市志愿服务条例.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L1485) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L250) · [第 14 条 · 制度建立和完善分项核对](条文补录7201.lean#L56) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 16 条 · 分句条件义务](条文补录601.lean#L911) · [第 17 条 · 条件义务](条文补录401.lean#L1250) · [第 18 条 · 两项禁止](条文补录601.lean#L924) · [第 19 条 · 义务](行为规范002.lean#L449) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 21 条 · 指导职责核对](条文补录2801.lean#L182) · [第 22 条 · 制度建立和完善分项核对](条文补录7201.lean#L71) · [第 23 条 · 鼓励事项](条文补录1501.lean#L348) · [第 24 条 · 条件许可行为](条文补录901.lean#L441) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 26 条 · 加强工作](条文补录1701.lean#L233) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L335) · [28](宁波市志愿服务条例.lean#L27) · [第 29 条 · 鼓励事项](条文补录1501.lean#L362) · [第 30 条 · 鼓励事项](条文补录1501.lean#L376) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 32 条 · 鼓励事项](条文补录1501.lean#L390) · [第 33 条 · 义务](行为规范002.lean#L453) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 35 条 · 阶段义务](条文补录501.lean#L457) · [第 36 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L30) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L264) · [第 39 条 · 鼓励事项](条文补录1501.lean#L404) · [第 40 条 · 鼓励事项](条文补录1501.lean#L418) · [第 41 条 · 义务](行为规范002.lean#L457) · [第 42 条 · 阶段义务](条文补录501.lean#L470) · [第 43 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 44 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 45 条 · 何时开始施行](条文补录002.lean#L62) |
| [宁波市慈善事业促进条例](原文/宁波市慈善事业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [3](宁波市慈善事业促进条例.lean#L11) · [第 4 条 · 分句条件义务](条文补录601.lean#L937) · [第 5 条 · 统筹职责核对](条文补录2801.lean#L195) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 7 条 · 主体许可行为](条文补录901.lean#L454) · [第 8 条 · 义务](行为规范002.lean#L464) · [第 9 条 · 义务](行为规范002.lean#L468) · [第 10 条 · 并列四项任务](条文补录1101.lean#L455) · [第 11 条 · 并列行为核对](条文补录2301.lean#L306) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L950) · [第 13 条 · 条件义务](条文补录401.lean#L1263) · [第 14 条 · 明示途径核对](条文补录2701.lean#L402) · [第 15 条 · 分句条件义务](条文补录601.lean#L963) · [第 16 条 · 条件许可行为](条文补录901.lean#L467) · [第 17 条 · 期限余量](数值规则.lean#L610) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [第 19 条 · 义务](行为规范002.lean#L472) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 22 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 24 条 · 会同办理](条文补录1201.lean#L832) · [第 25 条 · 会同办理](条文补录1201.lean#L845) · [第 26 条 · 鼓励事项](条文补录1501.lean#L446) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L264) · [28](宁波市慈善事业促进条例.lean#L28) · [第 29 条 · 周期办理](条文补录1201.lean#L858) · [第 30 条 · 会同办理](条文补录1201.lean#L871) · [第 31 条 · 任一情形](条文补录002.lean#L75) · [第 32 条 · 并列义务](条文补录401.lean#L1276) · [第 33 条 · 阶段义务](条文补录501.lean#L483) · [第 34 条 · 责任转致核对](条文补录3301.lean#L278) · [第 35 条 · 限期指令核对](条文补录2601.lean#L152) · [第 36 条 · 何时开始施行](条文补录002.lean#L94) |
| [宁波市慈城古县城保护条例](原文/宁波市慈城古县城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 并列原则核对](条文补录1401.lean#L507) · [第 5 条 · 义务](行为规范002.lean#L479) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 7 条 · 主体权利行使](条文补录901.lean#L480) · [第 8 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 9 条 · 义务](行为规范002.lean#L483) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [11](宁波市慈城古县城保护条例.lean#L11) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L252) · [第 13 条 · 规划方案核对](条文补录1401.lean#L520) · [第 14 条 · 主体许可行为](条文补录901.lean#L493) · [第 15 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 16 条 · 义务](行为规范002.lean#L487) · [第 17 条 · 条件义务](条文补录401.lean#L1289) · [第 18 条 · 条件义务](条文补录401.lean#L1302) · [第 19 条 · 办理程度核对](条文补录2501.lean#L182) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 21 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 24 条 · 义务](行为规范002.lean#L491) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L976) · [第 26 条 · 协调关系核对](条文补录2701.lean#L415) · [第 27 条 · 义务](行为规范002.lean#L495) · [第 28 条 · 明示主体的整句选择办理](条文补录14901.lean#L147) · [第 29 条 · 单项政策用词核对](条文补录14817.lean#L10) · [第 30 条 · 阶段禁止](条文补录501.lean#L496) · [31](宁波市慈城古县城保护条例.lean#L33) · [第 32 条 · 义务](行为规范002.lean#L499) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L278) · [第 34 条 · 罚款区间](条文补录002.lean#L107) · [第 35 条 · 罚款区间](数值规则.lean#L624) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 38 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 39 条 · 可选行为逐份记录核对](条文补录9101.lean#L156) · [第 40 条 · 何时开始施行](条文补录14201.lean#L483) |
| [宁波市房地产中介服务条例](原文/宁波市房地产中介服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 4 条 · 直接负责事项](条文补录801.lean#L431) · [第 5 条 · 规定要求核对](条文补录1401.lean#L533) · [第 6 条 · 条件义务](条文补录401.lean#L1315) · [第 7 条 · 全部条件](条文补录002.lean#L120) · [第 8 条 · 义务](行为规范002.lean#L506) · [第 9 条 · 日数余量](条文补录002.lean#L137) · [第 10 条 · 清单义务适用](条文补录2001.lean#L125) · [第 11 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 12 条 · 期限余量](数值规则.lean#L637) · [13](宁波市房地产中介服务条例.lean#L11) · [14](宁波市房地产中介服务条例.lean#L68) · [15](宁波市房地产中介服务条例.lean#L38) · [第 16 条 · 并列依据核对](条文补录2301.lean#L320) · [第 17 条 · 义务](行为规范002.lean#L510) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 19 条 · 禁止行为](条文补录002.lean#L150) · [第 20 条 · 罚款区间](条文补录002.lean#L170) · [第 21 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 22 条 · 司法机关追究分支](条文补录1001.lean#L429) · [第 23 条 · 何时开始施行](条文补录14201.lean#L497) |
| [宁波市教育督导条例](原文/宁波市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 义务](行为规范002.lean#L517) · [第 4 条 · 义务](行为规范002.lean#L521) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 6 条 · 义务](行为规范002.lean#L525) · [第 7 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 8 条 · 义务](行为规范002.lean#L529) · [第 9 条 · 义务](行为规范002.lean#L533) · [10](宁波市教育督导条例.lean#L11) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 12 条 · 义务](行为规范002.lean#L537) · [第 13 条 · 义务](行为规范002.lean#L541) · [第 14 条 · 义务](行为规范002.lean#L545) · [第 15 条 · 义务](行为规范002.lean#L549) · [第 16 条 · 期限余量](数值规则.lean#L651) · [第 17 条 · 分项义务](条文补录301.lean#L1508) · [第 18 条 · 阶段义务](条文补录501.lean#L509) · [19](宁波市教育督导条例.lean#L31) · [第 20 条 · 义务](行为规范002.lean#L553) · [第 21 条 · 义务](行为规范002.lean#L557) · [第 22 条 · 义务](行为规范002.lean#L561) · [第 23 条 · 责任转致核对](条文补录3301.lean#L292) · [第 24 条 · 何时开始施行](条文补录14201.lean#L514) |
| [宁波市数据应用促进条例](原文/宁波市数据应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L1530) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 4 条 · 并列原则核对](条文补录1401.lean#L546) · [第 5 条 · 加强工作](条文补录1701.lean#L246) · [第 6 条 · 直接负责事项](条文补录801.lean#L446) · [第 7 条 · 并列三项任务](条文补录1101.lean#L468) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 9 条 · 并列三项任务](条文补录1101.lean#L481) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [11](宁波市数据应用促进条例.lean#L11) · [12](宁波市数据应用促进条例.lean#L37) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 14 条 · 条件许可行为](条文补录901.lean#L506) · [第 15 条 · 另有规定转致核对](条文补录3301.lean#L306) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 17 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 19 条 · 鼓励事项](条文补录1501.lean#L460) · [第 20 条 · 义务](行为规范002.lean#L568) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 23 条 · 义务](行为规范002.lean#L572) · [第 24 条 · 义务](行为规范002.lean#L576) · [第 25 条 · 义务](行为规范002.lean#L580) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 27 条 · 并列两项任务](条文补录1101.lean#L494) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 29 条 · 任一情形](条文补录002.lean#L186) · [第 30 条 · 并列四项任务](条文补录1101.lean#L507) · [第 31 条 · 推动职责核对](条文补录2801.lean#L208) · [第 32 条 · 明示途径核对](条文补录2701.lean#L428) · [第 33 条 · 并列三项任务](条文补录1101.lean#L520) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 35 条 · 支持事项](条文补录1501.lean#L474) · [第 36 条 · 加强工作](条文补录1701.lean#L259) · [第 37 条 · 义务](行为规范002.lean#L584) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 39 条 · 鼓励事项](条文补录1501.lean#L488) · [第 40 条 · 会同办理](条文补录1201.lean#L884) · [第 41 条 · 并列两项任务](条文补录1101.lean#L533) · [第 42 条 · 会同办理](条文补录1201.lean#L897) · [第 43 条 · 义务](行为规范002.lean#L588) · [第 44 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 46 条 · 并列三项任务](条文补录1101.lean#L546) · [第 47 条 · 何时开始施行](条文补录002.lean#L203) |
| [宁波市文明行为促进条例](原文/宁波市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L1546) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L467) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 12 条 · 并列义务](条文补录401.lean#L1328) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L502) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L516) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 17 条 · 鼓励事项](条文补录1501.lean#L530) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L910) · [第 19 条 · 结合特定情况办理](条文补录1801.lean#L389) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 22 条 · 义务](行为规范002.lean#L595) · [第 23 条 · 明示途径核对](条文补录2701.lean#L441) · [第 24 条 · 义务](行为规范002.lean#L599) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 26 条 · 鼓励事项](条文补录1501.lean#L544) · [第 27 条 · 分句条件义务](条文补录601.lean#L989) · [第 28 条 · 分句条件义务](条文补录601.lean#L1002) · [第 29 条 · 阶段义务](条文补录501.lean#L522) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L278) · [第 31 条 · 明示途径核对](条文补录2701.lean#L454) · [第 32 条 · 责任转致核对](条文补录3301.lean#L320) · [第 33 条 · 罚款区间](条文补录002.lean#L216) · [第 34 条 · 罚款区间](条文补录002.lean#L230) · [第 35 条 · 罚款区间](条文补录002.lean#L243) · [第 36 条 · 罚款区间](数值规则.lean#L666) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [第 38 条 · 罚款区间](条文补录002.lean#L256) · [39](宁波市文明行为促进条例.lean#L11) · [40](宁波市文明行为促进条例.lean#L35) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 42 条 · 义务](行为规范002.lean#L603) · [第 43 条 · 何时开始施行](条文补录14201.lean#L528) |
| [宁波市文物保护点保护条例](原文/宁波市文物保护点保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L1562) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 5 条 · 规定要求核对](条文补录1401.lean#L559) · [第 6 条 · 直接负责事项](条文补录801.lean#L461) · [第 7 条 · 各级职责](条文补录701.lean#L196) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 9 条 · 制定编制主体](条文补录2201.lean#L311) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 12 条 · 分项义务](条文补录301.lean#L1578) · [第 13 条 · 工作日数余量](条文补录002.lean#L269) · [第 14 条 · 期限余量](数值规则.lean#L679) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [16](宁波市文物保护点保护条例.lean#L11) · [第 17 条 · 分句条件义务](条文补录601.lean#L1015) · [第 18 条 · 适应关系核对](条文补录2701.lean#L467) · [19](宁波市文物保护点保护条例.lean#L33) · [第 20 条 · 条件下的义务与禁止](条文补录601.lean#L1028) · [第 21 条 · 分项禁止](条文补录301.lean#L1598) · [第 22 条 · 义务](行为规范002.lean#L610) · [第 23 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 24 条 · 罚款区间](条文补录002.lean#L286) · [第 25 条 · 罚款区间](条文补录002.lean#L299) · [第 26 条 · 罚款区间](条文补录002.lean#L316) · [第 27 条 · 罚款上限](条文补录101.lean#L689) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 29 条 · 何时开始施行](条文补录14201.lean#L542) |
| [宁波市文物保护管理条例](原文/宁波市文物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L114) · [第 5 条 · 及时办理](条文补录1201.lean#L923) · [第 6 条 · 义务](行为规范002.lean#L617) · [第 7 条 · 明示途径核对](条文补录2701.lean#L480) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [第 9 条 · 义务](行为规范002.lean#L621) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L479) · [第 12 条 · 并列行为核对](条文补录2301.lean#L334) · [13](宁波市文物保护管理条例.lean#L11) · [14](宁波市文物保护管理条例.lean#L27) · [第 15 条 · 并列义务](条文补录401.lean#L1341) · [第 16 条 · 办理管理主体](条文补录2201.lean#L324) · [第 17 条 · 普遍禁止](条文补录701.lean#L209) · [第 18 条 · 义务](行为规范002.lean#L625) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 20 条 · 期限余量](数值规则.lean#L695) · [第 21 条 · 义务](行为规范002.lean#L629) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 23 条 · 履行时间限定核对](条文补录6201.lean#L58) · [第 24 条 · 依规办理核对](条文补录3801.lean#L180) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 26 条 · 罚款区间](条文补录002.lean#L329) · [第 27 条 · 罚款区间](条文补录002.lean#L342) · [第 28 条 · 罚款区间](条文补录002.lean#L355) · [第 29 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 30 条 · 何时开始施行](条文补录14201.lean#L556) |
| [宁波市施工噪声污染防治规定](原文/宁波市施工噪声污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和事项](条文补录301.lean#L1617) · [第 3 条 · 规定要求核对](条文补录1401.lean#L572) · [4](宁波市施工噪声污染防治规定.lean#L11) · [第 5 条 · 主体许可行为](条文补录901.lean#L519) · [第 6 条 · 提前量](条文补录101.lean#L700) · [第 7 条 · 明示途径核对](条文补录2701.lean#L493) · [第 8 条 · 条件许可行为](条文补录901.lean#L532) · [第 9 条 · 职责分工事项](条文补录801.lean#L476) · [第 10 条 · 会同办理](条文补录1201.lean#L936) · [第 11 条 · 并列五项任务](条文补录1101.lean#L559) · [第 12 条 · 主体权利行使](条文补录901.lean#L545) · [第 13 条 · 罚款区间](数值规则.lean#L712) · [第 14 条 · 何时开始施行](条文补录002.lean#L369) |
| [宁波市旅游景区条例](原文/宁波市旅游景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L334) · [第 3 条 · 并列原则核对](条文补录1401.lean#L585) · [第 4 条 · 直接负责事项](条文补录801.lean#L491) · [第 5 条 · 鼓励事项](条文补录1501.lean#L558) · [第 6 条 · 义务](行为规范002.lean#L636) · [第 7 条 · 规划方案核对](条文补录1401.lean#L598) · [第 8 条 · 义务](行为规范002.lean#L640) · [第 9 条 · 规划方案核对](条文补录1401.lean#L611) · [第 10 条 · 分句条件义务](条文补录601.lean#L1041) · [第 11 条 · 条件义务](条文补录401.lean#L1354) · [12](宁波市旅游景区条例.lean#L11) · [第 13 条 · 禁止行为](条文补录002.lean#L382) · [第 14 条 · 分句条件义务](条文补录601.lean#L1054) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L292) · [第 16 条 · 清单义务适用](条文补录2001.lean#L139) · [第 17 条 · 义务](行为规范002.lean#L644) · [第 18 条 · 义务](行为规范002.lean#L648) · [第 19 条 · 分项义务](条文补录301.lean#L1636) · [第 20 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 21 条 · 并列义务](条文补录401.lean#L1367) · [第 22 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 23 条 · 义务](行为规范002.lean#L652) · [第 24 条 · 并列行为核对](条文补录2301.lean#L348) · [第 25 条 · 提前量](条文补录101.lean#L714) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 27 条 · 并列行为核对](条文补录2301.lean#L362) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 29 条 · 有外部责任规定时转引](条文补录10501.lean#L297) · [第 30 条 · 罚款区间](数值规则.lean#L728) · [第 31 条 · 分句条件义务](条文补录601.lean#L1067) · [32](宁波市旅游景区条例.lean#L27) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 34 条 · 何时开始施行](条文补录14201.lean#L570) |
| [宁波市无居民海岛管理条例](原文/宁波市无居民海岛管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [4](宁波市无居民海岛管理条例.lean#L66) · [第 5 条 · 直接负责事项](条文补录801.lean#L506) · [第 6 条 · 原则适用核对](条文补录3801.lean#L194) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 9 条 · 明确事项核对](条文补录3001.lean#L64) · [第 10 条 · 条件义务](条文补录401.lean#L1380) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [12](宁波市无居民海岛管理条例.lean#L81) · [13](宁波市无居民海岛管理条例.lean#L11) · [14](宁波市无居民海岛管理条例.lean#L32) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 16 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 18 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 19 条 · 会同分工核对](条文补录4401.lean#L44) · [20](宁波市无居民海岛管理条例.lean#L98) · [第 21 条 · 禁止行为](条文补录002.lean#L400) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 23 条 · 明示办理主体与职责范围](条文补录27201.lean#L9) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L468) · [第 25 条 · 主体许可行为](条文补录901.lean#L558) · [第 26 条 · 罚款区间](条文补录002.lean#L419) · [第 27 条 · 罚款区间](数值规则.lean#L745) · [第 28 条 · 罚款区间](条文补录002.lean#L432) · [第 29 条 · 罚款区间](条文补录002.lean#L447) · [第 30 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 32 条 · 何时开始施行](条文补录14201.lean#L584) |
| [宁波市档案工作条例](原文/宁波市档案工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 义务](行为规范002.lean#L659) · [第 4 条 · 并列工作原则逐项记录](条文补录11101.lean#L29) · [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L85) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L389) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 11 条 · 义务](行为规范002.lean#L663) · [第 12 条 · 义务](行为规范002.lean#L667) · [第 13 条 · 阶段义务](条文补录501.lean#L535) · [14](宁波市档案工作条例.lean#L11) · [第 15 条 · 制定编制主体](条文补录2201.lean#L337) · [第 16 条 · 明确事项核对](条文补录3001.lean#L77) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L207) · [第 18 条 · 义务](行为规范002.lean#L671) · [第 19 条 · 义务](行为规范002.lean#L675) · [第 20 条 · 期限余量](数值规则.lean#L758) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L1080) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L1093) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L481) · [24](宁波市档案工作条例.lean#L27) · [第 25 条 · 完整前件与适用依据分支](条文补录14803.lean#L28) · [第 26 条 · 及时办理](条文补录1201.lean#L949) · [第 27 条 · 义务](行为规范002.lean#L679) · [第 28 条 · 决定审批主体](条文补录2201.lean#L350) · [第 29 条 · 义务](行为规范002.lean#L683) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L506) · [第 31 条 · 义务](行为规范002.lean#L687) · [第 32 条 · 义务限定核对·行为方式](条文补录10001.lean#L54) · [第 33 条 · 条件义务](条文补录401.lean#L1393) · [第 34 条 · 条件义务](条文补录401.lean#L1406) · [第 35 条 · 规定要求核对](条文补录1401.lean#L624) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 37 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 38 条 · 任一情形](条文补录002.lean#L461) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 40 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 41 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L11) · [第 42 条 · 阶段义务](条文补录501.lean#L548) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 45 条 · 何时开始施行](条文补录14201.lean#L598) |
| [宁波市殡葬管理条例](原文/宁波市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录301.lean#L1657) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 4 条 · 义务](行为规范002.lean#L694) · [第 5 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [6](宁波市殡葬管理条例.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L1419) · [第 8 条 · 数量上限](条文补录101.lean#L727) · [第 9 条 · 条件义务](条文补录401.lean#L1432) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 11 条 · 义务](行为规范002.lean#L698) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 13 条 · 条件义务](条文补录401.lean#L1445) · [第 14 条 · 规定要求核对](条文补录1401.lean#L637) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 16 条 · 批准或同意等前提](条文补录501.lean#L561) · [第 17 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 19 条 · 并列行为核对](条文补录2301.lean#L376) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L533) · [22](宁波市殡葬管理条例.lean#L37) · [第 23 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 24 条 · 并列行为核对](条文补录2301.lean#L390) · [第 25 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 26 条 · 罚款区间](条文补录002.lean#L481) · [第 27 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 28 条 · 罚款区间](数值规则.lean#L777) · [第 29 条 · 处分对象及认定核对](条文补录13701.lean#L119) · [第 30 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 31 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 32 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 33 条 · 何时开始施行](条文补录14201.lean#L612) |
| [宁波市民办教育促进条例](原文/宁波市民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录301.lean#L1673) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 5 条 · 职责分工事项](条文补录801.lean#L521) · [第 6 条 · 规划方案核对](条文补录1401.lean#L650) · [第 7 条 · 可选委托、授权及邀请](条文补录3101.lean#L278) · [第 8 条 · 条件义务](条文补录401.lean#L1458) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 10 条 · 义务](行为规范001.lean#L72) · [第 11 条 · 分句条件义务](条文补录601.lean#L1106) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L402) · [14](宁波市民办教育促进条例.lean#L11) · [第 15 条 · 并列行为核对](条文补录2301.lean#L404) · [第 16 条 · 义务](行为规范001.lean#L76) · [第 17 条 · 义务](行为规范001.lean#L80) · [第 18 条 · 义务](行为规范001.lean#L84) · [19](宁波市民办教育促进条例.lean#L62) · [20](宁波市民办教育促进条例.lean#L29) · [第 21 条 · 分句条件义务](条文补录601.lean#L1119) · [第 22 条 · 义务](行为规范001.lean#L88) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L519) · [第 24 条 · 义务](行为规范001.lean#L92) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 26 条 · 制定编制主体](条文补录2201.lean#L363) · [第 27 条 · 主体许可行为](条文补录901.lean#L571) · [第 28 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 29 条 · 条件义务](条文补录401.lean#L1471) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L519) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 32 条 · 条件许可行为](条文补录901.lean#L584) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 34 条 · 条件义务](条文补录401.lean#L1484) · [第 35 条 · 阶段义务](条文补录501.lean#L574) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L316) · [第 37 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 38 条 · 限期指令核对](条文补录2601.lean#L166) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 40 条 · 何时开始施行](条文补录14201.lean#L626) |
| [宁波市气候资源开发利用和保护条例](原文/宁波市气候资源开发利用和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 并列原则核对](条文补录1401.lean#L663) · [第 4 条 · 义务](行为规范002.lean#L705) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 6 条 · 义务](行为规范002.lean#L709) · [第 7 条 · 义务](行为规范002.lean#L713) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L962) · [第 11 条 · 义务](行为规范002.lean#L717) · [第 12 条 · 明确事项核对](条文补录3001.lean#L90) · [13](宁波市气候资源开发利用和保护条例.lean#L11) · [第 14 条 · 听取职责核对](条文补录2801.lean#L221) · [第 15 条 · 条件义务](条文补录401.lean#L1497) · [第 16 条 · 鼓励事项](条文补录1501.lean#L572) · [第 17 条 · 鼓励事项](条文补录1501.lean#L586) · [第 18 条 · 义务](行为规范002.lean#L721) · [第 19 条 · 义务](行为规范002.lean#L725) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 21 条 · 义务](行为规范002.lean#L729) · [第 22 条 · 义务](行为规范002.lean#L733) · [第 23 条 · 义务](行为规范002.lean#L737) · [第 24 条 · 可选办理方式](条文补录3101.lean#L292) · [第 25 条 · 义务](行为规范002.lean#L741) · [第 26 条 · 当时履责分支核对](条文补录3701.lean#L320) · [第 27 条 · 办理程度核对](条文补录2501.lean#L234) · [第 28 条 · 加强工作](条文补录1701.lean#L272) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L975) · [第 30 条 · 阶段义务](条文补录501.lean#L587) · [31](宁波市气候资源开发利用和保护条例.lean#L39) · [第 32 条 · 义务](行为规范002.lean#L745) · [第 33 条 · 义务](行为规范002.lean#L749) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L335) · [第 35 条 · 罚款区间](数值规则.lean#L790) · [第 36 条 · 责令事项及前提核对](条文补录14804.lean#L11) · [第 37 条 · 分项释义同一对象核对](条文补录9201.lean#L191) · [第 38 条 · 何时开始施行](条文补录002.lean#L494) |
| [宁波市气象灾害防御条例](原文/宁波市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域和事项](条文补录301.lean#L1689) · [第 3 条 · 多项原则分项复核](条文补录14203.lean#L26) · [第 4 条 · 义务](行为规范002.lean#L756) · [第 5 条 · 职责分工事项](条文补录801.lean#L551) · [第 6 条 · 并列义务](条文补录401.lean#L1510) · [第 7 条 · 鼓励事项](条文补录1501.lean#L600) · [第 8 条 · 义务](行为规范002.lean#L760) · [第 9 条 · 义务](行为规范002.lean#L764) · [第 10 条 · 义务](行为规范002.lean#L768) · [第 11 条 · 义务](行为规范002.lean#L772) · [第 12 条 · 义务](行为规范002.lean#L776) · [第 13 条 · 禁止](行为规范002.lean#L780) · [第 14 条 · 条件义务](条文补录401.lean#L1523) · [第 15 条 · 义务](行为规范002.lean#L784) · [第 16 条 · 义务](行为规范002.lean#L788) · [第 17 条 · 义务](行为规范002.lean#L792) · [第 18 条 · 阶段义务](条文补录501.lean#L600) · [第 19 条 · 义务](行为规范002.lean#L796) · [第 20 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L52) · [21](宁波市气象灾害防御条例.lean#L11) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L415) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L1132) · [第 24 条 · 鼓励事项](条文补录1501.lean#L614) · [第 25 条 · 义务](行为规范002.lean#L800) · [第 26 条 · 明示的遵守事项与依据](条文补录25501.lean#L9) · [27](宁波市气象灾害防御条例.lean#L32) · [第 28 条 · 分句条件禁止](条文补录601.lean#L1145) · [第 29 条 · 义务](行为规范002.lean#L804) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 31 条 · 义务](行为规范002.lean#L808) · [第 32 条 · 有外部责任规定时转引](条文补录10501.lean#L354) · [第 33 条 · 罚款区间](数值规则.lean#L803) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L207) · [第 35 条 · 何时开始施行](条文补录14201.lean#L640) |
| [宁波市水资源管理条例](原文/宁波市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L208) · [3](宁波市水资源管理条例.lean#L64) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L115) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 7 条 · 并列行为核对](条文补录2301.lean#L418) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 10 条 · 会同办理](条文补录1201.lean#L988) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 12 条 · 分句条件义务](条文补录601.lean#L1158) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 14 条 · 会同分工核对](条文补录4401.lean#L60) · [第 15 条 · 普遍禁止](条文补录701.lean#L222) · [第 16 条 · 条件义务](条文补录401.lean#L1536) · [17](宁波市水资源管理条例.lean#L11) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L306) · [第 19 条 · 列举情形之一](条文补录301.lean#L1707) · [第 20 条 · 条件义务](条文补录401.lean#L1549) · [21](宁波市水资源管理条例.lean#L36) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 23 条 · 办理管理主体](条文补录2201.lean#L376) · [第 24 条 · 义务](行为规范002.lean#L815) · [第 25 条 · 分句条件义务](条文补录601.lean#L1171) · [第 26 条 · 义务履行逐份记录核对](条文补录14819.lean#L12) · [第 27 条 · 分句条件义务](条文补录601.lean#L1184) · [第 28 条 · 事前履责分支核对](条文补录3701.lean#L334) · [第 29 条 · 禁止行为与对象同案核对](条文补录7601.lean#L300) · [第 30 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 31 条 · 分句条件义务](条文补录601.lean#L1197) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L137) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 34 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 35 条 · 罚款区间](数值规则.lean#L819) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L263) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 38 条 · 何时开始施行](条文补录14201.lean#L654) |
| [宁波市河道管理条例](原文/宁波市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L348) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 4 条 · 义务](行为规范002.lean#L822) · [第 5 条 · 职责分工事项](条文补录801.lean#L566) · [第 6 条 · 机构身份与可选事项记录](条文补录14811.lean#L10) · [第 7 条 · 义务](行为规范002.lean#L826) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L428) · [第 9 条 · 条件下的义务与禁止](条文补录601.lean#L1210) · [10](宁波市河道管理条例.lean#L11) · [第 11 条 · 义务](行为规范002.lean#L830) · [第 12 条 · 义务](行为规范002.lean#L834) · [第 13 条 · 并列行为核对](条文补录2301.lean#L432) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 16 条 · 义务](行为规范002.lean#L838) · [第 17 条 · 义务](行为规范002.lean#L842) · [第 18 条 · 义务](行为规范002.lean#L846) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 20 条 · 义务](行为规范002.lean#L850) · [第 21 条 · 分项禁止](条文补录301.lean#L1728) · [第 22 条 · 条件禁止](条文补录401.lean#L1562) · [第 23 条 · 条件禁止](条文补录401.lean#L1575) · [第 24 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 25 条 · 数量上限](条文补录101.lean#L740) · [第 26 条 · 日数余量](条文补录002.lean#L507) · [第 27 条 · 适用语境与履行义务](条文补录14821.lean#L96) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L532) · [第 29 条 · 公示公开要求](条文补录2401.lean#L76) · [第 30 条 · 义务](行为规范002.lean#L854) · [第 31 条 · 条件义务](条文补录401.lean#L1588) · [32](宁波市河道管理条例.lean#L27) · [第 33 条 · 义务](行为规范002.lean#L858) · [第 34 条 · 主体权利行使](条文补录901.lean#L597) · [第 35 条 · 义务](行为规范002.lean#L862) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L373) · [第 37 条 · 罚款区间](条文补录002.lean#L521) · [第 38 条 · 罚款区间](数值规则.lean#L832) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 40 条 · 何时开始施行](条文补录14201.lean#L668) |
| [宁波市法制宣传教育条例](原文/宁波市法制宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 地域和事项](条文补录301.lean#L1750) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 5 条 · 清单职责适用](条文补录2001.lean#L153) · [第 6 条 · 并列义务](条文补录401.lean#L1601) · [第 7 条 · 义务](行为规范001.lean#L99) · [第 8 条 · 义务](行为规范001.lean#L103) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L454) · [第 10 条 · 办理程度核对](条文补录2501.lean#L247) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 13 条 · 结合特定情况办理](条文补录1801.lean#L467) · [第 14 条 · 直接负责事项](条文补录801.lean#L581) · [第 15 条 · 职责分工事项](条文补录801.lean#L596) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 17 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 18 条 · 结合特定情况办理](条文补录1801.lean#L480) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 20 条 · 鼓励事项](条文补录1501.lean#L628) · [21](宁波市法制宣传教育条例.lean#L11) · [第 22 条 · 结合情形核对](条文补录2701.lean#L545) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [24](宁波市法制宣传教育条例.lean#L28) · [第 25 条 · 阶段义务](条文补录501.lean#L613) · [第 26 条 · 义务](行为规范001.lean#L107) · [第 27 条 · 表彰奖励适用对象核对](条文补录4801.lean#L87) · [第 28 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 29 条 · 何时开始施行](条文补录14201.lean#L682) |
| [宁波市法治乡村建设促进条例](原文/宁波市法治乡村建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 原则适用核对](条文补录3801.lean#L222) · [第 4 条 · 义务](行为规范002.lean#L869) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L160) · [第 7 条 · 义务](行为规范002.lean#L873) · [第 8 条 · 义务](行为规范002.lean#L877) · [第 9 条 · 并列义务](条文补录401.lean#L1614) · [10](宁波市法治乡村建设促进条例.lean#L11) · [第 11 条 · 制度建设动作核对](条文补录7201.lean#L86) · [12](宁波市法治乡村建设促进条例.lean#L32) · [第 13 条 · 分句条件禁止](条文补录601.lean#L1223) · [第 14 条 · 日数余量](条文补录002.lean#L535) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 16 条 · 期限余量](数值规则.lean#L845) · [第 17 条 · 义务](行为规范002.lean#L881) · [第 18 条 · 逐项权限核对](条文补录4301.lean#L92) · [第 19 条 · 明确事项核对](条文补录3001.lean#L103) · [第 20 条 · 义务](行为规范002.lean#L885) · [第 21 条 · 并列两项任务](条文补录1101.lean#L572) · [第 22 条 · 会同办理](条文补录1201.lean#L1001) · [第 23 条 · 义务](行为规范002.lean#L889) · [第 24 条 · 义务](行为规范002.lean#L893) · [第 25 条 · 义务](行为规范002.lean#L897) · [第 26 条 · 义务](行为规范002.lean#L901) · [第 27 条 · 义务](行为规范002.lean#L905) · [第 28 条 · 会同办理义务核对](条文补录4401.lean#L76) · [第 29 条 · 义务](行为规范002.lean#L909) · [第 30 条 · 有外部责任规定时转引](条文补录10501.lean#L392) · [第 31 条 · 分句条件义务](条文补录601.lean#L1236) · [第 32 条 · 任一情形](条文补录002.lean#L551) · [第 33 条 · 可选参照与事项核对](条文补录8501.lean#L123) · [第 34 条 · 何时开始施行](条文补录002.lean#L567) |
| [宁波市燃气管理条例](原文/宁波市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [2](宁波市燃气管理条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L676) · [第 4 条 · 加强工作](条文补录1701.lean#L285) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L248) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 10 条 · 标准规范核对](条文补录1401.lean#L689) · [第 11 条 · 日数余量](条文补录002.lean#L580) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 13 条 · 清单义务适用](条文补录2001.lean#L167) · [第 14 条 · 清单义务适用](条文补录2001.lean#L181) · [第 15 条 · 义务和义务分句分别核对](条文补录10301.lean#L60) · [第 16 条 · 期限余量](数值规则.lean#L859) · [第 17 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L1627) · [第 19 条 · 并列义务](条文补录401.lean#L1640) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1249) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L545) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 23 条 · 并列义务](条文补录401.lean#L1653) · [第 24 条 · 禁止](行为规范002.lean#L916) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L1262) · [第 26 条 · 日数余量](条文补录002.lean#L594) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L1275) · [第 28 条 · 逐项履行和适用性核对](条文补录7901.lean#L78) · [29](宁波市燃气管理条例.lean#L27) · [第 30 条 · 分项禁止](条文补录301.lean#L1766) · [第 31 条 · 义务](行为规范002.lean#L920) · [第 32 条 · 条件义务](条文补录401.lean#L1666) · [第 33 条 · 单项政策用词核对](条文补录6401.lean#L143) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 35 条 · 分项禁止](条文补录301.lean#L1785) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 37 条 · 为字限定与同案行为核对](条文补录8101.lean#L86) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1288) · [第 39 条 · 义务](行为规范002.lean#L924) · [第 40 条 · 义务与禁止](条文补录601.lean#L1301) · [第 41 条 · 提前量](条文补录101.lean#L753) · [第 42 条 · 日数余量](条文补录002.lean#L609) · [第 43 条 · 义务限定核对·实施方](条文补录10001.lean#L96) · [第 44 条 · 条件许可行为](条文补录901.lean#L610) · [第 45 条 · 并列三项任务](条文补录1101.lean#L585) · [第 46 条 · 并列义务](条文补录401.lean#L1679) · [第 47 条 · 义务](行为规范002.lean#L928) · [第 48 条 · 义务](行为规范002.lean#L932) · [第 49 条 · 并列两项任务](条文补录1101.lean#L598) · [第 50 条 · 立即办理](条文补录1201.lean#L1014) · [第 51 条 · 义务](行为规范002.lean#L936) · [第 52 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 53 条 · 立即办理](条文补录1201.lean#L1027) · [第 54 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 55 条 · 鼓励事项](条文补录1501.lean#L642) · [第 56 条 · 有外部责任规定时转引](条文补录10501.lean#L411) · [第 57 条 · 罚款区间](条文补录002.lean#L623) · [第 58 条 · 罚款区间](条文补录002.lean#L636) · [第 59 条 · 罚款区间](条文补录002.lean#L649) · [第 60 条 · 释义及其明列示例核对](条文补录9201.lean#L206) · [第 61 条 · 何时开始施行](条文补录14201.lean#L696) |
| [宁波市爱国卫生条例](原文/宁波市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L558) · [第 6 条 · 职责清单中适用项目的记录](条文补录12801.lean#L114) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 9 条 · 义务](行为规范002.lean#L943) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L584) · [第 12 条 · 义务](行为规范002.lean#L947) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 14 条 · 并列两项任务](条文补录1101.lean#L611) · [第 15 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L65) · [第 16 条 · 日数余量](条文补录002.lean#L665) · [第 17 条 · 并列义务](条文补录401.lean#L1692) · [第 18 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 19 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L43) · [第 20 条 · 义务](行为规范002.lean#L951) · [第 21 条 · 鼓励事项](条文补录1501.lean#L656) · [22](宁波市爱国卫生条例.lean#L11) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L1040) · [第 24 条 · 罚款区间](条文补录002.lean#L680) · [第 25 条 · 罚款区间](条文补录002.lean#L693) · [第 26 条 · 罚款区间](数值规则.lean#L872) · [27](宁波市爱国卫生条例.lean#L26) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 29 条 · 何时开始施行](条文补录14201.lean#L710) |
| [宁波市献血条例](原文/宁波市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1) | 33 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1810) · [第 3 条 · 鼓励事项](条文补录1501.lean#L670) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 5 条 · 机构定位的正向归入](条文补录21201.lean#L56) · [第 6 条 · 职责分工事项](条文补录801.lean#L611) · [第 7 条 · 鼓励事项](条文补录1501.lean#L684) · [第 8 条 · 义务](行为规范002.lean#L958) · [第 9 条 · 义务](行为规范002.lean#L962) · [第 10 条 · 义务](行为规范002.lean#L966) · [第 11 条 · 协助职责核对](条文补录2801.lean#L234) · [第 12 条 · 并列义务](条文补录401.lean#L1705) · [第 13 条 · 义务](行为规范002.lean#L970) · [第 14 条 · 完整引文语境下的选择办理](条文补录17801.lean#L83) · [第 15 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [第 16 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 17 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 18 条 · 阶段义务](条文补录501.lean#L626) · [19](宁波市献血条例.lean#L11) · [20](宁波市献血条例.lean#L29) · [第 21 条 · 义务](行为规范002.lean#L974) · [第 22 条 · 义务](行为规范002.lean#L978) · [第 23 条 · 义务](行为规范002.lean#L982) · [第 24 条 · 阶段义务](条文补录501.lean#L639) · [第 25 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L60) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L611) · [27](宁波市献血条例.lean#L57) · [第 28 条 · 任一情形](条文补录002.lean#L706) · [第 29 条 · 处罚转致核对](条文补录3301.lean#L362) · [第 30 条 · 倍数罚款](条文补录101.lean#L766) · [第 31 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L67) · [32](宁波市献血条例.lean#L74) · [第 33 条 · 何时开始施行](条文补录14201.lean#L724) |
| [宁波市环境污染防治规定](原文/宁波市环境污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 义务](行为规范002.lean#L989) · [第 4 条 · 并列义务](条文补录401.lean#L1718) · [第 5 条 · 义务](行为规范002.lean#L993) · [第 6 条 · 义务](行为规范002.lean#L997) · [第 7 条 · 义务](行为规范002.lean#L1001) · [第 8 条 · 义务](行为规范002.lean#L1005) · [第 9 条 · 义务](行为规范002.lean#L1009) · [第 10 条 · 公示公开要求](条文补录2401.lean#L89) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L558) · [第 12 条 · 分句条件义务](条文补录601.lean#L1314) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L286) · [第 14 条 · 义务](行为规范002.lean#L1013) · [第 15 条 · 主体许可行为](条文补录901.lean#L623) · [第 16 条 · 阶段义务](条文补录501.lean#L652) · [第 17 条 · 并列行为核对](条文补录2301.lean#L446) · [第 18 条 · 阶段禁止](条文补录501.lean#L665) · [第 19 条 · 义务](行为规范002.lean#L1017) · [第 20 条 · 如实提供](条文补录1201.lean#L1053) · [第 21 条 · 登记备案要求](条文补录2401.lean#L102) · [第 22 条 · 提前量](条文补录101.lean#L780) · [第 23 条 · 分项义务](条文补录301.lean#L1826) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 25 条 · 阶段义务](条文补录501.lean#L678) · [第 26 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [27](宁波市环境污染防治规定.lean#L11) · [第 28 条 · 罚款区间](数值规则.lean#L885) · [第 29 条 · 责令事项核对](条文补录2601.lean#L180) · [第 30 条 · 罚款区间](条文补录002.lean#L724) · [第 31 条 · 罚款区间](条文补录002.lean#L737) · [第 32 条 · 罚款区间](条文补录002.lean#L751) · [第 33 条 · 罚款区间](条文补录002.lean#L765) · [第 34 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L281) · [35](宁波市环境污染防治规定.lean#L26) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 37 条 · 何时开始施行](条文补录002.lean#L778) |
| [宁波市生产经营单位安全生产主体责任规定](原文/宁波市生产经营单位安全生产主体责任规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 地域及另有规定](条文补录301.lean#L1849) · [第 3 条 · 义务](行为规范002.lean#L1024) · [第 4 条 · 义务](行为规范002.lean#L1028) · [第 5 条 · 分项义务](条文补录301.lean#L1867) · [第 6 条 · 首项核对办理要求](条文补录17501.lean#L159) · [第 7 条 · 规定要求核对](条文补录1401.lean#L702) · [第 8 条 · 义务](行为规范002.lean#L1032) · [第 9 条 · 并列分句核对可选行为与义务](条文补录16501.lean#L12) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 11 条 · 义务](行为规范002.lean#L1036) · [第 12 条 · 义务](行为规范002.lean#L1040) · [第 13 条 · 禁止行为](条文补录002.lean#L791) · [第 14 条 · 条件义务](条文补录401.lean#L1731) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 18 条 · 清单义务适用](条文补录2001.lean#L195) · [第 19 条 · 规定要求核对](条文补录1401.lean#L715) · [第 20 条 · 义务](行为规范002.lean#L1044) · [第 21 条 · 义务](行为规范002.lean#L1048) · [22](宁波市生产经营单位安全生产主体责任规定.lean#L11) · [第 23 条 · 义务](行为规范002.lean#L1052) · [第 24 条 · 义务](行为规范002.lean#L1056) · [第 25 条 · 义务](行为规范002.lean#L1060) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 27 条 · 责任转致核对](条文补录3301.lean#L376) · [第 28 条 · 罚款区间](数值规则.lean#L898) · [第 29 条 · 罚款区间](条文补录002.lean#L814) · [第 30 条 · 罚款区间](条文补录002.lean#L827) · [第 31 条 · 罚款区间](条文补录002.lean#L844) · [32](宁波市生产经营单位安全生产主体责任规定.lean#L29) · [第 33 条 · 何时开始施行](条文补录002.lean#L858) |
| [宁波市生活垃圾分类管理条例](原文/宁波市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 5 条 · 加强工作](条文补录1701.lean#L298) · [第 6 条 · 职责分工事项](条文补录801.lean#L626) · [第 7 条 · 义务](行为规范002.lean#L1067) · [第 8 条 · 义务](行为规范002.lean#L1071) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L1066) · [第 10 条 · 义务](行为规范002.lean#L1075) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 12 条 · 义务](行为规范002.lean#L1079) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 14 条 · 义务](行为规范002.lean#L1083) · [第 15 条 · 条件义务](条文补录401.lean#L1744) · [第 16 条 · 并列义务](条文补录401.lean#L1757) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L155) · [第 18 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 19 条 · 政策表述与资格](条文补录1901.lean#L517) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L173) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L376) · [第 23 条 · 条件义务](条文补录401.lean#L1770) · [第 24 条 · 组织实施主体](条文补录2201.lean#L389) · [第 25 条 · 并列行为核对](条文补录2301.lean#L460) · [第 26 条 · 义务](行为规范002.lean#L1087) · [第 27 条 · 分项义务](条文补录301.lean#L1893) · [第 28 条 · 分句条件义务](条文补录601.lean#L1327) · [第 29 条 · 条件义务](条文补录401.lean#L1783) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 32 条 · 鼓励事项](条文补录1501.lean#L698) · [第 33 条 · 分项义务](条文补录301.lean#L1914) · [第 34 条 · 条件义务](条文补录401.lean#L1796) · [第 35 条 · 条件义务](条文补录401.lean#L1809) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 38 条 · 义务](行为规范002.lean#L1091) · [第 39 条 · 并列三项任务](条文补录1101.lean#L624) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 42 条 · 义务](行为规范002.lean#L1095) · [第 43 条 · 义务](行为规范002.lean#L1099) · [第 44 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 45 条 · 义务](行为规范002.lean#L1103) · [第 46 条 · 义务](行为规范002.lean#L1107) · [第 47 条 · 并列行为核对](条文补录2301.lean#L474) · [第 48 条 · 主体权利行使](条文补录901.lean#L636) · [第 49 条 · 责任转致核对](条文补录3301.lean#L390) · [第 50 条 · 罚款区间](条文补录002.lean#L871) · [51](宁波市生活垃圾分类管理条例.lean#L11) · [第 52 条 · 罚款区间](条文补录002.lean#L885) · [第 53 条 · 任一情形](条文补录002.lean#L902) · [第 54 条 · 罚款区间](数值规则.lean#L911) · [第 55 条 · 罚款区间](条文补录002.lean#L920) · [56](宁波市生活垃圾分类管理条例.lean#L40) · [第 57 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 58 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 60 条 · 何时开始施行](条文补录002.lean#L936) |
| [宁波市甬江奉化江余姚江河道管理条例](原文/宁波市甬江奉化江余姚江河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508) | 36 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [2](宁波市甬江奉化江余姚江河道管理条例.lean#L11) · [第 3 条 · 制定编制主体](条文补录2201.lean#L402) · [4](宁波市甬江奉化江余姚江河道管理条例.lean#L38) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 6 条 · 条件义务](条文补录401.lean#L1822) · [第 7 条 · 加强工作](条文补录1701.lean#L311) · [第 8 条 · 义务](行为规范002.lean#L1114) · [第 9 条 · 规划方案核对](条文补录1401.lean#L728) · [第 10 条 · 普遍禁止](条文补录701.lean#L274) · [第 11 条 · 义务](行为规范002.lean#L1118) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L320) · [第 13 条 · 阶段义务](条文补录501.lean#L691) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L1340) · [第 15 条 · 规划方案核对](条文补录1401.lean#L741) · [第 16 条 · 标准规范核对](条文补录1401.lean#L754) · [第 17 条 · 条件义务](条文补录402.lean#L15) · [第 18 条 · 阶段义务](条文补录501.lean#L704) · [第 19 条 · 禁止行为](条文补录002.lean#L949) · [第 20 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L32) · [第 21 条 · 义务](行为规范002.lean#L1122) · [第 22 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L28) · [第 23 条 · 义务](行为规范002.lean#L1126) · [第 24 条 · 义务](行为规范002.lean#L1130) · [第 25 条 · 义务](行为规范002.lean#L1134) · [第 26 条 · 条件义务](条文补录402.lean#L28) · [第 27 条 · 义务](行为规范002.lean#L1138) · [第 28 条 · 工作日数余量](条文补录002.lean#L972) · [第 29 条 · 条件义务](条文补录402.lean#L41) · [第 30 条 · 有外部责任规定时转引](条文补录10501.lean#L430) · [第 31 条 · 罚款区间](条文补录002.lean#L987) · [第 32 条 · 罚款区间](数值规则.lean#L925) · [第 33 条 · 列举行为行政处分核对](条文补录3401.lean#L138) · [34](宁波市甬江奉化江余姚江河道管理条例.lean#L65) · [35](宁波市甬江奉化江余姚江河道管理条例.lean#L86) · [第 36 条 · 何时开始施行](条文补录14201.lean#L738) |
| [宁波市电动自行车充电安全管理规定](原文/宁波市电动自行车充电安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3) | 11 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 禁止行为](条文补录002.lean#L1003) · [第 3 条 · 并列五项任务](条文补录1101.lean#L637) · [第 4 条 · 阶段义务](条文补录501.lean#L717) · [5](宁波市电动自行车充电安全管理规定.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L712) · [第 7 条 · 职责分工事项](条文补录801.lean#L641) · [第 8 条 · 主体权利行使](条文补录901.lean#L649) · [第 9 条 · 罚款区间](数值规则.lean#L938) · [10](宁波市电动自行车充电安全管理规定.lean#L29) · [第 11 条 · 何时开始施行](条文补录002.lean#L1021) |
| [宁波市电梯安全条例](原文/宁波市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [2](宁波市电梯安全条例.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L236) · [第 4 条 · 义务](行为规范003.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 鼓励事项](条文补录1501.lean#L726) · [第 7 条 · 义务](行为规范003.lean#L16) · [第 8 条 · 义务](行为规范003.lean#L20) · [第 9 条 · 标准规范核对](条文补录1401.lean#L767) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 11 条 · 制定编制主体](条文补录2201.lean#L415) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 13 条 · 义务](行为规范003.lean#L24) · [第 14 条 · 并列义务](条文补录402.lean#L54) · [第 15 条 · 在字限定与同案行为核对](条文补录8101.lean#L101) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1353) · [第 17 条 · 支持事项](条文补录1501.lean#L740) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 19 条 · 条件义务](条文补录402.lean#L67) · [第 20 条 · 日数余量](条文补录002.lean#L1034) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L334) · [22](宁波市电梯安全条例.lean#L31) · [第 23 条 · 另有约定援引核对](条文补录8001.lean#L116) · [第 24 条 · 依法履行事项核对](条文补录5501.lean#L68) · [第 25 条 · 期限余量](数值规则.lean#L954) · [第 26 条 · 日数余量](条文补录002.lean#L1058) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 28 条 · 工作日数余量](条文补录002.lean#L1073) · [第 29 条 · 工作日数余量](条文补录002.lean#L1087) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 31 条 · 制定编制主体](条文补录2201.lean#L428) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 33 条 · 义务](行为规范003.lean#L28) · [第 34 条 · 义务](行为规范003.lean#L32) · [第 35 条 · 义务](行为规范003.lean#L36) · [第 36 条 · 义务](行为规范003.lean#L40) · [第 37 条 · 义务](行为规范003.lean#L44) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L449) · [第 39 条 · 任一情形](条文补录002.lean#L1101) · [第 40 条 · 任一情形](条文补录002.lean#L1116) · [第 41 条 · 任一情形](条文补录002.lean#L1133) · [第 42 条 · 罚款区间](条文补录002.lean#L1148) · [第 43 条 · 任一情形](条文补录002.lean#L1161) · [第 44 条 · 任一情形](条文补录002.lean#L1177) · [第 45 条 · 罚款区间](条文补录002.lean#L1192) · [第 46 条 · 罚款区间](条文补录002.lean#L1205) · [第 47 条 · 何时开始施行](条文补录002.lean#L1218) |
| [宁波市矛盾纠纷多元化解条例](原文/宁波市矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域和事项](条文补录301.lean#L1935) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L299) · [第 6 条 · 并列三项任务](条文补录1101.lean#L650) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L519) · [第 8 条 · 鼓励事项](条文补录1501.lean#L754) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L162) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L623) · [第 12 条 · 义务](行为规范003.lean#L51) · [第 13 条 · 义务](行为规范003.lean#L55) · [第 14 条 · 鼓励事项](条文补录1501.lean#L768) · [第 15 条 · 分句条件义务](条文补录601.lean#L1366) · [第 16 条 · 条件许可行为](条文补录901.lean#L662) · [第 17 条 · 分句条件义务](条文补录601.lean#L1379) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 19 条 · 支持事项](条文补录1501.lean#L782) · [第 20 条 · 分句条件义务](条文补录601.lean#L1392) · [21](宁波市矛盾纠纷多元化解条例.lean#L11) · [第 22 条 · 分句条件义务](条文补录601.lean#L1405) · [第 23 条 · 分句条件义务](条文补录601.lean#L1418) · [第 24 条 · 义务](行为规范003.lean#L59) · [第 25 条 · 义务](行为规范003.lean#L63) · [第 26 条 · 义务](行为规范003.lean#L67) · [第 27 条 · 分句条件义务](条文补录601.lean#L1431) · [28](宁波市矛盾纠纷多元化解条例.lean#L27) · [第 29 条 · 会同办理](条文补录1201.lean#L1079) · [第 30 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 32 条 · 加强工作](条文补录1701.lean#L324) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 35 条 · 并列行为核对](条文补录2301.lean#L488) · [第 36 条 · 义务](行为规范003.lean#L71) · [第 37 条 · 转引依据与办理记录](条文补录14809.lean#L10) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 39 条 · 任一情形](条文补录002.lean#L1231) · [第 40 条 · 责任转致核对](条文补录3301.lean#L404) · [第 41 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L30) · [第 42 条 · 何时开始施行](条文补录002.lean#L1248) |
| [宁波市社会信用条例](原文/宁波市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L418) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L221) · [第 4 条 · 并列原则核对](条文补录1401.lean#L780) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L175) · [第 7 条 · 并列两项任务](条文补录1101.lean#L663) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 9 条 · 加强工作](条文补录1701.lean#L337) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 11 条 · 社会公开](条文补录1201.lean#L1092) · [12](宁波市社会信用条例.lean#L11) · [第 13 条 · 公示公开要求](条文补录2401.lean#L115) · [第 14 条 · 完整前件与应办分支](条文补录13201.lean#L62) · [第 15 条 · 阶段义务](条文补录501.lean#L730) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 17 条 · 工作日数余量](条文补录002.lean#L1261) · [第 18 条 · 义务](行为规范003.lean#L78) · [第 19 条 · 义务](行为规范003.lean#L82) · [第 20 条 · 许可条件与依据](条文补录2101.lean#L428) · [第 21 条 · 鼓励事项](条文补录1501.lean#L796) · [第 22 条 · 并列行为核对](条文补录2301.lean#L502) · [第 23 条 · 社会公开](条文补录1201.lean#L1105) · [第 24 条 · 义务](行为规范003.lean#L86) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L1118) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L1444) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L641) · [第 29 条 · 并列三项任务](条文补录1101.lean#L676) · [第 30 条 · 条件义务](条文补录402.lean#L80) · [第 31 条 · 期限余量](数值规则.lean#L967) · [第 32 条 · 条件许可行为](条文补录901.lean#L675) · [33](宁波市社会信用条例.lean#L43) · [第 34 条 · 明示途径核对](条文补录2701.lean#L571) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L532) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 37 条 · 阶段禁止](条文补录501.lean#L743) · [第 38 条 · 条件义务](条文补录402.lean#L93) · [第 39 条 · 周期办理](条文补录1201.lean#L1131) · [第 40 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 41 条 · 责任转致核对](条文补录3301.lean#L432) · [第 42 条 · 任一情形](条文补录002.lean#L1277) · [第 43 条 · 何时开始施行](条文补录002.lean#L1296) |
| [宁波市科学技术普及条例](原文/宁波市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 4 条 · 义务](行为规范003.lean#L93) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L190) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L312) · [第 7 条 · 支持事项](条文补录1501.lean#L810) · [第 8 条 · 义务](行为规范003.lean#L97) · [第 9 条 · 义务](行为规范003.lean#L101) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 11 条 · 义务](行为规范003.lean#L105) · [第 12 条 · 鼓励事项](条文补录1501.lean#L824) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [14](宁波市科学技术普及条例.lean#L11) · [第 15 条 · 周期办理](条文补录1201.lean#L1144) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L637) · [第 17 条 · 义务](行为规范003.lean#L109) · [18](宁波市科学技术普及条例.lean#L33) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L454) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L545) · [第 21 条 · 逐年办理](条文补录1201.lean#L1157) · [第 22 条 · 义务](行为规范003.lean#L113) · [第 23 条 · 义务](行为规范003.lean#L117) · [第 24 条 · 义务](行为规范003.lean#L121) · [第 25 条 · 开展活动](条文补录1701.lean#L350) · [第 26 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 27 条 · 义务](行为规范003.lean#L125) · [第 28 条 · 义务](行为规范003.lean#L129) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 31 条 · 义务](行为规范003.lean#L133) · [第 32 条 · 义务](行为规范003.lean#L137) · [第 33 条 · 逐项权利行使核对](条文补录7901.lean#L95) · [第 34 条 · 可选行为记录](条文补录9901.lean#L69) · [第 35 条 · 义务](行为规范003.lean#L141) · [第 36 条 · 加强工作](条文补录1701.lean#L363) · [第 37 条 · 并列两项任务](条文补录1101.lean#L689) · [第 38 条 · 义务](行为规范003.lean#L145) · [第 39 条 · 有外部责任规定时转引](条文补录10501.lean#L468) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 41 条 · 责令限期改正事项核对](条文补录8901.lean#L41) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 43 条 · 何时开始施行](条文补录002.lean#L1309) |
| [宁波市科技创新条例](原文/宁波市科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 2 条 · 地域和事项](条文补录302.lean#L14) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 4 条 · 并列两项任务](条文补录1101.lean#L702) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L838) · [第 7 条 · 鼓励事项](条文补录1501.lean#L852) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 9 条 · 并列四项任务](条文补录1101.lean#L715) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 11 条 · 并列行为核对](条文补录2301.lean#L516) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L558) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 14 条 · 支持事项](条文补录1501.lean#L866) · [第 15 条 · 支持事项](条文补录1501.lean#L880) · [第 16 条 · 义务](行为规范001.lean#L114) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 18 条 · 主体许可行为](条文补录901.lean#L688) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L695) · [第 20 条 · 义务](行为规范001.lean#L118) · [第 21 条 · 并列四项任务](条文补录1101.lean#L728) · [第 22 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 23 条 · 并列行为核对](条文补录2301.lean#L530) · [第 24 条 · 并列行为核对](条文补录2301.lean#L544) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L649) · [第 27 条 · 明示途径核对](条文补录2701.lean#L584) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 29 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 31 条 · 并列三项任务](条文补录1101.lean#L741) · [第 32 条 · 会同办理义务核对](条文补录4401.lean#L92) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L571) · [第 34 条 · 实施事项](条文补录1701.lean#L376) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L247) · [第 37 条 · 并列两项任务](条文补录1101.lean#L754) · [第 38 条 · 支持事项](条文补录1501.lean#L894) · [39](宁波市科技创新条例.lean#L11) · [第 40 条 · 会同办理](条文补录1201.lean#L1170) · [第 41 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 42 条 · 义务](行为规范001.lean#L122) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 46 条 · 义务](行为规范001.lean#L126) · [第 47 条 · 会同办理](条文补录1201.lean#L1183) · [48](宁波市科技创新条例.lean#L28) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 50 条 · 并列两项任务](条文补录1101.lean#L767) · [第 51 条 · 鼓励事项](条文补录1501.lean#L908) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 53 条 · 义务](行为规范001.lean#L130) · [第 54 条 · 义务](行为规范001.lean#L134) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L675) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 57 条 · 单独分句中的选择办理](条文补录16401.lean#L191) · [第 58 条 · 并列四项任务](条文补录1101.lean#L780) · [第 59 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 60 条 · 并列行为核对](条文补录2301.lean#L558) · [第 61 条 · 义务](行为规范001.lean#L138) · [第 62 条 · 责任转致核对](条文补录3301.lean#L446) · [第 63 条 · 明示前提的承办核对](条文补录10601.lean#L97) · [第 64 条 · 履职行为处分核对](条文补录3401.lean#L152) · [第 65 条 · 何时开始施行](条文补录14201.lean#L752) |
| [宁波市精神卫生条例](原文/宁波市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L941) · [第 2 条 · 地域边界与适用事项比对](条文补录15002.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 4 条 · 鼓励事项](条文补录1501.lean#L922) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 7 条 · 并列四项任务](条文补录1101.lean#L793) · [8](宁波市精神卫生条例.lean#L11) · [第 9 条 · 规定要求核对](条文补录1401.lean#L793) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 11 条 · 义务](行为规范003.lean#L152) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L1196) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 14 条 · 并列行为核对](条文补录2301.lean#L572) · [第 15 条 · 义务](行为规范003.lean#L156) · [第 16 条 · 义务](行为规范003.lean#L160) · [第 17 条 · 义务](行为规范003.lean#L164) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 19 条 · 义务](行为规范003.lean#L168) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 21 条 · 义务](行为规范003.lean#L172) · [第 22 条 · 明示前提的承办核对](条文补录14807.lean#L12) · [第 23 条 · 条件义务](条文补录402.lean#L106) · [第 24 条 · 条件义务](条文补录402.lean#L119) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 26 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 29 条 · 主体权利行使](条文补录901.lean#L701) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 31 条 · 条件义务](条文补录402.lean#L132) · [第 32 条 · 阶段义务](条文补录501.lean#L756) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 34 条 · 分句条件义务](条文补录601.lean#L1457) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 37 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L284) · [第 38 条 · 条件许可行为](条文补录901.lean#L714) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 40 条 · 义务](行为规范003.lean#L176) · [第 41 条 · 义务](行为规范003.lean#L180) · [第 42 条 · 鼓励事项](条文补录1501.lean#L936) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [44](宁波市精神卫生条例.lean#L28) · [第 45 条 · 罚款区间](数值规则.lean#L981) · [第 46 条 · 任一情形](条文补录002.lean#L1322) · [第 47 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 49 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L299) · [第 50 条 · 何时开始施行](条文补录14201.lean#L766) |
| [宁波市终身教育促进条例](原文/宁波市终身教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L956) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L460) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 4 条 · 办理管理主体](条文补录2201.lean#L441) · [第 5 条 · 义务](行为规范001.lean#L145) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L287) · [第 7 条 · 办理程度核对](条文补录2501.lean#L325) · [第 8 条 · 鼓励事项](条文补录1501.lean#L950) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 10 条 · 义务](行为规范001.lean#L149) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 12 条 · 直接负责事项](条文补录801.lean#L671) · [13](宁波市终身教育促进条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L153) · [第 15 条 · 并列三项任务](条文补录1101.lean#L806) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 18 条 · 会同办理义务核对](条文补录4401.lean#L108) · [第 19 条 · 义务](行为规范001.lean#L157) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L701) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 22 条 · 规定要求核对](条文补录1401.lean#L806) · [第 23 条 · 义务](行为规范001.lean#L161) · [第 24 条 · 并列两项任务](条文补录1101.lean#L819) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L727) · [26](宁波市终身教育促进条例.lean#L32) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 29 条 · 组织开展职责核对](条文补录2801.lean#L286) · [第 30 条 · 及时办理](条文补录1201.lean#L1209) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 32 条 · 列举行为处分核对](条文补录3401.lean#L166) · [第 33 条 · 何时开始施行](条文补录14201.lean#L780) |
| [宁波市经营燃放烟花爆竹安全管理规定](原文/宁波市经营燃放烟花爆竹安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4) | 18 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录302.lean#L30) · [3](宁波市经营燃放烟花爆竹安全管理规定.lean#L65) · [4](宁波市经营燃放烟花爆竹安全管理规定.lean#L87) · [5](宁波市经营燃放烟花爆竹安全管理规定.lean#L118) · [第 6 条 · 义务](行为规范003.lean#L187) · [7](宁波市经营燃放烟花爆竹安全管理规定.lean#L11) · [8](宁波市经营燃放烟花爆竹安全管理规定.lean#L131) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1470) · [10](宁波市经营燃放烟花爆竹安全管理规定.lean#L157) · [第 11 条 · 分项义务](条文补录302.lean#L46) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 13 条 · 分句条件义务](条文补录601.lean#L1483) · [第 14 条 · 罚款区间](数值规则.lean#L994) · [15](宁波市经营燃放烟花爆竹安全管理规定.lean#L171) · [16](宁波市经营燃放烟花爆竹安全管理规定.lean#L37) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 18 条 · 何时开始施行](条文补录14401.lean#L28) |
| [宁波市职业技能培训条例](原文/宁波市职业技能培训条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L971) · [第 2 条 · 地域和事项](条文补录302.lean#L65) · [第 3 条 · 多项原则分项复核](条文补录14203.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L389) · [第 5 条 · 机构定位的正向归入](条文补录21201.lean#L78) · [第 6 条 · 鼓励事项](条文补录1501.lean#L964) · [第 7 条 · 明示途径核对](条文补录2701.lean#L597) · [第 8 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 9 条 · 加强工作](条文补录1701.lean#L402) · [第 10 条 · 义务](行为规范003.lean#L194) · [第 11 条 · 义务](行为规范003.lean#L198) · [第 12 条 · 支持事项](条文补录1501.lean#L978) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L714) · [第 14 条 · 支持事项](条文补录1501.lean#L992) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 16 条 · 并列行为核对](条文补录2301.lean#L586) · [17](宁波市职业技能培训条例.lean#L11) · [第 18 条 · 义务](行为规范003.lean#L202) · [第 19 条 · 义务](行为规范003.lean#L206) · [第 20 条 · 义务](行为规范003.lean#L210) · [第 21 条 · 义务](行为规范003.lean#L214) · [第 22 条 · 支持职责核对](条文补录2801.lean#L299) · [第 23 条 · 义务](行为规范003.lean#L218) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L1222) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 26 条 · 义务](行为规范003.lean#L222) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L727) · [第 30 条 · 并列两项任务](条文补录1101.lean#L832) · [第 31 条 · 并列三项任务](条文补录1101.lean#L845) · [第 32 条 · 职责分工事项](条文补录801.lean#L686) · [第 33 条 · 义务](行为规范003.lean#L226) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1006) · [35](宁波市职业技能培训条例.lean#L32) · [第 36 条 · 义务](行为规范003.lean#L230) · [第 37 条 · 义务](行为规范003.lean#L234) · [第 38 条 · 责任转致核对](条文补录3301.lean#L474) · [第 39 条 · 罚款区间](数值规则.lean#L1009) · [第 40 条 · 罚款区间](条文补录002.lean#L1342) · [第 41 条 · 何时开始施行](条文补录002.lean#L1358) |
| [宁波市职业教育校企合作促进条例](原文/宁波市职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L236) · [第 3 条 · 地域和事项](条文补录302.lean#L82) · [第 4 条 · 并列原则核对](条文补录1401.lean#L819) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L205) · [第 7 条 · 义务](行为规范001.lean#L168) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 9 条 · 数量上限](条文补录101.lean#L793) · [第 10 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 11 条 · 分句条件义务](条文补录601.lean#L1496) · [第 12 条 · 主体许可行为](条文补录901.lean#L727) · [第 13 条 · 义务](行为规范001.lean#L172) · [14](宁波市职业教育校企合作促进条例.lean#L11) · [第 15 条 · 可选行为记录](条文补录9901.lean#L88) · [第 16 条 · 可选办理方式](条文补录3101.lean#L348) · [17](宁波市职业教育校企合作促进条例.lean#L42) · [第 18 条 · 并列两项任务](条文补录1101.lean#L858) · [第 19 条 · 义务](行为规范001.lean#L176) · [第 20 条 · 并列义务](条文补录402.lean#L145) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 22 条 · 义务](行为规范001.lean#L180) · [第 23 条 · 义务](行为规范001.lean#L184) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L282) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 26 条 · 处分对象与直接责任核对](条文补录8701.lean#L91) · [第 27 条 · 何时开始施行](条文补录14201.lean#L794) |
| [宁波市节约能源条例](原文/宁波市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L986) · [第 2 条 · 地域和事项](条文补录302.lean#L98) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 4 条 · 义务](行为规范003.lean#L241) · [第 5 条 · 并列义务](条文补录402.lean#L158) · [第 6 条 · 直接负责事项](条文补录801.lean#L701) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L1034) · [第 8 条 · 村居委员会职责](条文补录701.lean#L300) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L221) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [11](宁波市节约能源条例.lean#L11) · [第 12 条 · 会同办理](条文补录1201.lean#L1235) · [第 13 条 · 鼓励事项](条文补录1501.lean#L1048) · [第 14 条 · 标准规范核对](条文补录1401.lean#L832) · [第 15 条 · 义务](行为规范003.lean#L245) · [第 16 条 · 义务](行为规范003.lean#L249) · [第 17 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 19 条 · 义务](行为规范003.lean#L253) · [第 20 条 · 义务](行为规范003.lean#L257) · [第 21 条 · 列举情形之一](条文补录302.lean#L114) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 23 条 · 阶段义务](条文补录501.lean#L769) · [第 24 条 · 会同办理](条文补录1201.lean#L1248) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L338) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L1509) · [第 27 条 · 义务](行为规范003.lean#L261) · [第 28 条 · 工作措施与目标分列核对](条文补录14815.lean#L12) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 30 条 · 对字限定与同案行为核对](条文补录8101.lean#L116) · [第 31 条 · 义务](行为规范003.lean#L265) · [第 32 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L202) · [第 33 条 · 义务](行为规范003.lean#L269) · [第 34 条 · 义务](行为规范003.lean#L273) · [第 35 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L77) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 37 条 · 义务](行为规范003.lean#L277) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 39 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L487) · [第 41 条 · 罚款区间](数值规则.lean#L1024) · [第 42 条 · 罚款区间](条文补录002.lean#L1371) · [第 43 条 · 罚款区间](条文补录002.lean#L1384) · [44](宁波市节约能源条例.lean#L29) · [第 45 条 · 罚款区间](条文补录002.lean#L1397) · [第 46 条 · 责令事项核对](条文补录2601.lean#L194) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 48 条 · 分项释义同一对象核对](条文补录9201.lean#L251) · [第 49 条 · 何时开始施行](条文补录14201.lean#L808) |
| [宁波市菜市场管理条例](原文/宁波市菜市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1001) · [第 2 条 · 地域和事项](条文补录302.lean#L134) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 4 条 · 并列原则核对](条文补录1401.lean#L845) · [第 5 条 · 义务](行为规范003.lean#L284) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 7 条 · 义务](行为规范003.lean#L288) · [第 8 条 · 义务](行为规范003.lean#L292) · [第 9 条 · 义务](行为规范003.lean#L296) · [第 10 条 · 义务与禁止](条文补录601.lean#L1522) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L1535) · [12](宁波市菜市场管理条例.lean#L11) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [14](宁波市菜市场管理条例.lean#L31) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L297) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 17 条 · 首项核对办理要求](条文补录17501.lean#L180) · [第 18 条 · 分项义务](条文补录302.lean#L150) · [第 19 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 20 条 · 并列行为核对](条文补录2301.lean#L600) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 22 条 · 加强工作](条文补录1701.lean#L415) · [第 23 条 · 义务](行为规范003.lean#L300) · [第 24 条 · 义务](行为规范003.lean#L304) · [第 25 条 · 义务](行为规范003.lean#L308) · [第 26 条 · 条件下的两项禁止](条文补录601.lean#L1548) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 28 条 · 阶段义务](条文补录501.lean#L782) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 31 条 · 罚款区间](数值规则.lean#L1037) · [第 32 条 · 罚款区间](条文补录002.lean#L1410) · [第 33 条 · 罚款区间](条文补录002.lean#L1427) · [第 34 条 · 罚款区间](条文补录002.lean#L1445) · [第 35 条 · 罚款区间](条文补录002.lean#L1459) · [第 36 条 · 履职行为处分核对](条文补录3401.lean#L180) · [第 37 条 · 参照执行与事项核对](条文补录8501.lean#L151) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L453) · [第 39 条 · 何时开始施行](条文补录002.lean#L1472) |
| [宁波市象山港海洋环境和渔业资源保护条例](原文/宁波市象山港海洋环境和渔业资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1016) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L250) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 5 条 · 义务](行为规范003.lean#L315) · [第 6 条 · 义务](行为规范003.lean#L319) · [第 7 条 · 义务](行为规范003.lean#L323) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 9 条 · 义务](行为规范003.lean#L327) · [第 10 条 · 义务](行为规范003.lean#L331) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L390) · [第 12 条 · 会同办理](条文补录1201.lean#L1261) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 14 条 · 分句条件义务](条文补录601.lean#L1561) · [第 15 条 · 明示途径核对](条文补录2701.lean#L610) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L351) · [第 17 条 · 义务接收对象核对](条文补录2901.lean#L82) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 19 条 · 条件义务](条文补录402.lean#L171) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 21 条 · 明示途径核对](条文补录2701.lean#L623) · [22](宁波市象山港海洋环境和渔业资源保护条例.lean#L72) · [第 23 条 · 条件义务](条文补录402.lean#L184) · [第 24 条 · 制定文件](条文补录1601.lean#L779) · [第 25 条 · 禁止行为](条文补录002.lean#L1485) · [第 26 条 · 条件义务](条文补录402.lean#L197) · [27](宁波市象山港海洋环境和渔业资源保护条例.lean#L11) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [29](宁波市象山港海洋环境和渔业资源保护条例.lean#L30) · [第 30 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L470) · [第 31 条 · 遵守执行核对](条文补录3801.lean#L264) · [第 32 条 · 禁止行为](条文补录002.lean#L1501) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 34 条 · 禁止](行为规范003.lean#L335) · [第 35 条 · 分句条件义务](条文补录601.lean#L1574) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1587) · [第 39 条 · 罚款区间](条文补录002.lean#L1518) · [第 40 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 41 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [第 42 条 · 罚款区间](数值规则.lean#L1050) · [第 43 条 · 罚款区间](条文补录002.lean#L1531) · [第 44 条 · 罚款区间](条文补录002.lean#L1546) · [第 45 条 · 处罚条件及认定核对](条文补录13701.lean#L173) · [第 46 条 · 同版引条前件](条文补录10201.lean#L30) · [第 47 条 · 罚款区间](条文补录002.lean#L1560) · [第 48 条 · 并列行为核对](条文补录2301.lean#L614) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 50 条 · 释义的正向归入](条文补录21201.lean#L100) · [51](宁波市象山港海洋环境和渔业资源保护条例.lean#L92) · [第 52 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 53 条 · 按项核对办理规定](条文补录9301.lean#L335) · [第 54 条 · 何时开始施行](条文补录14201.lean#L822) |
| [宁波市轨道交通运营管理条例](原文/宁波市轨道交通运营管理条例.md) | [法源](https://www.nbrd.gov.cn/art/2021/10/9/art_1229578104_28178.html) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L36) · [第 2 条 · 地域和事项](条文补录48101.lean#L64) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录48101.lean#L90) · [第 4 条 · 并列原则核对](条文补录48101.lean#L117) · [第 5 条 · 协助职责核对](条文补录48101.lean#L142) · [第 6 条 · 职责分配中的具体承办事项](条文补录48101.lean#L163) · [第 7 条 · 规定要求核对](条文补录48101.lean#L197) · [第 8 条 · 并列两项任务](条文补录48101.lean#L222) · [第 9 条 · 阶段义务](条文补录48101.lean#L262) · [第 10 条 · 数量下限](条文补录48101.lean#L287) · [第 11 条 · 周期办理](条文补录48101.lean#L312) · [第 12 条 · 明示义务主体与共同条件](条文补录48101.lean#L333) · [第 13 条 · 遵照依据核对](条文补录48101.lean#L365) · [第 14 条 · 制定文件](条文补录48101.lean#L389) · [第 15 条 · 清单义务适用](条文补录48101.lean#L414) · [第 16 条 · 列举前两项分别核对](条文补录48101.lean#L438) · [第 17 条 · 并列义务](条文补录48101.lean#L469) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录48101.lean#L505) · [第 19 条 · 义务与禁止](条文补录48101.lean#L535) · [第 20 条 · 条件许可行为](条文补录48101.lean#L559) · [21](宁波市轨道交通运营管理条例.lean#L11) · [第 22 条 · 加强工作](条文补录48101.lean#L596) · [23](宁波市轨道交通运营管理条例.lean#L34) · [第 24 条 · 明示主体的整句履行义务](条文补录48101.lean#L619) · [第 25 条 · 明示主体的整句履行义务](条文补录48101.lean#L636) · [第 26 条 · 分项核对（备案事项）](条文补录48101.lean#L676) · [第 27 条 · 并列两项任务](条文补录48101.lean#L235) · [第 28 条 · 实际情况和需要核对](条文补录48101.lean#L707) · [第 29 条 · 前件合读与履行义务](条文补录48101.lean#L732) · [第 30 条 · 正向行为及其限定核对](条文补录48101.lean#L761) · [第 31 条 · 直接禁止行为](条文补录48101.lean#L805) · [第 32 条 · 条件义务](条文补录48101.lean#L832) · [第 33 条 · 正向行为及其限定核对](条文补录48101.lean#L777) · [第 34 条 · 分项核对（乘车秩序）](条文补录48101.lean#L851) · [第 35 条 · 分项核对（目录公布）](条文补录48101.lean#L874) · [第 36 条 · 分项核对（公安机关职责）](条文补录48101.lean#L897) · [第 37 条 · 条件许可行为](条文补录48101.lean#L572) · [第 38 条 · 明示主体的整句履行义务](条文补录48101.lean#L653) · [第 39 条 · 条件下的两项义务](条文补录48101.lean#L929) · [第 40 条 · 并列义务](条文补录48101.lean#L482) · [第 41 条 · 条件下的两项义务](条文补录48101.lean#L942) · [第 42 条 · 及时办理](条文补录48101.lean#L967) · [第 43 条 · 有外部责任规定时转引](条文补录48101.lean#L991) · [第 44 条 · 罚款区间](条文补录48101.lean#L1022) · [第 45 条 · 罚款区间](条文补录48101.lean#L1042) · [第 46 条 · 罚款区间](条文补录48101.lean#L1058) · [第 47 条 · 罚款区间](条文补录48101.lean#L1072) · [第 48 条 · 限定方式与履行义务](条文补录48101.lean#L1095) · [第 49 条 · 刑事责任分支](条文补录48101.lean#L1124) · [第 50 条 · 何时开始施行](条文补录48101.lean#L1149) |
| [宁波市遗体捐献条例](原文/宁波市遗体捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5) | 23 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L30) · [第 3 条 · 地域和事项](条文补录302.lean#L174) · [第 4 条 · 无偿办理](条文补录1201.lean#L1274) · [第 5 条 · 受保护事项及适用前提](条文补录23201.lean#L50) · [第 6 条 · 职责分工事项](条文补录801.lean#L716) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 8 条 · 义务](行为规范003.lean#L342) · [第 9 条 · 社会公开](条文补录1201.lean#L1287) · [第 10 条 · 明示途径核对](条文补录2701.lean#L636) · [11](宁波市遗体捐献条例.lean#L11) · [12](宁波市遗体捐献条例.lean#L41) · [第 13 条 · 条件义务](条文补录402.lean#L210) · [第 14 条 · 条件义务](条文补录402.lean#L223) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 16 条 · 义务](行为规范003.lean#L346) · [17](宁波市遗体捐献条例.lean#L69) · [第 18 条 · 罚款区间](数值规则.lean#L1063) · [第 19 条 · 条件许可行为](条文补录901.lean#L740) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 21 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 23 条 · 何时开始施行](条文补录14201.lean#L836) |
| [宁波市防洪条例](原文/宁波市防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527) | 39 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 3 条 · 办理程度核对](条文补录2501.lean#L364) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L131) · [第 5 条 · 协调关系核对](条文补录2701.lean#L649) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 7 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L662) · [第 9 条 · 分句条件义务](条文补录601.lean#L1600) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 12 条 · 阶段义务](条文补录501.lean#L795) · [第 13 条 · 义务](行为规范003.lean#L353) · [第 14 条 · 义务](行为规范003.lean#L357) · [第 15 条 · 义务](行为规范003.lean#L361) · [第 16 条 · 办理管理主体](条文补录2201.lean#L454) · [第 17 条 · 行动优先性核对](条文补录2501.lean#L377) · [第 18 条 · 条件义务](条文补录402.lean#L236) · [第 19 条 · 条件义务](条文补录402.lean#L249) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L209) · [第 22 条 · 主体许可行为](条文补录901.lean#L753) · [第 23 条 · 义务](行为规范003.lean#L365) · [24](宁波市防洪条例.lean#L11) · [第 25 条 · 任一情形](条文补录002.lean#L1573) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L792) · [第 27 条 · 分句条件义务](条文补录601.lean#L1613) · [第 28 条 · 义务](行为规范003.lean#L369) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L390) · [第 30 条 · 义务](行为规范003.lean#L373) · [31](宁波市防洪条例.lean#L39) · [第 32 条 · 义务](行为规范003.lean#L377) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L506) · [第 35 条 · 罚款区间](数值规则.lean#L1076) · [第 36 条 · 罚款上限](条文补录101.lean#L807) · [第 37 条 · 罚款上限](条文补录101.lean#L819) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 39 条 · 何时开始施行](条文补录14201.lean#L850) |
| [宁波市院前医疗急救服务条例](原文/宁波市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0) | 49 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L119) · [第 2 条 · 地域和事项](条文补录302.lean#L190) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 4 条 · 直接负责事项](条文补录801.lean#L731) · [5](宁波市院前医疗急救服务条例.lean#L11) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L1076) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 8 条 · 义务](行为规范003.lean#L384) · [第 9 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 10 条 · 会同职责核对](条文补录2801.lean#L312) · [第 11 条 · 两项禁止](条文补录601.lean#L1626) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 13 条 · 会同办理](条文补录1201.lean#L1300) · [第 14 条 · 并列义务](条文补录402.lean#L262) · [15](宁波市院前医疗急救服务条例.lean#L39) · [第 16 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L101) · [第 17 条 · 义务](行为规范003.lean#L388) · [第 18 条 · 并列行为核对](条文补录2301.lean#L628) · [第 19 条 · 及时办理](条文补录1201.lean#L1313) · [第 20 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L120) · [第 21 条 · 阶段义务](条文补录501.lean#L808) · [第 22 条 · 义务](行为规范003.lean#L392) · [第 23 条 · 及时办理](条文补录1201.lean#L1326) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 25 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L138) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1104) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 30 条 · 并列义务](条文补录402.lean#L275) · [31](宁波市院前医疗急救服务条例.lean#L71) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L675) · [第 33 条 · 义务](行为规范003.lean#L396) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 35 条 · 首项核对权利行使](条文补录17501.lean#L222) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L181) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L198) · [第 38 条 · 义务](行为规范003.lean#L400) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 40 条 · 义务](行为规范003.lean#L404) · [第 41 条 · 各级职责](条文补录701.lean#L313) · [第 42 条 · 责任转致核对](条文补录3301.lean#L488) · [第 43 条 · 罚款区间](条文补录002.lean#L1591) · [第 44 条 · 罚款区间](条文补录002.lean#L1604) · [第 45 条 · 罚款区间](数值规则.lean#L1089) · [第 46 条 · 罚款区间](条文补录002.lean#L1623) · [第 47 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L96) · [第 48 条 · 履职行为处分核对](条文补录3401.lean#L194) · [第 49 条 · 何时开始施行](条文补录002.lean#L1636) |
| [宁波市非机动车管理条例](原文/宁波市非机动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1031) · [第 2 条 · 地域和事项](条文补录302.lean#L208) · [第 3 条 · 单独分句中的履行义务](条文补录16401.lean#L227) · [第 4 条 · 义务](行为规范003.lean#L411) · [第 5 条 · 直接负责事项](条文补录801.lean#L746) · [第 6 条 · 并列三项任务](条文补录1101.lean#L871) · [第 7 条 · 义务](行为规范003.lean#L415) · [第 8 条 · 标准规范核对](条文补录1401.lean#L858) · [第 9 条 · 另有规定转致核对](条文补录3301.lean#L502) · [第 10 条 · 登记备案要求](条文补录2401.lean#L128) · [第 11 条 · 按项核对明列禁止](条文补录9301.lean#L352) · [第 12 条 · 日数余量](条文补录002.lean#L1649) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 14 条 · 义务](行为规范003.lean#L419) · [第 15 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L55) · [第 16 条 · 并列行为核对](条文补录2301.lean#L642) · [第 17 条 · 条件义务](条文补录402.lean#L288) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 19 条 · 制定编制主体](条文补录2201.lean#L467) · [第 20 条 · 主体许可行为](条文补录901.lean#L766) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L767) · [23](宁波市非机动车管理条例.lean#L11) · [第 24 条 · 义务](行为规范003.lean#L423) · [第 25 条 · 义务](行为规范003.lean#L427) · [第 26 条 · 会同办理](条文补录1201.lean#L1339) · [第 27 条 · 主体权利行使](条文补录901.lean#L779) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 29 条 · 鼓励事项](条文补录1501.lean#L1132) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 31 条 · 同版引款前件](条文补录10201.lean#L48) · [第 32 条 · 罚款区间](条文补录002.lean#L1663) · [第 33 条 · 倍数罚款](条文补录101.lean#L830) · [第 34 条 · 列举情形之一](条文补录302.lean#L225) · [第 35 条 · 罚款区间](条文补录002.lean#L1677) · [第 36 条 · 罚款区间](数值规则.lean#L1102) · [第 37 条 · 罚款区间](条文补录002.lean#L1690) · [38](宁波市非机动车管理条例.lean#L30) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L235) · [第 40 条 · 阶段禁止](条文补录501.lean#L821) · [第 41 条 · 义务](行为规范003.lean#L431) · [第 42 条 · 何时开始施行](条文补录002.lean#L1705) |
| [宁波市非物质文化遗产保护条例](原文/宁波市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1046) · [第 2 条 · 地域和事项](条文补录302.lean#L243) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 4 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 5 条 · 义务](行为规范003.lean#L438) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L403) · [7](宁波市非物质文化遗产保护条例.lean#L11) · [第 8 条 · 清单义务适用](条文补录2001.lean#L209) · [第 9 条 · 主体许可行为](条文补录901.lean#L792) · [第 10 条 · 义务](行为规范003.lean#L442) · [第 11 条 · 阶段义务](条文补录501.lean#L834) · [第 12 条 · 制定文件](条文补录1601.lean#L818) · [13](宁波市非物质文化遗产保护条例.lean#L36) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 15 条 · 会同办理](条文补录1201.lean#L1352) · [第 16 条 · 义务](行为规范003.lean#L446) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L326) · [第 18 条 · 义务](行为规范003.lean#L450) · [第 19 条 · 义务](行为规范003.lean#L454) · [第 20 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 23 条 · 责任转致核对](条文补录3301.lean#L516) · [第 24 条 · 责令事项核对](条文补录2601.lean#L208) · [第 25 条 · 任一情形](条文补录002.lean#L1718) · [第 26 条 · 何时开始施行](条文补录002.lean#L1735) |
| [宁波市韭山列岛海洋生态自然保护区条例](原文/宁波市韭山列岛海洋生态自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1061) · [2](宁波市韭山列岛海洋生态自然保护区条例.lean#L11) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L312) · [第 4 条 · 直接负责事项](条文补录801.lean#L761) · [第 5 条 · 列举前两项归类核对](条文补录14202.lean#L45) · [第 6 条 · 义务](行为规范003.lean#L461) · [第 7 条 · 义务](行为规范003.lean#L465) · [8](宁波市韭山列岛海洋生态自然保护区条例.lean#L70) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 10 条 · 普遍禁止](条文补录701.lean#L339) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 13 条 · 制定编制主体](条文补录2201.lean#L480) · [14](宁波市韭山列岛海洋生态自然保护区条例.lean#L29) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 16 条 · 另有规定分支的适用入口](条文补录30501.lean#L74) · [第 17 条 · 罚款区间](条文补录002.lean#L1748) · [第 18 条 · 罚款区间](数值规则.lean#L1115) · [第 19 条 · 法律法规转致](条文补录1001.lean#L663) · [第 20 条 · 赔偿和致损归属核对](条文补录13701.lean#L191) · [第 21 条 · 损害赔偿的分支记录](条文补录19101.lean#L46) · [22](宁波市韭山列岛海洋生态自然保护区条例.lean#L85) · [第 23 条 · 何时开始施行](条文补录14201.lean#L864) |
| [宁波市预防和制止家庭暴力条例](原文/宁波市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8) | 37 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 3 条 · 条件义务](条文补录402.lean#L301) · [第 4 条 · 加强工作](条文补录1701.lean#L428) · [第 5 条 · 明示办理主体与职责范围](条文补录27201.lean#L51) · [第 6 条 · 职责分工事项](条文补录801.lean#L776) · [第 7 条 · 并列行为核对](条文补录2301.lean#L656) · [第 8 条 · 义务](行为规范003.lean#L472) · [第 9 条 · 村居委员会职责](条文补录701.lean#L352) · [第 10 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 11 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 12 条 · 义务](行为规范003.lean#L476) · [第 13 条 · 整句前提与履行义务](条文补录27101.lean#L28) · [第 14 条 · 义务](行为规范003.lean#L480) · [第 15 条 · 义务](行为规范003.lean#L484) · [16](宁波市预防和制止家庭暴力条例.lean#L11) · [第 17 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 18 条 · 及时办理](条文补录1201.lean#L1365) · [第 19 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [20](宁波市预防和制止家庭暴力条例.lean#L73) · [第 21 条 · 及时办理](条文补录1201.lean#L1378) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L1001) · [23](宁波市预防和制止家庭暴力条例.lean#L100) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L215) · [第 25 条 · 整句前提与履行义务](条文补录27101.lean#L45) · [第 26 条 · 及时办理](条文补录1201.lean#L1391) · [第 27 条 · 及时办理](条文补录1201.lean#L1404) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L156) · [第 29 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L1146) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L1160) · [32](宁波市预防和制止家庭暴力条例.lean#L43) · [第 33 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 34 条 · 限定方式与履行义务](条文补录13801.lean#L317) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L208) · [第 36 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 37 条 · 何时开始施行](条文补录002.lean#L1761) |
| [宁波杭州湾新区条例](原文/宁波杭州湾新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L210) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 并列原则核对](条文补录1401.lean#L871) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L220) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L301) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [7](宁波杭州湾新区条例.lean#L11) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L831) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L117) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L416) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L597) · [13](宁波杭州湾新区条例.lean#L35) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L610) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L138) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L265) · [第 18 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L327) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L283) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L301) · [第 25 条 · 适用语境与选择办理](条文补录13801.lean#L334) · [第 26 条 · 义务限定核对·行为方式](条文补录10001.lean#L159) · [第 27 条 · 推动职责核对](条文补录2801.lean#L325) · [第 28 条 · 推动职责核对](条文补录2801.lean#L338) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L844) · [30](宁波杭州湾新区条例.lean#L51) · [第 31 条 · 另有规定分支的适用入口](条文补录30501.lean#L96) · [第 32 条 · 何时开始施行](条文补录14201.lean#L878) |
| [宁波市公路养护管理条例](原文/宁波市公路养护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cdb58b740947) | 待核 | [原文第 32 行](原文/宁波市公路养护管理条例.md?plain=1#L32) · [节选 · 适用范围](条文节选.lean#L8) |
| [宁波市机动车维修业管理条例](原文/宁波市机动车维修业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0470757ed0) | 待核 | [原文第 48 行](原文/宁波市机动车维修业管理条例.md?plain=1#L48) · [节选 · 适用范围](条文节选.lean#L28) |
