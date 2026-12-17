# 淮南市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 45 件**　共归档 45 件，其中 5 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 1,442 / 1,442 个可计条号，其中 1,402 条涉及具体规则，另有 40 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [淮南市中小学校学生人身伤害事故预防与处理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8)

施行日 2011-06-01。

> 第二十三条　学生人身伤害事故经调解达成一致意见的，应当制作调解协议书，由双方当事人及调解人员签字或者盖章。

[第 23 条 · 学生人身伤害事故调解 · 查看 Lean 形式化](淮南市中小学校学生人身伤害事故预防与处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学生人身伤害事故调解。达成一致意见时制作调解协议书，双方当事人与调解人员各自签字或盖章。 -/
def settlementProcedureMet (agreement written firstSigned firstSealed secondSigned secondSealed
    mediatorSigned mediatorSealed : Bool) : Bool :=
  !agreement || (written && (firstSigned || firstSealed) && (secondSigned || secondSealed) &&
    (mediatorSigned || mediatorSealed))

theorem settlement_requires_mediator_authentication
    (written firstSigned firstSealed secondSigned secondSealed : Bool) :
    settlementProcedureMet true written firstSigned firstSealed secondSigned secondSealed false false =
      false := by
  simp [settlementProcedureMet]

example : settlementProcedureMet true true true false false true true false = true := by decide
example : settlementProcedureMet true true true false false true false false = false := by decide
```

</details>

> 第二十四条　任何单位和个人不得阻挠、干涉依法进行的学生人身伤害事故调查处理，不得侮辱、殴打、恐吓学校教职员工和学生，不得侵占、损毁学校的校舍、场地、其他教育教学和生活设施设备及财产，不得妨碍学校正常的教育教学秩序。

[第 24 条 · 依法进行的事故调查处理 · 查看 Lean 形式化](淮南市中小学校学生人身伤害事故预防与处理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法进行的事故调查处理。单位和个人不得阻挠或干涉依法进行的学生人身伤害事故调查处理。 -/
def investigationInterferenceRuleMet (lawful obstructs interferes : Bool) : Bool :=
  !lawful || (!obstructs && !interferes)

theorem interference_bars_compliance (obstructs : Bool) :
    investigationInterferenceRuleMet true obstructs true = false := by
  simp [investigationInterferenceRuleMet]

example : investigationInterferenceRuleMet true false false = true := by decide
example : investigationInterferenceRuleMet true true false = false := by decide
```

</details>

### [淮南市产品质量促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b)

索引公布日 2025-12-15，施行日 2026-02-01。

> 第二十四条　市和县、区人民政府及其有关部门应当采取下列措施，加强产品质量监测、预警和处置：
> （一）利用大数据平台，强化质量舆情研判，完善重要产品追溯体系；
> （二）加强疫苗、药品、特种设备、危险化学品等重点领域产品质量监管；
> （三）选择部分医院、学校、商场等重点场所设立缺陷产品伤害风险监测点，做好缺陷产品召回相关工作；
> （四）建立健全企业重大质量事故报告制度，依法开展质量安全事故上报、应急处置、调查处理、案件移送等工作。

[第 24 条 · 市、县、区人民政府及其有关部门的产品质量行政职责 · 查看 Lean 形式化](淮南市产品质量促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县、区人民政府及其有关部门的产品质量行政职责。利用大数据平台研判质量舆情并完善重要产品追溯体系，加强重点领域产品质量监管，选择重点场所设风险监测点并做好缺陷产品召回工作，健全重大质量事故报告制度并依法上报、应急处置、调查处理及移送案件。重点领域及场所按行政类别抽象。 -/
structure ProductQualityMeasures where
  bigDataUsedForQualityPublicOpinionAnalysis : Bool
  majorProductTraceabilityImproved : Bool
  oversightInPriorityProductSectorsStrengthened : Bool
  defectInjuryRiskSitesSetUpInSelectedKeyLocations : Bool
  defectiveProductRecallWorkCarriedOut : Bool
  majorEnterpriseAccidentReportingSystemImproved : Bool
  accidentsReportedLawfully : Bool
  emergencyResponseCarriedOutLawfully : Bool
  investigationAndHandlingConductedLawfully : Bool
  casesReferredLawfully : Bool

def accidentReportingAndResponseComplete (measures : ProductQualityMeasures) : Bool :=
  measures.majorEnterpriseAccidentReportingSystemImproved &&
    measures.accidentsReportedLawfully &&
    measures.emergencyResponseCarriedOutLawfully &&
    measures.investigationAndHandlingConductedLawfully &&
    measures.casesReferredLawfully

def productQualityMeasuresComplete (measures : ProductQualityMeasures) : Bool :=
  measures.bigDataUsedForQualityPublicOpinionAnalysis &&
    measures.majorProductTraceabilityImproved &&
    measures.oversightInPriorityProductSectorsStrengthened &&
    measures.defectInjuryRiskSitesSetUpInSelectedKeyLocations &&
    measures.defectiveProductRecallWorkCarriedOut &&
    accidentReportingAndResponseComplete measures

theorem productQualityMeasuresRequireAccidentResponse (measures : ProductQualityMeasures)
    (analysis : measures.bigDataUsedForQualityPublicOpinionAnalysis = true)
    (trace : measures.majorProductTraceabilityImproved = true)
    (oversight : measures.oversightInPriorityProductSectorsStrengthened = true)
    (monitoring : measures.defectInjuryRiskSitesSetUpInSelectedKeyLocations = true)
    (recall : measures.defectiveProductRecallWorkCarriedOut = true) :
    productQualityMeasuresComplete measures = true ↔
      accidentReportingAndResponseComplete measures = true := by
  simp [productQualityMeasuresComplete, analysis, trace, oversight, monitoring, recall]

example : productQualityMeasuresComplete
    ⟨true, true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : productQualityMeasuresComplete
    ⟨true, true, true, true, true, true, true, true, true, false⟩ = false := by decide
```

</details>

### [淮南市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0)

国家库快照版本 4028abcc612777930161285696fa15f0。

> 第二条　市人民代表大会及其常务委员会制定、修改、废止和解释法规，适用本条例。

[第 2 条 · 适用的机关和立法活动 · 查看 Lean 形式化](淮南市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用的机关和立法活动。市人大及其常委会制定、修改、废止和解释法规，适用本条例。 -/
def legislativeScope (assembly committee enact amend repeal interpret : Bool) : Bool :=
  (assembly || committee) && (enact || amend || repeal || interpret)

theorem legislativeScopeRule : legislativeScope true false false true false false = true := rfl

example : legislativeScope false true false false false true = true := by decide
example : legislativeScope false false true false false false = false := by decide
```

</details>

> 第四条　市人民代表大会依照法律规定的权限，可以就下列事项制定法规：
> （一）法律规定由市人民代表大会制定法规的事项；
> （二）属于本市的需要制定法规的特别重大事项。
> 常务委员会依照法律规定的权限，可以就下列事项制定法规：
> （一）法律规定由常务委员会制定法规的事项；
> （二）市人民代表大会按照法定程序，授权常务委员会制定法规的事项；
> （三）其他应当由常务委员会制定法规的事项。

[第 4 条 · 常委会授权立法 · 查看 Lean 形式化](淮南市人民代表大会及其常务委员会立法条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会授权立法。市人大按法定程序授权的事项，在法定权限内可由常委会制定法规。 -/
def delegatedCommitteeLegislation (withinAuthority assemblyAuthorization lawfulProcedure : Bool) : Bool :=
  withinAuthority && assemblyAuthorization && lawfulProcedure

theorem delegatedCommitteeLegislationRule : ∀ a b, delegatedCommitteeLegislation false a b = false := by intro a b; rfl

example : delegatedCommitteeLegislation true true true = true := by decide
example : delegatedCommitteeLegislation true true false = false := by decide
```

</details>

> 第五条　在市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的法规进行部分补充和修改，但是不得同该法规的基本原则相抵触。

[第 5 条 · 闭会期间部分修改 · 查看 Lean 形式化](淮南市人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间部分修改。闭会期间，常委会可以对市人大制定的法规作部分补充修改，且须与法规基本原则相容。 -/
def partialRevisionAllowed (recess assemblyLaw partialRevision principleConflict : Bool) : Bool :=
  recess && assemblyLaw && partialRevision && !principleConflict

theorem partialRevisionAllowedRule : partialRevisionAllowed false true true false = false := rfl

example : partialRevisionAllowed true true true false = true := by decide
example : partialRevisionAllowed true true true true = false := by decide
```

</details>

### [淮南市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f)

索引公布日 2022-04-11，施行日 2022-05-01。

> 第二十四条　业主依法享有的物业共用部位、共用设施设备的所有权或者使用权，建设单位和物业服务企业不得擅自处分。

[第 24 条 · 共用物业权益的擅自处分 · 查看 Lean 形式化](淮南市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共用物业权益的擅自处分。建设单位与物业服务企业对业主依法享有的共用物业所有权或使用权均受擅自处分禁令约束。 -/
inductive Actor where
  | developer | propertyServiceCompany | other

inductive CommonPropertyRight where
  | ownership | use

def unauthorizedDispositionBarred (actor : Actor)
    (ownerLawfullyHoldsRight authorized : Bool) (_right : CommonPropertyRight) : Bool :=
  let coveredActor := match actor with
    | .developer | .propertyServiceCompany => true
    | .other => false
  coveredActor && ownerLawfullyHoldsRight && !authorized

theorem bothActorsBarredWithoutAuthorization (right : CommonPropertyRight) :
    unauthorizedDispositionBarred .developer true false right = true ∧
    unauthorizedDispositionBarred .propertyServiceCompany true false right = true := by
  constructor <;> rfl

example : unauthorizedDispositionBarred .developer true false .use = true := rfl
example : unauthorizedDispositionBarred .propertyServiceCompany true true .ownership = false := rfl
```

</details>

### [淮南市保护和奖励见义勇为人员条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4)

施行日 2009-01-01。

> 第十三条　见义勇为负伤人员的医疗费、误工费等费用，依法由加害人或者责任人承担；没有加害人、责任人或者加害人、责任人没有能力承担的，由有关单位和部门按照本条例第十四条、第十五条的规定承担。
> 受益人应当对见义勇为负伤人员的医疗费、误工费等费用，依法给予适当补偿。

[第 13 条 · 见义勇为负伤相关费用的承担顺序 · 查看 Lean 形式化](淮南市保护和奖励见义勇为人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 见义勇为负伤相关费用的承担顺序。没有可承担费用的加害人或责任人时，由有关单位和部门按第十四、十五条承担。 -/
def fallbackExpenseAllocation (hasWrongdoer wrongdoerCanPay hasResponsible responsibleCanPay : Bool) :
    Bool :=
  !((hasWrongdoer && wrongdoerCanPay) || (hasResponsible && responsibleCanPay))

theorem able_responsible_party_precludes_fallback (wrongdoerCanPay : Bool) :
    fallbackExpenseAllocation false wrongdoerCanPay true true = false := by
  simp [fallbackExpenseAllocation]

example : fallbackExpenseAllocation true false false false = true := by decide
example : fallbackExpenseAllocation false false true true = false := by decide
```

</details>

> 第二十四条　市见义勇为专项基金（资金）应当用于:
> （一）表彰、奖励和抚恤、慰问见义勇为人员;
> （二）办理见义勇为牺牲或伤残人员无记名人身保险;
> （三）补助因见义勇为而伤残、牺牲、家庭生活困难的人员或者按照本条例第十四条、第十五条规定承担的医疗费、误工费等；
> （四）保护和奖励见义勇为人员需要支付的其他费用。
> 县、区见义勇为专项经费主要用于慰问、补助见义勇为生活困难人员等发生的费用。

[第 24 条 · 市见义勇为专项基金用途 · 查看 Lean 形式化](淮南市保护和奖励见义勇为人员条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市见义勇为专项基金用途。市专项基金可用于条文列明的用途及保护和奖励见义勇为人员所需的其他费用。 -/
def municipalFundPurpose (commendationOrSupport qualifyingInsurance qualifyingSubsidy
    otherNecessaryCost : Bool) : Bool :=
  commendationOrSupport || qualifyingInsurance || qualifyingSubsidy || otherNecessaryCost

theorem unrelated_expense_outside_municipal_fund_purposes (otherNecessaryCost : Bool) :
    municipalFundPurpose false false false otherNecessaryCost = otherNecessaryCost := by
  simp [municipalFundPurpose]

example : municipalFundPurpose false true false false = true := by decide
example : municipalFundPurpose false false false false = false := by decide
```

</details>

### [淮南市停车场建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498)

索引公布日 2021-04-08，施行日 2021-05-01。

> 第四条　停车场的建设管理遵循政府主导、统筹规划、市场主体、社会参与、便民高效的原则。

[第 4 条 · 停车场建设管理原则 · 查看 Lean 形式化](淮南市停车场建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车场建设管理原则。以政府主导、统筹规划、市场主体、社会参与和便民高效作为合取条件 -/
def parkingPrinciples (governmentLed coordinated marketBased publicParticipation convenientEfficient : Bool) : Bool :=
  governmentLed && coordinated && marketBased && publicParticipation && convenientEfficient

theorem parkingPrinciplesAccepts : parkingPrinciples true true true true true = true := by decide

example : parkingPrinciples true true true true true = true := by decide
example : parkingPrinciples true true true false true = false := by decide
```

</details>

### [淮南市公共资源交易管理条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850)

索引公布日 2024-12-31，施行日 2024-12-31。

> 第六条　公共资源交易中心作为公共资源集中交易场所，为公共资源交易活动提供统一规范的服务。

[第 6 条 · 公共资源交易中心提供的公共资源交易服务。 · 查看 Lean 形式化](淮南市公共资源交易管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共资源交易中心提供的公共资源交易服务。。交易中心是集中交易场所，交易服务同时具备统一性和规范性。 -/
def fulfillsTransactionCenterRole (centralizedVenue uniformService standardizedService : Bool) : Bool :=
  centralizedVenue && uniformService && standardizedService
theorem centerServiceIsStandardized (venue uniform standardized : Bool)
    (h : fulfillsTransactionCenterRole venue uniform standardized = true) :
    standardized = true := by
  cases venue <;> cases uniform <;> cases standardized <;>
    simp_all [fulfillsTransactionCenterRole]
example : fulfillsTransactionCenterRole true true true = true := rfl
example : fulfillsTransactionCenterRole true true false = false := rfl
example : fulfillsTransactionCenterRole false true true = false := rfl
```

</details>

### [淮南市公园管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152)

索引公布日 2017-11-20，施行日 2018-01-01。

> 第二十二条　在公园开展体育健身、文化娱乐等活动应当在规定的区域进行，所产生的环境噪声不得超过区域环境噪声排放标准。

[第 22 条 · 公园内体育健身、文化娱乐等活动的区域及噪声要求 · 查看 Lean 形式化](淮南市公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园内体育健身、文化娱乐等活动的区域及噪声要求。活动须在规定区域内开展，且所产生的环境噪声不得高于该区域的排放标准。以同单位的自然数表示噪声和限值。 -/
def parkActivityComplies (inDesignatedArea : Bool) (noise regionalLimit : Nat) : Bool :=
  inDesignatedArea && decide (noise ≤ regionalLimit)

theorem parkActivityAtNoiseLimitRequiresDesignatedArea (inDesignatedArea : Bool)
    (regionalLimit : Nat) :
    parkActivityComplies inDesignatedArea regionalLimit regionalLimit = true ↔
      inDesignatedArea = true := by
  simp [parkActivityComplies]

example : parkActivityComplies true 60 60 = true := by decide
example : parkActivityComplies true 61 60 = false := by decide
example : parkActivityComplies false 59 60 = false := by decide
```

</details>

### [淮南市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c)

索引公布日 2020-01-08，施行日 2020-03-01。

> 第七条　公安机关、城市管理行政执法部门应当向社会公布违法养犬、流浪犬收留的举报电话;接到举报后应当及时处理，并将处理结果告知举报人。

[第 7 条 · 养犬举报的行政处理 · 查看 Lean 形式化](淮南市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬举报的行政处理。公安机关和城市管理行政执法部门公布举报电话，接报后及时处理并告知举报人。 -/
def complaintProcedureMet (hotlinePublished received handledTimely notifiedReporter : Bool) :
    Bool :=
  hotlinePublished && (!received || (handledTimely && notifiedReporter))

theorem timely_handling_does_not_replace_notice (hotlinePublished : Bool) :
    complaintProcedureMet hotlinePublished true true false = false := by
  simp [complaintProcedureMet]

example : complaintProcedureMet true true true true = true := by decide
example : complaintProcedureMet true true true false = false := by decide
```

</details>

> 第八条　养犬人应当在犬只犬龄满三个月或者免疫间隔期届满前，及时到农业农村（畜牧兽医）部门公布的狂犬病免疫点为犬只接种狂犬病免疫疫苗，领取免疫证明。

[第 8 条 · 领取免疫证明的养犬管理条件 · 查看 Lean 形式化](淮南市养犬管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 领取免疫证明的养犬管理条件。犬龄满三个月或者免疫间隔将届满时，养犬人应到公布点履行免疫义务并领取证明 -/
def dogImmunizationCertificateDuty (keeper dogReachedThreeMonths intervalAboutToExpire officiallyAnnouncedSite certificateObtained : Bool) : Bool :=
  keeper && (dogReachedThreeMonths || intervalAboutToExpire) && officiallyAnnouncedSite && certificateObtained

theorem dogImmunizationCertificateDutyBoundary :
    dogImmunizationCertificateDuty true true true true true = true ∧ dogImmunizationCertificateDuty true true true true false = false := by decide

example : dogImmunizationCertificateDuty true true true true true = true := by decide
example : dogImmunizationCertificateDuty true true true true false = false := by decide
```

</details>

> 第九条　养犬人应当通过养犬管理服务窗口或者在线服务平台，向公安机关申请办理养犬登记。符合准养登记条件的，由公安机关办理养犬登记，核发犬牌，植入电子标识；不符合准养登记条件的，不予登记并书面说明理由。
> 犬牌的费用由财政承担，电子标识的费用由养犬人承担。

[第 9 条 · 不符合准养登记条件的申请 · 查看 Lean 形式化](淮南市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不符合准养登记条件的申请。对不符合准养登记条件的申请不予登记并书面说明理由。 -/
def ineligibleRegistrationRuleMet (eligible registered writtenReasons : Bool) : Bool :=
  eligible || (!registered && writtenReasons)

theorem ineligible_cannot_be_registered (writtenReasons : Bool) :
    ineligibleRegistrationRuleMet false true writtenReasons = false := by
  simp [ineligibleRegistrationRuleMet]

example : ineligibleRegistrationRuleMet false false true = true := by decide
example : ineligibleRegistrationRuleMet false false false = false := by decide
```

</details>

> 第二十五条　养犬人应当按照动物防疫相关规定处置犬只尸体。

[第 25 条 · 犬只死亡的处置责任 · 查看 Lean 形式化](淮南市养犬管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只死亡的处置责任。养犬人依动物防疫规定处置犬只尸体 -/
def deceasedDogDisposalCompliance (keeper dogDeceased followsAnimalPreventionRules : Bool) : Bool :=
  keeper && dogDeceased && followsAnimalPreventionRules

theorem deceasedDogDisposalComplianceBoundary :
    deceasedDogDisposalCompliance true true true = true ∧ deceasedDogDisposalCompliance true true false = false := by decide

example : deceasedDogDisposalCompliance true true true = true := by decide
example : deceasedDogDisposalCompliance true true false = false := by decide
```

</details>

### [淮南市地名管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7)

施行日 2012-02-01。

> 第十七条　按照规定程序批准的地名，以及本条例实施前经市、县（区）地名主管部门普查、补查认定，并仍在使用的地名为标准地名。

[第 17 条 · 标准地名的两类认定依据 · 查看 Lean 形式化](淮南市地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准地名的两类认定依据。按规定程序批准，或者在施行前经市、县（区）地名主管部门普查或补查认定且仍在使用。 -/
def isStandardPlaceName (approvedByProcedure recognizedBeforeImplementation stillInUse : Bool) : Bool :=
  approvedByProcedure || (recognizedBeforeImplementation && stillInUse)

theorem legacyRecognitionRequiresContinuedUse (recognizedBeforeImplementation stillInUse : Bool) :
    isStandardPlaceName false recognizedBeforeImplementation stillInUse = true ↔
      recognizedBeforeImplementation = true ∧ stillInUse = true := by
  cases recognizedBeforeImplementation <;> cases stillInUse <;> decide

example : isStandardPlaceName true false false = true := by decide
example : isStandardPlaceName false true true = true := by decide
example : isStandardPlaceName false true false = false := by decide
```

</details>

### [淮南市城市建设档案管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31)

索引公布日 2016-09-30，施行日 2017-01-01。

> 第五条　下列城市建设档案应当向市城市建设档案管理机构移交：
> （一）建设工程档案，包括工业与民用建筑、市政基础设施、公用基础设施、交通基础设施、园林建设、风景名胜建设、市容环境卫生设施建设、城市防洪、抗震、人民防空等建设工程档案；军事工程中，除军事禁区和军事管理区以外的穿越城市行政区域的地下管网（线）走向和有关隐蔽工程的位置图。
> （二）城市地下建筑物、构筑物以及供水、排水、燃气、热力、电力、通信、有线电视、工业等地下管网（线）工程档案和普查、补充测绘档案。
> （三）建设系统各专业管理部门形成的建设系统业务管理档案和业务技术档案。
> （四）有关城市规划、建设、管理的方针、政策、法规、计划方面的文件、科学研究成果和城市历史、自然、经济等方面的基础资料。
> （五）其他具有保存价值的城市建设资料。

[第 5 条 · 普通建设工程档案、建设业务档案、城市规划建设管理资料和其他城市建设资料。 · 查看 Lean 形式化](淮南市城市建设档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通建设工程档案、建设业务档案、城市规划建设管理资料和其他城市建设资料。。已列明的类别应移交市城市建设档案管理机构，其他城市建设资料按保存价值判断。 -/
inductive ArchiveClass where
  | ordinaryProject | constructionManagement | planningReference | otherCityConstruction
def transferToMunicipalArchive : ArchiveClass → Bool → Bool
  | .otherCityConstruction, preservationValue => preservationValue
  | _, _ => true
theorem managementArchivesMustTransfer (value : Bool) :
    transferToMunicipalArchive .constructionManagement value = true := rfl
example : transferToMunicipalArchive .planningReference false = true := rfl
example : transferToMunicipalArchive .otherCityConstruction false = false := rfl
example : transferToMunicipalArchive .otherCityConstruction true = true := rfl
```

</details>

### [淮南市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第五条　城市管理实行市人民政府统一领导，市、区人民政府分级负责，以区人民政府为主，部门联动的管理体制。

[第 5 条 · 城市管理的市区职责体制 · 查看 Lean 形式化](淮南市城市管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理的市区职责体制。市政府统一领导、市区分级负责、区为主并部门联动 -/
def urbanManagementResponsibilityFramework (municipalUnifiedLeadership tieredResponsibility districtPrimary agencyCoordination : Bool) : Bool :=
  municipalUnifiedLeadership && tieredResponsibility && districtPrimary && agencyCoordination

theorem urbanManagementResponsibilityFrameworkBoundary :
    urbanManagementResponsibilityFramework true true true true = true ∧ urbanManagementResponsibilityFramework true true true false = false := by decide

example : urbanManagementResponsibilityFramework true true true true = true := by decide
example : urbanManagementResponsibilityFramework true true true false = false := by decide
```

</details>

> 第二十条　城市管线管理应当达到下列要求：
> （一）新建、改建、扩建城市道路、广场，实行管线入地，其附属设施采取入室等隐蔽方式设置。但是按照设计施工规范不能入地或者现场不具备入地条件的除外；
> （二）管线设置规范，标识清晰明显，不得妨碍城市道路交通，不得影响城市道路整体景观；
> （三）管线出现脱落、断裂等，及时修复；
> （四）各类管线工程资料按照有关规定移交城建档案管理机构统一管理。

[第 20 条 · 城市道路与广场建设中的管线入地义务 · 查看 Lean 形式化](淮南市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路与广场建设中的管线入地义务。新建、改建、扩建城市道路或广场时，管线原则上入地。按规范不能入地或现场不具备条件时例外。 -/
def undergroundRequired (coveredProject standardsPermit sitePermits : Bool) : Bool :=
  coveredProject && standardsPermit && sitePermits

theorem site_infeasibility_exempts_underground_requirement (standardsPermit : Bool) :
    undergroundRequired true standardsPermit false = false := by
  simp [undergroundRequired]

example : undergroundRequired true true true = true := by decide
example : undergroundRequired true false true = false := by decide
```

</details>

> 第四十二条　已由城市管理行政执法部门行使的相对集中行政处罚权以及与之有关的行政强制权，城市管理相关部门不得再行使，但是应当依法继续履行行政管理和监督职责。

[第 42 条 · 行政处罚权相对集中后的相关部门职责 · 查看 Lean 形式化](淮南市城市管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚权相对集中后的相关部门职责。相关部门不得再行使已由城管执法部门行使的相对集中行政处罚及有关强制权，仍应依法履行管理和监督职责。 -/
def concentratedPowerRuleMet (powerConcentrated repeatedExercise management supervision : Bool) :
    Bool :=
  !powerConcentrated || (!repeatedExercise && management && supervision)

theorem continued_supervision_does_not_authorize_repeated_exercise (management : Bool) :
    concentratedPowerRuleMet true true management true = false := by
  simp [concentratedPowerRuleMet]

example : concentratedPowerRuleMet true false true true = true := by decide
example : concentratedPowerRuleMet true false true false = false := by decide
```

</details>

> 第五十三条　城市管理行政执法部门可以根据违法行为的性质和危害后果，采取不同的行政执法方式。
> 城市管理行政执法部门查处违法行为时，对情节较轻或者危害后果能够及时消除的，应当先对当事人进行教育、告诫、引导，并责令其改正；对拒不改正的，依法给予行政处罚。违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。但是法律、法规规定应当给予行政处罚的除外。

[第 53 条 · 轻微违法不处罚及其例外 · 查看 Lean 形式化](淮南市城市管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微违法不处罚及其例外。违法行为轻微、及时纠正且无危害后果的，不予行政处罚，但法律、法规规定应予处罚的除外。 -/
def minorViolationNoPenalty (minor timelyCorrection noHarm penaltyRequired : Bool) : Bool :=
  minor && timelyCorrection && noHarm && !penaltyRequired

theorem mandatory_penalty_excludes_leniency (timelyCorrection : Bool) :
    minorViolationNoPenalty true timelyCorrection true true = false := by
  simp [minorViolationNoPenalty]

example : minorViolationNoPenalty true true true false = true := by decide
example : minorViolationNoPenalty true true true true = false := by decide
```

</details>

> 第五十四条　乡镇人民政府（街道办事处）协助城市管理行政执法部门和城市管理相关部门做好城市管理宣传教育、社区服务、调查取证、文书送达、强制执行等工作。

[第 54 条 · 乡镇街道的城市管理协助责任 · 查看 Lean 形式化](淮南市城市管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇街道的城市管理协助责任。乡镇政府街道办协助主管部门开展列明工作 -/
def townshipUrbanManagementAssistance (townshipOrStreetOffice assistsResponsibleAgency publicEducation communityServices proceduralWork : Bool) : Bool :=
  townshipOrStreetOffice && assistsResponsibleAgency && (publicEducation || communityServices || proceduralWork)

theorem townshipUrbanManagementAssistanceBoundary :
    townshipUrbanManagementAssistance true true true true true = true ∧ townshipUrbanManagementAssistance true false true true true = false := by decide

example : townshipUrbanManagementAssistance true true true true true = true := by decide
example : townshipUrbanManagementAssistance true false true true true = false := by decide
```

</details>

> 第六十一条　参与城市管理的企业、其他组织，不履行或者不正确履行城市管理合同约定的义务，应当承担相应的法律责任。

[第 61 条 · 参与企业组织的违约责任 · 查看 Lean 形式化](淮南市城市管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参与企业组织的违约责任。参与城市管理的企业和其他组织未履行或不正确履行合同约定义务承担相应法律责任 -/
def urbanManagementContractLiability (enterpriseOrOrganization participatesInUrbanManagement nonperformance improperPerformance : Bool) : Bool :=
  enterpriseOrOrganization && participatesInUrbanManagement && (nonperformance || improperPerformance)

theorem urbanManagementContractLiabilityBoundary :
    urbanManagementContractLiability true true true true = true ∧ urbanManagementContractLiability true false true true = false := by decide

example : urbanManagementContractLiability true true true true = true := by decide
example : urbanManagementContractLiability true false true true = false := by decide
```

</details>

### [淮南市学前教育管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d)

施行日 2012-02-01。

> 第三十六条　违反本条例第十六条规定，瞒报、延报食物中毒、传染病流行等突发性事件的，由教育行政部门和有关行政部门依据有关法律、法规进行行政处罚，并对直接负责的主管人员和其他责任人员，依法给予行政处分。

[第 36 条 · 第十六条报告义务违反的行政后果 · 查看 Lean 形式化](淮南市学前教育管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条报告义务违反的行政后果。以第十六条是否适用为输入，抽象建模瞒报或延报情形下的行政处罚与责任人员行政处分。 -/
inductive ReportingConduct where
  | compliant | concealed | delayed

inductive AdministrativeConsequence where
  | statutoryPenaltyByEducationAndRelevantAuthorities
  | statutoryDisciplineForDirectlyResponsiblePersonnel

def reportingConsequences (coveredByArticle16 : Bool) (conduct : ReportingConduct) :
    List AdministrativeConsequence :=
  match coveredByArticle16, conduct with
  | true, .concealed | true, .delayed =>
      [.statutoryPenaltyByEducationAndRelevantAuthorities,
       .statutoryDisciplineForDirectlyResponsiblePersonnel]
  | _, _ => []

theorem bothReportingBreachesTriggerConsequences :
    (reportingConsequences true .concealed).length = 2 ∧
    (reportingConsequences true .delayed).length = 2 := by
  constructor <;> rfl

example : reportingConsequences true .delayed =
    [.statutoryPenaltyByEducationAndRelevantAuthorities,
     .statutoryDisciplineForDirectlyResponsiblePersonnel] := rfl
example : reportingConsequences true .compliant = [] := rfl
```

</details>

### [淮南市寿州古城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第十九条　科学规划建设寿州古城内外道路交通设施，逐步改善寿州古城内和古城周边道路交通状况。寿县人民政府公安机关交通管理部门应当会同住建、旅游等部门优化古城内外交通线路，设置旅游专用通道，对进入寿州古城范围内的机动车辆实行限制通行、禁止通行等措施；限制通行、禁止通行的具体规定由寿县人民政府另行制定，并向社会公布。

[第 19 条 · 寿州古城内外道路交通规划与交通措施职责 · 查看 Lean 形式化](淮南市寿州古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 寿州古城内外道路交通规划与交通措施职责。科学规划建设交通设施并逐步改善交通状况。公安交管部门会同住建、旅游等部门优化线路、设置旅游专用通道，对进入古城的机动车采取限制或禁止通行等措施。具体规定由寿县人民政府另行制定并向社会公布。 -/
structure AncientCityTransportDuties where
  facilitiesScientificallyPlannedAndBuilt : Bool
  roadTrafficGraduallyImproved : Bool
  routesOptimizedJointlyByTrafficHousingTourismAndOtherDepartments : Bool
  dedicatedTouristPassageEstablished : Bool
  entryMeasuresTakenForMotorVehicles : Bool
  separateRulesMadeByShouCountyGovernment : Bool
  rulesAnnouncedToPublic : Bool

def separateTrafficRulesComplete (duties : AncientCityTransportDuties) : Bool :=
  duties.separateRulesMadeByShouCountyGovernment && duties.rulesAnnouncedToPublic

def ancientCityTransportDutiesMet (duties : AncientCityTransportDuties) : Bool :=
  duties.facilitiesScientificallyPlannedAndBuilt &&
    duties.roadTrafficGraduallyImproved &&
    duties.routesOptimizedJointlyByTrafficHousingTourismAndOtherDepartments &&
    duties.dedicatedTouristPassageEstablished &&
    duties.entryMeasuresTakenForMotorVehicles &&
    separateTrafficRulesComplete duties

theorem separateTrafficRulesRequirePublicAnnouncement (duties : AncientCityTransportDuties)
    (made : duties.separateRulesMadeByShouCountyGovernment = true) :
    separateTrafficRulesComplete duties = true ↔ duties.rulesAnnouncedToPublic = true := by
  simp [separateTrafficRulesComplete, made]

example : ancientCityTransportDutiesMet ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : ancientCityTransportDutiesMet ⟨true, true, true, true, true, true, false⟩ = false := by decide
```

</details>

### [淮南市拥军优属条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362)

施行日 2014-01-01。

> 第一条　为了做好拥军优属工作，增进军政军民团结，维护优抚对象的合法权益，根据《中华人民共和国国防法》、《中华人民共和国兵役法》、《军人抚恤优待条例》、《烈士褒扬条例》和《退役士兵安置条例》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。维护优抚对象合法权益与增进军政军民团结均为明示目的。 -/
def statedSupportPurpose (protectRights strengthenUnity : Bool) : Bool :=
  protectRights || strengthenUnity

theorem statedSupportPurposeRule : statedSupportPurpose true false = true := rfl

example : statedSupportPurpose false true = true := by decide
example : statedSupportPurpose false false = false := by decide
```

</details>

> 第五条　春节和建军节期间，各级人民政府应当广泛开展拥军优属活动，不断增强全民国防观念，培育拥军优属的良好社会风尚。

[第 5 条 · 政府活动时点 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府活动时点。春节或建军节期间，各级政府应广泛开展拥军优属活动。 -/
def organizeSupportEvents (springFestival armyDay : Bool) : Bool :=
  springFestival || armyDay

theorem organizeSupportEventsRule : organizeSupportEvents false true = true := rfl

example : organizeSupportEvents true false = true := by decide
example : organizeSupportEvents false false = false := by decide
```

</details>

> 第九条　对部队作战、战备、训练、营房建设等所需用地，国土资源等有关部门应当按照规定及时办理审批手续、减免有关费用。

[第 9 条 · 用地审批程序 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用地审批程序。符合所需用地条件时由相关部门按规定及时审批。 -/
def timelyLandApproval (requiredLand meetsRules : Bool) : Bool :=
  requiredLand && meetsRules

theorem timelyLandApprovalRule : ∀ b, timelyLandApproval false b = false := by intro b; rfl

example : timelyLandApproval true true = true := by decide
example : timelyLandApproval true false = false := by decide
```

</details>

> 第十一条　军用车辆在各公共场所停车场（点）停车，在收费公路、桥梁、渡口、隧道通行，除国家法律、法规规定外，免收停车费、通行费。

[第 11 条 · 停车和通行费 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车和通行费。军用车辆在列明的停车或通行场所适用费用免收规则，国家法律法规有规定的除外。 -/
def vehicleFeeExempt (militaryVehicle listedSite nationalException : Bool) : Bool :=
  militaryVehicle && listedSite && !nationalException

theorem vehicleFeeExemptRule : vehicleFeeExempt true true true = false := rfl

example : vehicleFeeExempt true true false = true := by decide
example : vehicleFeeExempt true true true = false := by decide
```

</details>

> 第十三条　家居农村的烈士遗属、因公牺牲军人遗属、病故军人遗属、在乡复员军人、残疾军人、带病回乡退伍军人按照有关规定标准享受优待金。

[第 13 条 · 农村优待金 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村优待金。农村居住的列明对象依规定标准享受优待金。 -/
def ruralAllowance (ruralHome listedBeneficiary : Bool) : Bool :=
  ruralHome && listedBeneficiary

theorem ruralAllowanceRule : ∀ b, ruralAllowance false b = false := by intro b; rfl

example : ruralAllowance true true = true := by decide
example : ruralAllowance false true = false := by decide
```

</details>

> 第十四条　现役军人、残疾军人持证免费乘坐市内公共汽车,持证免费游览参观经营性的公园、景点、纪念馆、博物馆、艺术馆等。

[第 14 条 · 持证免费使用 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 持证免费使用。现役军人或残疾军人持证可免费乘坐市内公共汽车或参观列明经营性场所。 -/
def freeCertifiedAccess (activeDuty disabledVeteran certified listedService : Bool) : Bool :=
  (activeDuty || disabledVeteran) && certified && listedService

theorem freeCertifiedAccessRule : freeCertifiedAccess false true true true = true := rfl

example : freeCertifiedAccess true false true true = true := by decide
example : freeCertifiedAccess true false false true = false := by decide
```

</details>

> 第十五条　火车站和公路长途客运站应当设立现役军人、残疾军人售票窗口和候车室（区），或者设置标志，实行优先购票、优先乘车；对残疾军人，凭证按照规定减价售票。

[第 15 条 · 客运站减价售票 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客运站减价售票。在列明车站，对持证残疾军人按规定减价售票。 -/
def stationFareReduction (listedStation disabledVeteran certified : Bool) : Bool :=
  listedStation && disabledVeteran && certified

theorem stationFareReductionRule : stationFareReduction true true false = false := rfl

example : stationFareReduction true true true = true := by decide
example : stationFareReduction true true false = false := by decide
```

</details>

> 第十七条　烈士、因公牺牲军人、病故军人遗属中的孤老、孤儿，残疾军人、复员军人中的孤老，由当地光荣院、福利院供养。

[第 17 条 · 供养对象范围 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供养对象范围。列明遗属中的孤老、孤儿及列明军人中的孤老由当地光荣院、福利院供养。 -/
def institutionalSupport (listedSurvivor listedVeteran isolatedElder orphan : Bool) : Bool :=
  (listedSurvivor && (isolatedElder || orphan)) || (listedVeteran && isolatedElder)

theorem institutionalSupportRule : institutionalSupport false true true false = true := rfl

example : institutionalSupport true false false true = true := by decide
example : institutionalSupport false true false true = false := by decide
```

</details>

> 第二十三条　退出现役的一级至六级残疾军人在参加城镇职工基本医疗保险的基础上享受医疗补助，其医疗费用按照国家、省、市的有关规定予以保障。
> 退出现役的七级至十级残疾军人旧伤复发的医疗费用，已经参加工伤保险的，由工伤保险基金支付。未参加工伤保险的，有工作单位的由工作单位解决；没有工作单位或者所在单位无力解决的，由其户籍所在地的县、区民政部门从优抚对象医疗补助资金中解决。旧伤复发以外的医疗费用，由县、区民政部门按照规定给予补助。

[第 23 条 · 工伤保险基金支付 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工伤保险基金支付。退役七至十级残疾军人旧伤复发且参加工伤保险的，费用由基金支付。 -/
def injuryFundPayer (retired : Bool) (grade : Nat) (oldInjury insured : Bool) : Bool :=
  retired && decide (7 ≤ grade ∧ grade ≤ 10) && oldInjury && insured

theorem injuryFundPayerRule : injuryFundPayer true 7 true true = true := by decide

example : injuryFundPayer true 10 true true = true := by decide
example : injuryFundPayer true 6 true true = false := by decide
```

</details>

> 第二十四条　退出现役的七级至十级残疾军人、享受抚恤金或者定期定量生活补助的优抚对象，在城镇就业的，参加城镇职工基本医疗保险，按照规定缴费，所在单位确有困难的，户籍所在地的县、区人民政府应当通过多种渠道筹资帮助其参加城镇职工基本医疗保险；不属于城镇职工基本医疗保险范围的，按照有关规定参加城镇居民基本医疗保险或者新型农村合作医疗，参保资金由优抚对象户籍所在地的县、区民政部门通过城乡医疗救助资金等帮助解决。
> 前款对象参加城镇职工基本医疗保险、城镇居民基本医疗保险或者新型农村合作医疗，医疗费用中个人负担部分较重的，按照省、市有关规定享受城乡医疗救助和医疗补助。

[第 24 条 · 参保筹资职责 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参保筹资职责。列明优抚对象在城镇就业且单位确有困难时，户籍地县区政府筹资协助参加职工医保。 -/
def countyEnrollmentHelp (listedBeneficiary urbanEmployment employerDifficulty : Bool) : Bool :=
  listedBeneficiary && urbanEmployment && employerDifficulty

theorem countyEnrollmentHelpRule : countyEnrollmentHelp true true false = false := rfl

example : countyEnrollmentHelp true true true = true := by decide
example : countyEnrollmentHelp true false true = false := by decide
```

</details>

> 第二十五条　优抚对象持《淮南市重点优抚对象医疗证》在定点医疗机构优先就医，并按照市有关规定享受减免医疗费用的待遇。

[第 25 条 · 定点机构费用优待 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定点机构费用优待。优抚对象在定点机构持规定证件，按市有关规定享受费用减免。 -/
def designatedFeeBenefit (beneficiary designatedProvider holdsCertificate : Bool) : Bool :=
  beneficiary && designatedProvider && holdsCertificate

theorem designatedFeeBenefitRule : designatedFeeBenefit true true false = false := rfl

example : designatedFeeBenefit true true true = true := by decide
example : designatedFeeBenefit true false true = false := by decide
```

</details>

> 第二十七条　市人民政府成立部队离退休干部接收和退役士兵安置领导小组，领导小组办公室具体负责办理接收和安置工作。发展改革、人力资源和社会保障、公安、财政、教育等部门应当协助做好接收和安置工作。
> 接收安置退役士兵所需经费，列入财政预算。

[第 27 条 · 预算列支 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L156)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预算列支。接收安置退役士兵所需经费列入财政预算。 -/
def placementExpenseBudget (placementExpense necessary : Bool) : Bool :=
  placementExpense && necessary

theorem placementExpenseBudgetRule : ∀ b, placementExpenseBudget false b = false := by intro b; rfl

example : placementExpenseBudget true true = true := by decide
example : placementExpenseBudget true false = false := by decide
```

</details>

> 第二十九条　建立以扶持就业为主，发给退役金后自主就业、政府安排工作、国家供养、退休以及继续完成学业等多种方式相结合、城乡一体化的退役士兵安置制度。完善创业就业、社会保险、职业技能培训、教育等优惠政策，促进退役士兵自主创业和参与劳动力市场竞争就业。

[第 29 条 · 安置制度方式 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L170)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安置制度方式。发给退役金后自主就业和政府安排工作均属安置方式。 -/
def enumeratedPlacement (selfEmploymentAfterPayment governmentPlacement : Bool) : Bool :=
  selfEmploymentAfterPayment || governmentPlacement

theorem enumeratedPlacementRule : enumeratedPlacement false true = true := rfl

example : enumeratedPlacement true false = true := by decide
example : enumeratedPlacement false false = false := by decide
```

</details>

> 第三十一条　市部队离退休干部接收和退役士兵安置领导小组办公室负责对退役士兵进行职业教育和技能培训，提高退役士兵文化知识水平和技能素质，促进退役士兵通过市场化方式实现就业。

[第 31 条 · 职业教育及技能培训职责 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L183)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业教育及技能培训职责。市有关领导小组办公室负责对退役士兵提供职业教育和技能培训。 -/
def officeTrainingDuty (retiredSoldier vocationalEducation skillsTraining : Bool) : Bool :=
  retiredSoldier && (vocationalEducation || skillsTraining)

theorem officeTrainingDutyRule : officeTrainingDuty true true false = true := rfl

example : officeTrainingDuty true false true = true := by decide
example : officeTrainingDuty false true true = false := by decide
```

</details>

> 第三十四条　现役军人死亡的，县、区民政部门向其家属发放一次性抚恤金；获得荣誉称号或者立功的烈士、因公牺牲军人、病故军人，按照奖励等级，增发一次性抚恤金。

[第 34 条 · 一次性抚恤金发放 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L196)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一次性抚恤金发放。现役军人死亡时，县区民政部门向家属发放一次性抚恤金。 -/
def oneTimeFamilyPension (activeDutyDeath familyRecipient : Bool) : Bool :=
  activeDutyDeath && familyRecipient

theorem oneTimeFamilyPensionRule : ∀ b, oneTimeFamilyPension false b = false := by intro b; rfl

example : oneTimeFamilyPension true true = true := by decide
example : oneTimeFamilyPension true false = false := by decide
```

</details>

> 第三十八条　违反本条例第二十六条第二款规定，拖欠、截留、挪用优抚经费，侵犯部队、军人和优抚对象合法权益的，由有关部门依法追究责任；造成损失的，依法责令赔偿。

[第 38 条 · 损失赔偿 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L209)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损失赔偿。违反所引规定侵害合法权益并造成损失的，依法责令赔偿。 -/
def compensationOrder (coveredViolation rightsInfringed loss : Bool) : Bool :=
  coveredViolation && rightsInfringed && loss

theorem compensationOrderRule : compensationOrder false true true = false := rfl

example : compensationOrder true true true = true := by decide
example : compensationOrder true true false = false := by decide
```

</details>

> 第三十九条　违反本条例第三十三条规定，拒绝接收安置退出现役的军人，未依法与退役士兵签订劳动合同或者聘用合同，与残疾退役士兵解除劳动关系或者人事关系的，由市、县、区民政部门责令限期改正；逾期不改正的，对国家机关、社会团体、事业单位主要负责人和直接责任人员依法给予处分，对企业按照涉及退役士兵人数乘以上年度城镇职工平均工资十倍的金额处以罚款，并对接收单位及其主要负责人予以通报批评。

[第 39 条 · 接收单位企业罚款 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接收单位企业罚款。相应违法接收单位属企业且逾期未改正时，罚款为人数、上年城镇职工平均工资与十的乘积。 -/
def enterprisePlacementFine (amount affected averageWage : Nat) (enterprise overdue : Bool) : Bool :=
  decide (amount = affected * averageWage * 10) && enterprise && overdue

theorem enterprisePlacementFineRule : enterprisePlacementFine 100 1 10 true false = false := by decide

example : enterprisePlacementFine 200 2 10 true true = true := by decide
example : enterprisePlacementFine 20 2 10 true true = false := by decide
```

</details>

> 第四十条　本条例所称优抚对象，是指中国人民解放军和中国人民武装警察部队的现役军人、退出现役的残疾军人、复员军人、退伍军人、烈士遗属、因公牺牲军人遗属、病故军人遗属、现役军人家属。
> 本条例所称家属、遗属，是指现役军人、烈士、因公牺牲军人、病故军人的父母、配偶、子女，依靠军人生活的十八周岁以下的弟妹，以及军人自幼曾依靠其抚养长大现在又必须依靠军人生活的其他亲属。

[第 40 条 · 未成年弟妹 · 查看 Lean 形式化](淮南市拥军优属条例.lean#L235)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年弟妹。依靠军人生活且未满十八周岁的弟妹属于所称家属、遗属。 -/
def dependentYoungerSibling (dependent youngerSibling : Bool) (age : Nat) : Bool :=
  dependent && youngerSibling && decide (age < 18)

theorem dependentYoungerSiblingRule : dependentYoungerSibling false true 17 = false := rfl

example : dependentYoungerSibling true true 17 = true := by decide
example : dependentYoungerSibling true true 18 = false := by decide
```

</details>

### [淮南市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第十四条　鼓励无偿献血和自愿捐献造血干细胞、遗体或者遗体器官，对捐献者及其配偶和直系亲属在临床用血、造血干细胞移植等方面，依法给予优先或者优惠待遇。

[第 14 条 · 条文列明的优先或者优惠待遇对象的关系范围。 · 查看 Lean 形式化](淮南市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文列明的优先或者优惠待遇对象的关系范围。。以存在符合法定范围的捐献者为前提，捐献者本人、配偶和直系亲属属于条文所列对象。具体待遇仍须依法确定。 -/
inductive RelationshipToDonor where
  | donor | spouse | linealRelative | other
def withinListedTreatmentGroup (qualifyingDonor : Bool) : RelationshipToDonor → Bool
  | .other => false
  | _ => qualifyingDonor
theorem donorSpouseWithinListedGroup :
    withinListedTreatmentGroup true .spouse = true := rfl
example : withinListedTreatmentGroup true .linealRelative = true := rfl
example : withinListedTreatmentGroup true .other = false := rfl
example : withinListedTreatmentGroup false .donor = false := rfl
```

</details>

### [淮南市机动车和非道路移动机械排放污染防治条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26)

索引公布日 2021-01-11，施行日 2021-03-01。

> 第十条　本市行政区域内可能发生重污染天气时，市人民政府应当依据重污染天气的预警等级，启动应急预案，根据应急需要可以采取限制部分机动车行驶、禁止部分非道路移动机械使用等应急措施，并向社会公布。

[第 10 条 · 本市可能发生重污染天气时市人民政府的应急程序。 · 查看 Lean 形式化](淮南市机动车和非道路移动机械排放污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市可能发生重污染天气时市人民政府的应急程序。。预案启动遵循预警等级。根据应急需要，可以采取部分机动车限行、部分非道路移动机械禁用等措施。采取的措施应向社会公布。 -/
def followsPollutionResponseProcedure
    (localHeavyPollutionPossible planActivatedByWarningLevel measuresAdopted emergencyNeed publicNotice : Bool) :
    Bool :=
  !localHeavyPollutionPossible ||
    (planActivatedByWarningLevel && (!measuresAdopted || (emergencyNeed && publicNotice)))
theorem adoptedMeasuresRequirePublicNotice (activated needed published : Bool)
    (h : followsPollutionResponseProcedure true activated true needed published = true) :
    published = true := by
  cases activated <;> cases needed <;> cases published <;>
    simp_all [followsPollutionResponseProcedure]
example : followsPollutionResponseProcedure true true true true true = true := rfl
example : followsPollutionResponseProcedure true true true true false = false := rfl
example : followsPollutionResponseProcedure true true false false false = true := rfl
example : followsPollutionResponseProcedure true false false false false = false := rfl
```

</details>

### [淮南市法治宣传教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d)

施行日 2015-12-01。

> 第二十九条　司法行政部门每年委托第三方对重点单位普法责任落实情况进行评估，评估结果报同级人民政府，并向社会公布。

[第 29 条 · 重点单位普法责任评估 · 查看 Lean 形式化](淮南市法治宣传教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点单位普法责任评估。司法行政部门每年委托第三方评估重点单位普法责任落实情况，并将结果报同级人民政府及向社会公布。 -/
def annualAssessmentComplete (thirdPartyCommissioned
    keyUnitsAssessed reportedToSameLevelGovernment publiclyReleased : Bool) : Bool :=
  thirdPartyCommissioned && keyUnitsAssessed && reportedToSameLevelGovernment && publiclyReleased

theorem omittingPublicationFails (commissioned assessed reported : Bool) :
    annualAssessmentComplete commissioned assessed reported false = false := by
  simp [annualAssessmentComplete]

example : annualAssessmentComplete true true true true = true := rfl
example : annualAssessmentComplete true true false true = false := rfl
```

</details>

### [淮南市消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38)

索引公布日 2021-12-29，施行日 2022-03-01。

> 第四条　各级消防安全委员会定期召开会议，协调解决本行政区域消防工作中的重大问题，督促成员单位落实消防安全管理责任，组织开展消防安全专项治理、消防工作考核等工作。

[第 4 条 · 委员会会议与协调督促 · 查看 Lean 形式化](淮南市消防安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委员会会议与协调督促。消防安全委员会定期召开会议，并承担重大问题协调和责任落实督促工作 -/
def committeeCoordination (isCommittee regularMeetings coordinatesMajorIssues supervisesMembers : Bool) : Bool :=
  isCommittee && regularMeetings && coordinatesMajorIssues && supervisesMembers

theorem committeeCoordinationAccepts : committeeCoordination true true true true = true := by decide

example : committeeCoordination true true true true = true := by decide
example : committeeCoordination true false true true = false := by decide
```

</details>

> 第九条　任何单位和个人都有依法维护消防安全、保护消防设施、预防火灾、报告火警的义务；有权投诉、举报消防安全违法行为，有权检举、控告负有消防安全管理职责的部门及其工作人员的违法失职行为。

[第 9 条 · 投诉举报和检举控告 · 查看 Lean 形式化](淮南市消防安全管理规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报和检举控告。单位或个人可投诉举报消防安全违法，亦可检举控告主管部门或工作人员的违法失职 -/
def reportingRight (unitOrPerson fireSafetyViolation regulatorMisconduct : Bool) : Bool :=
  unitOrPerson && (fireSafetyViolation || regulatorMisconduct)

theorem reportingRightAccepts : reportingRight true false true = true := by decide

example : reportingRight true false true = true := by decide
example : reportingRight true false false = false := by decide
```

</details>

> 第十条　县、区人民政府改造老旧小区、城中村等区域时，应当同步建设公共消防设施。暂未列入改造且公共消防设施不能满足消防安全需要的，应当采取下列消防安全措施：
> （一）开辟消防通道并保持畅通；
> （二）设置消防水源，配置消防水枪、水带和灭火器等消防设备；
> （三）更新、改造老旧电气线路，安装电气安全保护装置；
> 建立微型消防站，并逐步配备小型消防车或者消防摩托车；
> （五）新建、改建电动车集中停放场所，完善配套充电设施。
> 前款规定区域的村（居）民委员会应当组织开展消防安全区域联防工作。

[第 10 条 · 改造项目的同步建设责任 · 查看 Lean 形式化](淮南市消防安全管理规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改造项目的同步建设责任。县区人民政府改造条文所列区域时应当同步安排公共消防设施建设 -/
def simultaneousConstructionDuty (countyOrDistrictGovernment coveredArea renovation : Bool) : Bool :=
  countyOrDistrictGovernment && coveredArea && renovation

theorem simultaneousConstructionDutyAccepts : simultaneousConstructionDuty true true true = true := by decide

example : simultaneousConstructionDuty true true true = true := by decide
example : simultaneousConstructionDuty true true false = false := by decide
```

</details>

> 第十二条　住宿与生产、储存、经营合用场所住宿部分与其他部分应当按照规定采取必要的防火分隔和设置消防设施，不符合消防安全要求的不得居住。
> 禁止在住宿与生产、储存、经营合用场所生产、储存、使用易燃易爆物品。

[第 12 条 · 合用场所的居住限制 · 查看 Lean 形式化](淮南市消防安全管理规定.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合用场所的居住限制。仅取住宿与生产、储存、经营合用时的居住限制。消防安全要求是否满足由外部核实。 -/
def residenceRestriction (mixedUse meetsFireRequirements : Bool) : Bool :=
  mixedUse && !meetsFireRequirements

theorem residenceRestrictionIff (m f : Bool) :
    residenceRestriction m f = true ↔ m = true ∧ f = false := by
  cases m <;> cases f <;> decide

example : residenceRestriction true false = true := rfl
example : residenceRestriction true true = false := rfl
example : residenceRestriction false false = false := rfl
```

</details>

> 第十五条　物业服务企业发现管理区域内共用消防设施损坏，需要动用专项维修资金进行维修、更新和改造的，按照相关规定办理。

[第 15 条 · 专项维修资金办理程序 · 查看 Lean 形式化](淮南市消防安全管理规定.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项维修资金办理程序。物业服务企业发现共用消防设施损坏并需专项维修资金维修更新改造时，依相关规定办理 -/
def maintenanceFundProcedure (propertyServiceProvider sharedFacilitiesDamaged needsSpecialFunds : Bool) : Bool :=
  propertyServiceProvider && sharedFacilitiesDamaged && needsSpecialFunds

theorem maintenanceFundProcedureAccepts : maintenanceFundProcedure true true true = true := by decide

example : maintenanceFundProcedure true true true = true := by decide
example : maintenanceFundProcedure true true false = false := by decide
```

</details>

> 第十六条　未实行物业服务的住宅小区，应当由其所在地的乡镇人民政府、街道办事处负责组织落实消防安全管理责任。

[第 16 条 · 无物业住宅小区的组织责任 · 查看 Lean 形式化](淮南市消防安全管理规定.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无物业住宅小区的组织责任。住宅小区未实行物业服务时，其所在地乡镇人民政府或街道办事处负责组织落实管理责任 -/
def localOrganizationDuty (residential propertyService competentLocalOffice : Bool) : Bool :=
  residential && !propertyService && competentLocalOffice

theorem localOrganizationDutyAccepts : localOrganizationDuty true false true = true := by decide

example : localOrganizationDuty true false true = true := by decide
example : localOrganizationDuty true true true = false := by decide
```

</details>

> 第二十六条　本规定所称电动车，是指以电池为能量来源或者辅助能量来源，将电能转化为机械能的车辆，包括电动自行车、电动摩托车以及低速电动三轮、四轮车，电动汽车除外。

[第 26 条 · 电动车定义和电动汽车例外 · 查看 Lean 形式化](淮南市消防安全管理规定.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动车定义和电动汽车例外。以电池作动力或辅助动力并将电能转化为机械能的车辆纳入定义，排除电动汽车 -/
def electricVehicleDefinition (vehicle usesBattery convertsEnergy electricCar : Bool) : Bool :=
  vehicle && usesBattery && convertsEnergy && !electricCar

theorem electricVehicleDefinitionAccepts : electricVehicleDefinition true true true false = true := by decide

example : electricVehicleDefinition true true true false = true := by decide
example : electricVehicleDefinition true true true true = false := by decide
```

</details>

### [淮南市燃放烟花爆竹管理规定](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f610b6a612bc)

索引公布日 2018-10-18，施行日 2019-01-01。

> 第一条　为了加强燃放烟花爆竹安全管理，改善环境质量，保障公共安全和公民人身、财产的安全，根据国务院《烟花爆竹安全管理条例》等有关法律、行政法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。公共安全保障与环境质量改善属于明示立法目的。 -/
def fireworksPurpose (publicSafety environmentalQuality : Bool) : Bool :=
  publicSafety || environmentalQuality

theorem fireworksPurposeRule : fireworksPurpose true false = true := rfl

example : fireworksPurpose false true = true := by decide
example : fireworksPurpose false false = false := by decide
```

</details>

> 第二条　本规定适用于本市行政区域内燃放烟花爆竹及其相关安全监督管理工作。
> 举办焰火晚会以及其他大型焰火燃放活动，适用有关法律、行政法规的规定。

[第 2 条 · 一般适用范围 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般适用范围。市域内一般燃放及相关监督管理适用本规定，大型焰火活动另依有关法律、行政法规办理。 -/
def ordinaryMunicipalScope (withinCity discharge supervision largeDisplay : Bool) : Bool :=
  withinCity && (discharge || supervision) && !largeDisplay

theorem ordinaryMunicipalScopeRule : ordinaryMunicipalScope true true false false = true := rfl

example : ordinaryMunicipalScope true false true false = true := by decide
example : ordinaryMunicipalScope true true false true = false := by decide
```

</details>

> 第五条　机关、企业事业单位、社会团体和其他组织，是本单位燃放烟花爆竹安全管理的责任主体，应当组织开展燃放烟花爆竹安全管理宣传教育，做好本单位燃放烟花爆竹安全管理工作。
> 居民委员会、村民委员会、业主委员会、物业服务企业应当加强燃放烟花爆竹管理的日常宣传、引导、监督，及时劝阻、报告违反规定燃放烟花爆竹行为。
> 提供庆典、婚庆、殡仪等服务的经营者和宾馆、酒店等单位，应当提前告知服务对象禁止燃放烟花爆竹的规定，并对违反规定燃放烟花爆竹的行为及时劝阻、报告。
> 国家工作人员应当模范遵守燃放烟花爆竹安全管理的法律、法规和本市有关规定。

[第 5 条 · 经营者提前告知 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者提前告知。列明服务经营者、宾馆或酒店应提前向服务对象告知禁放规定。 -/
def advanceNoticeDuty (eventProvider lodgingProvider serviceRecipient : Bool) : Bool :=
  (eventProvider || lodgingProvider) && serviceRecipient

theorem advanceNoticeDutyRule : advanceNoticeDuty true false true = true := rfl

example : advanceNoticeDuty false true true = true := by decide
example : advanceNoticeDuty false false true = false := by decide
```

</details>

> 第六条　广播、电视、报刊、网络等媒体应当开展燃放烟花爆竹安全管理和移风易俗的公益宣传。
> 学校和未成年人的监护人应当加强对学生、未成年人燃放烟花爆竹安全的教育和监管。

[第 6 条 · 媒体公益宣传 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体公益宣传。广播、电视、报刊及网络媒体承担本条公益宣传义务。 -/
def mediaPublicityDuty (radio television press onlineMedia : Bool) : Bool :=
  radio || television || press || onlineMedia

theorem mediaPublicityDutyRule : mediaPublicityDuty false false true false = true := rfl

example : mediaPublicityDuty false false false true = true := by decide
example : mediaPublicityDuty false false false false = false := by decide
```

</details>

> 第七条　田家庵区、谢家集区、八公山区、大通区行政区域内禁止燃放烟花爆竹。
> 寿县、凤台县、潘集区人民政府应当确定并公布禁止或者限制燃放烟花爆竹的区域、时间。毛集社会发展综合实验区禁止或者限制燃放烟花爆竹的区域、时间由其管理委员会报请市人民政府决定后公布。

[第 7 条 · 公布职责 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公布职责。寿县、凤台县与潘集区政府应确定并公布相关区域和时间。 -/
def countyPublicationDuty (shouCounty fengtaiCounty panjiDistrict : Bool) : Bool :=
  shouCounty || fengtaiCounty || panjiDistrict

theorem countyPublicationDutyRule : countyPublicationDuty false false true = true := rfl

example : countyPublicationDuty false true false = true := by decide
example : countyPublicationDuty false false false = false := by decide
```

</details>

> 第八条　禁止燃放烟花爆竹区域外，下列地点禁止燃放烟花爆竹：
> （一）国家机关、人民团体和广播电台、电视台等重要新闻单位；
> （二）火车站、汽车站、码头等交通枢纽以及铁路线路安全保护区；
> （三）商场（超市）、影剧院、旅游景区、公园等人员密集的公共场所；
> （四）教育、科研、医疗等单位和养老机构、儿童福利院；
> （五）博物馆、图书馆、档案馆、文物保护单位；
> （六）经营性墓地、陵园；
> （七）重要军事设施保护区；
> （八）企业生产经营场所、物资储存仓库；
> （九）山林、苗圃等重点防火区；
> （十）生产、储存、经营易燃易爆物品、民用爆炸物品、化学危险品的场所，加油（气）站、输气（油）管线、输变电设施安全保护区；
> （十一）高层建筑、停车场（库）；
> （十二）市人民政府和县、区人民政府规定的其他地点。
> 禁止燃放烟花爆竹的地点，其所有权人、使用权人或者管理单位应当设置禁止燃放烟花爆竹警示标识，并负责管理和维护。

[第 8 条 · 禁放地点管理 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放地点管理。禁放地点的所有权人、使用权人或管理单位应设置并维护警示标识。 -/
def warningSignDuty (prohibitedSite owner user manager : Bool) : Bool :=
  prohibitedSite && (owner || user || manager)

theorem warningSignDutyRule : warningSignDuty true false true false = true := rfl

example : warningSignDuty true false false true = true := by decide
example : warningSignDuty false true false false = false := by decide
```

</details>

> 第九条　禁止燃放烟花爆竹的区域外，燃放烟花爆竹应当遵守下列安全燃放要求：
> （一）不得向行人、车辆、建（构）筑物、林木、绿地、窨井等投掷烟花爆竹；
> （二）不得妨碍行人、车辆安全通行和影响交通秩序；
> （三）不得在建筑物走廊、楼梯、屋顶、阳台、窗口燃放烟花爆竹；
> （四）不得未经许可燃放专业燃放类烟花爆竹；
> （五）不得以其他危害公共安全和人身、财产安全的方式燃放。

[第 9 条 · 专业类许可 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业类许可。一般禁放区域外，未经许可仍不得燃放专业燃放类烟花爆竹。 -/
def professionalPermitViolation (outsideBanArea professionalCategory permitted : Bool) : Bool :=
  outsideBanArea && professionalCategory && !permitted

theorem professionalPermitViolationRule : professionalPermitViolation true false false = false := rfl

example : professionalPermitViolation true true false = true := by decide
example : professionalPermitViolation true true true = false := by decide
```

</details>

> 第十条　空气重污染黄色、橙色、红色预警期间，本市行政区域内禁止燃放烟花爆竹。
> 市人民政府应当通过新闻媒体及时发布空气重污染黄色、橙色、红色预警信息，告知公民在此期间禁止燃放烟花爆竹。

[第 10 条 · 污染预警发布 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染预警发布。市政府应及时经新闻媒体发布黄色、橙色或红色重污染预警信息。 -/
def pollutionNoticeDuty (yellow orange red : Bool) : Bool :=
  yellow || orange || red

theorem pollutionNoticeDutyRule : pollutionNoticeDuty true false false = true := rfl

example : pollutionNoticeDuty false true false = true := by decide
example : pollutionNoticeDuty false false false = false := by decide
```

</details>

> 第十一条　禁止燃放烟花爆竹的区域和地点，不得设置烟花爆竹销售网点。

[第 11 条 · 销售网点设置 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售网点设置。禁放区域或地点内不得设烟花爆竹销售网点。 -/
def salesOutletProhibited (prohibitedArea prohibitedSite : Bool) : Bool :=
  prohibitedArea || prohibitedSite

theorem salesOutletProhibitedRule : salesOutletProhibited false true = true := rfl

example : salesOutletProhibited true false = true := by decide
example : salesOutletProhibited false false = false := by decide
```

</details>

> 第十三条　居民委员会、村民委员会、业主委员会对管理区域违反规定燃放烟花爆竹行为不劝阻或者不报告的，由其所在地的乡镇人民政府、街道办事处责令改正。

[第 13 条 · 责令改正 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正。相关委员会发现管理区域违规行为却未劝阻或未报告的，由所在地乡镇政府或街道办责令改正。 -/
def committeeCorrection (coveredCommittee localViolation dissuaded reported : Bool) : Bool :=
  coveredCommittee && localViolation && (!dissuaded || !reported)

theorem committeeCorrectionRule : committeeCorrection true true false true = true := rfl

example : committeeCorrection true true true false = true := by decide
example : committeeCorrection true true true true = false := by decide
```

</details>

> 第十六条　违反本规定第十一条规定，在禁止燃放烟花爆竹区域和地点销售烟花爆竹的，由安全生产监督管理部门依照《烟花爆竹安全管理条例》和其他有关规定予以处罚。

[第 16 条 · 销售处罚职责 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L166)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售处罚职责。在禁放区域或地点销售且违反第十一条的，由安全生产监督管理部门依法处罚。 -/
def salesEnforcement (articleElevenViolation sale prohibitedLocation : Bool) : Bool :=
  articleElevenViolation && sale && prohibitedLocation

theorem salesEnforcementRule : salesEnforcement true true false = false := rfl

example : salesEnforcement true true true = true := by decide
example : salesEnforcement true false true = false := by decide
```

</details>

> 第十七条　烟花爆竹安全管理有关部门及其工作人员违反本规定，有下列情形之一的，由有关部门或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）对相关投诉举报不及时登记、查处的；
> （二）对违法储存、经营、运输、燃放烟花爆竹的行为不依法查处的；
> （三）泄露举报人身份信息的；
> （四）其他滥用职权、玩忽职守、徇私舞弊的情形。

[第 17 条 · 泄露举报信息处分 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L179)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 泄露举报信息处分。有关部门及其工作人员泄露举报人身份信息的，依法给予处分。 -/
def reporterDisclosureDiscipline (coveredActor disclosedIdentity : Bool) : Bool :=
  coveredActor && disclosedIdentity

theorem reporterDisclosureDisciplineRule : ∀ b, reporterDisclosureDiscipline false b = false := by intro b; rfl

example : reporterDisclosureDiscipline true true = true := by decide
example : reporterDisclosureDiscipline true false = false := by decide
```

</details>

> 第十九条　本规定自2019年1月1日起施行。
> PAGE
> — 2 —

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](淮南市燃放烟花爆竹管理规定.lean#L196)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。本规定自2019年1月1日起施行，前一日未达到起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def dateReachesStart (date : Nat) : Bool :=
  decide (20190101 ≤ date)

theorem dateReachesStartRule : dateReachesStart 20190101 = true ∧ dateReachesStart 20181231 = false := by decide

example : dateReachesStart 20190101 = true := by decide
example : dateReachesStart 20181231 = false := by decide
```

</details>

### [淮南市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26)

索引公布日 2022-11-29，施行日 2023-01-01。

> 第一条　为了加强爱国卫生工作，提高人民健康水平，推进健康淮南建设，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](淮南市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强爱国卫生工作与推进健康淮南建设是明示目标。 -/
def healthLawPurpose (patrioticHealthWork healthyHuainan : Bool) : Bool :=
  patrioticHealthWork || healthyHuainan

theorem healthLawPurposeRule : healthLawPurpose true false = true := rfl

example : healthLawPurpose false true = true := by decide
example : healthLawPurpose false false = false := by decide
```

</details>

> 第三条　爱国卫生工作坚持以人民健康为中心，政府主导，部门协作，社会动员，预防为主，群防群控，依法治理，实现全民共建共治共享。

[第 3 条 · 治理原则 · 查看 Lean 形式化](淮南市爱国卫生条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理原则。政府主导、部门协作、社会动员均为明示原则。 -/
def enumeratedGovernancePrinciple (governmentLeadership departmentCooperation socialMobilization : Bool) : Bool :=
  governmentLeadership || departmentCooperation || socialMobilization

theorem enumeratedGovernancePrincipleRule : enumeratedGovernancePrinciple false false true = true := rfl

example : enumeratedGovernancePrinciple false true false = true := by decide
example : enumeratedGovernancePrinciple false false false = false := by decide
```

</details>

> 第十四条　机关、社会团体、企业事业单位和其他组织应当对工作人员进行健康教育，鼓励组织健康检查，预防职业伤害、职业病以及其他相关疾病。

[第 14 条 · 工作人员健康教育 · 查看 Lean 形式化](淮南市爱国卫生条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员健康教育。所列组织应对工作人员开展健康教育。 -/
def staffEducationDuty (coveredOrganization staffMember : Bool) : Bool :=
  coveredOrganization && staffMember

theorem staffEducationDutyRule : ∀ b, staffEducationDuty false b = false := by intro b; rfl

example : staffEducationDuty true true = true := by decide
example : staffEducationDuty true false = false := by decide
```

</details>

> 第二十五条　医疗卫生机构应当按照规定首诊询问吸烟史，为吸烟者提供戒烟咨询和指导；有条件的医疗机构应当设置戒烟门诊。

[第 25 条 · 机构设置职责 · 查看 Lean 形式化](淮南市爱国卫生条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构设置职责。具备条件的医疗机构应设置戒烟门诊。 -/
def cessationClinicSetup (medicalInstitution hasCapacity : Bool) : Bool :=
  medicalInstitution && hasCapacity

theorem cessationClinicSetupRule : ∀ b, cessationClinicSetup false b = false := by intro b; rfl

example : cessationClinicSetup true true = true := by decide
example : cessationClinicSetup true false = false := by decide
```

</details>

> 第二十七条　爱卫会对违反本条例规定的单位，应当督促其改正；拒不改正的，予以通报批评，并向有关部门建议对其直接责任人给予处分。

[第 27 条 · 拒不改正处理 · 查看 Lean 形式化](淮南市爱国卫生条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正处理。违反条例的单位拒不改正时，爱卫会通报批评并向有关部门提出处分建议。 -/
def committeeEscalation (unitViolation refusedCorrection : Bool) : Bool :=
  unitViolation && refusedCorrection

theorem committeeEscalationRule : ∀ b, committeeEscalation false b = false := by intro b; rfl

example : committeeEscalation true true = true := by decide
example : committeeEscalation true false = false := by decide
```

</details>

### [淮南市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0)

国家库镜像公布日 2022-08-09，施行日 2022-09-01。

> 第二十一条　除不可抗力外，维护保养单位接到电梯困人故障报告后，城区范围内不超过三十分钟，其他区域一般不超过一小时到达现场实施救援。

[第 21 条 · 维护保养人员到场时限 · 查看 Lean 形式化](淮南市电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
def deadline (inner : Bool) (forceMajeure : Bool) (ordinary : Bool) : Option Nat :=
  if forceMajeure then none else
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true false true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true false true = some 1800 := by decide
example : deadline false false true = some 3600 := by decide
example : deadline true true true = none := by decide
example : deadline false false false = none := by decide
```

</details>

### [淮南市科技创新促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066)

索引公布日 2019-10-21，施行日 2019-12-01。

> 第三条　本市以科技创新作为城市经济社会发展的主导战略，促进科技与经济的紧密结合，建立以政府为引导、企业为主体、市场为导向、产学研用相结合、全社会共同参与的科技创新体系。

[第 3 条 · 科技创新体系的角色与协同 · 查看 Lean 形式化](淮南市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技创新体系的角色与协同。以政府引导、企业为主体、市场导向、产学研用结合及社会共同参与描述体系 -/
def innovationSystem (governmentGuided enterpriseLed marketOriented integrated societyParticipates : Bool) : Bool :=
  governmentGuided && enterpriseLed && marketOriented && integrated && societyParticipates

theorem innovationSystemAccepts : innovationSystem true true true true true = true := by decide

example : innovationSystem true true true true true = true := by decide
example : innovationSystem true false true true true = false := by decide
```

</details>

> 第十八条　对引进的高层次科技创新人才，市人民政府尊重本人意愿，优先安排其子女在公办学校就读；配偶工作安排保持原单位编制性质。

[第 18 条 · 引进人才子女就学与配偶工作安排 · 查看 Lean 形式化](淮南市科技创新促进条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 引进人才子女就学与配偶工作安排。对引进的高层次科技创新人才，子女公办就读尊重本人意愿并优先安排，配偶工作安排保持原编制性质 -/
def talentFamilyPlacement (recruitedHighLevel willing publicSchoolPriority staffingPreserved : Bool) : Bool :=
  recruitedHighLevel && willing && publicSchoolPriority && staffingPreserved

theorem talentFamilyPlacementAccepts : talentFamilyPlacement true true true true = true := by decide

example : talentFamilyPlacement true true true true = true := by decide
example : talentFamilyPlacement true true true false = false := by decide
```

</details>

> 第二十八条　本条例自2019年12月1日起施行,《淮南市科学技术资金投入与管理规定》同时废止。
> — 2 —

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](淮南市科技创新促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。达到2019年12月1日时，施行和旧规定废止两个时间事件同步到达；采用有效公历日期的年月日整数编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def transitionReached (date : Nat) : Bool :=
  20191201 <= date

theorem transitionReachedAccepts : transitionReached 20191201 = true := by decide

example : transitionReached 20191201 = true := by decide
example : transitionReached 20191130 = false := by decide
```

</details>

### [淮南市舜耕山风景区管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1)

索引公布日 2024-01-11，施行日 2024-02-01。

> 第二条　舜耕山风景区（以下简称风景区）的范围，东以大通区九龙岗镇的小东山为界，西以谢家集区望峰岗镇的小火山为界，南北以沿山路为界；具体范围由市人民政府批准的风景区规划确定。

[第 2 条 · 具体边界的确定依据 · 查看 Lean 形式化](淮南市舜耕山风景区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体边界的确定依据。市政府批准的风景区规划用于确定具体范围 -/
def setsDetailedBoundary (isScenicPlan cityApproved : Bool) : Bool :=
  isScenicPlan && cityApproved

theorem setsDetailedBoundaryAccepts : setsDetailedBoundary true true = true := by decide

example : setsDetailedBoundary true true = true := by decide
example : setsDetailedBoundary true false = false := by decide
```

</details>

> 第十条　风景区内集体所有的林地由所在地人民政府和村（居）民委员会按照林长制职责，做好植树绿化、林业有害生物防治和环境保护等工作，保护林木植被和野生动物的生长、栖息环境，履行防火安全责任。

[第 10 条 · 集体林地的绿化和环境保护 · 查看 Lean 形式化](淮南市舜耕山风景区管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体林地的绿化和环境保护。景区内集体所有林地触发所在地人民政府和村居委会的相关职责 -/
def localGreeningDuty (inArea collectiveForest localAuthority : Bool) : Bool :=
  inArea && collectiveForest && localAuthority

theorem localGreeningDutyAccepts : localGreeningDuty true true true = true := by decide

example : localGreeningDuty true true true = true := by decide
example : localGreeningDuty true false true = false := by decide
```

</details>

> 第十九条　禁止在风景区内从事下列活动：
> （一）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
> （二）违法捕捞、开垦、烧荒、开矿、采石、挖砂取土等；
> （三）非法猎捕野生动物，影响生态环境的放牧、养殖；
> （四）野炊，烧纸点烛，燃放烟花爆竹、孔明灯等；
> （五）随意倾倒、抛洒或者堆放生活垃圾、建筑垃圾；
> （六）破坏景观设施、市政基础设施和公用服务设施；
> （七）擅自采挖花草、林木、种籽和药材；
> （八）在景物或者设施上刻划、涂污；
> （九）在禁止区域游泳、垂钓、攀爬；
> （十）携带犬只进入禁止区域；
> （十一）在统一布局的经营服务网点以外从事经营活动；
> （十二）其他破坏风景区资源和环境的行为。

[第 19 条 · 景区内垃圾、景物和经营网点管理 · 查看 Lean 形式化](淮南市舜耕山风景区管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区内垃圾、景物和经营网点管理。景区内随意弃置生活或建筑垃圾、在景物设施上刻划涂污或在统一布局网点之外经营，落入对应的禁止事项 -/
def listedParkProhibition (inArea improperWaste defacement tradingOutsideSites : Bool) : Bool :=
  inArea && (improperWaste || defacement || tradingOutsideSites)

theorem listedParkProhibitionAccepts : listedParkProhibition true false false true = true := by decide

example : listedParkProhibition true false false true = true := by decide
example : listedParkProhibition true false false false = false := by decide
```

</details>

### [淮南市道路交通安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d)

施行日 2011-02-01。

> 第十条　市区范围内停止办理正三轮摩托车的登记。

[第 10 条 · 市区停止正三轮摩托车登记 · 查看 Lean 形式化](淮南市道路交通安全管理条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区停止正三轮摩托车登记。在市区范围停止办理正三轮摩托车登记 -/
def tricycleRegistrationStopped (urbanArea threeWheelMotorcycle : Bool) : Bool :=
  urbanArea && threeWheelMotorcycle

theorem tricycleDistrictRestriction (vehicle : Bool) :
    tricycleRegistrationStopped false vehicle = false := by simp [tricycleRegistrationStopped]

example : tricycleRegistrationStopped true true = true := by decide
example : tricycleRegistrationStopped true false = false := by decide
```

</details>

> 第十五条　持军队、武装警察部队机动车驾驶证的人员，应当自复员、退伍、转业之日起一年内到公安机关交通管理部门办理机动车驾驶证申请手续。

[第 15 条 · 驾驶证申请的一年期限及受理部门 · 查看 Lean 形式化](淮南市道路交通安全管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驾驶证申请的一年期限及受理部门。持军队或武警驾照者复员退伍转业后一年内向公安交通管理部门申请驾照 -/
def convertedLicenseApplicationTimely
    (militaryOrArmedPoliceLicense qualifyingDeparture trafficAuthority : Bool) (months : Nat) : Bool :=
  militaryOrArmedPoliceLicense && qualifyingDeparture && trafficAuthority && decide (months ≤ 12)

theorem militaryDriverApplicationYear :
    convertedLicenseApplicationTimely true true true 12 = true ∧
    convertedLicenseApplicationTimely true true true 13 = false := by decide

example : convertedLicenseApplicationTimely true true true 0 = true := by decide
example : convertedLicenseApplicationTimely true true false 1 = false := by decide
```

</details>

> 第十七条　机动车所有人应当依法及时将达到报废标准的机动车交售给报废汽车回收（拆解）企业。
> 对扣留的拼装或者已达到报废标准上道路行使的机动车，经市、县公安机关交通管理部门批准后，予以收缴，并及时交报废汽车回收（拆解）企业拆解；所得款项纳入道路交通事故社会救助基金。

[第 17 条 · 第一款交售义务 · 查看 Lean 形式化](淮南市道路交通安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款交售义务。机动车达到报废标准时，所有人应当依法及时交售给报废汽车回收（拆解）企业。 -/
def meetsScrapSaleDuty (meetsScrapStandard soldInTime soldToRecycler : Bool) : Bool :=
  !meetsScrapStandard || (soldInTime && soldToRecycler)

theorem lateSaleDoesNotMeetScrapDuty (soldToRecycler : Bool) :
    meetsScrapSaleDuty true false soldToRecycler = false := by
  rfl

example : meetsScrapSaleDuty true true true = true := by decide
example : meetsScrapSaleDuty true true false = false := by decide
example : meetsScrapSaleDuty false false false = true := by decide
```

</details>

> 第二十条　新建、改建、扩建城市道路应当同时组织交通设计，并征求公安机关交通管理部门的意见。
> 智能交通项目设备、监控设备、交通信号灯、交通标志、交通标线、隔离设施、无障碍设施等交通安全设施，应当与道路主体工程同步投入使用。未经验收或者验收不合格的，道路不得投入使用。竣工验收应当通知公安机关交通管理部门参加。

[第 20 条 · 第一款和第二款验收要求 · 查看 Lean 形式化](淮南市道路交通安全管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款和第二款验收要求。新建、改建、扩建城市道路应同时组织交通设计并征求公安机关交通管理部门意见，未经验收或验收不合格的道路不得投入使用。 -/
inductive UrbanRoadProject where
  | newRoad | reconstruction | expansion
  deriving DecidableEq

def meetsRoadDesignRequirements (_project : UrbanRoadProject)
    (concurrentTrafficDesign consultedTrafficAuthority : Bool) : Bool :=
  concurrentTrafficDesign && consultedTrafficAuthority

inductive RoadAcceptance where
  | pending | failed | passed
  deriving DecidableEq

def meetsModeledRoadRequirements (project : UrbanRoadProject)
    (concurrentTrafficDesign consultedTrafficAuthority : Bool)
    (acceptance : RoadAcceptance) : Bool :=
  meetsRoadDesignRequirements project concurrentTrafficDesign consultedTrafficAuthority &&
    decide (acceptance = .passed)

theorem completedDesignCannotReplaceAcceptance (project : UrbanRoadProject) :
    meetsModeledRoadRequirements project true true .pending = false := by
  rfl

example : meetsModeledRoadRequirements .newRoad true true .passed = true := by decide
example : meetsModeledRoadRequirements .reconstruction true true .failed = false := by decide
example : meetsModeledRoadRequirements .expansion true false .passed = false := by decide
```

</details>

> 第五十条　道路交通事故损害赔偿争议，当事人可以自行协商解决，或者共同请求公安机关交通管理部门、人民调解机构调解，或者申请仲裁机构仲裁，也可以直接向人民法院提起民事诉讼。

[第 50 条 · 损害赔偿争议解决途径 · 查看 Lean 形式化](淮南市道路交通安全管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损害赔偿争议解决途径。当事人可自行协商，可共同请求公安机关交通管理部门或人民调解机构调解，可申请仲裁，也可直接提起民事诉讼。 -/
inductive CompensationDisputeRoute where
  | negotiation | trafficPoliceMediation | peoplesMediation | arbitration | civilAction

def meetsArticle50RequestRule (route : CompensationDisputeRoute)
    (jointRequest : Bool) : Bool :=
  match route with
  | .trafficPoliceMediation | .peoplesMediation => jointRequest
  | .negotiation | .arbitration | .civilAction => true

theorem directCivilActionDoesNotRequireJointMediationRequest (jointRequest : Bool) :
    meetsArticle50RequestRule .civilAction jointRequest = true := by
  rfl

example : meetsArticle50RequestRule .trafficPoliceMediation true = true := by decide
example : meetsArticle50RequestRule .peoplesMediation false = false := by decide
example : meetsArticle50RequestRule .civilAction false = true := by decide
```

</details>

> 第五十五条　机动车驾驶人有下列情形之一的，处一百元罚款:
> （一）用全挂车、载运危险物品的机动车牵引车辆的；
> （二）校车、接送员工的单位客车，未在指定地点停靠的；
> （三）轮式专用机械车未按指定时间和路线行驶的；
> （四）等待通行信号临时停车时，允许乘车人上下车辆的；
> （五）驾驶机动车进行商业宣传妨碍其他车辆通行的；
> （六）从事工程渣土、垃圾、煤炭等散装物品运输的机动车，未按规定实施封闭化运输的；
> （七）机动车在高架道路、隧道、立交桥桥面或者下穿道路发生故障停车后，不按规定开启报警闪光灯，设置警告标志或者未及时将机动车移至不妨碍交通的地方停放的；
> （八）在设置出租汽车上下站点的路段，出租汽车在站点外等客、上下客或在站点内滞留等客的。

[第 55 条 · 机动车列明违法的一百元罚款 · 查看 Lean 形式化](淮南市道路交通安全管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车列明违法的一百元罚款。驾驶人有条列任一违法情形处一百元罚款 -/
def motorTrafficListedOffenseFine (motorVehicleDriver listedTrafficBreach : Bool) (yuan : Nat) : Bool :=
  motorVehicleDriver && listedTrafficBreach && decide (yuan = 100)

theorem motorTrafficFixedFine :
    motorTrafficListedOffenseFine true true 100 = true ∧
    motorTrafficListedOffenseFine true true 101 = false := by decide

example : motorTrafficListedOffenseFine true true 100 = true := by decide
example : motorTrafficListedOffenseFine true false 100 = false := by decide
```

</details>

### [淮南市淮南牛肉汤产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079)

索引公布日 2026-01-08。

> 第四十三条　本条例自2026年2月1日起施行。

[第 43 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260201 day

theorem boundary : ¬ started 20260131 ∧ started 20260201 := by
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
| [淮南市中小学校学生人身伤害事故预防与处理条例](原文/淮南市中小学校学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8) | 40 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 9 条 · 分项义务](条文补录301.lean#L30) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 11 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 15 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 及时办理](条文补录1201.lean#L13) · [第 17 条 · 明示途径核对](条文补录2701.lean#L25) · [第 18 条 · 立即办理](条文补录1201.lean#L26) · [第 19 条 · 立即办理](条文补录1201.lean#L39) · [第 20 条 · 期限余量](数值规则.lean#L11) · [第 21 条 · 及时办理](条文补录1201.lean#L52) · [第 22 条 · 条件许可行为](条文补录901.lean#L12) · [23](淮南市中小学校学生人身伤害事故预防与处理条例.lean#L11) · [24](淮南市中小学校学生人身伤害事故预防与处理条例.lean#L30) · [第 25 条 · 法律转致](条文补录1001.lean#L26) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 28 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 30 条 · 事后授权分支核对](条文补录3701.lean#L26) · [第 31 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 32 条 · 义务](行为规范001.lean#L69) · [第 33 条 · 任一情形](条文补录001.lean#L27) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 35 条 · 条件许可行为](条文补录901.lean#L25) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 37 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 39 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L11) · [第 40 条 · 何时开始施行](条文补录001.lean#L45) |
| [淮南市产品质量促进条例](原文/淮南市产品质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L50) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 8 条 · 并列义务](条文补录401.lean#L28) · [第 9 条 · 开展活动](条文补录1701.lean#L12) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 11 条 · 并列两项任务](条文补录1101.lean#L13) · [第 12 条 · 支持事项](条文补录1501.lean#L12) · [第 13 条 · 并列四项任务](条文补录1101.lean#L26) · [第 14 条 · 支持事项](条文补录1501.lean#L26) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 并列两项任务](条文补录1101.lean#L52) · [第 21 条 · 加强工作](条文补录1701.lean#L25) · [第 22 条 · 组织开展活动](条文补录1701.lean#L38) · [第 23 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [24](淮南市产品质量促进条例.lean#L11) · [第 25 条 · 直接负责事项](条文补录801.lean#L41) · [第 26 条 · 并列三项任务](条文补录1101.lean#L65) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 法律法规转致](条文补录1001.lean#L65) · [第 30 条 · 何时开始施行](条文补录001.lean#L71) |
| [淮南市人民代表大会及其常务委员会立法条例](原文/淮南市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](淮南市人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [4](淮南市人民代表大会及其常务委员会立法条例.lean#L24) · [5](淮南市人民代表大会及其常务委员会立法条例.lean#L43) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 8 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 9 条 · 组织实施主体](条文补录2201.lean#L12) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 12 条 · 并列行为核对](条文补录2301.lean#L26) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 17 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 过半数](条文补录101.lean#L13) · [第 20 条 · 期限余量](数值规则.lean#L26) · [第 21 条 · 日数余量](条文补录001.lean#L84) · [第 22 条 · 条件许可行为](条文补录901.lean#L38) · [第 23 条 · 条件义务](条文补录401.lean#L41) · [第 24 条 · 依规办理核对](条文补录3801.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 条件义务](条文补录401.lean#L54) · [第 27 条 · 过半数](条文补录101.lean#L26) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 30 条 · 分句条件义务](条文补录601.lean#L40) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 32 条 · 公示公开要求](条文补录2401.lean#L11) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 34 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 35 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 38 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 39 条 · 决定审批主体](条文补录2201.lean#L25) · [第 40 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 41 条 · 过半数](条文补录101.lean#L41) · [第 42 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 43 条 · 登记备案要求](条文补录2401.lean#L24) · [第 44 条 · 明示预算列入核对](条文补录12101.lean#L11) · [第 45 条 · 何时开始施行](条文补录14202.lean#L14) |
| [淮南市住宅小区物业管理条例](原文/淮南市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L66) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 4 条 · 并列三项任务](条文补录1101.lean#L91) · [第 5 条 · 分项义务](条文补录301.lean#L83) · [第 6 条 · 分项义务](条文补录301.lean#L110) · [第 7 条 · 职责分工事项](条文补录801.lean#L56) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 10 条 · 公示公开要求](条文补录2401.lean#L37) · [第 11 条 · 办理管理主体](条文补录2201.lean#L51) · [第 12 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 13 条 · 日数余量](条文补录001.lean#L148) · [第 14 条 · 分项义务](条文补录301.lean#L137) · [第 15 条 · 禁止行为](条文补录001.lean#L167) · [第 16 条 · 任一情形](条文补录001.lean#L190) · [第 17 条 · 数量下限](条文补录101.lean#L54) · [第 18 条 · 数量上限](条文补录101.lean#L76) · [第 19 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L91) · [第 22 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [24](淮南市住宅小区物业管理条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L95) · [第 26 条 · 义务](行为规范001.lean#L99) · [第 27 条 · 期限余量](数值规则.lean#L39) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 29 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L29) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 31 条 · 义务](行为规范001.lean#L103) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 34 条 · 指定主体作出决定的核对](条文补录13901.lean#L27) · [第 35 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 36 条 · 并列两项任务](条文补录1101.lean#L104) · [第 37 条 · 条件义务](条文补录401.lean#L80) · [第 38 条 · 会同办理](条文补录1201.lean#L65) · [第 39 条 · 主体许可行为](条文补录901.lean#L64) · [第 40 条 · 条件权利行使](条文补录901.lean#L77) · [第 41 条 · 配合职责核对](条文补录2801.lean#L13) · [第 42 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 43 条 · 罚款区间](条文补录001.lean#L209) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 45 条 · 法律法规转致](条文补录1001.lean#L78) · [第 46 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 47 条 · 义务](行为规范001.lean#L107) · [第 48 条 · 何时开始施行](条文补录001.lean#L222) |
| [淮南市保护和奖励见义勇为人员条例](原文/淮南市保护和奖励见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 并列两项任务](条文补录1101.lean#L117) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 6 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [第 7 条 · 任一情形](条文补录001.lean#L235) · [第 8 条 · 可选决策程序](条文补录3101.lean#L54) · [第 9 条 · 分项义务](条文补录301.lean#L162) · [第 10 条 · 期限余量](数值规则.lean#L62) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 12 条 · 义务与禁止](条文补录601.lean#L92) · [13](淮南市保护和奖励见义勇为人员条例.lean#L11) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 16 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L12) · [第 17 条 · 分句条件义务](条文补录601.lean#L105) · [第 18 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L30) · [第 19 条 · 前件和对应事项之期间办理](条文补录19501.lean#L44) · [第 20 条 · 免费办理](条文补录1201.lean#L78) · [第 21 条 · 义务](行为规范001.lean#L114) · [第 22 条 · 鼓励事项](条文补录1501.lean#L40) · [第 23 条 · 主体权利行使](条文补录901.lean#L90) · [24](淮南市保护和奖励见义勇为人员条例.lean#L28) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 26 条 · 责令改正主体](条文补录2201.lean#L64) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 29 条 · 何时开始施行](条文补录001.lean#L252) |
| [淮南市停车场建设管理条例](原文/淮南市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域边界与适用事项比对](条文补录14807.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [4](淮南市停车场建设管理条例.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 并列两项任务](条文补录1101.lean#L130) · [第 8 条 · 条件义务](条文补录401.lean#L93) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 10 条 · 并列行为核对](条文补录2301.lean#L40) · [第 11 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L28) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 可选行为记录](条文补录9901.lean#L31) · [第 14 条 · 加强工作](条文补录1701.lean#L51) · [第 15 条 · 限定方式与履行义务](条文补录13801.lean#L28) · [第 16 条 · 鼓励事项](条文补录1501.lean#L54) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 18 条 · 义务](行为规范001.lean#L121) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 20 条 · 任一情形](条文补录001.lean#L265) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 22 条 · 义务](行为规范001.lean#L125) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 24 条 · 并列两项任务](条文补录1101.lean#L143) · [第 25 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 26 条 · 分项义务](条文补录301.lean#L181) · [第 27 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 28 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 29 条 · 组织活动](条文补录1701.lean#L64) · [第 30 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 31 条 · 罚款区间](数值规则.lean#L75) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 33 条 · 法律法规转致](条文补录1001.lean#L130) · [第 34 条 · 何时开始施行](条文补录14401.lean#L14) |
| [淮南市公共资源交易管理条例](原文/淮南市公共资源交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L202) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [6](淮南市公共资源交易管理条例.lean#L11) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 12 条 · 任一情形](条文补录001.lean#L282) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 15 条 · 法律法规转致](条文补录1001.lean#L143) · [第 16 条 · 任一情形](条文补录001.lean#L300) · [第 17 条 · 任一情形](条文补录001.lean#L317) · [第 18 条 · 条件许可行为](条文补录901.lean#L103) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 期限余量](数值规则.lean#L88) · [第 22 条 · 禁止行为](条文补录001.lean#L333) · [第 23 条 · 禁止行为](条文补录001.lean#L352) · [第 24 条 · 禁止行为](条文补录001.lean#L370) · [第 25 条 · 禁止行为](条文补录001.lean#L389) · [第 26 条 · 工作日数余量](条文补录001.lean#L409) · [第 27 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 29 条 · 义务](行为规范001.lean#L132) · [第 30 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 32 条 · 罚款区间](条文补录001.lean#L424) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 35 条 · 何时开始施行](条文补录14202.lean#L31) |
| [淮南市公园管理条例](原文/淮南市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 鼓励事项](条文补录1501.lean#L68) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 9 条 · 规划方案核对](条文补录1401.lean#L78) · [第 10 条 · 协调关系核对](条文补录2701.lean#L64) · [第 11 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 12 条 · 条件义务](条文补录401.lean#L106) · [第 13 条 · 义务](行为规范001.lean#L139) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 15 条 · 禁止](行为规范001.lean#L143) · [第 16 条 · 及时办理](条文补录1201.lean#L91) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 18 条 · 标准规范核对](条文补录1401.lean#L91) · [第 19 条 · 分项义务](条文补录301.lean#L219) · [第 20 条 · 义务](行为规范001.lean#L147) · [第 21 条 · 分项义务](条文补录301.lean#L240) · [22](淮南市公园管理条例.lean#L11) · [第 23 条 · 禁止行为](条文补录001.lean#L438) · [第 24 条 · 并列三项任务](条文补录1101.lean#L156) · [第 25 条 · 义务](行为规范001.lean#L151) · [第 26 条 · 义务](行为规范001.lean#L155) · [第 27 条 · 义务](行为规范001.lean#L159) · [第 28 条 · 义务](行为规范001.lean#L163) · [第 29 条 · 罚款区间](条文补录001.lean#L463) · [第 30 条 · 罚款区间](数值规则.lean#L102) · [第 31 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [第 32 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 33 条 · 何时开始施行](条文补录14202.lean#L45) |
| [淮南市养犬管理条例](原文/淮南市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L169) · [第 5 条 · 前件合读与选择办理](条文补录15301.lean#L155) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [7](淮南市养犬管理条例.lean#L11) · [8](淮南市养犬管理条例.lean#L53) · [9](淮南市养犬管理条例.lean#L27) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 11 条 · 全部条件](条文补录001.lean#L478) · [第 12 条 · 全部条件](条文补录001.lean#L494) · [第 13 条 · 分句条件义务](条文补录601.lean#L131) · [第 14 条 · 期限余量](数值规则.lean#L115) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 日数余量](条文补录001.lean#L511) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 义务](行为规范001.lean#L170) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 20 条 · 立即办理](条文补录1201.lean#L104) · [第 21 条 · 分项义务](条文补录301.lean#L260) · [第 22 条 · 条件义务](条文补录401.lean#L132) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L117) · [25](淮南市养犬管理条例.lean#L67) · [第 26 条 · 义务](行为规范001.lean#L174) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 28 条 · 条件义务](条文补录401.lean#L145) · [第 29 条 · 工作日数余量](条文补录001.lean#L524) · [第 30 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 31 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 32 条 · 禁止](行为规范001.lean#L178) · [第 33 条 · 罚款区间](条文补录001.lean#L538) · [第 34 条 · 任一情形](条文补录001.lean#L559) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 37 条 · 法律法规转致](条文补录1001.lean#L195) · [第 38 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 39 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 40 条 · 何时开始施行](条文补录14202.lean#L59) |
| [淮南市地名管理条例](原文/淮南市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L299) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 分项义务](条文补录301.lean#L315) · [第 8 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 9 条 · 日数余量](条文补录001.lean#L603) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 11 条 · 期限余量](数值规则.lean#L141) · [第 12 条 · 日数余量](条文补录001.lean#L622) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 14 条 · 列举情形之一](条文补录301.lean#L338) · [第 15 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L130) · [17](淮南市地名管理条例.lean#L11) · [第 18 条 · 规定要求核对](条文补录1401.lean#L104) · [第 19 条 · 条件义务](条文补录401.lean#L171) · [第 20 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 24 条 · 条件义务](条文补录401.lean#L184) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 26 条 · 分句条件义务](条文补录601.lean#L157) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 28 条 · 任一情形](条文补录001.lean#L635) · [第 29 条 · 义务](行为规范001.lean#L200) · [第 30 条 · 义务](行为规范001.lean#L204) · [第 31 条 · 义务](行为规范001.lean#L208) · [第 32 条 · 义务](行为规范001.lean#L212) · [第 33 条 · 罚款区间](条文补录001.lean#L652) · [第 34 条 · 罚款区间](条文补录001.lean#L665) · [第 35 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 36 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 37 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 38 条 · 何时开始施行](条文补录001.lean#L678) |
| [淮南市城市建设档案管理条例](原文/淮南市城市建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 义务](行为规范001.lean#L299) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [5](淮南市城市建设档案管理条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L303) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 8 条 · 义务](行为规范001.lean#L307) · [第 9 条 · 工作日数余量](条文补录001.lean#L1311) · [第 10 条 · 日数余量](条文补录001.lean#L1327) · [第 11 条 · 日数余量](条文补录001.lean#L1340) · [第 12 条 · 日数余量](条文补录001.lean#L1353) · [第 13 条 · 义务限定核对·接收方](条文补录10001.lean#L12) · [第 14 条 · 日数余量](条文补录001.lean#L1366) · [第 15 条 · 事后履责分支核对](条文补录3701.lean#L110) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 17 条 · 并列义务](条文补录401.lean#L262) · [第 18 条 · 主体许可行为](条文补录901.lean#L168) · [第 19 条 · 分项义务](条文补录301.lean#L416) · [第 20 条 · 分项义务](条文补录301.lean#L433) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 22 条 · 义务](行为规范001.lean#L311) · [第 23 条 · 义务](行为规范001.lean#L315) · [第 24 条 · 事前履责分支核对](条文补录3701.lean#L124) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 26 条 · 义务](行为规范001.lean#L319) · [第 27 条 · 免费办理](条文补录1201.lean#L169) · [第 28 条 · 禁止行为](条文补录001.lean#L1379) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 30 条 · 并列分句核对可选行为与义务](条文补录16501.lean#L12) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 32 条 · 罚款区间](条文补录001.lean#L1396) · [第 33 条 · 罚款区间](条文补录001.lean#L1409) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 35 条 · 期限余量](数值规则.lean#L212) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 37 条 · 何时开始施行](条文补录001.lean#L1422) |
| [淮南市城市管理条例](原文/淮南市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0) | 63 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [5](淮南市城市管理条例.lean#L72) · [第 6 条 · 义务](行为规范001.lean#L326) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 8 条 · 分项义务](条文补录301.lean#L451) · [第 9 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 10 条 · 协助职责核对](条文补录2801.lean#L39) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 13 条 · 义务](行为规范001.lean#L330) · [第 14 条 · 分句条件义务](条文补录601.lean#L235) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L182) · [第 16 条 · 清单义务适用](条文补录2001.lean#L13) · [第 17 条 · 清单义务适用](条文补录2001.lean#L27) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 19 条 · 清单义务适用](条文补录2001.lean#L41) · [20](淮南市城市管理条例.lean#L11) · [第 21 条 · 清单义务适用](条文补录2001.lean#L55) · [第 22 条 · 分句条件义务](条文补录601.lean#L248) · [第 23 条 · 清单义务适用](条文补录2001.lean#L69) · [第 24 条 · 清单义务适用](条文补录2001.lean#L83) · [第 25 条 · 清单义务适用](条文补录2001.lean#L97) · [第 26 条 · 清单义务适用](条文补录2001.lean#L111) · [第 27 条 · 清单义务适用](条文补录2001.lean#L125) · [第 28 条 · 清单义务适用](条文补录2001.lean#L139) · [第 29 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L28) · [第 30 条 · 清单义务适用](条文补录2001.lean#L153) · [第 31 条 · 清单义务适用](条文补录2001.lean#L167) · [第 32 条 · 清单义务适用](条文补录2001.lean#L181) · [第 33 条 · 并列主体的禁止行为](条文补录14806.lean#L11) · [第 34 条 · 分项义务](条文补录301.lean#L472) · [第 35 条 · 分项义务](条文补录301.lean#L490) · [第 36 条 · 并列行为核对](条文补录2301.lean#L82) · [第 37 条 · 义务](行为规范001.lean#L334) · [第 38 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 39 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 40 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 41 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [42](淮南市城市管理条例.lean#L30) · [第 43 条 · 分句条件义务](条文补录601.lean#L261) · [第 44 条 · 期限余量](数值规则.lean#L225) · [第 45 条 · 义务](行为规范001.lean#L338) · [第 46 条 · 义务](行为规范001.lean#L342) · [第 47 条 · 同句分段核对义务与禁止](条文补录14804.lean#L12) · [第 48 条 · 义务](行为规范001.lean#L346) · [第 49 条 · 义务](行为规范001.lean#L350) · [第 50 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 51 条 · 条件义务](条文补录401.lean#L275) · [第 52 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [53](淮南市城市管理条例.lean#L46) · [54](淮南市城市管理条例.lean#L86) · [第 55 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 56 条 · 义务](行为规范001.lean#L354) · [第 57 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 58 条 · 罚款区间](条文补录001.lean#L1435) · [第 59 条 · 任一情形](条文补录001.lean#L1448) · [第 60 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [61](淮南市城市管理条例.lean#L100) · [第 62 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 63 条 · 何时开始施行](条文补录14202.lean#L115) |
| [淮南市学前教育管理条例](原文/淮南市学前教育管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L547) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 8 条 · 全部条件](条文补录001.lean#L1664) · [第 9 条 · 分项义务](条文补录301.lean#L563) · [第 10 条 · 期限余量](数值规则.lean#L279) · [第 11 条 · 条件义务](条文补录401.lean#L340) · [第 12 条 · 义务](行为规范001.lean#L434) · [第 13 条 · 义务](行为规范001.lean#L438) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 15 条 · 义务](行为规范001.lean#L442) · [第 16 条 · 义务](行为规范001.lean#L446) · [第 17 条 · 义务](行为规范001.lean#L450) · [第 18 条 · 比例要求的包含式下限](条文补录11701.lean#L11) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 20 条 · 条件许可行为](条文补录901.lean#L181) · [第 21 条 · 办理程度核对](条文补录2501.lean#L104) · [第 22 条 · 禁止](行为规范001.lean#L454) · [第 23 条 · 义务](行为规范001.lean#L458) · [第 24 条 · 制定文件](条文补录1601.lean#L181) · [第 25 条 · 层级履行核对](条文补录4701.lean#L43) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 27 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 29 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 30 条 · 义务](行为规范001.lean#L462) · [第 31 条 · 并列义务](条文补录401.lean#L353) · [第 32 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 33 条 · 直接负责事项](条文补录801.lean#L251) · [第 34 条 · 组织职责核对](条文补录2801.lean#L52) · [第 35 条 · 责令停止事项核对](条文补录8901.lean#L56) · [36](淮南市学前教育管理条例.lean#L11) · [第 37 条 · 任一情形](条文补录001.lean#L1681) · [第 38 条 · 责令事项核对](条文补录2601.lean#L138) · [第 39 条 · 履职行为行政处分核对](条文补录3401.lean#L96) · [第 40 条 · 未满周岁](条文补录101.lean#L263) · [第 41 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 42 条 · 何时开始施行](条文补录001.lean#L1698) |
| [淮南市寿州古城保护条例](原文/淮南市寿州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 义务](行为规范001.lean#L469) · [第 5 条 · 鼓励事项](条文补录1501.lean#L96) · [第 6 条 · 义务](行为规范001.lean#L473) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 8 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L477) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 13 条 · 禁止事项正反记录核对](条文补录9701.lean#L152) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 15 条 · 周期办理](条文补录1201.lean#L221) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 18 条 · 并列行为核对](条文补录2301.lean#L110) · [19](淮南市寿州古城保护条例.lean#L11) · [第 20 条 · 禁止行为](条文补录001.lean#L1711) · [第 21 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L44) · [第 22 条 · 义务](行为规范001.lean#L481) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 义务](行为规范001.lean#L485) · [第 25 条 · 罚款区间](条文补录001.lean#L1730) · [第 26 条 · 罚款区间](数值规则.lean#L293) · [第 27 条 · 罚款区间](条文补录001.lean#L1743) · [第 28 条 · 责令事项核对](条文补录2601.lean#L152) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 30 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 31 条 · 何时开始施行](条文补录14202.lean#L157) |
| [淮南市拥军优属条例](原文/淮南市拥军优属条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362) | 41 | [1](淮南市拥军优属条例.lean#L11) · [第 2 条 · 依规办理核对](条文补录3801.lean#L54) · [第 3 条 · 直接负责事项](条文补录801.lean#L296) · [第 4 条 · 义务](行为规范001.lean#L522) · [5](淮南市拥军优属条例.lean#L24) · [第 6 条 · 阶段义务](条文补录501.lean#L158) · [第 7 条 · 义务](行为规范001.lean#L526) · [第 8 条 · 义务](行为规范001.lean#L530) · [9](淮南市拥军优属条例.lean#L37) · [第 10 条 · 分句条件义务](条文补录601.lean#L469) · [11](淮南市拥军优属条例.lean#L50) · [第 12 条 · 办理管理主体](条文补录2201.lean#L142) · [13](淮南市拥军优属条例.lean#L63) · [14](淮南市拥军优属条例.lean#L76) · [15](淮南市拥军优属条例.lean#L89) · [第 16 条 · 并列义务](条文补录401.lean#L379) · [17](淮南市拥军优属条例.lean#L102) · [第 18 条 · 分句条件义务](条文补录601.lean#L482) · [第 19 条 · 义务](行为规范001.lean#L534) · [第 20 条 · 条件义务](条文补录401.lean#L392) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 22 条 · 许可条件与依据](条文补录2101.lean#L103) · [23](淮南市拥军优属条例.lean#L115) · [24](淮南市拥军优属条例.lean#L129) · [25](淮南市拥军优属条例.lean#L143) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L83) · [27](淮南市拥军优属条例.lean#L156) · [第 28 条 · 义务](行为规范001.lean#L538) · [29](淮南市拥军优属条例.lean#L170) · [第 30 条 · 并列三项任务](条文补录1101.lean#L195) · [31](淮南市拥军优属条例.lean#L183) · [第 32 条 · 择一事由和适用性核对](条文补录7901.lean#L61) · [第 33 条 · 按时办理](条文补录1201.lean#L260) · [34](淮南市拥军优属条例.lean#L196) · [第 35 条 · 年满周岁](条文补录101.lean#L276) · [第 36 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 37 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [38](淮南市拥军优属条例.lean#L209) · [39](淮南市拥军优属条例.lean#L222) · [40](淮南市拥军优属条例.lean#L235) · [第 41 条 · 何时开始施行](条文补录001.lean#L1902) |
| [淮南市文明行为促进条例](原文/淮南市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L624) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 5 条 · 分项义务](条文补录301.lean#L640) · [第 6 条 · 义务](行为规范001.lean#L545) · [第 7 条 · 义务](行为规范001.lean#L549) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L495) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [14](淮南市文明行为促进条例.lean#L11) · [第 15 条 · 可选办理方式](条文补录3101.lean#L96) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 19 条 · 并列义务](条文补录401.lean#L405) · [第 20 条 · 义务](行为规范001.lean#L553) · [第 21 条 · 义务](行为规范001.lean#L557) · [第 22 条 · 义务](行为规范001.lean#L561) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 26 条 · 适用语境与行使权利](条文补录13801.lean#L79) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 28 条 · 条件权利行使](条文补录901.lean#L194) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 30 条 · 会同办理](条文补录1201.lean#L273) · [第 31 条 · 并列两项任务](条文补录1101.lean#L208) · [第 32 条 · 条件许可行为](条文补录901.lean#L207) · [第 33 条 · 任一情形](条文补录001.lean#L1915) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 36 条 · 法律法规转致](条文补录1001.lean#L312) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 38 条 · 何时开始施行](条文补录14202.lean#L199) |
| [淮南市机动车和非道路移动机械排放污染防治条例](原文/淮南市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L660) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 4 条 · 职责分工事项](条文补录801.lean#L311) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 并列两项任务](条文补录1101.lean#L221) · [第 8 条 · 及时办理](条文补录1201.lean#L286) · [第 9 条 · 相邻行为分别核对禁止与禁止](条文补录17701.lean#L12) · [10](淮南市机动车和非道路移动机械排放污染防治条例.lean#L11) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 14 条 · 条件禁止](条文补录401.lean#L418) · [第 15 条 · 普遍禁止](条文补录701.lean#L105) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L78) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 18 条 · 层级履行核对](条文补录14803.lean#L13) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 20 条 · 义务](行为规范001.lean#L568) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 22 条 · 责令事项核对](条文补录2601.lean#L180) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 25 条 · 罚款区间](数值规则.lean#L332) · [第 26 条 · 责令事项核对](条文补录2601.lean#L194) · [第 27 条 · 责令事项核对](条文补录2601.lean#L208) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 29 条 · 法律法规转致](条文补录1001.lean#L351) · [第 30 条 · 何时开始施行](条文补录14401.lean#L28) |
| [淮南市法治宣传教育条例](原文/淮南市法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L71) · [第 5 条 · 义务](行为规范001.lean#L586) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 9 条 · 并列行为核对](条文补录2301.lean#L152) · [第 10 条 · 义务](行为规范001.lean#L590) · [第 11 条 · 阶段义务](条文补录501.lean#L197) · [第 12 条 · 义务](行为规范001.lean#L594) · [第 13 条 · 加强工作](条文补录1701.lean#L142) · [第 14 条 · 公示公开要求](条文补录2401.lean#L50) · [第 15 条 · 义务](行为规范001.lean#L598) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 18 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 19 条 · 组织职责核对](条文补录2801.lean#L78) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L602) · [第 23 条 · 义务](行为规范001.lean#L606) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 25 条 · 义务](行为规范001.lean#L610) · [第 26 条 · 义务](行为规范001.lean#L614) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [29](淮南市法治宣传教育条例.lean#L11) · [第 30 条 · 表彰奖励适用对象核对](条文补录4801.lean#L27) · [第 31 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 32 条 · 责令限期改正事项核对](条文补录8901.lean#L71) · [第 33 条 · 处分对象及实施权限核对](条文补录8701.lean#L27) · [第 34 条 · 何时开始施行](条文补录001.lean#L1968) |
| [淮南市消防安全管理规定](原文/淮南市消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L695) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L131) · [4](淮南市消防安全管理规定.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 义务](行为规范001.lean#L20) · [9](淮南市消防安全管理规定.lean#L24) · [10](淮南市消防安全管理规定.lean#L37) · [第 11 条 · 条件禁止](条文补录401.lean#L431) · [12](淮南市消防安全管理规定.lean#L56) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [15](淮南市消防安全管理规定.lean#L73) · [16](淮南市消防安全管理规定.lean#L86) · [第 17 条 · 规定要求核对](条文补录1401.lean#L273) · [第 18 条 · 工作措施与目标分列核对](条文补录14805.lean#L12) · [第 19 条 · 数量下限](条文补录101.lean#L302) · [第 20 条 · 周期办理](条文补录1201.lean#L312) · [第 21 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 22 条 · 办理管理主体](条文补录2201.lean#L168) · [第 23 条 · 制定编制主体](条文补录2201.lean#L181) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 25 条 · 法律法规转致](条文补录1001.lean#L390) · [26](淮南市消防安全管理规定.lean#L99) · [第 27 条 · 何时开始施行](条文补录14401.lean#L42) |
| [淮南市燃放烟花爆竹管理规定](原文/淮南市燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f610b6a612bc) | 19 | [1](淮南市燃放烟花爆竹管理规定.lean#L11) · [2](淮南市燃放烟花爆竹管理规定.lean#L24) · [第 3 条 · 义务](行为规范001.lean#L648) · [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [5](淮南市燃放烟花爆竹管理规定.lean#L38) · [6](淮南市燃放烟花爆竹管理规定.lean#L54) · [7](淮南市燃放烟花爆竹管理规定.lean#L68) · [8](淮南市燃放烟花爆竹管理规定.lean#L82) · [9](淮南市燃放烟花爆竹管理规定.lean#L108) · [10](淮南市燃放烟花爆竹管理规定.lean#L126) · [11](淮南市燃放烟花爆竹管理规定.lean#L140) · [第 12 条 · 阶段义务](条文补录501.lean#L210) · [13](淮南市燃放烟花爆竹管理规定.lean#L153) · [第 14 条 · 罚款区间](数值规则.lean#L361) · [第 15 条 · 罚款区间](条文补录001.lean#L1981) · [16](淮南市燃放烟花爆竹管理规定.lean#L166) · [17](淮南市燃放烟花爆竹管理规定.lean#L179) · [第 18 条 · 法律法规转致](条文补录1001.lean#L429) · [19](淮南市燃放烟花爆竹管理规定.lean#L196) |
| [淮南市爱国卫生条例](原文/淮南市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26) | 30 | [1](淮南市爱国卫生条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L751) · [3](淮南市爱国卫生条例.lean#L24) · [第 4 条 · 义务](行为规范001.lean#L655) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 6 条 · 分项义务](条文补录301.lean#L768) · [第 7 条 · 加强工作](条文补录1701.lean#L168) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 10 条 · 逐年活动月份核对](条文补录11301.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L659) · [第 12 条 · 义务](行为规范001.lean#L663) · [第 13 条 · 义务](行为规范001.lean#L667) · [14](淮南市爱国卫生条例.lean#L37) · [第 15 条 · 标准规范核对](条文补录1401.lean#L299) · [第 16 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L671) · [第 18 条 · 义务](行为规范001.lean#L675) · [第 19 条 · 义务](行为规范001.lean#L679) · [第 20 条 · 义务](行为规范001.lean#L683) · [第 21 条 · 义务](行为规范001.lean#L687) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 23 条 · 义务](行为规范001.lean#L691) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L338) · [25](淮南市爱国卫生条例.lean#L50) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L376) · [27](淮南市爱国卫生条例.lean#L63) · [第 28 条 · 处分对象及认定核对](条文补录13701.lean#L101) · [第 29 条 · 法律法规转致](条文补录1001.lean#L442) · [第 30 条 · 何时开始施行](条文补录001.lean#L1995) |
| [淮南市电梯安全管理条例](原文/淮南市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 4 条 · 直接负责事项](条文补录801.lean#L386) · [第 5 条 · 义务](行为规范001.lean#L698) · [第 6 条 · 义务](行为规范001.lean#L702) · [第 7 条 · 义务](行为规范001.lean#L706) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 11 条 · 清单义务适用](条文补录2001.lean#L279) · [第 12 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 13 条 · 分项禁止](条文补录301.lean#L789) · [第 14 条 · 日数余量](条文补录001.lean#L2008) · [第 15 条 · 数量下限](条文补录101.lean#L314) · [第 16 条 · 可选事项正反记录核对](条文补录9701.lean#L272) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 18 条 · 日数余量](条文补录001.lean#L2022) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 20 条 · 立即办理](条文补录1201.lean#L338) · [21](淮南市电梯安全管理条例.lean#L13) · [第 22 条 · 义务](行为规范001.lean#L710) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 24 条 · 工作日数余量](条文补录001.lean#L2037) · [第 25 条 · 罚款区间](条文补录001.lean#L2051) · [第 26 条 · 罚款区间](条文补录001.lean#L2064) · [第 27 条 · 责令事项核对](条文补录2601.lean#L222) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 29 条 · 法律法规转致](条文补录1001.lean#L468) · [第 30 条 · 制定编制主体](条文补录2201.lean#L194) · [第 31 条 · 何时开始施行](条文补录14202.lean#L213) |
| [淮南市科技创新促进条例](原文/淮南市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L811) · [3](淮南市科技创新促进条例.lean#L11) · [第 4 条 · 编制文件](条文补录1601.lean#L389) · [第 5 条 · 直接负责事项](条文补录801.lean#L401) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 7 条 · 义务](行为规范001.lean#L27) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 12 条 · 鼓励事项](条文补录1501.lean#L180) · [第 13 条 · 比例下限](条文补录101.lean#L333) · [第 14 条 · 办理程度核对](条文补录2501.lean#L182) · [第 15 条 · 义务](行为规范001.lean#L31) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 17 条 · 义务](行为规范001.lean#L35) · [18](淮南市科技创新促进条例.lean#L24) · [第 19 条 · 义务](行为规范001.lean#L39) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 21 条 · 义务](行为规范001.lean#L43) · [第 22 条 · 鼓励事项](条文补录1501.lean#L194) · [第 23 条 · 支持职责核对](条文补录2801.lean#L156) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 26 条 · 并列两项任务](条文补录1101.lean#L286) · [第 27 条 · 义务](行为规范001.lean#L47) · [28](淮南市科技创新促进条例.lean#L37) |
| [淮南市舜耕山风景区管理条例](原文/淮南市舜耕山风景区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [2](淮南市舜耕山风景区管理条例.lean#L11) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L312) · [第 5 条 · 加强工作](条文补录1701.lean#L181) · [第 6 条 · 分项义务](条文补录301.lean#L828) · [第 7 条 · 义务](行为规范001.lean#L717) · [第 8 条 · 职责分工事项](条文补录801.lean#L416) · [第 9 条 · 分项义务](条文补录301.lean#L847) · [10](淮南市舜耕山风景区管理条例.lean#L24) · [第 11 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 12 条 · 鼓励事项](条文补录1501.lean#L222) · [第 13 条 · 分句条件义务](条文补录601.lean#L573) · [第 14 条 · 条件义务](条文补录401.lean#L457) · [第 15 条 · 条件义务](条文补录401.lean#L470) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 17 条 · 条件义务](条文补录401.lean#L483) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L351) · [19](淮南市舜耕山风景区管理条例.lean#L37) · [第 20 条 · 罚款区间](条文补录001.lean#L2078) · [第 21 条 · 罚款区间](数值规则.lean#L374) · [第 22 条 · 罚款区间](条文补录001.lean#L2092) · [第 23 条 · 分句条件义务](条文补录601.lean#L586) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 25 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 26 条 · 何时开始施行](条文补录001.lean#L2113) |
| [淮南市道路交通安全管理条例](原文/淮南市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 义务](行为规范001.lean#L724) · [第 4 条 · 直接负责事项](条文补录801.lean#L431) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 6 条 · 无偿办理](条文补录1201.lean#L351) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 8 条 · 标准规范核对](条文补录1401.lean#L325) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L116) · [10](淮南市道路交通安全管理条例.lean#L92) · [第 11 条 · 条件义务](条文补录401.lean#L496) · [第 12 条 · 分项义务](条文补录301.lean#L873) · [第 13 条 · 期限余量](数值规则.lean#L387) · [第 14 条 · 条件义务](条文补录401.lean#L509) · [15](淮南市道路交通安全管理条例.lean#L106) · [第 16 条 · 日数余量](条文补录001.lean#L2126) · [17](淮南市道路交通安全管理条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L728) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L599) · [20](淮南市道路交通安全管理条例.lean#L28) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 22 条 · 分句条件义务](条文补录601.lean#L612) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 24 条 · 义务](行为规范001.lean#L732) · [第 25 条 · 分句条件义务](条文补录601.lean#L625) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 27 条 · 禁止](行为规范001.lean#L736) · [第 28 条 · 阶段义务](条文补录501.lean#L223) · [第 29 条 · 分项义务](条文补录301.lean#L897) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 31 条 · 阶段禁止](条文补录501.lean#L236) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L651) · [第 33 条 · 分项义务](条文补录301.lean#L924) · [第 34 条 · 分句条件义务](条文补录601.lean#L664) · [第 35 条 · 条件义务](条文补录401.lean#L522) · [第 36 条 · 分句条件义务](条文补录601.lean#L677) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 38 条 · 义务](行为规范001.lean#L740) · [第 39 条 · 分项义务](条文补录301.lean#L942) · [第 40 条 · 分项义务](条文补录301.lean#L961) · [第 41 条 · 义务](行为规范001.lean#L744) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 43 条 · 制定文件](条文补录1601.lean#L428) · [第 44 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 45 条 · 义务与禁止](条文补录601.lean#L690) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 47 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 48 条 · 阶段义务](条文补录501.lean#L249) · [第 49 条 · 立即办理](条文补录1201.lean#L364) · [50](淮南市道路交通安全管理条例.lean#L60) · [第 51 条 · 本项后果与明列前提下的处理依据转引核对](条文补录19301.lean#L10) · [第 52 条 · 条件义务](条文补录401.lean#L535) · [第 53 条 · 罚款区间](条文补录001.lean#L2139) · [第 54 条 · 任一情形](条文补录001.lean#L2152) · [55](淮南市道路交通安全管理条例.lean#L122) · [第 56 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 57 条 · 罚款区间](条文补录001.lean#L2176) · [第 58 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L137) · [第 59 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 60 条 · 数量下限](条文补录101.lean#L350) · [第 61 条 · 何时开始施行](条文补录14202.lean#L227) |
| [淮南市中小学校不动产保护和管理条例](原文/淮南市中小学校不动产保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L54) · [第 5 条 · 义务](行为规范001.lean#L58) · [第 6 条 · 适应关系核对](条文补录2701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L62) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 12 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 13 条 · 两项禁止](条文补录601.lean#L14) · [第 14 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 15 条 · 责令事项核对](条文补录2601.lean#L12) · [第 16 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 19 条 · 何时开始施行](条文补录001.lean#L14) |
| [淮南市中小学校幼儿园规划建设条例](原文/淮南市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 条件义务](条文补录401.lean#L15) · [第 6 条 · 并列原则核对](条文补录1401.lean#L13) · [第 7 条 · 并列行为核对](条文补录2301.lean#L12) · [第 8 条 · 标准规范核对](条文补录1401.lean#L26) · [第 9 条 · 两项禁止](条文补录601.lean#L27) · [第 10 条 · 规定要求核对](条文补录1401.lean#L39) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 标准规范核对](条文补录1401.lean#L52) · [第 14 条 · 层级履行核对](条文补录4701.lean#L13) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 17 条 · 同版引条前件](条文补录10201.lean#L12) · [第 18 条 · 责令事项核对](条文补录2601.lean#L26) · [第 19 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 21 条 · 何时开始施行](条文补录001.lean#L58) |
| [淮南市优化行政审批条例](原文/淮南市优化行政审批条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录14801.lean#L11) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 4 条 · 任一情形](条文补录001.lean#L98) · [第 5 条 · 主体许可行为](条文补录901.lean#L51) · [第 6 条 · 决定审批主体](条文补录2201.lean#L38) · [第 7 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L76) · [第 9 条 · 义务](行为规范001.lean#L80) · [第 10 条 · 义务与禁止](条文补录601.lean#L53) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 12 条 · 条件禁止](条文补录401.lean#L67) · [第 13 条 · 义务](行为规范001.lean#L84) · [第 14 条 · 可选行为记录](条文补录9901.lean#L12) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 17 条 · 分句条件义务](条文补录601.lean#L66) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 19 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 20 条 · 并列三项任务](条文补录1101.lean#L78) · [第 21 条 · 任一情形](条文补录001.lean#L116) · [第 22 条 · 何时开始施行](条文补录001.lean#L135) |
| [淮南市反餐饮浪费条例](原文/淮南市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L283) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 4 条 · 义务](行为规范001.lean#L185) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 义务](行为规范001.lean#L189) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 8 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 10 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 11 条 · 条件义务](条文补录401.lean#L158) · [第 12 条 · 义务](行为规范001.lean#L193) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 16 条 · 分句条件义务](条文补录601.lean#L144) · [第 17 条 · 行使条件与完整事项](条文补录2101.lean#L51) · [第 18 条 · 责令事项核对](条文补录2601.lean#L40) · [第 19 条 · 罚款区间](条文补录001.lean#L576) · [第 20 条 · 责令事项核对](条文补录2601.lean#L54) · [第 21 条 · 罚款区间](数值规则.lean#L128) · [第 22 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 23 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 24 条 · 何时开始施行](条文补录001.lean#L590) |
| [淮南市城乡规划条例](原文/淮南市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L359) · [第 3 条 · 职责分工事项](条文补录801.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 6 条 · 层级职责核对](条文补录4701.lean#L28) · [第 7 条 · 阶段义务](条文补录501.lean#L41) · [第 8 条 · 决定审批主体](条文补录2201.lean#L77) · [第 9 条 · 标准规范核对](条文补录1401.lean#L117) · [第 10 条 · 义务](行为规范001.lean#L219) · [第 11 条 · 法律法规转致](条文补录1001.lean#L208) · [第 12 条 · 义务](行为规范001.lean#L223) · [第 13 条 · 义务](行为规范001.lean#L227) · [第 14 条 · 日数余量](条文补录001.lean#L691) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L156) · [第 16 条 · 制定文件](条文补录1601.lean#L77) · [第 17 条 · 规划方案核对](条文补录1401.lean#L130) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 19 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L29) · [第 20 条 · 期限余量](数值规则.lean#L155) · [第 21 条 · 条件义务](条文补录401.lean#L197) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 23 条 · 义务](行为规范001.lean#L231) · [第 24 条 · 条件义务](条文补录401.lean#L210) · [第 25 条 · 阶段义务](条文补录501.lean#L54) · [第 26 条 · 日数余量](条文补录001.lean#L706) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 28 条 · 数量下限](条文补录101.lean#L89) · [第 29 条 · 条件义务](条文补录401.lean#L223) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 32 条 · 数量上限](条文补录101.lean#L102) · [第 33 条 · 日数余量](条文补录001.lean#L722) · [第 34 条 · 日数余量](条文补录001.lean#L737) · [第 35 条 · 义务](行为规范001.lean#L235) · [第 36 条 · 直接负责事项](条文补录801.lean#L146) · [第 37 条 · 义务](行为规范001.lean#L239) · [第 38 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 39 条 · 主体权利行使](条文补录901.lean#L116) · [第 40 条 · 义务](行为规范001.lean#L243) · [第 41 条 · 义务](行为规范001.lean#L247) · [第 42 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 43 条 · 倍数罚款](条文补录101.lean#L118) · [第 44 条 · 责令事项核对](条文补录2601.lean#L68) · [第 45 条 · 任一情形](条文补录001.lean#L752) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 47 条 · 责令改正主体](条文补录2201.lean#L90) · [第 48 条 · 何时开始施行](条文补录18101.lean#L14) |
| [淮南市城市供水用水管理条例](原文/淮南市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L376) · [第 3 条 · 直接负责事项](条文补录801.lean#L161) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 6 条 · 日数余量](条文补录001.lean#L770) · [第 7 条 · 条件禁令分支核对](条文补录3701.lean#L68) · [第 8 条 · 标准规范核对](条文补录1401.lean#L143) · [第 9 条 · 期限余量](数值规则.lean#L170) · [第 10 条 · 前件合读与禁止行为](条文补录15301.lean#L173) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 12 条 · 并列义务](条文补录401.lean#L236) · [第 13 条 · 分句条件义务](条文补录601.lean#L196) · [第 14 条 · 提前量](条文补录101.lean#L132) · [第 15 条 · 及时办理](条文补录1201.lean#L117) · [第 16 条 · 条件许可行为](条文补录901.lean#L129) · [第 17 条 · 日数余量](条文补录001.lean#L785) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 19 条 · 义务](行为规范001.lean#L254) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 21 条 · 条件许可行为](条文补录901.lean#L142) · [第 22 条 · 禁止行为](条文补录001.lean#L800) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 24 条 · 义务](行为规范001.lean#L258) · [第 25 条 · 禁止行为](条文补录001.lean#L819) · [第 26 条 · 阶段义务](条文补录501.lean#L67) · [第 27 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 29 条 · 罚款区间](条文补录001.lean#L836) · [第 30 条 · 罚款区间](条文补录001.lean#L849) · [第 31 条 · 罚款区间](条文补录001.lean#L862) · [第 32 条 · 罚款区间](条文补录001.lean#L875) · [第 33 条 · 罚款区间](条文补录001.lean#L888) · [第 34 条 · 罚款区间](条文补录001.lean#L901) · [第 35 条 · 限期指令核对](条文补录2601.lean#L82) · [第 36 条 · 罚款区间](条文补录001.lean#L918) · [第 37 条 · 责令事项核对](条文补录2601.lean#L96) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 39 条 · 何时开始施行](条文补录14202.lean#L73) |
| [淮南市城市保障性住房条例](原文/淮南市城市保障性住房条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L265) · [第 8 条 · 明确事项核对](条文补录3001.lean#L12) · [第 9 条 · 明确事项核对](条文补录3001.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L269) · [第 11 条 · 及时办理](条文补录1201.lean#L130) · [第 12 条 · 比例下限](条文补录101.lean#L145) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 15 条 · 并列原则核对](条文补录1401.lean#L169) · [第 16 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 17 条 · 会同办理](条文补录1201.lean#L143) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 19 条 · 全部条件](条文补录001.lean#L931) · [第 20 条 · 全部条件](条文补录001.lean#L948) · [第 21 条 · 提前量](条文补录101.lean#L168) · [第 22 条 · 单独分句中的选择办理](条文补录16401.lean#L83) · [第 23 条 · 数量下限](条文补录101.lean#L180) · [第 24 条 · 义务](行为规范001.lean#L273) · [第 25 条 · 任一情形](条文补录001.lean#L965) · [第 26 条 · 阶段义务](条文补录501.lean#L80) · [第 27 条 · 日数余量](条文补录001.lean#L981) · [第 28 条 · 分项义务](条文补录301.lean#L394) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 30 条 · 义务](行为规范001.lean#L277) · [第 31 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 32 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 33 条 · 期限余量](数值规则.lean#L184) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 37 条 · 罚款区间](条文补录001.lean#L994) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 39 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 41 条 · 何时开始施行](条文补录14202.lean#L87) |
| [淮南市城市市容和环境卫生管理条例](原文/淮南市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L284) · [第 6 条 · 职责分工事项](条文补录801.lean#L176) · [第 7 条 · 工作日数余量](条文补录001.lean#L1007) · [第 8 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 9 条 · 条件许可行为](条文补录901.lean#L155) · [第 10 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 11 条 · 制定编制主体](条文补录2201.lean#L103) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 13 条 · 罚款区间](条文补录001.lean#L1021) · [第 14 条 · 义务](行为规范001.lean#L288) · [第 15 条 · 义务](行为规范001.lean#L292) · [第 16 条 · 罚款区间](条文补录001.lean#L1049) · [第 17 条 · 阶段义务](条文补录501.lean#L93) · [第 18 条 · 条件义务](条文补录401.lean#L249) · [第 19 条 · 罚款区间](条文补录001.lean#L1063) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 21 条 · 罚款区间](条文补录001.lean#L1079) · [第 22 条 · 罚款区间](条文补录001.lean#L1095) · [第 23 条 · 罚款区间](数值规则.lean#L198) · [第 24 条 · 罚款区间](条文补录001.lean#L1111) · [第 25 条 · 罚款区间](条文补录001.lean#L1126) · [第 26 条 · 罚款区间](条文补录001.lean#L1140) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 28 条 · 两项禁止](条文补录601.lean#L209) · [第 29 条 · 罚款区间](条文补录001.lean#L1156) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 32 条 · 罚款区间](条文补录001.lean#L1172) · [第 33 条 · 罚款区间](条文补录001.lean#L1187) · [第 34 条 · 并列行为核对](条文补录2301.lean#L54) · [第 35 条 · 罚款区间](条文补录001.lean#L1201) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 37 条 · 罚款区间](条文补录001.lean#L1216) · [第 38 条 · 罚款区间](条文补录001.lean#L1235) · [第 39 条 · 罚款区间](条文补录001.lean#L1250) · [第 40 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 41 条 · 罚款区间](条文补录001.lean#L1266) · [第 42 条 · 罚款区间](条文补录001.lean#L1281) · [第 43 条 · 罚款上限](条文补录101.lean#L196) · [第 44 条 · 并列行为核对](条文补录2301.lean#L68) · [第 45 条 · 周期办理](条文补录1201.lean#L156) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 47 条 · 分句条件禁止](条文补录601.lean#L222) · [第 48 条 · 罚款区间](条文补录001.lean#L1296) · [第 49 条 · 何时开始施行](条文补录14202.lean#L101) |
| [淮南市城市管理行政执法条例](原文/淮南市城市管理行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L510) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 并列义务](条文补录401.lean#L288) · [第 6 条 · 适用语境与选择办理](条文补录13801.lean#L45) · [第 7 条 · 分句条件义务](条文补录601.lean#L274) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 9 条 · 义务](行为规范001.lean#L361) · [第 10 条 · 及时办理](条文补录1201.lean#L182) · [第 11 条 · 工作日数余量](条文补录001.lean#L1466) · [第 12 条 · 义务](行为规范001.lean#L365) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 14 条 · 义务](行为规范001.lean#L369) · [第 15 条 · 数量下限](条文补录101.lean#L209) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 17 条 · 工作日数余量](条文补录001.lean#L1484) · [第 18 条 · 分句条件义务](条文补录601.lean#L287) · [第 19 条 · 义务](行为规范001.lean#L373) · [第 20 条 · 加强工作](条文补录1701.lean#L77) · [第 21 条 · 期限余量](数值规则.lean#L239) · [第 22 条 · 分项义务](条文补录301.lean#L527) · [第 23 条 · 分句条件义务](条文补录601.lean#L300) · [第 24 条 · 分句条件义务](条文补录601.lean#L313) · [第 25 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 26 条 · 局部规范选项与范围](条文补录21701.lean#L9) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 28 条 · 加强工作](条文补录1701.lean#L90) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 31 条 · 义务](行为规范001.lean#L377) · [第 32 条 · 义务](行为规范001.lean#L381) · [第 33 条 · 义务](行为规范001.lean#L385) · [第 34 条 · 义务](行为规范001.lean#L389) · [第 35 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 36 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 37 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 38 条 · 何时开始施行](条文补录14202.lean#L129) |
| [淮南市城市绿化条例](原文/淮南市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 6 条 · 义务](行为规范001.lean#L396) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 规划方案核对](条文补录1401.lean#L195) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 11 条 · 阶段义务](条文补录501.lean#L106) · [第 12 条 · 条件义务](条文补录401.lean#L301) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 14 条 · 义务](行为规范001.lean#L400) · [第 15 条 · 分句条件义务](条文补录601.lean#L339) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L138) · [第 17 条 · 分句条件义务](条文补录601.lean#L352) · [第 18 条 · 工作日数余量](条文补录001.lean#L1503) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 20 条 · 并列行为核对](条文补录2301.lean#L96) · [第 21 条 · 数量上限](条文补录101.lean#L222) · [第 22 条 · 前件合读与禁止行为](条文补录15301.lean#L191) · [第 23 条 · 分句条件义务](条文补录601.lean#L365) · [第 24 条 · 条件下的义务与禁止](条文补录601.lean#L378) · [第 25 条 · 禁止行为](条文补录001.lean#L1517) · [第 26 条 · 限期指令核对](条文补录2601.lean#L110) · [第 27 条 · 限期指令核对](条文补录2601.lean#L124) · [第 28 条 · 罚款区间](条文补录001.lean#L1539) · [第 29 条 · 罚款区间](条文补录001.lean#L1552) · [第 30 条 · 罚款区间](数值规则.lean#L253) · [第 31 条 · 倍数罚款](条文补录101.lean#L235) · [第 32 条 · 罚款区间](条文补录001.lean#L1565) · [第 33 条 · 罚款区间](条文补录001.lean#L1578) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 35 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 36 条 · 何时开始施行](条文补录001.lean#L1592) |
| [淮南市城市集中供热管理条例](原文/淮南市城市集中供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 鼓励事项](条文补录1501.lean#L82) · [第 6 条 · 义务](行为规范001.lean#L407) · [第 7 条 · 义务](行为规范001.lean#L411) · [第 8 条 · 分句条件义务](条文补录601.lean#L391) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 11 条 · 条件义务](条文补录401.lean#L314) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 13 条 · 标准规范核对](条文补录1401.lean#L208) · [第 14 条 · 阶段义务](条文补录501.lean#L119) · [第 15 条 · 条件禁止](条文补录401.lean#L327) · [第 16 条 · 义务](行为规范001.lean#L415) · [第 17 条 · 义务](行为规范001.lean#L419) · [第 18 条 · 义务](行为规范001.lean#L423) · [第 19 条 · 工作日数余量](条文补录001.lean#L1605) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 23 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 24 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L427) · [第 26 条 · 立即办理](条文补录1201.lean#L195) · [第 27 条 · 及时办理](条文补录1201.lean#L208) · [第 28 条 · 禁止行为](条文补录001.lean#L1620) · [第 29 条 · 必经手续要求](条文补录3501.lean#L13) · [第 30 条 · 倍数罚款](条文补录101.lean#L249) · [第 31 条 · 罚款区间](条文补录001.lean#L1638) · [第 32 条 · 罚款区间](条文补录001.lean#L1651) · [第 33 条 · 罚款区间](数值规则.lean#L266) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L179) · [第 36 条 · 何时开始施行](条文补录14202.lean#L143) |
| [淮南市市政设施管理条例](原文/淮南市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L29) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 5 条 · 可选行为及其限定核对](条文补录7601.lean#L156) · [第 6 条 · 可选办理方式](条文补录3101.lean#L82) · [第 7 条 · 义务和权利分句分别核对](条文补录10301.lean#L60) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 9 条 · 义务](行为规范001.lean#L492) · [第 10 条 · 日数余量](条文补录001.lean#L1760) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 13 条 · 条件义务](条文补录401.lean#L366) · [第 14 条 · 分句条件义务](条文补录601.lean#L404) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 17 条 · 日数余量](条文补录001.lean#L1774) · [第 18 条 · 办理管理主体](条文补录2201.lean#L116) · [第 19 条 · 办理管理主体](条文补录2201.lean#L129) · [第 20 条 · 逐项履行和适用性核对](条文补录7901.lean#L45) · [第 21 条 · 及时办理](条文补录1201.lean#L234) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 23 条 · 及时办理](条文补录1201.lean#L247) · [第 24 条 · 禁止](行为规范001.lean#L496) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 26 条 · 日数余量](条文补录001.lean#L1790) · [第 27 条 · 阶段禁止](条文补录501.lean#L132) · [第 28 条 · 并列行为核对](条文补录2301.lean#L124) · [第 29 条 · 分项义务](条文补录301.lean#L584) · [第 30 条 · 阶段义务](条文补录501.lean#L145) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 32 条 · 分句条件义务](条文补录601.lean#L430) · [第 33 条 · 禁止行为](条文补录001.lean#L1803) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 35 条 · 规划方案核对](条文补录1401.lean#L234) · [第 36 条 · 直接负责事项](条文补录801.lean#L266) · [第 37 条 · 普遍禁止](条文补录701.lean#L66) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 42 条 · 禁止行为](条文补录001.lean#L1826) · [第 43 条 · 并列原则核对](条文补录1401.lean#L247) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 45 条 · 必经手续要求](条文补录3501.lean#L41) · [第 46 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 47 条 · 罚款区间](条文补录001.lean#L1845) · [第 48 条 · 罚款区间](数值规则.lean#L306) · [第 49 条 · 罚款区间](条文补录001.lean#L1861) · [第 50 条 · 罚款区间](条文补录001.lean#L1876) · [第 51 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 52 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 53 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 54 条 · 参照执行与事项核对](条文补录8501.lean#L207) · [第 55 条 · 何时开始施行](条文补录14202.lean#L171) |
| [淮南市扬尘污染防治条例](原文/淮南市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L606) · [第 3 条 · 并列原则核对](条文补录1401.lean#L260) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 并列两项任务](条文补录1101.lean#L182) · [第 7 条 · 义务](行为规范001.lean#L503) · [第 8 条 · 义务](行为规范001.lean#L507) · [第 9 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 10 条 · 义务](行为规范001.lean#L511) · [第 11 条 · 清单义务适用](条文补录2001.lean#L195) · [第 12 条 · 义务](行为规范001.lean#L515) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 15 条 · 清单义务适用](条文补录2001.lean#L209) · [第 16 条 · 清单义务适用](条文补录2001.lean#L223) · [第 17 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 18 条 · 清单义务适用](条文补录2001.lean#L237) · [第 19 条 · 清单义务适用](条文补录2001.lean#L251) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 21 条 · 并列行为核对](条文补录2301.lean#L138) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 23 条 · 清单义务适用](条文补录2001.lean#L265) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 25 条 · 责令事项核对](条文补录2601.lean#L166) · [第 26 条 · 罚款区间](数值规则.lean#L319) · [第 27 条 · 罚款区间](条文补录001.lean#L1889) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 29 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L28) · [第 30 条 · 履职行为处分核对](条文补录3401.lean#L124) · [第 31 条 · 法律法规转致](条文补录1001.lean#L286) · [第 32 条 · 何时开始施行](条文补录14202.lean#L185) |
| [淮南市水资源管理条例](原文/淮南市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L678) · [第 3 条 · 加强工作](条文补录1701.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [第 6 条 · 阶段义务](条文补录501.lean#L171) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 9 条 · 制定编制主体](条文补录2201.lean#L155) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 11 条 · 可选行为记录](条文补录9901.lean#L50) · [第 12 条 · 工作日数余量](条文补录001.lean#L1940) · [第 13 条 · 并列两项任务](条文补录1101.lean#L234) · [第 14 条 · 义务](行为规范001.lean#L575) · [第 15 条 · 义务](行为规范001.lean#L579) · [第 16 条 · 加强工作](条文补录1701.lean#L129) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 18 条 · 条件下的两项禁止](条文补录601.lean#L534) · [第 19 条 · 及时办理](条文补录1201.lean#L299) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 22 条 · 组织开展职责核对](条文补录2801.lean#L65) · [第 23 条 · 阶段禁止](条文补录501.lean#L184) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 26 条 · 罚款区间](数值规则.lean#L348) · [第 27 条 · 倍数罚款](条文补录101.lean#L288) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 29 条 · 何时开始施行](条文补录001.lean#L1955) |
| [淮南市淮南牛肉汤产业发展条例](原文/淮南市淮南牛肉汤产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L711) · [第 3 条 · 并列原则核对](条文补录1401.lean#L286) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L621) · [第 7 条 · 加强工作](条文补录1701.lean#L155) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 12 条 · 义务](行为规范001.lean#L625) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 15 条 · 分项义务](条文补录301.lean#L728) · [第 16 条 · 推动职责核对](条文补录2801.lean#L104) · [第 17 条 · 鼓励事项](条文补录1501.lean#L124) · [第 18 条 · 并列三项任务](条文补录1101.lean#L247) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 21 条 · 鼓励事项](条文补录1501.lean#L138) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 23 条 · 办理程度核对](条文补录2501.lean#L156) · [第 24 条 · 并列三项任务](条文补录1101.lean#L260) · [第 25 条 · 并列两项任务](条文补录1101.lean#L273) · [第 26 条 · 义务](行为规范001.lean#L629) · [第 27 条 · 两项禁止](条文补录601.lean#L560) · [第 28 条 · 义务](行为规范001.lean#L633) · [第 29 条 · 推动职责核对](条文补录2801.lean#L117) · [第 30 条 · 义务](行为规范001.lean#L637) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 32 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 33 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 34 条 · 直接负责事项](条文补录801.lean#L356) · [第 35 条 · 义务](行为规范001.lean#L641) · [第 36 条 · 鼓励事项](条文补录1501.lean#L152) · [第 37 条 · 推动职责核对](条文补录2801.lean#L130) · [第 38 条 · 支持职责核对](条文补录2801.lean#L143) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 40 条 · 并列义务](条文补录401.lean#L444) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 42 条 · 法律法规转致](条文补录1001.lean#L416) · [43](施行日期.lean#L1) |
| [淮南市保护和发展花鼓灯艺术条例](原文/淮南市保护和发展花鼓灯艺术条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d730791627) | 待核 | [原文第 29 行](原文/淮南市保护和发展花鼓灯艺术条例.md?plain=1#L29) · [节选 · 适用范围](条文节选.lean#L8) |
| [淮南市各级人民代表大会常务委员会讨论、决定重大事项的规定](原文/淮南市各级人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1aeed20a0) | 待核 | [原文第 125 行](原文/淮南市各级人民代表大会常务委员会讨论、决定重大事项的规定.md?plain=1#L125) · [节选 · 禁止](条文节选.lean#L28) |
| [淮南市财政监督条例](原文/淮南市财政监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e82fda2768) | 待核 | [原文第 37 行](原文/淮南市财政监督条例.md?plain=1#L37) · [节选 · 行为要求](条文节选.lean#L53) |
| [淮南市采煤塌陷地治理条例](原文/淮南市采煤塌陷地治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed01c6fb92cfa) | 待核 | [原文第 28 行](原文/淮南市采煤塌陷地治理条例.md?plain=1#L28) · [节选 · 适用范围](条文节选.lean#L78) |
| [淮南市防御雷电灾害条例](原文/淮南市防御雷电灾害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed03251742feb) | 待核 | [原文第 27 行](原文/淮南市防御雷电灾害条例.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L98) |
