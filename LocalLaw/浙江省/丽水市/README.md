# 丽水市地方性法规

[返回浙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 602 / 602 个可计条号，其中 586 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [丽水市传统村落保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4)

索引公布日 2019-08-19，施行日 2019-11-01。

> 第二十三条　传统建筑的修缮由传统建筑工匠或者具有相应资质的单位施工，鼓励采用传统建造技术和既有传统建筑材料。
> 在保证结构安全和保持传统风貌、建筑形式不变的前提下，可以改善传统建筑通风采光、节能保温、给排水、环境卫生等生活设施。

[第 23 条 · 第二款生活设施改善 · 查看 Lean 形式化](丽水市传统村落保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款生活设施改善。由结构安全、传统风貌和建筑形式三项条件共同判定本款许可 -/
def facilityUpgradeAllowed (safeStructure preservedStyle unchangedForm : Bool) : Bool :=
  safeStructure && preservedStyle && unchangedForm

theorem facilityUpgradeRequiresUnchangedForm (safeStructure preservedStyle : Bool) :
    facilityUpgradeAllowed safeStructure preservedStyle false = false := by
  simp [facilityUpgradeAllowed]

example : facilityUpgradeAllowed true true true = true := by decide
example : facilityUpgradeAllowed true true false = false := by decide
```

</details>

> 第三十八条　本条例所称历史环境要素，是指反映村落传统风貌、构成村落特征的要素，包括塔桥亭阁、井泉塘渠、壕沟寨墙、堤垣涵洞、古道驿站、码头驳岸、碑幢刻石、庭院园林、古树名木、传统产业遗存和历史上建造的用于生产、消防、防盗、防御的特殊设施等。

[第 38 条 · 历史环境要素定义 · 查看 Lean 形式化](丽水市传统村落保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史环境要素定义。以是否反映村落传统风貌并构成村落特征建模，保留列举的开放性。 -/
def historicalEnvironmentElement (traditionalStyle villageCharacter : Bool) : Bool :=
  traditionalStyle && villageCharacter

theorem traditionalFeaturesTogether : historicalEnvironmentElement true true = true := by decide

example : historicalEnvironmentElement true true = true := by decide
example : historicalEnvironmentElement true false = false := by decide
```

</details>

> 第三十九条　传统村落被依法认定为历史文化名村的，适用历史文化名村相关法律、法规的规定。
> 在传统村落保护范围内涉及文物保护、非物质文化遗产保护的，应当遵守文物保护、非物质文化遗产保护相关法律、法规的规定。
> 在传统村落以外纳入传统建筑名录的传统建筑的保护和利用，按照本条例传统建筑的有关规定执行。
> 本市行政区域内浙江省历史文化村落保护利用重点村的保护和利用，参照本条例执行。

[第 39 条 · 第三款村落以外的建筑 · 查看 Lean 形式化](丽水市传统村落保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款村落以外的建筑。在传统村落以外且列入传统建筑名录的传统建筑，在保护或利用中适用本条例有关规定 -/
inductive BuildingActivity where
  | protection
  | use

def listedOutsideCovered (traditionalBuilding outsideVillage listed : Bool)
    (_activity : BuildingActivity) : Bool :=
  traditionalBuilding && outsideVillage && listed

theorem listedOutsideCoveredForBothUses :
    listedOutsideCovered true true true .protection = true ∧
    listedOutsideCovered true true true .use = true := by
  decide

example : listedOutsideCovered true true true .use = true := by decide
example : listedOutsideCovered true true false .protection = false := by decide
```

</details>

### [丽水市促进人才科技融合发展条例](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e)

索引公布日 2023-10-09，施行日 2023-12-01。

> 第三十六条　市人才科技融合工作机构应当会同监察机关、财政、审计等部门建立健全权责明晰、措施具体、程序严密、配套完善的尽职免责容错纠错机制。
> 对财政性资金支持开展的科技创新项目，未取得预期成效，项目实施主体已经履行勤勉尽责义务的，经立项主管部门审核后，可以允许该项目延期或者结题，免于追究实施主体相关责任。
> 对有关单位或者个人推进人才科技融合发展工作未能实现预期主要目标，但是符合容错免责情形的，按照有关规定免于追责。

[第 36 条 · 第二款，财政性资金支持项目的容错处理 · 查看 Lean 形式化](丽水市促进人才科技融合发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，财政性资金支持项目的容错处理。科技创新项目由财政性资金支持，未取得预期成效，实施主体已勤勉尽责且经立项主管部门审核时，可以延期或结题并免于追究相关责任。 -/
def article36ToleranceAvailable
    (publicFunding technologyInnovation achievedExpectedResult diligent reviewed : Bool) : Bool :=
  publicFunding && technologyInnovation && !achievedExpectedResult && diligent && reviewed

theorem article36_expected_result_blocks_tolerance
    (publicFunding technologyInnovation diligent reviewed : Bool) :
    article36ToleranceAvailable publicFunding technologyInnovation true diligent reviewed = false := by
  simp [article36ToleranceAvailable]

example : article36ToleranceAvailable true true false true true = true := by decide
example : article36ToleranceAvailable true true false true false = false := by decide
example : article36ToleranceAvailable true false false true true = false := by decide
```

</details>

> 第三十七条　单位或者个人通过违法违规手段取得政府人才科技融合发展表彰、资金的，由相关主管部门取消和依法追回，五年内不得再次申请政府人才科技融合发展方面的表彰、资金；违反相关法律法规的，由主管部门依法处置。

[第 37 条 · 首句，违法违规取得表彰或资金后的再申请限制 · 查看 Lean 形式化](丽水市促进人才科技融合发展条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句，违法违规取得表彰或资金后的再申请限制。单位或个人通过违法违规手段取得政府人才科技融合发展表彰或资金，五年内不得再次申请该类表彰或资金。以已满年数表达期限，不计算起算日期。 -/
def article37ReapplicationBar
    (improperMeans receivedGovernmentRecognition receivedGovernmentFunding : Bool)
    (elapsedFullYears : Nat) : Bool :=
  improperMeans && (receivedGovernmentRecognition || receivedGovernmentFunding) &&
    decide (elapsedFullYears < 5)

theorem article37_five_year_boundary (recognition funding : Bool) :
    article37ReapplicationBar true recognition funding 5 = false := by
  simp [article37ReapplicationBar]

example : article37ReapplicationBar true true false 4 = true := by decide
example : article37ReapplicationBar true false true 4 = true := by decide
example : article37ReapplicationBar true false false 4 = false := by decide
example : article37ReapplicationBar false true false 4 = false := by decide
```

</details>

### [丽水市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97)

索引公布日 2024-12-18，施行日 2024-12-18。

> 第二十八条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在会议举行的五日前将地方性法规草案及有关材料发给常务委员会组成人员。

[第 28 条 · 常委会会议议程内法规案的草案和有关材料分发 · 查看 Lean 形式化](丽水市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议议程内法规案的草案和有关材料分发。一般情况下，常委会办公室须至少提前五日向常委会组成人员分发草案及有关材料；特殊情况不触发本条的一般时限 -/
def meetingDispatchCompliant (onAgenda specialCase sentDraft sentMaterials : Bool)
    (daysAhead : Nat) : Prop :=
  onAgenda = true → specialCase = false →
    sentDraft = true ∧ sentMaterials = true ∧ 5 ≤ daysAhead

theorem missingMeetingMaterialsFails (daysAhead : Nat) :
    ¬ meetingDispatchCompliant true false true false daysAhead := by
  intro compliant
  have h := (compliant rfl rfl).2.1
  cases h

example : meetingDispatchCompliant true false true true 5 := by
  unfold meetingDispatchCompliant
  decide
example : ¬ meetingDispatchCompliant true false true true 4 := by
  unfold meetingDispatchCompliant
  decide
example : meetingDispatchCompliant true true true true 4 := by
  unfold meetingDispatchCompliant
  decide
```

</details>

> 第三十条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致，或者遇有紧急情形的，经主任会议决定，可以经过一次常务委员会会议审议后交付表决。
> 实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。

[第 30 条 · 一次常委会会议审议后交付表决的准入条件 · 查看 Lean 形式化](丽水市制定地方性法规条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一次常委会会议审议后交付表决的准入条件。由主任会议决定；紧急情形，或调整事项较单一、仅部分修改之一且各方面意见较一致，可以采用一次审议路径 -/
def singleReviewPermitted (directorDecision simpleSubject partialAmendment
    relativelyConsistent urgent : Bool) : Prop :=
  directorDecision = true ∧
    (((simpleSubject = true ∨ partialAmendment = true) ∧
      relativelyConsistent = true) ∨ urgent = true)

theorem urgencySufficesAfterDirectorDecision
    (simpleSubject partialAmendment relativelyConsistent : Bool) :
    singleReviewPermitted true simpleSubject partialAmendment relativelyConsistent true :=
  ⟨rfl, Or.inr rfl⟩

example : singleReviewPermitted true false true true false := by
  unfold singleReviewPermitted
  decide
example : ¬ singleReviewPermitted true true false false false := by
  unfold singleReviewPermitted
  decide
example : ¬ singleReviewPermitted false true true true true := by
  unfold singleReviewPermitted
  decide
```

</details>

### [丽水市南明湖保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第二条　南明湖的规划、建设、保护、管理和利用，适用本条例。
> 本条例所称南明湖，是指开潭电站大坝蓄水形成的人工湖泊、岛屿及其相连的陆域，即莲都区大溪白岩大桥、太平港联城大桥、好溪堰堰坝下游和开潭电站大坝上游之间的水域，以及沿岸防洪堤和护堤地、景观绿化区域；没有堤防的地段为河道蓝线规划范围内的陆域。
> 具体范围由市人民政府划定，设立界标并向社会公布。

[第 2 条 · 无堤防地段陆域 · 查看 Lean 形式化](丽水市南明湖保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无堤防地段陆域。以无堤防且陆域位于河道蓝线规划范围内为本分支的认定条件 -/
def inUnembankedLand (hasDike insideBlueLine : Bool) : Bool :=
  !hasDike && insideBlueLine

theorem outsideBlueLineExcluded (hasDike : Bool) :
    inUnembankedLand hasDike false = false := by
  cases hasDike <;> decide

example : inUnembankedLand false true = true := by decide
example : inUnembankedLand true true = false := by decide
```

</details>

> 第十九条　南明湖保护管理部门根据南明湖保护管理的实际需要，划设禁止游泳区域和禁止垂钓区域，经市人民政府同意后向社会公布。

[第 19 条 · 禁泳或禁钓区域的公布程序 · 查看 Lean 形式化](丽水市南明湖保护管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁泳或禁钓区域的公布程序。保护管理部门基于实际需要划设区域，向社会公布前须取得市人民政府同意 -/
def publicationConditions (designatedOnNeed priorCityConsent : Bool) : Bool :=
  designatedOnNeed && priorCityConsent

theorem noPriorConsentBlocksPublication (designatedOnNeed : Bool) :
    publicationConditions designatedOnNeed false = false := by
  cases designatedOnNeed <;> decide

example : publicationConditions true true = true := by decide
example : publicationConditions true false = false := by decide
```

</details>

### [丽水市城市养犬管理规定](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第十三条　个人饲养犬只的，每一户籍且每一固定居住场所限养一只，并符合下列条件：
> （一）具有完全民事行为能力；
> （二）在本市有固定居住场所且独户居住；
> （三）具有本市户籍或者居住证。

[第 13 条 · 第十三条个人养犬条件 · 查看 Lean 形式化](丽水市城市养犬管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条个人养犬条件。户籍及固定居住场所各限一只，同时要求完全民事行为能力、本市固定住所且独户居住，以及本市户籍或居住证 -/
def personalKeepingConditions (householdDogs residenceDogs : Nat)
    (fullCapacity localFixedHome separateHousehold localRegistration residencePermit : Bool) : Prop :=
  householdDogs ≤ 1 ∧ residenceDogs ≤ 1 ∧ fullCapacity = true ∧
    localFixedHome = true ∧ separateHousehold = true ∧
    (localRegistration = true ∨ residencePermit = true)

theorem anotherDogExceedsHouseholdLimit {existing residenceDogs : Nat}
    (alreadyOne : 1 ≤ existing)
    (fullCapacity localFixedHome separateHousehold localRegistration residencePermit : Bool) :
    ¬ personalKeepingConditions (existing + 1) residenceDogs
      fullCapacity localFixedHome separateHousehold localRegistration residencePermit := by
  intro qualified
  have limit := qualified.1
  omega

example : personalKeepingConditions 1 1 true true true false true := by
  unfold personalKeepingConditions
  decide

example : ¬ personalKeepingConditions 1 1 true true true false false := by
  unfold personalKeepingConditions
  decide
```

</details>

> 第十八条　养犬登记证有效期至犬只狂犬病免疫间隔期届满之日。养犬人应当于养犬登记有效期届满前，凭养犬登记证和犬只狂犬病免疫证明向综合行政执法部门申请办理延续登记。

[第 18 条 · 登记期限及延续申请 · 查看 Lean 形式化](丽水市城市养犬管理规定.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记期限及延续申请。以档案所定届满日表达登记证期限，并检查在届满前向主管部门提交两种凭证。 -/
def registrationWithinEndDate (day expiry : Nat) : Bool :=
  decide (day ≤ expiry)

def renewalApplication (day expiry : Nat) (registration certificate correctOffice : Bool) : Bool :=
  decide (day < expiry) && registration && certificate && correctOffice

theorem expiryDayBoundary (day : Nat) :
    registrationWithinEndDate day day = true ∧
    renewalApplication day day true true true = false := by
  simp [registrationWithinEndDate, renewalApplication]

example : renewalApplication 9 10 true true true = true := by decide
example : renewalApplication 9 10 true false true = false := by decide
```

</details>

> 第二十七条　被收容的犬只，已经依法登记且能够联系到养犬人的，综合行政执法部门应当自犬只被收容之日起五日内通知养犬人在五日内认领；未经依法登记或者已经依法登记但无法联系到养犬人的，综合行政执法部门应当自犬只被收容之日起五日内通过养犬管理信息系统等平台发布犬只认领公告，告知五日内认领。养犬人认领犬只的，应当承担犬只在收容期间所发生的饲养、免疫、诊疗等费用；养犬人逾期不认领的，视作遗弃。
> 犬只收容留检场所应当建立犬只领养制度。流浪、被遗弃、因养犬人违反本规定被没收或者养犬人自愿送交的犬只，经检疫合格的，可以由符合本规定第十三条规定条件的个人领养；无人领养或者检疫不合格的，由综合行政执法部门按照有关规定处理。

[第 27 条 · 第二十七条第一款首句的认领通知 · 查看 Lean 形式化](丽水市城市养犬管理规定.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条第一款首句的认领通知。已依法登记且可联系养犬人的，收容起五日内通知认领，否则五日内发布认领公告，两种方式均告知五日内认领 -/
def impoundmentNoticeConforms (registered contactable publicNotice : Bool)
    (daysSinceImpoundment statedClaimDays : Nat) : Prop :=
  publicNotice = !(registered && contactable) ∧
    daysSinceImpoundment ≤ 5 ∧ statedClaimDays = 5

theorem unreachableRegisteredKeeperNeedsTimelyPublicNotice {publicNotice : Bool}
    {elapsed claimDays : Nat}
    (conforms : impoundmentNoticeConforms true false publicNotice elapsed claimDays) :
    publicNotice = true ∧ elapsed ≤ 5 ∧ claimDays = 5 := by
  exact conforms

example : impoundmentNoticeConforms true false true 5 5 := by
  unfold impoundmentNoticeConforms
  decide

example : ¬ impoundmentNoticeConforms false true true 6 5 := by
  unfold impoundmentNoticeConforms
  decide
```

</details>

### [丽水市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第二十条　机动车、非机动车应当在划定的停车区域有序停放，不得占用盲道、消防通道，不得影响市容和通行。
> 住宅小区范围内，两端连接主次干道、允许社会机动车通行、具有城市道路功能的道路的车辆停放由公安机关交通管理部门管理。
> 本条第二款规定之外，属于住宅小区范围内的其他公共场所的车辆停放，由住宅小区的责任人进行管理，对乱停乱放影响通行的车主或者驾驶人及时进行劝阻；对不听从劝阻的，报告公安机关依法处理。
> 城市人行道的车辆停放由城市管理行政执法部门管理。

[第 20 条 · 第二款 · 查看 Lean 形式化](丽水市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。住宅小区内道路须同时具备干道连接、社会机动车通行和城市道路功能，停车由公安机关交通管理部门管理 -/
def trafficPoliceParking (inEstate connectsArterials publicVehicleAccess urbanRoadFunction : Bool) : Bool :=
  inEstate && connectsArterials && publicVehicleAccess && urbanRoadFunction

theorem noPublicVehicleAccess (inEstate connectsArterials urbanRoadFunction : Bool) :
    trafficPoliceParking inEstate connectsArterials false urbanRoadFunction = false := by
  simp [trafficPoliceParking]

example : trafficPoliceParking true true true true = true := rfl
example : trafficPoliceParking true false true true = false := rfl
```

</details>

> 第二十九条　装饰、装修房屋产生的建筑垃圾和废弃的家具、电器等大件垃圾，应当按照物业服务人或者社区居民委员会在责任区内指定的地点堆放，并及时清运。
> 随意倾倒前款规定的垃圾的，依照《中华人民共和国生态环境法典》第一千一百六十九条的规定予以处罚。

[第 29 条 · 第一款 · 查看 Lean 形式化](丽水市城市市容和环境卫生管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。该款所列垃圾须堆放在物业服务人或社区居委会于责任区内指定的地点，并及时清运 -/
def coveredWasteHandling (inResponsibilityArea propertyDesignated committeeDesignated timelyRemoval : Bool) : Bool :=
  inResponsibilityArea && (propertyDesignated || committeeDesignated) && timelyRemoval

theorem untimelyRemovalFails (inResponsibilityArea propertyDesignated committeeDesignated : Bool) :
    coveredWasteHandling inResponsibilityArea propertyDesignated committeeDesignated false = false := by
  simp [coveredWasteHandling]

example : coveredWasteHandling true false true true = true := rfl
example : coveredWasteHandling false true false true = false := rfl
```

</details>

### [丽水市大窑龙泉窑遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a)

索引公布日 2019-12-18，施行日 2020-03-01。

> 第十条　大窑龙泉窑遗址保护范围、建设控制地带和环境控制区根据遗址保护规划，由所在地县（市）人民政府依法竖立标志碑和界桩，并向社会公布。禁止任何单位和个人刻划、涂污或者擅自移动、拆除标志碑和界桩。
> 大窑龙泉窑遗址保护范围、建设控制地带、环境控制区四至范围根据考古发现或者研究成果需要进行调整时，按原批准程序报批。

[第 10 条 · 保护分区四至调整报批 · 查看 Lean 形式化](丽水市大窑龙泉窑遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护分区四至调整报批。针对三类分区的四至，因考古发现或研究成果需要调整时，按原批准程序报批 -/
def originalProcedureSubmissionDue (coveredZone needsAdjustment archaeologicalBasis researchBasis : Bool) : Bool :=
  coveredZone && needsAdjustment && (archaeologicalBasis || researchBasis)

theorem boundaryAdjustmentSubmissionByEitherBasis (archaeologicalBasis researchBasis : Bool) :
    originalProcedureSubmissionDue true true archaeologicalBasis researchBasis = true ↔
      archaeologicalBasis = true ∨ researchBasis = true := by
  cases archaeologicalBasis <;> cases researchBasis <;> decide

example : originalProcedureSubmissionDue true true false true = true := by decide
example : originalProcedureSubmissionDue true false true true = false := by decide
```

</details>

> 第十二条　大窑龙泉窑遗址保护范围是指对大窑龙泉窑遗址本体及周围一定范围实施重点保护的区域。
> 在遗址保护范围内，除符合遗址保护规划并经依法批准外，不得进行工程建设或者爆破、钻探、挖掘等作业。

[第 12 条 · 遗址保护范围内的工程建设和有关作业 · 查看 Lean 形式化](丽水市大窑龙泉窑遗址保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址保护范围内的工程建设和有关作业。在保护范围内实施条文所列建设或作业，须同时符合遗址保护规划并经依法批准，方可排除本款禁止 -/
def prohibitedProtectedWorks (inProtectedRange coveredWorks planConforming lawfullyApproved : Bool) : Bool :=
  inProtectedRange && coveredWorks && !(planConforming && lawfullyApproved)

theorem protectedWorksExceptionRequiresBoth (planConforming lawfullyApproved : Bool) :
    prohibitedProtectedWorks true true planConforming lawfullyApproved = false ↔
      planConforming = true ∧ lawfullyApproved = true := by
  cases planConforming <;> cases lawfullyApproved <;> decide

example : prohibitedProtectedWorks true true true true = false := by decide
example : prohibitedProtectedWorks true true true false = true := by decide
```

</details>

### [丽水市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73)

索引公布日 2022-12-01，施行日 2023-03-01。

> 第十条　鼓励公益慈善力量参与居家养老服务，引导各类组织和个人以投资、捐赠、捐助、志愿服务等方式参与居家养老服务工作，对有突出贡献的组织和个人，应当按照有关规定给予褒扬或者奖励。
> 鼓励低龄健康老年人帮扶高龄、失能、失智老年人，支持邻里互助等活动。探索山区高龄和空巢老年人关爱互助长效机制。
> 建立志愿服务积分激励保障机制，志愿者或者其直系亲属进入老龄后，可以将其志愿服务积分兑换相应的养老服务，具体办法由民政部门会同相关部门制定。

[第 10 条 · 第三款积分兑换资格 · 查看 Lean 形式化](丽水市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款积分兑换资格。进入老龄的志愿者或者其直系亲属可以按具体办法将该志愿者的积分兑换相应养老服务 -/
inductive PointsApplicant where
  | volunteer | directRelative | other
  deriving DecidableEq

def pointsExchangeEligible (applicant : PointsApplicant) (hasReachedOldAge : Bool) : Prop :=
  (applicant = .volunteer ∨ applicant = .directRelative) ∧ hasReachedOldAge = true

theorem elderlyDirectRelativeQualifies :
    pointsExchangeEligible .directRelative true :=
  ⟨Or.inr rfl, rfl⟩

example : pointsExchangeEligible .volunteer true := by
  unfold pointsExchangeEligible
  decide

example : ¬ pointsExchangeEligible .directRelative false := by
  unfold pointsExchangeEligible
  decide

example : ¬ pointsExchangeEligible .other true := by
  unfold pointsExchangeEligible
  decide
```

</details>

> 第十一条　民政部门组织编制养老服务设施布局专项规划，经同级自然资源和规划主管部门审查，并报本级人民政府批准后实施。
> 专项规划应当按照就近便利、相对集中、医养康养结合的原则，合理布局各类养老服务设施，与城镇社区建设专项规划相衔接，并纳入国土空间详细规划，构建"十五分钟"居家养老服务圈。

[第 11 条 · 第一款专项规划实施程序 · 查看 Lean 形式化](丽水市居家养老服务条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款专项规划实施程序。实施由民政部门组织编制的专项规划须经同级主管部门审查并经本级政府批准 -/
def planProcedureComplete (civilAffairsOrganized sameLevelReview localGovernmentApproval : Bool) : Prop :=
  civilAffairsOrganized = true ∧ sameLevelReview = true ∧ localGovernmentApproval = true

theorem implementationRequiresReview (organized reviewed : Bool)
    (h : planProcedureComplete organized reviewed true) : reviewed = true :=
  h.2.1

example : planProcedureComplete true true true := by
  unfold planProcedureComplete
  decide

example : ¬ planProcedureComplete true false true := by
  unfold planProcedureComplete
  decide

example : ¬ planProcedureComplete true true false := by
  unfold planProcedureComplete
  decide
```

</details>

### [丽水市扬尘污染防治规定](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第二条　本规定适用于本市行政区域内扬尘污染防治及其监督管理活动。
> 本规定所称扬尘污染，是指因建设工程施工、建（构）筑物拆除、物料运输和堆放、城市公共场所和城市道路保洁、绿化施工、矿产资源开采和加工等活动以及城市建成区内裸露土地产生的粉尘颗粒物对大气环境造成的污染。
> 城市建成区外农村村民自行建设活动中的扬尘污染防治，不适用本规定。

[第 2 条 · 第一款与第三款 · 查看 Lean 形式化](丽水市扬尘污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款与第三款。将市内扬尘防治及监督管理作为一般适用范围，排除建成区外农村村民自行建设活动中的扬尘防治 -/
inductive DustActivity where
  | prevention | supervision | other
  deriving DecidableEq

def coveredDustActivity (inCity inBuiltUp ruralSelfBuild : Bool)
    (activity : DustActivity) : Bool :=
  inCity && (decide (activity = .prevention) || decide (activity = .supervision)) &&
    !(!inBuiltUp && ruralSelfBuild && decide (activity = .prevention))

theorem ruralSelfBuildOutsideExcluded :
    coveredDustActivity true false true .prevention = false := by decide

example : coveredDustActivity true true true .prevention = true := by decide
example : coveredDustActivity false true false .supervision = false := by decide
```

</details>

> 第十八条　对城市建成区内裸露土地应当依法采取绿化、透水铺装或者遮盖等有效防尘措施，并按照下列规定确定责任人：
> （一）用地单位范围内的，由用地单位负责；
> （二）聘请物业服务人的住宅小区内的，由物业服务人负责，实行自我管理的住宅小区内的，由业主委员会负责，未聘请物业服务人且未成立业主委员会的住宅小区内的，由村（居）民委员会负责；
> （三）城市道路、公共绿地、公园、广场、旅游景点、公共文化设施等公共场所内的，由经营管理单位负责；
> （四）国有储备土地内的，由土地储备管理机构负责；
> （五）其他区域内的，由所在地街道办事处、乡（镇）人民政府负责。

[第 18 条 · 第二项住宅小区分支 · 查看 Lean 形式化](丽水市扬尘污染防治规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项住宅小区分支。对城市建成区内住宅小区裸露土地，按聘请物业服务人、自我管理与未聘且未成立业主委员会的事实确定防尘责任人 -/
inductive DustResponsibleParty where
  | propertyService | ownersCommittee | neighborhoodCommittee
  deriving DecidableEq

def residentialDustParty (hasService selfManaged hasOwnersCommittee : Bool) :
    Option DustResponsibleParty :=
  if hasService then some .propertyService
  else if !hasOwnersCommittee then some .neighborhoodCommittee
  else if selfManaged then some .ownersCommittee
  else none

theorem neighborhoodCommitteeWithoutServiceOrOwnersCommittee (selfManaged : Bool) :
    residentialDustParty false selfManaged false = some .neighborhoodCommittee := by
  rfl

example : residentialDustParty false true true = some .ownersCommittee := by decide
example : residentialDustParty true false false ≠ some .neighborhoodCommittee := by decide
```

</details>

### [丽水市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f)

索引公布日 2020-08-14，施行日 2020-11-01。

> 第一条　为了培育和践行社会主义核心价值观，推进"绿水青山就是金山银山"理念在丽水的实践，促进文明行为，提升公民文明素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](丽水市文明行为促进条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。并列建模价值观、生态理念和文明行为三类立法目标。 -/
def civicPurposes (values ecology conduct : Bool) : Bool :=
  values && ecology && conduct

theorem civicPurposesTogether : civicPurposes true true true = true := by decide

example : civicPurposes true true true = true := by decide
example : civicPurposes true false true = false := by decide
```

</details>

> 第十条　本市重点治理与全国文明城市形象不相符、人民群众反映突出的不文明行为。

[第 10 条 · 重点治理 · 查看 Lean 形式化](丽水市文明行为促进条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点治理。以文明城市形象不符且群众反映突出刻画重点治理。 -/
def priorityConduct (imageMismatch prominentComplaints : Bool) : Bool :=
  imageMismatch && prominentComplaints

theorem priorityWhenBoth : priorityConduct true true = true := by decide

example : priorityConduct true false = false := by decide
example : priorityConduct false true = false := by decide
```

</details>

> 第三十三条　市、县（市、区）精神文明建设指导机构可以设立不文明行为曝光平台，对违反本条例规定并受到行政处罚，情节严重、社会影响恶劣的不文明行为，在适当范围和时限内依法予以曝光，但不得涉及国家秘密、商业秘密或者个人隐私的信息。
> 设立不文明行为曝光平台的，市精神文明建设指导机构应当会同相关行政主管部门，就不文明行为曝光的适用情形、实施主体、实施程序等制定具体办法，报市人民代表大会常务委员会备案。

[第 33 条 · 第三十三条第一款 · 查看 Lean 形式化](丽水市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十三条第一款。模型限定于有权指导机构已设平台后的曝光，要求违法且已受处罚、情节严重、社会影响恶劣、范围和时限适当并依法进行，同时排除三类信息 -/
def mayExpose (platform establishedViolation penalized serious badImpact
    appropriateScope appropriatePeriod lawful stateSecret tradeSecret privacy : Bool) : Bool :=
  platform && establishedViolation && penalized && serious && badImpact &&
    appropriateScope && appropriatePeriod && lawful && !(stateSecret || tradeSecret || privacy)

theorem personalPrivacyBarsExposure
    (platform violation penalized serious impact scope period lawful secret trade : Bool) :
    mayExpose platform violation penalized serious impact scope period lawful secret trade true =
      false := by
  simp [mayExpose]

example : mayExpose true true true true true true true true false false false = true := by decide
example : mayExpose true true true true true true true true false false true = false := by decide
```

</details>

> 第三十四条　违反本条例规定实施不文明行为应当受到行政处罚，行为人主动消除或者减轻违法行为危害后果的，应当从轻或者减轻行政处罚。
> 因违反本条例规定，行为人应当受到罚款处罚的，可以向行政主管部门申请参加社会服务，经相关行政主管部门同意并完成相应社会服务的，可以依法从轻、减轻或者免除罚款处罚。
> 社会服务的具体实施办法，由市精神文明建设指导机构制定，并报市人民政府批准实施。

[第 34 条 · 第三十四条第二款罚款处理 · 查看 Lean 形式化](丽水市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十四条第二款罚款处理。对依法应处以罚款的行为人，申请参加社会服务、获得部门同意并完成服务后，可依法从轻、减轻或者免除罚款 -/
def mayAdjustFineThroughService (fineDue applied consent completed lawful : Bool) : Bool :=
  fineDue && applied && consent && completed && lawful

theorem unfinishedServiceBarsFineRelief (fineDue applied consent lawful : Bool) :
    mayAdjustFineThroughService fineDue applied consent false lawful = false := by
  simp [mayAdjustFineThroughService]

example : mayAdjustFineThroughService true true true true true = true := by decide
example : mayAdjustFineThroughService true true true false true = false := by decide
```

</details>

### [丽水市烟花爆竹经营燃放管理规定](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第三条　下列区域内禁止经营、燃放烟花爆竹：
> （一）莲都区行政区域内的街道辖区、镇建成区和乡人民政府所在地连片村庄建成区；
> （二）县（市）人民政府所在地城市建成区、镇建成区和乡人民政府所在地连片村庄建成区；
> （三）省级以上开发区（园区）实行城市化管理的区域；
> （四）市、县（市、区）人民政府确定并公布的其他区域。
> 春节期间，确需在前款所列区域内经营、燃放烟花爆竹的，市、县（市、区）人民政府可以根据本地实际情况，按照依法、安全、环保的原则，确定经营、燃放的时间、地点和种类、规格，并予以公布。

[第 3 条 · 区域公布职责 · 查看 Lean 形式化](丽水市烟花爆竹经营燃放管理规定.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域公布职责。建模由有权地方政府确定且公布的增列区域。 -/
def addedArea (governmentDetermination published : Bool) : Bool :=
  governmentDetermination && published

theorem publicationRequiredForAddedArea (determination : Bool) :
    addedArea determination false = false := by cases determination <;> decide

example : addedArea true true = true := by decide
example : addedArea true false = false := by decide
```

</details>

> 第四条　在禁止燃放烟花爆竹区域外的下列地点，禁止燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）文物保护单位、文物保护点、历史文化街区、历史建筑、传统村落、传统建筑等；
> （三）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
> （四）水库、山塘及其最高水位线以下的滩地和岸坡以及饮用水水源保护区范围内；
> （五）医疗机构、幼儿园、中小学校、敬老院、社会福利机构、宗教活动场所等；
> （六）博物馆、商品交易市场、娱乐场所、停车场等人员密集场所；
> （七）易燃易爆物品的生产、经营、储存单位和消防安全重点单位；
> （八）输变电设施安全保护区内；
> （九）军事设施所在地；
> （十）山林等重点防火区；
> （十一）法律、法规、规章和县级以上人民政府规定的禁止燃放烟花爆竹的其他地点。

[第 4 条 · 特别地点禁止规则 · 查看 Lean 形式化](丽水市烟花爆竹经营燃放管理规定.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特别地点禁止规则。抽象输入是否已属一般禁止区域以及是否属法定列举地点，表达本条的补充适用范围。 -/
def supplementaryProhibition (inGeneralArea listedPlace : Bool) : Bool :=
  !inGeneralArea && listedPlace

theorem listedPlaceOutsideArea : supplementaryProhibition false true = true := by decide

example : supplementaryProhibition false false = false := by decide
example : supplementaryProhibition true true = false := by decide
```

</details>

> 第六条　村（居）民委员会、业主委员会和物业服务企业应当协助相关部门做好烟花爆竹经营、燃放管理工作。鼓励村民会议、居民会议和业主大会就禁止燃放烟花爆竹的内容依法制定公约。
> 报刊、电视、广播、网络等媒体应当开展依法经营、燃放烟花爆竹的宣传。

[第 6 条 · 第一款首句协助义务 · 查看 Lean 形式化](丽水市烟花爆竹经营燃放管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款首句协助义务。村（居）民委员会、业主委员会和物业服务企业应协助相关部门开展经营和燃放管理。 -/
inductive ManagementParticipant where
  | villageCommittee | residentsCommittee | ownersCommittee | propertyProvider | other

def mustAssistManagement : ManagementParticipant → Bool
  | .villageCommittee | .residentsCommittee | .ownersCommittee | .propertyProvider => true
  | .other => false

theorem ownersCommitteeAndPropertyProviderMustAssist :
    mustAssistManagement .ownersCommittee = true ∧
    mustAssistManagement .propertyProvider = true := by decide

example : mustAssistManagement .residentsCommittee = true := by decide
example : mustAssistManagement .other = false := by decide
```

</details>

> 第十条　在禁止经营烟花爆竹区域外，烟花爆竹零售网点的布设，由应急管理部门按照控制总量、保障安全、布局合理的原则，征求乡（镇）人民政府、街道办事处的意见后确定，并向社会公布。
> 从事烟花爆竹批发的企业、零售经营者应当依法取得应急管理部门核发的烟花爆竹经营许可证，并按照烟花爆竹经营许可证规定的烟花爆竹种类和经营期限经营烟花爆竹。
> 从事烟花爆竹批发的企业，应当建立经营档案，如实记录烟花爆竹的产品名称、规格、数量、保质期和销售时间、购买单位等内容，保存相关凭证，并留存三年备查。

[第 10 条 · 网点布设、许可和档案职责 · 查看 Lean 形式化](丽水市烟花爆竹经营燃放管理规定.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网点布设、许可和档案职责。建模网点布设征求意见及公布、经营许可遵守和批发档案保存。 -/
def outletProcedure (consulted published : Bool) : Bool :=
  consulted && published

def licenseCompliance (licensed withinScope withinTerm : Bool) : Bool :=
  licensed && withinScope && withinTerm

def archiveCompliance (accurate recordsRetained receiptsSaved : Bool) (years : Nat) : Bool :=
  accurate && recordsRetained && receiptsSaved && decide (3 ≤ years)

theorem outletPublicationRequired (consulted : Bool) :
    outletProcedure consulted false = false := by cases consulted <;> decide

example : outletProcedure true true = true := by decide
example : outletProcedure true false = false := by decide
example : licenseCompliance true true true = true := by decide
example : licenseCompliance true true false = false := by decide
example : archiveCompliance true true true 3 = true := by decide
example : archiveCompliance true true true 2 = false := by decide
```

</details>

> 第十一条　从事婚庆、殡葬等服务的单位和个人在禁止燃放烟花爆竹的地点开展经营活动的，应当告知服务对象禁止燃放烟花爆竹的规定，不得提供燃放烟花爆竹服务。

[第 11 条 · 禁燃地点经营的告知及服务限制 · 查看 Lean 形式化](丽水市烟花爆竹经营燃放管理规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁燃地点经营的告知及服务限制。从事婚庆、殡葬等服务的单位或个人在禁燃地点经营时，应当告知服务对象禁燃规定并不得提供燃放服务。 -/
def serviceRestrictions (coveredService operatingAtProhibitedSite : Bool) : Bool × Bool :=
  let applies := coveredService && operatingAtProhibitedSite
  (applies, applies)

theorem coveredBusinessAtProhibitedSiteHasBothDuties
    (coveredService operatingAtProhibitedSite : Bool)
    (covered : coveredService = true) (atSite : operatingAtProhibitedSite = true) :
    serviceRestrictions coveredService operatingAtProhibitedSite = (true, true) := by
  simp [serviceRestrictions, covered, atSite]

example : serviceRestrictions true true = (true, true) := by decide
example : serviceRestrictions true false = (false, false) := by decide
example : serviceRestrictions false true = (false, false) := by decide
```

</details>

> 第十三条　除从事烟花爆竹批发的企业、零售经营者和生产烟花爆竹的企业外，任何单位和个人存放烟花爆竹的总量不得超过三十千克。

[第 13 条 · 存放限制的主体范围 · 查看 Lean 形式化](丽水市烟花爆竹经营燃放管理规定.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 存放限制的主体范围。建模批发企业、零售经营者及生产企业的主体例外。 -/
def coveredByGeneralLimit (wholesale retail producer : Bool) : Bool :=
  !(wholesale || retail || producer)

theorem wholesalerOutsideGeneralLimit (retail producer : Bool) :
    coveredByGeneralLimit true retail producer = false := by rfl

example : coveredByGeneralLimit false false false = true := by decide
example : coveredByGeneralLimit false false true = false := by decide
```

</details>

> 第十九条　违反本规定，相关部门依法作出行政处罚，依照《浙江省公共信用信息管理条例》的规定属于不良信息的，记入信用档案。

[第 19 条 · 信用档案 · 查看 Lean 形式化](丽水市烟花爆竹经营燃放管理规定.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用档案。违法行为被依法行政处罚且属于规定的不良信息时记入信用档案。 -/
def recordInCreditFile (lawfulPenalty adverseInformation : Bool) : Bool :=
  lawfulPenalty && adverseInformation

theorem adverseClassificationRequired (penalty : Bool) :
    recordInCreditFile penalty false = false := by cases penalty <;> decide

example : recordInCreditFile true true = true := by decide
example : recordInCreditFile true false = false := by decide
```

</details>

### [丽水市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85)

索引公布日 2026-01-07，施行日 2026-01-07。

> 第二十条　业主大会可以设立业主委员会候补委员，候补委员人数不得超过业主委员会委员人数的百分之五十，其选举产生规则、任职资格和职务终止规则与委员相同。
> 业主委员会委员出缺时，由候补委员按照得票多少依次递补并予以公示，同时向县（市、区）物业主管部门备案。
> 当按照前款规定递补后，业主委员会委员人数低于原有人数的百分之五十的，应当报告街道办事处、乡（镇）人民政府按照本条例规定的换届改选程序重新选举业主委员会。

[第 20 条 · 候补委员递补与重新选举 · 查看 Lean 形式化](丽水市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 候补委员递补与重新选举。候补委员不得超过委员人数的一半；依法递补后不足原人数一半时应报告并依换届程序重新选举 -/
def alternateCountAllowed (alternates members : Nat) : Prop :=
  2 * alternates ≤ members

def reelectionRequired (successionCompleted : Prop) (remaining original : Nat) : Prop :=
  successionCompleted ∧ 2 * remaining < original

theorem noReelectionAtHalf (completed : Prop) (remaining original : Nat)
    (h : 2 * remaining = original) : ¬ reelectionRequired completed remaining original := by
  intro trigger
  exact (Nat.lt_irrefl original) (h ▸ trigger.2)

example : alternateCountAllowed 2 5 := by unfold alternateCountAllowed; decide
example : ¬ alternateCountAllowed 3 5 := by unfold alternateCountAllowed; decide
example : reelectionRequired True 2 5 := by unfold reelectionRequired; decide
example : ¬ reelectionRequired True 3 6 := by unfold reelectionRequired; decide
```

</details>

> 第四十一条　前期物业服务合同签订之日至业主签署商品房交接单当月的物业服务费由建设单位承担；业主签署商品房交接单次月起，发生的物业服务费由业主承担；业主无正当理由拒不收房的，自商品房统一交付之日次月起，发生的物业服务费由业主承担。当事人另有约定的，从其约定。
> 业主应当按照物业服务合同约定按时交纳物业服务费。物业服务人已经按照约定和有关规定提供服务的，业主不得以未接受或者无需接受相关物业服务为由拒绝支付物业费。

[第 41 条 · 物业服务费承担起算 · 查看 Lean 形式化](丽水市物业管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务费承担起算。当事人有其他约定时从其约定；否则业主签署交接单或无正当理由拒收时，分别从签署或统一交付的次月起承担 -/
inductive FeePayer where
  | developer
  | owner
  deriving DecidableEq

inductive HandoverTrigger where
  | signed (month : Nat)
  | refusedWithoutCause (uniformDeliveryMonth : Nat)

def feePayerForMonth (month : Nat) (trigger : HandoverTrigger)
    (agreement : Option FeePayer) : FeePayer :=
  match agreement with
  | some payer => payer
  | none =>
    let triggerMonth := match trigger with
      | .signed signedMonth => signedMonth
      | .refusedWithoutCause deliveryMonth => deliveryMonth
    if triggerMonth < month then .owner else .developer

theorem feeAgreementControls (month : Nat) (trigger : HandoverTrigger) (payer : FeePayer) :
    feePayerForMonth month trigger (some payer) = payer := rfl

example : feePayerForMonth 8 (.signed 8) none = .developer := rfl
example : feePayerForMonth 9 (.signed 8) none = .owner := rfl
example : feePayerForMonth 9 (.refusedWithoutCause 8) none = .owner := rfl
example : feePayerForMonth 9 (.refusedWithoutCause 8) (some .developer) = .developer := rfl
```

</details>

### [丽水市电梯安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14)

2025年11月28日市人大常委会通过，12月23日省人大常委会批准，2026年5月1日起施行。

> 第二条　本市行政区域内电梯的选型配置、安装、改造、修理、使用、维护保养、检验、检测、应急处置及其监督管理等活动，适用本规定。
> 本规定所称电梯，包括乘客电梯、载货电梯、自动扶梯、自动人行道等，具体范围按照国务院批准的特种设备目录确定。
> 非公共场所安装且仅供单一家庭使用的电梯可以参照本规定自行管理；改作公共使用的，适用本规定。

[第 2 条 · 第三款 · 查看 Lean 形式化](丽水市电梯安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条第三款。已确认属于本市、本规定所指电梯。前两项布尔值描述原状，
converted 表示已经改作公共使用。仅判断本款列举的自行管理选择，不判断其他豁免。
原文对照 https://www.ehs.cn/law/134055.html -/
inductive Treatment where
  | selfManagedOption
  | ordinary
  deriving DecidableEq

def treatment (nonPublic oneFamily converted : Bool) : Treatment :=
  if converted then .ordinary
  else if nonPublic && oneFamily then .selfManagedOption
  else .ordinary

theorem conversionEndsOption (nonPublic oneFamily : Bool) :
    (treatment nonPublic oneFamily false = .selfManagedOption ∧
      treatment nonPublic oneFamily true = .ordinary) ↔
    nonPublic = true ∧ oneFamily = true := by
  cases nonPublic <;> cases oneFamily <;> decide

example : treatment true true true = .ordinary := rfl
example : treatment true true false = .selfManagedOption := rfl
```

</details>

> 第三十二条　本规定自2026年5月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [丽水市青田稻鱼共生系统保护发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb)

索引公布日 2025-01-08，施行日 2025-06-05。

> 第二条　在本市行政区域内开展青田稻鱼共生系统的保护、传承、利用、发展以及相关监督管理活动，适用本条例。
> 文物保护、非物质文化遗产保护、土地管理、湿地保护等有关法律、法规另有规定的，从其规定。
> 本条例所称青田稻鱼共生系统，是指长期形成的人与自然环境相适应的“种稻养鱼、以稻护鱼、以鱼促稻、互利共生”传统农业生态种养模式，以及由此衍生出的农业生态景观和传统稻鱼文化，并经联合国粮食及农业组织和农业农村部认定的遗产地位于青田县域内的重要农业文化遗产。

[第 2 条 · 第一、二款关于相关保护活动的适用及另有规定 · 查看 Lean 形式化](丽水市青田稻鱼共生系统保护发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款关于相关保护活动的适用及另有规定。本市行政区域内的相关活动适用本条例，有关法律、法规另有规定的，从其规定 -/
inductive ApplicableRule where
  | outsideScope | thisRegulation | otherProvisions
  deriving DecidableEq

def applicableRule (inCity activityCovered otherProvisions : Bool) : ApplicableRule :=
  if inCity && activityCovered then
    if otherProvisions then .otherProvisions else .thisRegulation
  else .outsideScope

theorem specific_provisions_take_precedence :
    applicableRule true true true = .otherProvisions := by rfl

example : applicableRule true true false = .thisRegulation := by rfl
example : applicableRule false true true ≠ .thisRegulation := by decide
```

</details>

> 第十二条　核心保护区应当整体保护，保持空间格局、生态系统的完整性和协调性，尊重村民的生活习惯、生产方式，维护遗产形态、内涵的延续传承。
> 青田县人民政府应当组织相关部门在核心保护区落实下列保护和利用措施：
> （一）确保开展的项目建设符合青田稻鱼共生系统保护利用专项规划，与青田稻鱼共生系统的景观和生态相协调，并采取最有利于保护的建设方案和施工工艺；
> （二）加强“十三闸”、水塘、沟渠等水利设施的保护和建设，优化水源水系，维护自然灌溉系统、灌溉方式；
> （三）加强农业面源污染防治，防止有毒有害物质破坏生态环境；
> （四）及时组织维护整修农业基础设施，保持梯田功能；
> （五）引导生产主体按照稻鱼共生种养技术规范开展稻鱼种养，在一定范围内对传统的种养模式开展活态保护；
> （六）利用传统稻鱼文化和民俗资源，开展民俗活动；
> （七）其他有利于遗产保护和利用的措施。

[第 12 条 · 第二款第一项所列核心保护区项目建设 · 查看 Lean 形式化](丽水市青田稻鱼共生系统保护发展条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款第一项所列核心保护区项目建设。项目建设须符合专项规划，与景观和生态相协调，并采取最有利于保护的建设方案和施工工艺 -/
def coreAreaProjectCompliant
    (matchesPlan landscapeCompatible ecologyCompatible bestDesign bestMethod : Bool) : Prop :=
  matchesPlan = true ∧ landscapeCompatible = true ∧ ecologyCompatible = true ∧
    bestDesign = true ∧ bestMethod = true

theorem project_requires_protective_construction_method
    (matchesPlan landscapeCompatible ecologyCompatible bestDesign : Bool) :
    ¬ coreAreaProjectCompliant matchesPlan landscapeCompatible ecologyCompatible bestDesign false := by
  intro bad
  exact Bool.noConfusion bad.2.2.2.2

example : coreAreaProjectCompliant true true true true true := by unfold coreAreaProjectCompliant; decide
example : ¬ coreAreaProjectCompliant true true true true false := by unfold coreAreaProjectCompliant; decide
example : ¬ coreAreaProjectCompliant true true false true true := by unfold coreAreaProjectCompliant; decide
```

</details>

### [丽水市革命遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f)

索引公布日 2021-08-05，施行日 2021-10-01。

> 第十六条　革命遗址实行保护管理人制度。
> 国有革命遗址的使用权人为保护管理人。
> 非国有革命遗址的所有权人为保护管理人。所有权人与使用权人另有约定的，从其约定；所有权人不明确的，使用权人为保护管理人。
> 革命遗址的所有权人与使用权人均不明确或者下落不明的，由革命遗址所在地村（居）民委员会作为保护管理人。
> 保护管理人应当开展革命遗址的日常巡查、保养、维护等工作，落实革命遗址防火、防盗、防灾等安全措施，配合主管部门对革命遗址的检查。
> 保护管理人为相关组织的，应当指定具体的负责人。

[第 16 条 · 非国有遗址双方权利人明确时的保护管理人 · 查看 Lean 形式化](丽水市革命遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非国有遗址双方权利人明确时的保护管理人。双方另有约定时从约定，否则由所有权人担任 -/
def knownNonStateManager {Person : Type} (owner : Person) (agreedManager : Option Person) :
    Person :=
  agreedManager.getD owner

theorem knownNonStateManagerWithoutAgreement {Person : Type} (owner : Person) :
    knownNonStateManager owner none = owner := rfl

example : knownNonStateManager 1 none = 1 := by decide
example : knownNonStateManager 1 (some 2) ≠ 1 := by decide
```

</details>

> 第二十二条　具有特殊纪念意义和重大历史价值的非国有革命遗址，所有权人、使用权人继续使用将严重影响革命遗址保护利用的，可以由所在地县（市、区）人民政府在自愿、平等协商的基础上通过租赁、置换、收购等方式予以保护。
> 革命遗址的所有权人是集体经济组织成员的，为改善居住条件而申请另行建造住宅，在符合建房条件的情况下，村集体经济组织或者村民委员会可以采取置换方式优先安排宅基地，将革命遗址通过协议方式收归集体所有。收归集体的革命遗址不用于居住的，其占地面积不计入村庄规划的村民住宅用地。

[第 22 条 · 第一款县级政府协商保护条件 · 查看 Lean 形式化](丽水市革命遗址保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款县级政府协商保护条件。非国有遗址同时具有特殊纪念意义和重大历史价值，继续使用将严重影响保护利用，且基于自愿和平等协商，方符合本款条件 -/
def negotiatedProtectionAllowed
    (nonState specialMemorial majorHistorical seriousImpact voluntary equalNegotiation : Bool) :
    Bool :=
  nonState && specialMemorial && majorHistorical && seriousImpact && voluntary &&
    equalNegotiation

theorem equalNegotiationRequired
    (nonState specialMemorial majorHistorical seriousImpact voluntary : Bool) :
    negotiatedProtectionAllowed nonState specialMemorial majorHistorical seriousImpact
      voluntary false = false := by
  simp [negotiatedProtectionAllowed]

example : negotiatedProtectionAllowed true true true true true true = true := by decide
example : negotiatedProtectionAllowed true true true true true false = false := by decide
```

</details>

### [丽水市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第十四条　市、县（市）人民政府应当自本条例实施之日起一年内制定饮用水水源生态保护补偿具体实施办法。

[第 14 条 · 饮用水水源生态保护补偿实施办法的制定期限 · 查看 Lean 形式化](丽水市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源生态保护补偿实施办法的制定期限。市或县（市）人民政府须自施行之日起一年内制定具体实施办法，以相对于一周年的时序表示制定日期 -/
inductive CompensationPlanTiming where
  | beforeAnniversary | onAnniversary | afterAnniversary | unformulated
  deriving DecidableEq

def compensationPlanWithinYear (cityGovernment countyGovernment : Bool)
    (timing : CompensationPlanTiming) : Bool :=
  !(cityGovernment || countyGovernment) ||
    decide (timing = .beforeAnniversary ∨ timing = .onAnniversary)

theorem cityGovernmentLateAdoptionFails (countyGovernment : Bool) :
    compensationPlanWithinYear true countyGovernment .afterAnniversary = false := by
  cases countyGovernment <;> decide

example : compensationPlanWithinYear false true .onAnniversary = true := by decide
example : compensationPlanWithinYear false true .unformulated = false := by decide
```

</details>

> 第三十二条　本条例中下列用语的含义：
> （一）城镇集中式饮用水水源，是指城镇日供水量一千吨以上或者服务人口一万人以上的地表水水源。
> （二）原水输送管道，是指饮用水水源地取水口至供水单位进水口的输水管道和隧道。

[第 32 条 · 第一项 · 查看 Lean 形式化](丽水市饮用水水源保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项。城镇集中式饮用水水源须为城镇的地表水水源，且日供水不少于一千吨或服务人口不少于一万人 -/
def centralizedUrbanWaterSource (urban surfaceWater : Bool)
    (dailyTons peopleServed : Nat) : Bool :=
  urban && surfaceWater && decide (1000 ≤ dailyTons ∨ 10000 ≤ peopleServed)

theorem surfaceWaterRequiredAtEitherThreshold (urban : Bool) (dailyTons peopleServed : Nat) :
    centralizedUrbanWaterSource urban false dailyTons peopleServed = false := by
  simp [centralizedUrbanWaterSource]

example : centralizedUrbanWaterSource true true 1000 9999 = true := by decide
example : centralizedUrbanWaterSource true true 999 10000 = true := by decide
example : centralizedUrbanWaterSource true true 999 9999 = false := by decide
example : centralizedUrbanWaterSource true false 1000 10000 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [丽水市传统村落保护条例](原文/丽水市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 7 条 · 分项义务](条文补录301.lean#L32) · [第 8 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 期限余量](数值规则.lean#L11) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 13 条 · 任一情形](条文补录001.lean#L14) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 17 条 · 规划方案核对](条文补录1401.lean#L26) · [第 18 条 · 规划方案核对](条文补录1401.lean#L39) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L12) · [第 21 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 22 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L11) · [23](丽水市传统村落保护条例.lean#L11) · [第 24 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 25 条 · 义务](行为规范001.lean#L16) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 29 条 · 条件义务](条文补录401.lean#L15) · [第 30 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 31 条 · 会同办理](条文补录1201.lean#L13) · [第 32 条 · 并列行为核对](条文补录2301.lean#L12) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 34 条 · 法律法规转致](条文补录1001.lean#L13) · [第 35 条 · 罚款区间](条文补录001.lean#L32) · [第 36 条 · 罚款区间](条文补录001.lean#L45) · [第 37 条 · 任一情形](条文补录001.lean#L60) · [38](丽水市传统村落保护条例.lean#L61) · [39](丽水市传统村落保护条例.lean#L27) · [第 40 条 · 何时开始施行](条文补录001.lean#L78) |
| [丽水市促进人才科技融合发展条例](原文/丽水市促进人才科技融合发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L53) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 层级履行核对](条文补录4701.lean#L13) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 8 条 · 层级履行核对](条文补录4701.lean#L28) · [第 9 条 · 义务](行为规范001.lean#L23) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 11 条 · 并列两项任务](条文补录1101.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L27) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 16 条 · 层级履行核对](条文补录4701.lean#L43) · [第 17 条 · 会同办理](条文补录1201.lean#L26) · [第 18 条 · 并列三项任务](条文补录1101.lean#L26) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 22 条 · 义务](行为规范001.lean#L31) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L35) · [第 27 条 · 比例下限](条文补录101.lean#L13) · [第 28 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L39) · [第 30 条 · 义务](行为规范001.lean#L43) · [第 31 条 · 义务](行为规范001.lean#L47) · [第 32 条 · 并列两项任务](条文补录1101.lean#L39) · [第 33 条 · 并列三项任务](条文补录1101.lean#L52) · [第 34 条 · 职责分工事项](条文补录801.lean#L26) · [第 35 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [36](丽水市促进人才科技融合发展条例.lean#L11) · [37](丽水市促进人才科技融合发展条例.lean#L31) · [第 38 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 39 条 · 何时开始施行](条文补录001.lean#L91) |
| [丽水市制定地方性法规条例](原文/丽水市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L54) · [第 6 条 · 条件义务](条文补录401.lean#L28) · [第 7 条 · 条件义务](条文补录401.lean#L41) · [第 8 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L54) · [第 12 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 13 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 14 条 · 派员职责核对](条文补录2801.lean#L26) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 17 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 21 条 · 过半数](条文补录101.lean#L29) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 25 条 · 条件许可行为](条文补录901.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L67) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [28](丽水市制定地方性法规条例.lean#L11) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [30](丽水市制定地方性法规条例.lean#L37) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 32 条 · 派员职责核对](条文补录2801.lean#L39) · [第 33 条 · 分句条件义务](条文补录601.lean#L27) · [第 34 条 · 数量下限](条文补录101.lean#L42) · [第 35 条 · 报告报送要求](条文补录2401.lean#L11) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 37 条 · 条件义务](条文补录401.lean#L80) · [第 38 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 39 条 · 过半数](条文补录101.lean#L55) · [第 40 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 41 条 · 可选决策程序](条文补录3101.lean#L68) · [第 42 条 · 可选办理方式](条文补录3101.lean#L82) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 44 条 · 报告报送要求](条文补录2401.lean#L24) · [第 45 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 46 条 · 及时办理](条文补录1201.lean#L39) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 48 条 · 期限余量](数值规则.lean#L28) · [第 49 条 · 清单义务适用](条文补录2001.lean#L13) · [第 50 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 51 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 52 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 53 条 · 条件义务](条文补录401.lean#L93) · [第 54 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 55 条 · 主体许可行为](条文补录901.lean#L25) · [第 56 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 57 条 · 义务](行为规范001.lean#L58) · [第 58 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 59 条 · 过半数](条文补录101.lean#L70) · [第 60 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 61 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 62 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 63 条 · 指定主体共同办理的核对](条文补录13901.lean#L10) · [第 64 条 · 并列原则核对](条文补录1401.lean#L52) · [第 65 条 · 何时开始施行](条文补录14201.lean#L14) |
| [丽水市南明湖保护管理条例](原文/丽水市南明湖保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](丽水市南明湖保护管理条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 义务](行为规范001.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 8 条 · 条件义务](条文补录401.lean#L106) · [第 9 条 · 规划方案核对](条文补录1401.lean#L78) · [第 10 条 · 分项义务](条文补录301.lean#L70) · [第 11 条 · 规划方案核对](条文补录1401.lean#L91) · [第 12 条 · 加强工作](条文补录1701.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L69) · [第 14 条 · 义务](行为规范001.lean#L73) · [第 15 条 · 并列义务](条文补录401.lean#L119) · [第 16 条 · 义务](行为规范001.lean#L77) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L81) · [19](丽水市南明湖保护管理条例.lean#L28) · [第 20 条 · 禁止行为](条文补录001.lean#L104) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 23 条 · 责任转致核对](条文补录3301.lean#L12) · [第 24 条 · 罚款区间](条文补录001.lean#L129) · [第 25 条 · 罚款区间](数值规则.lean#L41) · [第 26 条 · 罚款区间](条文补录001.lean#L146) · [第 27 条 · 任一情形](条文补录001.lean#L159) · [第 28 条 · 何时开始施行](条文补录14201.lean#L28) |
| [丽水市城市养犬管理规定](原文/丽水市城市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 分项义务](条文补录301.lean#L92) · [第 6 条 · 分项义务](条文补录301.lean#L114) · [第 7 条 · 分项义务](条文补录301.lean#L133) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 9 条 · 义务](行为规范001.lean#L88) · [第 10 条 · 主体权利行使](条文补录901.lean#L38) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 12 条 · 期限余量](数值规则.lean#L54) · [13](丽水市城市养犬管理规定.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 16 条 · 清单义务适用](条文补录2001.lean#L27) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [18](丽水市城市养犬管理规定.lean#L77) · [第 19 条 · 日数余量](条文补录001.lean#L177) · [第 20 条 · 义务](行为规范001.lean#L92) · [第 21 条 · 分项义务](条文补录301.lean#L153) · [第 22 条 · 分项义务](条文补录301.lean#L176) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 26 条 · 层级履行核对](条文补录4701.lean#L73) · [27](丽水市城市养犬管理规定.lean#L42) · [第 28 条 · 责任转致核对](条文补录3301.lean#L26) · [第 29 条 · 罚款区间](条文补录001.lean#L196) · [第 30 条 · 罚款区间](条文补录001.lean#L210) · [第 31 条 · 罚款上限](条文补录101.lean#L87) · [第 32 条 · 罚款区间](条文补录001.lean#L223) · [第 33 条 · 罚款区间](条文补录001.lean#L236) · [第 34 条 · 罚款区间](条文补录001.lean#L254) · [第 35 条 · 罚款区间](条文补录001.lean#L269) · [第 36 条 · 罚款区间](条文补录001.lean#L282) · [第 37 条 · 罚款区间](条文补录001.lean#L295) · [第 38 条 · 任一情形](条文补录001.lean#L309) · [第 39 条 · 何时开始施行](条文补录14201.lean#L42) |
| [丽水市城市市容和环境卫生管理条例](原文/丽水市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 4 条 · 会同办理](条文补录1201.lean#L65) · [第 5 条 · 责任转致核对](条文补录3301.lean#L40) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 9 条 · 办理管理主体](条文补录2201.lean#L12) · [第 10 条 · 罚款区间](条文补录001.lean#L327) · [第 11 条 · 决定审批主体](条文补录2201.lean#L25) · [第 12 条 · 罚款区间](条文补录001.lean#L347) · [第 13 条 · 罚款区间](条文补录001.lean#L362) · [第 14 条 · 罚款区间](条文补录001.lean#L377) · [第 15 条 · 罚款区间](条文补录001.lean#L392) · [第 16 条 · 罚款区间](条文补录001.lean#L407) · [第 17 条 · 罚款区间](条文补录001.lean#L424) · [第 18 条 · 罚款区间](条文补录001.lean#L438) · [第 19 条 · 罚款区间](条文补录001.lean#L452) · [20](丽水市城市市容和环境卫生管理条例.lean#L11) · [第 21 条 · 罚款区间](条文补录001.lean#L468) · [第 22 条 · 罚款区间](条文补录001.lean#L486) · [第 23 条 · 罚款区间](条文补录001.lean#L507) · [第 24 条 · 罚款区间](条文补录001.lean#L523) · [第 25 条 · 罚款区间](条文补录001.lean#L538) · [第 26 条 · 罚款区间](条文补录001.lean#L552) · [第 27 条 · 罚款区间](条文补录001.lean#L567) · [第 28 条 · 并列义务](条文补录401.lean#L132) · [29](丽水市城市市容和环境卫生管理条例.lean#L29) · [第 30 条 · 分项义务](条文补录301.lean#L196) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 32 条 · 罚款区间](条文补录001.lean#L582) · [第 33 条 · 罚款区间](条文补录001.lean#L598) · [第 34 条 · 义务与禁止](条文补录601.lean#L40) · [第 35 条 · 期限余量](数值规则.lean#L69) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 38 条 · 何时开始施行](条文补录14201.lean#L56) |
| [丽水市大窑龙泉窑遗址保护条例](原文/丽水市大窑龙泉窑遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列义务](条文补录401.lean#L145) · [第 5 条 · 义务](行为规范001.lean#L99) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L103) · [第 8 条 · 并列主体义务核对](条文补录14802.lean#L11) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L68) · [10](丽水市大窑龙泉窑遗址保护条例.lean#L11) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [12](丽水市大窑龙泉窑遗址保护条例.lean#L28) · [第 13 条 · 禁止行为](条文补录001.lean#L612) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 规划方案核对](条文补录1401.lean#L104) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 义务](行为规范001.lean#L107) · [第 18 条 · 义务](行为规范001.lean#L111) · [第 19 条 · 及时办理](条文补录1201.lean#L78) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 21 条 · 义务](行为规范001.lean#L115) · [第 22 条 · 义务](行为规范001.lean#L119) · [第 23 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 24 条 · 办理程度核对](条文补录2501.lean#L26) · [第 25 条 · 并列三项任务](条文补录1101.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L123) · [第 27 条 · 正向行为及其限定核对](条文补录14803.lean#L12) · [第 28 条 · 责任转致核对](条文补录3301.lean#L54) · [第 29 条 · 罚款区间](数值规则.lean#L83) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 31 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 32 条 · 何时开始施行](条文补录14201.lean#L70) |
| [丽水市居家养老服务条例](原文/丽水市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 鼓励事项](条文补录1501.lean#L82) · [第 5 条 · 分项义务](条文补录301.lean#L214) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 7 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 8 条 · 按项核对列明工作](条文补录9301.lean#L29) · [第 9 条 · 标准规范核对](条文补录1401.lean#L117) · [10](丽水市居家养老服务条例.lean#L11) · [11](丽水市居家养老服务条例.lean#L41) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 条件许可行为](条文补录901.lean#L51) · [第 14 条 · 义务](行为规范001.lean#L130) · [第 15 条 · 两项禁止](条文补录601.lean#L53) · [第 16 条 · 主体许可行为](条文补录901.lean#L64) · [第 17 条 · 统筹协调职责核对](条文补录2801.lean#L52) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 24 条 · 义务](行为规范001.lean#L134) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 26 条 · 义务](行为规范001.lean#L138) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 28 条 · 并列两项任务](条文补录1101.lean#L78) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 30 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [第 31 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 33 条 · 阶段义务](条文补录501.lean#L15) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 35 条 · 义务](行为规范001.lean#L142) · [第 36 条 · 会同办理](条文补录1201.lean#L91) · [第 37 条 · 义务与禁止](条文补录601.lean#L66) · [第 38 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 39 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 40 条 · 责任转致核对](条文补录3301.lean#L68) · [第 41 条 · 罚款区间](数值规则.lean#L97) · [第 42 条 · 罚款区间](条文补录001.lean#L630) · [第 43 条 · 罚款区间](条文补录001.lean#L643) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 45 条 · 何时开始施行](条文补录001.lean#L657) |
| [丽水市扬尘污染防治规定](原文/丽水市扬尘污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](丽水市扬尘污染防治规定.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 村居委员会职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L149) · [第 7 条 · 义务](行为规范001.lean#L153) · [第 8 条 · 分项义务](条文补录301.lean#L234) · [第 9 条 · 条件义务](条文补录401.lean#L184) · [第 10 条 · 分项义务](条文补录301.lean#L253) · [第 11 条 · 分项义务](条文补录301.lean#L275) · [第 12 条 · 分项义务](条文补录301.lean#L293) · [第 13 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 14 条 · 分项义务](条文补录301.lean#L312) · [第 15 条 · 分项义务](条文补录301.lean#L331) · [第 16 条 · 分项义务](条文补录301.lean#L352) · [第 17 条 · 分项义务](条文补录301.lean#L371) · [18](丽水市扬尘污染防治规定.lean#L33) · [第 19 条 · 责任转致核对](条文补录3301.lean#L82) · [第 20 条 · 罚款区间](条文补录001.lean#L670) · [第 21 条 · 罚款区间](数值规则.lean#L110) · [第 22 条 · 何时开始施行](条文补录14201.lean#L84) |
| [丽水市文明行为促进条例](原文/丽水市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f) | 36 | [1](丽水市文明行为促进条例.lean#L58) · [第 2 条 · 地域和事项](条文补录301.lean#L391) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 并列两项任务](条文补录1101.lean#L91) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 8 条 · 鼓励事项](条文补录1501.lean#L110) · [第 9 条 · 前件和对应事项之同时办理](条文补录19501.lean#L26) · [10](丽水市文明行为促进条例.lean#L71) · [第 11 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L160) · [第 17 条 · 并列三项任务](条文补录1101.lean#L104) · [第 18 条 · 鼓励事项](条文补录1501.lean#L124) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 20 条 · 分句条件义务](条文补录601.lean#L79) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 22 条 · 条件义务](条文补录401.lean#L197) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 24 条 · 义务](行为规范001.lean#L164) · [第 25 条 · 条件义务](条文补录401.lean#L210) · [第 26 条 · 罚款区间](条文补录001.lean#L683) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 28 条 · 罚款区间](条文补录001.lean#L697) · [第 29 条 · 罚款区间](条文补录001.lean#L713) · [第 30 条 · 罚款区间](数值规则.lean#L123) · [第 31 条 · 罚款区间](条文补录001.lean#L727) · [第 32 条 · 罚款区间](条文补录001.lean#L740) · [33](丽水市文明行为促进条例.lean#L11) · [34](丽水市文明行为促进条例.lean#L31) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 36 条 · 何时开始施行](条文补录001.lean#L753) |
| [丽水市烟花爆竹经营燃放管理规定](原文/丽水市烟花爆竹经营燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e) | 20 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L408) · [3](丽水市烟花爆竹经营燃放管理规定.lean#L60) · [4](丽水市烟花爆竹经营燃放管理规定.lean#L79) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [6](丽水市烟花爆竹经营燃放管理规定.lean#L11) · [第 7 条 · 主体权利行使](条文补录901.lean#L77) · [第 8 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 9 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [10](丽水市烟花爆竹经营燃放管理规定.lean#L103) · [11](丽水市烟花爆竹经营燃放管理规定.lean#L31) · [第 12 条 · 条件义务](条文补录401.lean#L223) · [13](丽水市烟花爆竹经营燃放管理规定.lean#L129) · [第 14 条 · 责任转致核对](条文补录3301.lean#L96) · [第 15 条 · 罚款区间](条文补录001.lean#L766) · [第 16 条 · 罚款区间](条文补录001.lean#L781) · [第 17 条 · 罚款区间](条文补录001.lean#L794) · [第 18 条 · 罚款区间](数值规则.lean#L136) · [19](丽水市烟花爆竹经营燃放管理规定.lean#L143) · [第 20 条 · 何时开始施行](条文补录14401.lean#L14) |
| [丽水市物业管理条例](原文/丽水市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L424) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 义务](行为规范001.lean#L171) · [第 7 条 · 制度建立和完善分项核对](条文补录7201.lean#L26) · [第 8 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 9 条 · 日数余量](条文补录001.lean#L807) · [第 10 条 · 及时办理](条文补录1201.lean#L104) · [第 11 条 · 数量下限](条文补录101.lean#L98) · [第 12 条 · 工作日数余量](条文补录001.lean#L823) · [第 13 条 · 日数余量](条文补录001.lean#L839) · [第 14 条 · 数量上限](条文补录101.lean#L117) · [第 15 条 · 主体许可行为](条文补录901.lean#L90) · [第 16 条 · 日数余量](条文补录001.lean#L855) · [第 17 条 · 分句条件义务](条文补录601.lean#L92) · [第 18 条 · 数量下限](条文补录101.lean#L132) · [第 19 条 · 政策表述与资格](条文补录1901.lean#L111) · [20](丽水市物业管理条例.lean#L11) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 22 条 · 分项义务](条文补录301.lean#L441) · [第 23 条 · 禁止行为](条文补录001.lean#L881) · [第 24 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 25 条 · 日数余量](条文补录001.lean#L903) · [第 26 条 · 义务](行为规范001.lean#L175) · [第 27 条 · 期限余量](数值规则.lean#L149) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 29 条 · 义务](行为规范001.lean#L179) · [第 30 条 · 条件义务](条文补录401.lean#L236) · [第 31 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 32 条 · 义务](行为规范001.lean#L183) · [第 33 条 · 并列方式核对](条文补录2301.lean#L26) · [第 34 条 · 义务](行为规范001.lean#L187) · [第 35 条 · 日数余量](条文补录001.lean#L920) · [第 36 条 · 公示公开要求](条文补录2401.lean#L37) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 38 条 · 日数余量](条文补录001.lean#L935) · [第 39 条 · 条件义务](条文补录401.lean#L249) · [第 40 条 · 并列义务](条文补录401.lean#L262) · [41](丽水市物业管理条例.lean#L34) · [第 42 条 · 日数余量](条文补录001.lean#L959) · [第 43 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 44 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 45 条 · 决定审批主体](条文补录2201.lean#L38) · [第 46 条 · 禁止行为](条文补录001.lean#L972) · [第 47 条 · 分项禁止](条文补录301.lean#L468) · [第 48 条 · 条件义务](条文补录401.lean#L275) · [第 49 条 · 阶段义务](条文补录501.lean#L28) · [第 50 条 · 并列行为核对](条文补录2301.lean#L40) · [第 51 条 · 制定编制主体](条文补录2201.lean#L51) · [第 52 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 53 条 · 分句条件义务](条文补录601.lean#L105) · [第 54 条 · 责任转致核对](条文补录3301.lean#L110) · [第 55 条 · 罚款区间](条文补录001.lean#L990) · [第 56 条 · 罚款区间](条文补录001.lean#L1004) · [第 57 条 · 条件许可行为](条文补录901.lean#L103) · [第 58 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 59 条 · 独立分句的可选参照与事项核对](条文补录16801.lean#L39) · [第 60 条 · 义务](行为规范001.lean#L191) · [第 61 条 · 何时开始施行](条文补录14201.lean#L98) |
| [丽水市电梯安全管理规定](原文/丽水市电梯安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](丽水市电梯安全管理规定.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L51) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L198) · [第 6 条 · 义务](行为规范001.lean#L202) · [第 7 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L138) · [第 9 条 · 数量下限](条文补录101.lean#L146) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 11 条 · 数量下限](条文补录101.lean#L160) · [第 12 条 · 条件禁止](条文补录401.lean#L288) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 14 条 · 日数余量](条文补录001.lean#L1022) · [第 15 条 · 另有约定援引核对](条文补录8001.lean#L26) · [第 16 条 · 可选办理方式](条文补录3101.lean#L96) · [第 17 条 · 清单义务适用](条文补录2001.lean#L41) · [第 18 条 · 分项禁止](条文补录301.lean#L497) · [第 19 条 · 数量下限](条文补录101.lean#L173) · [第 20 条 · 任一情形](条文补录001.lean#L1037) · [第 21 条 · 数量下限](条文补录101.lean#L191) · [第 22 条 · 任一情形](条文补录001.lean#L1056) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 24 条 · 并列行为核对](条文补录2301.lean#L54) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 26 条 · 支持事项](条文补录1501.lean#L152) · [第 27 条 · 责任转致核对](条文补录3301.lean#L124) · [第 28 条 · 限期指令核对](条文补录2601.lean#L12) · [第 29 条 · 罚款区间](条文补录001.lean#L1074) · [第 30 条 · 罚款区间](条文补录001.lean#L1087) · [第 31 条 · 任一情形](条文补录001.lean#L1101) · [32](施行日期.lean#L1) |
| [丽水市青田稻鱼共生系统保护发展条例](原文/丽水市青田稻鱼共生系统保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [2](丽水市青田稻鱼共生系统保护发展条例.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 4 条 · 义务](行为规范001.lean#L209) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 6 条 · 职责分工事项](条文补录801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L213) · [第 8 条 · 义务](行为规范001.lean#L217) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 10 条 · 清单义务适用](条文补录2001.lean#L55) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [12](丽水市青田稻鱼共生系统保护发展条例.lean#L33) · [第 13 条 · 禁止行为](条文补录001.lean#L1116) · [第 14 条 · 义务](行为规范001.lean#L221) · [第 15 条 · 并列两项任务](条文补录1101.lean#L117) · [第 16 条 · 义务](行为规范001.lean#L225) · [第 17 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 18 条 · 义务](行为规范001.lean#L229) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 20 条 · 义务](行为规范001.lean#L233) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 23 条 · 结合情形核对](条文补录2701.lean#L12) · [第 24 条 · 征求职责核对](条文补录2801.lean#L65) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 28 条 · 并列两项任务](条文补录1101.lean#L130) · [第 29 条 · 并列三项任务](条文补录1101.lean#L143) · [第 30 条 · 并列四项任务](条文补录1101.lean#L156) · [第 31 条 · 责任转致核对](条文补录3301.lean#L138) · [第 32 条 · 罚款区间](数值规则.lean#L162) · [第 33 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 34 条 · 何时开始施行](条文补录001.lean#L1135) |
| [丽水市革命遗址保护条例](原文/丽水市革命遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f) | 38 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L152) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 加强工作](条文补录1701.lean#L64) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 8 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 12 条 · 数量下限](条文补录101.lean#L205) · [第 13 条 · 义务](行为规范001.lean#L240) · [第 14 条 · 制定编制主体](条文补录2201.lean#L64) · [第 15 条 · 各级职责](条文补录701.lean#L53) · [16](丽水市革命遗址保护条例.lean#L11) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 18 条 · 条件义务](条文补录401.lean#L301) · [第 19 条 · 禁止行为](条文补录001.lean#L1148) · [第 20 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 21 条 · 制定编制主体](条文补录2201.lean#L77) · [22](丽水市革命遗址保护条例.lean#L31) · [第 23 条 · 条件义务](条文补录401.lean#L314) · [第 24 条 · 并列原则核对](条文补录1401.lean#L130) · [第 25 条 · 及时办理](条文补录1201.lean#L130) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 27 条 · 免费办理](条文补录1201.lean#L143) · [第 28 条 · 加强工作](条文补录1701.lean#L77) · [第 29 条 · 条件义务](条文补录401.lean#L327) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 32 条 · 义务](行为规范001.lean#L244) · [第 33 条 · 责任转致核对](条文补录3301.lean#L166) · [第 34 条 · 罚款区间](条文补录001.lean#L1167) · [第 35 条 · 责令事项核对](条文补录2601.lean#L26) · [第 36 条 · 罚款区间](条文补录001.lean#L1181) · [第 37 条 · 罚款区间](数值规则.lean#L175) · [第 38 条 · 何时开始施行](条文补录001.lean#L1194) |
| [丽水市饮用水水源保护条例](原文/丽水市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L251) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 10 条 · 并列原则核对](条文补录1401.lean#L143) · [第 11 条 · 并列行为核对](条文补录2301.lean#L68) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 13 条 · 条件许可行为](条文补录901.lean#L116) · [14](丽水市饮用水水源保护条例.lean#L11) · [第 15 条 · 并列行为核对](条文补录2301.lean#L82) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 17 条 · 禁止行为](条文补录001.lean#L1207) · [第 18 条 · 分项禁止](条文补录301.lean#L523) · [第 19 条 · 分项禁止](条文补录301.lean#L543) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 21 条 · 层级履行核对](条文补录4701.lean#L88) · [第 22 条 · 义务](行为规范001.lean#L255) · [第 23 条 · 义务](行为规范001.lean#L259) · [第 24 条 · 义务](行为规范001.lean#L263) · [第 25 条 · 禁止行为](条文补录001.lean#L1223) · [第 26 条 · 并列三项任务](条文补录1101.lean#L169) · [第 27 条 · 并列义务](条文补录401.lean#L340) · [第 28 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 29 条 · 罚款区间](数值规则.lean#L188) · [第 30 条 · 任一情形](条文补录001.lean#L1243) · [第 31 条 · 责任转致核对](条文补录3301.lean#L180) · [32](丽水市饮用水水源保护条例.lean#L32) · [第 33 条 · 何时开始施行](条文补录14201.lean#L112) |
