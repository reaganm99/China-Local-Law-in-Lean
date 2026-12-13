# 合肥市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 66 件**　共归档 66 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 2,622 / 2,622 个可计条号，其中 2,557 条涉及具体规则，另有 65 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [合肥市中小学校学生人身伤害事故预防与处理条例](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1)

索引公布日 2018-06-08，施行日 2018-07-01。

> 第三十五条　学生人身伤害事故当事人以及其他有关人员，在事故处理过程中，扰乱学校正常教育教学秩序，或者侵犯学校、教职工、学生合法权益的，学校应当报告公安机关处理；造成学校财产损失的，依法承担赔偿责任。

[第 35 条 · 第一句，学校报告义务 · 查看 Lean 形式化](合肥市中小学校学生人身伤害事故预防与处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句，学校报告义务。事故当事人或其他有关人员在处理过程中扰乱正常教育教学秩序或侵犯相关合法权益的，学校应报告公安机关。 -/
def SchoolReportRequired (participantOrRelated duringHandling orderDisrupted
    rightsInfringed : Prop) : Prop :=
  participantOrRelated ∧ duringHandling ∧ (orderDisrupted ∨ rightsInfringed)

theorem school_report_when_order_disrupted_or_rights_infringed
    {participantOrRelated duringHandling orderDisrupted rightsInfringed : Prop}
    (hPerson : participantOrRelated) (hProcess : duringHandling)
    (hTrigger : orderDisrupted ∨ rightsInfringed) :
    SchoolReportRequired participantOrRelated duringHandling orderDisrupted rightsInfringed :=
  ⟨hPerson, hProcess, hTrigger⟩

example : SchoolReportRequired True True False True := ⟨trivial, trivial, Or.inr trivial⟩
example : ¬ SchoolReportRequired True False True False := fun h => h.2.1
```

</details>

### [合肥市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb)

施行日 2001-07-01。

> 第二条　市人民代表大会及其常务委员会制定、修改、废止和解释法规，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](合肥市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。适用于市人大及其常委会制定、修改、废止和解释法规 -/
inductive LegislativeAction where
  | enact | amend | repeal | interpret | other
def covered (cityCongressOrCommittee : Bool) (action : LegislativeAction) : Bool :=
  match action with
  | .other => false
  | _ => cityCongressOrCommittee
theorem interpretationCovered : covered true .interpret = true := rfl
example : covered true .repeal = true := by decide
example : covered false .enact = false := by decide
```

</details>

> 第四条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的法规进行补充和修改，但是不得同该法规的基本原则相抵触。

[第 4 条 · 闭会期间补充修改 · 查看 Lean 形式化](合肥市人民代表大会及其常务委员会立法条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间补充修改。常委会闭会期间补充或修改市人大所制定法规须遵守其基本原则 -/
def committeeAmendment (inRecess congressLaw respectsPrinciples : Bool) : Bool :=
  inRecess && congressLaw && respectsPrinciples
theorem conflictPrecludesAmendment :
    committeeAmendment true true false = false := rfl
example : committeeAmendment true true true = true := by decide
example : committeeAmendment false true true = false := by decide
```

</details>

> 第十一条　市人民代表大会法制委员会根据各代表团的审议意见和其他方面的意见对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。

[第 11 条 · 统一审议及印发 · 查看 Lean 形式化](合肥市人民代表大会及其常务委员会立法条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一审议及印发。法制委员会统一审议并提交报告与修改稿，重要分歧须在报告中说明，主席团审议通过后印发 -/
def reviewForCirculation (unifiedReview report draft dissent explained presidiumApproved : Bool) : Bool :=
  unifiedReview && report && draft && (!dissent || explained) && presidiumApproved
theorem dissentMustBeExplained :
    reviewForCirculation true true true true false true = false := rfl
example : reviewForCirculation true true true true true true = true := by decide
example : reviewForCirculation true true true false false false = false := by decide
```

</details>

> 第二十二条　经市人民代表大会常务委员会会议一次审议即可以交付表决的法规案，在全体会议上听取提案人的说明，印发或者听取有关专门委员会或者工作委员会的审查意见，由分组会议审议；法制委员会在全体会议上作关于法规草案审议结果的报告，并提出法规草案表决稿。

[第 22 条 · 一次审议程序 · 查看 Lean 形式化](合肥市人民代表大会及其常务委员会立法条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一次审议程序。全体会议听取提案说明，印发或听取委员会审查意见，分组审议，法制委员会作报告并提出表决稿 -/
def singleReview (sponsorHeard reviewPrinted reviewHeard groupReview reportToPlenary votingDraft : Bool) : Bool :=
  sponsorHeard && (reviewPrinted || reviewHeard) && groupReview && reportToPlenary && votingDraft
theorem writtenReviewSuffices : singleReview true true false true true true = true := rfl
example : singleReview true false true true true true = true := by decide
example : singleReview true false false true true true = false := by decide
```

</details>

> 第三十条　列入市人民代表大会常务委员会会议审议的法规案，因各方面意见分歧较大搁置满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程的，由主任会议向常务委员会报告，该法规案终止审议。

[第 30 条 · 终止审议 · 查看 Lean 形式化](合肥市人民代表大会及其常务委员会立法条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 终止审议。因较大分歧搁置满两年，或暂不表决且两年未再次列入议程，主任会议报告并终止审议 -/
def endReview (listed disagreement deferred relisted : Bool) (shelvedYears deferredYears : Nat) : Bool :=
  listed && ((disagreement && decide (2 ≤ shelvedYears)) ||
    (deferred && !relisted && decide (2 ≤ deferredYears)))
theorem twoYearsWithoutRelisting : endReview true false true false 0 2 = true := by decide
example : endReview true true false false 2 0 = true := by decide
example : endReview true false true true 0 2 = false := by decide
```

</details>

> 第四十条　交付市人民代表大会及其常务委员会全体会议表决未获通过的法规案，如果提案人仍然认为应当制定该法规，可以按照本条例规定的程序重新提出，由主席团或者主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请下一次市人民代表大会会议审议决定。

[第 40 条 · 未通过议案重新提出 · 查看 Lean 形式化](合肥市人民代表大会及其常务委员会立法条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未通过议案重新提出。提案人仍认为有必要时可依程序重提，全体会议未通过且属市人大会议的须提请下次市人大 -/
def resubmissionRoute (rejected necessary procedure congress : Bool) : Option Bool :=
  if rejected && necessary && procedure then some congress else none
theorem congressRejectionReturnsToCongress :
    resubmissionRoute true true true true = some true := rfl
example : resubmissionRoute true true true false = some false := by decide
example : resubmissionRoute true false true true = none := by decide
```

</details>

### [合肥市优化投资环境条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381)

施行日 2013-07-01。

> 第三条　本条例所称优化投资环境，是指市、县（市）区人民政府通过制定和实施有关政策、措施，引导、鼓励和支持投资者投资创业；行政机关依法行政，提高效能，为投资者和企业提供公开透明、公正廉洁、便捷高效的服务，维护统一开放、公平竞争、诚实守信的投资环境。

[第 3 条 · 优化投资环境的构成 · 查看 Lean 形式化](合肥市优化投资环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优化投资环境的构成。市县区政府制定实施政策措施并引导鼓励支持投资创业，行政机关依法行政，提高效能，提供规定服务并维护规定的投资环境 -/
def investmentEnvironment (adopted implemented guided encouraged supported lawful efficient
    openTransparent impartialClean convenientEfficient unifiedOpen fairCompetition trustworthy : Bool) : Bool :=
  adopted && implemented && guided && encouraged && supported && lawful && efficient &&
    openTransparent && impartialClean && convenientEfficient && unifiedOpen && fairCompetition && trustworthy

theorem implementationRequired (a b c d e f g h i j k l : Bool) :
    investmentEnvironment a false b c d e f g h i j k l = false := by
  simp [investmentEnvironment]

example : investmentEnvironment true true true true true true true true true true true true true = true := rfl
example : investmentEnvironment true false true true true true true true true true true true true = false := rfl
```

</details>

### [合肥市全民健身场地设施条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14)

2024年8月28日通过，2024年9月29日安徽省人大常委会批准，2024年10月15日公布。

> 第十三条　公共全民健身场地设施的重建、改建应当按照国家的规定办理报批手续，其配置标准、建筑面积等不得降低。

[第 13 条 · 全文 · 查看 Lean 形式化](合肥市全民健身场地设施条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsNamedRequirements (beforeArea afterArea : Nat)
    (approvalProper configurationMaintained : Bool) : Prop :=
  approvalProper = true ∧ configurationMaintained = true ∧ beforeArea ≤ afterArea

theorem area_decrease_precludes_compliance (beforeArea afterArea : Nat)
    (approvalProper configurationMaintained : Bool) (h : afterArea < beforeArea) :
    ¬ meetsNamedRequirements beforeArea afterArea approvalProper configurationMaintained := by
  intro meets
  exact Nat.not_lt_of_ge meets.2.2 h

example : meetsNamedRequirements 100 100 true true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 99 true true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 100 false true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 100 true false := by unfold meetsNamedRequirements; decide
```

</details>

### [合肥市公共资源交易管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b)

索引公布日 2019-10-16，施行日 2020-01-01。

> 第十八条　公共资源交易项目单位可以根据项目需要和公平合理原则，提出竞争主体资格条件,不得以不合理的条件排斥、限制、歧视潜在公共资源交易竞争主体。

[第 18 条 · 全文 · 查看 Lean 形式化](合肥市公共资源交易管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。项目单位依项目需要和公平合理原则提出资格条件，不得借不合理条件排斥、限制或歧视潜在主体。 -/
def qualificationConditionPermitted18 (publicResourceProject projectNeed fair reasonable excludes restricts discriminates : Bool) : Bool := publicResourceProject && projectNeed && fair && reasonable && !(excludes || restricts || discriminates)
theorem qualificationConditionPermitted18Positive : qualificationConditionPermitted18 true true true true false false false = true := rfl
example : qualificationConditionPermitted18 true true true true false false false = true := rfl
example : qualificationConditionPermitted18 true true true false true false false = false := rfl
```

</details>

### [合肥市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559)

索引公布日 2022-10-13，施行日 2022-11-01。

> 第十七条　养犬登记证有效期为一年。期满后需要继续养犬的，养犬人应当在期满前三十日内，持犬只免疫证明和养犬登记证到公安机关规定的地点办理养犬登记延续手续。

[第 17 条 · 全文 · 查看 Lean 形式化](合肥市养犬管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。登记证一年有效，继续养犬在期满前30日内携证明与登记证至指定地点延续。 -/
def dogCertificateValidityYears17 : Nat := 1
def validDogRenewal17 (continuesDog immunizationProof registrationCertificate designatedSite : Bool)
    (daysBeforeExpiry : Nat) : Bool :=
  continuesDog && immunizationProof && registrationCertificate && designatedSite &&
    decide (1 ≤ daysBeforeExpiry ∧ daysBeforeExpiry ≤ 30)
theorem dogRenewalWindow17 : validDogRenewal17 true true true true 30 = true := by decide
example : validDogRenewal17 true true true true 31 = false := by decide
example : validDogRenewal17 true false true true 10 = false := by decide
```

</details>

> 第二十二条　禁止携带犬只乘坐公共交通工具。
> 禁止携带犬只进入室内公共场所和设有禁入标识的室外公共场所。
> 禁止携带犬只进入医院、学校，机关、团体、企事业单位办公区等公共场所。
> 导盲犬、助残犬等辅助犬只以及工作犬只除外。

[第 22 条 · 全条，携犬禁入和犬只例外 · 查看 Lean 形式化](合肥市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条，携犬禁入和犬只例外。公共交通及条文列举的公共场所限制携犬，辅助犬和工作犬除外。 -/
def DogEntryForbidden (publicTransit indoorPublic signedOutdoor otherListedPublic
    assistanceDog workingDog : Bool) : Bool :=
  (publicTransit || indoorPublic || signedOutdoor || otherListedPublic) &&
    !(assistanceDog || workingDog)

theorem dog_entry_forbidden_at_listed_place
    {publicTransit indoorPublic signedOutdoor otherListedPublic : Bool}
    (hPlace : (publicTransit || indoorPublic || signedOutdoor || otherListedPublic) = true) :
    DogEntryForbidden publicTransit indoorPublic signedOutdoor otherListedPublic false false = true := by
  simp [DogEntryForbidden, hPlace]

example : DogEntryForbidden false false true false false false = true := by decide
example : DogEntryForbidden true true false false true false = false := by decide
example : DogEntryForbidden false false false true false true = false := by decide
```

</details>

> 第二十七条　犬只收容场所应当收容下列犬只：
> （一）走失犬只；
> （二）无主犬只；
> （三）养犬人送交的犬只；
> （四）没收的犬只。

[第 27 条 · 全条，犬只收容 · 查看 Lean 形式化](合肥市养犬管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条，犬只收容。收容场所对走失、无主、养犬人送交或没收的犬只负有收容义务。 -/
def DogShelterRequired (lost ownerless surrendered confiscated : Prop) : Prop :=
  lost ∨ ownerless ∨ surrendered ∨ confiscated

theorem shelter_required_for_lost_or_surrendered_dog
    {lost ownerless surrendered confiscated : Prop}
    (h : lost ∨ surrendered) : DogShelterRequired lost ownerless surrendered confiscated := by
  rcases h with hLost | hSurrendered
  · exact Or.inl hLost
  · exact Or.inr (Or.inr (Or.inl hSurrendered))

example : DogShelterRequired False True False False := Or.inr (Or.inl trivial)
example : ¬ DogShelterRequired False False False False := by
  simp [DogShelterRequired]
```

</details>

### [合肥市劳动用工条例](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5)

索引公布日 2018-06-08，施行日 2018-07-01。

> 第二十三条　用人单位已按照国家和地方有关改制、主辅分离、政策性破产、企业关闭退出和富余人员安置等规定，与劳动者办理了解除劳动合同手续并依法支付经济补偿的，新用人单位与劳动者在计算支付经济补偿的工作年限时，原用人单位的工作年限不连续计算。

[第 23 条 · 全文 · 查看 Lean 形式化](合肥市劳动用工条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。所列转制情形原单位已办理解除并依法付补偿时，新单位计补偿工龄不连续计入原工龄。 -/
def priorServiceExcluded23 (coveredRestructuring terminationCompleted compensationLawfullyPaid newEmployerCalculates : Bool) : Bool := coveredRestructuring && terminationCompleted && compensationLawfullyPaid && newEmployerCalculates
theorem priorServiceExcluded23Positive : priorServiceExcluded23 true true true true = true := rfl
example : priorServiceExcluded23 true true true true = true := rfl
example : priorServiceExcluded23 true true false true = false := rfl
```

</details>

### [合肥市地下管线条例](https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293)

索引公布日 2018-12-29，施行日 2019-03-01。

> 第九条　在中心城区，不得规划新建生产经营性危险化学品输送管线。
> 其他地区新建的危险化学品输送管线，不得在穿越其他管线等地下设施时形成密闭空间，且距离应当满足有关技术标准、规范要求。

[第 9 条 · 危险化学品输送管线新建项目的规划及合规判定 · 查看 Lean 形式化](合肥市地下管线条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险化学品输送管线新建项目的规划及合规判定。中心城区不得规划新建生产经营性危险化学品输送管线；其他地区的新建管线穿越地下设施时不得形成密闭空间，距离须符合有关要求。 -/
def centralPlanningProhibited (centralArea productionOrBusiness : Bool) : Bool :=
  centralArea && productionOrBusiness

def meetsCrossingRule (crossesUndergroundFacility formsEnclosedSpace distanceComplies : Bool) :
    Bool :=
  !crossesUndergroundFacility || (!formsEnclosedSpace && distanceComplies)

theorem outsideCrossingRequiresBothConditions (enclosed distanceComplies : Bool) :
    meetsCrossingRule true enclosed distanceComplies = true ↔
      enclosed = false ∧ distanceComplies = true := by
  cases enclosed <;> cases distanceComplies <;> decide

example : centralPlanningProhibited true true = true := rfl
example : centralPlanningProhibited false true = false := rfl
example : meetsCrossingRule true false true = true := rfl
example : meetsCrossingRule true true true = false := rfl
example : meetsCrossingRule true false false = false := rfl
```

</details>

### [合肥市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5)

施行日 2013-01-01。

> 第十五条　修建性详细规划的内容应当包括：建设条件分析、空间布局、日照分析、景观设计、交通组织方案和设计、消防设计、市政工程管线规划设计、节能设计、管线综合、竖向规划和建设时序等。

[第 15 条 · 修建性详细规划列明的内容 · 查看 Lean 形式化](合肥市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修建性详细规划列明的内容。规划应纳入条文列明的内容项目。 -/
structure DetailedPlanContents where
  siteConditions : Bool
  spatialLayout : Bool
  sunlight : Bool
  landscape : Bool
  trafficOrganizationAndDesign : Bool
  fireDesign : Bool
  utilityNetworkDesign : Bool
  energyEfficiency : Bool
  utilityCoordination : Bool
  verticalPlan : Bool
  constructionSchedule : Bool

def listedDetailedPlanContentsPresent (plan : DetailedPlanContents) : Bool :=
  plan.constructionSchedule && plan.siteConditions && plan.spatialLayout &&
    plan.sunlight && plan.landscape && plan.trafficOrganizationAndDesign &&
    plan.fireDesign && plan.utilityNetworkDesign && plan.energyEfficiency &&
    plan.utilityCoordination && plan.verticalPlan

theorem missingScheduleIncomplete (plan : DetailedPlanContents)
    (missing : plan.constructionSchedule = false) :
    listedDetailedPlanContentsPresent plan = false := by
  simp [listedDetailedPlanContentsPresent, missing]

example :
    listedDetailedPlanContentsPresent ⟨true, true, true, true, true, true, true, true, true, true, true⟩ =
      true := rfl
example :
    listedDetailedPlanContentsPresent ⟨true, true, false, true, true, true, true, true, true, true, true⟩ =
      false := rfl
```

</details>

> 第十六条　乡规划和村庄规划一般分为乡总体规划、村庄总体规划和乡建设规划、村庄建设规划。
> 乡总体规划的主要内容应当包括：乡级行政区域内的村庄、集镇布点，村庄和集镇的位置、性质、规模和发展方向，村庄和集镇的交通、供水、排水、供电、邮电、商业、绿化、消防设施和器材、污水处理、垃圾收集和处理、环境卫生等生产和生活服务设施的配置。
> 村庄总体规划主要内容应当包括：村庄布点，村庄的位置、性质、规模和发展方向，村庄的交通、供水、排水、供电、邮电、商业、绿化、消防设施和器材、污水处理、垃圾收集和处理、环境卫生等生产和生活服务设施的配置。
> 乡建设规划的主要内容应当包括：住宅、乡（镇）村企业、乡（镇）村公共设施、公益事业等各项建设的用地布局、用地规模，有关的经济技术指标，近期建设工程以及重点地段建设具体安排。
> 村庄建设规划的主要内容应当包括：道路、住宅、供水、排水、供电、垃圾收集、生活污水处理等农村生产、生活服务设施的配置，公益事业、畜禽养殖场所等各项建设的用地布局、建设要求，以及对耕地等自然资源和历史文化遗产、防灾减灾等的具体安排。

[第 16 条 · 乡和村庄总体规划与建设规划的列明内容类别 · 查看 Lean 形式化](合肥市城乡规划条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡和村庄总体规划与建设规划的列明内容类别。乡与村庄的总体规划均包括布局、发展和服务设施配置。乡建设规划与村庄建设规划分别具有条文列举的建设事项。 -/
inductive RuralPlan where
  | townshipMaster | villageMaster | townshipConstruction | villageConstruction

inductive RuralPlanTopic where
  | settlementDistribution | settlementProfile | developmentDirection
  | settlementServices | landLayout | landScale | economicTechnicalIndicators
  | nearTermProjects | priorityAreaArrangements | ruralServiceFacilities
  | constructionRequirements | naturalResources | culturalHeritage | disasterReduction
  deriving DecidableEq

def listedRuralPlanTopics : RuralPlan → List RuralPlanTopic
  | .townshipMaster | .villageMaster =>
      [.settlementDistribution, .settlementProfile, .developmentDirection, .settlementServices]
  | .townshipConstruction =>
      [.landLayout, .landScale, .economicTechnicalIndicators, .nearTermProjects, .priorityAreaArrangements]
  | .villageConstruction =>
      [.ruralServiceFacilities, .landLayout, .constructionRequirements, .naturalResources,
        .culturalHeritage, .disasterReduction]

theorem bothMasterPlansAddressDevelopment :
    .developmentDirection ∈ listedRuralPlanTopics .townshipMaster ∧
    .developmentDirection ∈ listedRuralPlanTopics .villageMaster := by decide

example : .culturalHeritage ∈ listedRuralPlanTopics .villageConstruction := by decide
example : .nearTermProjects ∉ listedRuralPlanTopics .villageMaster := by decide
```

</details>

### [合肥市城市更新条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9)

索引公布日 2026-10-09，施行日 2026-11-01。

> 第三十二条　城市更新范围内无法单独出具规划条件或者难以独立开发的零星地块，在符合国土空间详细规划的前提下，经有批准权的人民政府批准，以划拨或者协议有偿使用方式纳入周边地块一并更新。

[第 32 条 · 全文 · 查看 Lean 形式化](合肥市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。零星地块符合无法独立出具规划条件或开发困难、规划合规和有权政府批准条件，可经划拨或有偿协议与相邻地块一并更新。 -/
def jointParcelRenewal32 (withinRenewal scatteredParcel noSeparatePlanningConditions difficultStandalone compliesDetailedPlan authorizedGovernmentApproved allocation negotiatedPaidUse : Bool) : Bool := withinRenewal && scatteredParcel && (noSeparatePlanningConditions || difficultStandalone) && compliesDetailedPlan && authorizedGovernmentApproved && (allocation || negotiatedPaidUse)
theorem jointParcelRenewal32Positive : jointParcelRenewal32 true true false true true true false true = true := rfl
example : jointParcelRenewal32 true true false true true true false true = true := rfl
example : jointParcelRenewal32 true true false true true false true false = false := rfl
```

</details>

> 第四十五条　本条例自2026年11月1日起施行。

[第 45 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [合肥市城市管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847)

施行日 2015-01-01。

> 第四条　城市管理由市人民政府统一领导，实行属地管理，建立以县（市）区为主，乡（镇）人民政府、街道办事处为基础，部门联动、权责统一的管理体制。

[第 4 条 · 城市管理体制 · 查看 Lean 形式化](合肥市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理体制。市政府统一领导并实行属地管理，以县市区为主，以乡镇及街道为基础，部门联动且权责统一 -/
def urbanManagementStructure (cityLeadership territorial countyPrimary townshipFoundation
    subdistrictFoundation departmentCoordination alignedPowersAndDuties : Bool) : Bool :=
  cityLeadership && territorial && countyPrimary && townshipFoundation &&
    subdistrictFoundation && departmentCoordination && alignedPowersAndDuties

theorem territorialManagementRequired (a b c d e f : Bool) :
    urbanManagementStructure a false b c d e f = false := by
  simp [urbanManagementStructure]

example : urbanManagementStructure true true true true true true true = true := rfl
example : urbanManagementStructure true false true true true true true = false := rfl
```

</details>

### [合肥市城市绿化管理条例](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed)

索引公布日 2018-06-08，施行日 2018-07-01。

> 第三十九条　本条例所称城市绿地包括：
> （一）公园绿地：指向社会公众开放，以游憩为主要功能，兼具生态、美化、防灾等作用的绿地；
> （二）防护绿地：指城市中具有卫生、隔离和安全防护功能的绿地；
> （三）附属绿地：指城市建设用地中绿地之外各类用地中的附属绿化用地；
> （四）生产绿地：指为城市绿化提供苗木、花草、种子的苗圃、花圃、草圃等圃地；
> （五）其他绿地：指对城市生态环境质量、居民休闲生活、城市景观和生物多样性保护有直接影响的绿地。

[第 39 条 · 全文 · 查看 Lean 形式化](合肥市城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。城市绿地分公园、防护、附属、生产和其他五类。 -/
def urbanGreenLandCategories39 (urbanGreenLand publicRecreationPark protectiveGreen attachedGreen nurseryGreen ecologicalAndLandscapeGreen : Bool) : Bool := urbanGreenLand && (publicRecreationPark || protectiveGreen || attachedGreen || nurseryGreen || ecologicalAndLandscapeGreen)
theorem urbanGreenLandCategories39Positive : urbanGreenLandCategories39 true false false false true false = true := rfl
example : urbanGreenLandCategories39 true false false false true false = true := rfl
example : urbanGreenLandCategories39 false false false false true false = false := rfl
```

</details>

### [合肥市城市轨道交通条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f)

索引公布日 2019-12-30，施行日 2020-02-01。

> 第十二条　需要在已划拨或出让的土地上建设城市轨道交通的出入口、通风亭、冷却塔、无障碍电梯等附属设施的，市、县（市）人民政府应当与土地使用权人就设施建设所需用地进行协商，土地使用权人应当予以配合、支持。

[第 12 条 · 全条，附属设施用地协商 · 查看 Lean 形式化](合肥市城市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条，附属设施用地协商。需在已划拨或出让的土地上建设轨道交通附属设施时，市、县（市）政府应和使用权人协商用地，使用权人应配合支持。 -/
def RailFacilityLandDuties (annexNeeded allocated granted : Prop) : Prop :=
  annexNeeded ∧ (allocated ∨ granted)

theorem rail_facility_land_duties {annexNeeded allocated granted : Prop}
    (hNeed : annexNeeded) (hTenure : allocated ∨ granted) :
    RailFacilityLandDuties annexNeeded allocated granted :=
  ⟨hNeed, hTenure⟩

example : RailFacilityLandDuties True False True := ⟨trivial, Or.inr trivial⟩
example : ¬ RailFacilityLandDuties False True False := fun h => h.1
```

</details>

> 第三十五条　禁止携带下列物品进站、乘车：
> （一）有毒、有害、易燃、易爆、放射性、腐蚀性以及其他可能危及人身和财产安全的危险物品；
> （二）国家规定的管制器具。

[第 35 条 · 全文 · 查看 Lean 形式化](合肥市城市轨道交通条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。进站乘车不得携带法定危险品或国家管制器具。 -/
def railEntryPossessionBar35 (enterStation rideRail dangerousObject nationalControlledImplement : Bool) : Bool := (enterStation || rideRail) && (dangerousObject || nationalControlledImplement)
theorem railEntryPossessionBar35Positive : railEntryPossessionBar35 false true false true = true := rfl
example : railEntryPossessionBar35 false true false true = true := rfl
example : railEntryPossessionBar35 false false false true = false := rfl
```

</details>

> 第四十二条　在城市轨道交通安全保护区内进行下列作业的，作业单位应当按照有关规定制定包括设计方案、施工方案、监测方案、应急预案等内容的安全防护方案，经城市轨道交通建设运营单位同意后，签订安全协议，依法办理有关手续并对作业影响区域进行动态监测：
> （一）新建、改建、扩建或者拆除建筑物、构筑物；
> （二）挖掘、爆破、地基加固、打井、降水、勘察、打桩、基坑施工、桩基础施工、钻探、灌浆、喷锚、地下顶进作业；
> （三）敷设排污、排水、燃气、电力等各类管线，搭架管线、吊装等架空作业，以及其他需要跨越或者横穿城市轨道线路设施的作业；
> （四）取土、采石、采砂、疏浚河道，以及取用、回灌地下水的；
> （五）大面积增加或者减少建筑物、构筑物载荷的活动；
> （六）电焊、气焊和使用明火等具有火灾危险作业；
> （七）其他可能危害城市轨道交通运营安全的活动。

[第 42 条 · 通用行政程序 · 查看 Lean 形式化](合肥市城市轨道交通条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通用行政程序。安全保护区内法定作业须制定方案，获运营单位同意、签署协议、办手续及动态监测。 -/
def railSafeWorkProcess42 (withinSafetyZone coveredWork protectionPlan operatorAgreement signedSafetyAgreement legalProcedures ongoingMonitoring : Bool) : Bool := withinSafetyZone && coveredWork && protectionPlan && operatorAgreement && signedSafetyAgreement && legalProcedures && ongoingMonitoring
theorem railSafeWorkProcess42Positive : railSafeWorkProcess42 true true true true true true true = true := rfl
example : railSafeWorkProcess42 true true true true true true true = true := rfl
example : railSafeWorkProcess42 true true true true false true true = false := rfl
```

</details>

> 第四十三条　在严格保护区内，除必需的市政、公路、绿化、环卫、人防、水域疏浚等工程，以及经依法办理许可手续的建设工程以外，不得进行其他与城市轨道交通工程无关的建设活动。

[第 43 条 · 全条，严格保护区建设限制 · 查看 Lean 形式化](合肥市城市轨道交通条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条，严格保护区建设限制。严格保护区内禁止与轨道交通工程无关的建设，条文所列必需工程以及依法办理许可的建设工程除外。 -/
def RailZoneWorkForbidden (strictZone unrelated necessaryListed permitted : Bool) : Bool :=
  strictZone && unrelated && !(necessaryListed || permitted)

theorem unrelated_work_forbidden_without_exception {strictZone unrelated : Bool}
    (hZone : strictZone = true) (hWork : unrelated = true) :
    RailZoneWorkForbidden strictZone unrelated false false = true := by
  simp [RailZoneWorkForbidden, hZone, hWork]

example : RailZoneWorkForbidden true true false false = true := by decide
example : RailZoneWorkForbidden true true true false = false := by decide
example : RailZoneWorkForbidden true true false true = false := by decide
```

</details>

### [合肥市工会劳动法律监督条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0)

施行日 2011-03-01。

> 第十四条　工会劳动法律监督员接受工会劳动法律监督委员会、工会劳动法律监督小组的委派，对用人单位执行劳动法律、法规的情况进行调查，并提出处理意见或者建议。

[第 14 条 · 工会劳动法律监督员受委派后的职责 · 查看 Lean 形式化](合肥市工会劳动法律监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会劳动法律监督员受委派后的职责。监督员接受监督委员会或监督小组委派，调查用人单位执行劳动法律法规的情况，并提出处理意见或建议。 -/
inductive Delegator where
  | supervisionCommittee | supervisionGroup | other
  deriving DecidableEq

def unionSupervisorDutiesMet (delegator : Delegator)
    (investigated gaveOpinion gaveSuggestion : Bool) : Bool :=
  (delegator == .supervisionCommittee || delegator == .supervisionGroup) &&
    investigated && (gaveOpinion || gaveSuggestion)

theorem investigationAloneInsufficient (delegator : Delegator) :
    unionSupervisorDutiesMet delegator true false false = false := by
  simp [unionSupervisorDutiesMet]

example : unionSupervisorDutiesMet .supervisionGroup true false true = true := rfl
example : unionSupervisorDutiesMet .supervisionCommittee false true false = false := rfl
example : unionSupervisorDutiesMet .other true true false = false := rfl
```

</details>

### [合肥市市区义务教育阶段学校规划建设的规定](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332)

索引公布日 2018-06-08，施行日 2018-07-01。

> 第二条　本规定适用于市区义务教育阶段学校（以下简称学校）的规划建设。

[第 2 条 · 适用范围 · 查看 Lean 形式化](合肥市市区义务教育阶段学校规划建设的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。适用于市区义务教育阶段学校的规划建设 -/
def schoolScope (urban compulsory planning construction : Bool) : Bool :=
  urban && compulsory && (planning || construction)
theorem urbanCompulsoryConstructionCovered : schoolScope true true false true = true := rfl
example : schoolScope true true true false = true := by decide
example : schoolScope true false true true = false := by decide
```

</details>

### [合肥市市政设施管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea)

施行日 2004-03-01。

> 第三十三条　履带车、铁轮车、超过道路负荷量的机动车辆确需在城市道路、桥梁上通行的，应当采取必要的保护措施，并应事先征得市政管理部门同意，按照公安交通管理部门指定的时间和路线通行。

[第 33 条 · 全条，特定车辆通行条件 · 查看 Lean 形式化](合肥市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条，特定车辆通行条件。特定车辆确需在城市道路、桥梁通行时，应采取保护措施、事先获市政管理部门同意，并遵守指定时间及路线。 -/
def SpecialVehiclePassageCompliant (protectionTaken priorConsent specifiedTime specifiedRoute : Prop) : Prop :=
  protectionTaken ∧ priorConsent ∧ specifiedTime ∧ specifiedRoute

theorem special_vehicle_missing_prior_consent
    {protectionTaken priorConsent specifiedTime specifiedRoute : Prop} (hNoConsent : ¬ priorConsent) :
    ¬ SpecialVehiclePassageCompliant protectionTaken priorConsent specifiedTime specifiedRoute :=
  fun h => hNoConsent h.2.1

example : SpecialVehiclePassageCompliant True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩
example : ¬ SpecialVehiclePassageCompliant True True True False := fun h => h.2.2.2
```

</details>

> 第三十八条　禁止向城市排水设施排放下列液体：
> （一）易燃易爆、腐蚀性、挥发性、放射性的液体；
> （二）与酸、碱物质发生作用后能产生有毒有害物质的液体；
> （三）能形成胶凝体、凝固体、沉淀物的液体；
> （四）未经沉淀的施工浊水；
> （五）其他有损排水设施的液体。

[第 38 条 · 全文 · 查看 Lean 形式化](合肥市市政设施管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。禁止将法定危险、反应、凝固、未经沉淀施工浊水或其他有损设施的液体排入。 -/
def prohibitedDrainLiquid38 (cityDrainageDischarge dangerousLiquid createsHarmfulSubstance solidifies unfinishedSettlementWater damagesDrainage : Bool) : Bool := cityDrainageDischarge && (dangerousLiquid || createsHarmfulSubstance || solidifies || unfinishedSettlementWater || damagesDrainage)
theorem prohibitedDrainLiquid38Positive : prohibitedDrainLiquid38 true false false true false false = true := rfl
example : prohibitedDrainLiquid38 true false false true false false = true := rfl
example : prohibitedDrainLiquid38 false false false true false false = false := rfl
```

</details>

> 第四十九条　当事人对行政处罚不服的，可依法申请行政复议或提起行政诉讼；逾期不申请复议、不向人民法院起诉又不履行处罚决定的，可以由作出处罚决定的机关申请人民法院强制执行。

[第 49 条 · 第二分句，申请法院强制执行 · 查看 Lean 形式化](合肥市市政设施管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二分句，申请法院强制执行。逾期未申请复议、未提起诉讼且未履行行政处罚决定时，作出处罚决定的机关可以申请法院强制执行。 -/
def CourtEnforcementRequestAllowed (deadlinePassed reviewApplied courtSuit penaltyPerformed : Prop) :
    Prop :=
  deadlinePassed ∧ ¬ reviewApplied ∧ ¬ courtSuit ∧ ¬ penaltyPerformed

theorem review_application_blocks_article_forty_nine_trigger
    {deadlinePassed reviewApplied courtSuit penaltyPerformed : Prop} (hReview : reviewApplied) :
    ¬ CourtEnforcementRequestAllowed deadlinePassed reviewApplied courtSuit penaltyPerformed :=
  fun h => h.2.1 hReview

example : CourtEnforcementRequestAllowed True False False False :=
  ⟨trivial, id, id, id⟩
example : ¬ CourtEnforcementRequestAllowed True False True False :=
  fun h => h.2.2.1 trivial
```

</details>

> 第五十三条　本条例下述用语的含义：
> （一）"城市道路"是指规划红线以内道路及其地上、地下空间。包括：车行道、人行道、路肩、路坡、路沟、停车场、广场、与新（改、扩）建道路同步移交的挡土墙、道路分隔带、路名牌、护栏等；
> （二）"城市桥涵"是指跨河桥、立交桥、人行天桥、高架桥、人行地下通道、涵洞、隧道、桥涵附属设施（桥名牌，挡土墙，桥栏杆，人行扶梯，限高、限长、限载标志牌、桥梁测量标志等）；桥梁净空、涵洞前后30米及桥梁上下游60米的河道；
> （三）"城市排水设施"是指雨污水管道、进水口、出水口、雨水井、检查井、明渠、暗渠、排水泵站、涵闸；城市污水处理设施；市区范围内的河道、护堤、护坡、防洪墙等城市防洪设施；
> （四）"城市照明设施"是指城市功能照明和景观照明的总称，主要是指城市范围内道路、街巷、桥梁、河道、隧道、广场、公园、公共绿地和建筑物等功能照明设施与夜间景观照明设施。

[第 53 条 · 桥涵定义的距离界限 · 查看 Lean 形式化](合肥市市政设施管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 桥涵定义的距离界限。桥涵范围包括涵洞前后30米以及桥梁上下游60米河道。 -/
def culvertFrontOrRear53 (distance : Nat) : Bool := decide (distance ≤ 30)
def bridgeRiverReach53 (distance : Nat) : Bool := decide (distance ≤ 60)
theorem municipalCulvertBoundary53 : culvertFrontOrRear53 30 = true := by decide
example : culvertFrontOrRear53 31 = false := by decide
example : bridgeRiverReach53 60 = true := by decide
example : bridgeRiverReach53 61 = false := by decide
```

</details>

### [合肥市市直机关公务员转任办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab)

施行日 2010-01-01。

> 第二条　本市市级直属机关科级及科级以下公务员的转任，适用本办法。

[第 2 条 · 适用范围 · 查看 Lean 形式化](合肥市市直机关公务员转任办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市市级直属机关科级及以下公务员的转任 -/
def transferScope (municipalDirect civilServant transfer : Bool) (levelsAboveSection : Nat) : Bool :=
  municipalDirect && civilServant && transfer && (levelsAboveSection == 0)
theorem higherRankOutsideScope (higher : Nat) :
    transferScope true true true (higher + 1) = false := rfl
example : transferScope true true true 0 = true := by decide
example : transferScope false true true 0 = false := by decide
```

</details>

> 第四条　公务员转任遵循公开、公平、公正，德才素质与职位要求相适应，尊重个人意愿与服从组织安排相结合的原则。

[第 4 条 · 转任原则 · 查看 Lean 形式化](合肥市市直机关公务员转任办法.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转任原则。遵守公开公平公正、德才与岗位相适应，并结合个人意愿和组织安排 -/
def transferPrinciples (transparent fair impartial fit balancesPreferences : Bool) : Bool :=
  transparent && fair && impartial && fit && balancesPreferences
theorem positionFitRequired : transferPrinciples true true true false true = false := rfl
example : transferPrinciples true true true true true = true := by decide
example : transferPrinciples false true true true true = false := by decide
```

</details>

> 第十条　不属于本办法第八条、第九条规定应当转任的公务员，可以自愿申请转任。

[第 10 条 · 自愿申请 · 查看 Lean 形式化](合肥市市直机关公务员转任办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自愿申请。公务员不属于第八条或第九条所列应当转任情形的，可以自愿申请 -/
def voluntaryApplication (civilServant mandatoryEight mandatoryNine : Bool) : Bool :=
  civilServant && !mandatoryEight && !mandatoryNine
theorem articleNineExcludesVoluntaryRoute (mandatoryEight : Bool) :
    voluntaryApplication true mandatoryEight true = false := by
  cases mandatoryEight <;> rfl
example : voluntaryApplication true false false = true := by decide
example : voluntaryApplication true true false = false := by decide
```

</details>

### [合肥市拥军优属条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6)

施行日 2002-07-01。

> 第一条　为了加强拥军优属工作，增强全民国防意识；促进国防建设，根据《中华人民共和国国防法》、《中华人民共和国兵役法》和《安徽省拥军优属条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的涵盖加强拥军优属工作和增强全民国防意识。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的涵盖加强拥军优属工作和增强全民国防意识。。立法目的涵盖加强拥军优属工作和增强全民国防意识。 -/
def statedPurpose (supportsFamilies raisesAwareness : Bool) : Bool :=
  supportsFamilies && raisesAwareness
theorem statedPurposeRule : statedPurpose true true = true := by decide
example : statedPurpose true true = true := by decide
example : statedPurpose true false = false := by decide
```

</details>

> 第七条　部队在战备、训练和国防施工中需要征用土地或临时使用土地的，市、县（区）人民政府及其土地管理部门应依法优先予以办理。
> 部队用国防经费建造战备训练等基础设施，除法律、法规规定的税费外，不得收取其他费用。

[第 7 条 · 市、县（区）政府及土地管理部门对符合条文条件的征用或临时用地依法优先办理。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）政府及土地管理部门对符合条文条件的征用或临时用地依法优先办理。。市、县（区）政府及土地管理部门对符合条文条件的征用或临时用地依法优先办理。 -/
def priorityLandProcessing (qualifyingRequest lawfulProcessing : Bool) : Bool :=
  qualifyingRequest && lawfulProcessing
theorem priorityLandProcessingRule : priorityLandProcessing true true = true := by decide
example : priorityLandProcessing true true = true := by decide
example : priorityLandProcessing true false = false := by decide
```

</details>

> 第八条　各级人民政府及其有关部门应协助部队加强对军事设施的保护和管理。在城市规划、建设和开发中，涉及军事设施和部队房地产的，应严格按照有关规定办理。对军地、军民之间出现的矛盾和纠纷，应当及时协调，妥善处理。

[第 8 条 · 军地、军民纠纷应及时协调并妥善处理。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军地、军民纠纷应及时协调并妥善处理。。军地、军民纠纷应及时协调并妥善处理。 -/
def properDisputeHandling (promptCoordination properResolution : Bool) : Bool :=
  promptCoordination && properResolution
theorem properDisputeHandlingRule : properDisputeHandling true true = true := by decide
example : properDisputeHandling true true = true := by decide
example : properDisputeHandling true false = false := by decide
```

</details>

> 第十三条　本市行政区域内的公路、公共停车场，对军用机动车辆免收通行费和停车费。

[第 13 条 · 本市公路及公共停车场的军用机动车通行费和停车费免收。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市公路及公共停车场的军用机动车通行费和停车费免收。。本市公路及公共停车场的军用机动车通行费和停车费免收。 -/
def vehicleFeeExemption (withinCity militaryMotorVehicle : Bool) : Bool :=
  withinCity && militaryMotorVehicle
theorem vehicleFeeExemptionRule : vehicleFeeExemption true true = true := by decide
example : vehicleFeeExemption true true = true := by decide
example : vehicleFeeExemption true false = false := by decide
```

</details>

> 第十五条　现役军人、革命伤残军人、军队离休退休人员乘坐火车、轮船、飞机、长途汽车、缆车，优先购票；参观纪念馆、博物馆和游览公园、景点免购门票；在公共停车场停放自行车、摩托车等交通工具，免缴停车费。
> 现役军人、革命伤残军人、军队离休人员乘坐市区公共汽车免费。

[第 15 条 · 现役、革命伤残及军队离退休人员乘坐市区公交车免费。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现役、革命伤残及军队离退休人员乘坐市区公交车免费。。现役、革命伤残及军队离退休人员乘坐市区公交车免费。 -/
def cityBusExemption (eligiblePassenger cityBus : Bool) : Bool :=
  eligiblePassenger && cityBus
theorem cityBusExemptionRule : cityBusExemption true true = true := by decide
example : cityBusExemption true true = true := by decide
example : cityBusExemption true false = false := by decide
```

</details>

> 第十八条　分居两地的现役军人配偶，其所在单位在安排工种、班次等方面应给予照顾；对按规定探亲的，应安排假期、报销路费，其原有工资、福利等不得扣减。

[第 18 条 · 分居两地现役军人配偶依规探亲时应获安排假期并报销路费。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分居两地现役军人配偶依规探亲时应获安排假期并报销路费。。分居两地现役军人配偶依规探亲时应获安排假期并报销路费。 -/
def familyVisitBenefits (separatelyResidentSpouse authorizedVisit : Bool) : Bool :=
  separatelyResidentSpouse && authorizedVisit
theorem familyVisitBenefitsRule : familyVisitBenefits true true = true := by decide
example : familyVisitBenefits true true = true := by decide
example : familyVisitBenefits true false = false := by decide
```

</details>

> 第十九条　企业事业单位在优化劳动组合时，对现役军人配偶、烈属、革命伤残军人应予以照顾；对企业在破产和改制过程中失业的现役军人配偶、烈属、革命伤残军人，有关部门应优先安排就业。

[第 19 条 · 企业破产或改制中失业的法定优待对象应优先安排就业。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业破产或改制中失业的法定优待对象应优先安排就业。。企业破产或改制中失业的法定优待对象应优先安排就业。 -/
def priorityPlacement (coveredPerson restructuringJobLoss : Bool) : Bool :=
  coveredPerson && restructuringJobLoss
theorem priorityPlacementRule : priorityPlacement true true = true := by decide
example : priorityPlacement true true = true := by decide
example : priorityPlacement true false = false := by decide
```

</details>

> 第二十条　对有职业随军家属的随调，劳动、人事部门实行计划安置；对无职业随军家属及失业现役军人配偶，劳动部门可免费对其进行技能培训，帮助其通过劳动力市场实现就业。

[第 20 条 · 有职业的随军家属随调时，劳动、人事部门实行计划安置。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有职业的随军家属随调时，劳动、人事部门实行计划安置。。有职业的随军家属随调时，劳动、人事部门实行计划安置。 -/
def plannedTransfer (employedAccompanyingFamily transferRequest : Bool) : Bool :=
  employedAccompanyingFamily && transferRequest
theorem plannedTransferRule : plannedTransfer true true = true := by decide
example : plannedTransfer true true = true := by decide
example : plannedTransfer true false = false := by decide
```

</details>

> 第二十一条　现役军人和异地安置的转业军官子女，入托上学应予以优先就近安排，不得收取国家和省规定外的费用；现役军人子女报考普通高中，低于全市普高录取最低控制线的应适当照顾录取。
> 夫妻双方均为边、海防部队现役军人的子女，需到监护人所在地普通中小学借读的应免收借读费用。
> 革命烈士子女除享受前两款优待外，报考高等院校、中等学校的，教育部门在录取时应按规定予以加分照顾。

[第 21 条 · 现役军人和异地安置转业军官子女入托上学优先就近安排。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现役军人和异地安置转业军官子女入托上学优先就近安排。。现役军人和异地安置转业军官子女入托上学优先就近安排。 -/
def nearbyEnrollment (coveredChild enrollment : Bool) : Bool :=
  coveredChild && enrollment
theorem nearbyEnrollmentRule : nearbyEnrollment true true = true := by decide
example : nearbyEnrollment true true = true := by decide
example : nearbyEnrollment true false = false := by decide
```

</details>

> 第二十二条　革命伤残军人、在乡退伍红军老战士、军队离休退休人员享受国家规定的医疗待遇。
> 其他优抚对象因病医疗，有关部门在制定医疗收费项目和标准时，应当予以优待，或者根据实际予以减、免。

[第 22 条 · 其他优抚对象因病就医，收费制定时予以优待或依实际减免。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他优抚对象因病就医，收费制定时予以优待或依实际减免。。其他优抚对象因病就医，收费制定时予以优待或依实际减免。 -/
def chargePreference (otherBeneficiary medicalCharges : Bool) : Bool :=
  otherBeneficiary && medicalCharges
theorem chargePreferenceRule : chargePreference true true = true := by decide
example : chargePreference true true = true := by decide
example : chargePreference true false = false := by decide
```

</details>

> 第二十四条　对义务兵家属实行普遍优待。义务兵家属优待金标准不低于当地平均生活水平。
> 农业户口：革命烈士家属、因公牺牲军人家属、病故军人家属和在乡老复员军人的优待面不低于三分之二，优待金标准不低于义务兵优待金的三分之二；革命伤残军人优待面不低于二分之一，优待金标准不低于义务兵优待金的二分之一；退伍军人优待面不低于1.5％，优待金标准不低于义务兵优待金的三分之一。

[第 24 条 · 义务兵家属优待金至少达到当地平均生活水平。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 义务兵家属优待金至少达到当地平均生活水平。。比较待遇金额与当地平均生活水平。 -/
def conscriptAllowance (amount localAverage : Nat) : Bool :=
  decide (localAverage ≤ amount)
theorem conscriptAllowanceRule : conscriptAllowance 100 100 = true := by decide
example : conscriptAllowance 100 100 = true := by decide
example : conscriptAllowance 99 100 = false := by decide
```

</details>

> 第二十七条　对在部队获二等功以上奖励、因战因公致残、长期在边远艰苦地区工作以及从事飞行、舰艇工作的转业干部、退役士兵，在接收安置及分配工作时，应给予优先照顾。

[第 27 条 · 获二等功以上奖励的转业干部或退役士兵接收安置和分配时优先。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 获二等功以上奖励的转业干部或退役士兵接收安置和分配时优先。。获二等功以上奖励的转业干部或退役士兵接收安置和分配时优先。 -/
def priorityResettlement (coveredRetiree qualifyingAward : Bool) : Bool :=
  coveredRetiree && qualifyingAward
theorem priorityResettlementRule : priorityResettlement true true = true := by decide
example : priorityResettlement true true = true := by decide
example : priorityResettlement true false = false := by decide
```

</details>

> 第三十四条　拖欠、截留、挪用、贪污优抚经费的，侵犯军队、军人和优抚对象合法权益的，由有关部门依法追究行政责任；造成损失的，依法责令赔偿；构成犯罪的，依法追究刑事责任。

[第 34 条 · 违法行为造成损失的，依法责令赔偿。 · 查看 Lean 形式化](合肥市拥军优属条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为造成损失的，依法责令赔偿。。违法行为造成损失的，依法责令赔偿。 -/
def compensationOrder (coveredViolation lossCaused : Bool) : Bool :=
  coveredViolation && lossCaused
theorem compensationOrderRule : compensationOrder true true = true := by decide
example : compensationOrder true true = true := by decide
example : compensationOrder true false = false := by decide
```

</details>

### [合肥市控制义务教育阶段学生非正常辍学的规定](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac)

索引公布日 2018-06-08，施行日 2018-07-01。

> 第二条　本规定所指的义务教育阶段学生非正常辍学（以下简称学生非正常辍学），是指在本市行政区域内，已入学接受九年制义务教育的儿童、少年，未按照规定办理手续而中止学业。

[第 2 条 · 非正常辍学的界定 · 查看 Lean 形式化](合肥市控制义务教育阶段学生非正常辍学的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非正常辍学的界定。本市已入学接受九年义务教育的儿童少年未依规定办理手续而中止学业 -/
def abnormalDropout (localArea childOrYouth enrolled interrupted processed : Bool) : Bool :=
  localArea && childOrYouth && enrolled && interrupted && !processed

theorem processedInterruptionExcluded (a b c d : Bool) :
    abnormalDropout a b c d true = false := by
  simp [abnormalDropout]

example : abnormalDropout true true true true false = true := rfl
example : abnormalDropout true true true true true = false := rfl
```

</details>

> 第三条　控制学生非正常辍学是各级人民政府及其有关部门，实施义务教育的学校，其他社会组织以及学生父母或者其他监护人的共同责任。

[第 3 条 · 共同责任主体 · 查看 Lean 形式化](合肥市控制义务教育阶段学生非正常辍学的规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共同责任主体。各级政府及有关部门、学校、其他社会组织及监护方共同负责 -/
inductive ResponsibilityActor where
  | government | relevantDepartment | compulsorySchool | socialOrganization
  | parent | otherGuardian | student

def dropoutPreventionResponsibility : ResponsibilityActor → Bool
  | .government | .relevantDepartment | .compulsorySchool | .socialOrganization
  | .parent | .otherGuardian => true
  | .student => false

theorem studentOutsideListedResponsibility :
    dropoutPreventionResponsibility .student = false := rfl

example : dropoutPreventionResponsibility .otherGuardian = true := rfl
example : dropoutPreventionResponsibility .student = false := rfl
```

</details>

> 第十条　实施义务教育的学校及其工作人员对学生应当因材施教，对品行有缺陷、身体有残疾、学习有困难的学生应当给予关心、帮助，不得歧视，不得对学生实施体罚、变相体罚或者有其他侮辱人格的行为。

[第 10 条 · 学校及工作人员的教育义务 · 查看 Lean 形式化](合肥市控制义务教育阶段学生非正常辍学的规定.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校及工作人员的教育义务。因材施教，有品行、身体或学习困难的应获关心和帮助，禁止歧视、体罚、变相体罚或侮辱人格 -/
def educationDuties (tailored conductIssue disability learningDifficulty
    cared helped discrimination corporal disguised humiliation : Bool) : Bool :=
  tailored && (!(conductIssue || disability || learningDifficulty) || (cared && helped)) &&
    !discrimination && !corporal && !disguised && !humiliation

theorem corporalPunishmentViolates (a b c d e f g h i : Bool) :
    educationDuties a b c d e f g true h i = false := by
  simp [educationDuties]

example : educationDuties true false true false true true false false false false = true := rfl
example : educationDuties true false false true true false false false false false = false := rfl
```

</details>

### [合肥市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第二十二条　不得猎捕、交易、运输、食用国家禁止猎捕、交易、运输、食用的野生动物。

[第 22 条 · 全文 · 查看 Lean 形式化](合肥市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。依行为种类对照国家禁令，禁止实施相应野生动物猎捕、交易、运输或食用行为。 -/
def wildlifeConductProhibited22 (wildAnimal hunts trades transports consumes nationalHuntBan nationalTradeBan nationalTransportBan nationalConsumptionBan : Bool) : Bool := wildAnimal && ((hunts && nationalHuntBan) || (trades && nationalTradeBan) || (transports && nationalTransportBan) || (consumes && nationalConsumptionBan))
theorem wildlifeConductProhibited22Positive : wildlifeConductProhibited22 true false true false false false true false false = true := rfl
example : wildlifeConductProhibited22 true false true false false false true false false = true := rfl
example : wildlifeConductProhibited22 true false true false false true false false false = false := rfl
```

</details>

### [合肥市智能网联汽车应用促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1)

索引公布日 2024-12-27，施行日 2025-02-01。

> 第十条　智能网联汽车道路测试、示范应用主体应当凭确认的安全性自我声明以及其他有关资料，向公安机关交通管理部门申领试验用机动车临时行驶车号牌，取得试验用机动车临时行驶车号牌的，可以开展道路测试、示范应用。

[第 10 条 · 智能网联汽车道路测试、示范应用的临时号牌程序 · 查看 Lean 形式化](合肥市智能网联汽车应用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 智能网联汽车道路测试、示范应用的临时号牌程序。主体凭已确认的安全性自我声明和其他有关资料向公安机关交通管理部门申领试验用机动车临时行驶车号牌，取得后可以开展道路测试、示范应用。 -/
inductive ApplicationAuthority where
  | publicSecurityTrafficManagement | other

def canApplyForTrialPlate (authority : ApplicationAuthority)
    (confirmedDeclaration otherRelevantMaterials : Bool) : Bool :=
  match authority with
  | .publicSecurityTrafficManagement => confirmedDeclaration && otherRelevantMaterials
  | .other => false

def mayConductRoadTestingOrDemonstration (hasTrialPlate : Bool) : Prop :=
  hasTrialPlate = true

theorem applicationPapersAloneDoNotAuthorizeActivity :
    canApplyForTrialPlate .publicSecurityTrafficManagement true true = true ∧
      ¬ mayConductRoadTestingOrDemonstration false := by
  unfold mayConductRoadTestingOrDemonstration
  decide

example : canApplyForTrialPlate .other true true = false := rfl
example : canApplyForTrialPlate .publicSecurityTrafficManagement true false = false := rfl
example : mayConductRoadTestingOrDemonstration true := rfl
example : ¬ mayConductRoadTestingOrDemonstration false := by
  unfold mayConductRoadTestingOrDemonstration
  decide
```

</details>

### [合肥市机动车和非道路移动机械排放污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第十一条　在本市销售的机动车和非道路移动机械的污染控制装置、车载排放诊断系统、远程排放监控设备等应当符合有关标准。
> 在本市销售和使用的重型柴油车和非道路移动机械应当按照国家、省有关规定安装远程排放监控设备，并与市生态环境行政主管部门联网。
> 安装远程排放监控设备并与市生态环境行政主管部门联网且达标排放的柴油车，在定期排放检验时免于上线检测。

[第 11 条 · 本市机动车及非道路移动机械的销售、远程排放监管与定检 · 查看 Lean 形式化](合肥市机动车和非道路移动机械排放污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市机动车及非道路移动机械的销售、远程排放监管与定检。本市销售的设备须符合相关标准；本市销售和使用的重型柴油车、非道路移动机械须按国家、省有关规定安装远程排放监控设备并接入市生态环境行政主管部门。柴油车有设备、已联网且达标排放时，定期排放检验免于上线检测。 -/
inductive EquipmentClass where
  | heavyDieselVehicle | otherDieselVehicle | otherMotorVehicle | nonRoadMachinery

def compliesWithLocalSaleRule (soldInCity pollutionControlsComply onboardDiagnosticsComply
    remoteMonitoringComplies otherApplicableStandardsMet : Bool) : Bool :=
  !soldInCity || (pollutionControlsComply && onboardDiagnosticsComply &&
    remoteMonitoringComplies && otherApplicableStandardsMet)

def subjectToRemoteMonitoringDuty (category : EquipmentClass) (soldAndUsedInCity : Bool) : Bool :=
  match category with
  | .heavyDieselVehicle | .nonRoadMachinery => soldAndUsedInCity
  | _ => false

def satisfiesRemoteMonitoringDuty (category : EquipmentClass)
    (soldAndUsedInCity installedPerNationalAndProvincialRules linkedToMunicipalAuthority : Bool) :
    Bool :=
  !subjectToRemoteMonitoringDuty category soldAndUsedInCity ||
    (installedPerNationalAndProvincialRules && linkedToMunicipalAuthority)

def periodicLineTestExempt (category : EquipmentClass)
    (installed linkedToMunicipalAuthority emissionsCompliant : Bool) : Bool :=
  match category with
  | .heavyDieselVehicle | .otherDieselVehicle =>
    installed && linkedToMunicipalAuthority && emissionsCompliant
  | _ => false

theorem periodicExemptionRequiresAllConditions (installed linked compliant : Bool) :
    periodicLineTestExempt .otherDieselVehicle installed linked compliant = true ↔
      installed = true ∧ linked = true ∧ compliant = true := by
  cases installed <;> cases linked <;> cases compliant <;> decide

example : compliesWithLocalSaleRule true true true true true = true := rfl
example : compliesWithLocalSaleRule true true false true true = false := rfl
example : satisfiesRemoteMonitoringDuty .nonRoadMachinery true true true = true := rfl
example : satisfiesRemoteMonitoringDuty .heavyDieselVehicle true true false = false := rfl
example : periodicLineTestExempt .heavyDieselVehicle true true true = true := rfl
example : periodicLineTestExempt .nonRoadMachinery true true true = false := rfl
```

</details>

> 第二十条　机动车排放检验机构对按照规定应当配备远程排放监控设配的车辆进行定期检验时，应当检查远程排放监控设备的联网情况。

[第 20 条 · 机动车排放检验机构在定期检验中的联网检查 · 查看 Lean 形式化](合肥市机动车和非道路移动机械排放污染防治条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车排放检验机构在定期检验中的联网检查。定检车辆按规定应配备远程排放监控设备时，机动车排放检验机构应检查设备联网情况。 -/
def connectivityCheckRequired (periodicInspection monitoringEquipmentRequired : Bool) : Bool :=
  periodicInspection && monitoringEquipmentRequired

theorem connectivityCheckDutyRequiresBothTriggers (periodic equipmentRequired : Bool) :
    connectivityCheckRequired periodic equipmentRequired = true ↔
      periodic = true ∧ equipmentRequired = true := by
  cases periodic <;> cases equipmentRequired <;> decide

example : connectivityCheckRequired true true = true := rfl
example : connectivityCheckRequired true false = false := rfl
example : connectivityCheckRequired false true = false := rfl
```

</details>

### [合肥市民兵预备役工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283621907602)

施行日 1999-01-01。

> 第一条　为了做好民兵、预备役工作，促进国防后备力量建设，根据《中华人民共和国国防法》、《中华人民共和国兵役法》和《民兵工作条例》等法律、法规的有关规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的涉及做好民兵工作和预备役工作。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的涉及做好民兵工作和预备役工作。。立法目的涉及做好民兵工作和预备役工作。 -/
def ordinancePurpose (militiaWork reserveWork : Bool) : Bool :=
  militiaWork && reserveWork
theorem ordinancePurposeRule : ordinancePurpose true true = true := by decide
example : ordinancePurpose true true = true := by decide
example : ordinancePurpose true false = false := by decide
```

</details>

> 第二条　本行政区域内的公民和一切国家机关、团体、企业事业单位、村（居）民委员会，均应遵守本条例。

[第 2 条 · 本市行政区内所列主体应遵守条例。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区内所列主体应遵守条例。。本市行政区内所列主体应遵守条例。 -/
def ordinanceApplies (withinCity listedSubject : Bool) : Bool :=
  withinCity && listedSubject
theorem ordinanceAppliesRule : ordinanceApplies true true = true := by decide
example : ordinanceApplies true true = true := by decide
example : ordinanceApplies true false = false := by decide
```

</details>

> 第三条　依法参加民兵组织和服预备役是适龄公民应尽的义务。
> 乡、民族乡、镇、街道和企业事业单位应依法建立民兵、预备役组织，完成民兵、预备役工作任务。

[第 3 条 · 适龄公民依法负有参加组织与服预备役义务。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适龄公民依法负有参加组织与服预备役义务。。适龄公民依法负有参加组织与服预备役义务。 -/
def citizenObligation (eligibleAge statutoryConditions : Bool) : Bool :=
  eligibleAge && statutoryConditions
theorem citizenObligationRule : citizenObligation true true = true := by decide
example : citizenObligation true true = true := by decide
example : citizenObligation true false = false := by decide
```

</details>

> 第四条　军分区，县、市辖区（以下简称区）人民武装部是本地区的军事领导指挥机关（以下简称军事机关），负责本地区的民兵、预备役工作。
> 合肥高新技术产业开发区、合肥经济技术开发区和乡（镇）、街道、企业事业单位的人民武装部，是国防体制的组成部分，是民兵、预备役基层工作的领导机构，负责本区域、本单位的民兵、预备役工作。

[第 4 条 · 基层机构负责本区域、本单位的相关工作。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层机构负责本区域、本单位的相关工作。。基层机构负责本区域、本单位的相关工作。 -/
def localResponsibility (listedGrassrootsOffice withinItsJurisdiction : Bool) : Bool :=
  listedGrassrootsOffice && withinItsJurisdiction
theorem localResponsibilityRule : localResponsibility true true = true := by decide
example : localResponsibility true true = true := by decide
example : localResponsibility true false = false := by decide
```

</details>

> 第六条　乡（镇）、街道和中国共产党组织健全的企业事业单位，应当按国家有关规定设立基层人民武装部。
> 按规定不设基层人民武装部的企业事业单位，应当确定一个部门并指定专人负责民兵、预备役工作。
> 专职人民武装干部的选拔、配备、培训、使用和待遇按有关规定执行。

[第 6 条 · 不设基层武装部的企事业单位须确定部门并指定专人。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不设基层武装部的企事业单位须确定部门并指定专人。。不设基层武装部的企事业单位须确定部门并指定专人。 -/
def designatedPersonnel (designatedDepartment designatedStaff : Bool) : Bool :=
  designatedDepartment && designatedStaff
theorem designatedPersonnelRule : designatedPersonnel true true = true := by decide
example : designatedPersonnel true true = true := by decide
example : designatedPersonnel true false = false := by decide
```

</details>

> 第七条　未经市人民政府、军分区报请省人民政府和省军区批准，任何部门和单位不得擅自合并、撤销基层人民武装部。

[第 7 条 · 基层机构的撤并不得未经规定的报请及批准程序。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层机构的撤并不得未经规定的报请及批准程序。。基层机构的撤并不得未经规定的报请及批准程序。 -/
def mergerProceduralClearance (municipalJointReferral provincialJointApproval : Bool) : Bool :=
  municipalJointReferral && provincialJointApproval
theorem mergerProceduralClearanceRule : mergerProceduralClearance true true = true := by decide
example : mergerProceduralClearance true true = true := by decide
example : mergerProceduralClearance true false = false := by decide
```

</details>

> 第八条　民兵的组建原则和范围除执行有关法律、法规外，还应当执行下列规定：
> （一）适龄公民满３０人的企业事业单位，应当建立民兵组织；
> （二）分散经营或适龄公民不满３０人以及未建党组织的企业事业单位，应当以街道、行业系统或者企业主管部门为单位建立民兵组织；
> （三）农村以行政村为单位建立民兵组织。符合条件的乡镇企业可以单独建立民兵组织。
> （四）高等院校、科研机构附属的企业事业单位，邮电通信、交通运输、医疗卫生、民航气象以及与军队专业相关的单位，应当按当地军事机关的要求建立民兵专业技术分队。

[第 8 条 · 企业事业单位适龄公民满三十人的法定组建门槛。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业事业单位适龄公民满三十人的法定组建门槛。。单位类别与人数门槛须同时满足。 -/
def organizationThreshold (enterpriseOrInstitution : Bool) (eligible : Nat) : Bool :=
  enterpriseOrInstitution && decide (30 ≤ eligible)
theorem organizationThresholdRule : organizationThreshold true 30 = true := by decide
example : organizationThreshold true 30 = true := by decide
example : organizationThreshold true 29 = false := by decide
```

</details>

> 第九条　按照规定不建立民兵组织的单位，应当对符合服兵役条件的男性公民，进行预备役登记。

[第 9 条 · 依法不设民兵组织的单位应为符合条件的男性公民办理预备役登记。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法不设民兵组织的单位应为符合条件的男性公民办理预备役登记。。依法不设民兵组织的单位应为符合条件的男性公民办理预备役登记。 -/
def registryObligation (noMilitiaOrganization eligibleMaleCitizen : Bool) : Bool :=
  noMilitiaOrganization && eligibleMaleCitizen
theorem registryObligationRule : registryObligation true true = true := by decide
example : registryObligation true true = true := by decide
example : registryObligation true false = false := by decide
```

</details>

> 第十条　民兵、预备役人员应当依法参加军事训练。
> 民兵的军事训练由县、区人民武装部组织实施。专职人民武装干部的军事训练，由军分区组织实施。预备役人员的军事训练，由预备役部队组织实施。

[第 10 条 · 训练组织机关的行政分工 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L277)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 训练组织机关的行政分工。民兵、预备役人员依法参加；民兵、专职干部及预备役人员的组织机关各异。 -/
inductive ServiceMemberCategory where
  | militia | professionalCadre | reservist
inductive TrainingAuthority where
  | countyArmedForcesDepartment | militarySubdistrict | reserveFormation
  deriving DecidableEq
def trainingAuthority : ServiceMemberCategory → TrainingAuthority
  | .militia => .countyArmedForcesDepartment
  | .professionalCadre => .militarySubdistrict
  | .reservist => .reserveFormation
theorem trainingCompetentOrganization : trainingAuthority .professionalCadre = .militarySubdistrict := by rfl
example : trainingAuthority .militia = .countyArmedForcesDepartment := by decide
example : trainingAuthority .reservist ≠ .militarySubdistrict := by decide
```

</details>

> 第十一条　民兵、预备役人员的军事训练任务，由上级军事机关逐级下达，各单位必须保证完成。因特殊情况需要减少、免除当年训练任务的，须经市人民政府、军分区报请省人民政府、省军区批准。

[第 11 条 · 特殊情况减少或免除当年任务须经市级共同报请、省级共同批准。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊情况减少或免除当年任务须经市级共同报请、省级共同批准。。特殊情况减少或免除当年任务须经市级共同报请、省级共同批准。 -/
def annualTaskReductionProcedure (municipalJointReferral provincialJointApproval : Bool) : Bool :=
  municipalJointReferral && provincialJointApproval
theorem annualTaskReductionProcedureRule : annualTaskReductionProcedure true true = true := by decide
example : annualTaskReductionProcedure true true = true := by decide
example : annualTaskReductionProcedure true false = false := by decide
```

</details>

> 第十二条　民兵军事训练应当在市、县民兵训练基地进行，实施规范化训练。
> 市、县民兵训练基地由军分区、县人民武装部负责管理，任何单位和个人不得侵占。

[第 12 条 · 对依法管理的基地，单位和个人均不得侵占。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对依法管理的基地，单位和个人均不得侵占。。对依法管理的基地，单位和个人均不得侵占。 -/
def occupationBarred (managedBase entityOrPersonOccupies : Bool) : Bool :=
  managedBase && entityOrPersonOccupies
theorem occupationBarredRule : occupationBarred true true = true := by decide
example : occupationBarred true true = true := by decide
example : occupationBarred true false = false := by decide
```

</details>

> 第十三条　民兵、预备役政治工作应当符合政治思想坚强、政治教育落实、思想工作活跃、带头作用明显的要求，确保民兵、预备役人员政治合格。

[第 13 条 · 政治工作要求政治教育落实及思想工作活跃。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政治工作要求政治教育落实及思想工作活跃。。政治工作要求政治教育落实及思想工作活跃。 -/
def educationCriteria (educationImplemented activeIdeologicalWork : Bool) : Bool :=
  educationImplemented && activeIdeologicalWork
theorem educationCriteriaRule : educationCriteria true true = true := by decide
example : educationCriteria true true = true := by decide
example : educationCriteria true false = false := by decide
```

</details>

> 第十四条　基干民兵应当符合征集新兵的政治条件。基层人民武装部应当会同所在单位及有关部门，每年结合组织整顿对基干民兵进行一次政治审查。

[第 14 条 · 基层机构应会同所在单位及有关部门进行年度审查。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L141)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层机构应会同所在单位及有关部门进行年度审查。。基层机构应会同所在单位及有关部门进行年度审查。 -/
def annualReviewProcedure (annualReview jointReview : Bool) : Bool :=
  annualReview && jointReview
theorem annualReviewProcedureRule : annualReviewProcedure true true = true := by decide
example : annualReviewProcedure true true = true := by decide
example : annualReviewProcedure true false = false := by decide
```

</details>

> 第十九条　民兵战备执勤的主要任务是：战时配合部队作战，担负各项战斗勤务；平时配合公安机关维护社会治安。
> 民兵应当完成上级赋予的抢险救灾等紧急任务。

[第 19 条 · 平时协助行政义务节选 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L296)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时协助行政义务节选。平时依法配合治安维护，并完成上级交付的抢险救灾等紧急任务。 -/
def militiaCivilSupportResponsibilities (peacetimePublicSafetyCoordination completesAssignedEmergencyRelief : Bool) : Bool :=
  peacetimePublicSafetyCoordination && completesAssignedEmergencyRelief

theorem militiaCivilSupportResponsibilitiesIff (peacetimePublicSafetyCoordination completesAssignedEmergencyRelief : Bool) :
    militiaCivilSupportResponsibilities peacetimePublicSafetyCoordination completesAssignedEmergencyRelief = true ↔ peacetimePublicSafetyCoordination = true ∧ completesAssignedEmergencyRelief = true := by
  simp [militiaCivilSupportResponsibilities, Bool.and_eq_true]

example : militiaCivilSupportResponsibilities true true = true := by decide
example : militiaCivilSupportResponsibilities false true = false := by decide
example : militiaCivilSupportResponsibilities true false = false := by decide
```

</details>

> 第二十一条　民兵、预备役工作所需经费，由省人民政府下拨的民兵事业费和市、县、区人民政府财政拨款以及当地人民政府筹集的经费组成。
> 民兵事业费主要用于购置民兵训练教材、器材，维修武器装备，开展政治工作；财政拨款用于民兵训练基地建设、民兵武器装备仓库建设和民兵、预备役其它有关工作；筹集的费用用于民兵在参加军事训练期间的伙食补助、往返差旅费以及无工资收入民兵的误工补贴等。

[第 21 条 · 本地筹集经费的列举用途含伙食补助及往返差旅费。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本地筹集经费的列举用途含伙食补助及往返差旅费。。本地筹集经费的列举用途含伙食补助及往返差旅费。 -/
def raisedFundsSubsidy (locallyRaisedFunds mealOrTravelAllowance : Bool) : Bool :=
  locallyRaisedFunds && mealOrTravelAllowance
theorem raisedFundsSubsidyRule : raisedFundsSubsidy true true = true := by decide
example : raisedFundsSubsidy true true = true := by decide
example : raisedFundsSubsidy true false = false := by decide
```

</details>

> 第二十二条　农村的民兵训练经费，由乡（镇）人民政府在国家规定的农民合理负担范围内筹集，存入各乡（镇）设立的民兵训练费筹资专户，专款专用。
> 县、区统一组织的民兵集中训练经费，由县、区人民武装部根据上级军事机关当年下达的民兵训练任务确定，经县、区人民政府批准，由各乡（镇）按照均衡负担的原则支付。

[第 22 条 · 农村筹资存入乡镇专户并专款专用。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村筹资存入乡镇专户并专款专用。。农村筹资存入乡镇专户并专款专用。 -/
def ruralFundHandling (dedicatedAccount restrictedUse : Bool) : Bool :=
  dedicatedAccount && restrictedUse
theorem ruralFundHandlingRule : ruralFundHandling true true = true := by decide
example : ruralFundHandling true true = true := by decide
example : ruralFundHandling true false = false := by decide
```

</details>

> 第二十三条　城镇民兵训练经费的具体筹集办法由市人民政府根据国家有关规定另行制定。

[第 23 条 · 城镇筹资办法由市政府依国家规定另行制定。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L176)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇筹资办法由市政府依国家规定另行制定。。城镇筹资办法由市政府依国家规定另行制定。 -/
def urbanFundingRule (municipalGovernment followsNationalRules : Bool) : Bool :=
  municipalGovernment && followsNationalRules
theorem urbanFundingRuleRule : urbanFundingRule true true = true := by decide
example : urbanFundingRule true true = true := by decide
example : urbanFundingRule true false = false := by decide
```

</details>

> 第二十四条　城镇筹集的民兵训练经费分别存入市、县、区财政专户，纳入预算外资金管理，专项用于市、县、区组织的民兵集中训练，并接受同级财政、物价、审计等部门的监督。

[第 24 条 · 城镇筹集经费须存入相应财政专户并接受同级监督。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L187)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇筹集经费须存入相应财政专户并接受同级监督。。城镇筹集经费须存入相应财政专户并接受同级监督。 -/
def urbanFundOversight (dedicatedTreasuryAccount sameLevelOversight : Bool) : Bool :=
  dedicatedTreasuryAccount && sameLevelOversight
theorem urbanFundOversightRule : urbanFundOversight true true = true := by decide
example : urbanFundOversight true true = true := by decide
example : urbanFundOversight true false = false := by decide
```

</details>

> 第二十五条　基层人民武装部日常工作经费，由所在单位承担；民兵担负勤务的报酬或者补助，由使用单位支付；企业事业单位武器装备库的修建和改建所需经费，由其自行解决。

[第 25 条 · 基层日常工作经费归所在单位负担。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L198)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层日常工作经费归所在单位负担。。基层日常工作经费归所在单位负担。 -/
def dailyFundingResponsibility (grassrootsDailyExpense hostUnit : Bool) : Bool :=
  grassrootsDailyExpense && hostUnit
theorem dailyFundingResponsibilityRule : dailyFundingResponsibility true true = true := by decide
example : dailyFundingResponsibility true true = true := by decide
example : dailyFundingResponsibility true false = false := by decide
```

</details>

> 第二十六条　在民兵、预备役工作中做出显著成绩的单位和个人，由县级以上人民政府和军事机关给予表彰和奖励。
> 对民兵、预备役组织和个人的嘉奖，由基层人民武装部决定；记三等功，由县、区人民武装部会同同级人民政府决定；记二等功，由军分区会同市人民政府决定；记一等功和授予荣誉称号，由军分区、市人民政府报请省军区、省人民政府决定。

[第 26 条 · 单位或个人成绩显著时，由县级以上政府和军事机关表彰奖励。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L209)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位或个人成绩显著时，由县级以上政府和军事机关表彰奖励。。单位或个人成绩显著时，由县级以上政府和军事机关表彰奖励。 -/
def commendationAuthority (notableAchievement qualifiedJointAuthorities : Bool) : Bool :=
  notableAchievement && qualifiedJointAuthorities
theorem commendationAuthorityRule : commendationAuthority true true = true := by decide
example : commendationAuthority true true = true := by decide
example : commendationAuthority true false = false := by decide
```

</details>

> 第二十七条　适龄公民拒绝参加民兵组织和进行预备役登记，民兵、预备役人员逃避军事训练、抢险救灾、维护社会治安等任务，经教育不改的，除强制其履行义务外，并可按下列规定分别予以处理：
> （一）国家机关、团体、企业事业单位的职工，给予行政处分；
> （二）个体工商户由军事机关提请同级人民政府有关部门处以５００元至１０００元的罚款。

[第 27 条 · 经教育不改的适用对象为个体工商户时，罚款金额在五百至一千元之间。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L221)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经教育不改的适用对象为个体工商户时，罚款金额在五百至一千元之间。。检验法定主体条件及金额上下限。 -/
def individualFine (coveredIndividualBusiness : Bool) (amount : Nat) : Bool :=
  coveredIndividualBusiness && decide (500 ≤ amount ∧ amount ≤ 1000)
theorem individualFineRule : individualFine true 1000 = true := by decide
example : individualFine true 1000 = true := by decide
example : individualFine true 1001 = false := by decide
```

</details>

> 第二十八条　应当建立民兵、预备役组织而拒绝建立，擅自合并、撤销基层人民武装部，或者建有民兵、预备役组织而拒不完成本条例规定的民兵、预备役工作任务的单位，由当地军事机关责令改正；拒不改正的，给予通报批评，并可提请同级人民政府有关部门给予该单位５０００元至１００００元的罚款；对负有直接领导责任的主管人员和其他直接责任人员，由所在单位或者上级主管部门给予行政处分。

[第 28 条 · 单位拒不改正时，可按程序提请处以五千至一万元罚款。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L234)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位拒不改正时，可按程序提请处以五千至一万元罚款。。检验拒不改正及罚款金额上下限。 -/
def organizationFine (refusedCorrection : Bool) (amount : Nat) : Bool :=
  refusedCorrection && decide (5000 ≤ amount ∧ amount ≤ 10000)
theorem organizationFineRule : organizationFine true 5000 = true := by decide
example : organizationFine true 5000 = true := by decide
example : organizationFine true 4999 = false := by decide
```

</details>

> 第三十条　专职人民武装干部未完成民兵、预备役工作任务的，由所在单位或者上级军事机关视情给予行政处分；玩忽职守构成犯罪的，依法追究刑事责任。

[第 30 条 · 专职人员未完成规定任务时，由所在单位或上级机关视情给予行政处分。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L245)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专职人员未完成规定任务时，由所在单位或上级机关视情给予行政处分。。专职人员未完成规定任务时，由所在单位或上级机关视情给予行政处分。 -/
def disciplineCompetence (taskUnfulfilled competentUnitOrAuthority : Bool) : Bool :=
  taskUnfulfilled && competentUnitOrAuthority
theorem disciplineCompetenceRule : disciplineCompetence true true = true := by decide
example : disciplineCompetence true true = true := by decide
example : disciplineCompetence true false = false := by decide
```

</details>

> 第三十一条　本条例具体应用中的问题由合肥军分区负责解释。

[第 31 条 · 条例具体应用中的问题由合肥军分区负责解释。 · 查看 Lean 形式化](合肥市民兵预备役工作条例.lean#L256)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例具体应用中的问题由合肥军分区负责解释。。条例具体应用中的问题由合肥军分区负责解释。 -/
def interpretationCompetence (applicationQuestion hefeiMilitarySubdistrict : Bool) : Bool :=
  applicationQuestion && hefeiMilitarySubdistrict
theorem interpretationCompetenceRule : interpretationCompetence true true = true := by decide
example : interpretationCompetence true true = true := by decide
example : interpretationCompetence true false = false := by decide
```

</details>

### [合肥市水工程管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d)

施行日 2002-04-01。

> 第一条　为加强水工程管理，保障水工程安全和正常运行，发挥水工程综合效益，适应工农业生产及城乡人民生活需要，根据《中华人民共和国水法》、《中华人民共和国防洪法》等有关法律、法规规定，结合本市实际，制定本条例。

[第 1 条 · 制定目的中的管理与民生目标 · 查看 Lean 形式化](合肥市水工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的中的管理与民生目标。条例兼顾水工程管理、运行、综合效益和工农业及城乡生活需求 -/
def article1Purpose (management safeOperation benefits production living : Bool) : Bool :=
  management && safeOperation && benefits && production && living

theorem article1_needs (management safeOperation benefits production living : Bool)
    (h : article1Purpose management safeOperation benefits production living = true) :
    production = true ∧ living = true := by
  simp [article1Purpose] at h
  exact ⟨h.1.2, h.2⟩

example : article1Purpose true true true true true = true := rfl
example : article1Purpose true true true true false = false := rfl
```

</details>

> 第十一条　在水工程管理范围内禁止下列行为：
> （一）在水库工程管理范围内的水域内炸鱼、毒鱼、电鱼和排放有毒污染物；
> （二）爆破、打井、挖窑、立窖、埋坟、建筑、放牧、采石、取土、建池养鱼、修建围堤、围墙、沉置船只、种植高杆作物、开采地下资源、开展集市贸易等；
> （三）倾倒土、石、矿渣、垃圾等废弃物；
> （四）在输水渠道或管道决口、阻水、挖洞等；
> （五）毁损堤坝、闸门、电站、渠道等水工程建筑物及观测、标志、通讯、防汛、交通等附属设施；
> （六）非管理人员操作闸门及其他设施、干扰水工程正常运行；
> （七）强行取水、用水、挖渠破闸。拦渠堵水，擅自增大或阻碍下泄流量；
> （八）其他危害水工程安全的行为。

[第 11 条 · 第二项集市贸易及第三项废弃物倾倒 · 查看 Lean 形式化](合肥市水工程管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项集市贸易及第三项废弃物倾倒。在水工程管理范围内，禁止开展集市贸易或倾倒废弃物 -/
def article11Prohibited (withinManagementArea marketTrading wasteDumping : Bool) : Bool :=
  withinManagementArea && (marketTrading || wasteDumping)

theorem article11_local_prohibitions (marketTrading wasteDumping : Bool) :
    article11Prohibited true marketTrading wasteDumping = true ↔
      marketTrading = true ∨ wasteDumping = true := by
  simp [article11Prohibited]

example : article11Prohibited true false true = true := rfl
example : article11Prohibited false true true = false := rfl
```

</details>

> 第十四条　市、县（区）水行政主管部门对水库运行应按规定作出安全技术鉴定，对存在问题应及时研究论证，提出处理方案，并按管理权限报批后实施。

[第 14 条 · 运行鉴定及问题处理的行政程序 · 查看 Lean 形式化](合肥市水工程管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运行鉴定及问题处理的行政程序。市、县（区）水行政主管部门按规定鉴定水库运行，对发现的问题及时论证并提出处理方案，按权限报批后实施 -/
def article14Procedure (assessed problemFound timelyReviewed planProposed approved : Bool) : Bool :=
  assessed && (!problemFound || (timelyReviewed && planProposed && approved))

theorem article14_approval_required (timelyReviewed approved : Bool) :
    article14Procedure true true timelyReviewed true approved = true ↔
      timelyReviewed = true ∧ approved = true := by
  simp [article14Procedure]

example : article14Procedure true true true true true = true := rfl
example : article14Procedure true true true true false = false := rfl
example : article14Procedure true false false false false = true := rfl
```

</details>

> 第十五条　市、县（区）水行政主管部门对国家所有的水工程，应当根据工程规模、受益范围，按照分级管理原则进行管理，规模较大的灌区应当成立灌区管理委员会。

[第 15 条 · 国家所有水工程的分级管理及灌区管理委员会 · 查看 Lean 形式化](合肥市水工程管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家所有水工程的分级管理及灌区管理委员会。主管部门根据规模和受益范围分级管理国家所有水工程，规模较大的灌区还应成立委员会 -/
def article15Duties (stateOwned largerIrrigationDistrict : Bool) : Bool × Bool :=
  (stateOwned, stateOwned && largerIrrigationDistrict)

theorem article15_large_district (stateOwned largerIrrigationDistrict : Bool)
    (h : (article15Duties stateOwned largerIrrigationDistrict).2 = true) :
    (article15Duties stateOwned largerIrrigationDistrict).1 = true ∧
      largerIrrigationDistrict = true := by
  simpa [article15Duties] using h

example : article15Duties true true = (true, true) := rfl
example : article15Duties true false = (true, false) := rfl
```

</details>

> 第十六条　水工程管理要严格执行各项操作规程，建立健全岗位责任制。
> 水工程管理单位的负责人和工程管理技术人员，应当具备相应的管理能力和专业知识；未取得县级以上人民政府水行政主管部门认可的上岗资格，不得从事水工程管理工作。

[第 16 条 · 岗位责任制和管理人员上岗资格 · 查看 Lean 形式化](合肥市水工程管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岗位责任制和管理人员上岗资格。水工程管理单位建立健全岗位责任制，单位负责人及工程管理技术人员须具备相应能力、专业知识及经县级以上水行政主管部门认可的上岗资格 -/
def article16StaffQualified (managementAbility professionalKnowledge recognizedQualification : Bool) :
    Bool :=
  managementAbility && professionalKnowledge && recognizedQualification

theorem article16_qualification_required (ability knowledge : Bool) :
    article16StaffQualified ability knowledge false = false := by
  simp [article16StaffQualified]

example : article16StaffQualified true true true = true := rfl
example : article16StaffQualified true true false = false := rfl
```

</details>

> 第二十条　水工程管理单位应当依照水工程管理调度和保护的规定，在确保工程安全，保证农田灌溉和防汛抗旱的前提下，可以利用水土资源、设备、技术等优势，因地制宜积极发展多种经营，提高工程的经济效益。

[第 20 条 · 管理单位开展多种经营的条件 · 查看 Lean 形式化](合肥市水工程管理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理单位开展多种经营的条件。开展多种经营应符合管理调度和保护规定，并确保工程安全、保证农田灌溉和防汛抗旱 -/
def article20MayDiversify (complies safe irrigation floodControl droughtRelief : Bool) : Bool :=
  complies && safe && irrigation && floodControl && droughtRelief

theorem article20_conditions (safe irrigation floodControl droughtRelief : Bool) :
    article20MayDiversify true safe irrigation floodControl droughtRelief = true ↔
      ((safe = true ∧ irrigation = true) ∧ floodControl = true) ∧ droughtRelief = true := by
  simp [article20MayDiversify]

example : article20MayDiversify true true true true true = true := rfl
example : article20MayDiversify true true false true true = false := rfl
```

</details>

> 第二十二条　国家所有的水工程通过租赁、承包和转让回收的资金，纳入水利建设基金管理，用于水工程建设；集体所有的水工程通过租赁、承包和转让回收的资金，应当用于当地水利基础设施建设。

[第 22 条 · 租赁、承包、转让回收资金的用途 · 查看 Lean 形式化](合肥市水工程管理条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 租赁、承包、转让回收资金的用途。国家所有水工程回收资金纳入水利建设基金并用于水工程建设，集体所有水工程回收资金用于当地水利基础设施建设 -/
inductive Article22Ownership where
  | state
  | collective

inductive Article22Recovery where
  | lease
  | contract
  | transfer
  | other

inductive Article22Allocation where
  | constructionThroughWaterFund
  | localWaterInfrastructure
  deriving DecidableEq

def article22Allocation (owner : Article22Ownership) (recovery : Article22Recovery) :
    Option Article22Allocation :=
  match recovery with
  | .other => none
  | .lease | .contract | .transfer =>
    match owner with
    | .state => some .constructionThroughWaterFund
    | .collective => some .localWaterInfrastructure

theorem article22_collective_use (recovery : Article22Recovery)
    (h : recovery ≠ .other) :
    article22Allocation .collective recovery = some .localWaterInfrastructure := by
  cases recovery <;> simp_all [article22Allocation]

example : article22Allocation .state .lease = some .constructionThroughWaterFund := rfl
example : article22Allocation .collective .other = none := rfl
```

</details>

> 第二十八条　对拒缴水费的单位和个人，水工程管理**单位**可以向人民法院起诉，依法追缴水费。

[第 28 条 · 追缴水费的民事起诉途径 · 查看 Lean 形式化](合肥市水工程管理条例.lean#L156)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 追缴水费的民事起诉途径。单位或个人拒缴水费时，水工程管理单位可以向人民法院起诉追缴 -/
def article28MaySue (waterProjectManager organizationRefuses individualRefuses : Bool) : Bool :=
  waterProjectManager && (organizationRefuses || individualRefuses)

theorem article28_fee_recovery (organizationRefuses individualRefuses : Bool) :
    article28MaySue true organizationRefuses individualRefuses = true ↔
      organizationRefuses = true ∨ individualRefuses = true := by
  simp [article28MaySue]

example : article28MaySue true false true = true := rfl
example : article28MaySue false true true = false := rfl
```

</details>

### [合肥市水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第四十条　提高农村生活污水的处理和生活垃圾的收集、运输能力，加强农村污水处理设施的建设，实施生活垃圾等废弃物的资源化、无害化处理。

[第 40 条 · 全文 · 查看 Lean 形式化](合肥市水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。农村改善污水处理设施能力、垃圾收运及资源化无害化处置。 -/
def ruralWasteProgram40 (ruralArea sewageTreatmentCapacity wasteCollectionTransport treatmentFacilities resourceAndSafeDisposal : Bool) : Bool := ruralArea && sewageTreatmentCapacity && wasteCollectionTransport && treatmentFacilities && resourceAndSafeDisposal
theorem ruralWasteProgram40Positive : ruralWasteProgram40 true true true true true = true := rfl
example : ruralWasteProgram40 true true true true true = true := rfl
example : ruralWasteProgram40 true true true false true = false := rfl
```

</details>

### [合肥市消防条例](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9)

索引公布日 2022-12-27，施行日 2023-01-01。

> 第十二条　市、县（市）区人民政府交通运输、应急管理、市场监管、公安等部门，应当按照职责分工，加强对客运车站、港口、轨道列车、危险化学品和烟花爆竹、压力容器、消防产品质量的安全监督管理，对涉及消防安全的事项依法严格审查，及时查处违法生产、储存、运输、经营、使用危险化学品、烟花爆竹、消防产品的行为。

[第 12 条 · 客运车站、港口和轨道列车的职责分工 · 查看 Lean 形式化](合肥市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客运车站、港口和轨道列车的职责分工。有关部门按职责分工加强安全监督管理。 -/
inductive TransitObject where
  | passengerStation | port | railTrain | other
  deriving DecidableEq

def transitOversightRequired (subject : TransitObject) (assigned : Bool) : Bool :=
  assigned && (subject == .passengerStation || subject == .port || subject == .railTrain)

theorem assignedTransitOversight (subject : TransitObject)
    (listed : subject ≠ .other) : transitOversightRequired subject true = true := by
  cases subject <;> simp_all [transitOversightRequired]

example : transitOversightRequired .passengerStation true = true := rfl
example : transitOversightRequired .port false = false := rfl
example : transitOversightRequired .other true = false := rfl
```

</details>

> 第三十二条　禁止在生产、经营、储存易燃易爆危险品的场所和存放可燃、易燃物资的仓库、露天堆场等具有火灾、爆炸危险的场所吸烟、使用明火。
> 在可能引起火灾、爆炸危险的场所，因施工等原因需要明火作业的，应当按照规定办理审批手续，并落实现场消防安全措施。

[第 32 条 · 火灾、爆炸危险场所的吸烟禁令和明火作业手续 · 查看 Lean 形式化](合肥市消防条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 火灾、爆炸危险场所的吸烟禁令和明火作业手续。危险场所禁止吸烟。需要明火作业时，条文明列审批手续及现场消防安全措施两项要求。 -/
def smokingProhibited (fireHazard explosionHazard : Bool) : Bool :=
  fireHazard || explosionHazard

def fireWorkRequirementsMet (approvalCompleted siteSafetyMeasures : Bool) : Bool :=
  approvalCompleted && siteSafetyMeasures

theorem approvalAloneInsufficient : fireWorkRequirementsMet true false = false :=
  rfl

example : fireWorkRequirementsMet true true = true := rfl
example : fireWorkRequirementsMet false true = false := rfl
example : smokingProhibited true false = true := rfl
example : smokingProhibited false false = false := rfl
```

</details>

### [合肥市燃放烟花爆竹管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae2344198)

索引公布日 2017-09-29，施行日 2018-01-01。

> 第一条　为了加强燃放烟花爆竹安全管理，改善环境质量，保障公共安全和公民人身、财产的安全，根据国务院《烟花爆竹安全管理条例》和有关法律、行政法规的规定，结合本市实际，制定本规定。

[第 1 条 · 立法目的涵盖改善环境质量和保障公共安全。 · 查看 Lean 形式化](合肥市燃放烟花爆竹管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的涵盖改善环境质量和保障公共安全。。立法目的涵盖改善环境质量和保障公共安全。 -/
def statedPurpose (environmentalQuality publicSafety : Bool) : Bool :=
  environmentalQuality && publicSafety
theorem statedPurposeRule : statedPurpose true true = true := by decide
example : statedPurpose true true = true := by decide
example : statedPurpose true false = false := by decide
```

</details>

> 第二条　本规定适用于本市行政区域燃放烟花爆竹及其相关安全管理工作。

[第 2 条 · 本规定适用于市域内燃放活动及其相关管理。 · 查看 Lean 形式化](合肥市燃放烟花爆竹管理规定.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本规定适用于市域内燃放活动及其相关管理。。本规定适用于市域内燃放活动及其相关管理。 -/
def localScope (withinCity dischargeOrRelatedAdministration : Bool) : Bool :=
  withinCity && dischargeOrRelatedAdministration
theorem localScopeRule : localScope true true = true := by decide
example : localScope true true = true := by decide
example : localScope true false = false := by decide
```

</details>

> 第五条　机关、企事业单位、社会团体、其他组织，是本单位燃放烟花爆竹安全管理的责任主体，应当做好本单位燃放烟花爆竹安全管理工作。
> 居（村）民委员会、业主委员会、物业服务企业应当加强日常宣传、引导、监督，发现和劝阻违法燃放行为，可以组织属地管理或者服务区域的居民、村民、单位以及宾馆、酒店等单位，制定燃放烟花爆竹安全管理公约，并监督实施。
> 居（村）民委员会、业主委员会、物业服务企业以及宾馆、酒店等单位，对属地管理或者服务区域违反规定燃放烟花爆竹的行为，应当及时予以劝阻，或者向公安机关举报。

[第 5 条 · 居村委会、业委会等法定主体应劝阻或报告管理服务范围内的违规。 · 查看 Lean 形式化](合肥市燃放烟花爆竹管理规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居村委会、业委会等法定主体应劝阻或报告管理服务范围内的违规。。居村委会、业委会等法定主体应劝阻或报告管理服务范围内的违规。 -/
def localResponseDuty (coveredOrganization localViolation : Bool) : Bool :=
  coveredOrganization && localViolation
theorem localResponseDutyRule : localResponseDuty true true = true := by decide
example : localResponseDuty true true = true := by decide
example : localResponseDuty true false = false := by decide
```

</details>

> 第六条　市、县（市、区）、乡镇人民政府及其有关部门、街道办事处、居（村）民委员会，以及企事业单位、社会团体应当定期组织开展燃放烟花爆竹安全管理的宣传。
> 广播、电视、报刊、网络等媒体应当定期开展燃放烟花爆竹安全管理和移风易俗的公益宣传。
> 学校和未成年人的监护人应当加强对学生、未成年人燃放烟花爆竹安全的教育和监管。

[第 6 条 · 各级政府及列举的有关组织应定期开展宣传。 · 查看 Lean 形式化](合肥市燃放烟花爆竹管理规定.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级政府及列举的有关组织应定期开展宣传。。各级政府及列举的有关组织应定期开展宣传。 -/
def periodicAwarenessDuty (listedOrganization periodicActivity : Bool) : Bool :=
  listedOrganization && periodicActivity
theorem periodicAwarenessDutyRule : periodicAwarenessDuty true true = true := by decide
example : periodicAwarenessDuty true true = true := by decide
example : periodicAwarenessDuty true false = false := by decide
```

</details>

> 第七条　瑶海区、庐阳区、蜀山区、包河区、高新技术产业开发区、经济技术开发区、新站高新技术产业开发区、合肥巢湖经济开发区禁止燃放烟花爆竹。
> 肥东县、肥西县、长丰县、庐江县、巢湖市人民政府应当确定并公布禁止或者限制燃放烟花爆竹的区域。

[第 7 条 · 所列县市人民政府应确定并公布禁止或限制区域。 · 查看 Lean 形式化](合肥市燃放烟花爆竹管理规定.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列县市人民政府应确定并公布禁止或限制区域。。所列县市人民政府应确定并公布禁止或限制区域。 -/
def publicationDuty (listedCountyGovernment designatedArea : Bool) : Bool :=
  listedCountyGovernment && designatedArea
theorem publicationDutyRule : publicationDuty true true = true := by decide
example : publicationDuty true true = true := by decide
example : publicationDuty true false = false := by decide
```

</details>

> 第八条　禁止燃放烟花爆竹区域外，下列场所禁止燃放烟花爆竹：
> （一）国家机关；
> （二）文物保护单位；
> （三）交通枢纽及城市主干道、轨道交通设施、铁路线路安全保护区内；
> （四）易燃易爆等危险物品生产、储存、经营单位及周边一百米范围内；
> （五）输变电设施安全保护区内；
> （六）医疗机构、养老机构、学校、图书馆、档案馆、博物馆、儿童活动场所等及其周边；
> （七）经营性墓地、公益性墓地、陵园；
> （八）监狱、看守所、拘留所、戒毒所等及其周边；
> （九）风景名胜区、山林、公园、绿地、苗圃；
> （十）商场、集贸市场、公共文化活动场所等人员密集地；
> （十一）其他应当禁止燃放烟花爆竹的场所。
> 禁止燃放烟花爆竹的场所，其所有权人、使用权人或者管理单位应当设置禁止燃放烟花爆竹警示标识，并负责管理和维护。

[第 8 条 · 禁止燃放场所的所有权人、使用权人或管理单位须设置和维护警示标识。 · 查看 Lean 形式化](合肥市燃放烟花爆竹管理规定.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止燃放场所的所有权人、使用权人或管理单位须设置和维护警示标识。。禁止燃放场所的所有权人、使用权人或管理单位须设置和维护警示标识。 -/
def signDuty (coveredResponsibleParty prohibitedSite : Bool) : Bool :=
  coveredResponsibleParty && prohibitedSite
theorem signDutyRule : signDuty true true = true := by decide
example : signDuty true true = true := by decide
example : signDuty true false = false := by decide
```

</details>

> 第九条　禁止燃放烟花爆竹区域和场所，不得燃放烟花爆竹；限制燃放烟花爆竹区域，只能在规定的时间、规定的区域燃放规定等级的烟花爆竹。

[第 9 条 · 限制区域内只有时间、区域和等级均符合规定时才满足本条条件。 · 查看 Lean 形式化](合肥市燃放烟花爆竹管理规定.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制区域内只有时间、区域和等级均符合规定时才满足本条条件。。同时检验各项限制。 -/
def restrictedAreaConditions (correctTime correctArea correctGrade : Bool) : Bool :=
  correctTime && correctArea && correctGrade
theorem restrictedAreaConditionsRule : restrictedAreaConditions true true true = true := by decide
example : restrictedAreaConditions true true true = true := by decide
example : restrictedAreaConditions true true false = false := by decide
```

</details>

> 第十条　在禁止燃放烟花爆竹区域，不得设置烟花爆竹销售网点，不得销售烟花爆竹。
> 限制燃放烟花爆竹区域只能设置烟花爆竹临时零售网点，安全生产监督管理部门应当按照合理布局、总量控制、逐步减少的原则进行审批。

[第 10 条 · 限制燃放区域只允许临时零售网点进入审批。 · 查看 Lean 形式化](合肥市燃放烟花爆竹管理规定.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制燃放区域只允许临时零售网点进入审批。。限制燃放区域只允许临时零售网点进入审批。 -/
def temporaryRetailCondition (restrictedArea temporaryRetailOutlet : Bool) : Bool :=
  restrictedArea && temporaryRetailOutlet
theorem temporaryRetailConditionRule : temporaryRetailCondition true true = true := by decide
example : temporaryRetailCondition true true = true := by decide
example : temporaryRetailCondition true false = false := by decide
```

</details>

> 第十一条　烟花爆竹的批发企业、零售经营者应当如实记录烟花爆竹经营信息。

[第 11 条 · 批发企业和零售经营者须如实记录经营信息。 · 查看 Lean 形式化](合肥市燃放烟花爆竹管理规定.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批发企业和零售经营者须如实记录经营信息。。批发企业和零售经营者须如实记录经营信息。 -/
def accurateRecords (wholesalerOrRetailer truthfulRecord : Bool) : Bool :=
  wholesalerOrRetailer && truthfulRecord
theorem accurateRecordsRule : accurateRecords true true = true := by decide
example : accurateRecords true true = true := by decide
example : accurateRecords true false = false := by decide
```

</details>

> 第十四条　居（村）民委员会、业主委员会对属地管理或者服务区域违反规定燃放烟花爆竹行为不劝阻、不举报的，由其所在地的乡（镇）人民政府、街道办事处责令改正。

[第 14 条 · 属地或者服务区违规时，居村委会或业委会既未劝阻又未举报，应被责令改正。 · 查看 Lean 形式化](合肥市燃放烟花爆竹管理规定.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地或者服务区违规时，居村委会或业委会既未劝阻又未举报，应被责令改正。。检验主体、违规和两项不作为。 -/
def correctionDuty (coveredBody localViolation dissuaded reported : Bool) : Bool :=
  coveredBody && localViolation && !dissuaded && !reported
theorem correctionDutyRule : correctionDuty true true false false = true := by decide
example : correctionDuty true true false false = true := by decide
example : correctionDuty true true false true = false := by decide
```

</details>

> 第十八条　烟花爆竹安全管理有关部门及其工作人员违反本规定，有下列情形之一的，由有关部门或者监察部门依法给予行政处分；构成犯罪的，依法追究刑事责任：
> （一）对相关投诉举报不及时登记、查处和反馈的；
> （二）对违法生产、销售、运输、燃放烟花爆竹的行为不依法查处的；
> （三）其他滥用职权、玩忽职守、徇私舞弊等情形。

[第 18 条 · 管理部门及工作人员未及时登记、查处、反馈投诉举报的，依法处理。 · 查看 Lean 形式化](合肥市燃放烟花爆竹管理规定.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理部门及工作人员未及时登记、查处、反馈投诉举报的，依法处理。。管理部门及工作人员未及时登记、查处、反馈投诉举报的，依法处理。 -/
def complaintDiscipline (coveredAuthorityOrStaff untimelyComplaintHandling : Bool) : Bool :=
  coveredAuthorityOrStaff && untimelyComplaintHandling
theorem complaintDisciplineRule : complaintDiscipline true true = true := by decide
example : complaintDiscipline true true = true := by decide
example : complaintDiscipline true false = false := by decide
```

</details>

> 第二十条　本规定自2018年1月1日起施行，《合肥市禁止燃放烟花爆竹的规定》同时废止。
> PAGE
> — 8 —

[第 20 条 · 起算日为2018年1月1日。 · 查看 Lean 形式化](合肥市燃放烟花爆竹管理规定.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 起算日为2018年1月1日。。以YYYYMMDD整数表示有效日历日期并核验起点边界。 -/
def effectiveStart (date : Nat) : Bool :=
  decide (20180101 ≤ date)
theorem effectiveStartRule : effectiveStart 20180101 = true := by decide
example : effectiveStart 20180101 = true := by decide
example : effectiveStart 20171231 = false := by decide
```

</details>

### [合肥市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d)

索引公布日 2022-04-01，施行日 2022-05-01。

> 第六条　燃气经营企业、用气单位主要负责人是本单位燃气安全第一责任人，对本单位的燃气安全工作全面负责；其他负责人对职责范围内的安全生产工作负责。

[第 6 条 · 燃气经营企业、用气单位内的职责划分 · 查看 Lean 形式化](合肥市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气经营企业、用气单位内的职责划分。主要负责人为第一责任人并全面负责，其他负责人按职责范围负责。 -/
inductive ResponsibleRole where
  | principal | other

def hasFirstResponsibility : ResponsibleRole → Bool
  | .principal => true
  | .other => false

def hasUnitGasSafetyResponsibility : ResponsibleRole → Bool → Bool
  | .principal, _ => true
  | .other, inAssignedScope => inAssignedScope

theorem principalHasUnitWideResponsibility (inAssignedScope : Bool) :
    hasFirstResponsibility .principal = true ∧
      hasUnitGasSafetyResponsibility .principal inAssignedScope = true :=
  ⟨rfl, rfl⟩

example : hasUnitGasSafetyResponsibility .other true = true := rfl
example : hasUnitGasSafetyResponsibility .other false = false := rfl
example : hasFirstResponsibility .other = false := rfl
```

</details>

### [合肥市献血条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c)

索引公布日 2019-10-16，施行日 2020-01-01。

> 第一条　为了保证医疗临床用血的需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，促进献血工作健康发展，根据《中华人民共和国献血法》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的包括发扬人道主义精神与促进献血工作发展。 · 查看 Lean 形式化](合肥市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的包括发扬人道主义精神与促进献血工作发展。。立法目的包括发扬人道主义精神与促进献血工作发展。 -/
def statedPurpose (humanitarianSpirit donationProgramDevelopment : Bool) : Bool :=
  humanitarianSpirit && donationProgramDevelopment
theorem statedPurposeRule : statedPurpose true true = true := by decide
example : statedPurpose true true = true := by decide
example : statedPurpose true false = false := by decide
```

</details>

> 第五条　市、县（市）区人民政府卫生健康行政部门是献血工作的行政主管部门，负责指导、协调、监督、管理本行政区域内的献血工作。
> 市人民政府卫生健康行政主管部门应当做好下列工作：
> （一）加强献血宣传，将献血知识纳入公共卫生健康教育；
> （二）制定年度献血工作计划；
> （三）指导应急献血队伍的管理；
> （四）加强采血专业队伍建设；
> （五）做好流动采血车停放地点设置规划；
> （六）法律、法规规定的其他职责。
> 教育部门应当将献血知识纳入健康教育内容，指导学校开展献血知识宣传教育。
> 司法行政部门、科学技术部门以及科学技术协会应当将献血知识纳入普法、科普教育内容。
> 城市管理部门应当为献血屋建设、采血车停放、献血公益广告设置提供支持。
> 发展改革、财政、自然资源和规划、公安、教育、医疗保障、应急管理等部门，应当按照各自职责，共同做好献血相关工作。
> 红十字会和工会、共青团、妇联等群团组织应当积极开展献血宣传、动员活动。

[第 5 条 · 市卫生健康主管部门须制定年度献血工作计划。 · 查看 Lean 形式化](合肥市献血条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市卫生健康主管部门须制定年度献血工作计划。。市卫生健康主管部门须制定年度献血工作计划。 -/
def annualPlanDuty (municipalHealthAuthority annualDonationPlan : Bool) : Bool :=
  municipalHealthAuthority && annualDonationPlan
theorem annualPlanDutyRule : annualPlanDuty true true = true := by decide
example : annualPlanDuty true true = true := by decide
example : annualPlanDuty true false = false := by decide
```

</details>

> 第九条　公安机关交通管理等部门，应当保障送血车优先通行，为流动采血车的通行、停放提供便利条件。

[第 9 条 · 公安交管等部门应保障送血车辆优先通行。 · 查看 Lean 形式化](合肥市献血条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安交管等部门应保障送血车辆优先通行。。公安交管等部门应保障送血车辆优先通行。 -/
def trafficPriorityDuty (competentTrafficDepartment bloodTransportVehicle : Bool) : Bool :=
  competentTrafficDepartment && bloodTransportVehicle
theorem trafficPriorityDutyRule : trafficPriorityDuty true true = true := by decide
example : trafficPriorityDuty true true = true := by decide
example : trafficPriorityDuty true false = false := by decide
```

</details>

> 第十条　市中心血站是依法设立、不以营利为目的，负责采集、制备、提供临床用血的公益性组织，应当做好下列工作：
> （一）建立采血、供血信息公开制度和信息管理系统，公开献血屋、流动采血车的服务时间、地址和联系方式以及血液库存等信息；
> （二）按照规定的标准和技术规范采血、供血，保证血液质量；
> （三）为献血者提供安全、卫生、便利的条件，并依法保护个人信息；
> （四）提供献血预约等服务；
> （五）开展医疗用血的业务指导；
> （六）开展血液相关的科研工作；
> （七）法律、法规规定的其他职责。

[第 10 条 · 中心血站应公开服务时间、地址及联系方式。 · 查看 Lean 形式化](合肥市献血条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中心血站应公开服务时间、地址及联系方式。。中心血站应公开服务时间、地址及联系方式。 -/
def serviceDisclosureDuty (centralBloodStation serviceInformation : Bool) : Bool :=
  centralBloodStation && serviceInformation
theorem serviceDisclosureDutyRule : serviceDisclosureDuty true true = true := by decide
example : serviceDisclosureDuty true true = true := by decide
example : serviceDisclosureDuty true false = false := by decide
```

</details>

> 第十一条　中心血站应当告知献血者献血的注意事项和献血者享有的权利，为献血者做好采血检测服务保障等工作，并依法向献血者颁发无偿献血证。
> 献血者不得将本人献血享受待遇的相关凭证转借给他人使用。

[第 11 条 · 禁止出借本人享受待遇的献血凭证供他人使用。 · 查看 Lean 形式化](合肥市献血条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止出借本人享受待遇的献血凭证供他人使用。。禁止出借本人享受待遇的献血凭证供他人使用。 -/
def certificateLendingBar (personalBenefitCertificate lentForOthersUse : Bool) : Bool :=
  personalBenefitCertificate && lentForOthersUse
theorem certificateLendingBarRule : certificateLendingBar true true = true := by decide
example : certificateLendingBar true true = true := by decide
example : certificateLendingBar true false = false := by decide
```

</details>

> 第十二条　对于捐献血小板、造血干细胞和稀有血型血液的献血者，中心血站可以给予适当补贴。
> 中心血站可以通过购买意外伤害保险、爱心助学等方式，对献血者给予帮助。

[第 12 条 · 中心血站可通过意外伤害保险或爱心助学帮助献血者。 · 查看 Lean 形式化](合肥市献血条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中心血站可通过意外伤害保险或爱心助学帮助献血者。。中心血站可通过意外伤害保险或爱心助学帮助献血者。 -/
def supportPermission (centralBloodStation insuranceOrEducationAid : Bool) : Bool :=
  centralBloodStation && insuranceOrEducationAid
theorem supportPermissionRule : supportPermission true true = true := by decide
example : supportPermission true true = true := by decide
example : supportPermission true false = false := by decide
```

</details>

> 第十四条　在本市献血的献血者及其配偶和直系亲属，在同等条件下，医疗机构应当保障其享有优先用血权利。

[第 14 条 · 本地献血者及其配偶直系亲属在同等条件下享有优先权。 · 查看 Lean 形式化](合肥市献血条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本地献血者及其配偶直系亲属在同等条件下享有优先权。。本地献血者及其配偶直系亲属在同等条件下享有优先权。 -/
def equalConditionsPriority (eligibleDonorOrRelative equalConditions : Bool) : Bool :=
  eligibleDonorOrRelative && equalConditions
theorem equalConditionsPriorityRule : equalConditionsPriority true true = true := by decide
example : equalConditionsPriority true true = true := by decide
example : equalConditionsPriority true false = false := by decide
```

</details>

> 第二十八条　违反本条例第八条第二款规定，单位、组织或者个人阻止流动采血车停放、干扰和妨碍流动采血车正常工作的，由公安机关责令改正，依法予以处罚。

[第 28 条 · 阻止采血车停放或妨碍其正常工作时，公安机关依法责令改正。 · 查看 Lean 形式化](合肥市献血条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 阻止采血车停放或妨碍其正常工作时，公安机关依法责令改正。。阻止采血车停放或妨碍其正常工作时，公安机关依法责令改正。 -/
def correctiveAuthority (policeAuthority coveredObstruction : Bool) : Bool :=
  policeAuthority && coveredObstruction
theorem correctiveAuthorityRule : correctiveAuthority true true = true := by decide
example : correctiveAuthority true true = true := by decide
example : correctiveAuthority true false = false := by decide
```

</details>

> 第三十一条　本条例所称献血次数，以全血两百毫升或者单采血小板一个治疗单位为一次计算。

[第 31 条 · 计数规则 · 查看 Lean 形式化](合肥市献血条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计数规则。次数以200毫升全血或一个治疗单位单采血小板为一次。 -/
def donationCount31 (wholeBloodMilliliters plateletTreatmentUnits : Nat) : Nat :=
  wholeBloodMilliliters / 200 + plateletTreatmentUnits
theorem donationCountConversion31 : donationCount31 200 0 = 1 := by decide
example : donationCount31 0 1 = 1 := by decide
example : donationCount31 100 0 ≠ 1 := by decide
```

</details>

### [合肥市社会治安综合治理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3)

国家库快照版本 4028abcc6127779301612845a43a04e3。

> 第六条　各级人民政府社会治安综合治理工作机构所需经费，列入各级财政预算。
> 机关、学校、企业、事业单位内部社会治安综合治理所需经费，列入本单位经费管理收支计划。
> 社会治安综合治理群防群治的费用，严格按市财政、物价部门核定的范围、标准收取，执行收支两条线，专款专用，接受财政、物价、监察、审计部门和群众监督。

[第 6 条 · 前两款 · 查看 Lean 形式化](合肥市社会治安综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前两款。政府工作机构经费列同级财政预算，单位内部经费列本单位收支计划 -/
def budgetEntriesComplete (publicBudget unitPlan : Bool) : Bool :=
  publicBudget && unitPlan

theorem bothBudgetEntriesRequired (publicBudget unitPlan : Bool)
    (h : budgetEntriesComplete publicBudget unitPlan = true) :
    publicBudget = true ∧ unitPlan = true := by
  simpa [budgetEntriesComplete] using h

example : budgetEntriesComplete true true = true := by decide
example : budgetEntriesComplete true false = false := by decide
```

</details>

> 第七条　市、县、区和蜀山镇设立社会治安综合治理委员会，由市长、县长、区长、镇长任主任委员，设副主任委员、委员若干名，其中一名副主任主持日常工作。
> 各级社会治安综合治理委员会设办公室，配备专职人员，负责处理日常工作。

[第 7 条 · 第二款 · 查看 Lean 形式化](合肥市社会治安综合治理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。各级委员会设办公室并配备专职人员处理日常工作 -/
def hasDailyAdministration (hasOffice fullTimeStaff : Bool) : Bool :=
  hasOffice && fullTimeStaff

theorem officeAloneInsufficient (hasOffice : Bool) :
    hasDailyAdministration hasOffice false = false := by
  simp [hasDailyAdministration]

example : hasDailyAdministration true true = true := by decide
example : hasDailyAdministration true false = false := by decide
```

</details>

### [合肥市科学技术普及条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4)

索引公布日 2023-06-09，施行日 2023-07-01。

> 第十五条　市、县（市）区人民政府及其有关部门、科学技术协会等应当采取措施，做好下列科普工作：
> 支持老年协会、老年大学、老年学校、社区卫生服务中心、养老服务机构等开展科普活动，实施智慧助老行动和老年人健康素养促进项目；
> （二）在干部教育培训中突出科学精神、科学思想培育，增加前沿科技知识和全球科技发展趋势的学习内容；
> （三）加强农村科普组织建设，支持农村专业技术协会、农业行业首席专家工作室、科技特派员工作站、科技小院等发展，开展农民科学素质网络竞赛，利用农村科普示范基地、科普宣传栏等宣传科学的生产方式和文明健康的生活方式；
> （四）加强企业科协组织建设，支持劳模工匠人才创新工作室发展，建立企业科技创新和产业工人科学素质提升促进机制，开展产业工人科技以及技能培训，组织劳动技能竞赛和创新成果评选。

[第 15 条 · 列举的科普工作对象和项目 · 查看 Lean 形式化](合肥市科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的科普工作对象和项目。有关机关和组织应采取措施做好老年人、干部、农村和产业工人等方面的科普工作。 -/
inductive ScienceAudience where
  | olderAdults | cadres | ruralResidents | industrialWorkers

inductive ScienceWork where
  | supportOutreach | smartAssistance | healthLiteracy
  | scientificSpiritAndThinking | frontierScience | globalScienceTrends
  | strengthenOrganizations | supportSpecializedGroups | onlineCompetitions
  | ruralDemonstrationAndPublicity | supportCraftInnovationStudios
  | enterpriseInnovationAndWorkerLiteracy | scienceAndSkillsTraining
  | skillsCompetitions | innovationAwards
  deriving DecidableEq

def listedScienceWork : ScienceAudience → List ScienceWork
  | .olderAdults => [.supportOutreach, .smartAssistance, .healthLiteracy]
  | .cadres => [.scientificSpiritAndThinking, .frontierScience, .globalScienceTrends]
  | .ruralResidents =>
      [.strengthenOrganizations, .supportSpecializedGroups, .onlineCompetitions,
        .ruralDemonstrationAndPublicity]
  | .industrialWorkers =>
      [.strengthenOrganizations, .supportCraftInnovationStudios, .enterpriseInnovationAndWorkerLiteracy,
        .scienceAndSkillsTraining, .skillsCompetitions, .innovationAwards]

theorem cadreTrainingListsGlobalTrends :
    .globalScienceTrends ∈ listedScienceWork .cadres := by decide

example : .onlineCompetitions ∈ listedScienceWork .ruralResidents := by decide
example : .smartAssistance ∉ listedScienceWork .cadres := by decide
```

</details>

### [合肥市科技创新条例](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab)

索引公布日 2021-10-11，施行日 2022-01-01。

> 第四条　本市设立科技创新委员会，作为专门议事协调机构，统筹协调科技创新活动过程中的重大问题，负责组织编制战略规划、研究制定政策措施、协调推进重大事项、评估督查重点工作、开展政策绩效评价等。

[第 4 条 · 科技创新委员会议事协调职责 · 查看 Lean 形式化](合肥市科技创新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技创新委员会议事协调职责。专门议事协调机构统筹重大问题，并承担规划、政策、重大事项、督查和绩效评价职责 -/
inductive InnovationActivity where
  | majorIssueCoordination | strategicPlanning | policyDevelopment | majorMatterAdvancement
  | priorityAssessmentAndSupervision | policyPerformanceEvaluation | projectExecution

def listedCommitteeActivity : InnovationActivity → Bool
  | .majorIssueCoordination | .strategicPlanning | .policyDevelopment | .majorMatterAdvancement
  | .priorityAssessmentAndSupervision | .policyPerformanceEvaluation => true
  | .projectExecution => false

theorem policyEvaluationListed :
    listedCommitteeActivity .policyPerformanceEvaluation = true := rfl

example : listedCommitteeActivity .priorityAssessmentAndSupervision = true := rfl
example : listedCommitteeActivity .projectExecution = false := rfl
```

</details>

> 第九条　市人民政府应当建立国家实验室服务保障机制，实施国家实验室建设专项推进行动，支持国家实验室实施重大科技计划项目。

[第 9 条 · 市政府服务保障职责 · 查看 Lean 形式化](合肥市科技创新条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府服务保障职责。市政府建立服务保障机制、实施建设专项推进行动、支持实施重大科技计划项目 -/
def laboratoryAdministrativeSupport (mechanism specialAction projectSupport : Bool) : Bool :=
  mechanism && specialAction && projectSupport

theorem specialActionRequired (a b : Bool) :
    laboratoryAdministrativeSupport a false b = false := by
  simp [laboratoryAdministrativeSupport]

example : laboratoryAdministrativeSupport true true true = true := rfl
example : laboratoryAdministrativeSupport true false true = false := rfl
```

</details>

> 第四十八条　有关单位和负责人在科技创新过程中作出的决策未能实现预期目标，但符合法律法规、国家、省市有关规定以及相关决策程序要求的，不作负面评价，依法免除相关责任。
> 科技人员在科技创新活动中依法履职、勤勉尽责，但由于客观原因未达到预期目标的，不作负面评价，并允许其在今后仍可享受相关科技政策，依法免除相关责任。

[第 48 条 · 未实现预期目标时的评价与责任 · 查看 Lean 形式化](合肥市科技创新条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未实现预期目标时的评价与责任。单位及负责人须符合法规、国家及地方规定和程序；科技人员须依法勤勉履职并因客观原因未达标 -/
def decisionProtection (missed law national provincial municipal procedure : Bool) : Bool :=
  missed && law && national && provincial && municipal && procedure

def researcherProtection (missed lawfulDuty diligent objectiveCause : Bool) : Bool :=
  missed && lawfulDuty && diligent && objectiveCause

theorem noncompliantProcedureExcludesDecisionProtection (a b c d e : Bool) :
    decisionProtection a b c d e false = false := by
  simp [decisionProtection]

theorem objectiveCauseRequired (a b c : Bool) :
    researcherProtection a b c false = false := by
  simp [researcherProtection]

example : decisionProtection true true true true true true = true := rfl
example : decisionProtection true true true true true false = false := rfl
example : researcherProtection true true true true = true := rfl
example : researcherProtection true true true false = false := rfl
```

</details>

### [合肥市防震减灾条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12)

施行日 2015-11-01。

> 第一条　为了防御和减轻地震灾害，保护人民群众生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》、《安徽省防震减灾条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](合肥市防震减灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。防震减灾、保护生命财产、促进经济社会可持续发展 -/
def purpose (prevention safety sustainability : Bool) : Bool :=
  prevention && safety && sustainability
theorem purposeRequiresProtection (prevention sustainability : Bool) :
    purpose prevention false sustainability = false := by
  cases prevention <;> rfl
example : purpose true true true = true := by decide
example : purpose true false true = false := by decide
```

</details>

> 第九条　每年５月为全市防震减灾宣传、演练月。

[第 9 条 · 宣传演练月 · 查看 Lean 形式化](合肥市防震减灾条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传演练月。每年五月为全市宣传和演练月 -/
def awarenessMonth (month : Nat) : Bool := month == 5
theorem mayIsAwarenessMonth : awarenessMonth 5 = true := rfl
example : awarenessMonth 5 = true := by decide
example : awarenessMonth 6 = false := by decide
```

</details>

> 第三十六条　市、县（市）区、乡镇人民政府及其有关部门、街道办事处、社区、村（居）民委员会，应当根据省人民政府发布的地震预报意见，立即启动地震应急预案，并依据职责及时采取下列应急措施：
> （一）加强技术监控，及时报告、通报震情变化，传达相关信息；
> （二）督促地震灾害紧急救援队伍、各类专业救援队伍及相关人员进入待命状态，督促落实抢险救灾各项物资准备工作；
> （三）责成交通、通信、水利、排水、供水、供电、供气、供油、供热等以及次生灾害源的生产、经营、科研单位采取紧急防护措施；
> （四）宣传地震应急知识和避险技能；
> （五）维护社会秩序；
> （六）其他应急措施。

[第 36 条 · 启动预案及震情报告 · 查看 Lean 形式化](合肥市防震减灾条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 启动预案及震情报告。适用机关和组织根据省政府地震预报意见立即启动预案，并按职责及时报告震情变化 -/
def forecastResponse (forecast reportDuty launched reported : Bool) : Bool :=
  !forecast || (launched && (!reportDuty || reported))
theorem reportsRemainRequired :
    forecastResponse true true true false = false := rfl
example : forecastResponse true true true true = true := by decide
example : forecastResponse true false false true = false := by decide
```

</details>

> 第三十七条　地震灾害发生后，市、县（市）区、乡镇人民政府应当根据地震应急预案和应急救援工作的实际需要做好下列工作：
> （一）架设临时通信线路和设备，保障指挥、联络信息畅通；
> （二）组织抢修交通、通信、水利、排水、供水、供电、供气、供油、供热、广播电视等基础设施；
> （三）组织撤离危险地区居民，抢救受灾人员，实施紧急医疗救护，协调伤员转移、接收与救治；
> （四）启用应急避难场所，设置临时避难场所、救济物品供应点和简易、临时居住场所，及时转移和安置受灾人员，加强卫生防疫，防止疫情延生，保障饮用水和饮食安全，做好心理疏导，妥善安排受灾群众生活；
> （五）做好次生灾害的排查与监测预警，防范地震可能引发的火灾、水灾、爆炸，以及剧毒、强腐蚀性、放射性物质大量泄漏等次生灾害；
> （六）及时、准确传达震情、灾情和抗震救灾信息，组织有关单位和人员开展自救、互救，调配志愿者队伍和有专长的公民有序参加抗震救灾活动，组织、协调社会力量提供援助；
> （七）加强警戒和治安管理，预防和打击各种违法犯罪行为，维护社会稳定；
> （八）其他工作。

[第 37 条 · 灾后临时通信和基础设施抢修 · 查看 Lean 形式化](合肥市防震减灾条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 灾后临时通信和基础设施抢修。灾后有关政府按预案和实际需要保障临时通信并抢修基础设施 -/
def infrastructureResponse (disaster commNeeded repairNeeded commReady repairsOrganized : Bool) : Bool :=
  !disaster || ((!commNeeded || commReady) && (!repairNeeded || repairsOrganized))
theorem repairRemainsRequired :
    infrastructureResponse true true true true false = false := rfl
example : infrastructureResponse true true true true true = true := by decide
example : infrastructureResponse true true false false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [合肥市中小学校学生人身伤害事故预防与处理条例](原文/合肥市中小学校学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1) | 39 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L109) · [第 7 条 · 并列五项任务](条文补录1101.lean#L13) · [第 8 条 · 分项义务](条文补录301.lean#L52) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L113) · [第 12 条 · 义务](行为规范001.lean#L117) · [第 13 条 · 分项义务](条文补录301.lean#L71) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 15 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 及时办理](条文补录1201.lean#L39) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 18 条 · 立即办理](条文补录1201.lean#L52) · [第 19 条 · 立即办理](条文补录1201.lean#L65) · [第 20 条 · 日数余量](条文补录001.lean#L53) · [第 21 条 · 可选办理方式](条文补录3101.lean#L12) · [第 22 条 · 日数余量](条文补录001.lean#L67) · [第 23 条 · 期限余量](数值规则.lean#L24) · [第 24 条 · 首项明确行为的禁止行为](条文补录18401.lean#L11) · [第 25 条 · 任一情形](条文补录001.lean#L82) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 28 条 · 事后授权分支核对](条文补录3701.lean#L12) · [第 29 条 · 条件义务](条文补录401.lean#L41) · [第 30 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 31 条 · 义务](行为规范001.lean#L121) · [第 32 条 · 任一情形](条文补录001.lean#L106) · [第 33 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 34 条 · 条件许可行为](条文补录901.lean#L12) · [35](合肥市中小学校学生人身伤害事故预防与处理条例.lean#L11) · [第 36 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 37 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 38 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L11) · [第 39 条 · 何时开始施行](条文补录14401.lean#L14) |
| [合肥市人民代表大会及其常务委员会立法条例](原文/合肥市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](合肥市人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [4](合肥市人民代表大会及其常务委员会立法条例.lean#L26) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 7 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 9 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L12) · [11](合肥市人民代表大会及其常务委员会立法条例.lean#L38) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 15 条 · 过半数](条文补录101.lean#L13) · [第 16 条 · 条件许可行为](条文补录901.lean#L25) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 18 条 · 条件许可行为](条文补录901.lean#L38) · [第 19 条 · 公示公开要求](条文补录2401.lean#L11) · [第 20 条 · 条件许可行为](条文补录901.lean#L51) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [22](合肥市人民代表大会及其常务委员会立法条例.lean#L50) · [第 23 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 24 条 · 分句条件义务](条文补录601.lean#L27) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 过半数](条文补录101.lean#L26) · [第 28 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 29 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [30](合肥市人民代表大会及其常务委员会立法条例.lean#L61) · [第 31 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 32 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 33 条 · 义务](行为规范001.lean#L12) · [第 34 条 · 过半数](条文补录101.lean#L41) · [第 35 条 · 登记备案要求](条文补录2401.lean#L24) · [第 36 条 · 义务](行为规范001.lean#L16) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 39 条 · 并列行为核对](条文补录2301.lean#L26) · [40](合肥市人民代表大会及其常务委员会立法条例.lean#L73) · [第 41 条 · 登记备案要求](条文补录2401.lean#L37) · [第 42 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 43 条 · 何时开始施行](条文补录14201.lean#L14) |
| [合肥市优化投资环境条例](原文/合肥市优化投资环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](合肥市优化投资环境条例.lean#L11) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 并列三项任务](条文补录1101.lean#L26) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 8 条 · 条件义务](条文补录401.lean#L54) · [第 9 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 10 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 11 条 · 禁止行为](条文补录001.lean#L124) · [第 12 条 · 分句条件义务](条文补录601.lean#L40) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 15 条 · 清单义务适用](条文补录2001.lean#L13) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 17 条 · 周期办理](条文补录1201.lean#L78) · [第 18 条 · 层级履行核对](条文补录4701.lean#L13) · [第 19 条 · 层级履行核对](条文补录4701.lean#L28) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 21 条 · 层级履行核对](条文补录4701.lean#L43) · [第 22 条 · 办理程度核对](条文补录2501.lean#L13) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 24 条 · 并列三项任务](条文补录1101.lean#L39) · [第 25 条 · 层级履行核对](条文补录4701.lean#L58) · [第 26 条 · 期限余量](数值规则.lean#L37) · [第 27 条 · 分句条件义务](条文补录601.lean#L53) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 29 条 · 数量上限](条文补录101.lean#L54) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 31 条 · 工作日数余量](条文补录001.lean#L141) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 33 条 · 分句条件义务](条文补录601.lean#L66) · [第 34 条 · 分项义务](条文补录301.lean#L101) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 36 条 · 义务](行为规范001.lean#L128) · [第 37 条 · 工作日数余量](条文补录001.lean#L154) · [第 38 条 · 条件权利行使](条文补录901.lean#L64) · [第 39 条 · 条件许可行为](条文补录901.lean#L77) · [第 40 条 · 及时办理](条文补录1201.lean#L104) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 42 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 43 条 · 条件义务](条文补录401.lean#L67) · [第 44 条 · 何时开始施行](条文补录001.lean#L168) |
| [合肥市全民健身场地设施条例](原文/合肥市全民健身场地设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L270) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 阶段义务](条文补录501.lean#L67) · [第 8 条 · 周期办理](条文补录1201.lean#L195) · [第 9 条 · 鼓励事项](条文补录1501.lean#L40) · [第 10 条 · 义务](行为规范001.lean#L173) · [第 11 条 · 阶段义务](条文补录501.lean#L80) · [第 12 条 · 义务](行为规范001.lean#L177) · [13](合肥市全民健身场地设施条例.lean#L16) · [第 14 条 · 两项禁止](条文补录601.lean#L222) · [第 15 条 · 义务](行为规范001.lean#L181) · [第 16 条 · 条件义务](条文补录401.lean#L210) · [第 17 条 · 鼓励事项](条文补录1501.lean#L54) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 19 条 · 主体许可行为](条文补录901.lean#L103) · [第 20 条 · 鼓励事项](条文补录1501.lean#L68) · [第 21 条 · 分项义务](条文补录301.lean#L286) · [第 22 条 · 义务](行为规范001.lean#L185) · [第 23 条 · 法律法规转致](条文补录1001.lean#L26) · [第 24 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 26 条 · 何时开始施行](条文补录001.lean#L312) |
| [合肥市公共资源交易管理条例](原文/合肥市公共资源交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L306) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L192) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L323) · [第 7 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L196) · [第 9 条 · 分项义务](条文补录301.lean#L344) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 14 条 · 鼓励事项](条文补录1501.lean#L82) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 17 条 · 任一情形](条文补录001.lean#L325) · [18](合肥市公共资源交易管理条例.lean#L11) · [第 19 条 · 普遍禁止](条文补录701.lean#L14) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 21 条 · 法律法规转致](条文补录1001.lean#L39) · [第 22 条 · 任一情形](条文补录001.lean#L343) · [第 23 条 · 条件许可行为](条文补录901.lean#L116) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 26 条 · 义务](行为规范001.lean#L200) · [第 27 条 · 禁止行为](条文补录001.lean#L359) · [第 28 条 · 禁止行为](条文补录001.lean#L378) · [第 29 条 · 禁止行为](条文补录001.lean#L396) · [第 30 条 · 禁止行为](条文补录001.lean#L415) · [第 31 条 · 条件许可行为](条文补录901.lean#L129) · [第 32 条 · 期限余量](数值规则.lean#L83) · [第 33 条 · 并列义务](条文补录401.lean#L223) · [第 34 条 · 法律法规转致](条文补录1001.lean#L52) · [第 35 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 40 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 41 条 · 何时开始施行](条文补录14201.lean#L56) |
| [合肥市养犬管理条例](原文/合肥市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 7 条 · 清单义务适用](条文补录2001.lean#L69) · [第 8 条 · 并列三项任务](条文补录1101.lean#L130) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 10 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L28) · [第 11 条 · 日数余量](条文补录001.lean#L496) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L234) · [第 14 条 · 全部条件](条文补录001.lean#L509) · [第 15 条 · 全部条件](条文补录001.lean#L525) · [第 16 条 · 期限余量](数值规则.lean#L98) · [17](合肥市养犬管理条例.lean#L67) · [第 18 条 · 任一情形](条文补录001.lean#L543) · [第 19 条 · 分句条件义务](条文补录601.lean#L248) · [第 20 条 · 分项禁止](条文补录301.lean#L385) · [第 21 条 · 分项义务](条文补录301.lean#L409) · [22](合肥市养犬管理条例.lean#L11) · [第 23 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 24 条 · 立即办理](条文补录1201.lean#L208) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 26 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [27](合肥市养犬管理条例.lean#L34) · [第 28 条 · 条件义务](条文补录401.lean#L262) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 条件许可行为](条文补录901.lean#L142) · [第 31 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 32 条 · 条件义务](条文补录401.lean#L275) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 34 条 · 法律法规转致](条文补录1001.lean#L130) · [第 35 条 · 任一情形](条文补录001.lean#L559) · [第 36 条 · 罚款区间](条文补录001.lean#L577) · [第 37 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 38 条 · 任一情形](条文补录001.lean#L591) · [第 39 条 · 义务](行为规范001.lean#L238) · [第 40 条 · 何时开始施行](条文补录14201.lean#L70) |
| [合肥市劳动用工条例](原文/合肥市劳动用工条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5) | 46 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L448) · [第 3 条 · 职责分工事项](条文补录801.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L272) · [第 5 条 · 主体许可行为](条文补录901.lean#L168) · [第 6 条 · 重复规范词并列义务核对](条文补录8801.lean#L11) · [第 7 条 · 必经手续要求](条文补录3501.lean#L13) · [第 8 条 · 条件义务](条文补录401.lean#L301) · [第 9 条 · 义务](行为规范001.lean#L276) · [第 10 条 · 义务](行为规范001.lean#L280) · [第 11 条 · 条件义务](条文补录401.lean#L314) · [第 12 条 · 禁止行为](条文补录001.lean#L609) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 14 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 16 条 · 禁止行为](条文补录001.lean#L634) · [第 17 条 · 分句条件义务](条文补录601.lean#L287) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 19 条 · 分句条件义务](条文补录601.lean#L313) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 21 条 · 任一情形](条文补录001.lean#L654) · [第 22 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [23](合肥市劳动用工条例.lean#L11) · [第 24 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 25 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 26 条 · 义务](行为规范001.lean#L284) · [第 27 条 · 清单义务适用](条文补录2001.lean#L83) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 29 条 · 职责分工事项](条文补录801.lean#L86) · [第 30 条 · 并列两项任务](条文补录1101.lean#L143) · [第 31 条 · 罚款区间](数值规则.lean#L126) · [第 32 条 · 罚款上限](条文补录101.lean#L110) · [第 33 条 · 罚款上限](条文补录101.lean#L121) · [第 34 条 · 罚款上限](条文补录101.lean#L132) · [第 35 条 · 罚款区间](条文补录001.lean#L675) · [第 36 条 · 未满周岁](条文补录101.lean#L143) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 39 条 · 罚款上限](条文补录101.lean#L154) · [第 40 条 · 任一情形](条文补录001.lean#L691) · [第 41 条 · 未满周岁](条文补录101.lean#L170) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 44 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 45 条 · 任一情形](条文补录001.lean#L707) · [第 46 条 · 何时开始施行](条文补录14201.lean#L98) |
| [合肥市地下管线条例](原文/合肥市地下管线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L480) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 5 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 义务](行为规范001.lean#L325) · [9](合肥市地下管线条例.lean#L11) · [第 10 条 · 分句条件义务](条文补录601.lean#L378) · [第 11 条 · 阶段义务](条文补录501.lean#L93) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 13 条 · 条件义务](条文补录401.lean#L392) · [第 14 条 · 分句条件义务](条文补录601.lean#L391) · [第 15 条 · 并列行为核对](条文补录2301.lean#L54) · [第 16 条 · 条件义务](条文补录401.lean#L405) · [第 17 条 · 义务](行为规范001.lean#L329) · [第 18 条 · 条件禁止](条文补录401.lean#L418) · [第 19 条 · 阶段义务](条文补录501.lean#L106) · [第 20 条 · 清单义务适用](条文补录2001.lean#L97) · [第 21 条 · 分句条件义务](条文补录601.lean#L404) · [第 22 条 · 条件义务](条文补录401.lean#L431) · [第 23 条 · 期限余量](数值规则.lean#L139) · [第 24 条 · 条件禁止](条文补录401.lean#L444) · [第 25 条 · 并列行为核对](条文补录2301.lean#L68) · [第 26 条 · 并列四项任务](条文补录1101.lean#L182) · [第 27 条 · 办理管理主体](条文补录2201.lean#L12) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 30 条 · 条件义务](条文补录401.lean#L457) · [第 31 条 · 禁止](行为规范001.lean#L333) · [第 32 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 34 条 · 义务](行为规范001.lean#L337) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 37 条 · 并列行为核对](条文补录2301.lean#L82) · [第 38 条 · 日数余量](条文补录001.lean#L787) · [第 39 条 · 清单义务适用](条文补录2001.lean#L111) · [第 40 条 · 条件义务](条文补录401.lean#L470) · [第 41 条 · 法律法规转致](条文补录1001.lean#L182) · [第 42 条 · 罚款区间](条文补录001.lean#L802) · [第 43 条 · 罚款区间](条文补录001.lean#L815) · [第 44 条 · 罚款区间](条文补录001.lean#L828) · [第 45 条 · 罚款区间](条文补录001.lean#L841) · [第 46 条 · 罚款区间](条文补录001.lean#L854) · [第 47 条 · 罚款区间](条文补录001.lean#L867) · [第 48 条 · 罚款区间](条文补录001.lean#L880) · [第 49 条 · 任一情形](条文补录001.lean#L893) · [第 50 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 51 条 · 列明范围的单向归入](条文补录19401.lean#L30) · [第 52 条 · 义务](行为规范001.lean#L341) · [第 53 条 · 何时开始施行](条文补录14201.lean#L126) |
| [合肥市城乡规划条例](原文/合肥市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5) | 63 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L532) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L398) · [第 7 条 · 直接负责事项](条文补录801.lean#L161) · [第 8 条 · 组织实施主体](条文补录2201.lean#L38) · [第 9 条 · 并列义务](条文补录401.lean#L483) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 13 条 · 适用语境与选择办理](条文补录13801.lean#L113) · [第 14 条 · 制定编制主体](条文补录2201.lean#L51) · [15](合肥市城乡规划条例.lean#L11) · [16](合肥市城乡规划条例.lean#L47) · [第 17 条 · 规定要求核对](条文补录1401.lean#L182) · [第 18 条 · 任一情形](条文补录001.lean#L1002) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L402) · [第 21 条 · 条件义务](条文补录401.lean#L496) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 23 条 · 条件许可行为](条文补录901.lean#L194) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 28 条 · 条件义务](条文补录401.lean#L509) · [第 29 条 · 条件禁止](条文补录401.lean#L522) · [第 30 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 31 条 · 条件义务](条文补录401.lean#L535) · [第 32 条 · 阶段义务](条文补录501.lean#L119) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 34 条 · 阶段义务](条文补录501.lean#L132) · [第 35 条 · 日数余量](条文补录001.lean#L1019) · [第 36 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 37 条 · 日数余量](条文补录001.lean#L1034) · [第 38 条 · 分句条件义务](条文补录601.lean#L417) · [第 39 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 41 条 · 条件禁止](条文补录401.lean#L548) · [第 42 条 · 条件义务](条文补录401.lean#L561) · [第 43 条 · 分句条件禁止](条文补录601.lean#L430) · [第 44 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 45 条 · 数量上限](条文补录101.lean#L205) · [第 46 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 47 条 · 期限余量](数值规则.lean#L165) · [第 48 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 49 条 · 并列义务](条文补录401.lean#L574) · [第 50 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 51 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 52 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L11) · [第 53 条 · 主体权利行使](条文补录901.lean#L207) · [第 54 条 · 并列两项任务](条文补录1101.lean#L195) · [第 55 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 56 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 58 条 · 倍数罚款](条文补录101.lean#L221) · [第 59 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 60 条 · 任一情形](条文补录001.lean#L1049) · [第 61 条 · 及时办理](条文补录1201.lean#L286) · [第 62 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 63 条 · 何时开始施行](条文补录001.lean#L1066) |
| [合肥市城市更新条例](原文/合肥市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L589) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 明确事项核对](条文补录3001.lean#L38) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 8 条 · 组织职责核对](条文补录2801.lean#L91) · [第 9 条 · 义务](行为规范001.lean#L440) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 11 条 · 义务](行为规范001.lean#L444) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 13 条 · 分项义务](条文补录301.lean#L615) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 15 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 16 条 · 阶段义务](条文补录501.lean#L158) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 18 条 · 可选办理方式](条文补录3101.lean#L68) · [第 19 条 · 并列三项任务](条文补录1101.lean#L234) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 22 条 · 并列五项任务](条文补录1101.lean#L247) · [第 23 条 · 层级履行核对](条文补录4701.lean#L178) · [第 24 条 · 普遍禁止](条文补录701.lean#L92) · [第 25 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 26 条 · 鼓励事项](条文补录1501.lean#L152) · [第 27 条 · 层级履行核对](条文补录4701.lean#L193) · [第 28 条 · 并列四项任务](条文补录1101.lean#L260) · [第 29 条 · 许可条件与依据](条文补录2101.lean#L103) · [第 30 条 · 层级履行核对](条文补录4701.lean#L208) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [32](合肥市城市更新条例.lean#L11) · [第 33 条 · 同一记录可选事项核对](条文补录6701.lean#L187) · [第 34 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L45) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 36 条 · 可选办理方式](条文补录3101.lean#L82) · [第 37 条 · 制定文件](条文补录1601.lean#L272) · [第 38 条 · 可选办理方式](条文补录3101.lean#L96) · [第 39 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 41 条 · 鼓励事项](条文补录1501.lean#L166) · [第 42 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 43 条 · 法律法规转致](条文补录1001.lean#L221) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L96) · [45](施行日期.lean#L1) |
| [合肥市城市管理条例](原文/合肥市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847) | 58 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 公示公开要求](条文补录2401.lean#L89) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [4](合肥市城市管理条例.lean#L11) · [第 5 条 · 并列三项任务](条文补录1101.lean#L273) · [第 6 条 · 完整引文语境下的行使权利](条文补录17801.lean#L29) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L155) · [第 8 条 · 主体许可行为](条文补录901.lean#L220) · [第 9 条 · 村居委员会职责](条文补录701.lean#L105) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 11 条 · 义务](行为规范001.lean#L451) · [第 12 条 · 义务](行为规范001.lean#L455) · [第 13 条 · 分项义务](条文补录301.lean#L640) · [第 14 条 · 分项义务](条文补录301.lean#L661) · [第 15 条 · 分项禁止](条文补录301.lean#L679) · [第 16 条 · 分项义务](条文补录301.lean#L699) · [第 17 条 · 分项义务](条文补录301.lean#L718) · [第 18 条 · 分项义务](条文补录301.lean#L736) · [第 19 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 20 条 · 分项义务](条文补录301.lean#L755) · [第 21 条 · 分句条件义务](条文补录601.lean#L482) · [第 22 条 · 分句条件义务](条文补录601.lean#L495) · [第 23 条 · 分项义务](条文补录301.lean#L773) · [第 24 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L130) · [第 25 条 · 分项义务](条文补录301.lean#L793) · [第 26 条 · 分项禁止](条文补录301.lean#L815) · [第 27 条 · 分项义务](条文补录301.lean#L839) · [第 28 条 · 罚款区间](条文补录001.lean#L1170) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 30 条 · 罚款区间](条文补录001.lean#L1188) · [第 31 条 · 任一情形](条文补录001.lean#L1205) · [第 32 条 · 罚款区间](条文补录001.lean#L1223) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 35 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 37 条 · 分项义务](条文补录301.lean#L862) · [第 38 条 · 分项义务](条文补录301.lean#L884) · [第 39 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 40 条 · 罚款区间](条文补录001.lean#L1241) · [第 41 条 · 分项义务](条文补录301.lean#L903) · [第 42 条 · 层级履行核对](条文补录4701.lean#L223) · [第 43 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [第 44 条 · 同一记录可选事项核对](条文补录6701.lean#L219) · [第 45 条 · 工作日数余量](条文补录001.lean#L1259) · [第 46 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 47 条 · 条件义务](条文补录401.lean#L600) · [第 48 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 49 条 · 期限余量](数值规则.lean#L195) · [第 50 条 · 条件义务](条文补录401.lean#L613) · [第 51 条 · 义务](行为规范001.lean#L459) · [第 52 条 · 条件许可行为](条文补录901.lean#L233) · [第 53 条 · 分句条件义务](条文补录601.lean#L508) · [第 54 条 · 及时办理](条文补录1201.lean#L338) · [第 55 条 · 义务](行为规范001.lean#L463) · [第 56 条 · 会同办理](条文补录1201.lean#L351) · [第 57 条 · 任一情形](条文补录001.lean#L1276) · [第 58 条 · 何时开始施行](条文补录001.lean#L1295) |
| [合肥市城市绿化管理条例](原文/合肥市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L924) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 主体许可行为](条文补录901.lean#L246) · [第 6 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L470) · [第 9 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 10 条 · 会同办理](条文补录1201.lean#L364) · [第 11 条 · 阶段义务](条文补录501.lean#L171) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 13 条 · 比例下限](条文补录101.lean#L242) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 16 条 · 比例下限](条文补录101.lean#L261) · [第 17 条 · 比例下限](条文补录101.lean#L277) · [第 18 条 · 条件义务](条文补录401.lean#L626) · [第 19 条 · 条件禁令分支核对](条文补录3701.lean#L124) · [第 20 条 · 并列义务](条文补录401.lean#L639) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L377) · [第 22 条 · 条件下的义务与禁止](条文补录601.lean#L521) · [第 23 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 25 条 · 工作日数余量](条文补录001.lean#L1308) · [第 26 条 · 阶段义务](条文补录501.lean#L184) · [第 27 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 29 条 · 禁止](行为规范001.lean#L474) · [第 30 条 · 禁止](行为规范001.lean#L478) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 33 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 34 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [第 35 条 · 禁止行为](条文补录001.lean#L1321) · [第 36 条 · 义务](行为规范001.lean#L482) · [第 37 条 · 罚款区间](数值规则.lean#L210) · [第 38 条 · 履职行为行政处分核对](条文补录3401.lean#L110) · [39](合肥市城市绿化管理条例.lean#L11) · [第 40 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 41 条 · 义务](行为规范001.lean#L486) · [第 42 条 · 何时开始施行](条文补录14201.lean#L154) |
| [合肥市城市轨道交通条例](原文/合肥市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L940) · [第 3 条 · 并列原则核对](条文补录1401.lean#L208) · [第 4 条 · 义务](行为规范001.lean#L512) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 6 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 9 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 11 条 · 层级履行核对](条文补录4701.lean#L238) · [12](合肥市城市轨道交通条例.lean#L11) · [第 13 条 · 两项禁止](条文补录601.lean#L534) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 16 条 · 条件禁止](条文补录401.lean#L665) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 19 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [第 20 条 · 义务](行为规范001.lean#L516) · [第 21 条 · 义务](行为规范001.lean#L520) · [第 22 条 · 义务](行为规范001.lean#L524) · [第 23 条 · 禁止行为](条文补录001.lean#L1342) · [第 24 条 · 禁止行为](条文补录001.lean#L1360) · [第 25 条 · 义务](行为规范001.lean#L528) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 28 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 29 条 · 期限余量](数值规则.lean#L246) · [第 30 条 · 义务](行为规范001.lean#L532) · [第 31 条 · 分项义务](条文补录301.lean#L957) · [第 32 条 · 日数余量](条文补录001.lean#L1385) · [第 33 条 · 义务和权利分句分别核对](条文补录10301.lean#L76) · [第 34 条 · 立即办理](条文补录1201.lean#L416) · [35](合肥市城市轨道交通条例.lean#L54) · [第 36 条 · 分项禁止](条文补录301.lean#L979) · [第 37 条 · 义务](行为规范001.lean#L536) · [第 38 条 · 义务](行为规范001.lean#L540) · [第 39 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 40 条 · 阶段义务](条文补录501.lean#L197) · [第 41 条 · 条件义务](条文补录401.lean#L678) · [42](合肥市城市轨道交通条例.lean#L66) · [43](合肥市城市轨道交通条例.lean#L27) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 45 条 · 义务](行为规范001.lean#L544) · [第 46 条 · 义务](行为规范001.lean#L548) · [第 47 条 · 义务](行为规范001.lean#L552) · [第 48 条 · 并列义务](条文补录401.lean#L691) · [第 49 条 · 义务](行为规范001.lean#L556) · [第 50 条 · 并列两项任务](条文补录1101.lean#L286) · [第 51 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 52 条 · 义务](行为规范001.lean#L560) · [第 53 条 · 及时办理](条文补录1201.lean#L429) · [第 54 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 55 条 · 法律法规转致](条文补录1001.lean#L260) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 57 条 · 罚款区间](条文补录001.lean#L1398) · [第 58 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 59 条 · 首项明确行为的行使权利](条文补录18401.lean#L79) · [第 60 条 · 任一情形](条文补录001.lean#L1411) · [第 61 条 · 同版引条前件](条文补录10201.lean#L12) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 63 条 · 何时开始施行](条文补录14201.lean#L182) |
| [合肥市工会劳动法律监督条例](原文/合肥市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 5 条 · 原则适用核对](条文补录3801.lean#L82) · [第 6 条 · 义务](行为规范001.lean#L635) · [第 7 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 12 条 · 机构身份与职责记录](条文补录13401.lean#L64) · [第 13 条 · 全部条件](条文补录001.lean#L1538) · [14](合肥市工会劳动法律监督条例.lean#L11) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 18 条 · 期限余量](数值规则.lean#L299) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 21 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 22 条 · 何时开始施行](条文补录001.lean#L1555) |
| [合肥市市区义务教育阶段学校规划建设的规定](原文/合肥市市区义务教育阶段学校规划建设的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [2](合肥市市区义务教育阶段学校规划建设的规定.lean#L11) · [第 3 条 · 适应关系核对](条文补录2701.lean#L181) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 6 条 · 义务](行为规范001.lean#L23) · [第 7 条 · 清单义务适用](条文补录2001.lean#L223) · [第 8 条 · 规定要求核对](条文补录1401.lean#L273) · [第 9 条 · 规划方案核对](条文补录1401.lean#L286) · [第 10 条 · 制定编制主体](条文补录2201.lean#L77) · [第 11 条 · 两项禁止](条文补录601.lean#L625) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 13 条 · 义务](行为规范001.lean#L27) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 15 条 · 普遍禁止](条文补录701.lean#L157) · [第 16 条 · 直接负责事项](条文补录801.lean#L296) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 18 条 · 限期指令核对](条文补录2601.lean#L82) · [第 19 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 22 条 · 制定编制主体](条文补录2201.lean#L90) · [第 23 条 · 何时开始施行](条文补录14201.lean#L224) |
| [合肥市市政设施管理条例](原文/合肥市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 职责分工事项](条文补录801.lean#L326) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L46) · [第 5 条 · 鼓励事项](条文补录1501.lean#L208) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 7 条 · 明文义务的履行记录](条文补录19201.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L669) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 10 条 · 条件义务](条文补录401.lean#L821) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 12 条 · 阶段义务](条文补录501.lean#L301) · [第 13 条 · 并列原则核对](条文补录1401.lean#L312) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 17 条 · 逐项履行和适用性核对](条文补录7901.lean#L45) · [第 18 条 · 条件义务](条文补录401.lean#L834) · [第 19 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 22 条 · 并列义务](条文补录401.lean#L847) · [第 23 条 · 必经手续要求](条文补录3501.lean#L41) · [第 24 条 · 阶段禁止](条文补录501.lean#L314) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 26 条 · 分项义务](条文补录301.lean#L1153) · [第 27 条 · 按时办理](条文补录1201.lean#L520) · [第 28 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 29 条 · 禁止行为](条文补录001.lean#L1674) · [第 30 条 · 清单义务适用](条文补录2001.lean#L237) · [第 31 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 32 条 · 必经手续要求](条文补录3501.lean#L55) · [33](合肥市市政设施管理条例.lean#L11) · [第 34 条 · 条件义务](条文补录401.lean#L860) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 37 条 · 禁止行为](条文补录001.lean#L1696) · [38](合肥市市政设施管理条例.lean#L57) · [第 39 条 · 决定审批主体](条文补录2201.lean#L129) · [第 40 条 · 必经手续要求](条文补录3501.lean#L69) · [第 41 条 · 期限余量](数值规则.lean#L331) · [第 42 条 · 禁止行为](条文补录001.lean#L1716) · [第 43 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 47 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 48 条 · 司法机关追究分支](条文补录1001.lean#L416) · [49](合肥市市政设施管理条例.lean#L28) · [第 50 条 · 义务](行为规范001.lean#L673) · [第 51 条 · 处分对象及认定核对](条文补录13701.lean#L83) · [第 52 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [53](合肥市市政设施管理条例.lean#L72) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 55 条 · 何时开始施行](条文补录14201.lean#L252) |
| [合肥市市直机关公务员转任办法](原文/合肥市市直机关公务员转任办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [2](合肥市市直机关公务员转任办法.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14804.lean#L12) · [4](合肥市市直机关公务员转任办法.lean#L23) · [第 5 条 · 条件义务](条文补录401.lean#L873) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 8 条 · 列举情形之一](条文补录301.lean#L1174) · [第 9 条 · 列举情形之一](条文补录301.lean#L1192) · [10](合肥市市直机关公务员转任办法.lean#L34) · [第 11 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 12 条 · 任一情形](条文补录001.lean#L1735) · [第 13 条 · 组织实施主体](条文补录2201.lean#L142) · [第 14 条 · 制定文件](条文补录1601.lean#L376) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 16 条 · 前件合读与禁止行为](条文补录15301.lean#L299) · [第 17 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 18 条 · 条件义务](条文补录401.lean#L886) · [第 19 条 · 并列行动分别核对](条文补录6001.lean#L145) · [第 20 条 · 条件义务](条文补录401.lean#L899) · [第 21 条 · 同版引条前件](条文补录10201.lean#L30) · [第 22 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 23 条 · 义务](行为规范001.lean#L680) · [第 24 条 · 机构身份与职责记录](条文补录13401.lean#L82) · [第 25 条 · 何时开始施行](条文补录001.lean#L1750) |
| [合肥市拥军优属条例](原文/合肥市拥军优属条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6) | 36 | [1](合肥市拥军优属条例.lean#L11) · [第 2 条 · 依规办理核对](条文补录3801.lean#L96) · [第 3 条 · 义务](行为规范001.lean#L733) · [第 4 条 · 职责分工事项](条文补录801.lean#L371) · [第 5 条 · 义务](行为规范001.lean#L737) · [第 6 条 · 义务](行为规范001.lean#L741) · [7](合肥市拥军优属条例.lean#L22) · [8](合肥市拥军优属条例.lean#L34) · [第 9 条 · 两项禁止](条文补录601.lean#L716) · [第 10 条 · 义务](行为规范001.lean#L745) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [13](合肥市拥军优属条例.lean#L45) · [第 14 条 · 并列行为核对](条文补录2301.lean#L222) · [15](合肥市拥军优属条例.lean#L56) · [第 16 条 · 政策表述与方式](条文补录1901.lean#L223) · [第 17 条 · 义务](行为规范001.lean#L749) · [18](合肥市拥军优属条例.lean#L68) · [19](合肥市拥军优属条例.lean#L79) · [20](合肥市拥军优属条例.lean#L90) · [21](合肥市拥军优属条例.lean#L101) · [22](合肥市拥军优属条例.lean#L114) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L364) · [24](合肥市拥军优属条例.lean#L126) · [第 25 条 · 义务](行为规范001.lean#L753) · [第 26 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [27](合肥市拥军优属条例.lean#L138) · [第 28 条 · 鼓励事项](条文补录1501.lean#L236) · [第 29 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 30 条 · 事后履责分支核对](条文补录3701.lean#L194) · [第 31 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 32 条 · 限期指令核对](条文补录2601.lean#L96) · [第 33 条 · 限期指令核对](条文补录2601.lean#L110) · [34](合肥市拥军优属条例.lean#L149) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 36 条 · 何时开始施行](条文补录001.lean#L1903) |
| [合肥市控制义务教育阶段学生非正常辍学的规定](原文/合肥市控制义务教育阶段学生非正常辍学的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [2](合肥市控制义务教育阶段学生非正常辍学的规定.lean#L11) · [3](合肥市控制义务教育阶段学生非正常辍学的规定.lean#L26) · [第 4 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L34) · [第 6 条 · 义务](行为规范001.lean#L38) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [10](合肥市控制义务教育阶段学生非正常辍学的规定.lean#L46) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 12 条 · 及时办理](条文补录1201.lean#L559) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 15 条 · 对字限定与同案行为核对](条文补录8101.lean#L116) · [第 16 条 · 各级职责](条文补录701.lean#L209) · [第 17 条 · 追责前提及认定核对](条文补录13701.lean#L137) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 20 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 21 条 · 限期指令核对](条文补录2601.lean#L124) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 23 条 · 条件许可行为](条文补录901.lean#L272) · [第 24 条 · 何时开始施行](条文补录14201.lean#L266) |
| [合肥市文明行为促进条例](原文/合肥市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L1351) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L760) · [第 5 条 · 层级履行核对](条文补录4701.lean#L253) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 7 条 · 清单义务适用](条文补录2001.lean#L265) · [第 8 条 · 职责分工事项](条文补录801.lean#L386) · [第 9 条 · 结合情形核对](条文补录2701.lean#L246) · [第 10 条 · 清单义务适用](条文补录2001.lean#L279) · [第 11 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L266) · [第 12 条 · 清单义务适用](条文补录2001.lean#L293) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L172) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L283) · [第 15 条 · 逐项禁令核对](条文补录4301.lean#L188) · [第 16 条 · 清单义务适用](条文补录2001.lean#L307) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L204) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 19 条 · 清单义务适用](条文补录2001.lean#L321) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L220) · [第 21 条 · 清单义务适用](条文补录2001.lean#L335) · [22](合肥市文明行为促进条例.lean#L11) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 24 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 25 条 · 条件义务](条文补录401.lean#L951) · [第 26 条 · 两项政策用词核对](条文补录6401.lean#L86) · [第 27 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 32 条 · 法律法规转致](条文补录1001.lean#L455) · [第 33 条 · 罚款区间](条文补录001.lean#L1916) · [第 34 条 · 罚款区间](数值规则.lean#L358) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 36 条 · 履职行为处分核对](条文补录3401.lean#L124) · [第 37 条 · 何时开始施行](条文补录14201.lean#L280) |
| [合肥市智能网联汽车应用促进条例](原文/合肥市智能网联汽车应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和事项](条文补录301.lean#L1384) · [第 3 条 · 并列原则核对](条文补录1401.lean#L351) · [第 4 条 · 义务](行为规范001.lean#L782) · [第 5 条 · 义务](行为规范001.lean#L786) · [第 6 条 · 并列两项任务](条文补录1101.lean#L481) · [第 7 条 · 义务](行为规范001.lean#L790) · [第 8 条 · 条件义务](条文补录401.lean#L977) · [第 9 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [10](合肥市智能网联汽车应用促进条例.lean#L11) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L208) · [第 12 条 · 条件义务](条文补录401.lean#L990) · [第 13 条 · 条件义务](条文补录401.lean#L1003) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 15 条 · 及时办理](条文补录1201.lean#L598) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L729) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L132) · [第 18 条 · 立即办理](条文补录1201.lean#L611) · [第 19 条 · 周期办理](条文补录1201.lean#L624) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 22 条 · 统筹职责核对](条文补录2801.lean#L169) · [第 23 条 · 条件义务](条文补录401.lean#L1016) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 25 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 26 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 27 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 29 条 · 规定要求核对](条文补录1401.lean#L364) · [第 30 条 · 何时开始施行](条文补录001.lean#L1964) |
| [合肥市机动车和非道路移动机械排放污染防治条例](原文/合肥市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录301.lean#L1416) · [第 3 条 · 并列行为核对](条文补录2301.lean#L250) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 5 条 · 加强工作](条文补录1701.lean#L194) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 7 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L147) · [第 8 条 · 层级权限核对](条文补录4701.lean#L268) · [第 9 条 · 期限余量](数值规则.lean#L397) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L637) · [11](合肥市机动车和非道路移动机械排放污染防治条例.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 13 条 · 标准规范核对](条文补录1401.lean#L403) · [第 14 条 · 普遍禁止](条文补录701.lean#L287) · [第 15 条 · 义务](行为规范001.lean#L828) · [第 16 条 · 鼓励事项](条文补录1501.lean#L278) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 18 条 · 义务与禁止](条文补录601.lean#L742) · [第 19 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L164) · [20](合肥市机动车和非道路移动机械排放污染防治条例.lean#L56) · [第 21 条 · 分项义务](条文补录301.lean#L1432) · [第 22 条 · 义务](行为规范001.lean#L832) · [第 23 条 · 法律法规转致](条文补录1001.lean#L494) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 25 条 · 责令事项核对](条文补录2601.lean#L138) · [第 26 条 · 履职行为处分核对](条文补录3401.lean#L152) · [第 27 条 · 何时开始施行](条文补录14201.lean#L294) |
| [合肥市民兵预备役工作条例](原文/合肥市民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283621907602) | 32 | [1](合肥市民兵预备役工作条例.lean#L11) · [2](合肥市民兵预备役工作条例.lean#L22) · [3](合肥市民兵预备役工作条例.lean#L33) · [4](合肥市民兵预备役工作条例.lean#L45) · [第 5 条 · 义务](行为规范001.lean#L839) · [6](合肥市民兵预备役工作条例.lean#L57) · [7](合肥市民兵预备役工作条例.lean#L70) · [8](合肥市民兵预备役工作条例.lean#L81) · [9](合肥市民兵预备役工作条例.lean#L96) · [10](合肥市民兵预备役工作条例.lean#L277) · [11](合肥市民兵预备役工作条例.lean#L107) · [12](合肥市民兵预备役工作条例.lean#L118) · [13](合肥市民兵预备役工作条例.lean#L130) · [14](合肥市民兵预备役工作条例.lean#L141) · [第 15 条 · 条款指定单位与人员的关系](条文补录32901.lean#L9) · [第 16 条 · 同级机关与参照层级的匹配](条文补录32002.lean#L9) · [第 17 条 · 地方机关的辖区与机构类别](条文补录32003.lean#L9) · [第 18 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [19](合肥市民兵预备役工作条例.lean#L296) · [第 20 条 · 所引规范类别与依据范围](条文补录32001.lean#L9) · [21](合肥市民兵预备役工作条例.lean#L152) · [22](合肥市民兵预备役工作条例.lean#L164) · [23](合肥市民兵预备役工作条例.lean#L176) · [24](合肥市民兵预备役工作条例.lean#L187) · [25](合肥市民兵预备役工作条例.lean#L198) · [26](合肥市民兵预备役工作条例.lean#L209) · [27](合肥市民兵预备役工作条例.lean#L221) · [28](合肥市民兵预备役工作条例.lean#L234) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L507) · [30](合肥市民兵预备役工作条例.lean#L245) · [31](合肥市民兵预备役工作条例.lean#L256) · [第 32 条 · 何时开始施行](条文补录001.lean#L2019) |
| [合肥市水工程管理条例](原文/合肥市水工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d) | 33 | [1](合肥市水工程管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1455) · [第 3 条 · 直接负责事项](条文补录801.lean#L431) · [第 4 条 · 鼓励事项](条文补录1501.lean#L292) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 6 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 7 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 8 条 · 义务](行为规范001.lean#L846) · [第 9 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 10 条 · 条件义务](条文补录401.lean#L1042) · [11](合肥市水工程管理条例.lean#L28) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 13 条 · 条件义务](条文补录401.lean#L1055) · [14](合肥市水工程管理条例.lean#L52) · [15](合肥市水工程管理条例.lean#L69) · [16](合肥市水工程管理条例.lean#L86) · [第 17 条 · 制定文件](条文补录1601.lean#L467) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 19 条 · 义务](行为规范001.lean#L850) · [20](合肥市水工程管理条例.lean#L103) · [第 21 条 · 分句条件义务](条文补录601.lean#L768) · [22](合肥市水工程管理条例.lean#L119) · [第 23 条 · 可选行为记录](条文补录9901.lean#L12) · [第 24 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [第 25 条 · 罚款上限](条文补录101.lean#L350) · [第 26 条 · 罚款区间](数值规则.lean#L412) · [第 27 条 · 罚款区间](条文补录001.lean#L2032) · [28](合肥市水工程管理条例.lean#L156) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 30 条 · 条件许可行为](条文补录901.lean#L285) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 32 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 33 条 · 何时开始施行](条文补录001.lean#L2046) |
| [合肥市水环境保护条例](原文/合肥市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L1471) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L260) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 8 条 · 罚款区间](数值规则.lean#L427) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 10 条 · 组织活动](条文补录1701.lean#L207) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 13 条 · 阶段义务](条文补录501.lean#L353) · [第 14 条 · 可选办理方式](条文补录3101.lean#L152) · [第 15 条 · 追责前提及认定核对](条文补录13701.lean#L173) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 18 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 19 条 · 并列两项任务](条文补录1101.lean#L494) · [第 20 条 · 义务](行为规范001.lean#L857) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 22 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 23 条 · 条件禁止](条文补录401.lean#L1068) · [第 24 条 · 条件义务](条文补录401.lean#L1081) · [第 25 条 · 义务](行为规范001.lean#L861) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 27 条 · 周期办理](条文补录1201.lean#L650) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 29 条 · 日数余量](条文补录001.lean#L2059) · [第 30 条 · 阶段义务](条文补录501.lean#L366) · [第 31 条 · 义务和义务分句分别核对](条文补录10301.lean#L108) · [第 32 条 · 同句分段核对义务与禁止](条文补录13001.lean#L48) · [第 33 条 · 任一情形](条文补录001.lean#L2074) · [第 34 条 · 罚款区间](条文补录001.lean#L2092) · [第 35 条 · 条件义务](条文补录401.lean#L1094) · [第 36 条 · 条件义务](条文补录401.lean#L1107) · [第 37 条 · 罚款区间](条文补录001.lean#L2112) · [第 38 条 · 明示途径核对](条文补录2701.lean#L298) · [第 39 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [40](合肥市水环境保护条例.lean#L11) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 42 条 · 会同办理](条文补录1201.lean#L663) · [第 43 条 · 义务](行为规范001.lean#L865) · [第 44 条 · 编制文件](条文补录1601.lean#L506) · [第 45 条 · 并列两项任务](条文补录1101.lean#L507) · [第 46 条 · 并列两项任务](条文补录1101.lean#L520) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 48 条 · 组织活动](条文补录1701.lean#L220) · [第 49 条 · 通知告知要求](条文补录2401.lean#L115) · [第 50 条 · 何时开始施行](条文补录14201.lean#L308) |
| [合肥市消防条例](原文/合肥市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1547) · [第 3 条 · 职责分工事项](条文补录801.lean#L476) · [第 4 条 · 职责分工事项](条文补录801.lean#L491) · [第 5 条 · 职责主体与前置条件](条文补录19601.lean#L29) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 8 条 · 首项核对列明工作](条文补录17501.lean#L75) · [第 9 条 · 首项核对列明工作](条文补录17501.lean#L96) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [12](合肥市消防条例.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L1224) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 15 条 · 按引导语核对前两项义务](条文补录16301.lean#L385) · [第 16 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L906) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 19 条 · 分句条件义务](条文补录601.lean#L807) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 21 条 · 并列义务](条文补录401.lean#L1237) · [第 22 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L820) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 25 条 · 办理管理主体](条文补录2201.lean#L207) · [第 26 条 · 提前量](条文补录101.lean#L361) · [第 27 条 · 义务](行为规范001.lean#L910) · [第 28 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 30 条 · 数量下限](条文补录101.lean#L372) · [第 31 条 · 阶段禁止](条文补录501.lean#L392) · [32](合肥市消防条例.lean#L31) · [第 33 条 · 阶段义务](条文补录501.lean#L405) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 35 条 · 分句条件义务](条文补录601.lean#L833) · [第 36 条 · 条件义务](条文补录401.lean#L1250) · [第 37 条 · 鼓励事项](条文补录1501.lean#L306) · [第 38 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 39 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 40 条 · 主体许可行为](条文补录901.lean#L311) · [第 41 条 · 规定要求核对](条文补录1401.lean#L429) · [第 42 条 · 适应关系核对](条文补录2701.lean#L337) · [第 43 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 44 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L689) · [第 46 条 · 标准规范核对](条文补录1401.lean#L442) · [第 47 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 48 条 · 立即办理](条文补录1201.lean#L702) · [第 49 条 · 履行时间限定核对](条文补录6201.lean#L74) · [第 50 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 51 条 · 义务](行为规范001.lean#L914) · [第 52 条 · 法律法规转致](条文补录1001.lean#L572) · [第 53 条 · 限期指令核对](条文补录2601.lean#L152) · [第 54 条 · 罚款区间](数值规则.lean#L469) · [第 55 条 · 罚款上限](条文补录101.lean#L383) · [第 56 条 · 罚款上限](条文补录101.lean#L394) · [第 57 条 · 何时开始施行](条文补录001.lean#L2211) |
| [合肥市燃放烟花爆竹管理规定](原文/合肥市燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae2344198) | 20 | [1](合肥市燃放烟花爆竹管理规定.lean#L11) · [2](合肥市燃放烟花爆竹管理规定.lean#L22) · [第 3 条 · 义务](行为规范001.lean#L921) · [第 4 条 · 职责分工事项](条文补录801.lean#L506) · [5](合肥市燃放烟花爆竹管理规定.lean#L33) · [6](合肥市燃放烟花爆竹管理规定.lean#L46) · [7](合肥市燃放烟花爆竹管理规定.lean#L59) · [8](合肥市燃放烟花爆竹管理规定.lean#L71) · [9](合肥市燃放烟花爆竹管理规定.lean#L94) · [10](合肥市燃放烟花爆竹管理规定.lean#L105) · [11](合肥市燃放烟花爆竹管理规定.lean#L117) · [第 12 条 · 分项义务](条文补录301.lean#L1563) · [第 13 条 · 工作日数余量](条文补录001.lean#L2224) · [14](合肥市燃放烟花爆竹管理规定.lean#L128) · [第 15 条 · 罚款区间](数值规则.lean#L482) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 17 条 · 罚款区间](条文补录001.lean#L2238) · [18](合肥市燃放烟花爆竹管理规定.lean#L139) · [第 19 条 · 法律法规转致](条文补录1001.lean#L598) · [20](合肥市燃放烟花爆竹管理规定.lean#L153) |
| [合肥市燃气管理条例](原文/合肥市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L455) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L313) · [第 5 条 · 职责分工事项](条文补录801.lean#L521) · [6](合肥市燃气管理条例.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L533) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 9 条 · 并列行为核对](条文补录2301.lean#L278) · [第 10 条 · 阶段义务](条文补录501.lean#L418) · [第 11 条 · 条件义务](条文补录401.lean#L1263) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 13 条 · 分句条件禁止](条文补录601.lean#L846) · [第 14 条 · 许可条件与方式](条文补录2101.lean#L207) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 16 条 · 义务](行为规范001.lean#L928) · [第 17 条 · 条件义务](条文补录401.lean#L1276) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 19 条 · 提前量](条文补录101.lean#L405) · [第 20 条 · 数量下限](条文补录101.lean#L422) · [第 21 条 · 任一情形](条文补录001.lean#L2251) · [第 22 条 · 鼓励事项](条文补录1501.lean#L320) · [第 23 条 · 逐项履行和适用性核对](条文补录7901.lean#L61) · [第 24 条 · 条件义务](条文补录401.lean#L1289) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L532) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L859) · [第 27 条 · 义务](行为规范001.lean#L932) · [第 28 条 · 在字限定与同案行为核对](条文补录8101.lean#L131) · [第 29 条 · 规定要求核对](条文补录1401.lean#L468) · [第 30 条 · 义务](行为规范001.lean#L936) · [第 31 条 · 义务](行为规范001.lean#L940) · [第 32 条 · 首项核对明列禁止](条文补录17501.lean#L117) · [第 33 条 · 组织实施主体](条文补录2201.lean#L220) · [第 34 条 · 并列义务](条文补录401.lean#L1302) · [第 35 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 36 条 · 义务](行为规范001.lean#L944) · [第 37 条 · 鼓励事项](条文补录1501.lean#L334) · [第 38 条 · 法律法规转致](条文补录1001.lean#L611) · [第 39 条 · 罚款区间](数值规则.lean#L495) · [第 40 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [第 41 条 · 罚款区间](条文补录001.lean#L2268) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 43 条 · 何时开始施行](条文补录14201.lean#L350) |
| [合肥市献血条例](原文/合肥市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c) | 32 | [1](合肥市献血条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1582) · [第 3 条 · 可选决策程序](条文补录3101.lean#L166) · [第 4 条 · 逐年办理](条文补录1201.lean#L715) · [5](合肥市献血条例.lean#L22) · [第 6 条 · 义务](行为规范001.lean#L951) · [第 7 条 · 须事先取得批准](条文补录1301.lean#L533) · [第 8 条 · 义务](行为规范001.lean#L955) · [9](合肥市献血条例.lean#L45) · [10](合肥市献血条例.lean#L56) · [11](合肥市献血条例.lean#L74) · [12](合肥市献血条例.lean#L86) · [第 13 条 · 并列方式核对](条文补录2301.lean#L292) · [14](合肥市献血条例.lean#L98) · [第 15 条 · 条件许可行为](条文补录901.lean#L324) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 17 条 · 禁止行为](条文补录001.lean#L2281) · [第 18 条 · 并列两项任务](条文补录1101.lean#L546) · [第 19 条 · 鼓励事项](条文补录1501.lean#L348) · [第 20 条 · 层级履行核对](条文补录4701.lean#L298) · [第 21 条 · 可选办理方式](条文补录3101.lean#L180) · [第 22 条 · 并列两项任务](条文补录1101.lean#L559) · [第 23 条 · 周期办理](条文补录1201.lean#L728) · [第 24 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 25 条 · 可选行为逐份记录核对](条文补录9101.lean#L156) · [第 26 条 · 法律法规转致](条文补录1001.lean#L637) · [第 27 条 · 责令事项核对](条文补录2601.lean#L166) · [28](合肥市献血条例.lean#L109) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L650) · [31](合肥市献血条例.lean#L130) · [第 32 条 · 何时开始施行](条文补录14401.lean#L28) |
| [合肥市社会治安综合治理条例](原文/合肥市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3) | 24 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 3 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 5 条 · 首项核对列明范围](条文补录17501.lean#L138) · [6](合肥市社会治安综合治理条例.lean#L11) · [7](合肥市社会治安综合治理条例.lean#L29) · [第 8 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L250) · [第 9 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L267) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 13 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 19 条 · 行政区域与归属范围](条文补录31601.lean#L26) · [第 20 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L181) · [第 21 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 22 条 · 义务](行为规范001.lean#L45) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 24 条 · 何时开始施行](条文补录14401.lean#L42) |
| [合肥市科学技术普及条例](原文/合肥市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L190) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L339) · [第 6 条 · 分项义务](条文补录301.lean#L1614) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 9 条 · 义务](行为规范001.lean#L1023) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 11 条 · 鼓励事项](条文补录1501.lean#L362) · [第 12 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [15](合肥市科学技术普及条例.lean#L11) · [第 16 条 · 并列三项任务](条文补录1101.lean#L754) · [第 17 条 · 会同办理](条文补录1201.lean#L754) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 19 条 · 鼓励事项](条文补录1501.lean#L376) · [第 20 条 · 加强工作](条文补录1701.lean#L298) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 22 条 · 推动职责核对](条文补录2801.lean#L208) · [第 23 条 · 并列行为核对](条文补录2301.lean#L348) · [第 24 条 · 并列四项任务](条文补录1101.lean#L767) · [第 25 条 · 并列两项任务](条文补录1101.lean#L780) · [第 26 条 · 义务](行为规范001.lean#L1027) · [第 27 条 · 并列四项任务](条文补录1101.lean#L793) · [第 28 条 · 义务](行为规范001.lean#L1031) · [第 29 条 · 何时开始施行](条文补录001.lean#L2509) |
| [合肥市科技创新条例](原文/合肥市科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和事项](条文补录301.lean#L1640) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [4](合肥市科技创新条例.lean#L11) · [第 5 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 6 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 8 条 · 直接负责事项](条文补录801.lean#L581) · [9](合肥市科技创新条例.lean#L31) · [第 10 条 · 义务](行为规范001.lean#L52) · [第 11 条 · 义务](行为规范001.lean#L56) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 13 条 · 支持职责核对](条文补录2801.lean#L221) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 15 条 · 条件义务](条文补录401.lean#L1341) · [第 16 条 · 义务](行为规范001.lean#L60) · [第 17 条 · 并列两项任务](条文补录1101.lean#L806) · [第 18 条 · 并列两项任务](条文补录1101.lean#L819) · [第 19 条 · 并列三项任务](条文补录1101.lean#L832) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 21 条 · 支持职责核对](条文补录2801.lean#L234) · [第 22 条 · 层级履行核对](条文补录4701.lean#L328) · [第 23 条 · 层级履行核对](条文补录4701.lean#L343) · [第 24 条 · 并列两项任务](条文补录1101.lean#L845) · [第 25 条 · 并列两项任务](条文补录1101.lean#L858) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 27 条 · 义务](行为规范001.lean#L64) · [第 28 条 · 并列两项任务](条文补录1101.lean#L871) · [第 29 条 · 义务](行为规范001.lean#L68) · [第 30 条 · 鼓励事项](条文补录1501.lean#L390) · [第 31 条 · 并列两项任务](条文补录1101.lean#L884) · [第 32 条 · 鼓励事项](条文补录1501.lean#L404) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 35 条 · 加强工作](条文补录1701.lean#L311) · [第 36 条 · 并列两项任务](条文补录1101.lean#L897) · [第 37 条 · 引导职责核对](条文补录2801.lean#L247) · [第 38 条 · 支持事项](条文补录1501.lean#L418) · [第 39 条 · 并列两项任务](条文补录1101.lean#L910) · [第 40 条 · 并列四项任务](条文补录1101.lean#L923) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L714) · [第 42 条 · 推进职责核对](条文补录2801.lean#L260) · [第 43 条 · 层级履行核对](条文补录4701.lean#L358) · [第 44 条 · 支持事项](条文补录1501.lean#L432) · [第 45 条 · 并列四项任务](条文补录1101.lean#L936) · [第 46 条 · 义务](行为规范001.lean#L72) · [第 47 条 · 加强工作](条文补录1701.lean#L324) · [48](合肥市科技创新条例.lean#L46) · [第 49 条 · 何时开始施行](条文补录14401.lean#L59) |
| [合肥市防震减灾条例](原文/合肥市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12) | 41 | [1](合肥市防震减灾条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1780) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L71) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 5 条 · 条件义务](条文补录401.lean#L1445) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L779) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [9](合肥市防震减灾条例.lean#L24) · [第 10 条 · 条件义务](条文补录401.lean#L1458) · [第 11 条 · 义务](行为规范001.lean#L1091) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L365) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1002) · [第 14 条 · 会同办理](条文补录1201.lean#L806) · [第 15 条 · 前件合读与禁止行为](条文补录15301.lean#L677) · [第 16 条 · 及时办理](条文补录1201.lean#L819) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L338) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 19 条 · 义务和义务分句分别核对](条文补录10301.lean#L140) · [第 20 条 · 义务](行为规范001.lean#L1095) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 22 条 · 条件义务](条文补录401.lean#L1471) · [第 23 条 · 并列行为核对](条文补录2301.lean#L376) · [第 24 条 · 组织活动](条文补录1701.lean#L337) · [第 25 条 · 层级履行核对](条文补录4701.lean#L373) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 27 条 · 并列分句核对义务与义务](条文补录16501.lean#L30) · [第 28 条 · 并列义务](条文补录401.lean#L1484) · [第 29 条 · 阶段义务](条文补录501.lean#L522) · [第 30 条 · 逐年办理](条文补录1201.lean#L832) · [第 31 条 · 并列两项任务](条文补录1101.lean#L988) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L792) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 35 条 · 条件义务](条文补录401.lean#L1497) · [36](合肥市防震减灾条例.lean#L34) · [37](合肥市防震减灾条例.lean#L52) · [第 38 条 · 加强工作](条文补录1701.lean#L350) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 40 条 · 任一情形](条文补录001.lean#L2658) · [第 41 条 · 何时开始施行](条文补录001.lean#L2681) |
| [合肥市三河历史文化名镇保护条例](原文/合肥市三河历史文化名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L90) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [第 7 条 · 并列义务](条文补录401.lean#L15) · [第 8 条 · 义务](行为规范001.lean#L94) · [第 9 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L28) · [第 11 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 14 条 · 规划方案核对](条文补录1401.lean#L26) · [第 15 条 · 标准规范核对](条文补录1401.lean#L39) · [第 16 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 19 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L98) · [第 21 条 · 明示途径核对](条文补录2701.lean#L12) · [第 22 条 · 及时办理](条文补录1201.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L102) · [第 24 条 · 条件下的两项禁止](条文补录601.lean#L14) · [第 25 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L14) · [第 27 条 · 罚款区间](数值规则.lean#L11) · [第 28 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 30 条 · 罚款区间](条文补录001.lean#L27) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 32 条 · 何时开始施行](条文补录001.lean#L40) |
| [合肥市优化营商环境条例](原文/合肥市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L120) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 5 条 · 层级履行核对](条文补录4701.lean#L73) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L38) · [第 8 条 · 条件义务](条文补录401.lean#L80) · [第 9 条 · 期限余量](数值规则.lean#L52) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 12 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 13 条 · 社会公开](条文补录1201.lean#L117) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 15 条 · 并列两项任务](条文补录1101.lean#L52) · [第 16 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 18 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 19 条 · 编制文件](条文补录1601.lean#L51) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 21 条 · 义务](行为规范001.lean#L135) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L139) · [第 24 条 · 义务](行为规范001.lean#L143) · [第 25 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 26 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 27 条 · 并列两项任务](条文补录1101.lean#L65) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 29 条 · 并列三项任务](条文补录1101.lean#L78) · [第 30 条 · 明示途径核对](条文补录2701.lean#L25) · [第 31 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 32 条 · 并列三项任务](条文补录1101.lean#L91) · [第 33 条 · 并列两项任务](条文补录1101.lean#L104) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 35 条 · 义务](行为规范001.lean#L147) · [第 36 条 · 加强工作](条文补录1701.lean#L51) · [第 37 条 · 层级履行核对](条文补录4701.lean#L88) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 40 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 41 条 · 条件义务](条文补录401.lean#L93) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 43 条 · 并列两项任务](条文补录1101.lean#L117) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 45 条 · 条件义务](条文补录401.lean#L106) · [第 46 条 · 条件义务](条文补录401.lean#L119) · [第 47 条 · 层级履行核对](条文补录4701.lean#L103) · [第 48 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 49 条 · 层级履行核对](条文补录4701.lean#L118) · [第 50 条 · 正向行为及其限定核对](条文补录14805.lean#L12) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 52 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 53 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 54 条 · 义务](行为规范001.lean#L151) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 57 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 58 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 59 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 60 条 · 何时开始施行](条文补录001.lean#L181) |
| [合肥市住宅小区物业管理条例](原文/合肥市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L136) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 清单义务适用](条文补录2001.lean#L27) · [第 7 条 · 清单义务适用](条文补录2001.lean#L41) · [第 8 条 · 比例下限](条文补录101.lean#L66) · [第 9 条 · 日数余量](条文补录001.lean#L194) · [第 10 条 · 公示公开要求](条文补录2401.lean#L50) · [第 11 条 · 分句条件义务](条文补录601.lean#L105) · [第 12 条 · 数量下限](条文补录101.lean#L80) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 15 条 · 分项禁止](条文补录301.lean#L152) · [第 16 条 · 并列义务](条文补录401.lean#L132) · [第 17 条 · 条件义务](条文补录401.lean#L145) · [第 18 条 · 义务](行为规范001.lean#L158) · [第 19 条 · 数量上限](条文补录101.lean#L93) · [第 20 条 · 公示公开要求](条文补录2401.lean#L63) · [第 21 条 · 日数余量](条文补录001.lean#L210) · [第 22 条 · 分句条件义务](条文补录601.lean#L118) · [第 23 条 · 日数余量](条文补录001.lean#L224) · [第 24 条 · 条件禁止](条文补录401.lean#L158) · [第 25 条 · 义务](行为规范001.lean#L162) · [第 26 条 · 分项禁止](条文补录301.lean#L174) · [第 27 条 · 条件义务](条文补录401.lean#L171) · [第 28 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 29 条 · 公示公开要求](条文补录2401.lean#L76) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 31 条 · 条件许可行为](条文补录901.lean#L90) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 明确事项核对](条文补录3001.lean#L12) · [第 34 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 35 条 · 条件义务](条文补录401.lean#L184) · [第 36 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 38 条 · 分句条件义务](条文补录601.lean#L131) · [第 39 条 · 条件义务](条文补录401.lean#L197) · [第 40 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 43 条 · 义务](行为规范001.lean#L166) · [第 44 条 · 分项禁止](条文补录301.lean#L200) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 46 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 47 条 · 法律法规转致](条文补录1001.lean#L13) · [第 48 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 49 条 · 罚款区间](数值规则.lean#L67) · [第 50 条 · 罚款区间](条文补录001.lean#L239) · [第 51 条 · 何时开始施行](条文补录14201.lean#L28) |
| [合肥市促进民营经济发展条例](原文/合肥市促进民营经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 清单义务适用](条文补录2001.lean#L55) · [第 5 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 7 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 8 条 · 明示途径核对](条文补录2701.lean#L38) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 11 条 · 分句条件义务](条文补录601.lean#L144) · [第 12 条 · 任一情形](条文补录001.lean#L255) · [第 13 条 · 任一情形](条文补录001.lean#L273) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 15 条 · 列举情形之一](条文补录301.lean#L228) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 19 条 · 分句条件义务](条文补录601.lean#L157) · [第 20 条 · 列举情形之一](条文补录301.lean#L249) · [第 21 条 · 任一情形](条文补录001.lean#L294) · [第 22 条 · 分句条件义务](条文补录601.lean#L170) · [第 23 条 · 分句条件义务](条文补录601.lean#L183) · [第 24 条 · 阶段禁止](条文补录501.lean#L41) · [第 25 条 · 及时办理](条文补录1201.lean#L182) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 28 条 · 分句条件义务](条文补录601.lean#L196) · [第 29 条 · 鼓励事项](条文补录1501.lean#L26) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 33 条 · 分句条件义务](条文补录601.lean#L209) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 35 条 · 阶段义务](条文补录501.lean#L54) · [第 36 条 · 加强工作](条文补录1701.lean#L77) · [第 37 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 39 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 40 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 42 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 44 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 45 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 46 条 · 何时开始施行](条文补录14201.lean#L42) |
| [合肥市公园条例](原文/合肥市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L207) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 组织活动](条文补录1701.lean#L103) · [第 7 条 · 鼓励事项](条文补录1501.lean#L96) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 10 条 · 分项义务](条文补录301.lean#L363) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 14 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 15 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 16 条 · 条件义务](条文补录401.lean#L236) · [第 17 条 · 禁止行为](条文补录001.lean#L437) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 20 条 · 义务](行为规范001.lean#L211) · [第 21 条 · 两项禁止](条文补录601.lean#L235) · [第 22 条 · 禁止](行为规范001.lean#L215) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 24 条 · 义务](行为规范001.lean#L219) · [第 25 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 26 条 · 义务](行为规范001.lean#L223) · [第 27 条 · 义务](行为规范001.lean#L227) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 30 条 · 禁止行为](条文补录001.lean#L458) · [第 31 条 · 条件义务](条文补录401.lean#L249) · [第 32 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 33 条 · 法律法规转致](条文补录1001.lean#L117) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 35 条 · 何时开始施行](条文补录001.lean#L483) |
| [合肥市制止餐饮浪费行为条例](原文/合肥市制止餐饮浪费行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L432) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 并列义务](条文补录401.lean#L288) · [第 6 条 · 义务](行为规范001.lean#L245) · [第 7 条 · 加强工作](条文补录1701.lean#L116) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 9 条 · 义务](行为规范001.lean#L249) · [第 10 条 · 主体权利行使](条文补录901.lean#L155) · [第 11 条 · 义务](行为规范001.lean#L253) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L257) · [第 14 条 · 义务](行为规范001.lean#L261) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 16 条 · 义务](行为规范001.lean#L265) · [第 17 条 · 两项禁止](条文补录601.lean#L274) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 21 条 · 规定要求核对](条文补录1401.lean#L78) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 24 条 · 法律法规转致](条文补录1001.lean#L143) · [第 25 条 · 责令事项核对](条文补录2601.lean#L12) · [第 26 条 · 罚款区间](数值规则.lean#L113) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 28 条 · 何时开始施行](条文补录14201.lean#L84) |
| [合肥市古树名木保护条例](原文/合肥市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L291) · [第 8 条 · 组织开展活动](条文补录1701.lean#L142) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 10 条 · 分句条件义务](条文补录601.lean#L326) · [第 11 条 · 并列义务](条文补录401.lean#L327) · [第 12 条 · 制定文件](条文补录1601.lean#L194) · [第 13 条 · 支持事项](条文补录1501.lean#L110) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 16 条 · 条件义务](条文补录401.lean#L353) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 18 条 · 并列两项任务](条文补录1101.lean#L156) · [第 19 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 20 条 · 并列两项任务](条文补录1101.lean#L169) · [第 21 条 · 法律法规转致](条文补录1001.lean#L156) · [第 22 条 · 何时开始施行](条文补录001.lean#L728) |
| [合肥市噪声污染防治条例](原文/合肥市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L464) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 5 条 · 层级履行核对](条文补录4701.lean#L133) · [第 6 条 · 办理程度核对](条文补录2501.lean#L65) · [第 7 条 · 层级履行核对](条文补录4701.lean#L148) · [第 8 条 · 提前量](条文补录101.lean#L181) · [第 9 条 · 并列义务](条文补录401.lean#L366) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 13 条 · 明示途径核对](条文补录2701.lean#L51) · [第 14 条 · 规定要求核对](条文补录1401.lean#L117) · [第 15 条 · 义务](行为规范001.lean#L298) · [第 16 条 · 义务](行为规范001.lean#L302) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 18 条 · 义务](行为规范001.lean#L306) · [第 19 条 · 提前量](条文补录101.lean#L192) · [第 20 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 22 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 23 条 · 明示途径核对](条文补录2701.lean#L64) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 26 条 · 条件下的义务与禁止](条文补录601.lean#L339) · [第 27 条 · 事后履责分支核对](条文补录3701.lean#L82) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 30 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 32 条 · 分句条件义务](条文补录601.lean#L365) · [第 33 条 · 会同办理](条文补录1201.lean#L221) · [第 34 条 · 会同办理](条文补录1201.lean#L234) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 36 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 38 条 · 条件义务](条文补录401.lean#L379) · [第 39 条 · 义务](行为规范001.lean#L310) · [第 40 条 · 配合职责核对](条文补录2801.lean#L65) · [第 41 条 · 规定要求核对](条文补录1401.lean#L130) · [第 42 条 · 并列公开核对](条文补录2301.lean#L40) · [第 43 条 · 义务](行为规范001.lean#L314) · [第 44 条 · 办理程度核对](条文补录2501.lean#L78) · [第 45 条 · 义务](行为规范001.lean#L318) · [第 46 条 · 法律法规转致](条文补录1001.lean#L169) · [第 47 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 48 条 · 任一情形](条文补录001.lean#L741) · [第 49 条 · 任一情形](条文补录001.lean#L756) · [第 50 条 · 责令事项核对](条文补录2601.lean#L26) · [第 51 条 · 责令事项核对](条文补录2601.lean#L40) · [第 52 条 · 任一情形](条文补录001.lean#L772) · [第 53 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 54 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 55 条 · 何时开始施行](条文补录14201.lean#L112) |
| [合肥市地下综合管廊条例](原文/合肥市地下综合管廊条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L497) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 4 条 · 并列行为核对](条文补录2301.lean#L96) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L348) · [第 7 条 · 义务](行为规范001.lean#L352) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 9 条 · 义务](行为规范001.lean#L356) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 12 条 · 事项发生阶段核对](条文补录7001.lean#L56) · [第 13 条 · 明示途径核对](条文补录2701.lean#L90) · [第 14 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 16 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 17 条 · 条件许可行为](条文补录901.lean#L181) · [第 18 条 · 清单义务适用](条文补录2001.lean#L125) · [第 19 条 · 清单义务适用](条文补录2001.lean#L139) · [第 20 条 · 并列依据核对](条文补录2301.lean#L110) · [第 21 条 · 义务](行为规范001.lean#L360) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 23 条 · 禁止行为](条文补录001.lean#L910) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 25 条 · 义务](行为规范001.lean#L364) · [第 26 条 · 义务](行为规范001.lean#L368) · [第 27 条 · 罚款区间](数值规则.lean#L152) · [第 28 条 · 罚款区间](条文补录001.lean#L929) · [第 29 条 · 罚款区间](条文补录001.lean#L943) · [第 30 条 · 罚款区间](条文补录001.lean#L957) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 32 条 · 法律法规转致](条文补录1001.lean#L195) · [第 33 条 · 义务](行为规范001.lean#L372) · [第 34 条 · 何时开始施行](条文补录27401.lean#L14) |
| [合肥市城乡网格化服务管理条例](原文/合肥市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L514) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 9 条 · 并列原则核对](条文补录1401.lean#L156) · [第 10 条 · 会同办理](条文补录1201.lean#L273) · [第 11 条 · 制定编制主体](条文补录2201.lean#L25) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 14 条 · 禁止行为](条文补录001.lean#L971) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 16 条 · 义务](行为规范001.lean#L379) · [第 17 条 · 义务](行为规范001.lean#L383) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 19 条 · 办理程度核对](条文补录2501.lean#L104) · [第 20 条 · 义务](行为规范001.lean#L387) · [第 21 条 · 义务](行为规范001.lean#L391) · [第 22 条 · 何时开始施行](条文补录001.lean#L989) |
| [合肥市城市供水条例](原文/合肥市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L548) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 8 条 · 层级履行核对](条文补录4701.lean#L163) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 10 条 · 并列两项任务](条文补录1101.lean#L208) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 13 条 · 鼓励事项](条文补录1501.lean#L124) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 明确事项核对](条文补录3001.lean#L25) · [第 16 条 · 标准规范核对](条文补录1401.lean#L195) · [第 17 条 · 分句条件义务](条文补录601.lean#L456) · [第 18 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 19 条 · 政策表述与资格](条文补录1901.lean#L125) · [第 20 条 · 会同办理](条文补录1201.lean#L299) · [第 21 条 · 义务](行为规范001.lean#L409) · [第 22 条 · 义务](行为规范001.lean#L413) · [第 23 条 · 义务](行为规范001.lean#L417) · [第 24 条 · 分句条件义务](条文补录601.lean#L469) · [第 25 条 · 周期办理](条文补录1201.lean#L312) · [第 26 条 · 条件义务](条文补录401.lean#L587) · [第 27 条 · 义务](行为规范001.lean#L421) · [第 28 条 · 义务](行为规范001.lean#L425) · [第 29 条 · 工作日数余量](条文补录001.lean#L1079) · [第 30 条 · 禁止](行为规范001.lean#L429) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 32 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 35 条 · 期限余量](数值规则.lean#L180) · [第 36 条 · 普遍禁止](条文补录701.lean#L66) · [第 37 条 · 并列五项任务](条文补录1101.lean#L221) · [第 38 条 · 鼓励事项](条文补录1501.lean#L138) · [第 39 条 · 分项禁止](条文补录301.lean#L565) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 41 条 · 办理管理主体](条文补录2201.lean#L64) · [第 42 条 · 协助职责核对](条文补录2801.lean#L78) · [第 43 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 45 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 46 条 · 禁止行为](条文补录001.lean#L1094) · [第 47 条 · 阶段义务](条文补录501.lean#L145) · [第 48 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 49 条 · 办理程度核对](条文补录2501.lean#L117) · [第 50 条 · 义务](行为规范001.lean#L433) · [第 51 条 · 法律法规转致](条文补录1001.lean#L208) · [第 52 条 · 责令事项核对](条文补录2601.lean#L54) · [第 53 条 · 罚款区间](条文补录001.lean#L1113) · [第 54 条 · 罚款区间](条文补录001.lean#L1126) · [第 55 条 · 罚款区间](条文补录001.lean#L1139) · [第 56 条 · 任一情形](条文补录001.lean#L1152) · [第 57 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 58 条 · 何时开始施行](条文补录14201.lean#L140) |
| [合肥市城市节约用水管理条例](原文/合肥市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 职责分工事项](条文补录801.lean#L221) · [第 4 条 · 并重原则与两端核对](条文补录7701.lean#L26) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 6 条 · 义务](行为规范001.lean#L493) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L497) · [第 12 条 · 制定文件](条文补录1601.lean#L311) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 14 条 · 义务](行为规范001.lean#L501) · [第 15 条 · 禁止](行为规范001.lean#L505) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 17 条 · 提前量](条文补录101.lean#L290) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 19 条 · 条件禁止](条文补录401.lean#L652) · [第 20 条 · 周期办理](条文补录1201.lean#L390) · [第 21 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 22 条 · 法律法规转致](条文补录1001.lean#L234) · [第 23 条 · 罚款区间](数值规则.lean#L230) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 25 条 · 何时开始施行](条文补录14201.lean#L168) |
| [合肥市城市集中供热管理条例](原文/合肥市城市集中供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L1006) · [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 5 条 · 职责分工事项](条文补录801.lean#L236) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 8 条 · 会同职责核对](条文补录2801.lean#L143) · [第 9 条 · 并列行为核对](条文补录2301.lean#L124) · [第 10 条 · 规划方案核对](条文补录1401.lean#L234) · [第 11 条 · 条件禁止](条文补录401.lean#L704) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 13 条 · 条件义务](条文补录401.lean#L717) · [第 14 条 · 阶段义务](条文补录501.lean#L210) · [第 15 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 16 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 17 条 · 鼓励事项](条文补录1501.lean#L180) · [第 18 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 20 条 · 分项义务](条文补录301.lean#L1023) · [第 21 条 · 分项义务](条文补录301.lean#L1042) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 24 条 · 及时办理](条文补录1201.lean#L442) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 26 条 · 义务](行为规范001.lean#L567) · [第 27 条 · 义务](行为规范001.lean#L571) · [第 28 条 · 条件禁止](条文补录401.lean#L730) · [第 29 条 · 义务](行为规范001.lean#L575) · [第 30 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 31 条 · 可选办理方式](条文补录3101.lean#L110) · [第 32 条 · 条件义务](条文补录401.lean#L743) · [第 33 条 · 标准规范核对](条文补录1401.lean#L247) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 36 条 · 逐项禁令核对](条文补录4301.lean#L124) · [第 37 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 38 条 · 制定文件](条文补录1601.lean#L337) · [第 39 条 · 法律法规转致](条文补录1001.lean#L299) · [第 40 条 · 罚款区间](数值规则.lean#L260) · [第 41 条 · 罚款区间](条文补录001.lean#L1426) · [第 42 条 · 罚款区间](条文补录001.lean#L1439) · [第 43 条 · 罚款区间](条文补录001.lean#L1452) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 45 条 · 何时开始施行](条文补录14201.lean#L196) |
| [合肥市基本农田保护条例](原文/合肥市基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1063) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 6 条 · 直接负责事项](条文补录801.lean#L251) · [第 7 条 · 并列行为核对](条文补录2301.lean#L138) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 9 条 · 会同分工核对](条文补录4401.lean#L28) · [第 10 条 · 阶段义务](条文补录501.lean#L223) · [第 11 条 · 义务](行为规范001.lean#L582) · [第 12 条 · 阶段禁止](条文补录501.lean#L236) · [第 13 条 · 明示途径核对](条文补录2701.lean#L116) · [第 14 条 · 阶段禁止](条文补录501.lean#L249) · [第 15 条 · 分句条件义务](条文补录601.lean#L573) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 17 条 · 条件义务](条文补录401.lean#L756) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 20 条 · 数量上限](条文补录101.lean#L301) · [第 21 条 · 义务](行为规范001.lean#L586) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 23 条 · 义务](行为规范001.lean#L590) · [第 24 条 · 义务](行为规范001.lean#L594) · [第 25 条 · 会同办理](条文补录1201.lean#L455) · [第 26 条 · 阶段义务](条文补录501.lean#L262) · [第 27 条 · 标准规范核对](条文补录1401.lean#L260) · [第 28 条 · 立即办理](条文补录1201.lean#L468) · [第 29 条 · 分项义务](条文补录301.lean#L1079) · [第 30 条 · 义务](行为规范001.lean#L598) · [第 31 条 · 义务](行为规范001.lean#L602) · [第 32 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 33 条 · 罚款上限](条文补录101.lean#L313) · [第 34 条 · 限期指令核对](条文补录2601.lean#L68) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 36 条 · 倍数罚款](条文补录101.lean#L325) · [第 37 条 · 罚款上限](条文补录101.lean#L339) · [第 38 条 · 分句条件义务](条文补录601.lean#L586) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 40 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L96) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 43 条 · 何时开始施行](条文补录001.lean#L1471) |
| [合肥市大气污染防治条例](原文/合肥市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L1100) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 4 条 · 职责分工事项](条文补录801.lean#L266) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 10 条 · 适用语境与选择办理](条文补录13801.lean#L147) · [第 11 条 · 义务](行为规范001.lean#L609) · [第 12 条 · 县级以上职责](条文补录701.lean#L118) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L599) · [第 16 条 · 条件义务](条文补录401.lean#L769) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 18 条 · 义务](行为规范001.lean#L613) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 21 条 · 条件禁止](条文补录401.lean#L782) · [第 22 条 · 事前履责分支核对](条文补录3701.lean#L152) · [第 23 条 · 义务](行为规范001.lean#L617) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L182) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 28 条 · 罚款区间](数值规则.lean#L273) · [第 29 条 · 罚款区间](条文补录001.lean#L1484) · [第 30 条 · 罚款区间](条文补录001.lean#L1498) · [第 31 条 · 罚款区间](条文补录001.lean#L1512) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 33 条 · 何时开始施行](条文补录14201.lean#L210) |
| [合肥市居家养老服务条例](原文/合肥市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L1116) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 7 条 · 清单义务适用](条文补录2001.lean#L153) · [第 8 条 · 清单义务适用](条文补录2001.lean#L167) · [第 9 条 · 清单义务适用](条文补录2001.lean#L181) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L181) · [第 11 条 · 清单义务适用](条文补录2001.lean#L195) · [第 12 条 · 清单义务适用](条文补录2001.lean#L209) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L140) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 15 条 · 加强工作](条文补录1701.lean#L155) · [第 16 条 · 义务](行为规范001.lean#L624) · [第 17 条 · 条件义务](条文补录401.lean#L795) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 21 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 22 条 · 阶段义务](条文补录501.lean#L275) · [第 23 条 · 普遍禁止](条文补录701.lean#L144) · [第 24 条 · 行动优先性核对](条文补录2501.lean#L195) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 26 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L131) · [第 27 条 · 并列两项任务](条文补录1101.lean#L299) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 29 条 · 并列两项任务](条文补录1101.lean#L312) · [第 30 条 · 明示途径核对](条文补录2701.lean#L155) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 32 条 · 并列两项任务](条文补录1101.lean#L325) · [第 33 条 · 义务](行为规范001.lean#L628) · [第 34 条 · 并列两项任务](条文补录1101.lean#L338) · [第 35 条 · 明示途径核对](条文补录2701.lean#L168) · [第 36 条 · 义务和义务分句分别核对](条文补录10301.lean#L92) · [第 37 条 · 并列两项任务](条文补录1101.lean#L351) · [第 38 条 · 并列三项任务](条文补录1101.lean#L364) · [第 39 条 · 并列两项任务](条文补录1101.lean#L377) · [第 40 条 · 并列两项任务](条文补录1101.lean#L390) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 42 条 · 罚款区间](数值规则.lean#L286) · [第 43 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 44 条 · 法律法规转致](条文补录1001.lean#L377) · [第 45 条 · 何时开始施行](条文补录001.lean#L1525) |
| [合肥市市容和环境卫生管理条例](原文/合肥市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 4 条 · 职责分工事项](条文补录801.lean#L311) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 6 条 · 鼓励支持职责核对](条文补录2801.lean#L156) · [第 7 条 · 加强工作](条文补录1701.lean#L168) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 9 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 11 条 · 并列行为核对](条文补录2301.lean#L152) · [第 12 条 · 办理管理主体](条文补录2201.lean#L103) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L642) · [第 15 条 · 报批后两项程序核对](条文补录4501.lean#L64) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 18 条 · 协调关系核对](条文补录2701.lean#L194) · [第 19 条 · 分句条件义务](条文补录601.lean#L638) · [第 20 条 · 禁止](行为规范001.lean#L646) · [第 21 条 · 禁止](行为规范001.lean#L650) · [第 22 条 · 禁止](行为规范001.lean#L654) · [第 23 条 · 及时办理](条文补录1201.lean#L481) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 26 条 · 义务限定核对·时机与频次](条文补录10001.lean#L96) · [第 27 条 · 禁止](行为规范001.lean#L658) · [第 28 条 · 决定审批主体](条文补录2201.lean#L116) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 30 条 · 禁止行为](条文补录001.lean#L1568) · [第 31 条 · 分句条件禁止](条文补录601.lean#L651) · [第 32 条 · 并列行为核对](条文补录2301.lean#L166) · [第 33 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 34 条 · 明示途径核对](条文补录2701.lean#L207) · [第 35 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 37 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 38 条 · 普遍义务](条文补录701.lean#L170) · [第 39 条 · 并列义务](条文补录401.lean#L808) · [第 40 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 41 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 42 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 43 条 · 鼓励事项](条文补录1501.lean#L194) · [第 44 条 · 并列行为核对](条文补录2301.lean#L180) · [第 45 条 · 标准规范核对](条文补录1401.lean#L299) · [第 46 条 · 分句条件禁止](条文补录601.lean#L664) · [第 47 条 · 义务](行为规范001.lean#L662) · [第 48 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 49 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 50 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 51 条 · 罚款区间](条文补录001.lean#L1586) · [第 52 条 · 罚款区间](条文补录001.lean#L1605) · [第 53 条 · 罚款区间](条文补录001.lean#L1626) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 55 条 · 罚款区间](条文补录001.lean#L1646) · [第 56 条 · 罚款区间](数值规则.lean#L318) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 58 条 · 首项明确行为的选择办理](条文补录18401.lean#L113) · [第 59 条 · 阶段义务](条文补录501.lean#L288) · [第 60 条 · 工作日数余量](条文补录001.lean#L1660) · [第 61 条 · 分项禁止](条文补录301.lean#L1132) · [第 62 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 63 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 64 条 · 何时开始施行](条文补录14201.lean#L238) |
| [合肥市建筑垃圾管理条例](原文/合肥市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L1210) · [第 3 条 · 并列原则核对](条文补录1401.lean#L325) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 主体权利行使](条文补录901.lean#L259) · [第 7 条 · 义务](行为规范001.lean#L687) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 9 条 · 条件义务](条文补录401.lean#L912) · [第 10 条 · 义务](行为规范001.lean#L691) · [第 11 条 · 义务](行为规范001.lean#L695) · [第 12 条 · 条件义务](条文补录401.lean#L925) · [第 13 条 · 并列行为核对](条文补录2301.lean#L194) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 15 条 · 分项义务](条文补录301.lean#L1227) · [第 16 条 · 鼓励事项](条文补录1501.lean#L222) · [第 17 条 · 两项禁止](条文补录601.lean#L677) · [第 18 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 19 条 · 阶段义务](条文补录501.lean#L327) · [第 20 条 · 分项义务](条文补录301.lean#L1248) · [第 21 条 · 衔接关系核对](条文补录2701.lean#L220) · [第 22 条 · 普遍禁止](条文补录701.lean#L196) · [第 23 条 · 明确事项核对](条文补录3001.lean#L51) · [第 24 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 25 条 · 分项义务](条文补录301.lean#L1268) · [第 26 条 · 并列义务](条文补录401.lean#L938) · [第 27 条 · 按项核对可选方式](条文补录9301.lean#L199) · [第 28 条 · 制定文件](条文补录1601.lean#L402) · [第 29 条 · 组织活动](条文补录1701.lean#L181) · [第 30 条 · 义务](行为规范001.lean#L699) · [第 31 条 · 义务](行为规范001.lean#L703) · [第 32 条 · 法律法规转致](条文补录1001.lean#L429) · [第 33 条 · 罚款区间](数值规则.lean#L345) · [第 34 条 · 罚款区间](条文补录001.lean#L1763) · [第 35 条 · 罚款区间](条文补录001.lean#L1776) · [第 36 条 · 罚款区间](条文补录001.lean#L1790) · [第 37 条 · 罚款区间](条文补录001.lean#L1805) · [第 38 条 · 罚款区间](条文补录001.lean#L1818) · [第 39 条 · 何时开始施行](条文补录001.lean#L1831) |
| [合肥市志愿服务条例](原文/合肥市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 5 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 6 条 · 并列行为核对](条文补录2301.lean#L208) · [第 7 条 · 逐年活动所在周核对](条文补录11301.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 10 条 · 逐项权利核对](条文补录4301.lean#L156) · [第 11 条 · 分项义务](条文补录301.lean#L1289) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 13 条 · 清单义务适用](条文补录2001.lean#L251) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 16 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 18 条 · 分句条件义务](条文补录601.lean#L703) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 20 条 · 阶段义务](条文补录501.lean#L340) · [第 21 条 · 任一情形](条文补录001.lean#L1844) · [第 22 条 · 分项义务](条文补录301.lean#L1312) · [第 23 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 24 条 · 规定要求核对](条文补录1401.lean#L338) · [第 25 条 · 任一情形](条文补录001.lean#L1862) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 28 条 · 许可条件与方式](条文补录2101.lean#L155) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 32 条 · 追责前提及认定核对](条文补录13701.lean#L101) · [第 33 条 · 追责前提及认定核对](条文补录13701.lean#L119) · [第 34 条 · 何时开始施行](条文补录001.lean#L1877) |
| [合肥市技术经理人培育发展条例](原文/合肥市技术经理人培育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L1334) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 4 条 · 职责分工事项](条文补录801.lean#L356) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 7 条 · 并列两项任务](条文补录1101.lean#L403) · [第 8 条 · 义务](行为规范001.lean#L710) · [第 9 条 · 会同办理](条文补录1201.lean#L533) · [第 10 条 · 义务](行为规范001.lean#L714) · [第 11 条 · 义务](行为规范001.lean#L718) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 13 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 14 条 · 并列三项任务](条文补录1101.lean#L416) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 16 条 · 并列三项任务](条文补录1101.lean#L429) · [第 17 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 18 条 · 义务](行为规范001.lean#L722) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 20 条 · 会同办理](条文补录1201.lean#L546) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L726) · [第 23 条 · 并列两项任务](条文补录1101.lean#L442) · [第 24 条 · 何时开始施行](条文补录001.lean#L1890) |
| [合肥市文物保护办法](原文/合肥市文物保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L1368) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 清单义务适用](条文补录2001.lean#L349) · [第 6 条 · 列举前两项分别核对](条文补录6101.lean#L113) · [第 7 条 · 会同办理](条文补录1201.lean#L572) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 9 条 · 并列两项任务](条文补录1101.lean#L455) · [第 10 条 · 首项核对明列禁止](条文补录17501.lean#L54) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L390) · [第 12 条 · 制定编制主体](条文补录2201.lean#L155) · [第 13 条 · 禁止](行为规范001.lean#L767) · [第 14 条 · 工作日数余量](条文补录001.lean#L1929) · [第 15 条 · 并列禁止记录核对](条文补录10101.lean#L112) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 18 条 · 禁止行为](条文补录001.lean#L1946) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 20 条 · 登记备案要求](条文补录2401.lean#L102) · [第 21 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 22 条 · 期限余量](数值规则.lean#L371) · [第 23 条 · 义务](行为规范001.lean#L771) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L585) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 29 条 · 鼓励事项](条文补录1501.lean#L250) · [第 30 条 · 并列义务](条文补录401.lean#L964) · [第 31 条 · 并列三项任务](条文补录1101.lean#L468) · [第 32 条 · 可选办理方式](条文补录3101.lean#L138) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 34 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 36 条 · 法律法规转致](条文补录1001.lean#L468) · [第 37 条 · 义务](行为规范001.lean#L775) · [第 38 条 · 何时开始施行](条文补录27401.lean#L28) |
| [合肥市机动车公共停车场条例](原文/合肥市机动车公共停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L1400) · [第 3 条 · 并列原则核对](条文补录1401.lean#L377) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 义务](行为规范001.lean#L797) · [第 7 条 · 明确事项核对](条文补录3001.lean#L64) · [第 8 条 · 结合情形核对](条文补录2701.lean#L259) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 10 条 · 义务](行为规范001.lean#L801) · [第 11 条 · 条件禁止](条文补录401.lean#L1029) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 13 条 · 义务](行为规范001.lean#L805) · [第 14 条 · 普遍禁止](条文补录701.lean#L248) · [第 15 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L199) · [第 16 条 · 任一情形](条文补录001.lean#L1977) · [第 17 条 · 指定事件之后的办理记录](条文补录14803.lean#L10) · [第 18 条 · 义务](行为规范001.lean#L809) · [第 19 条 · 义务](行为规范001.lean#L813) · [第 20 条 · 义务](行为规范001.lean#L817) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 23 条 · 并列行为核对](条文补录2301.lean#L236) · [第 24 条 · 标准规范核对](条文补录1401.lean#L390) · [第 25 条 · 鼓励事项](条文补录1501.lean#L264) · [第 26 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 27 条 · 义务](行为规范001.lean#L821) · [第 28 条 · 普遍禁止](条文补录701.lean#L274) · [第 29 条 · 法律法规转致](条文补录1001.lean#L481) · [第 30 条 · 罚款区间](数值规则.lean#L384) · [第 31 条 · 罚款区间](条文补录001.lean#L1993) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L138) · [第 33 条 · 何时开始施行](条文补录001.lean#L2006) |
| [合肥市水资源管理办法](原文/合肥市水资源管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L1487) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 6 条 · 并列义务](条文补录401.lean#L1120) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 8 条 · 制定编制主体](条文补录2201.lean#L168) · [第 9 条 · 分句条件义务](条文补录601.lean#L781) · [第 10 条 · 规划方案核对](条文补录1401.lean#L416) · [第 11 条 · 层级履行核对](条文补录4701.lean#L283) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 13 条 · 经准许或通过后的事项时序](条文补录11201.lean#L84) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 15 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 17 条 · 分句条件义务](条文补录601.lean#L794) · [第 18 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 19 条 · 条件义务](条文补录401.lean#L1133) · [第 20 条 · 可选行为记录](条文补录9901.lean#L31) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 22 条 · 条件义务](条文补录401.lean#L1146) · [第 23 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 24 条 · 期限余量](数值规则.lean#L442) · [第 25 条 · 直接负责事项](条文补录801.lean#L446) · [第 26 条 · 义务](行为规范001.lean#L872) · [第 27 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 28 条 · 义务](行为规范001.lean#L876) · [第 29 条 · 义务](行为规范001.lean#L880) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 31 条 · 条件义务](条文补录401.lean#L1159) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 33 条 · 义务](行为规范001.lean#L884) · [第 34 条 · 奖励适用对象核对](条文补录4801.lean#L27) · [第 35 条 · 明示途径核对](条文补录2701.lean#L311) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 37 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [第 38 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L124) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 40 条 · 组织实施主体](条文补录2201.lean#L181) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 42 条 · 罚款区间](条文补录001.lean#L2128) · [第 43 条 · 罚款区间](条文补录001.lean#L2146) · [第 44 条 · 罚款区间](条文补录001.lean#L2159) · [第 45 条 · 何时开始施行](条文补录14201.lean#L322) |
| [合肥市河道管理条例](原文/合肥市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L1504) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L300) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 7 条 · 主体权利行使](条文补录901.lean#L298) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [第 9 条 · 阶段义务](条文补录501.lean#L379) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L481) · [第 12 条 · 条件义务](条文补录401.lean#L1172) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 14 条 · 义务](行为规范001.lean#L891) · [第 15 条 · 条件义务](条文补录401.lean#L1185) · [第 16 条 · 会同办理](条文补录1201.lean#L676) · [第 17 条 · 衔接关系核对](条文补录2701.lean#L324) · [第 18 条 · 分项禁止](条文补录301.lean#L1521) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 20 条 · 条件义务](条文补录401.lean#L1198) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L181) · [第 22 条 · 直接负责事项](条文补录801.lean#L461) · [第 23 条 · 条件义务](条文补录401.lean#L1211) · [第 24 条 · 义务](行为规范001.lean#L895) · [第 25 条 · 并列行为核对](条文补录2301.lean#L264) · [第 26 条 · 加强工作](条文补录1701.lean#L233) · [第 27 条 · 公示公开要求](条文补录2401.lean#L128) · [第 28 条 · 清单义务适用](条文补录2001.lean#L363) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 30 条 · 决定审批主体](条文补录2201.lean#L194) · [第 31 条 · 清单义务适用](条文补录2001.lean#L377) · [第 32 条 · 义务](行为规范001.lean#L899) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 34 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 35 条 · 许可条件与依据](条文补录2101.lean#L194) · [第 36 条 · 法律法规转致](条文补录1001.lean#L559) · [第 37 条 · 罚款区间](数值规则.lean#L456) · [第 38 条 · 任一情形](条文补录001.lean#L2176) · [第 39 条 · 任一情形](条文补录001.lean#L2193) · [第 40 条 · 何时开始施行](条文补录14201.lean#L336) |
| [合肥市环城公园管理办法](原文/合肥市环城公园管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L962) · [第 5 条 · 职责分工事项](条文补录801.lean#L536) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 7 条 · 主语或事项与履行记录](条文补录14802.lean#L30) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 9 条 · 条件义务](条文补录401.lean#L1315) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L147) · [第 11 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 13 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 14 条 · 并列三项任务](条文补录1101.lean#L572) · [第 15 条 · 禁止](行为规范001.lean#L966) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L146) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 20 条 · 规定要求核对](条文补录1401.lean#L481) · [第 21 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 22 条 · 义务](行为规范001.lean#L970) · [第 23 条 · 义务](行为规范001.lean#L974) · [第 24 条 · 前件合读与禁止行为](条文补录15301.lean#L425) · [第 25 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 26 条 · 并列时效核对](条文补录2301.lean#L306) · [第 27 条 · 制定文件](条文补录1601.lean#L545) · [第 28 条 · 禁止行为](条文补录001.lean#L2300) · [第 29 条 · 任一情形](条文补录001.lean#L2324) · [第 30 条 · 罚款区间](条文补录001.lean#L2342) · [第 31 条 · 罚款区间](条文补录001.lean#L2356) · [第 32 条 · 罚款区间](数值规则.lean#L508) · [第 33 条 · 罚款区间](条文补录001.lean#L2371) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 35 条 · 何时开始施行](条文补录001.lean#L2389) |
| [合肥市生活垃圾分类管理条例](原文/合肥市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 决定审批主体](条文补录2201.lean#L233) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L124) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L326) · [第 6 条 · 职责分工事项](条文补录801.lean#L551) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 12 条 · 并列两项任务](条文补录1101.lean#L585) · [第 13 条 · 并列三项任务](条文补录1101.lean#L598) · [第 14 条 · 条件义务](条文补录401.lean#L1328) · [第 15 条 · 并列公开核对](条文补录2301.lean#L320) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L78) · [第 17 条 · 明示办理依据和办理记录](条文补录14801.lean#L12) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 19 条 · 决定审批主体](条文补录2201.lean#L246) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 21 条 · 并列行为核对](条文补录2301.lean#L334) · [第 22 条 · 组织实施主体](条文补录2201.lean#L259) · [第 23 条 · 日数余量](条文补录001.lean#L2402) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 26 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 27 条 · 日数余量](条文补录001.lean#L2426) · [第 28 条 · 条件许可行为](条文补录901.lean#L337) · [第 29 条 · 法律法规转致](条文补录1001.lean#L663) · [第 30 条 · 罚款区间](数值规则.lean#L521) · [第 31 条 · 任一情形](条文补录001.lean#L2446) · [第 32 条 · 任一情形](条文补录001.lean#L2463) · [第 33 条 · 任一情形](条文补录001.lean#L2479) · [第 34 条 · 义务](行为规范001.lean#L981) · [第 35 条 · 何时开始施行](条文补录14201.lean#L364) |
| [合肥市知识产权保护与促进条例](原文/合肥市知识产权保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L1598) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 4 条 · 加强工作](条文补录1701.lean#L246) · [第 5 条 · 职责分工事项](条文补录801.lean#L566) · [第 6 条 · 加强工作](条文补录1701.lean#L259) · [第 7 条 · 并列两项任务](条文补录1101.lean#L611) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 10 条 · 并列两项任务](条文补录1101.lean#L624) · [第 11 条 · 并列三项任务](条文补录1101.lean#L637) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L741) · [第 13 条 · 实施事项](条文补录1701.lean#L272) · [第 14 条 · 义务](行为规范001.lean#L988) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 16 条 · 支持职责核对](条文补录2801.lean#L195) · [第 17 条 · 并列两项任务](条文补录1101.lean#L650) · [第 18 条 · 义务](行为规范001.lean#L992) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L872) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 23 条 · 明示途径核对](条文补录2701.lean#L376) · [第 24 条 · 义务](行为规范001.lean#L996) · [第 25 条 · 并列三项任务](条文补录1101.lean#L663) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 27 条 · 并列三项任务](条文补录1101.lean#L676) · [第 28 条 · 开展活动](条文补录1701.lean#L285) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 30 条 · 义务](行为规范001.lean#L1000) · [第 31 条 · 义务](行为规范001.lean#L1004) · [第 32 条 · 明示途径核对](条文补录2701.lean#L389) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 34 条 · 并列两项任务](条文补录1101.lean#L689) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 36 条 · 并列三项任务](条文补录1101.lean#L702) · [第 37 条 · 层级履行核对](条文补录4701.lean#L313) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L636) · [第 42 条 · 义务](行为规范001.lean#L1008) · [第 43 条 · 义务](行为规范001.lean#L1012) · [第 44 条 · 并列两项任务](条文补录1101.lean#L715) · [第 45 条 · 并列三项任务](条文补录1101.lean#L728) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 47 条 · 义务](行为规范001.lean#L1016) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 49 条 · 并列两项任务](条文补录1101.lean#L741) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L675) · [第 51 条 · 履职行为处分核对](条文补录3401.lean#L166) · [第 52 条 · 法律法规转致](条文补录1001.lean#L676) · [第 53 条 · 何时开始施行](条文补录001.lean#L2496) |
| [合肥市统计管理条例](原文/合肥市统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 地域和事项](条文补录301.lean#L1656) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 7 条 · 主体权利行使](条文补录901.lean#L350) · [第 8 条 · 村居委员会职责](条文补录701.lean#L352) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 10 条 · 义务](行为规范001.lean#L1038) · [第 11 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L30) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L152) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 16 条 · 义务](行为规范001.lean#L1042) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 18 条 · 义务与禁止](条文补录601.lean#L885) · [第 19 条 · 期限余量](数值规则.lean#L534) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 21 条 · 条件许可行为](条文补录901.lean#L363) · [第 22 条 · 义务](行为规范001.lean#L1046) · [第 23 条 · 分句条件义务](条文补录601.lean#L898) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 27 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 28 条 · 罚款区间](条文补录001.lean#L2522) · [第 29 条 · 倍数罚款](条文补录101.lean#L447) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 32 条 · 何时开始施行](条文补录14201.lean#L378) |
| [合肥市绿色建筑发展条例](原文/合肥市绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录301.lean#L1672) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 5 条 · 并列三项任务](条文补录1101.lean#L949) · [第 6 条 · 职责分工事项](条文补录801.lean#L596) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 8 条 · 义务](行为规范001.lean#L1053) · [第 9 条 · 并列义务](条文补录401.lean#L1354) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L312) · [第 11 条 · 阶段义务](条文补录501.lean#L431) · [第 12 条 · 期限余量](数值规则.lean#L549) · [第 13 条 · 阶段义务](条文补录501.lean#L444) · [第 14 条 · 分句条件禁止](条文补录601.lean#L911) · [第 15 条 · 义务](行为规范001.lean#L1057) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L767) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 18 条 · 义务](行为规范001.lean#L1061) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L727) · [第 21 条 · 并列两项任务](条文补录1101.lean#L962) · [第 22 条 · 分项义务](条文补录301.lean#L1688) · [第 23 条 · 适用语境与选择办理](条文补录13801.lean#L215) · [第 24 条 · 会同办理](条文补录1201.lean#L780) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 26 条 · 鼓励事项](条文补录1501.lean#L446) · [第 27 条 · 直接负责事项](条文补录801.lean#L611) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 30 条 · 并列公开核对](条文补录2301.lean#L362) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 32 条 · 办理程度核对](条文补录2501.lean#L325) · [第 33 条 · 阶段义务](条文补录501.lean#L457) · [第 34 条 · 依规办理核对](条文补录3801.lean#L138) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 38 条 · 并列两项任务](条文补录1101.lean#L975) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 41 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 42 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 44 条 · 条件许可行为](条文补录901.lean#L376) · [第 45 条 · 鼓励事项](条文补录1501.lean#L460) · [第 46 条 · 任一情形](条文补录001.lean#L2543) · [第 47 条 · 罚款区间](条文补录001.lean#L2560) · [第 48 条 · 责令改正事项核对](条文补录8901.lean#L56) · [第 49 条 · 责令事项核对](条文补录2601.lean#L180) · [第 50 条 · 罚款区间](条文补录001.lean#L2573) · [第 51 条 · 罚款区间](条文补录001.lean#L2586) · [第 52 条 · 罚款区间](条文补录001.lean#L2599) · [第 53 条 · 履职行为处分核对](条文补录3401.lean#L180) · [第 54 条 · 法律法规转致](条文补录1001.lean#L689) · [第 55 条 · 义务](行为规范001.lean#L1065) · [第 56 条 · 何时开始施行](条文补录14201.lean#L392) |
| [合肥市道路交通安全条例](原文/合肥市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L753) · [第 4 条 · 直接负责事项](条文补录801.lean#L626) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 6 条 · 主语或事项与履行记录](条文补录14802.lean#L48) · [第 7 条 · 标准规范核对](条文补录1401.lean#L494) · [第 8 条 · 条件禁止](条文补录401.lean#L1367) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L924) · [第 10 条 · 前件合读与禁止行为](条文补录15301.lean#L569) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 13 条 · 条件下的义务与禁止](条文补录601.lean#L937) · [第 14 条 · 分项禁止](条文补录301.lean#L1708) · [第 15 条 · 分句条件义务](条文补录601.lean#L950) · [第 16 条 · 义务](行为规范001.lean#L1072) · [第 17 条 · 日数余量](条文补录001.lean#L2612) · [第 18 条 · 条件禁止](条文补录401.lean#L1380) · [第 19 条 · 分句条件义务](条文补录601.lean#L963) · [第 20 条 · 禁止行为与对象同案核对](条文补录7601.lean#L476) · [第 21 条 · 禁止](行为规范001.lean#L1076) · [第 22 条 · 条件义务](条文补录401.lean#L1393) · [第 23 条 · 条件义务](条文补录401.lean#L1406) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L623) · [第 26 条 · 分句条件义务](条文补录601.lean#L976) · [第 27 条 · 阶段义务](条文补录501.lean#L470) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 29 条 · 阶段义务](条文补录501.lean#L483) · [第 30 条 · 分项义务](条文补录301.lean#L1730) · [第 31 条 · 禁令和禁令分句分别核对](条文补录15001.lean#L12) · [第 32 条 · 首项核对明列禁止](条文补录17501.lean#L159) · [第 33 条 · 前件合读与选择办理](条文补录15301.lean#L641) · [第 34 条 · 阶段禁止](条文补录501.lean#L496) · [第 35 条 · 条件义务](条文补录401.lean#L1419) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 37 条 · 阶段义务](条文补录501.lean#L509) · [第 38 条 · 分项义务](条文补录301.lean#L1759) · [第 39 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 40 条 · 义务](行为规范001.lean#L1080) · [第 41 条 · 立即办理](条文补录1201.lean#L793) · [第 42 条 · 分句条件义务](条文补录601.lean#L989) · [第 43 条 · 条件义务](条文补录401.lean#L1432) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 45 条 · 义务](行为规范001.lean#L1084) · [第 46 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 47 条 · 另有规定分支的适用入口](条文补录30501.lean#L8) · [第 48 条 · 指定单位办理及其前提](条文补录23601.lean#L32) · [第 49 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 50 条 · 任一情形](条文补录001.lean#L2625) · [第 51 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 53 条 · 罚款上限](条文补录101.lean#L461) · [第 54 条 · 罚款区间](条文补录001.lean#L2643) · [第 55 条 · 罚款区间](数值规则.lean#L563) · [第 56 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 57 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 58 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 59 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 60 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L209) · [第 61 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L227) · [第 62 条 · 条件许可行为](条文补录901.lean#L389) · [第 63 条 · 前件合读与选择办理](条文补录15301.lean#L659) · [第 64 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 65 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L245) · [第 66 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L263) · [第 67 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 68 条 · 何时开始施行](条文补录14401.lean#L73) |
| [合肥市非机动车安全管理条例](原文/合肥市非机动车安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L378) · [第 4 条 · 直接负责事项](条文补录801.lean#L641) · [第 5 条 · 义务](行为规范001.lean#L1102) · [第 6 条 · 分句条件义务](条文补录601.lean#L1015) · [第 7 条 · 义务与禁止](条文补录601.lean#L1028) · [第 8 条 · 按项核对明列禁止](条文补录9301.lean#L267) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L272) · [第 13 条 · 分项义务](条文补录301.lean#L1796) · [第 14 条 · 禁止行为](条文补录001.lean#L2694) · [第 15 条 · 义务](行为规范001.lean#L1106) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 17 条 · 首项核对列明范围](条文补录17501.lean#L180) · [第 18 条 · 条件义务](条文补录401.lean#L1510) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1001) · [第 20 条 · 分句条件义务](条文补录601.lean#L1041) · [第 21 条 · 按项核对明列禁止](条文补录9301.lean#L284) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 23 条 · 义务](行为规范001.lean#L1110) · [第 24 条 · 期限余量](数值规则.lean#L581) · [第 25 条 · 义务](行为规范001.lean#L1114) · [第 26 条 · 清单义务适用](条文补录2001.lean#L391) · [第 27 条 · 法律法规转致](条文补录1001.lean#L702) · [第 28 条 · 罚款区间](条文补录001.lean#L2714) · [第 29 条 · 任一情形](条文补录002.lean#L14) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L281) · [第 31 条 · 罚款区间](条文补录002.lean#L30) · [第 32 条 · 罚款区间](条文补录002.lean#L43) · [第 33 条 · 罚款区间](条文补录002.lean#L56) · [第 34 条 · 何时开始施行](条文补录002.lean#L69) |
| [合肥市预算审查监督条例](原文/合肥市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L507) · [第 4 条 · 对字限定与同案行为核对](条文补录8101.lean#L161) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L845) · [第 6 条 · 单项禁止记录核对](条文补录10101.lean#L172) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 8 条 · 相邻行为分别核对权利与禁止](条文补录17701.lean#L48) · [第 9 条 · 层级履行核对](条文补录4701.lean#L388) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 11 条 · 履行时间限定核对](条文补录6201.lean#L90) · [第 12 条 · 通知告知要求](条文补录2401.lean#L141) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 14 条 · 明确事项核对](条文补录3001.lean#L77) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 16 条 · 日数余量](条文补录002.lean#L82) · [第 17 条 · 及时办理](条文补录1201.lean#L858) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L220) · [第 20 条 · 及时办理](条文补录1201.lean#L871) · [第 21 条 · 可选决策程序](条文补录3101.lean#L194) · [第 22 条 · 阶段义务](条文补录501.lean#L535) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L247) · [第 25 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 26 条 · 逐项履行核对](条文补录4301.lean#L236) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 28 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 29 条 · 期限余量](数值规则.lean#L596) · [第 30 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 32 条 · 何时开始施行](条文补录002.lean#L95) |
| [合肥市饮用水水源保护条例](原文/合肥市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 清单义务适用](条文补录2001.lean#L405) · [第 4 条 · 义务](行为规范001.lean#L79) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L391) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L116) · [第 8 条 · 义务](行为规范001.lean#L83) · [第 9 条 · 制定编制主体](条文补录2201.lean#L272) · [第 10 条 · 普遍禁止](条文补录701.lean#L404) · [第 11 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 13 条 · 分项禁止](条文补录301.lean#L1820) · [第 14 条 · 分项禁止](条文补录301.lean#L1849) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 19 条 · 清单义务适用](条文补录2001.lean#L419) · [第 20 条 · 分句条件义务](条文补录601.lean#L1054) · [第 21 条 · 加强工作](条文补录1701.lean#L363) · [第 22 条 · 并列三项任务](条文补录1101.lean#L1027) · [第 23 条 · 配合职责核对](条文补录2801.lean#L286) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L351) · [第 25 条 · 分句条件义务](条文补录601.lean#L1067) · [第 26 条 · 两项明确义务](条文补录601.lean#L1080) · [第 27 条 · 组织职责核对](条文补录2801.lean#L299) · [第 28 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 29 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 31 条 · 分句条件义务](条文补录601.lean#L1093) · [第 32 条 · 法律法规转致](条文补录1001.lean#L715) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L194) · [第 34 条 · 何时开始施行](条文补录14201.lean#L406) |
