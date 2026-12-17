# 青岛市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 97 件**　共归档 97 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 4,070 / 4,070 个可计条号，其中 3,976 条涉及具体规则，另有 94 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [青岛市个体工商户和私营企业权益保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0)

索引公布日 2010-11-25。

> 第十八条　私营企业可以依照有关规定取得进出口经营权,可以与已经取得进出口经营权的企业联营或以委托代理等方式开展外贸业务。

[第 18 条 · 私营企业外贸经营渠道 · 查看 Lean 形式化](青岛市个体工商户和私营企业权益保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 私营企业外贸经营渠道。私营企业可依法取得进出口权，亦可同有进出口权企业联营或委托代理 -/
def privateEnterpriseForeignTradeRoutes (privateEnterprise lawfulOwnTradeAuthorization authorizedTradePartner jointOperation entrustedAgency : Bool) : Bool :=
  privateEnterprise && (lawfulOwnTradeAuthorization || (authorizedTradePartner && (jointOperation || entrustedAgency)))

theorem privateEnterpriseForeignTradeRoutesBoundary :
    privateEnterpriseForeignTradeRoutes true true true true true = true ∧ privateEnterpriseForeignTradeRoutes false true true true true = false := by decide

example : privateEnterpriseForeignTradeRoutes true true true true true = true := by decide
example : privateEnterpriseForeignTradeRoutes false true true true true = false := by decide
```

</details>

> 第二十条　个体工商户和私营企业有权拒绝非法的收费、罚款和各种摊派行为。
> 向个体工商户和私营企业发行有价证券、报刊和书籍等,应当遵循自愿原则,禁止以摊派等方式强迫其购买或订阅。
> 向个体工商户和私营企业收费的部门或单位,应当持有物价部门核发的收费许可证;收费时收费人员应当出示收费员证和出具财政部门统一印制的收费票据,并按照规定在缴费登记卡上登记。

[第 20 条 · 第三款向个体工商户和私营企业收费的凭证与登记要求 · 查看 Lean 形式化](青岛市个体工商户和私营企业权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款向个体工商户和私营企业收费的凭证与登记要求。收费部门或单位应持有物价部门核发的许可证。收费人员应出示收费员证、出具财政部门统一印制的票据，并按规定在缴费登记卡上登记。 -/
def chargingFormalitiesMet (hasPriceAuthorityPermit showsCollectorCredential
    issuesFinanceDepartmentReceipt recordsOnPaymentCardAsRequired : Bool) : Bool :=
  hasPriceAuthorityPermit && showsCollectorCredential &&
    issuesFinanceDepartmentReceipt && recordsOnPaymentCardAsRequired

theorem chargingFormalitiesRequireEachCondition (permit credential receipt entry : Bool)
    (h : chargingFormalitiesMet permit credential receipt entry = true) :
    permit = true ∧ credential = true ∧ receipt = true ∧ entry = true := by
  cases permit <;> cases credential <;> cases receipt <;> cases entry <;>
    simp_all [chargingFormalitiesMet]

example : chargingFormalitiesMet true true true true = true := by decide
example : chargingFormalitiesMet true true false true = false := by decide
example : chargingFormalitiesMet true true true false = false := by decide
```

</details>

> 第二十一条　除法律、法规规定的外,对个体工商户和私营企业进行的各类评比、升级、达标、鉴定、考试、考核等活动,应当以明示的方式告知其自愿参加。

[第 21 条 · 评比、升级、达标、鉴定、考试、考核等活动的自愿参加告知 · 查看 Lean 形式化](青岛市个体工商户和私营企业权益保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评比、升级、达标、鉴定、考试、考核等活动的自愿参加告知。对个体工商户和私营企业进行所列活动，除法律、法规规定的情形外，应明示告知自愿参加。 -/
def expressVoluntarinessNoticeRequired (coveredParticipant coveredActivity
    exceptionProvidedByLawOrRegulation : Bool) : Bool :=
  coveredParticipant && coveredActivity && !exceptionProvidedByLawOrRegulation

theorem statutoryExceptionExcludesVoluntarinessNoticeRequirement
    (participant activity : Bool) :
    expressVoluntarinessNoticeRequired participant activity true = false := by
  simp [expressVoluntarinessNoticeRequired]

example : expressVoluntarinessNoticeRequired true true false = true := by decide
example : expressVoluntarinessNoticeRequired true true true = false := by decide
example : expressVoluntarinessNoticeRequired true false false = false := by decide
```

</details>

### [青岛市产业工人队伍建设促进条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc)

索引公布日 2026-01-25，施行日 2026-03-01。

> 第三十五条　产业工人依法参加和组织工会，通过职工代表大会、职工大会以及其他形式参与所在企业的民主选举、民主协商、民主决策、民主管理和民主监督。

[第 35 条 · 全文 · 查看 Lean 形式化](青岛市产业工人队伍建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。产业工人依法组织工会，通过职代会等参与企业民主管理。 -/
def industrialWorkerParticipation35 (industrialWorker lawfulParticipation union employeeCongress employeeAssembly alternateForm democraticCompanyAffair : Bool) : Bool := industrialWorker && lawfulParticipation && (union || employeeCongress || employeeAssembly || alternateForm) && democraticCompanyAffair
theorem industrialWorkerParticipation35Positive : industrialWorkerParticipation35 true true false true false false true = true := rfl
example : industrialWorkerParticipation35 true true false true false false true = true := rfl
example : industrialWorkerParticipation35 false true false true false false true = false := rfl
```

</details>

### [青岛市人民代表大会代表建议、批评和意见工作条例](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c)

索引公布日 2021-07-29，施行日 2021-09-01。

> 第二条　本条例所称代表建议、批评和意见，是指代表在市人民代表大会会议期间和闭会期间，分别向市人民代表大会、市人民代表大会常务委员会提出的对本市各方面工作的建议、批评和意见，以及市人民代表大会主席团决定作为建议、批评和意见处理的代表提出的议案。

[第 2 条 · 代表建议的认定 · 查看 Lean 形式化](青岛市人民代表大会代表建议、批评和意见工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表建议的认定。会议期间向市人大提出，闭会期间向市人大常委会提出；主席团决定转作建议处理的代表议案也纳入。 -/
def representativeSubmission (isRepresentative convertedMotion ordinaryComment
    sessionOpen toCongress toStandingCommittee : Bool) : Bool :=
  isRepresentative && (convertedMotion ||
    (ordinaryComment && (if sessionOpen then toCongress else toStandingCommittee)))

theorem convertedMotionQualifies (sessionOpen toCongress toStandingCommittee : Bool) :
    representativeSubmission true true false sessionOpen toCongress toStandingCommittee = true := rfl

example : representativeSubmission true false true false false true = true := by decide
example : representativeSubmission true false true false true false = false := by decide
```

</details>

> 第五条　代表提出建议、批评和意见以及参加建议、批评和意见办理工作情况，记入代表履职档案。

[第 5 条 · 履职档案 · 查看 Lean 形式化](青岛市人民代表大会代表建议、批评和意见工作条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职档案。提出建议、批评和意见或者参加办理的情况均记入履职档案。 -/
def logRepresentativeActivity (submittedComment participatedInHandling : Bool) : Bool :=
  submittedComment || participatedInHandling

theorem handlingAloneRecorded : logRepresentativeActivity false true = true := by decide

example : logRepresentativeActivity true false = true := by decide
example : logRepresentativeActivity false false = false := by decide
```

</details>

### [青岛市价格监测条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836)

索引公布日 2010-11-25。

> 第二条　本条例所称价格监测是指价格主管部门依法对重要商品和服务的价格信息进行跟踪、采集、分析、预测、报告、公布和对价格异常波动进行预警的相关活动。

[第 2 条 · 价格监测的定义 · 查看 Lean 形式化](青岛市价格监测条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 价格监测的定义。价格主管部门依法开展重要商品和服务价格信息工作以及对异常波动预警。 -/
def statutoryPriceMonitoring (competentPriceAuthority legallyPerformed
    importantGoodsOrServices listedInformationWork abnormalPriceWarning : Bool) : Bool :=
  competentPriceAuthority && legallyPerformed &&
    ((importantGoodsOrServices && listedInformationWork) || abnormalPriceWarning)

theorem otherBodyExcluded (lawful important information warning : Bool) :
    statutoryPriceMonitoring false lawful important information warning = false := rfl

example : statutoryPriceMonitoring true true true true false = true := by decide
example : statutoryPriceMonitoring true false true true false = false := by decide
```

</details>

> 第十三条　价格监测定点单位应当指定专人负责本单位价格信息的采集、整理、报送工作，报送的价格信息应当经本单位负责人审核签字。

[第 13 条 · 定点单位报送 · 查看 Lean 形式化](青岛市价格监测条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定点单位报送。定点单位应指定专人负责采集、整理、报送。报送信息由单位负责人审核签字。 -/
def designatedUnitReporting (staffAssigned headReviewed headSigned : Bool) : Bool :=
  staffAssigned && headReviewed && headSigned

theorem missingSignatureFails : designatedUnitReporting true true false = false := by decide

example : designatedUnitReporting true true true = true := by decide
example : designatedUnitReporting false true true = false := by decide
```

</details>

### [青岛市停车场条例](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359)

索引公布日 2023-01-10，施行日 2023-03-01。

> 第十六条　新建、改建、扩建交通客运换乘站、中小学校、医院以及其他客流集中的公共场所，应当在项目用地范围内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同时交付使用。

[第 16 条 · 客流集中公共场所的落客区 · 查看 Lean 形式化](青岛市停车场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客流集中公共场所的落客区。新改扩建项目的落客区须在用地范围内并同步交付。 -/
def DropoffRequired (publicVenue buildExpandOrAlter : Bool) : Prop :=
  publicVenue = true ∧ buildExpandOrAlter = true

def DropoffCompliant (withinSite simultaneous : Bool) : Prop :=
  withinSite = true ∧ simultaneous = true

theorem dropoff_requirements (venue project withinSite simultaneous : Bool)
    (h : DropoffRequired venue project → DropoffCompliant withinSite simultaneous)
    (hv : venue = true) (hp : project = true) :
    withinSite = true ∧ simultaneous = true :=
  h ⟨hv, hp⟩

example : DropoffCompliant true true := ⟨rfl, rfl⟩
example : ¬ DropoffCompliant true false := by unfold DropoffCompliant; decide
```

</details>

> 第十九条　市、区（市）人民政府采用下列方式支持和鼓励社会力量投资建设停车场：
> （一）新建独立公共停车场的，在不改变用地性质和用途、不减少停车泊位数量的前提下，可以配建不超过总建筑面积百分之二十的附属商业设施；
> （二）在符合规划和相关标准规范的前提下，新建建筑超过配建标准建设的停车泊位建筑面积不计入容积率；在已建成的住宅小区内增加停车场建筑面积的，不增收土地使用权出让金；
> （三）法律、法规规定和政府确定的其他方式。

[第 19 条 · 第一项附属商业面积 · 查看 Lean 形式化](青岛市停车场条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项附属商业面积。独立公共停车场新建时，可在保持用地性质与用途及泊位数的前提下配建不超过总建筑面积百分之二十的附属商业设施。 -/
def CommercialAllowed (independentNew sameNature sameUse keepsSpaces : Bool)
    (commercial total : Nat) : Prop :=
  independentNew = true ∧ sameNature = true ∧ sameUse = true ∧
    keepsSpaces = true ∧ 5 * commercial ≤ total

theorem commercial_limit (a b c d : Bool) (commercial total : Nat)
    (h : CommercialAllowed a b c d commercial total) : 5 * commercial ≤ total :=
  h.2.2.2.2

example : CommercialAllowed true true true true 20 100 := by
  unfold CommercialAllowed; decide
example : ¬ CommercialAllowed true true true true 21 100 := by
  unfold CommercialAllowed; decide
```

</details>

> 第二十八条　下列路段和区域不得设置道路停车泊位：
> （一）快速路主路以及其他交通流量大的城市道路；
> （二）消防车通道、无障碍设施通道、医疗救护通道；
> （三）已建成能够提供充足车位的公共停车场服务半径三百米以内的区域；
> （四）水、电、气等地下管道工作井及其一点五米以内的路段；
> （五）法律、法规禁止机动车临时停放的路段和区域。

[第 28 条 · 第三、四项的距离禁设条件 · 查看 Lean 形式化](青岛市停车场条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三、四项的距离禁设条件。充足公共停车场服务半径三百米内，或者地下管道工作井及其一点五米内，禁止设置道路停车泊位，距离以厘米记。 -/
def DistanceBarsParking (adequate : Bool) (lotCm wellCm : Nat) : Prop :=
  (adequate = true ∧ lotCm ≤ 30000) ∨ wellCm ≤ 150

theorem well_boundary (adequate : Bool) (lotCm : Nat) :
    DistanceBarsParking adequate lotCm 150 := Or.inr (Nat.le_refl 150)

example : DistanceBarsParking true 30000 151 := by unfold DistanceBarsParking; decide
example : ¬ DistanceBarsParking false 30000 151 := by unfold DistanceBarsParking; decide
```

</details>

### [青岛市全民义务植树条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc)

索引公布日 2018-11-30，施行日 2018-11-30。

> 第一条　为了深入开展全民义务植树活动，加快绿化进程，保护和改善生态环境，促进经济和社会发展，根据有关法律、法规的规定，结合本市实际情况，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](青岛市全民义务植树条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。将促进绿化并保护和改善生态环境作为本条所列目的的一个组合。 -/
def greeningAndEnvironment (advancesGreening protectsEnvironment : Bool) : Bool :=
  advancesGreening && protectsEnvironment
theorem greeningAndEnvironmentRule : greeningAndEnvironment true false = false := by decide
example : greeningAndEnvironment true true = true := by decide
example : greeningAndEnvironment false true = false := by decide
```

</details>

> 第三条　本条例所称义务植树是指适龄公民按规定参加无报酬的植树和种草、育苗、林木管护等绿化劳动。
> 本条例所称适龄公民是指十一周岁至六十周岁的男性公民和十一周岁至五十五周岁的女性公民，但丧失劳动能力者除外。

[第 3 条 · 适龄公民 · 查看 Lean 形式化](青岛市全民义务植树条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适龄公民。最低年龄为十一周岁，男性最高六十周岁，女性最高五十五周岁，丧失劳动能力者除外。 -/
def eligibleCitizen (age : Nat) (male unableToWork : Bool) : Bool :=
  !unableToWork && decide (11 ≤ age ∧ age ≤ if male then 60 else 55)
theorem eligibleCitizenRule : eligibleCitizen 60 true false = true := by decide
example : eligibleCitizen 55 false false = true := by decide
example : eligibleCitizen 56 false false = false := by decide
```

</details>

> 第六条　市、区(市)人民政府设立的绿化委员会负责本行政区域义务植树的组织领导工作，其办事机构设在同级人民政府义务植树行政主管部门。
> 市、区(市)义务植树行政主管部门负责本辖区义务植树的管理工作。

[第 6 条 · 绿化委员会职责 · 查看 Lean 形式化](青岛市全民义务植树条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化委员会职责。绿化委员会负责组织领导本行政区域义务植树。 -/
def committeeOrganizes (withinJurisdiction voluntaryTreePlanting : Bool) : Bool :=
  withinJurisdiction && voluntaryTreePlanting
theorem committeeOrganizesRule : committeeOrganizes true false = false := by decide
example : committeeOrganizes true true = true := by decide
example : committeeOrganizes false true = false := by decide
```

</details>

> 第十三条　义务植树所需种苗按照下列规定解决：
> (一)城市公共绿地内义务植树所需种苗，由义务植树行政主管部门负责解决；
> (二)单位用地范围内义务植树所需种苗，由该单位自行解决；
> (三)其他区域的义务植树所需种苗，由林权所有单位负责解决。因绿化任务重，资金困难，确实无力解决全部种苗的，其费用由义务植树行政主管部门申请本级人民政府，由同级财政酌情解决。

[第 13 条 · 公共绿地与单位用地种苗 · 查看 Lean 形式化](青岛市全民义务植树条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共绿地与单位用地种苗。公共绿地由主管部门解决种苗，单位用地由该单位解决。 -/
def departmentSuppliesSeedlings (publicGreenSpace unitLand : Bool) : Bool :=
  publicGreenSpace && !unitLand
theorem departmentSuppliesSeedlingsRule : departmentSuppliesSeedlings true false = true := by decide
example : departmentSuppliesSeedlings true false = true := by decide
example : departmentSuppliesSeedlings false true = false := by decide
```

</details>

> 第十四条　在国有土地上义务栽植的树木(含花草，下同)归土地使用者所有；无土地使用者的，由市、区(市)人民政府依法确定所有权。
> 在集体所有土地上义务栽植的树木，归集体单位所有；另有合同约定的，按合同约定确定所有权。

[第 14 条 · 国有土地树木所有权 · 查看 Lean 形式化](青岛市全民义务植树条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有土地树木所有权。对国有土地上义务栽植且有土地使用者的情形，确定使用者所有。 -/
def landUserOwnsTrees (stateOwnedLand hasLandUser : Bool) : Bool :=
  stateOwnedLand && hasLandUser
theorem landUserOwnsTreesRule : landUserOwnsTrees true false = false := by decide
example : landUserOwnsTrees true true = true := by decide
example : landUserOwnsTrees false true = false := by decide
```

</details>

> 第十六条　义务栽植的树木，由所有权人或者管护责任单位负责养护管理。

[第 16 条 · 养护责任 · 查看 Lean 形式化](青岛市全民义务植树条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养护责任。树木所有权人或者管护责任单位负责养护管理。 -/
def hasMaintenanceDuty (isOwner isMaintenanceUnit : Bool) : Bool :=
  isOwner || isMaintenanceUnit
theorem hasMaintenanceDutyRule : hasMaintenanceDuty true false = true := by decide
example : hasMaintenanceDuty false true = true := by decide
example : hasMaintenanceDuty false false = false := by decide
```

</details>

> 第十七条　在义务植树活动中有下列情况之一的，由人民政府或者绿化委员会予以表彰奖励：
> (一)完成义务植树任务成绩显著的；
> (二)管护树木和造林绿化设施成绩显著的；
> (三)无偿提供义务植树资金或者种苗有突出贡献的；
> (四)有其他突出贡献的。

[第 17 条 · 表彰奖励条件 · 查看 Lean 形式化](青岛市全民义务植树条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励条件。任务完成或管护成绩显著、无偿资助有突出贡献以及其他突出贡献均构成表彰奖励事由。 -/
def qualifiesForCommendation (task care donation other : Bool) : Bool :=
  task || care || donation || other
theorem qualifiesForCommendationRule : qualifiesForCommendation false false true false = true := by decide
example : qualifiesForCommendation false true false false = true := by decide
example : qualifiesForCommendation false false false false = false := by decide
```

</details>

### [青岛市全民健身条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d)

2023年8月25日青岛市人大常委会通过，9月27日山东省人大常委会批准，2024年1月1日起施行。

> 第十四条　新建、改建、扩建居民住宅区，应当按照有关居住区规划设计标准和公共服务设施配套标准，配建体育场地设施。其中，新建居民住宅区应当按照室内人均建筑面积不低于0.1平方米或者室外人均用地不低于0.3平方米的标准配建体育场地设施。
> 住宅项目土地使用权出让时，配建体育场地设施的建设规模和用地指标应当纳入规划条件，设施的建设标准应当纳入建设条件。自然资源和规划、住房城乡建设部门应当按照各自职责，对房地产开发企业落实规划条件和建设条件情况进行监督管理。
> 居民住宅区配建的体育场地设施应当与居民住宅区主体工程同步设计、同步施工、同步投入使用，不得侵占、挪用或者擅自改变用途；未与居民住宅区主体工程同步设计、同步施工的，自然资源和规划部门不予核发建设工程竣工规划核实认可文件。

[第 14 条 · 第一款第二句 · 查看 Lean 形式化](青岛市全民健身条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meets (residents indoor outdoor : Nat) : Prop :=
  0 < residents ∧
    (1000 * residents ≤ indoor ∨ 3000 * residents ≤ outdoor)

theorem outdoor_iff (residents indoor outdoor : Nat) (h : 0 < residents)
    (shortfall : indoor < 1000 * residents) :
    meets residents indoor outdoor ↔ 3000 * residents ≤ outdoor := by
  unfold meets
  omega

-- 100 人，室内 9 平方米，室外 29 平方米。两项都差 1 平方米。
example : ¬ meets 100 90000 290000 := by unfold meets; decide
example : meets 100 90000 300000 ∧ meets 100 100000 0 := by unfold meets; decide
```

</details>

### [青岛市公路路政管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759)

索引公布日 2010-11-25。

> 第九条　在大中型公路桥梁周围二百米、小型公路桥梁周围一百米范围内禁止下列行为:
> (一)采挖砂石、取土、开采地下水、爆破作业 ;
> (二)倾倒废弃物,堆放或者倒运物资,停放船只等;
> (三)其他危及公路、公路桥梁安全和畅通的活动。

[第 9 条 · 公路桥梁法定保护范围内的禁令 · 查看 Lean 形式化](青岛市公路路政管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路桥梁法定保护范围内的禁令。在条列尺寸桥梁的保护范围内禁止危及桥梁安全畅通的活动 -/
def bridgeProtectionActivityBan (insideStatutoryBridgeProtectionArea listedForbiddenActivity jeopardizesSafePassage : Bool) : Bool :=
  insideStatutoryBridgeProtectionArea && (listedForbiddenActivity || jeopardizesSafePassage)

theorem bridgeProtectionActivityBanBoundary :
    bridgeProtectionActivityBan true true true = true ∧ bridgeProtectionActivityBan false true true = false := by decide

example : bridgeProtectionActivityBan true true true = true := by decide
example : bridgeProtectionActivityBan false true true = false := by decide
```

</details>

> 第十五条　在公路上从事施工作业、公路养护作业时,应当在施工路段两端设置明显的施工、警告标志。
> 进行施工需要车辆绕行的,应当在绕行路口设置标志;不能绕行的,必须修建临时道路,保证车辆和行人通行。需要封闭公路的,应当经公路管理机构和公安机关批准。

[第 15 条 · 施工作业绕行与封路 · 查看 Lean 形式化](青岛市公路路政管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工作业绕行与封路。需绕行且可绕行时在路口设标志，不能绕行时修建临时道路并保障车辆与行人通行。 -/
def DetourCompliant (needsDetour canDetour marked temporary vehicles pedestrians : Bool) :
    Prop :=
  (needsDetour = true ∧ canDetour = true → marked = true) ∧
  (needsDetour = true ∧ canDetour = false →
    temporary = true ∧ vehicles = true ∧ pedestrians = true)

theorem temporary_road_required (marked temporary vehicles pedestrians : Bool)
    (h : DetourCompliant true false marked temporary vehicles pedestrians) :
    temporary = true ∧ vehicles = true ∧ pedestrians = true :=
  h.2 ⟨rfl, rfl⟩

example : DetourCompliant true true true false false false := by unfold DetourCompliant; decide
example : ¬ DetourCompliant true false true true true false := by unfold DetourCompliant; decide
```

</details>

> 第二十三条　在公路两侧进行开发建设需在建筑控制区内填土的
> ,填土标高应当低于公路路肩外缘标高,并应当设置独立排水系统、分隔墙带或者将水排入公路边沟。

[第 23 条 · 建筑控制区内填土 · 查看 Lean 形式化](青岛市公路路政管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑控制区内填土。路侧开发填土须低于路肩外缘，并满足三种排水或分隔方式之一。 -/
def FillCompliant (fill shoulder : Nat) (independent wall ditch : Bool) : Prop :=
  fill < shoulder ∧ (independent = true ∨ wall = true ∨ ditch = true)

theorem shoulder_height_excluded (height : Nat) (a b c : Bool) :
    ¬ FillCompliant height height a b c := fun h => Nat.lt_irrefl height h.1

example : FillCompliant 4 5 false false true := by unfold FillCompliant; decide
example : ¬ FillCompliant 4 5 false false false := by unfold FillCompliant; decide
```

</details>

> 第三十七条　违反本条例规定,对公路路产造成损害的,应当承担赔偿责任,赔偿标准按有关规定执行;无规定标准的,按照重置价赔偿损失。

[第 37 条 · 路产损害赔偿计价 · 查看 Lean 形式化](青岛市公路路政管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 路产损害赔偿计价。违法损坏路产时，有规定标准按规定标准计价，缺少标准以重置价计赔。 -/
def RoadDamages (violation damage : Bool) (standard : Option Nat) (replacement : Nat) :
    Option Nat :=
  if violation && damage then some (standard.getD replacement) else none

theorem replacement_without_standard (replacement : Nat) :
    RoadDamages true true none replacement = some replacement := rfl

example : RoadDamages true true (some 100) 300 = some 100 := rfl
example : RoadDamages true false none 300 ≠ some 300 := by decide
```

</details>

### [青岛市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142)

索引公布日 2016-05-26。

> 第八条　犬只出生满三个月或者免疫间隔期满的，养犬人应当携犬只到兽医主管部门确定的狂犬病定点免疫单位接种狂犬病疫苗。
> 狂犬病定点免疫单位应当对达到免疫条件的犬只注射狂犬病疫苗，发放免疫登记卡并加施免疫电子标识。
> 犬用狂犬病疫苗实行免费。犬只免疫注射以及免疫登记卡、电子标识等费用由养犬人承担。

[第 8 条 · 免费项目和养犬人费用责任 · 查看 Lean 形式化](青岛市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免费项目和养犬人费用责任。犬用狂犬病疫苗免费，注射、登记卡和电子标识等费用由养犬人承担 -/
def dogImmunizationCosts (dogKeeper administrationFee registrationCardFee electronicIdentificationFee vaccinePrice : Bool) : Bool :=
  dogKeeper && (administrationFee || registrationCardFee || electronicIdentificationFee) && !vaccinePrice

theorem dogImmunizationCostsBoundary :
    dogImmunizationCosts true true true true false = true ∧ dogImmunizationCosts true true true true true = false := by decide

example : dogImmunizationCosts true true true true false = true := by decide
example : dogImmunizationCosts true true true true true = false := by decide
```

</details>

### [青岛市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5)

索引公布日 2018-11-30，施行日 2018-11-30。

> 第四十七条　养老机构设立的医疗机构，其执业医生、护士、康复医师等专业技术人员，在执业资格、注册考核、职称评定等方面，享受与社会医疗机构同类专业技术人员相同的待遇。

[第 47 条 · 专业人员同等行政待遇 · 查看 Lean 形式化](青岛市养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业人员同等行政待遇。养老机构所设医疗机构的卫生专业技术人员，在资格、注册考核、职称评定等方面，按社会医疗机构同类岗位待遇。 -/
def qingdaoEldercareProfessionalEquality (eldercareRunMedicalInstitution professionalTechnicalStaff sameQualificationTreatment sameRegistrationAndAssessment sameProfessionalTitleTreatment : Bool) : Bool :=
  !(eldercareRunMedicalInstitution && professionalTechnicalStaff) || (sameQualificationTreatment && sameRegistrationAndAssessment && sameProfessionalTitleTreatment)
theorem qingdaoEldercareProfessionalEqualityRequired (sameQualificationTreatment sameRegistrationAndAssessment sameProfessionalTitleTreatment : Bool) :
    qingdaoEldercareProfessionalEquality true true sameQualificationTreatment sameRegistrationAndAssessment sameProfessionalTitleTreatment = true ↔ sameQualificationTreatment = true ∧ sameRegistrationAndAssessment = true ∧ sameProfessionalTitleTreatment = true := by
  simp [qingdaoEldercareProfessionalEquality, Bool.and_eq_true, and_assoc]
example : qingdaoEldercareProfessionalEquality true true true true true = true := by decide
example : qingdaoEldercareProfessionalEquality true true false true true = false := by decide
```

</details>

### [青岛市劳动保障监察条例](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24)

索引公布日 2022-01-21，施行日 2022-01-21。

> 第十四条　人力资源和社会保障行政部门对劳务派遣单位和接受以劳务派遣形式用工的单位（以下称用工单位）遵守劳务派遣规定的情况实施监察，依法纠正和查处下列行为：
> （一）劳务派遣单位未与用工单位订立劳务派遣协议的；
> （二）劳务派遣单位和用工单位向被派遣劳动者收取费用的；
> （三）其他违反法律、法规、规章关于劳务派遣规定的行为。

[第 14 条 · 劳务派遣列举违法行为 · 查看 Lean 形式化](青岛市劳动保障监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳务派遣列举违法行为。未签派遣协议、向派遣劳动者收费或存在其他派遣违法时，触发纠正查处。 -/
def DispatchViolation (agreement agencyFee recipientFee otherViolation : Bool) : Prop :=
  agreement = false ∨ agencyFee = true ∨ recipientFee = true ∨ otherViolation = true

theorem receiving_unit_fee (agreement agencyFee otherViolation : Bool) :
    DispatchViolation agreement agencyFee true otherViolation :=
  Or.inr (Or.inr (Or.inl rfl))

example : DispatchViolation false false false false := Or.inl rfl
example : ¬ DispatchViolation true false false false := by unfold DispatchViolation; decide
```

</details>

> 第三十条　对事实清楚、证据确凿、可以当场处理的劳动保障违法行为，劳动保障监察人员有权当场予以制止和纠正。

[第 30 条 · 现场制止和纠正 · 查看 Lean 形式化](青岛市劳动保障监察条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现场制止和纠正。违法且事实清楚、证据确凿并可当场处理时，监察员有权当场制止和纠正。 -/
def MayCorrectOnsite (violation clearFacts solidEvidence onsite : Bool) : Prop :=
  violation = true ∧ clearFacts = true ∧ solidEvidence = true ∧ onsite = true

theorem onsite_handling_needed (violation clearFacts solidEvidence : Bool) :
    ¬ MayCorrectOnsite violation clearFacts solidEvidence false :=
  fun h => Bool.noConfusion h.2.2.2

example : MayCorrectOnsite true true true true := ⟨rfl, rfl, rfl, rfl⟩
example : ¬ MayCorrectOnsite true true false true := by unfold MayCorrectOnsite; decide
```

</details>

> 第四十一条　劳动者与用人单位就克扣或者无故拖欠工资报酬的具体数额、实际支付工资低于本市最低工资标准的差额或者经济补偿金的具体标准存在争议的，用人单位负有提供工资支付凭证等证据的义务。用人单位拒绝提供或者逾期不能提供证据的，人力资源和社会保障行政部门可以根据投诉材料及调查情况认定事实，并责令用人单位限期支付。

[第 41 条 · 工资和补偿争议举证 · 查看 Lean 形式化](青岛市劳动保障监察条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工资和补偿争议举证。三类数额或标准争议触发用人单位举证义务。拒绝或逾期不能提供的，行政部门可以依投诉材料和调查认定事实并责令限期支付。 -/
def EmployerEvidenceDue (withheld minimumGap compensation : Bool) : Prop :=
  withheld = true ∨ minimumGap = true ∨ compensation = true

def MayDetermineAndOrder (withheld minimumGap compensation refused overdue : Bool) : Prop :=
  EmployerEvidenceDue withheld minimumGap compensation ∧ (refused = true ∨ overdue = true)

theorem overdue_minimum_wage_evidence (withheld compensation : Bool) :
    MayDetermineAndOrder withheld true compensation false true :=
  ⟨Or.inr (Or.inl rfl), Or.inr rfl⟩

example : MayDetermineAndOrder false false true true false := ⟨Or.inr (Or.inr rfl), Or.inl rfl⟩
example : ¬ MayDetermineAndOrder true false false false false := by
  unfold MayDetermineAndOrder EmployerEvidenceDue; decide
```

</details>

### [青岛市古树名木保护管理办法](https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b)

索引公布日 2020-03-26，施行日 2020-03-26。

> 第一条　古树名木是国家的宝贵财富。为加强对古树名木的保护管理,根据国家法律、法规的有关规定,结合本市的实际情况,制定本办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](青岛市古树名木保护管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。将古树名木的保护与管理作为办法目的。 -/
def protectsAndManages (protectsTrees managesTrees : Bool) : Bool :=
  protectsTrees && managesTrees
theorem protectsAndManagesRule : protectsAndManages true false = false := by decide
example : protectsAndManages true true = true := by decide
example : protectsAndManages false true = false := by decide
```

</details>

> 第二条　市人民政府的园林和林业管理部门（以下称市古树名木管理部门），是保护管理古树名木的主管机关。
> 区（市）古树名木保护管理、监督检查职责由区（市）人民政府确定的部门（以下称区（市）古树名木管理部门）负责。

[第 2 条 · 区市主管部门 · 查看 Lean 形式化](青岛市古树名木保护管理办法.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区市主管部门。区市政府确定的部门负责本级保护管理、监督检查。 -/
def districtHasSupervision (designatedByDistrict districtLevel : Bool) : Bool :=
  designatedByDistrict && districtLevel
theorem districtHasSupervisionRule : districtHasSupervision true false = false := by decide
example : districtHasSupervision true true = true := by decide
example : districtHasSupervision false true = false := by decide
```

</details>

> 第三条　本办法所称古树,是指树龄在百年以上的树木;名木,是指树种珍贵、树形奇特、在国内外及本市稀有的以及具有历史纪念意义、重要科研价值或在风景点起重要点缀作用的树木。

[第 3 条 · 古树定义 · 查看 Lean 形式化](青岛市古树名木保护管理办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树定义。树龄一百年以上的树木属于古树。 -/
def isAncientTree (age : Nat) : Bool :=
  decide (100 ≤ age)
theorem isAncientTreeRule : isAncientTree 100 = true := by decide
example : isAncientTree 101 = true := by decide
example : isAncientTree 99 = false := by decide
```

</details>

> 第四条　凡树龄在三百年以上,以及特别珍贵、稀有,或具有特殊科研价值、历史纪念意义和点缀作用的,为一级古树名木;其余的,为二级古树名木。

[第 4 条 · 一级古树名木 · 查看 Lean 形式化](青岛市古树名木保护管理办法.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级古树名木。树龄三百年以上或具有条文所列其他一级条件的，属于一级。 -/
def isFirstGrade (age : Nat) (qualifyingDistinction : Bool) : Bool :=
  decide (300 ≤ age) || qualifyingDistinction
theorem isFirstGradeRule : isFirstGrade 300 false = true := by decide
example : isFirstGrade 100 true = true := by decide
example : isFirstGrade 299 false = false := by decide
```

</details>

> 第七条　在机关、部队、团体、学校、企事业单位及寺庙用地范围内的古树名木,由所在单位负责养护;
> 在铁路、公路、水库以及公园用地范围内的古树名木,由各该单位负责养护;
> 在私人宅院的古树名木,由指定的具体宅院使用者负责养护;
> 在上述范围以外的古树名木,分别由所在地的街道办事处和乡(镇)人民政府负责组织养护。

[第 7 条 · 私人宅院养护责任 · 查看 Lean 形式化](青岛市古树名木保护管理办法.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 私人宅院养护责任。私人宅院内由指定的具体宅院使用者承担养护。 -/
def courtyardUserMaintains (privateCourtyard designatedUser : Bool) : Bool :=
  privateCourtyard && designatedUser
theorem courtyardUserMaintainsRule : courtyardUserMaintains true false = false := by decide
example : courtyardUserMaintains true true = true := by decide
example : courtyardUserMaintains false true = false := by decide
```

</details>

> 第八条　负责养护古树名木的单位和个人,须按照市古树名木管理部门制定的技术规范和具体养护方案进行养护、管理,确保古树名木的正常生长。
> 古树名木受害或长势衰弱,养护单位和个人须立即报告所在区（市）古树名木管理部门进行治理、复壮。
> 对已死亡的古树名木,须经市古树名木管理部门确认,查明原因、明确责任并予以注销登记后,
> 方可进行处理。

[第 8 条 · 死亡古树名木处理前置程序 · 查看 Lean 形式化](青岛市古树名木保护管理办法.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 死亡古树名木处理前置程序。确认死亡、查明原因、明确责任、注销登记后方可处理。 -/
def mayDisposeOfDeadTree (confirmed causeIdentified responsibilityAssigned deregistered : Bool) : Bool :=
  confirmed && causeIdentified && responsibilityAssigned && deregistered
theorem mayDisposeOfDeadTreeRule : mayDisposeOfDeadTree true true true false = false := by decide
example : mayDisposeOfDeadTree true true true true = true := by decide
example : mayDisposeOfDeadTree false true true true = false := by decide
```

</details>

> 第十四条　古树名木已受害或衰萎,其养护单位或个人未报告,导致死亡的,对单位罚款一千元至二千元;对个人罚款一百元至二百元。
> 擅自处理已死亡古树名木的,罚款一千元至五千元。

[第 14 条 · 擅自处理死亡古树名木罚款 · 查看 Lean 形式化](青岛市古树名木保护管理办法.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自处理死亡古树名木罚款。对擅自处理情形，罚款为一千元至五千元。 -/
def unauthorizedDisposalFine (amount : Nat) : Bool :=
  decide (1000 ≤ amount ∧ amount ≤ 5000)
theorem unauthorizedDisposalFineRule : unauthorizedDisposalFine 1000 = true := by decide
example : unauthorizedDisposalFine 5000 = true := by decide
example : unauthorizedDisposalFine 5001 = false := by decide
```

</details>

> 第十六条　破坏古树名木及其标志、保护设施,违反《中华人民共和国治安管理处罚法》的,由公安机关给予治安处罚;构成犯罪的,由司法机关依法追究刑事责任。

[第 16 条 · 行政责任归属 · 查看 Lean 形式化](青岛市古树名木保护管理办法.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政责任归属。破坏相关对象且违反治安管理处罚法的，由公安机关给予治安处罚。 -/
def publicSecurityPenalty (damagedProtectedObject violatedPublicSecurityLaw : Bool) : Bool :=
  damagedProtectedObject && violatedPublicSecurityLaw
theorem publicSecurityPenaltyRule : publicSecurityPenalty true false = false := by decide
example : publicSecurityPenalty true true = true := by decide
example : publicSecurityPenalty false true = false := by decide
```

</details>

### [青岛市地下空间开发利用管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27)

索引公布日 2020-06-12，施行日 2020-07-01。

> 第二条　本市行政区域内地下空间的开发利用以及相关管理活动，适用本条例。
> 法律、法规对国防、人民防空、防灾减灾、文物保护、矿产资源、地下管线、轨道交通等涉及的地下空间开发利用另有规定的，从其规定。

[第 2 条 · 属地适用及特别规定 · 查看 Lean 形式化](青岛市地下空间开发利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地适用及特别规定。本市区域内地下空间开发利用及相关管理适用本条例；法律法规另有规定的从其规定。 -/
inductive UndergroundRule where
  | outsideScope | municipalOrdinance | specificProvision
  deriving DecidableEq

def undergroundRule (inCity coveredActivity otherProvision : Bool) : UndergroundRule :=
  if inCity && coveredActivity then
    if otherProvision then .specificProvision else .municipalOrdinance
  else .outsideScope

theorem specificProvisionTakesPriority :
    undergroundRule true true true = .specificProvision := rfl

example : undergroundRule true true false = .municipalOrdinance := by decide
example : undergroundRule false true true = .outsideScope := by decide
```

</details>

> 第二十一条　地下空间建设项目的工程设计、施工图设计，应当满足人民防空、消防、抗震、防渗漏、防洪排涝、防止地质灾害、防治环境污染以及设施运行、维护等方面的要求，使用功能与出入口设计应当与地上建设相衔接。

[第 21 条 · 设计衔接 · 查看 Lean 形式化](青岛市地下空间开发利用管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设计衔接。地下空间使用功能与出入口设计应和地上建设衔接。 -/
def undergroundDesignLinked (functionLinked entranceDesignLinked : Bool) : Bool :=
  functionLinked && entranceDesignLinked

theorem missingEntranceLinkFails : undergroundDesignLinked true false = false := by decide

example : undergroundDesignLinked true true = true := by decide
example : undergroundDesignLinked false true = false := by decide
```

</details>

> 第二十九条　地下空间的产权人、使用人以及其他负有管理维护责任的单位和个人（以下统称地下空间管理维护人），应当按照规定对地下空间进行日常管理和维护，保障公共连通通道及出入口的畅通，保持消防、报警、通风、照明、监控、通信、无障碍、人民防空等设施正常运行，规范设置地下空间的标识和指引，并配合城市基础设施维护单位对相关设施进行日常维护保养。

[第 29 条 · 管理维护与标识 · 查看 Lean 形式化](青岛市地下空间开发利用管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理维护与标识。产权人、使用人和其他负管理维护责任者应规范设置地下空间的标识和指引。 -/
def signageDuty (owner user otherwiseResponsible : Bool) : Bool :=
  owner || user || otherwiseResponsible

theorem ownershipTriggersSignageDuty : signageDuty true false false = true := by decide

example : signageDuty false false true = true := by decide
example : signageDuty false false false = false := by decide
```

</details>

> 第三十四条　对违反本条例规定的行为，有关规划、土地、消防、人民防空、建设工程等法律、法规已规定法律责任的，适用其规定。

[第 34 条 · 适用既有法律责任 · 查看 Lean 形式化](青岛市地下空间开发利用管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用既有法律责任。行为违反本条例且相关法律、法规已经规定法律责任时，适用其规定。 -/
def appliesExistingLiability (violatesOrdinance liabilityAlreadySpecified : Bool) : Bool :=
  violatesOrdinance && liabilityAlreadySpecified

theorem absenceOfExistingLiability :
    appliesExistingLiability true false = false := by decide

example : appliesExistingLiability true true = true := by decide
example : appliesExistingLiability false true = false := by decide
```

</details>

### [青岛市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd)

索引公布日 2017-12-01，施行日 2017-12-01。

> 第十四条　在城市总体规划确定的中心城区范围内的镇，不再单独编制镇总体规划。
> 在城市、镇总体规划确定的规划区范围内的村庄，不再单独编制村庄规划。

[第 14 条 · 镇村规划归入上位总体规划 · 查看 Lean 形式化](青岛市城乡规划条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 镇村规划归入上位总体规划。中心城区内镇不单编总体规划，城市镇规划区内村不单编村庄规划 -/
def separatePlanningElimination (town insideDesignatedCentralCity village insideCityOrTownPlanningArea : Bool) : Bool :=
  (town && insideDesignatedCentralCity) || (village && insideCityOrTownPlanningArea)

theorem separatePlanningEliminationBoundary :
    separatePlanningElimination true true true true = true ∧ separatePlanningElimination true false true false = false := by decide

example : separatePlanningElimination true true true true = true := by decide
example : separatePlanningElimination true false true false = false := by decide
```

</details>

> 第五十九条　历史建筑所有权人无力承担维护和修缮责任时，经双方协商同意，市人民政府可以委托专门机构按照市场评估价格，置换或者收购历史建筑，并依法实施保护。

[第 59 条 · 历史建筑置换或收购 · 查看 Lean 形式化](青岛市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑置换或收购。所有权人无力维护修缮且双方协商同意时，可由市政府委托专门机构按市场评估价置换或收购。 -/
def HistoricTransactionAllowed (ownerUnable mutualConsent : Bool)
    (transactionPrice appraisal : Nat) : Prop :=
  ownerUnable = true ∧ mutualConsent = true ∧ transactionPrice = appraisal

theorem consent_for_historic_acquisition (unable consent : Bool) (price appraisal : Nat)
    (h : HistoricTransactionAllowed unable consent price appraisal) : consent = true :=
  h.2.1

example : HistoricTransactionAllowed true true 120 120 := ⟨rfl, rfl, rfl⟩
example : ¬ HistoricTransactionAllowed true true 119 120 := by
  unfold HistoricTransactionAllowed; decide
```

</details>

> 第七十条　任何单位和个人有权就涉及其利害关系的建设活动是否符合规划要求，向城乡规划主管部门查询或者查阅经批准的城乡规划。依法不得公开的内容除外。

[第 70 条 · 利害关系人的规划查询 · 查看 Lean 形式化](青岛市城乡规划条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利害关系人的规划查询。查询建设活动是否符合规划或查阅批准规划，须与本人有利害关系且内容可以依法公开。 -/
def MayAccessPlanning (interested relevantRequest legallyConfidential : Bool) : Prop :=
  interested = true ∧ relevantRequest = true ∧ legallyConfidential = false

theorem nondisclosure_exception (interested relevantRequest : Bool) :
    ¬ MayAccessPlanning interested relevantRequest true := fun h => Bool.noConfusion h.2.2

example : MayAccessPlanning true true false := ⟨rfl, rfl, rfl⟩
example : ¬ MayAccessPlanning false true false := by unfold MayAccessPlanning; decide
```

</details>

> 第七十七条　建设单位向城乡规划主管部门报审的建设项目设计，不符合规划条件以及相关规划要求的，责令改正；仍不改正的，由城乡规划主管部门处设计费百分之二十以上百分之五十以下罚款。

[第 77 条 · 报审设计违规后的罚款 · 查看 Lean 形式化](青岛市城乡规划条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报审设计违规后的罚款。设计不合规划且责令后仍不改，罚款为设计费百分之二十至百分之五十。 -/
def DesignFineAllowed (noncompliant ordered stillUncorrected : Bool)
    (fee fine : Nat) : Prop :=
  noncompliant = true ∧ ordered = true ∧ stillUncorrected = true ∧
    fee ≤ 5 * fine ∧ 2 * fine ≤ fee

theorem design_fine_ceiling (noncompliant ordered stillUncorrected : Bool) (fee fine : Nat)
    (h : DesignFineAllowed noncompliant ordered stillUncorrected fee fine) :
    2 * fine ≤ fee := h.2.2.2.2

example : DesignFineAllowed true true true 100 50 := by unfold DesignFineAllowed; decide
example : ¬ DesignFineAllowed true true true 100 19 := by unfold DesignFineAllowed; decide
```

</details>

### [青岛市城市公有房产管理暂行办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4)

索引公布日 2010-11-25。

> 第二条　本暂行办法适用于市南区、市北区、四方区、李沧区和各县级市、崂山区、城阳区、黄岛区的城区、建制镇、独立工矿区。

[第 2 条 · 适用区域类型 · 查看 Lean 形式化](青岛市城市公有房产管理暂行办法.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用区域类型。市南市北四方李沧适用办法，条列县级市和其他区仅城区、建制镇独立工矿区适用 -/
def publicPropertyManagementTerritorialScope (listedCentralDistrict listedOutlyingDistrictOrCountyCity urbanArea organizedTown independentIndustrialMiningArea : Bool) : Bool :=
  listedCentralDistrict || (listedOutlyingDistrictOrCountyCity && (urbanArea || organizedTown || independentIndustrialMiningArea))

theorem publicPropertyManagementTerritorialScopeBoundary :
    publicPropertyManagementTerritorialScope true true true true true = true ∧ publicPropertyManagementTerritorialScope false false true true true = false := by decide

example : publicPropertyManagementTerritorialScope true true true true true = true := by decide
example : publicPropertyManagementTerritorialScope false false true true true = false := by decide
```

</details>

> 第三条　公有房产包括：房产经营单位直接管理的国有房产；国家机关、团体、部队、事业单位自管的房产；全民所有制和集体所有制企业单位自管的房产。

[第 3 条 · 公有房产法定范围 · 查看 Lean 形式化](青岛市城市公有房产管理暂行办法.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公有房产法定范围。包括经营单位直管国有房产、条列机关组织单位自管房产和全民集体企业自管房产 -/
def publicRealEstateScope (directlyManagedStateProperty publicInstitutionSelfManaged publicOrCollectiveEnterpriseSelfManaged : Bool) : Bool :=
  directlyManagedStateProperty || publicInstitutionSelfManaged || publicOrCollectiveEnterpriseSelfManaged

theorem publicRealEstateScopeBoundary :
    publicRealEstateScope true true true = true ∧ publicRealEstateScope false false false = false := by decide

example : publicRealEstateScope true true true = true := by decide
example : publicRealEstateScope false false false = false := by decide
```

</details>

> 第八条　房产所有权单位对所管理的房产要做到产权归属清楚，产籍资料完整，全面掌握房产的产权、坐落、结构、面积、设备、用途、完好程度、用地面积及变化情况。

[第 8 条 · 房产所有权单位产籍责任 · 查看 Lean 形式化](青岛市城市公有房产管理暂行办法.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房产所有权单位产籍责任。产权清楚产籍资料完整，掌握条列信息及变化 -/
def propertyOwnerRegisterObligations (propertyOwningEntity clearTitle completeRegistry tracksChanges : Bool) : Bool :=
  propertyOwningEntity && clearTitle && completeRegistry && tracksChanges

theorem propertyOwnerRegisterObligationsBoundary :
    propertyOwnerRegisterObligations true true true true = true ∧ propertyOwnerRegisterObligations true true true false = false := by decide

example : propertyOwnerRegisterObligations true true true true = true := by decide
example : propertyOwnerRegisterObligations true true true false = false := by decide
```

</details>

> 第九条　房产所有权单位和房产经营单位要认真贯彻执行国家颁布的有关房产管理法规、政策，设专管机构或专管人员，经营管理和维修所管房产，接受房管机关的行政管理，并向房管机关报送房产经营管理情况和有关统计资料。

[第 9 条 · 房产管理专责和报送义务 · 查看 Lean 形式化](青岛市城市公有房产管理暂行办法.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房产管理专责和报送义务。所有权或经营单位设专管机构人员、管理维修并接受行政管理，报送情况和统计 -/
def publicPropertyReportingAndAdministration (propertyOwnerEntity operatingEntity designatedManager upkeep oversightAccepted managementAndStatisticsReported : Bool) : Bool :=
  (propertyOwnerEntity || operatingEntity) && designatedManager && upkeep && oversightAccepted && managementAndStatisticsReported

theorem publicPropertyReportingAndAdministrationBoundary :
    publicPropertyReportingAndAdministration true true true true true true = true ∧ publicPropertyReportingAndAdministration true true true true true false = false := by decide

example : publicPropertyReportingAndAdministration true true true true true true = true := by decide
example : publicPropertyReportingAndAdministration true true true true true false = false := by decide
```

</details>

> 第二十条　承租人要求分立承租名义，必须有正当理由，且承租的房屋具备分立承租的条件，方可提出申请，经房产出租单位审查同意后，得以签订新的租赁合同。
> 承租人要求变更承租名义，须经房产出租单位审查同意后，方可办理变更承租名义手续。

[第 20 条 · 第二十条第一款 · 查看 Lean 形式化](青岛市城市公有房产管理暂行办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条第一款。承租人须有正当理由且房屋具备分立承租条件方可提出申请，签订新合同还须出租单位审查同意。 -/
def mayApplyForSplitLease (hasJustification premisesEligible : Bool) : Bool :=
  hasJustification && premisesEligible

def maySignSplitLease (hasJustification premisesEligible lessorApproved : Bool) : Bool :=
  mayApplyForSplitLease hasJustification premisesEligible && lessorApproved

theorem maySignSplitLease_of_eligibleAndApproved
    (hasJustification premisesEligible lessorApproved : Bool)
    (hEligible : mayApplyForSplitLease hasJustification premisesEligible = true)
    (hApproved : lessorApproved = true) :
    maySignSplitLease hasJustification premisesEligible lessorApproved = true := by
  simp [maySignSplitLease, hEligible, hApproved]

example : maySignSplitLease true true true = true := by decide
example : maySignSplitLease true true false = false := by decide
example : maySignSplitLease true false true = false := by decide
```

</details>

> 第二十一条　已出租的公有住宅，经房管机关批准另作他用时，房产出租单位或用房单位须给承租人另行合理安排住房，安排标准比照省、市城市建设拆迁安置办法执行。

[第 21 条 · 出租公有住房改用途的租户安置 · 查看 Lean 形式化](青岛市城市公有房产管理暂行办法.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租公有住房改用途的租户安置。房管机关批准另作他用时，由出租或用房单位对承租人另行合理安排住房 -/
def publicRentalRepurposingTenantRights (publicResidenceAlreadyLeased approvedRepurposing tenant landlordUnit newUserUnit : Bool) : Bool :=
  publicResidenceAlreadyLeased && approvedRepurposing && tenant && (landlordUnit || newUserUnit)

theorem publicRentalRepurposingTenantRightsBoundary :
    publicRentalRepurposingTenantRights true true true true true = true ∧ publicRentalRepurposingTenantRights true true false true true = false := by decide

example : publicRentalRepurposingTenantRights true true true true true = true := by decide
example : publicRentalRepurposingTenantRights true true false true true = false := by decide
```

</details>

> 第二十三条　承租人有下列情形之一者，房产出租单位有权解除租赁合同，收回房屋：
> (一)未经批准将承租的房屋转租、转让他人使用者；
> (二)不按租赁合同规定的用途使用房屋者；
> (三)无正当理由拖欠租金达六个月以上，或将承租的房屋连续闲置一年以上者
> 。
> 4.  房屋的使用和维修

[第 23 条 · 第二十三条第一至三项 · 查看 Lean 形式化](青岛市城市公有房产管理暂行办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条第一至三项。出租单位可因未经批准转租或转让、违反合同约定用途、无正当理由欠租达六个月，或连续闲置达一年而解除合同并收回房屋。 -/
def mayTerminateAndRecover
    (subletOrTransferred approved usedContraryToLease arrearsJustified : Bool)
    (arrearsMonths consecutiveIdleMonths : Nat) : Bool :=
  (subletOrTransferred && !approved) || usedContraryToLease ||
    (!arrearsJustified && decide (6 ≤ arrearsMonths)) ||
    decide (12 ≤ consecutiveIdleMonths)

theorem mayTerminateAndRecover_of_idleTwelveMonths
    (subletOrTransferred approved usedContraryToLease arrearsJustified : Bool)
    (arrearsMonths consecutiveIdleMonths : Nat)
    (hIdle : 12 ≤ consecutiveIdleMonths) :
    mayTerminateAndRecover subletOrTransferred approved usedContraryToLease
      arrearsJustified arrearsMonths consecutiveIdleMonths = true := by
  simp [mayTerminateAndRecover, hIdle]

example : mayTerminateAndRecover false false false false 6 0 = true := by decide
example : mayTerminateAndRecover false false false true 6 11 = false := by decide
example : mayTerminateAndRecover false false false true 0 12 = true := by decide
```

</details>

### [青岛市城市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192)

索引公布日 2020-03-26，施行日 2020-03-26。

> 第六条　地下管线产权单位和依法管理使用地下管线的单位（以下简称地下管线管理维护单位），负责所属地下管线的日常管理和运行维护工作。

[第 6 条 · 所属地下管线的管理维护责任 · 查看 Lean 形式化](青岛市城市地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所属地下管线的管理维护责任。产权单位和依法管理使用单位负责所属管线日常管理和运行维护。 -/
def owesRoutineCare (owner lawfulUser associatedPipeline : Bool) : Bool :=
  (owner || lawfulUser) && associatedPipeline

theorem lawfulUserResponsibleForOwnPipeline (owner : Bool) :
    owesRoutineCare owner true true = true := by simp [owesRoutineCare]

example : owesRoutineCare true false true = true := by decide
example : owesRoutineCare true true false = false := by decide
```

</details>

> 第四十六条　综合管廊本体及其附属设施的养护和运营管理由综合管廊运营管理单位负责，纳入综合管廊的地下管线养护以及日常管理由其管理维护单位负责，另有约定的除外。

[第 46 条 · 综合管廊与入廊管线的默认责任主体 · 查看 Lean 形式化](青岛市城市地下管线管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合管廊与入廊管线的默认责任主体。对管廊本体和附属设施分配运营管理责任，对入廊管线分配养护和日常管理责任。另有约定时交由约定确定。 -/
inductive ManagedAsset where
  | gallery
  | ancillaryFacility
  | enclosedPipeline

inductive ResponsibleParty where
  | galleryOperator
  | pipelineMaintainer
  deriving DecidableEq

def assignedParty (asset : ManagedAsset) (agreement : Option ResponsibleParty) :
    ResponsibleParty :=
  match agreement, asset with
  | some party, _ => party
  | none, .gallery => .galleryOperator
  | none, .ancillaryFacility => .galleryOperator
  | none, .enclosedPipeline => .pipelineMaintainer

theorem enclosedPipelineDefaultResponsibleParty :
    assignedParty .enclosedPipeline none = .pipelineMaintainer := rfl

example : assignedParty .ancillaryFacility none = .galleryOperator := by decide
example : assignedParty .enclosedPipeline (some .galleryOperator) ≠ .pipelineMaintainer := by decide
```

</details>

> 第五十六条　军事专用地下管线、工业企业内自备地下管线管理，按照国家有关规定执行。

[第 56 条 · 工业企业内自备地下管线的规范转介 · 查看 Lean 形式化](青岛市城市地下管线管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业企业内自备地下管线的规范转介。仅建模工业企业内自备地下管线的管理适用国家有关规定。 -/
inductive GoverningRules where
  | national
  deriving DecidableEq

def industrialPipelineReferral (withinIndustrialEnterprise selfProvided : Bool) :
    Option GoverningRules :=
  if withinIndustrialEnterprise && selfProvided then some .national else none

theorem industrialOwnPipelineRefersToNationalRules :
    industrialPipelineReferral true true = some .national := rfl

example : industrialPipelineReferral true true = some .national := by decide
example : industrialPipelineReferral true false = none := by decide
```

</details>

### [青岛市城市节约用水管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe)

索引公布日 2018-11-30，施行日 2018-11-30。

> 第十一条　对用水单位用水计划的考核,以供水单位和用水单位双方确认的实际用水量为准。

[第 11 条 · 全文 · 查看 Lean 形式化](青岛市城市节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。实际用水量须供用双方确认才作考核依据。 -/
def waterUseAssessment11 (unitWaterPlan actualWaterVolume supplierConfirmed userConfirmed : Bool) : Bool := unitWaterPlan && actualWaterVolume && supplierConfirmed && userConfirmed
theorem waterUseAssessment11Positive : waterUseAssessment11 true true true true = true := rfl
example : waterUseAssessment11 true true true true = true := rfl
example : waterUseAssessment11 true true true false = false := rfl
```

</details>

### [青岛市城市风貌保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a)

索引公布日 2014-09-26。

> 第二十条　保护青岛"山海相依"的整体自然地理格局，加强对影响城市空间形态和特色的关键区域、景观轴带、生态廊道等的规划控制。

[第 20 条 · 全文 · 查看 Lean 形式化](青岛市城市风貌保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。保护山海相依格局并对关键区域轴带廊道实施规划控制。 -/
def coastalCityPlanning20 (naturalMountainSeaPattern keyArea landscapeAxis ecologicalCorridor planningControls : Bool) : Bool := naturalMountainSeaPattern && (keyArea || landscapeAxis || ecologicalCorridor) && planningControls
theorem coastalCityPlanning20Positive : coastalCityPlanning20 true false false true true = true := rfl
example : coastalCityPlanning20 true false false true true = true := rfl
example : coastalCityPlanning20 false false false true true = false := rfl
```

</details>

> 第三十五条　保护人文风貌的真实性、完整性和延续性，保持其传统格局、历史风貌和空间尺度。

[第 35 条 · 全文 · 查看 Lean 形式化](青岛市城市风貌保护条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。保持人文风貌真实性完整性延续性及传统格局、尺度。 -/
def humanLandscapeRetention35 (authenticity integrity continuity layoutPreserved historicalAppearance spatialScale : Bool) : Bool := authenticity && integrity && continuity && layoutPreserved && historicalAppearance && spatialScale
theorem humanLandscapeRetention35Positive : humanLandscapeRetention35 true true true true true true = true := rfl
example : humanLandscapeRetention35 true true true true true true = true := rfl
example : humanLandscapeRetention35 true true false true true true = false := rfl
```

</details>

### [青岛市学前教育条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5)

索引公布日 2018-11-30，施行日 2018-11-30。

> 第三十九条　幼儿园的举办实行政府主导、公办为主、民办补充的办学体制，由政府、社会举办者和家庭合理分担教育成本。

[第 39 条 · 政府主导的举办及成本分担体制 · 查看 Lean 形式化](青岛市学前教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府主导的举办及成本分担体制。举办实行政府主导、公办为主、民办补充，政府社会举办者和家庭合理分担成本 -/
def kindergartenGovernanceAndCostAllocation (governmentLeadership publicProvisionPrimary privateProvisionSupplementary sharedEducationCosts : Bool) : Bool :=
  governmentLeadership && publicProvisionPrimary && privateProvisionSupplementary && sharedEducationCosts

theorem kindergartenGovernanceAndCostAllocationBoundary :
    kindergartenGovernanceAndCostAllocation true true true true = true ∧ kindergartenGovernanceAndCostAllocation true true true false = false := by decide

example : kindergartenGovernanceAndCostAllocation true true true true = true := by decide
example : kindergartenGovernanceAndCostAllocation true true true false = false := by decide
```

</details>

### [青岛市实施《中华人民共和国妇女权益保障法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503)

索引公布日 2010-09-29。

> 第三十条　农村中下一代直系亲属全部是女性的家庭及其成员享有与本农村集体经济组织其他成员平等的权益。

[第 30 条 · 全文 · 查看 Lean 形式化](青岛市实施《中华人民共和国妇女权益保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。下一代直系亲属全女性的农村家庭及其成员与集体同等权益。 -/
def ruralFamilyEquality30 (ruralFamilyOrMember nextDirectGenerationAllFemale sameCollectiveMembership : Bool) : Bool := ruralFamilyOrMember && nextDirectGenerationAllFemale && sameCollectiveMembership
theorem ruralFamilyEquality30Positive : ruralFamilyEquality30 true true true = true := rfl
example : ruralFamilyEquality30 true true true = true := rfl
example : ruralFamilyEquality30 true false true = false := rfl
```

</details>

### [青岛市实施《中华人民共和国教师法》若干规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540)

索引公布日 2003-09-26。

> 第二条　本规定适用于本市所辖各级各类学校和其他教育机构(以下统称学校)中专门从事教育教学工作的教师。

[第 2 条 · 人员适用范围 · 查看 Lean 形式化](青岛市实施《中华人民共和国教师法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员适用范围。适用于本市所辖学校及其他教育机构中专门从事教育教学工作的教师。 -/
def teacherRulesApply (localSchoolOrInstitution isTeacher dedicatedTeaching : Bool) : Bool :=
  localSchoolOrInstitution && isTeacher && dedicatedTeaching

theorem dedicatedWorkRequired : teacherRulesApply true true false = false := by decide

example : teacherRulesApply true true true = true := by decide
example : teacherRulesApply false true true = false := by decide
```

</details>

> 第十四条　教师依法享有教龄、教学、班主任、特殊教育、特级教师津(补)贴和其他津(补)贴。

[第 14 条 · 津贴补贴类别 · 查看 Lean 形式化](青岛市实施《中华人民共和国教师法》若干规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 津贴补贴类别。教师依法享有本条所列津贴补贴以及其他依法享有的津贴补贴。 -/
inductive TeacherAllowance where
  | seniority | teaching | homeroom | specialEducation | distinguished | other

def allowanceRecognized (kind : TeacherAllowance)
    (isTeacher legalConditionsSatisfied otherLegallyProvided : Bool) : Bool :=
  isTeacher && legalConditionsSatisfied &&
    (match kind with
      | .other => otherLegallyProvided
      | _ => true)

theorem qualifiedDistinguishedTeacherAllowance (other : Bool) :
    allowanceRecognized .distinguished true true other = true := rfl

example : allowanceRecognized .homeroom true true false = true := by decide
example : allowanceRecognized .other true true false = false := by decide
```

</details>

### [青岛市实施《中华人民共和国民办教育促进法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce)

索引公布日 2017-12-01，施行日 2017-12-01。

> 第二十六条　民办学校的受教育者在升学、就业、评选先进、医疗保险、助学贷款、乘车优惠等方面，享有与同级同类公办学校的受教育者同等的权利。
> 在民办学校接受义务教育的学生，按照规定享有与公办学校同类学生同等标准的免除学杂费待遇。

[第 26 条 · 全文 · 查看 Lean 形式化](青岛市实施《中华人民共和国民办教育促进法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。民办学生享同级同类公办学生所列权利，义务教育同标准免学杂费。 -/
def privateEducationParity26 (privateSchoolStudent sameLevelType equalListedRights compulsoryEducation equalFeeExemption : Bool) : Bool := privateSchoolStudent && sameLevelType && (equalListedRights || (compulsoryEducation && equalFeeExemption))
theorem privateEducationParity26Positive : privateEducationParity26 true true false true true = true := rfl
example : privateEducationParity26 true true false true true = true := rfl
example : privateEducationParity26 true false false true true = false := rfl
```

</details>

### [青岛市实施《中华人民共和国消防法》若干规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40)

索引公布日 2004-05-27。

> 第一条　为预防火灾和减少火灾危害,保护公民人身、公共财产和公民财产安全,维护公共安全,根据《中华人民共和国消防法》和《山东省消防条例》等法律、法规,结合本市实际,制定本规定。

[第 1 条 · 立法目的 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。火灾预防与减少火灾危害是条文所列目的。 -/
def firePreventionPurpose (preventsFire reducesFireHarm : Bool) : Bool :=
  preventsFire && reducesFireHarm
theorem firePreventionPurposeRule : firePreventionPurpose true false = false := by decide
example : firePreventionPurpose true true = true := by decide
example : firePreventionPurpose false true = false := by decide
```

</details>

> 第二条　市人民政府统一领导全市的消防工作,各区(市)及乡镇人民政府负责领导本辖区内的消防工作,街道办事处负责组织、指导、督促本辖区内的单位和个人做好消防工作。
> 市和各区(市)公安机关对本行政区域内的消防工作实施监督管理,并由本级公安消防机构具体实施。
> 公安派出所负责对管区内居民住宅区的管理单位、居民委员会、村民委员会和上级公安机关授权管理的单位履行消防安全职责的情况进行消防监督检查。

[第 2 条 · 区市及乡镇政府领导职责 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区市及乡镇政府领导职责。区市或者乡镇政府负责领导辖区内消防工作。 -/
def localGovernmentLeads (districtOrTownGovernment withinJurisdiction : Bool) : Bool :=
  districtOrTownGovernment && withinJurisdiction
theorem localGovernmentLeadsRule : localGovernmentLeads true false = false := by decide
example : localGovernmentLeads true true = true := by decide
example : localGovernmentLeads false true = false := by decide
```

</details>

> 第三条　交通、建设、规划、卫生、供水、供电、供气、通讯、铁路、港口、民航、林业、园林等部门和单位与公安消防机构应当建立紧急联系网络,确保重大灭火抢险行动的统一调动和指挥。

[第 3 条 · 部门联络义务 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门联络义务。列明部门或单位应与公安消防机构建立紧急联络。 -/
def emergencyLiaisonDuty (listedDepartmentOrUnit counterpartyIsFireAgency : Bool) : Bool :=
  listedDepartmentOrUnit && counterpartyIsFireAgency
theorem emergencyLiaisonDutyRule : emergencyLiaisonDuty true false = false := by decide
example : emergencyLiaisonDuty true true = true := by decide
example : emergencyLiaisonDuty false true = false := by decide
```

</details>

> 第四条　城市新区建设和旧城改造,应当按照城市消防专业规划的要求,同时建设消防站和其他公共消防设施。

[第 4 条 · 公共设施配套规划 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施配套规划。新区建设和旧城改造均适用消防专业规划下的配套建设要求。 -/
def fireFacilityPlanningApplies (newDistrictConstruction oldDistrictRenewal : Bool) : Bool :=
  newDistrictConstruction || oldDistrictRenewal
theorem fireFacilityPlanningAppliesRule : fireFacilityPlanningApplies true false = true := by decide
example : fireFacilityPlanningApplies false true = true := by decide
example : fireFacilityPlanningApplies false false = false := by decide
```

</details>

> 第七条　按照国家规定需要进行消防设计的新建、改建、扩建、内部装修工程项目和改变原建筑用途、变更消防设计的,建设单位应当将消防设计图纸及有关资料报送公安消防机构审核。未经审核或审核不合格的,建设行政主管部门和其他有关部门不得发给施工许可证和再装修许可证,建设单位不得施工。
> 建筑工程竣工后,须经公安消防机构消防验收合格,方可投入使用。

[第 7 条 · 竣工工程投入使用 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工工程投入使用。已竣工的工程应经验收合格方可投入使用。 -/
def mayPutBuildingIntoUse (constructionComplete passedFireAcceptance : Bool) : Bool :=
  constructionComplete && passedFireAcceptance
theorem mayPutBuildingIntoUseRule : mayPutBuildingIntoUse true false = false := by decide
example : mayPutBuildingIntoUse true true = true := by decide
example : mayPutBuildingIntoUse false true = false := by decide
```

</details>

> 第九条　凡按规定应当设置自动消防设施的建筑工程,其建设单位、施工单位、消防产品供货单位应当与公安消防机构签订建筑自动消防工程责任书,明确各方在建筑消防设施建设中的责任。

[第 9 条 · 责任书签订义务 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任书签订义务。按规定应设置自动消防设施的工程，其所列参与单位负有签订责任书义务。 -/
def mustSignResponsibilityStatement (facilitiesRequired listedParticipant : Bool) : Bool :=
  facilitiesRequired && listedParticipant
theorem mustSignResponsibilityStatementRule : mustSignResponsibilityStatement true false = false := by decide
example : mustSignResponsibilityStatement true true = true := by decide
example : mustSignResponsibilityStatement false true = false := by decide
```

</details>

> 第十条　建筑物和构筑物的自动消防设施应当与城市火灾自动报警监控系统联网。建筑物、构筑物的产权人、使用人和管理单位应当落实自动消防设施的管理和值班人员,保证自动消防设施的正常使用。

[第 10 条 · 管理和值班人员 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理和值班人员。产权人、使用人或者管理单位应当落实管理和值班人员。 -/
def hasFireStaffingDuty (ownerOrUser managementEntity : Bool) : Bool :=
  ownerOrUser || managementEntity
theorem hasFireStaffingDutyRule : hasFireStaffingDuty true false = true := by decide
example : hasFireStaffingDuty false true = true := by decide
example : hasFireStaffingDuty false false = false := by decide
```

</details>

> 第十一条　高层建筑、地下工程、大型商场、室内公共娱乐场所等人员密集场所及易燃易爆场所应按规定配备宾客避难自救器具,制定灭火、应急、疏散方案并每年至少组织一次消防演练。

[第 11 条 · 消防演练频次 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防演练频次。所列场所每年至少组织一次消防演练。 -/
def annualDrillRequirementMet (drillCount : Nat) : Bool :=
  decide (1 ≤ drillCount)
theorem annualDrillRequirementMetRule : annualDrillRequirementMet 0 = false := by decide
example : annualDrillRequirementMet 1 = true := by decide
example : annualDrillRequirementMet 0 = false := by decide
```

</details>

> 第十二条　单位法定代表人是本单位消防安全第一责任人,对本单位防火安全负责。
> 两个以上单位共有或共同使用的建筑物,产权人、共同使用人和管理单位必须组成消防领导组织,确定消防安全第一责任人,对该建筑物的消防安全负责。

[第 12 条 · 共用建筑领导组织 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共用建筑领导组织。两个以上单位共有或共同使用时，应组成消防领导组织。 -/
def needsJointFireLeadership (unitCount : Nat) : Bool :=
  decide (2 ≤ unitCount)
theorem needsJointFireLeadershipRule : needsJointFireLeadership 2 = true := by decide
example : needsJointFireLeadership 3 = true := by decide
example : needsJointFireLeadership 1 = false := by decide
```

</details>

> 第十三条　居民委员会、村民委员会和居民住宅区管理单位负责管区内居民的日常防火工作,应当对居民进行经常性防火宣传教育,开展防火检查。
> 居民应当遵守电气、燃气安全使用规定和室内装修防火安全规定,不得在住宅内储存易燃易爆物品,楼梯、走道、安全出口等部位不得擅自封闭和堆放物品。提倡居民家庭配备小型灭火器。

[第 13 条 · 日常防火管理 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 日常防火管理。居委会、村委会和居民住宅区管理单位负责日常防火工作。 -/
def hasResidentialFireDuty (residentsOrVillageCommittee residentialManagementUnit : Bool) : Bool :=
  residentsOrVillageCommittee || residentialManagementUnit
theorem hasResidentialFireDutyRule : hasResidentialFireDuty true false = true := by decide
example : hasResidentialFireDuty false true = true := by decide
example : hasResidentialFireDuty false false = false := by decide
```

</details>

> 第十五条　年生产总值超过亿元的乡镇、村和火灾危险性较大、距公安消防站较远的中型企业,可以建立专(兼)职消防组织。

[第 15 条 · 乡镇或村设立消防组织 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇或村设立消防组织。乡镇和村年生产总值超过一亿元，可以建立专职或兼职消防组织。 -/
def mayFormVillageFireOrganization (townOrVillage : Bool) (annualOutput : Nat) : Bool :=
  townOrVillage && decide (100000000 < annualOutput)
theorem mayFormVillageFireOrganizationRule : mayFormVillageFireOrganization true 100000000 = false := by decide
example : mayFormVillageFireOrganization true 100000001 = true := by decide
example : mayFormVillageFireOrganization false 100000001 = false := by decide
```

</details>

> 第十六条　单位的法定代表人或负责人应当接受消防培训。
> 进行电焊、气焊等具有火灾危险性的作业人员和自动消防设施的操作人员,应当持证上岗,并严格遵守消防安全操作规程。

[第 16 条 · 负责人培训 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负责人培训。单位法定代表人或者负责人应接受消防培训。 -/
def requiresFireTraining (legalRepresentative unitHead : Bool) : Bool :=
  legalRepresentative || unitHead
theorem requiresFireTrainingRule : requiresFireTraining true false = true := by decide
example : requiresFireTraining false true = true := by decide
example : requiresFireTraining false false = false := by decide
```

</details>

> 第十七条　公安消防机构在对具有火灾危险性的场所定期检查时,被检查单位应当提供电气设备、设施的消防安全检测报告。
> 高层宾馆饭店和具有火灾危险性的其他餐饮场所的厨房油气烟道,应当由专业防火清理单位定期清理。
> 在具有火灾危险性的场所设置固定火源或明火作业,应当事先经本单位负责消防安全的部门审批。

[第 17 条 · 例行检查材料 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 例行检查材料。公安消防机构定期检查有火灾危险性场所时，被检查单位应提供消防安全检测报告。 -/
def mustProvideFireReport (periodicFireInspection fireHazardPremises : Bool) : Bool :=
  periodicFireInspection && fireHazardPremises
theorem mustProvideFireReportRule : mustProvideFireReport true false = false := by decide
example : mustProvideFireReport true true = true := by decide
example : mustProvideFireReport false true = false := by decide
```

</details>

> 第十八条　设置民用燃气代灌点、柴油经营点、燃气车加气站及流动加油车等,必须经当地公安消防机构审查合格后,方可办理其他有关手续。
> 单位和个人不得倾倒液化石油气残液、不得擅自倒灌液化石油气和在公共场所使用可燃性气体填充的气球。

[第 18 条 · 消防审查程序 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防审查程序。列明的供油供气经营点等应经当地公安消防机构审查合格，方可办理其他手续。 -/
def mayProceedWithOtherFormalities (listedOperation passedLocalFireReview : Bool) : Bool :=
  listedOperation && passedLocalFireReview
theorem mayProceedWithOtherFormalitiesRule : mayProceedWithOtherFormalities true false = false := by decide
example : mayProceedWithOtherFormalities true true = true := by decide
example : mayProceedWithOtherFormalities false true = false := by decide
```

</details>

> 第二十八条　对责令停产停业、停止使用、停止施工等处罚拒不执行的,由公安消防机构予以查封。
> 责令停产停业,对经济和社会生活影响较大的,由公安消防机构报请当地人民政府依法决定,由公安消防机构执行。

[第 28 条 · 重大影响的停产停业决定 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大影响的停产停业决定。责令停产停业对经济和社会生活影响较大的，应报请当地人民政府决定。 -/
def requiresGovernmentDecision (suspendsBusinessOrProduction majorEconomicSocialImpact : Bool) : Bool :=
  suspendsBusinessOrProduction && majorEconomicSocialImpact
theorem requiresGovernmentDecisionRule : requiresGovernmentDecision true false = false := by decide
example : requiresGovernmentDecision true true = true := by decide
example : requiresGovernmentDecision false true = false := by decide
```

</details>

> 第二十九条　当事人对公安消防机构的行政处罚决定不服,可以依法申请行政复议。当事人不服复议决定,或复议机关逾期不作决定,可依法向人民法院提起诉讼。
> 当事人逾期不申请行政复议,也不提起诉讼,又不履行行政处罚决定的,由作出处罚决定的机关依法强制执行或申请人民法院强制执行。

[第 29 条 · 复议后的行政诉讼 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L186)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 复议后的行政诉讼。当事人不服复议决定或复议机关逾期不作决定，可以依法提起行政诉讼。 -/
def mayLitigateAfterReconsideration (disputesReconsiderationDecision decisionOverdue : Bool) : Bool :=
  disputesReconsiderationDecision || decisionOverdue
theorem mayLitigateAfterReconsiderationRule : mayLitigateAfterReconsideration true false = true := by decide
example : mayLitigateAfterReconsideration false true = true := by decide
example : mayLitigateAfterReconsideration false false = false := by decide
```

</details>

> 第三十条　公安消防机构工作人员在消防工作中滥用职权,玩忽职守,徇私舞弊,索贿受贿的,由有关部门给予行政处分;构成犯罪的,依法追究刑事责任。

[第 30 条 · 行政处分 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L198)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处分。在消防工作中实施所列滥权、失职等行为的公安消防机构工作人员，由有关部门给予行政处分。 -/
def administrativeDisciplineApplies (fireAgencyStaff listedMisconductInFireWork : Bool) : Bool :=
  fireAgencyStaff && listedMisconductInFireWork
theorem administrativeDisciplineAppliesRule : administrativeDisciplineApplies true false = false := by decide
example : administrativeDisciplineApplies true true = true := by decide
example : administrativeDisciplineApplies false true = false := by decide
```

</details>

> 第三十一条　本规定自公布之日起施行。

[第 31 条 · 何时开始施行 · 查看 Lean 形式化](青岛市实施《中华人民共和国消防法》若干规定.lean#L209)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。自2004年5月27日起施行，按档案日期验证起点及前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFireRules (day : Nat) : Bool :=
  decide (20040527 ≤ day)
theorem effectiveFireRulesRule : effectiveFireRules 20040527 = true := by decide
example : effectiveFireRules 20040527 = true := by decide
example : effectiveFireRules 20040526 = false := by decide
```

</details>

### [青岛市实施《中华人民共和国献血法》若干规定](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c)

索引公布日 2020-01-15，施行日 2020-04-01。

> 第四条　血站是采集、提供临床用血的机构，是不以营利为目的的公益性组织，负责血液的采集、储存、分离、检验和供应等工作，保障采血、供血安全。

[第 4 条 · 血站组织性质 · 查看 Lean 形式化](青岛市实施《中华人民共和国献血法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 血站组织性质。血站是不以营利为目的的公益性组织。 -/
def stationOrganizationalStatus (publicBenefit forProfit : Bool) : Bool :=
  publicBenefit && !forProfit

theorem profitPurposeExcluded (publicBenefit : Bool) :
    stationOrganizationalStatus publicBenefit true = false := by
  simp [stationOrganizationalStatus]

example : stationOrganizationalStatus true false = true := by decide
example : stationOrganizationalStatus false false = false := by decide
```

</details>

> 第十五条　在本市献血的献血者，献血量累计满一千毫升的（一个治疗量的机采成分血按照八百毫升全血折算）,本人可以终身免费使用临床用血;献血量累计不满一千毫升的,本人可以累计免费使用献血量五倍的临床用血。
> 献血者的配偶、父母、配偶的父母、子女、子女的配偶、兄弟姐妹、祖父母、外祖父母（以下简称亲属），可以合并累计免费使用与献血者献血量相等的临床用血。
> 本条所称的献血量不含献血者以各种名义向社会捐出的献血量。

[第 15 条 · 免费用血资格与额度 · 查看 Lean 形式化](青岛市实施《中华人民共和国献血法》若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免费用血资格与额度。以依法计入的全血折算总量为输入，本人满一千毫升享终身免费资格，否则按五倍额度，亲属共享同量额度。 -/
def creditedDonation (wholeMl componentUnits publicDonationMl : Nat) : Nat :=
  wholeMl + 800 * componentUnits - publicDonationMl

inductive DonorBenefit where
  | lifetime
  | capped (millilitres : Nat)
  deriving DecidableEq

def donorBenefit (creditedMl : Nat) : DonorBenefit :=
  if 1000 ≤ creditedMl then .lifetime else .capped (5 * creditedMl)

def relativesWithinCombinedQuota (creditedMl usedMl requestedMl : Nat) : Prop :=
  usedMl + requestedMl ≤ creditedMl

theorem lifetimeAtThreshold (creditedMl : Nat) (h : 1000 ≤ creditedMl) :
    donorBenefit creditedMl = .lifetime := by
  simp [donorBenefit, h]

example : donorBenefit 1000 = .lifetime := by decide
example : donorBenefit 999 = .capped 4995 := by decide
example : relativesWithinCombinedQuota 800 500 300 := by
  unfold relativesWithinCombinedQuota
  decide
example : ¬ relativesWithinCombinedQuota 800 500 301 := by
  unfold relativesWithinCombinedQuota
  decide
```

</details>

> 第十九条　血站应当定期向社会公开采血量、用血量和免交临床用血费用数额等信息，供公众查询。
> 血站和医疗机构应当对献血者的个人资料、献血信息、血液检测结果及相应的血液使用信息等保密，防止未授权接触和对外泄露。

[第 19 条 · 公开与保密义务 · 查看 Lean 形式化](青岛市实施《中华人民共和国献血法》若干规定.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开与保密义务。血站定期公开规定的汇总信息，血站及医疗机构保护献血者相关资料。 -/
inductive ReportingBody where
  | bloodStation | medicalInstitution

def reportingCompliant (body : ReportingBody) (aggregateDisclosure confidential : Bool) : Bool :=
  match body with
  | .bloodStation => aggregateDisclosure && confidential
  | .medicalInstitution => confidential

theorem medicalConfidentiality (disclosure : Bool) :
    reportingCompliant .medicalInstitution disclosure false = false := rfl

example : reportingCompliant .bloodStation true true = true := by decide
example : reportingCompliant .bloodStation true false = false := by decide
```

</details>

### [青岛市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d)

索引公布日 2021-05-27，施行日 2021-06-15。

> 第九条　出租汽车经营者、驾驶员在抢险救灾、重大活动保障等政府指令性运输任务中做出突出贡献的，或者拾金不昧、见义勇为、救死扶伤等事迹突出的，予以表彰奖励。

[第 9 条 · 出租汽车经营者和驾驶员表彰奖励条件 · 查看 Lean 形式化](青岛市客运出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租汽车经营者和驾驶员表彰奖励条件。条列政府指令运输有突出贡献或有拾金不昧等突出事迹受表彰 -/
def taxiServiceRecognition (operator driver governmentTransportTask outstandingContribution outstandingPublicServiceDeed : Bool) : Bool :=
  (operator || driver) && ((governmentTransportTask && outstandingContribution) || outstandingPublicServiceDeed)

theorem taxiServiceRecognitionBoundary :
    taxiServiceRecognition true true true true true = true ∧ taxiServiceRecognition true true true false false = false := by decide

example : taxiServiceRecognition true true true true true = true := by decide
example : taxiServiceRecognition true true true false false = false := by decide
```

</details>

### [青岛市崂山风景区条例](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522)

索引公布日 2018-07-27，施行日 2016-12-01。

> 第四条　崂山风景名胜区管理局和城阳区、即墨区人民政府确定的管理机构（以下统称风景区管理机构），分别负责崂山区、城阳区、即墨区范围内风景区的保护、利用和管理工作，接受崂山风景名胜区管理委员会的业务指导。

[第 4 条 · 风景区管理分工 · 查看 Lean 形式化](青岛市崂山风景区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区管理分工。三个区范围内由对应机构负责保护、利用和管理，接受风景区管理委员会业务指导。 -/
inductive ScenicDistrict where
  | laoshan | chengyang | jimo

inductive ScenicAuthority where
  | scenicAreaBureau | chengyangAppointee | jimoAppointee
  deriving DecidableEq

def scenicAuthority : ScenicDistrict → ScenicAuthority
  | .laoshan => .scenicAreaBureau
  | .chengyang => .chengyangAppointee
  | .jimo => .jimoAppointee

def managementArrangement (district : ScenicDistrict) (authority : ScenicAuthority)
    (committeeGuidance : Bool) : Bool :=
  decide (scenicAuthority district = authority) && committeeGuidance

theorem chengyangAssignment (authority : ScenicAuthority)
    (h : managementArrangement .chengyang authority true = true) :
    authority = .chengyangAppointee := by
  have assigned : ScenicAuthority.chengyangAppointee = authority := by
    simpa [managementArrangement, scenicAuthority] using h
  exact assigned.symm

example : managementArrangement .laoshan .scenicAreaBureau true = true := by decide
example : managementArrangement .jimo .jimoAppointee false = false := by decide
```

</details>

### [青岛市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第九条　本条例规定的行政处罚以及与行政处罚有关的行政强制措施，除另有规定外，由市、区（市）城市管理行政执法部门（或者综合执法部门，下同）依法实施。

[第 9 条 · 全文 · 查看 Lean 形式化](青岛市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。处罚及有关强制措施由市区市执法部门依法实施，另有规定除外。 -/
def municipalEnforcementAuthority9 (cityDistrictEnforcement penalty relatedCompulsion otherwiseProvided : Bool) : Bool := cityDistrictEnforcement && (penalty || relatedCompulsion) && !otherwiseProvided
theorem municipalEnforcementAuthority9Positive : municipalEnforcementAuthority9 true false true false = true := rfl
example : municipalEnforcementAuthority9 true false true false = true := rfl
example : municipalEnforcementAuthority9 true false true true = false := rfl
```

</details>

> 第六十三条　对侮辱殴打环境卫生工人、非法倾倒废弃物情节严重、暴力阻碍查处违法建（构）筑物等严重违反市容和环境卫生管理秩序的行为，执法部门在适用一般程序作出行政处罚决定后，可以按照国家和省有关规定纳入信用评价管理。

[第 63 条 · 全文 · 查看 Lean 形式化](青岛市市容和环境卫生管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。严重违规经一般程序作出处罚决定后，执法部门可依国家及省规定纳入信用评价。 -/
def seriousSanitationCredit63 (seriousListedViolation ordinaryProcedure penaltyDecision nationalProvincialCreditRules enforcementDepartment : Bool) : Bool := seriousListedViolation && ordinaryProcedure && penaltyDecision && nationalProvincialCreditRules && enforcementDepartment
theorem seriousSanitationCredit63Positive : seriousSanitationCredit63 true true true true true = true := rfl
example : seriousSanitationCredit63 true true true true true = true := rfl
example : seriousSanitationCredit63 true false true true true = false := rfl
```

</details>

### [青岛市应缴公物处理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181)

索引公布日 2010-11-25。

> 第五条　处理应缴公物应当按其性质、价值不同分类处理。进行处理时，有关部门和单位应当将需处理的应缴公物开列清单，经其主管部门审核报财政部门审批。\

[第 5 条 · 应缴公物处理审批程序 · 查看 Lean 形式化](青岛市应缴公物处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应缴公物处理审批程序。按性质和价值分类，开列清单，经主管部门审核后报财政部门审批 -/
def disposalProcedureComplete
    (classifiedByNatureAndValue inventoryPrepared supervisoryReviewed fiscalApproved : Bool) : Bool :=
  classifiedByNatureAndValue && inventoryPrepared && supervisoryReviewed && fiscalApproved

theorem supervisoryReviewDoesNotReplaceFiscalApproval :
    disposalProcedureComplete true true true false = false := by decide

example : disposalProcedureComplete true true true true = true := by decide
example : disposalProcedureComplete true false true true = false := by decide
```

</details>

> 第六条　处理应缴公物，实行公开拍卖。不宜拍卖的，有关部门和单位可以按规定变价处理，报财政部门备案。
> 应缴公物的拍卖业务，由市人民政府指定的拍卖人承办。
> 拍卖应缴公物的具体办法，由青岛市人民政府制定。\

[第 6 条 · 应缴公物处置方式 · 查看 Lean 形式化](青岛市应缴公物处理办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应缴公物处置方式。原则上公开拍卖且由市政府指定的拍卖人承办，不宜拍卖的可以按规定变价处理并报财政部门备案 -/
def disposalMethodCompliant
    (publicAuction designatedAuctioneer unsuitableForAuction saleUnderRules filedWithFinance : Bool) : Bool :=
  if publicAuction then designatedAuctioneer
  else unsuitableForAuction && saleUnderRules && filedWithFinance

theorem saleWithoutAuctionRequiresException
    (designatedAuctioneer unsuitableForAuction saleUnderRules filedWithFinance : Bool) :
    disposalMethodCompliant false designatedAuctioneer unsuitableForAuction saleUnderRules filedWithFinance = true ↔
      unsuitableForAuction = true ∧ saleUnderRules = true ∧ filedWithFinance = true := by
  simp [disposalMethodCompliant, and_assoc]

example : disposalMethodCompliant false false true true true = true := by decide
example : disposalMethodCompliant false false true true false = false := by decide
example : disposalMethodCompliant true false false false false = false := by decide
```

</details>

### [青岛市房屋使用安全条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc)

索引公布日 2014-11-27。

> 第十三条　房屋装修不得破坏房屋的抗震功能和结构安全,并应当符合防火、防水、隔音、卫生、保温等建筑功能的要求,不得影响相邻房屋的正常使用。

[第 13 条 · 全文 · 查看 Lean 形式化](青岛市房屋使用安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。装修不得损害抗震结构或相邻使用并满足建筑功能。 -/
def renovationCompliance13 (renovation seismicPreserved structuralSafety buildingFunctions neighborNormalUse : Bool) : Bool := renovation && seismicPreserved && structuralSafety && buildingFunctions && neighborNormalUse
theorem renovationCompliance13Positive : renovationCompliance13 true true true true true = true := rfl
example : renovationCompliance13 true true true true true = true := rfl
example : renovationCompliance13 true false true true true = false := rfl
```

</details>

> 第四十九条　军队房屋、文物保护单位、历史建筑、农村居民自建的低层房屋管理不适用本条例。

[第 49 条 · 全文 · 查看 Lean 形式化](青岛市房屋使用安全条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。所列军队、文保、历史建筑及农村自建低层房屋不适用。 -/
def houseSafetyExclusion49 (militaryHouse protectedRelic historicBuilding ruralSelfBuiltLowRise : Bool) : Bool := militaryHouse || protectedRelic || historicBuilding || ruralSelfBuiltLowRise
theorem houseSafetyExclusion49Positive : houseSafetyExclusion49 false false false true = true := rfl
example : houseSafetyExclusion49 false false false true = true := rfl
example : houseSafetyExclusion49 false false false false = false := rfl
```

</details>

### [青岛市教育督导条例](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590)

索引公布日 2023-05-30，施行日 2023-07-01。

> 第十五条　符合条件的督学，按照相应专业技术职称管理规定晋升职称，其承担的教育督导工作计入教育教学工作量。

[第 15 条 · 全文 · 查看 Lean 形式化](青岛市教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。符合条件的督学依职称规则晋升，督导工作计入教学工作量。 -/
def inspectorPromotion15 (qualifiedInspector professionalTitleRules supervisionHoursCounted : Bool) : Bool := qualifiedInspector && professionalTitleRules && supervisionHoursCounted
theorem inspectorPromotion15Positive : inspectorPromotion15 true true true = true := rfl
example : inspectorPromotion15 true true true = true := rfl
example : inspectorPromotion15 true true false = false := rfl
```

</details>

### [青岛市文明行为促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96)

索引公布日 2016-11-26。

> 第十一条　文明上网，不通过发帖、评论等方式攻击、谩骂他人，不利用网络发布、传播虚假信息、低俗淫秽信息和损害他人合法权利的信息，自觉维护网络安全和网络秩序。

[第 11 条 · 全文 · 查看 Lean 形式化](青岛市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。禁止网络攻击谩骂及传播虚假淫秽或损害权益的信息。 -/
def civilInternetConduct11 (onlineConduct attacksOthers spreadsFalseInfo spreadsObscenity harmsLegalRights : Bool) : Bool := onlineConduct && (attacksOthers || spreadsFalseInfo || spreadsObscenity || harmsLegalRights)
theorem civilInternetConduct11Positive : civilInternetConduct11 true false false false true = true := rfl
example : civilInternetConduct11 true false false false true = true := rfl
example : civilInternetConduct11 true false false false false = false := rfl
```

</details>

> 第十五条　关怀、尊重军人及其家属，自觉遵守、执行军人及其家属优待规定。增强国防意识，保护军事设施。

[第 15 条 · 军人家庭优待 · 查看 Lean 形式化](青岛市文明行为促进条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军人家庭优待。尊重军人及其家属并执行法定优待规定。 -/
def militaryFamilyBenefits15 (serviceMember familyMember preferentialRules followsRules : Bool) : Bool := (serviceMember || familyMember) && preferentialRules && followsRules
theorem militaryFamilyBenefits15Positive : militaryFamilyBenefits15 false true true true = true := rfl
example : militaryFamilyBenefits15 false true true true = true := rfl
example : militaryFamilyBenefits15 false true true false = false := rfl
```

</details>

### [青岛市无居民海岛管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a)

索引公布日 2018-11-30，施行日 2018-11-30。

> 第一条　为了加强无居民海岛管理，保护无居民海岛自然资源和生态环境，维护国家海洋权益和国防安全，根据有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](青岛市无居民海岛管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强无居民海岛管理并保护自然资源与生态环境属于立法目的。 -/
def islandManagementPurpose (improvesManagement protectsResourcesAndEnvironment : Bool) : Bool :=
  improvesManagement && protectsResourcesAndEnvironment
theorem islandManagementPurposeRule : islandManagementPurpose true false = false := by decide
example : islandManagementPurpose true true = true := by decide
example : islandManagementPurpose false true = false := by decide
```

</details>

> 第二条　本市管辖海域内无居民海岛的保护、利用和管理适用本条例。
> 国家对军事以及其他特殊用途的无居民海岛另有规定的，从其规定。

[第 2 条 · 一般地域适用范围 · 查看 Lean 形式化](青岛市无居民海岛管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般地域适用范围。本市管辖海域内无居民海岛属于本条例一般适用范围。 -/
def ordinaryIslandScope (withinMunicipalWaters uninhabitedIsland : Bool) : Bool :=
  withinMunicipalWaters && uninhabitedIsland
theorem ordinaryIslandScopeRule : ordinaryIslandScope true false = false := by decide
example : ordinaryIslandScope true true = true := by decide
example : ordinaryIslandScope false true = false := by decide
```

</details>

> 第五条　无居民海岛属于国家所有。本条例施行前，无居民海岛上的林地或者耕地已依法确定属于集体所有的，仍归集体所有。

[第 5 条 · 既定集体所有权 · 查看 Lean 形式化](青岛市无居民海岛管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既定集体所有权。施行前依法确定为集体所有的岛上林地或耕地仍归集体所有。 -/
def preservesCollectiveOwnership (forestOrCultivatedLand lawfullyCollectiveBeforeCommencement : Bool) : Bool :=
  forestOrCultivatedLand && lawfullyCollectiveBeforeCommencement
theorem preservesCollectiveOwnershipRule : preservesCollectiveOwnership true false = false := by decide
example : preservesCollectiveOwnership true true = true := by decide
example : preservesCollectiveOwnership false true = false := by decide
```

</details>

> 第六条　无居民海岛管理应当遵循统一规划、保护为主、限制利用的原则。
> 2.  规划与保护

[第 6 条 · 管理原则 · 查看 Lean 形式化](青岛市无居民海岛管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。管理应同时遵循统一规划、保护为主和限制利用。 -/
def managementFollowsPrinciples (unifiedPlanning protectionFirst limitedUse : Bool) : Bool :=
  unifiedPlanning && protectionFirst && limitedUse
theorem managementFollowsPrinciplesRule : managementFollowsPrinciples true true false = false := by decide
example : managementFollowsPrinciples true true true = true := by decide
example : managementFollowsPrinciples false true true = false := by decide
```

</details>

> 第十条　禁止在无居民海岛从事下列活动：
> （一）损坏或者擅自移动界碑、领海基点标志、观测台站、通讯导航和军事设施；
> （二）擅自采石、挖海砂、采伐林木；
> （三）擅自进行生产、建设、旅游等开发利用活动；
> （四）烧山、烧荒、垦荒、炸鱼；
> （五）弃置或者向周边海域倾倒固体废物，排放未按照规定处理的废水；
> （六）捕猎、采拾鸟蛋、损毁鸟巢；
> （七）法律、法规禁止的其他活动。

[第 10 条 · 无居民海岛废物污染行为 · 查看 Lean 形式化](青岛市无居民海岛管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无居民海岛废物污染行为。弃置或倾倒固体废物、排放未按规定处理的废水均属禁止行为。 -/
def islandPollutionProhibited (discardsSolidWaste dischargesImproperlyTreatedWastewater : Bool) : Bool :=
  discardsSolidWaste || dischargesImproperlyTreatedWastewater
theorem islandPollutionProhibitedRule : islandPollutionProhibited true false = true := by decide
example : islandPollutionProhibited false true = true := by decide
example : islandPollutionProhibited false false = false := by decide
```

</details>

> 第十一条　在依法确定为开展旅游活动的可利用无居民海岛及其周边海域，不得从事生产性养殖活动;已经存在生产性养殖活动的，应当在编制可利用无居民海岛保护和利用规划中确定相应的污染防治措施。
> 禁止利用或者依托无居民海岛从事筑池养殖活动。本条例施行前已批准的筑池养殖项目，期满后不再批准续展期限，养殖设施和构筑物由原批准机关拆除。

[第 11 条 · 旅游海岛生产性养殖 · 查看 Lean 形式化](青岛市无居民海岛管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游海岛生产性养殖。依法确定开展旅游活动的海岛及周边海域禁止生产性养殖。 -/
def commercialAquacultureProhibited (designatedTourismIslandOrWaters commercialAquaculture : Bool) : Bool :=
  designatedTourismIslandOrWaters && commercialAquaculture
theorem commercialAquacultureProhibitedRule : commercialAquacultureProhibited true false = false := by decide
example : commercialAquacultureProhibited true true = true := by decide
example : commercialAquacultureProhibited false true = false := by decide
```

</details>

> 第十四条　禁止开发具有珍稀物种和作为候鸟迁徙地的无居民海岛。禁止将外来物种引入无居民海岛。
> 严格限制在无居民海岛采集生物和非生物样本；因教学、科学研究确需采集的，应当报经海岛所在市、区（市）人民政府海洋主管部门批准。

[第 14 条 · 确需采集非生物样本的审批 · 查看 Lean 形式化](青岛市无居民海岛管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需采集非生物样本的审批。确有教学科研必要时，采集非生物样本仍须经海岛所在地海洋主管部门批准。 -/
def mayCollectNonbiologicalSample (necessaryForTeachingOrResearch approvedByLocalMarineDepartment : Bool) : Bool :=
  necessaryForTeachingOrResearch && approvedByLocalMarineDepartment
theorem mayCollectNonbiologicalSampleRule : mayCollectNonbiologicalSample true false = false := by decide
example : mayCollectNonbiologicalSample true true = true := by decide
example : mayCollectNonbiologicalSample false true = false := by decide
```

</details>

> 第十六条　对生态环境已受到破坏的无居民海岛，市海洋主管部门应当会同有关部门，拟定海岛生态修复方案，报市人民政府批准后组织实施。
> 3.  利用管理

[第 16 条 · 生态修复方案实施程序 · 查看 Lean 形式化](青岛市无居民海岛管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态修复方案实施程序。市海洋主管部门会同相关部门拟定方案，报市政府批准后组织实施。 -/
def mayImplementRestoration (jointPlanPrepared municipalGovernmentApproved : Bool) : Bool :=
  jointPlanPrepared && municipalGovernmentApproved
theorem mayImplementRestorationRule : mayImplementRestoration true false = false := by decide
example : mayImplementRestoration true true = true := by decide
example : mayImplementRestoration false true = false := by decide
```

</details>

> 第十九条　本条例施行前未经依法许可利用无居民海岛的项目，由海洋主管部门责令停止利用，限期自行拆除违法建筑和设施；逾期拒不拆除的，由海洋主管部门依法申请人民法院强制执行。
> 本条例施行前经依法许可利用无居民海岛的项目，符合无居民海岛保护与利用规划的，可以继续利用，但应当按照本条例规定补办有关手续；不符合无居民海岛保护与利用规划的，应当停止利用，原许可机关应当给予适当补偿（筑池养殖项目适用本条例第十一条第二款的规定）。

[第 19 条 · 施行前既有许可的继续利用条件 · 查看 Lean 形式化](青岛市无居民海岛管理条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行前既有许可的继续利用条件。施行前经许可且符合规划时，可以继续利用并须补办相关手续。 -/
def preexistingUseEligibleToContinue (lawfulPriorPermit conformsToPlan : Bool) : Bool :=
  lawfulPriorPermit && conformsToPlan
theorem preexistingUseEligibleToContinueRule : preexistingUseEligibleToContinue true false = false := by decide
example : preexistingUseEligibleToContinue true true = true := by decide
example : preexistingUseEligibleToContinue false true = false := by decide
```

</details>

> 第二十条　经许可利用无居民海岛的单位和个人，应当按照许可的用途和范围从事利用活动，严格按照有关保护与利用方案保护海岛自然资源与生态环境，接受海洋主管部门和其他有关行政管理部门的监督检查。
> 无居民海岛利用过程中产生的废弃物应当按照规定收集和处理，禁止在无居民海岛上弃置或者向周围海域倾倒。
> 4.  监督检查

[第 20 条 · 许可的用途和范围 · 查看 Lean 形式化](青岛市无居民海岛管理条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可的用途和范围。持证单位和个人利用海岛应同时符合许可用途与范围。 -/
def matchesIslandUsePermit (matchesPurpose withinPermittedScope : Bool) : Bool :=
  matchesPurpose && withinPermittedScope
theorem matchesIslandUsePermitRule : matchesIslandUsePermit true false = false := by decide
example : matchesIslandUsePermit true true = true := by decide
example : matchesIslandUsePermit false true = false := by decide
```

</details>

> 第三十五条　本条例自2009年1月1日起施行。

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](青岛市无居民海岛管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。自2009年1月1日起施行，按档案日期验证起点及前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveIslandRules (day : Nat) : Bool :=
  decide (20090101 ≤ day)
theorem effectiveIslandRulesRule : effectiveIslandRules 20090101 = true := by decide
example : effectiveIslandRules 20090101 = true := by decide
example : effectiveIslandRules 20081231 = false := by decide
```

</details>

### [青岛市无规定动物疫病区管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0)

索引公布日 2007-11-23，施行日 2008-01-01。

> 第八条　无疫区内动物卫生监督机构和动物疫病预防控制机构的人员配备和设施设备的配置应当达到国家规定的标准，具备相应的动物卫生监督管理能力和动物疫病诊断监测能力。

[第 8 条 · 无疫区机构的行政配备要求 · 查看 Lean 形式化](青岛市无规定动物疫病区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无疫区机构的行政配备要求。动物卫生监督及疫病预防控制机构按国家规定配置人员和设施设备 -/
def institutionalAnimalHealthStandards (insideDiseaseFreeZone coveredInstitution meetsStaffingStandard meetsFacilityStandard : Bool) : Bool :=
  insideDiseaseFreeZone && coveredInstitution && meetsStaffingStandard && meetsFacilityStandard

theorem institutionalAnimalHealthStandardsBoundary :
    institutionalAnimalHealthStandards true true true true = true ∧ institutionalAnimalHealthStandards true true true false = false := by decide

example : institutionalAnimalHealthStandards true true true true = true := by decide
example : institutionalAnimalHealthStandards true true true false = false := by decide
```

</details>

> 第九条　区（市）、镇人民政府（街道办事处）应当加强村级防疫员队伍建设，并按照规定对村级防疫员给予补贴。

[第 9 条 · 村级防疫员补贴 · 查看 Lean 形式化](青岛市无规定动物疫病区管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村级防疫员补贴。区市镇政府和街道按规定对村级防疫员发放补贴 -/
def villageWorkerSubsidy (coveredLocalGovernmentOrStreet villagePreventionWorker meetsSubsidyRules : Bool) : Bool :=
  coveredLocalGovernmentOrStreet && villagePreventionWorker && meetsSubsidyRules

theorem villageWorkerSubsidyBoundary :
    villageWorkerSubsidy true true true = true ∧ villageWorkerSubsidy true true false = false := by decide

example : villageWorkerSubsidy true true true = true := by decide
example : villageWorkerSubsidy true true false = false := by decide
```

</details>

> 第十一条　无疫区内应当建立健全动物疫病发生、扑灭、免疫、消毒、检疫、监测、疫情报告、监督检查等档案资料。

[第 11 条 · 无疫区档案义务 · 查看 Lean 形式化](青岛市无规定动物疫病区管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无疫区档案义务。建立健全条列动物疫病管理档案 -/
def officialAnimalHealthArchives (insideDiseaseFreeZone listedAnimalHealthRecord maintainedInArchives : Bool) : Bool :=
  insideDiseaseFreeZone && listedAnimalHealthRecord && maintainedInArchives

theorem officialAnimalHealthArchivesBoundary :
    officialAnimalHealthArchives true true true = true ∧ officialAnimalHealthArchives true true false = false := by decide

example : officialAnimalHealthArchives true true true = true := by decide
example : officialAnimalHealthArchives true true false = false := by decide
```

</details>

> 第十四条　无疫区建成后，由市兽医主管部门按照规定程序逐级向国家有关部门申报评估认可。

[第 14 条 · 建成后申报评估认可 · 查看 Lean 形式化](青岛市无规定动物疫病区管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建成后申报评估认可。由市兽医主管部门逐级向国家有关部门申报认可 -/
def diseaseFreeZoneRecognitionApplication (zoneConstructionComplete cityVeterinaryAuthority stepwiseNationalSubmission : Bool) : Bool :=
  zoneConstructionComplete && cityVeterinaryAuthority && stepwiseNationalSubmission

theorem diseaseFreeZoneRecognitionApplicationBoundary :
    diseaseFreeZoneRecognitionApplication true true true = true ∧ diseaseFreeZoneRecognitionApplication true true false = false := by decide

example : diseaseFreeZoneRecognitionApplication true true true = true := by decide
example : diseaseFreeZoneRecognitionApplication true true false = false := by decide
```

</details>

> 第二十四条　对动物疫病预防控制机构依法实施的动物疫病监测、检测和动物卫生监督机构依法采取的采样、留验、抽检、调阅档案等动物防疫监督检查措施，从事动物饲养、屠宰、经营、隔离、运输以及动物产品生产、经营、加工、贮藏等活动的单位和个人应当予以配合，不得拒绝或者阻碍。

[第 24 条 · 依法实施监督措施的配合义务 · 查看 Lean 形式化](青岛市无规定动物疫病区管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法实施监督措施的配合义务。相关单位个人应配合依法实施的监测及监督检查 -/
def animalHealthOversightCooperation (coveredAnimalActivity lawfulMonitoring lawfulInspection : Bool) : Bool :=
  coveredAnimalActivity && (lawfulMonitoring || lawfulInspection)

theorem animalHealthOversightCooperationBoundary :
    animalHealthOversightCooperation true true true = true ∧ animalHealthOversightCooperation false true true = false := by decide

example : animalHealthOversightCooperation true true true = true := by decide
example : animalHealthOversightCooperation false true true = false := by decide
```

</details>

> 第二十六条　任何单位和个人不得瞒报、谎报、迟报动物疫情，不得授意他人瞒报、谎报、迟报动物疫情，不得阻碍他人报告动物疫情。
> 动物疫情按照国家规定统一发布，任何单位和个人不得擅自发布。

[第 26 条 · 报告禁止行为及发布权限 · 查看 Lean 形式化](青岛市无规定动物疫病区管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告禁止行为及发布权限。不得瞒谎迟报、授意、阻碍报告或擅自发布动物疫情 -/
def animalDiseaseReportingInterference (animalDiseaseInformation concealment falseReport delayedReport instructsMisreporting obstructsReporting unauthorizedPublication : Bool) : Bool :=
  animalDiseaseInformation && (concealment || falseReport || delayedReport || instructsMisreporting || obstructsReporting || unauthorizedPublication)

theorem animalDiseaseReportingInterferenceBoundary :
    animalDiseaseReportingInterference true true true true true true true = true ∧ animalDiseaseReportingInterference false true true true true true true = false := by decide

example : animalDiseaseReportingInterference true true true true true true true = true := by decide
example : animalDiseaseReportingInterference false true true true true true true = false := by decide
```

</details>

> 第二十九条　下列动物、动物产品以及相关物品，应当在动物卫生监督机构的监督下进行无害化处理：
> （一）动物以及动物产品检疫不合格的；
> （二）动物以及动物产品染疫、疑似染疫的；
> （三）动物病死或者死因不明的；
> （四）染疫动物排泄物以及垫料、包装物、容器等污染物。

[第 29 条 · 依法监督处置类别 · 查看 Lean 形式化](青岛市无规定动物疫病区管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法监督处置类别。检疫不合格、染疫疑似染疫、病死死因不明动物或列明污染物接受法定监督处置 -/
def supervisedAnimalWasteDisposal (quarantineFailed infectedOrSuspected diseaseDeathOrUnknownCause listedContaminatedMaterial : Bool) : Bool :=
  quarantineFailed || infectedOrSuspected || diseaseDeathOrUnknownCause || listedContaminatedMaterial

theorem supervisedAnimalWasteDisposalBoundary :
    supervisedAnimalWasteDisposal true true true true = true ∧ supervisedAnimalWasteDisposal false false false false = false := by decide

example : supervisedAnimalWasteDisposal true true true true = true := by decide
example : supervisedAnimalWasteDisposal false false false false = false := by decide
```

</details>

> 第三十二条　出场、屠宰、运输、销售以及参加展览、演出和比赛的动物，应当附有有效的检疫证明；生产、经营、加工、运输、贮藏的动物产品，应当附有有效的检疫证明和检疫标志。
> 对前款规定的动物、动物产品，动物卫生监督机构可以查验其检疫证明、检疫标志，进行监督抽检，但不得重复检疫收费。

[第 32 条 · 检疫证明和标志核验及不得收费 · 查看 Lean 形式化](青岛市无规定动物疫病区管理条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫证明和标志核验及不得收费。监督机构可核验和监督抽检，禁止重复检疫收费 -/
def animalQuarantineInspectionFeeBan (animalHealthAuthority authorizedVerificationOrSpotCheck duplicateQuarantineFee : Bool) : Bool :=
  animalHealthAuthority && authorizedVerificationOrSpotCheck && duplicateQuarantineFee

theorem animalQuarantineInspectionFeeBanBoundary :
    animalQuarantineInspectionFeeBan true true true = true ∧ animalQuarantineInspectionFeeBan true true false = false := by decide

example : animalQuarantineInspectionFeeBan true true true = true := by decide
example : animalQuarantineInspectionFeeBan true true false = false := by decide
```

</details>

### [青岛市档案管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4)

索引公布日 2018-11-30，施行日 2018-11-30。

> 第二条　本条例所称档案,是指过去和现在的国家机构、社会组织以及个人从事政治、军事、经济、科学、技术、文化、宗教等活动直接形成的对国家和社会有保存价值的各种文字、图表、声像等不同形式的历史记录。

[第 2 条 · 保存价值、直接形成和历史记录 · 查看 Lean 形式化](青岛市档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保存价值、直接形成和历史记录。用三个条件判定已由国家机构、社会组织或个人开展相关活动所形成的材料 -/
def archiveRecord (historical direct valuable : Bool) : Bool :=
  historical && direct && valuable

theorem noPreservationValue (historical direct : Bool) :
    archiveRecord historical direct false = false := by
  simp [archiveRecord]

example : archiveRecord true true true = true := by decide
example : archiveRecord true false true = false := by decide
```

</details>

> 第九条　各级各类档案馆的设置:
> (一)市和区(市)应当设置综合档案馆;
> (二)市可以设置城建等专门档案馆;
> (三)市中级人民法院、市人民检察院、市级有关行业的行政主管部门可以设置部门档案馆;
> (四)大中型企业、高等院校等单位,可以设置企业、事业单位档案馆。

[第 9 条 · 综合档案馆设置义务 · 查看 Lean 形式化](青岛市档案管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合档案馆设置义务。市和区（市）均应设置综合档案馆，其他档案馆设置许可留在本条原文 -/
inductive ArchiveAuthority where
  | city | district | municipalDepartment

def mustEstablishComprehensive : ArchiveAuthority → Bool
  | .city | .district => true
  | .municipalDepartment => false

theorem districtMustEstablish : mustEstablishComprehensive .district = true := rfl

example : mustEstablishComprehensive .city = true := rfl
example : mustEstablishComprehensive .municipalDepartment = false := rfl
```

</details>

> 第十三条　对按规定应当立卷归档的文件材料,由文件材料的形成部门收集齐全并立卷,定期交本单位档案机构或档案管理人员统一管理,任何部门和个人不得将其据为己有或拒绝归档。

[第 13 条 · 应立卷材料的统一管理 · 查看 Lean 形式化](青岛市档案管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应立卷材料的统一管理。形成部门须收集齐全并立卷，定期交单位档案机构或管理人员，且不得据为己有或拒绝归档 -/
def filingCompliant (required collected filed transferred appropriated refused : Bool) : Bool :=
  !required || (collected && filed && transferred && !appropriated && !refused)

theorem missingTransferFails (collected filed appropriated refused : Bool) :
    filingCompliant true collected filed false appropriated refused = false := by
  simp [filingCompliant]

example : filingCompliant true true true true false false = true := by decide
example : filingCompliant true true true true true false = false := by decide
```

</details>

> 第三十六条　单位和个人利用档案馆未开放的档案或者其他部门保存的档案,按有关规定办理。

[第 36 条 · 依有关规定办理的两种情形 · 查看 Lean 形式化](青岛市档案管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依有关规定办理的两种情形。对单位或个人申请利用未开放的馆藏档案与其他部门保存的档案，标记该条的转介条件 -/
def referAccessRules (closedArchive heldByOtherDepartment : Bool) : Bool :=
  closedArchive || heldByOtherDepartment

theorem otherDepartmentReferred (closedArchive : Bool) :
    referAccessRules closedArchive true = true := by
  simp [referAccessRules]

example : referAccessRules true false = true := by decide
example : referAccessRules false false = false := by decide
```

</details>

> 第三十七条　中外合资企业、中外合作企业对中方原有档案的利用,由双方在协议(合同)中约定。

[第 37 条 · 中方原有档案利用约定 · 查看 Lean 形式化](青岛市档案管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中方原有档案利用约定。中外合资或中外合作企业利用中方原有档案，由双方在协议中约定 -/
inductive EnterpriseForm where
  | jointVenture | cooperativeVenture | other

def determinedByAgreement (form : EnterpriseForm) (originalChineseArchive : Bool) : Bool :=
  match form with
  | .jointVenture | .cooperativeVenture => originalChineseArchive
  | .other => false

theorem cooperationRequiresAgreement :
    determinedByAgreement .cooperativeVenture true = true := rfl

example : determinedByAgreement .jointVenture true = true := rfl
example : determinedByAgreement .jointVenture false = false := rfl
```

</details>

> 第四十条　有下列行为之一的,由档案行政管理部门责令限期改正,并可视情节轻重,由有关单位对直接负责的主管人员和责任人给予行政处分:、
> (一)对单位档案没有实行统一管理,档案管理混乱的;
> (二)对开放的档案拒绝提供利用的;
> (三)档案库房不符合规定,危及档案安全的;
> (四)擅自设置档案馆的;
> (五)违反本条例第十六条第三款规定的;
> (六)不按规定归档或者不按期移交档案的;
> (七)档案管理人员玩忽职守,造成档案损失的。

[第 40 条 · 责令限期改正与行政处分权限 · 查看 Lean 形式化](青岛市档案管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令限期改正与行政处分权限。任一列举事由成立时档案行政管理部门责令限期改正，有关单位可视情节对直接责任人员给予行政处分 -/
inductive ArchiveViolation where
  | chaoticManagement | refusalOfOpenAccess | unsafePremises | unauthorisedArchive
  | article16Paragraph3 | filingOrTransferFailure | negligentLoss

def correctionRequired (violations : List ArchiveViolation) : Bool :=
  !violations.isEmpty

theorem refusalRequiresCorrection (remaining : List ArchiveViolation) :
    correctionRequired (.refusalOfOpenAccess :: remaining) = true := rfl

example : correctionRequired [.filingOrTransferFailure] = true := rfl
example : correctionRequired [] = false := rfl
```

</details>

### [青岛市残疾人保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc)

索引公布日 2016-07-22。

> 第五条　残疾人联合会依照法律、法规、规章以及章程，或者接受人民政府委托，开展残疾人工作，参与与残疾人事业有关的社会管理和公共服务，指导、管理本地区各类残疾人群众组织，动员社会力量，发展残疾人事业。
> 残疾人专门协会代表本类别残疾人的利益，针对自身特点开展群众性工作。

[第 5 条 · 残疾人专门协会的代表范围 · 查看 Lean 形式化](青岛市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 残疾人专门协会的代表范围。以协会对应的残疾人类别界定其利益代表范围。 -/
def representsCategory (associationCategory personCategory : Nat) : Bool :=
  associationCategory == personCategory

theorem representsMatchingCategory (category : Nat) :
    representsCategory category category = true := by simp [representsCategory]

example : representsCategory 1 1 = true := by decide
example : representsCategory 1 2 = false := by decide
```

</details>

### [青岛市河道管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第二十五条　在堤防安全保护区和供水工程或者设施安全保护区，禁止打井、钻探、爆破、挖筑养殖池（塘）、采砂、采石、取土等危害堤防和供水工程或者设施安全的活动。

[第 25 条 · 行政禁令 · 查看 Lean 形式化](青岛市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政禁令。堤防和供水设施安全保护区禁止列举危及安全活动。 -/
def dikeWaterSafetyZone25 (leveeSafetyZone waterworksSafetyZone listedActivity threatensSafety : Bool) : Bool := (leveeSafetyZone || waterworksSafetyZone) && listedActivity && threatensSafety
theorem dikeWaterSafetyZone25Positive : dikeWaterSafetyZone25 false true true true = true := rfl
example : dikeWaterSafetyZone25 false true true true = true := rfl
example : dikeWaterSafetyZone25 false false true true = false := rfl
```

</details>

### [青岛市海岸带保护与利用管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe)

索引公布日 2019-11-29，施行日 2020-01-01。

> 第十五条　海岸带范围内，开发利用程度较高、海岸防护与开发利用条件较好、资源环境承载能力较强、发展潜力较大的区域，划为优化利用区域。

[第 15 条 · 全文 · 查看 Lean 形式化](青岛市海岸带保护与利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。海岸带区域符合利用程度、防护利用条件、承载及潜力条件划为优化利用区。 -/
def optimizedCoastalArea15 (withinCoastalBelt highCurrentDevelopment capableProtectionDevelopment strongCarryingCapacity highPotential : Bool) : Bool := withinCoastalBelt && highCurrentDevelopment && capableProtectionDevelopment && strongCarryingCapacity && highPotential
theorem optimizedCoastalArea15Positive : optimizedCoastalArea15 true true true true true = true := rfl
example : optimizedCoastalArea15 true true true true true = true := rfl
example : optimizedCoastalArea15 true true true false true = false := rfl
```

</details>

### [青岛市海洋渔业管理条例](https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2)

索引公布日 2020-03-26，施行日 2020-03-26。

> 第二十九条　禁止经营含有违禁药物或者有毒、有害物质超标的水产品。

[第 29 条 · 全文 · 查看 Lean 形式化](青岛市海洋渔业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。禁止经营含违禁药或毒害物超标的水产品。 -/
def aquaticProductTradeBar29 (aquaticProduct trading prohibitedDrug harmfulAboveLimit : Bool) : Bool := aquaticProduct && trading && (prohibitedDrug || harmfulAboveLimit)
theorem aquaticProductTradeBar29Positive : aquaticProductTradeBar29 true true false true = true := rfl
example : aquaticProductTradeBar29 true true false true = true := rfl
example : aquaticProductTradeBar29 true true false false = false := rfl
```

</details>

### [青岛市海洋牧场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64)

索引公布日 2022-01-21，施行日 2022-05-01。

> 第二十七条　在海洋牧场海域内实施增殖放流活动，应当对放流苗种进行检验检疫，严格执行水生生物增殖放流相关规定，严防外来物种入侵。

[第 27 条 · 行政准入 · 查看 Lean 形式化](青岛市海洋牧场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政准入。海洋牧场实施增殖活动须执行检验检疫和相关规定。 -/
def marineRanchReleaseInspection27 (withinMarineRanch enhancementActivity inspectionAndQuarantine legalCompliance : Bool) : Bool := withinMarineRanch && enhancementActivity && inspectionAndQuarantine && legalCompliance
theorem marineRanchReleaseInspection27Positive : marineRanchReleaseInspection27 true true true true = true := rfl
example : marineRanchReleaseInspection27 true true true true = true := rfl
example : marineRanchReleaseInspection27 true true false true = false := rfl
```

</details>

### [青岛市海洋环境保护规定](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第二十九条　含病原体的医疗污水、生活污水和工业废水必须经过处理，符合有关排放标准后，方能排入海域。

[第 29 条 · 排放行政条件 · 查看 Lean 形式化](青岛市海洋环境保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排放行政条件。含病原体的法定污水须处理达标才可排海。 -/
def marineWaterDischargeGate29 (listedWastewater pathogenContamination treated meetsDischargeStandards : Bool) : Bool := listedWastewater && pathogenContamination && treated && meetsDischargeStandards
theorem marineWaterDischargeGate29Positive : marineWaterDischargeGate29 true true true true = true := rfl
example : marineWaterDischargeGate29 true true true true = true := rfl
example : marineWaterDischargeGate29 true true true false = false := rfl
```

</details>

### [青岛市畜禽屠宰管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e)

索引公布日 2018-11-30，施行日 2018-11-30。

> 第七条　畜禽屠宰厂的选址，应当符合规划、土地、动物防疫、环境保护、食品卫生等有关法律、法规的规定。

[第 7 条 · 选址的列举合规事项 · 查看 Lean 形式化](青岛市畜禽屠宰管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选址的列举合规事项。将规划、土地、动物防疫、环境保护、食品卫生是否符合相关规范作为外部合规结论。 -/
def listedSitingRequirements (planning land animalHealth environment foodHygiene : Bool) :
    Bool :=
  planning && land && animalHealth && environment && foodHygiene

theorem planningComplianceRequired (land animalHealth environment foodHygiene : Bool) :
    listedSitingRequirements false land animalHealth environment foodHygiene = false := by
  simp [listedSitingRequirements]

example : listedSitingRequirements true true true true true = true := by decide
example : listedSitingRequirements true true true false true = false := by decide
```

</details>

> 第八条　畜禽屠宰厂应当符合下列动物防疫条件：
> （一）场所的位置与居民生活区、生活饮用水源地、学校、医院等公共场所的距离符合国务院畜牧兽医主管部门规定的标准；
> （二）生产区封闭隔离，工程设计和工艺流程符合动物防疫要求；
> （三）有相应的污水、污物、病死动物、染疫动物产品的无害化处理设施设备和清洗消毒设施设备；
> （四）有为其服务的动物防疫技术人员；
> （五）有完善的动物防疫制度；
> （六）具备国务院畜牧兽医主管部门规定的其他动物防疫条件。

[第 8 条 · 人员、制度和其他主管部门条件 · 查看 Lean 形式化](青岛市畜禽屠宰管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员、制度和其他主管部门条件。仅核对第四至六项中防疫人员、防疫制度与外部规定条件的状态。 -/
def modeledPreventionConditions (staff establishedSystem otherRequirementsMet : Bool) :
    Bool :=
  staff && establishedSystem && otherRequirementsMet

theorem staffRequiredForModeledConditions (system otherRequirementsMet : Bool) :
    modeledPreventionConditions false system otherRequirementsMet = false := by
  simp [modeledPreventionConditions]

example : modeledPreventionConditions true true true = true := by decide
example : modeledPreventionConditions true false true = false := by decide
```

</details>

> 第十二条　任何单位和个人不得屠宰染疫（含疑似染疫）、病死或者死因不明的畜禽，不得对畜禽以及畜禽产品注水或者注入其他物质，不得屠宰注水或者注入其他物质的畜禽。

[第 12 条 · 屠宰禁令对病死或死因不明畜禽的适用 · 查看 Lean 形式化](青岛市畜禽屠宰管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 屠宰禁令对病死或死因不明畜禽的适用。仅把病死或者死因不明作为独立的屠宰禁止情形。 -/
def barredForDeathStatus (diedFromIllness unknownCauseOfDeath : Bool) : Bool :=
  diedFromIllness || unknownCauseOfDeath

theorem unknownCauseIndependentlyBarsSlaughter (diedFromIllness : Bool) :
    barredForDeathStatus diedFromIllness true = true := by simp [barredForDeathStatus]

example : barredForDeathStatus true false = true := by decide
example : barredForDeathStatus false false = false := by decide
```

</details>

> 第十三条　畜禽屠宰应当遵守下列检疫规定:\
> （一）屠宰的畜禽应当有产地动物卫生监督机构出具的检疫合格证明、运载工具消毒证明，屠宰的猪、牛、羊应当有免疫标识；
> （二）畜禽屠宰前和屠宰后应当由动物卫生监督机构进行检疫，并对检疫结果负责；
> （三）畜禽检疫必须与屠宰同步进行，对胴体、头、蹄、内脏进行统一编号，对照检查；
> （四）经检疫合格的畜禽产品，由动物卫生监督机构出具检疫合格证明，并加盖或者加封检疫验讫标志；
> （五）法律、法规的其他规定。

[第 13 条 · 产地证明和运输证明 · 查看 Lean 形式化](青岛市畜禽屠宰管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产地证明和运输证明。仅建模第一项列出的两类证明是否齐备。 -/
def listedCertificatesPresent (originCertificate transportDisinfectionCertificate : Bool) :
    Bool :=
  originCertificate && transportDisinfectionCertificate

theorem originCertificateRequired (transportCertificate : Bool) :
    listedCertificatesPresent false transportCertificate = false := rfl

example : listedCertificatesPresent true true = true := by decide
example : listedCertificatesPresent true false = false := by decide
```

</details>

> 第十六条　畜禽屠宰厂应当对屠宰的畜禽进行兽药残留和禁用药物等有毒有害物质抽样检测，出具检测报告，并对检测结果以及处理情况进行登记。

[第 16 条 · 报告和登记义务 · 查看 Lean 形式化](青岛市畜禽屠宰管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告和登记义务。只核对厂方是否出具报告，并登记检测结果和处理情况。 -/
def reportingDutiesMet (reportIssued resultsRecorded handlingRecorded : Bool) : Bool :=
  reportIssued && resultsRecorded && handlingRecorded

theorem handlingRecordRequired (report results : Bool) :
    reportingDutiesMet report results false = false := by simp [reportingDutiesMet]

example : reportingDutiesMet true true true = true := by decide
example : reportingDutiesMet true true false = false := by decide
```

</details>

> 第十七条　未经检疫、检验、检测以及经检疫、检验、检测不合格的畜禽产品不得出厂销售。
> 对染疫、病死或者死因不明的畜禽，以及经检疫、检验、检测不合格的畜禽产品，应当在动物卫生监督机构或者商品流通行政主管部门的监督下，按照国家有关规定进行无害化处理。

[第 17 条 · 出厂销售的合格条件 · 查看 Lean 形式化](青岛市畜禽屠宰管理条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出厂销售的合格条件。仅建模第一款，未完成或者未通过任一项检疫、检验、检测均触发出厂销售禁令。 -/
def factorySaleBarred (quarantine inspection testing : Option Bool) : Bool :=
  !(quarantine == some true && inspection == some true && testing == some true)

theorem missingTestBarsFactorySale (quarantine inspection : Option Bool) :
    factorySaleBarred quarantine inspection none = true := by
  simp [factorySaleBarred]

example : factorySaleBarred (some true) (some false) (some true) = true := by decide
example : factorySaleBarred (some true) (some true) (some true) = false := by decide
```

</details>

> 第二十三条　零售畜禽产品的,应当在销售场所明示屠宰厂名称和畜禽产品检疫合格证明、肉品品质检验合格证明（销售凭证）。

[第 23 条 · 零售场所的明示事项 · 查看 Lean 形式化](青岛市畜禽屠宰管理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零售场所的明示事项。零售场所需要明示屠宰厂名称、检疫合格证明与肉品品质检验合格证明。 -/
def retailDisplaysComplete (plantName quarantineCertificate qualityCertificate : Bool) :
    Bool :=
  plantName && quarantineCertificate && qualityCertificate

theorem plantNameRequiredForDisplay (quarantine quality : Bool) :
    retailDisplaysComplete false quarantine quality = false := rfl

example : retailDisplaysComplete true true true = true := by decide
example : retailDisplaysComplete true false true = false := by decide
```

</details>

> 第二十五条　违反畜禽检疫有关规定的，由动物卫生监督机构按照动物防疫法律、法规的有关规定处理。
> 违反生猪定点屠宰、集中检疫有关规定的，按照国务院《生猪屠宰管理条例》的有关规定予以处罚。

[第 25 条 · 违法处理的规范转介 · 查看 Lean 形式化](青岛市畜禽屠宰管理条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法处理的规范转介。分别表明检疫违法与生猪定点屠宰、集中检疫规定违法的规范转介。 -/
inductive Referral where
  | animalHealthLaw
  | nationalPigSlaughterRegulation
  deriving DecidableEq

def referral (ruleViolation : Bool) (referredRules : Referral) : Option Referral :=
  if ruleViolation then some referredRules else none

theorem pigRuleViolationTriggersReferral :
    referral true .nationalPigSlaughterRegulation = some .nationalPigSlaughterRegulation := rfl

example : referral true .animalHealthLaw = some .animalHealthLaw := by decide
example : referral false .nationalPigSlaughterRegulation = none := by decide
```

</details>

### [青岛市禁止燃放烟花爆竹规定](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1045dd8b07b3)

索引公布日 2019-09-27，施行日 2020-01-01。

> 第三条　本市行政区域内，下列场所禁止燃放烟花爆竹：
> （一）机关办公场所；
> （二）文物保护单位；
> （三）机场、车站、码头等交通枢纽以及铁路线路安全保护区；
> （四）医疗机构、学校、幼儿园、老年人休养场所；
> （五）建筑物的楼顶、阳台、楼梯、走廊、窗口；
> （六）林地、绿地等重点防火区；
> （七）易燃易爆物品生产、储存单位；
> （八）储备可燃的重要物资的仓库、基地；
> （九）输变电设施安全保护区；
> （十）区（市）人民政府划定的其他场所。
> 前款所列场所，区（市）人民政府应当组织设置禁止燃放烟花爆竹的警示标识，并做好安全提示和防范工作。

[第 3 条 · 第二款禁放场所警示标识 · 查看 Lean 形式化](青岛市禁止燃放烟花爆竹规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款禁放场所警示标识。区（市）人民政府应组织在第一款所列场所设置警示标识 -/
inductive NoticeActor where
  | districtGovernment | municipalGovernment | venueOperator

def mustOrganiseSigns (actor : NoticeActor) (coveredSite : Bool) : Bool :=
  match actor with
  | .districtGovernment => coveredSite
  | _ => false

theorem districtPostsAtCoveredSite :
    mustOrganiseSigns .districtGovernment true = true := rfl

example : mustOrganiseSigns .districtGovernment false = false := rfl
example : mustOrganiseSigns .venueOperator true = false := rfl
```

</details>

> 第四条　本市行政区域内，禁止制作烟花爆竹。

[第 4 条 · 本市行政区域内的制作禁令 · 查看 Lean 形式化](青岛市禁止燃放烟花爆竹规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域内的制作禁令。按活动地点判断本条禁令的适用地域 -/
inductive FireworkActivity where
  | manufacture | sale

def barredByArticle4 (withinCity : Bool) (activity : FireworkActivity) : Bool :=
  match activity with
  | .manufacture => withinCity
  | .sale => false

theorem localManufactureBarred : barredByArticle4 true .manufacture = true := rfl

example : barredByArticle4 false .manufacture = false := rfl
example : barredByArticle4 true .sale = false := rfl
```

</details>

> 第五条　在禁止燃放烟花爆竹区域、场所内，不得销售烟花爆竹。
> 在禁止燃放烟花爆竹区域、场所之外，不得销售或者燃放拉炮、摔炮、砸炮以及其他危险性较大的烟花爆竹。

[第 5 条 · 第一款的销售禁令 · 查看 Lean 形式化](青岛市禁止燃放烟花爆竹规定.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的销售禁令。已属禁止燃放的区域或场所时，禁止销售烟花爆竹 -/
def saleBarredInCoveredPlace (coveredArea coveredSite : Bool) : Bool :=
  coveredArea || coveredSite

theorem coveredSiteBarsSale (coveredArea : Bool) :
    saleBarredInCoveredPlace coveredArea true = true := by
  simp [saleBarredInCoveredPlace]

example : saleBarredInCoveredPlace true false = true := by decide
example : saleBarredInCoveredPlace false false = false := by decide
```

</details>

> 第八条　居民委员会、村民委员会、物业服务企业应当协助有关部门做好禁止燃放烟花爆竹的相关工作，加强对居民、村民、业主的宣传教育引导。

[第 8 条 · 基层组织和物业的协助及宣传义务 · 查看 Lean 形式化](青岛市禁止燃放烟花爆竹规定.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层组织和物业的协助及宣传义务。列明居民委员会、村民委员会、物业服务企业承担本条协助及宣传教育引导义务 -/
inductive AssistanceActor where
  | residentsCommittee | villagersCommittee | propertyService | other

def hasAssistanceDuty : AssistanceActor → Bool
  | .residentsCommittee | .villagersCommittee | .propertyService => true
  | .other => false

theorem propertyServiceHasDuty : hasAssistanceDuty .propertyService = true := rfl

example : hasAssistanceDuty .villagersCommittee = true := rfl
example : hasAssistanceDuty .other = false := rfl
```

</details>

> 第九条　市、区（市）人民政府及其有关部门和街道办事处、镇人民政府，应当加强禁止燃放烟花爆竹的宣传工作。
> 广播、电视、报刊、网络等新闻媒体，应当开展禁止燃放烟花爆竹的公益宣传和舆论监督。
> 机关、企业、事业单位和其他社会组织，应当在本单位、本行业进行禁止燃放烟花爆竹的宣传教育。
> 学校和未成年人的监护人，应当对未成年人进行烟花爆竹安全知识和禁止燃放烟花爆竹教育。

[第 9 条 · 各主体的禁放宣传分工 · 查看 Lean 形式化](青岛市禁止燃放烟花爆竹规定.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各主体的禁放宣传分工。用宣传活动类别表达新闻媒体公益宣传和舆论监督、组织内部宣传以及未成年人教育等不同任务 -/
inductive PublicityActor where
  | localGovernment | media | organisation | school | guardian

inductive PublicityTask where
  | publicOutreach | publicInterestOutreach | publicOversight
  | internalEducation | minorEducation

def mustConductPublicity : PublicityActor → PublicityTask → Bool
  | .localGovernment, .publicOutreach => true
  | .media, .publicInterestOutreach | .media, .publicOversight => true
  | .organisation, .internalEducation | .school, .internalEducation => true
  | .school, .minorEducation | .guardian, .minorEducation => true
  | _, _ => false

theorem mediaHasBothDuties :
    mustConductPublicity .media .publicInterestOutreach = true ∧
    mustConductPublicity .media .publicOversight = true := ⟨rfl, rfl⟩

example : mustConductPublicity .guardian .minorEducation = true := rfl
example : mustConductPublicity .guardian .publicOversight = false := rfl
```

</details>

> 第十二条　对违法制作、销售、运输、携带、邮寄烟花爆竹或者未经批准进行大型焰火燃放活动的，由相关行政执法部门依照《烟花爆竹安全管理条例》的规定予以处罚。
> 对没收的非法烟花爆竹以及被弃置的烟花爆竹,由公安机关组织销毁、处置。

[第 12 条 · 第二款处置组织权限 · 查看 Lean 形式化](青岛市禁止燃放烟花爆竹规定.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款处置组织权限。公安机关组织处置没收的非法烟花爆竹或被弃置的烟花爆竹，保留第一款异法转介和处置技术于原文 -/
def publicSecurityOrganisesDisposal (confiscatedIllegal abandoned : Bool) : Bool :=
  confiscatedIllegal || abandoned

theorem abandonedItemPublicSecurity (confiscatedIllegal : Bool) :
    publicSecurityOrganisesDisposal confiscatedIllegal true = true := by
  simp [publicSecurityOrganisesDisposal]

example : publicSecurityOrganisesDisposal true false = true := by decide
example : publicSecurityOrganisesDisposal false false = false := by decide
```

</details>

### [青岛市种业促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007)

索引公布日 2024-11-20，施行日 2025-01-01。

> 第二条　本市行政区域内农作物、畜禽、水产、林草、农业微生物等领域种业发展促进工作，适用本条例。
> 前款所列领域种业相关的品种管理、生产经营以及监督管理等，依照有关法律法规的规定执行。

[第 2 条 · 本市种业促进工作的适用范围及转介 · 查看 Lean 形式化](青岛市种业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市种业促进工作的适用范围及转介。在本市所列等领域的种业促进工作适用本条例，相关品种管理、生产经营及监管事项依有关法律法规执行 -/
inductive SeedMatter where
  | promotion | varietyAdministration | productionAndBusiness | supervision

def localPromotionRules (withinCity withinScope : Bool) (matter : SeedMatter) : Bool :=
  match matter with
  | .promotion => withinCity && withinScope
  | _ => false

def refersToOtherRules (withinCity withinScope : Bool) (matter : SeedMatter) : Bool :=
  match matter with
  | .promotion => false
  | _ => withinCity && withinScope

theorem managementUsesOtherRules :
    refersToOtherRules true true .varietyAdministration = true := rfl

example : localPromotionRules true true .promotion = true := rfl
example : localPromotionRules false true .promotion = false := rfl
```

</details>

> 第三条　本市按照国家种业振兴决策部署和种业发展相关规划要求，加强种质资源保护，激励种业自主创新，强化企业主体作用，优化种业发展环境，加快构建现代种业体系，促进种业科技自立自强、种源自主可控。

[第 3 条 · 国家部署及种业发展规划的对接 · 查看 Lean 形式化](青岛市种业促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家部署及种业发展规划的对接。将国家决策部署及相关规划作为本市制定种业促进工作的两个依据 -/
def promotionAligned (nationalDecisions relevantPlans : Bool) : Bool :=
  nationalDecisions && relevantPlans

theorem planningAlignmentNeeded (nationalDecisions : Bool) :
    promotionAligned nationalDecisions false = false := by
  simp [promotionAligned]

example : promotionAligned true true = true := by decide
example : promotionAligned false true = false := by decide
```

</details>

> 第七条　种质资源保护区（地）、种质资源库（圃）、畜禽遗传资源保种场、水产原良种场等的种质资源保护单位，应当按照职责或者服务协议，开展种质资源收集、整理、鉴定、登记、保存、评价、更新、交流、利用等工作。
> 鼓励种质资源保护单位开展或者与科研院所、高等院校、种业企业合作开展种质资源保护利用科学技术研究，筛选、创制优异种质，培育本地优势特色品种。

[第 7 条 · 第一款行政分工 · 查看 Lean 形式化](青岛市种业促进条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款行政分工。保护单位按职责或者服务协议承担相关工作，具体生物工作及第二款技术内容留在原文 -/
def protectionWorkAssigned (byDuty byServiceAgreement : Bool) : Bool :=
  byDuty || byServiceAgreement

theorem serviceAgreementSuffices (byDuty : Bool) :
    protectionWorkAssigned byDuty true = true := by
  simp [protectionWorkAssigned]

example : protectionWorkAssigned true false = true := by decide
example : protectionWorkAssigned false false = false := by decide
```

</details>

> 第十条　支持科研院所、高等院校、种业企业加强种业基础性、前沿性研究和应用技术研究以及生物育种技术研究，加强关键核心技术攻关和前沿技术突破，培育具有自主知识产权的优良品种。
> 鼓励将常规育种和生物育种有机结合开展育种创新，支持设立生物育种研发机构，支持生物技术企业提供基因测序、数据分析、基因编辑等育种服务，促进生物育种技术推广应用。

[第 10 条 · 第一款获得支持的组织范围 · 查看 Lean 形式化](青岛市种业促进条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款获得支持的组织范围。按第一款列明科研院所、高等院校及种业企业三个组织类别 -/
inductive ResearchOrganisation where
  | institute | university | seedEnterprise | other

def listedResearchOrganisation : ResearchOrganisation → Bool
  | .institute | .university | .seedEnterprise => true
  | .other => false

theorem universityListed : listedResearchOrganisation .university = true := rfl

example : listedResearchOrganisation .seedEnterprise = true := rfl
example : listedResearchOrganisation .other = false := rfl
```

</details>

> 第十一条　支持种业企业创建重点实验室、技术创新中心、研发中心等各类育种研发机构和平台，鼓励种业企业与科研院所、高等院校组建创新联合体、共建实验室和种业创新研发中心，开展育种联合攻关、集中攻关等创新合作，建立商业化育种体系。

[第 11 条 · 企业创建研发机构和平台的支持对象 · 查看 Lean 形式化](青岛市种业促进条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业创建研发机构和平台的支持对象。依据条文判断企业创建明确列举的机构或平台是否落入本条列举范围 -/
inductive ResearchPlatform where
  | keyLaboratory | technologyInnovationCentre | researchCentre | other

def listedPlatformSupport (seedEnterprise : Bool) (platform : ResearchPlatform) : Bool :=
  match platform with
  | .keyLaboratory | .technologyInnovationCentre | .researchCentre => seedEnterprise
  | .other => false

theorem innovationCentreListed :
    listedPlatformSupport true .technologyInnovationCentre = true := rfl

example : listedPlatformSupport true .keyLaboratory = true := rfl
example : listedPlatformSupport false .researchCentre = false := rfl
```

</details>

### [青岛市红十字会条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f)

索引公布日 2025-11-20，施行日 2026-01-01。

> 第三条　红十字会是中国共产党领导下的群团组织，是从事人道主义工作的社会救助团体，是党和政府在人道领域的助手和联系群众的桥梁纽带，依照法律、法规和中国红十字会章程独立自主开展工作。

[第 3 条 · 自主开展工作的规范依据 · 查看 Lean 形式化](青岛市红十字会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自主开展工作的规范依据。独立自主开展工作依照法律、法规和中国红十字会章程 -/
def independentWorkCompliant (law regulations charter : Bool) : Bool :=
  law && regulations && charter

theorem charterComplianceRequired (law regulations : Bool) :
    independentWorkCompliant law regulations false = false := by
  simp [independentWorkCompliant]

example : independentWorkCompliant true true true = true := by decide
example : independentWorkCompliant true false true = false := by decide
```

</details>

> 第七条　市、区（市）按照行政区域建立红十字会，依法取得社会团体法人资格，设置独立的财务、办公场所，配备专职工作人员。
> 镇、街道、村、社区和学校、医疗机构、企业等单位，根据需要可以建立红十字会基层组织，并为其开展工作提供必要保障。
> 上级红十字会指导下级红十字会工作。

[第 7 条 · 市和区（市）红十字会设置要求 · 查看 Lean 形式化](青岛市红十字会条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和区（市）红十字会设置要求。市和区（市）依法取得法人资格，并具备独立财务、办公场所及专职工作人员 -/
inductive SocietyLevel where
  | city | district | grassroots

def meetsMandatorySetup (level : SocietyLevel)
    (legalPerson independentFinance office fullTimeStaff : Bool) : Bool :=
  match level with
  | .city | .district => legalPerson && independentFinance && office && fullTimeStaff
  | .grassroots => true

theorem districtNeedsFullTimeStaff (legalPerson independentFinance office : Bool) :
    meetsMandatorySetup .district legalPerson independentFinance office false = false := by
  simp [meetsMandatorySetup]

example : meetsMandatorySetup .city true true true true = true := by decide
example : meetsMandatorySetup .city true false true true = false := by decide
```

</details>

> 第三十三条　市、区（市）红十字会财产的收入和使用情况，依法接受财政、审计、税务等部门的监督。
> 市、区（市）红十字会接受社会捐赠及其使用情况，依法接受民政部门的监督。

[第 33 条 · 财产及社会捐赠监督分工 · 查看 Lean 形式化](青岛市红十字会条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财产及社会捐赠监督分工。市和区（市）红十字会财产收入及使用接受财政、审计和税务等部门监督，社会捐赠的接受和使用接受民政部门监督 -/
inductive OversightDepartment where
  | finance | audit | taxation | civilAffairs

inductive OversightSubject where
  | propertyRevenueAndUse | donationReceiptAndUse

def expresslyOversees : OversightDepartment → OversightSubject → Bool
  | .finance, .propertyRevenueAndUse | .audit, .propertyRevenueAndUse
  | .taxation, .propertyRevenueAndUse | .civilAffairs, .donationReceiptAndUse => true
  | _, _ => false

theorem civilAffairsOverseesDonations :
    expresslyOversees .civilAffairs .donationReceiptAndUse = true := rfl

example : expresslyOversees .audit .propertyRevenueAndUse = true := rfl
example : expresslyOversees .audit .donationReceiptAndUse = false := rfl
```

</details>

### [青岛市职业教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35)

索引公布日 2015-09-24。

> 第三条　建立和完善政府推动、市场引导、行业指导、社会参与的职业教育办学体制。

[第 3 条 · 职业教育办学体制 · 查看 Lean 形式化](青岛市职业教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业教育办学体制。体制包含政府推动、市场引导、行业指导、社会参与。 -/
def educationSystem (government market industry society : Bool) : Bool :=
  government && market && industry && society

theorem noParticipation (government market industry : Bool) :
    educationSystem government market industry false = false := by
  simp [educationSystem]

example : educationSystem true true true true = true := by decide
example : educationSystem true true false true = false := by decide
```

</details>

> 第五十二条　人力资源社会保障部门应当会同教育部门建立职业教育毕业生就业和创新创业服务体系,有关部门应当为职业教育毕业生提供就业、创新创业等服务。

[第 52 条 · 毕业生服务 · 查看 Lean 形式化](青岛市职业教育条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 毕业生服务。人社部门会同教育部门建立服务体系，有关部门为毕业生提供就业、创新创业服务。 -/
def graduateServices (humanResources education employment innovation : Bool) : Bool :=
  humanResources && education && employment && innovation

theorem educationCooperationRequired (hr jobs innovation : Bool) :
    graduateServices hr false jobs innovation = false := by
  simp [graduateServices]

example : graduateServices true true true true = true := by decide
example : graduateServices true true true false = false := by decide
```

</details>

### [青岛市胶州湾保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第三十四条　胶州湾沿岸陆域范围内生产、储存危险化学品的单位，应当根据其生产、储存的危险化学品的种类和危险特性，按照国家标准、行业标准或者国家有关规定在作业场所设置相应的安全设施、设备，并进行经常性维护、保养，保证安全设施、设备的正常使用。

[第 34 条 · 行政义务 · 查看 Lean 形式化](青岛市胶州湾保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政义务。胶州湾沿岸危险化学品生产储存单位须按适用标准设置并维护设施。 -/
def baySafetyEquipmentDuty34 (withinJiaozhouBayShore hazardousProduction hazardousStorage relevantStandard equipmentInstalled maintained : Bool) : Bool := withinJiaozhouBayShore && (hazardousProduction || hazardousStorage) && relevantStandard && equipmentInstalled && maintained
theorem baySafetyEquipmentDuty34Positive : baySafetyEquipmentDuty34 true false true true true true = true := rfl
example : baySafetyEquipmentDuty34 true false true true true true = true := rfl
example : baySafetyEquipmentDuty34 false false true true true true = false := rfl
```

</details>

### [青岛市表彰与保护见义勇为公民条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca)

索引公布日 2010-11-25。

> 第五条　对市人民政府授予"青岛市见义勇为公民"称号的公民，颁发荣誉证书，给予一次性奖励；具有本市常住户口的，经有关部门批准，可以按下列规定享受有关待遇：
> (一)正在待岗或失业的，优先安排上岗或就业；
> (二)现为农业人口的，办理农转非；
> (三)正在就学的，在其升学和毕业分配时，予以照顾；
> (四)现为现役军人的，在其转业或复员时，优先予以安置。
> 公民有见义勇为行为，尚达不到授予"青岛市见义勇为公民"称号条件的，区(市)人民政府及有关部门可以给予相应的表彰和奖励。

[第 5 条 · 市级称号奖励、常住户口待遇和区市表彰 · 查看 Lean 形式化](青岛市表彰与保护见义勇为公民条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级称号奖励、常住户口待遇和区市表彰。市政府授予称号即触发证书和一次性奖励。常住户口、部门批准及对应情形是有关待遇的条件。未达称号条件时，区市可以表彰。 -/
def cityAwardPackage (cityTitle : Bool) : Bool × Bool :=
  if cityTitle then (true, true) else (false, false)

def listedPreference (cityTitle resident approved qualifyingSituation : Bool) : Bool :=
  cityTitle && resident && approved && qualifyingSituation

def localRecognitionPermitted (righteousAct meetsCityTitleCriteria : Bool) : Bool :=
  righteousAct && !meetsCityTitleCriteria

theorem residentRequiredForPreference (title approved situation : Bool) :
    listedPreference title false approved situation = false := by
  simp [listedPreference]

example : cityAwardPackage true = (true, true) := by decide
example : listedPreference true true true true = true := by decide
example : listedPreference true true false true = false := by decide
example : localRecognitionPermitted true false = true := by decide
example : localRecognitionPermitted true true = false := by decide
```

</details>

> 第十三条　对市人民政府授予"青岛市见义勇为公民"称号的公民，按规定给予办理终身人身保险。

[第 13 条 · 民事保障待遇的保险期限 · 查看 Lean 形式化](青岛市表彰与保护见义勇为公民条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民事保障待遇的保险期限。市政府授予称号的公民按规定办理人身保险，条文指定为终身。 -/
inductive CoverageTerm where
  | lifetime
  deriving DecidableEq

def prescribedTerm (cityTitle : Bool) : Option CoverageTerm :=
  if cityTitle then some .lifetime else none

theorem cityTitleGivesLifetimeTerm : prescribedTerm true = some .lifetime := rfl

example : prescribedTerm true = some .lifetime := by decide
example : prescribedTerm false = none := by decide
```

</details>

> 第十四条　见义勇为的公民或有关人员，对不履行救治、保护见义勇为公民职责的单位，可以向社会治安综合治理工作机构举报。

[第 14 条 · 职责不履行的举报资格 · 查看 Lean 形式化](青岛市表彰与保护见义勇为公民条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职责不履行的举报资格。见义勇为的公民或有关人员可以就相关单位不履行法定职责向条文指定机构举报。 -/
def reportPermitted (righteousCitizen concernedPerson dutyFailure : Bool) : Bool :=
  (righteousCitizen || concernedPerson) && dutyFailure

theorem concernedPersonMayReportFailure (citizen : Bool) :
    reportPermitted citizen true true = true := by simp [reportPermitted]

example : reportPermitted true false true = true := by decide
example : reportPermitted false true false = false := by decide
example : reportPermitted false false true = false := by decide
```

</details>

### [青岛市轨道交通条例](https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f)

索引公布日 2018-07-27，施行日 2015-09-01。

> 第三十八条　禁止下列危害轨道交通设施设备的行为：
> 1.  损坏车辆、隧道、轨道、线网、路基、车站、桥梁等设施设备；
> 2.  损坏和干扰电缆、机电设备、自动售检票系统、通信信号系统；
> 3.  损坏、移动、遮盖各种安全、消防警示标志、疏散导向标志、测量设施以及安全防护设备；
> 4.  非紧急状态下启动紧急装置；
> （五）其他危害轨道交通设施设备的行为。
> [第五章 安全与应急管理]{.smallcaps}

[第 38 条 · 禁止损坏轨道设施及非法启用装置 · 查看 Lean 形式化](青岛市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止损坏轨道设施及非法启用装置。危害轨道交通设施的损坏干扰行为、非紧急状态启动紧急装置均被禁止 -/
def railFacilityDamageProhibited (railTransitFacility damagesOrInterferes activatesEmergencyDevice emergency : Bool) : Bool :=
  railTransitFacility && (damagesOrInterferes || (activatesEmergencyDevice && !emergency))

theorem railFacilityDamageProhibitedBoundary :
    railFacilityDamageProhibited true true true true = true ∧ railFacilityDamageProhibited true false true true = false := by decide

example : railFacilityDamageProhibited true true true true = true := by decide
example : railFacilityDamageProhibited true false true true = false := by decide
```

</details>

### [青岛市集会游行示威若干规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127)

索引公布日 2010-11-25。

> 第三条　本市集会、游行、示威的主管机关是集会、游行、示威举行地的区公安分局、县级市公安局。游行、示威路线经过本市两个以上区、县级市的，主管机关是青岛市公安局。

[第 3 条 · 主管机关的地域分工 · 查看 Lean 形式化](青岛市集会游行示威若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管机关的地域分工。通常由举行地的区公安分局或县级市公安局主管，跨两个以上区或县级市的游行、示威由市公安局主管。 -/
inductive CompetentAuthority where
  | local | municipal
  deriving DecidableEq

def competentAuthority (marchOrDemonstration : Bool) (districts : Nat) : CompetentAuthority :=
  if marchOrDemonstration && decide (2 ≤ districts) then .municipal else .local

theorem crossDistrictCompetence (districts : Nat) (h : 2 ≤ districts) :
    competentAuthority true districts = .municipal := by
  simp [competentAuthority, h]

example : competentAuthority true 1 = .local := by decide
example : competentAuthority true 2 = .municipal := by decide
```

</details>

> 第十八条　为维护正常的工作秩序，在集会、游行、示威过程中，主管机关可以在下列单位所在地附近设置临时警戒线，未经人民警察许可，不得逾越：
> (一)中国共产党青岛市委员会、市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院、海军北海舰队机关、青岛警备区机关和其他要害部门；
> (二)各区、县级市党政领导机关，驻地军事领导机关；
> (三)市和区、县级市报社、广播电台、电视台等重要新闻单位。

[第 18 条 · 临时警戒线的行政权限及许可 · 查看 Lean 形式化](青岛市集会游行示威若干规定.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时警戒线的行政权限及许可。集会游行示威过程中主管机关可在法定单位附近设置临时警戒线，依法越线需人民警察许可 -/
def temporaryAssemblyBoundaryAuthorization (assemblyMarchOrDemonstration nearListedInstitution competentAuthority maintainsOrdinaryWorkOrder : Bool) : Bool :=
  assemblyMarchOrDemonstration && nearListedInstitution && competentAuthority && maintainsOrdinaryWorkOrder

theorem temporaryAssemblyBoundaryAuthorizationBoundary :
    temporaryAssemblyBoundaryAuthorization true true true true = true ∧ temporaryAssemblyBoundaryAuthorization true true true false = false := by decide

example : temporaryAssemblyBoundaryAuthorization true true true true = true := by decide
example : temporaryAssemblyBoundaryAuthorization true true true false = false := by decide
```

</details>

### [青岛市预算审查监督条例](https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140)

索引公布日 2019-11-29，施行日 2020-01-01。

> 第二十四条　市人民代表大会主席团会议通过的审查结果报告印发市人民代表大会会议。关于批准预算的决议草案，提请市人民代表大会全体会议进行表决。

[第 24 条 · 全文 · 查看 Lean 形式化](青岛市预算审查监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。审查结果经主席团通过印发，预算批准决议草案交全体会议表决。 -/
def budgetReviewProcedure24 (presidiumPassedReport distributedToCongress approvalDraft fullCongressVote : Bool) : Bool := presidiumPassedReport && distributedToCongress && approvalDraft && fullCongressVote
theorem budgetReviewProcedure24Positive : budgetReviewProcedure24 true true true true = true := rfl
example : budgetReviewProcedure24 true true true true = true := rfl
example : budgetReviewProcedure24 true true true false = false := rfl
```

</details>

### [青岛市预算绩效管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0)

索引公布日 2014-09-26。

> 第七条　除涉及国家秘密的内容外，财政部门应当定期公布预算绩效管理工作情况，预算部门应当向社会公开绩效目标、预算安排以及专项资金的项目承担单位、项目内容、支出用途、绩效评价结果等信息。

[第 7 条 · 预算绩效的公开义务与秘密例外 · 查看 Lean 形式化](青岛市预算绩效管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预算绩效的公开义务与秘密例外。财政部门定期公布管理情况，预算部门向社会公开所列项目信息，涉及国家秘密除外 -/
def publicBudgetPerformanceDisclosure (stateSecret financeDepartment periodicPerformanceDisclosure budgetDepartment listedProjectDisclosure : Bool) : Bool :=
  !stateSecret && ((financeDepartment && periodicPerformanceDisclosure) || (budgetDepartment && listedProjectDisclosure))

theorem publicBudgetPerformanceDisclosureBoundary :
    publicBudgetPerformanceDisclosure false true true true true = true ∧ publicBudgetPerformanceDisclosure true true true true true = false := by decide

example : publicBudgetPerformanceDisclosure false true true true true = true := by decide
example : publicBudgetPerformanceDisclosure true true true true true = false := by decide
```

</details>

> 第二十二条　除因政策变化、突发事件等客观原因影响绩效目标实现外，对预算执行中无绩效、明显低于或者严重偏离预期绩效目标的项目，预算部门应当交回相应未执行部分的预算资金，财政部门应当按照规定相应调整预算。

[第 22 条 · 绩效偏离项目退回未执行预算 · 查看 Lean 形式化](青岛市预算绩效管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绩效偏离项目退回未执行预算。执行中无绩效或明显偏低、严重偏离绩效目标且无客观原因例外时交回未执行部分 -/
def unspentBudgetReturnRequired (duringBudgetExecution noPerformance clearlyBelowTarget seriousDeviation unspentFunds objectiveCauseAffected : Bool) : Bool :=
  duringBudgetExecution && (noPerformance || clearlyBelowTarget || seriousDeviation) && unspentFunds && !objectiveCauseAffected

theorem unspentBudgetReturnRequiredBoundary :
    unspentBudgetReturnRequired true true true true true false = true ∧ unspentBudgetReturnRequired true true true true true true = false := by decide

example : unspentBudgetReturnRequired true true true true true false = true := by decide
example : unspentBudgetReturnRequired true true true true true true = false := by decide
```

</details>

### [青岛市旅游条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0)

索引公布日 2026-03-31。

> 第七十二条　本条例自2026年5月1日起施行。

[第 72 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [青岛市个体工商户和私营企业权益保护条例](原文/青岛市个体工商户和私营企业权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 4 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 5 条 · 禁止事项正反记录核对](条文补录9701.lean#L32) · [第 6 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 7 条 · 主体许可行为](条文补录901.lean#L38) · [第 8 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 9 条 · 可选行为记录](条文补录9901.lean#L12) · [第 10 条 · 主体许可行为](条文补录901.lean#L51) · [第 11 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 12 条 · 适用语境与行使权利](条文补录13801.lean#L28) · [第 13 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 14 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 16 条 · 主体许可行为](条文补录901.lean#L64) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [18](青岛市个体工商户和私营企业权益保护条例.lean#L61) · [第 19 条 · 主体许可行为](条文补录901.lean#L77) · [20](青岛市个体工商户和私营企业权益保护条例.lean#L11) · [21](青岛市个体工商户和私营企业权益保护条例.lean#L33) · [第 22 条 · 通知告知要求](条文补录2401.lean#L11) · [第 23 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 24 条 · 鼓励事项](条文补录1501.lean#L12) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 29 条 · 何时开始施行](条文补录14203.lean#L28) |
| [青岛市产业工人队伍建设促进条例](原文/青岛市产业工人队伍建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L336) · [第 7 条 · 规定要求核对](条文补录1401.lean#L39) · [第 8 条 · 加强工作](条文补录1701.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L340) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 13 条 · 组织活动](条文补录1701.lean#L51) · [第 14 条 · 主体许可行为](条文补录901.lean#L116) · [第 15 条 · 义务](行为规范001.lean#L344) · [第 16 条 · 支持事项](条文补录1501.lean#L82) · [第 17 条 · 义务](行为规范001.lean#L348) · [第 18 条 · 并列三项任务](条文补录1101.lean#L117) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 20 条 · 并列两项任务](条文补录1101.lean#L130) · [第 21 条 · 支持事项](条文补录1501.lean#L96) · [第 22 条 · 并列两项任务](条文补录1101.lean#L143) · [第 23 条 · 义务](行为规范001.lean#L352) · [第 24 条 · 条件许可行为](条文补录901.lean#L129) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 26 条 · 并列两项任务](条文补录1101.lean#L156) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 29 条 · 组织开展活动](条文补录1701.lean#L64) · [第 30 条 · 组织职责核对](条文补录2801.lean#L104) · [第 31 条 · 支持事项](条文补录1501.lean#L110) · [第 32 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [35](青岛市产业工人队伍建设促进条例.lean#L11) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 37 条 · 组织开展职责核对](条文补录2801.lean#L117) · [第 38 条 · 办理程度核对](条文补录2501.lean#L26) · [第 39 条 · 并列两项任务](条文补录1101.lean#L169) · [第 40 条 · 义务](行为规范001.lean#L356) · [第 41 条 · 并列三项任务](条文补录1101.lean#L182) · [第 42 条 · 何时开始施行](条文补录001.lean#L53) |
| [青岛市人民代表大会代表建议、批评和意见工作条例](原文/青岛市人民代表大会代表建议、批评和意见工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](青岛市人民代表大会代表建议、批评和意见工作条例.lean#L11) · [第 3 条 · 并列行为核对](条文补录2301.lean#L54) · [第 4 条 · 依法履行事项核对](条文补录5501.lean#L12) · [5](青岛市人民代表大会代表建议、批评和意见工作条例.lean#L27) · [第 6 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 7 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L363) · [第 9 条 · 明示途径核对](条文补录2701.lean#L51) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 12 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 并列义务](条文补录401.lean#L41) · [第 14 条 · 期限余量](数值规则.lean#L38) · [第 15 条 · 办理管理主体](条文补录2201.lean#L12) · [第 16 条 · 分句条件义务](条文补录601.lean#L79) · [第 17 条 · 义务](行为规范001.lean#L367) · [第 18 条 · 条件义务](条文补录401.lean#L54) · [第 19 条 · 工作日数余量](条文补录001.lean#L66) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 22 条 · 义务](行为规范001.lean#L371) · [第 23 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 24 条 · 阶段义务](条文补录501.lean#L54) · [第 25 条 · 数量上限](条文补录101.lean#L13) · [第 26 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 27 条 · 义务](行为规范001.lean#L375) · [第 28 条 · 分句条件义务](条文补录601.lean#L92) · [第 29 条 · 及时办理](条文补录1201.lean#L52) · [第 30 条 · 公示公开要求](条文补录2401.lean#L24) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 32 条 · 及时办理](条文补录1201.lean#L65) · [第 33 条 · 义务](行为规范001.lean#L379) · [第 34 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 35 条 · 办理管理主体](条文补录2201.lean#L25) · [第 36 条 · 条件权利行使](条文补录901.lean#L142) · [第 37 条 · 周期办理](条文补录1201.lean#L78) · [第 38 条 · 义务](行为规范001.lean#L383) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 40 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 41 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 42 条 · 何时开始施行](条文补录001.lean#L80) |
| [青岛市价格监测条例](原文/青岛市价格监测条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](青岛市价格监测条例.lean#L11) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 4 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 并列四项任务](条文补录1101.lean#L195) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 7 条 · 义务](行为规范001.lean#L405) · [第 8 条 · 全部条件](条文补录001.lean#L110) · [第 9 条 · 阶段义务](条文补录501.lean#L80) · [第 10 条 · 任一情形](条文补录001.lean#L127) · [第 11 条 · 期限余量](数值规则.lean#L65) · [第 12 条 · 义务](行为规范001.lean#L409) · [13](青岛市价格监测条例.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L413) · [第 15 条 · 阶段义务](条文补录501.lean#L93) · [第 16 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 17 条 · 义务](行为规范001.lean#L417) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 20 条 · 并列行为核对](条文补录2301.lean#L82) · [第 21 条 · 分项义务](条文补录301.lean#L50) · [第 22 条 · 义务](行为规范001.lean#L421) · [第 23 条 · 及时办理](条文补录1201.lean#L104) · [第 24 条 · 清单义务适用](条文补录2001.lean#L13) · [第 25 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 26 条 · 制定文件](条文补录1601.lean#L129) · [第 27 条 · 当时授权分支核对](条文补录3701.lean#L12) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 29 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 30 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 31 条 · 任一情形](条文补录001.lean#L143) · [第 32 条 · 罚款区间](条文补录001.lean#L160) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 34 条 · 何时开始施行](条文补录14203.lean#L73) |
| [青岛市停车场条例](原文/青岛市停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L89) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L526) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 鼓励事项](条文补录1501.lean#L166) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 9 条 · 分句条件义务](条文补录601.lean#L157) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L143) · [第 11 条 · 义务](行为规范001.lean#L530) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 13 条 · 义务](行为规范001.lean#L534) · [第 14 条 · 条件义务](条文补录401.lean#L197) · [第 15 条 · 条件下的两项禁止](条文补录601.lean#L170) · [16](青岛市停车场条例.lean#L11) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L25) · [19](青岛市停车场条例.lean#L31) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 21 条 · 条件义务](条文补录401.lean#L210) · [第 22 条 · 阶段义务](条文补录501.lean#L158) · [第 23 条 · 可选办理方式](条文补录3101.lean#L82) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 25 条 · 阶段义务](条文补录501.lean#L171) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 27 条 · 分句条件义务](条文补录601.lean#L196) · [28](青岛市停车场条例.lean#L53) · [第 29 条 · 适用语境与履行义务](条文补录14207.lean#L11) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 31 条 · 任一情形](条文补录001.lean#L315) · [第 32 条 · 条件义务](条文补录401.lean#L223) · [第 33 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 35 条 · 适用语境与履行义务](条文补录14207.lean#L28) · [第 36 条 · 会同办理](条文补录1201.lean#L117) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 38 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 39 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 40 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 41 条 · 适用语境与履行义务](条文补录14207.lean#L45) · [第 42 条 · 分项义务](条文补录301.lean#L107) · [第 43 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 45 条 · 分项义务](条文补录301.lean#L130) · [第 46 条 · 禁止](行为规范001.lean#L538) · [第 47 条 · 义务](行为规范001.lean#L542) · [第 48 条 · 义务](行为规范001.lean#L546) · [第 49 条 · 分句条件义务](条文补录601.lean#L209) · [第 50 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 51 条 · 义务](行为规范001.lean#L550) · [第 52 条 · 适用语境与履行义务](条文补录14207.lean#L62) · [第 53 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 54 条 · 期限余量](数值规则.lean#L92) · [第 55 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 56 条 · 义务](行为规范001.lean#L554) · [第 57 条 · 职责分工事项](条文补录801.lean#L101) · [第 58 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 59 条 · 主体权利行使](条文补录901.lean#L168) · [第 60 条 · 义务](行为规范001.lean#L558) · [第 61 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 62 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 63 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 64 条 · 罚款区间](条文补录001.lean#L334) · [第 65 条 · 罚款区间](条文补录001.lean#L349) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 67 条 · 法律法规转致](条文补录1001.lean#L91) · [第 68 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 69 条 · 何时开始施行](条文补录14203.lean#L101) |
| [青岛市全民义务植树条例](原文/青岛市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc) | 22 | [1](青岛市全民义务植树条例.lean#L11) · [第 2 条 · 义务](行为规范001.lean#L565) · [3](青岛市全民义务植树条例.lean#L22) · [第 4 条 · 义务](行为规范001.lean#L569) · [第 5 条 · 义务](行为规范001.lean#L573) · [6](青岛市全民义务植树条例.lean#L34) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L577) · [第 9 条 · 义务](行为规范001.lean#L581) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 11 条 · 主体许可行为](条文补录901.lean#L181) · [第 12 条 · 比例下限](条文补录101.lean#L50) · [13](青岛市全民义务植树条例.lean#L46) · [14](青岛市全民义务植树条例.lean#L60) · [第 15 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [16](青岛市全民义务植树条例.lean#L72) · [17](青岛市全民义务植树条例.lean#L83) · [第 18 条 · 罚款区间](数值规则.lean#L105) · [第 19 条 · 条件许可行为](条文补录901.lean#L194) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 22 条 · 何时开始施行](条文补录14203.lean#L115) |
| [青岛市全民健身条例](原文/青岛市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L150) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 并列义务](条文补录401.lean#L236) · [第 5 条 · 并列三项任务](条文补录1101.lean#L260) · [第 6 条 · 各级职责](条文补录701.lean#L40) · [第 7 条 · 加强工作](条文补录1701.lean#L90) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 9 条 · 层级履行核对](条文补录4701.lean#L58) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 11 条 · 义务](行为规范001.lean#L588) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L592) · [14](青岛市全民健身条例.lean#L14) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 16 条 · 日数余量](条文补录001.lean#L362) · [第 17 条 · 规划方案核对](条文补录1401.lean#L65) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 19 条 · 义务](行为规范001.lean#L596) · [第 20 条 · 提前量](条文补录101.lean#L63) · [第 21 条 · 鼓励事项](条文补录1501.lean#L180) · [第 22 条 · 条件义务](条文补录401.lean#L249) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 24 条 · 逐年办理](条文补录1201.lean#L130) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 26 条 · 鼓励事项](条文补录1501.lean#L194) · [第 27 条 · 义务](行为规范001.lean#L600) · [第 28 条 · 为字限定与同案行为核对](条文补录8101.lean#L56) · [第 29 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 30 条 · 村居委员会职责](条文补录701.lean#L53) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 32 条 · 两项禁止](条文补录601.lean#L222) · [第 33 条 · 义务](行为规范001.lean#L604) · [第 34 条 · 义务](行为规范001.lean#L608) · [第 35 条 · 义务](行为规范001.lean#L612) · [第 36 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 37 条 · 健全或完善事项](条文补录1601.lean#L181) · [第 38 条 · 义务](行为规范001.lean#L616) · [第 39 条 · 义务](行为规范001.lean#L620) · [第 40 条 · 义务](行为规范001.lean#L624) · [第 41 条 · 并列三项任务](条文补录1101.lean#L273) · [第 42 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 43 条 · 职责分工事项](条文补录801.lean#L116) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 45 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 46 条 · 倍数罚款](条文补录101.lean#L75) · [第 47 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 50 条 · 何时开始施行](条文补录001.lean#L376) |
| [青岛市公路路政管理条例](原文/青岛市公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14204.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 职责分工事项](条文补录801.lean#L131) · [第 4 条 · 义务](行为规范001.lean#L631) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 7 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 8 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [9](青岛市公路路政管理条例.lean#L71) · [第 10 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 11 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 13 条 · 触发事实下的义务记录](条文补录14808.lean#L13) · [第 14 条 · 期限余量](数值规则.lean#L118) · [15](青岛市公路路政管理条例.lean#L11) · [第 16 条 · 并列行为核对](条文补录2301.lean#L96) · [第 17 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 19 条 · 及时办理](条文补录1201.lean#L143) · [第 20 条 · 及时办理](条文补录1201.lean#L156) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [23](青岛市公路路政管理条例.lean#L31) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 26 条 · 符合要求核对](条文补录3801.lean#L26) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 29 条 · 罚款上限](条文补录101.lean#L89) · [第 30 条 · 罚款上限](条文补录101.lean#L100) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 32 条 · 罚款上限](条文补录101.lean#L116) · [第 33 条 · 罚款上限](条文补录101.lean#L127) · [第 34 条 · 罚款上限](条文补录101.lean#L138) · [第 35 条 · 罚款上限](条文补录101.lean#L149) · [第 36 条 · 罚款上限](条文补录101.lean#L160) · [37](青岛市公路路政管理条例.lean#L46) · [第 38 条 · 日数余量](条文补录001.lean#L389) · [第 39 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 40 条 · 单独分句中的选择办理](条文补录16401.lean#L101) · [第 41 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 42 条 · 何时开始施行](条文补录14203.lean#L132) |
| [青岛市养犬管理条例](原文/青岛市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142) | 23 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 公告发布主体](条文补录2201.lean#L77) · [第 3 条 · 职责分工事项](条文补录801.lean#L146) · [第 4 条 · 并列两项任务](条文补录1101.lean#L286) · [第 5 条 · 适用语境与禁止行为](条文补录14821.lean#L11) · [第 6 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [8](青岛市养犬管理条例.lean#L11) · [第 9 条 · 分项义务](条文补录301.lean#L166) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 11 条 · 立即办理](条文补录1201.lean#L169) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 13 条 · 立即办理](条文补录1201.lean#L182) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 16 条 · 日数余量](条文补录001.lean#L403) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 18 条 · 义务](行为规范001.lean#L638) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 20 条 · 罚款区间](条文补录001.lean#L418) · [第 21 条 · 罚款区间](数值规则.lean#L132) · [第 22 条 · 罚款区间](条文补录001.lean#L435) · [第 23 条 · 何时开始施行](条文补录14203.lean#L149) |
| [青岛市养老服务促进条例](原文/青岛市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 适应关系核对](条文补录2701.lean#L103) · [第 3 条 · 村居委员会职责](条文补录701.lean#L66) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 5 条 · 工作措施与目标分列核对](条文补录14815.lean#L12) · [第 6 条 · 明确事项核对](条文补录3001.lean#L25) · [第 7 条 · 分句条件义务](条文补录601.lean#L248) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 9 条 · 条件义务](条文补录401.lean#L262) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 11 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 12 条 · 两项禁止](条文补录601.lean#L261) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 14 条 · 机构身份与应办事项记录](条文补录14812.lean#L46) · [第 15 条 · 组织活动](条文补录1701.lean#L103) · [第 16 条 · 鼓励事项](条文补录1501.lean#L208) · [第 17 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 20 条 · 条件义务](条文补录401.lean#L275) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 23 条 · 主体许可行为](条文补录901.lean#L207) · [第 24 条 · 义务](行为规范001.lean#L645) · [第 25 条 · 条件义务](条文补录401.lean#L288) · [第 26 条 · 义务](行为规范001.lean#L649) · [第 27 条 · 义务](行为规范001.lean#L653) · [第 28 条 · 义务](行为规范001.lean#L657) · [第 29 条 · 义务](行为规范001.lean#L661) · [第 30 条 · 义务](行为规范001.lean#L665) · [第 31 条 · 义务](行为规范001.lean#L669) · [第 32 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 33 条 · 条件许可行为](条文补录901.lean#L220) · [第 34 条 · 公示公开要求](条文补录2401.lean#L50) · [第 35 条 · 义务](行为规范001.lean#L673) · [第 36 条 · 义务](行为规范001.lean#L677) · [第 37 条 · 义务](行为规范001.lean#L681) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 39 条 · 指定领域的行政办理机关与行为](条文补录32101.lean#L9) · [第 40 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 41 条 · 鼓励事项](条文补录1501.lean#L222) · [第 42 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 43 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 45 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 46 条 · 制度建设动作核对](条文补录7201.lean#L11) · [47](青岛市养老服务促进条例.lean#L11) · [第 48 条 · 义务](行为规范001.lean#L685) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 50 条 · 罚款区间](数值规则.lean#L145) · [第 51 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 52 条 · 何时开始施行](条文补录14203.lean#L163) |
| [青岛市劳动保障监察条例](原文/青岛市劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14204.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L185) · [第 3 条 · 职责分工事项](条文补录801.lean#L176) · [第 4 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 5 条 · 加强工作](条文补录1701.lean#L116) · [第 6 条 · 分项义务](条文补录301.lean#L201) · [第 7 条 · 列举事项的分项归属](条文补录14205.lean#L12) · [第 8 条 · 列举事项的分项归属](条文补录14205.lean#L29) · [第 9 条 · 列举事项的分项归属](条文补录14205.lean#L46) · [第 10 条 · 列举事项的分项归属](条文补录14205.lean#L63) · [第 11 条 · 未满周岁](条文补录101.lean#L211) · [第 12 条 · 列举事项的分项归属](条文补录14205.lean#L80) · [第 13 条 · 列举事项的分项归属](条文补录14205.lean#L97) · [14](青岛市劳动保障监察条例.lean#L11) · [第 15 条 · 主体许可行为](条文补录901.lean#L233) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L194) · [第 18 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L12) · [第 19 条 · 条件许可行为](条文补录901.lean#L246) · [第 20 条 · 制定文件](条文补录1601.lean#L259) · [第 21 条 · 如实提供](条文补录1201.lean#L195) · [第 22 条 · 主体许可行为](条文补录901.lean#L259) · [第 23 条 · 义务](行为规范001.lean#L699) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 26 条 · 期限余量](数值规则.lean#L173) · [第 27 条 · 任一情形](条文补录001.lean#L452) · [第 28 条 · 分项义务](条文补录301.lean#L220) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [30](青岛市劳动保障监察条例.lean#L29) · [第 31 条 · 工作日数余量](条文补录001.lean#L470) · [第 32 条 · 条件义务](条文补录401.lean#L340) · [第 33 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 34 条 · 日数余量](条文补录001.lean#L485) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 36 条 · 任一情形](条文补录001.lean#L502) · [第 37 条 · 任一情形](条文补录001.lean#L518) · [第 38 条 · 条件许可行为](条文补录901.lean#L272) · [第 39 条 · 条件义务](条文补录401.lean#L353) · [第 40 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [41](青岛市劳动保障监察条例.lean#L44) · [第 42 条 · 义务](行为规范001.lean#L703) · [第 43 条 · 转引依据与办理记录](条文补录14206.lean#L10) · [第 44 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L9) · [第 45 条 · 分句条件义务](条文补录601.lean#L274) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 48 条 · 法律法规转致](条文补录1001.lean#L130) · [第 49 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 50 条 · 何时开始施行](条文补录14203.lean#L208) |
| [青岛市古树名木保护管理办法](原文/青岛市古树名木保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b) | 20 | [1](青岛市古树名木保护管理办法.lean#L11) · [2](青岛市古树名木保护管理办法.lean#L22) · [3](青岛市古树名木保护管理办法.lean#L34) · [4](青岛市古树名木保护管理办法.lean#L45) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [7](青岛市古树名木保护管理办法.lean#L56) · [8](青岛市古树名木保护管理办法.lean#L70) · [第 9 条 · 按项核对明列禁止](条文补录9301.lean#L131) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 13 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [14](青岛市古树名木保护管理办法.lean#L84) · [第 15 条 · 罚款上限](条文补录101.lean#L252) · [16](青岛市古树名木保护管理办法.lean#L96) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 18 条 · 条件许可行为](条文补录901.lean#L298) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 20 条 · 何时开始施行](条文补录14203.lean#L222) |
| [青岛市地下空间开发利用管理条例](原文/青岛市地下空间开发利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [2](青岛市地下空间开发利用管理条例.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 并列三项任务](条文补录1101.lean#L481) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 组织活动](条文补录1701.lean#L155) · [第 8 条 · 义务](行为规范001.lean#L790) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 10 条 · 鼓励事项](条文补录1501.lean#L334) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 14 条 · 明确事项核对](条文补录3001.lean#L51) · [第 15 条 · 义务](行为规范001.lean#L794) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L169) · [第 17 条 · 任一情形](条文补录001.lean#L653) · [第 18 条 · 条件许可行为](条文补录901.lean#L324) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 20 条 · 鼓励事项](条文补录1501.lean#L348) · [21](青岛市地下空间开发利用管理条例.lean#L32) · [第 22 条 · 条件下的两项禁止](条文补录601.lean#L339) · [第 23 条 · 条件授权分支核对](条文补录3701.lean#L138) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 25 条 · 阶段义务](条文补录501.lean#L262) · [第 26 条 · 分句条件义务](条文补录601.lean#L352) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [29](青岛市地下空间开发利用管理条例.lean#L45) · [第 30 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 33 条 · 可选办理权限和程序核对](条文补录6301.lean#L74) · [34](青岛市地下空间开发利用管理条例.lean#L58) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 36 条 · 罚款区间](条文补录001.lean#L670) · [第 37 条 · 罚款区间](数值规则.lean#L227) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 39 条 · 何时开始施行](条文补录001.lean#L684) |
| [青岛市城乡规划条例](原文/青岛市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 职责分工事项](条文补录801.lean#L221) · [第 4 条 · 制定编制主体](条文补录2201.lean#L181) · [第 5 条 · 适用语境与履行义务](条文补录14207.lean#L79) · [第 6 条 · 义务](行为规范001.lean#L801) · [第 7 条 · 阶段义务](条文补录501.lean#L275) · [第 8 条 · 义务](行为规范001.lean#L805) · [第 9 条 · 组织实施主体](条文补录2201.lean#L194) · [第 10 条 · 规划方案核对](条文补录1401.lean#L117) · [第 11 条 · 直接负责事项](条文补录801.lean#L236) · [第 12 条 · 规定要求核对](条文补录1401.lean#L130) · [第 13 条 · 组织职责核对](条文补录2801.lean#L221) · [14](青岛市城乡规划条例.lean#L69) · [第 15 条 · 数量下限](条文补录101.lean#L308) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 18 条 · 加强工作](条文补录1701.lean#L168) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 20 条 · 义务](行为规范001.lean#L809) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 22 条 · 并列行为核对](条文补录2301.lean#L138) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 25 条 · 事前履责分支核对](条文补录3701.lean#L152) · [第 26 条 · 转引依据与办理记录](条文补录14810.lean#L10) · [第 27 条 · 阶段义务](条文补录501.lean#L288) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 29 条 · 报告报送要求](条文补录2401.lean#L89) · [第 30 条 · 规划方案核对](条文补录1401.lean#L143) · [第 31 条 · 日数余量](条文补录001.lean#L736) · [第 32 条 · 条件义务](条文补录401.lean#L548) · [第 33 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 34 条 · 数量上限](条文补录101.lean#L319) · [第 35 条 · 批准或同意等前提](条文补录501.lean#L301) · [第 36 条 · 规划方案核对](条文补录1401.lean#L156) · [第 37 条 · 并列行为核对](条文补录2301.lean#L152) · [第 38 条 · 条件义务](条文补录401.lean#L561) · [第 39 条 · 数量下限](条文补录101.lean#L332) · [第 40 条 · 在字限定与同案行为核对](条文补录8101.lean#L101) · [第 41 条 · 并列义务](条文补录401.lean#L574) · [第 42 条 · 条件禁止](条文补录401.lean#L587) · [第 43 条 · 条件义务](条文补录401.lean#L600) · [第 44 条 · 阶段义务](条文补录501.lean#L314) · [第 45 条 · 规定要求核对](条文补录1401.lean#L169) · [第 46 条 · 前件与履行记录](条文补录10701.lean#L138) · [第 47 条 · 并列原则核对](条文补录1401.lean#L182) · [第 48 条 · 列举事项的分项归属](条文补录14205.lean#L114) · [第 49 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 51 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 52 条 · 条件义务](条文补录401.lean#L613) · [第 53 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 54 条 · 协调关系核对](条文补录2701.lean#L181) · [第 55 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 56 条 · 数量下限](条文补录101.lean#L344) · [第 57 条 · 制定编制主体](条文补录2201.lean#L207) · [第 58 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [59](青岛市城乡规划条例.lean#L11) · [第 60 条 · 擅自行为限制](条文补录1301.lean#L195) · [第 61 条 · 转引依据与办理记录](条文补录14206.lean#L26) · [第 62 条 · 并列义务](条文补录401.lean#L626) · [第 63 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 64 条 · 义务与禁止](条文补录601.lean#L391) · [第 65 条 · 日数余量](条文补录001.lean#L752) · [第 66 条 · 义务](行为规范001.lean#L813) · [第 67 条 · 条件义务](条文补录401.lean#L639) · [第 68 条 · 日数余量](条文补录001.lean#L766) · [第 69 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [70](青岛市城乡规划条例.lean#L28) · [第 71 条 · 期限余量](数值规则.lean#L253) · [第 72 条 · 处理依据转引核对](条文补录14202.lean#L11) · [第 73 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 74 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 75 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 76 条 · 罚款区间](条文补录001.lean#L785) · [77](青岛市城乡规划条例.lean#L42) · [第 78 条 · 罚款区间](条文补录001.lean#L805) · [第 79 条 · 条件义务](条文补录401.lean#L652) · [第 80 条 · 处理依据转引核对](条文补录14202.lean#L29) · [第 81 条 · 何时开始施行](条文补录14203.lean#L278) |
| [青岛市城市公有房产管理暂行办法](原文/青岛市城市公有房产管理暂行办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4) | 39 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [2](青岛市城市公有房产管理暂行办法.lean#L73) · [3](青岛市城市公有房产管理暂行办法.lean#L87) · [第 4 条 · 普遍禁止](条文补录701.lean#L92) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 7 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [8](青岛市城市公有房产管理暂行办法.lean#L101) · [9](青岛市城市公有房产管理暂行办法.lean#L115) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 11 条 · 办理程度核对](条文补录2501.lean#L117) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 13 条 · 制定编制主体](条文补录2201.lean#L220) · [第 14 条 · 鼓励事项](条文补录1501.lean#L376) · [第 15 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 18 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 19 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [20](青岛市城市公有房产管理暂行办法.lean#L11) · [21](青岛市城市公有房产管理暂行办法.lean#L129) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [23](青岛市城市公有房产管理暂行办法.lean#L34) · [第 24 条 · 适用语境与禁止行为](条文补录13801.lean#L164) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 26 条 · 适用语境与禁止行为](条文补录13801.lean#L181) · [第 27 条 · 办理管理主体](条文补录2201.lean#L233) · [第 28 条 · 单独分句中的禁止行为](条文补录16401.lean#L191) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 30 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 31 条 · 及时办理](条文补录1201.lean#L273) · [第 32 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L101) · [第 33 条 · 指定主体实际经办的核对](条文补录14811.lean#L10) · [第 34 条 · 条件许可行为](条文补录901.lean#L337) · [第 35 条 · 触发事实下的可选路径记录](条文补录12301.lean#L47) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 38 条 · 办理管理主体](条文补录2201.lean#L246) · [第 39 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) |
| [青岛市城市地下管线管理条例](原文/青岛市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L247) · [第 4 条 · 并列三项任务](条文补录1101.lean#L494) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [6](青岛市城市地下管线管理条例.lean#L11) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 8 条 · 义务](行为规范001.lean#L878) · [第 9 条 · 分句条件义务](条文补录601.lean#L404) · [第 10 条 · 分句条件义务](条文补录601.lean#L417) · [第 11 条 · 阶段义务](条文补录501.lean#L327) · [第 12 条 · 条件禁止](条文补录401.lean#L678) · [第 13 条 · 分句条件义务](条文补录601.lean#L430) · [第 14 条 · 条件禁止](条文补录401.lean#L691) · [第 15 条 · 义务](行为规范001.lean#L882) · [第 16 条 · 分句条件义务](条文补录601.lean#L443) · [第 17 条 · 条件义务](条文补录401.lean#L704) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 19 条 · 统筹职责核对](条文补录2801.lean#L234) · [第 20 条 · 阶段义务](条文补录501.lean#L340) · [第 21 条 · 阶段义务](条文补录501.lean#L353) · [第 22 条 · 义务](行为规范001.lean#L886) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 24 条 · 事后履责分支核对](条文补录3701.lean#L194) · [第 25 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 26 条 · 并列两项任务](条文补录1101.lean#L507) · [第 27 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L890) · [第 29 条 · 分句条件义务](条文补录601.lean#L456) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 31 条 · 禁止行为](条文补录001.lean#L1011) · [第 32 条 · 主体权利行使](条文补录901.lean#L350) · [第 33 条 · 义务](行为规范001.lean#L894) · [第 34 条 · 并列义务](条文补录401.lean#L717) · [第 35 条 · 阶段义务](条文补录501.lean#L366) · [第 36 条 · 义务](行为规范001.lean#L898) · [第 37 条 · 阶段义务](条文补录501.lean#L379) · [第 38 条 · 义务](行为规范001.lean#L902) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 40 条 · 规定要求核对](条文补录1401.lean#L260) · [第 41 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 42 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 43 条 · 义务](行为规范001.lean#L906) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [46](青岛市城市地下管线管理条例.lean#L25) · [第 47 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 48 条 · 支持事项](条文补录1501.lean#L390) · [第 49 条 · 罚款区间](数值规则.lean#L294) · [第 50 条 · 罚款区间](条文补录001.lean#L1030) · [第 51 条 · 罚款区间](条文补录001.lean#L1043) · [第 52 条 · 罚款区间](条文补录001.lean#L1056) · [第 53 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 55 条 · 法律法规转致](条文补录1001.lean#L247) · [56](青岛市城市地下管线管理条例.lean#L54) · [第 57 条 · 何时开始施行](条文补录14203.lean#L320) |
| [青岛市城市节约用水管理条例](原文/青岛市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L101) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 4 条 · 鼓励事项](条文补录1501.lean#L404) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L31) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 8 条 · 主体许可行为](条文补录901.lean#L389) · [第 9 条 · 向字限定与同案行为核对](条文补录8101.lean#L116) · [第 10 条 · 义务](行为规范001.lean#L35) · [11](青岛市城市节约用水管理条例.lean#L11) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 17 条 · 义务](行为规范001.lean#L39) · [第 18 条 · 义务](行为规范001.lean#L43) · [第 19 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 20 条 · 义务](行为规范001.lean#L47) · [第 21 条 · 触发事实下的义务记录](条文补录12301.lean#L64) · [第 22 条 · 义务](行为规范001.lean#L51) · [第 23 条 · 义务](行为规范001.lean#L55) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L338) · [第 25 条 · 按项核对择一事由](条文补录9301.lean#L284) · [第 26 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 27 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L148) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 29 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 31 条 · 主体许可行为](条文补录901.lean#L402) · [第 32 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [第 33 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 34 条 · 何时开始施行](条文补录14203.lean#L376) |
| [青岛市城市风貌保护条例](原文/青岛市城市风貌保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a) | 60 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 3 条 · 并列原则核对](条文补录1401.lean#L273) · [第 4 条 · 加强工作](条文补录1701.lean#L207) · [第 5 条 · 周期办理](条文补录1201.lean#L351) · [第 6 条 · 职责分工事项](条文补录801.lean#L311) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 10 条 · 征求职责核对](条文补录2801.lean#L260) · [第 11 条 · 组织活动](条文补录1701.lean#L220) · [第 12 条 · 义务](行为规范001.lean#L1022) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 16 条 · 条件义务](条文补录401.lean#L821) · [第 17 条 · 数量下限](条文补录101.lean#L490) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 19 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [20](青岛市城市风貌保护条例.lean#L11) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L428) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 23 条 · 义务](行为规范001.lean#L1026) · [第 24 条 · 单独分句中的禁止行为](条文补录16401.lean#L227) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 26 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 27 条 · 条件禁止](条文补录401.lean#L834) · [第 28 条 · 义务](行为规范001.lean#L1030) · [第 29 条 · 义务](行为规范001.lean#L1034) · [第 30 条 · 义务限定核对·接收方](条文补录10001.lean#L138) · [第 31 条 · 义务](行为规范001.lean#L1038) · [第 32 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L266) · [第 33 条 · 义务](行为规范001.lean#L1042) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [35](青岛市城市风貌保护条例.lean#L21) · [第 36 条 · 批准或同意等前提](条文补录501.lean#L418) · [第 37 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 39 条 · 明列依据与办理记录核对](条文补录14802.lean#L11) · [第 40 条 · 并列行为核对](条文补录2301.lean#L180) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 42 条 · 参照依据与可比性记录](条文补录13501.lean#L90) · [第 43 条 · 须事先取得批准](条文补录1301.lean#L299) · [第 44 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L44) · [第 45 条 · 分句条件义务](条文补录601.lean#L560) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 47 条 · 前件和对应事项之事后办理](条文补录19501.lean#L206) · [第 48 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 49 条 · 普遍禁止](条文补录701.lean#L118) · [第 50 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 51 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 53 条 · 罚款区间](条文补录001.lean#L1334) · [第 54 条 · 倍数罚款](条文补录101.lean#L502) · [第 55 条 · 罚款区间](数值规则.lean#L352) · [第 56 条 · 任一情形](条文补录001.lean#L1348) · [第 57 条 · 罚款区间](条文补录001.lean#L1365) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 59 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 60 条 · 何时开始施行](条文补录14401.lean#L14) |
| [青岛市学前教育条例](原文/青岛市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 未满周岁](条文补录101.lean#L541) · [第 3 条 · 并列三项任务](条文补录1101.lean#L585) · [第 4 条 · 职责分工事项](条文补录801.lean#L356) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 6 条 · 分句条件义务](条文补录601.lean#L638) · [第 7 条 · 层级履行核对](条文补录4701.lean#L103) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 10 条 · 标准规范核对](条文补录1401.lean#L299) · [第 11 条 · 并列行为核对](条文补录2301.lean#L222) · [第 12 条 · 两项禁止](条文补录601.lean#L651) · [第 13 条 · 义务](行为规范001.lean#L1108) · [第 14 条 · 规划方案核对](条文补录1401.lean#L312) · [第 15 条 · 全部条件](条文补录001.lean#L1445) · [第 16 条 · 日数余量](条文补录001.lean#L1462) · [第 17 条 · 条件义务](条文补录401.lean#L938) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L377) · [第 19 条 · 履行时间限定核对](条文补录14803.lean#L10) · [第 20 条 · 义务](行为规范001.lean#L1112) · [第 21 条 · 并列依据核对](条文补录2301.lean#L236) · [第 22 条 · 组织职责核对](条文补录2801.lean#L273) · [第 23 条 · 制定文件](条文补录1601.lean#L441) · [第 24 条 · 并列行为核对](条文补录2301.lean#L250) · [第 25 条 · 分句条件义务](条文补录601.lean#L664) · [第 26 条 · 鼓励事项](条文补录1501.lean#L418) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 28 条 · 并列行为核对](条文补录2301.lean#L264) · [第 29 条 · 标准规范核对](条文补录1401.lean#L325) · [第 30 条 · 阶段义务](条文补录501.lean#L457) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 32 条 · 禁止行为](条文补录001.lean#L1476) · [第 33 条 · 统筹职责核对](条文补录2801.lean#L286) · [第 34 条 · 禁止事项正反记录核对](条文补录9701.lean#L452) · [第 35 条 · 并列两项任务](条文补录1101.lean#L598) · [第 36 条 · 登记备案要求](条文补录2401.lean#L128) · [第 37 条 · 义务](行为规范001.lean#L1116) · [第 38 条 · 义务](行为规范001.lean#L1120) · [39](青岛市学前教育条例.lean#L11) · [第 40 条 · 鼓励事项](条文补录1501.lean#L432) · [第 41 条 · 制定文件](条文补录1601.lean#L467) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 43 条 · 义务](行为规范001.lean#L1124) · [第 44 条 · 义务](行为规范001.lean#L1128) · [第 45 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 46 条 · 转引依据与办理记录](条文补录14810.lean#L26) · [第 47 条 · 会同办理](条文补录1201.lean#L390) · [第 48 条 · 义务](行为规范001.lean#L1132) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 50 条 · 义务](行为规范001.lean#L1136) · [第 51 条 · 同案履行及禁止核对](条文补录6001.lean#L175) · [第 52 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 53 条 · 期限余量](数值规则.lean#L385) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 55 条 · 限期指令核对](条文补录2601.lean#L26) · [第 56 条 · 罚款区间](条文补录001.lean#L1493) · [第 57 条 · 罚款区间](条文补录001.lean#L1506) · [第 58 条 · 罚款区间](条文补录001.lean#L1519) · [第 59 条 · 法律法规转致](条文补录1001.lean#L364) · [第 60 条 · 何时开始施行](条文补录14203.lean#L424) |
| [青岛市实施《中华人民共和国妇女权益保障法》办法](原文/青岛市实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 明示途径核对](条文补录2701.lean#L207) · [第 3 条 · 并列义务](条文补录401.lean#L977) · [第 4 条 · 职责分工事项](条文补录801.lean#L386) · [第 5 条 · 支持职责核对](条文补录2801.lean#L325) · [第 6 条 · 村居委员会职责](条文补录701.lean#L144) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 9 条 · 义务](行为规范002.lean#L63) · [第 10 条 · 主体权利行使](条文补录901.lean#L441) · [第 11 条 · 比例下限](条文补录101.lean#L553) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L442) · [第 15 条 · 义务](行为规范002.lean#L67) · [第 16 条 · 义务](行为规范002.lean#L71) · [第 17 条 · 鼓励事项](条文补录1501.lean#L446) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 19 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 20 条 · 分句条件禁止](条文补录601.lean#L742) · [第 21 条 · 禁止](行为规范002.lean#L75) · [第 22 条 · 义务](行为规范002.lean#L79) · [第 23 条 · 禁止](行为规范002.lean#L83) · [第 24 条 · 义务](行为规范002.lean#L87) · [第 25 条 · 义务](行为规范002.lean#L91) · [第 26 条 · 义务](行为规范002.lean#L95) · [第 27 条 · 普遍禁止](条文补录701.lean#L157) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L416) · [30](青岛市实施《中华人民共和国妇女权益保障法》办法.lean#L11) · [第 31 条 · 禁止](行为规范002.lean#L99) · [第 32 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 33 条 · 单项禁止记录核对](条文补录10101.lean#L132) · [第 34 条 · 同句分段核对权利与义务](条文补录13001.lean#L48) · [第 35 条 · 选项和义务分句分别核对](条文补录10301.lean#L60) · [第 36 条 · 并列禁止记录核对](条文补录10101.lean#L152) · [第 37 条 · 义务](行为规范002.lean#L103) · [第 38 条 · 各级职责](条文补录701.lean#L170) · [第 39 条 · 条件或办理时点对应的完整前件与行权分支](条文补录17401.lean#L45) · [第 40 条 · 可选申请及提议](条文补录3101.lean#L236) · [第 41 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 42 条 · 条件下的义务与禁止](条文补录601.lean#L755) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 44 条 · 义务](行为规范002.lean#L107) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 46 条 · 义务](行为规范002.lean#L111) · [第 47 条 · 适用语境与选择办理](条文补录13801.lean#L232) · [第 48 条 · 义务与禁止](条文补录601.lean#L781) · [第 49 条 · 期限余量](数值规则.lean#L411) · [第 50 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 52 条 · 何时开始施行](条文补录14203.lean#L441) |
| [青岛市实施《中华人民共和国教师法》若干规定](原文/青岛市实施《中华人民共和国教师法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540) | 20 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L119) · [2](青岛市实施《中华人民共和国教师法》若干规定.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L401) · [第 4 条 · 权利行使逐份记录核对](条文补录9101.lean#L138) · [第 5 条 · 各级职责](条文补录701.lean#L183) · [第 6 条 · 主体许可行为](条文补录901.lean#L454) · [第 7 条 · 制定编制主体](条文补录2201.lean#L272) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 13 条 · 并列工作原则逐项记录](条文补录11101.lean#L29) · [14](青岛市实施《中华人民共和国教师法》若干规定.lean#L24) · [第 15 条 · 按项核对择一事由](条文补录9301.lean#L335) · [第 16 条 · 鼓励事项](条文补录1501.lean#L460) · [第 17 条 · 义务](行为规范001.lean#L81) · [第 18 条 · 鼓励事项](条文补录1501.lean#L474) · [第 19 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 20 条 · 何时开始施行](条文补录14203.lean#L455) |
| [青岛市实施《中华人民共和国民办教育促进法》办法](原文/青岛市实施《中华人民共和国民办教育促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce) | 31 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L137) · [第 2 条 · 地域和事项](条文补录301.lean#L469) · [第 3 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L532) · [第 6 条 · 义务](行为规范002.lean#L118) · [第 7 条 · 日数余量](条文补录001.lean#L1614) · [第 8 条 · 日数余量](条文补录001.lean#L1633) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 10 条 · 义务](行为规范002.lean#L122) · [第 11 条 · 义务](行为规范002.lean#L126) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L794) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 14 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 16 条 · 工作日数余量](条文补录001.lean#L1646) · [第 17 条 · 义务](行为规范002.lean#L130) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L807) · [第 19 条 · 数量上限](条文补录101.lean#L568) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 21 条 · 条件义务](条文补录401.lean#L990) · [第 22 条 · 条件义务](条文补录401.lean#L1003) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 24 条 · 并列两项任务](条文补录1101.lean#L624) · [第 25 条 · 并列三项任务](条文补录1101.lean#L637) · [26](青岛市实施《中华人民共和国民办教育促进法》办法.lean#L11) · [第 27 条 · 义务](行为规范002.lean#L134) · [第 28 条 · 期限余量](数值规则.lean#L424) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 30 条 · 完整前件与适用依据分支](条文补录13201.lean#L96) · [第 31 条 · 何时开始施行](条文补录14203.lean#L469) |
| [青岛市实施《中华人民共和国消防法》若干规定](原文/青岛市实施《中华人民共和国消防法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40) | 31 | [1](青岛市实施《中华人民共和国消防法》若干规定.lean#L11) · [2](青岛市实施《中华人民共和国消防法》若干规定.lean#L22) · [3](青岛市实施《中华人民共和国消防法》若干规定.lean#L35) · [4](青岛市实施《中华人民共和国消防法》若干规定.lean#L46) · [第 5 条 · 义务](行为规范002.lean#L141) · [第 6 条 · 义务](行为规范002.lean#L145) · [7](青岛市实施《中华人民共和国消防法》若干规定.lean#L57) · [第 8 条 · 日数余量](条文补录001.lean#L1661) · [9](青岛市实施《中华人民共和国消防法》若干规定.lean#L69) · [10](青岛市实施《中华人民共和国消防法》若干规定.lean#L80) · [11](青岛市实施《中华人民共和国消防法》若干规定.lean#L91) · [12](青岛市实施《中华人民共和国消防法》若干规定.lean#L102) · [13](青岛市实施《中华人民共和国消防法》若干规定.lean#L114) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [15](青岛市实施《中华人民共和国消防法》若干规定.lean#L126) · [16](青岛市实施《中华人民共和国消防法》若干规定.lean#L137) · [17](青岛市实施《中华人民共和国消防法》若干规定.lean#L149) · [18](青岛市实施《中华人民共和国消防法》若干规定.lean#L162) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 20 条 · 义务](行为规范002.lean#L149) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 22 条 · 罚款区间](条文补录001.lean#L1675) · [第 23 条 · 罚款区间](条文补录001.lean#L1694) · [第 24 条 · 罚款区间](条文补录001.lean#L1709) · [第 25 条 · 罚款区间](条文补录001.lean#L1724) · [第 26 条 · 罚款区间](条文补录001.lean#L1742) · [第 27 条 · 罚款区间](数值规则.lean#L437) · [28](青岛市实施《中华人民共和国消防法》若干规定.lean#L174) · [29](青岛市实施《中华人民共和国消防法》若干规定.lean#L186) · [30](青岛市实施《中华人民共和国消防法》若干规定.lean#L198) · [31](青岛市实施《中华人民共和国消防法》若干规定.lean#L209) |
| [青岛市实施《中华人民共和国献血法》若干规定](原文/青岛市实施《中华人民共和国献血法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c) | 24 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L173) · [第 2 条 · 可选决策程序](条文补录3101.lean#L250) · [第 3 条 · 直接负责事项](条文补录801.lean#L431) · [4](青岛市实施《中华人民共和国献血法》若干规定.lean#L11) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 6 条 · 鼓励事项](条文补录1501.lean#L488) · [第 7 条 · 制定文件](条文补录1601.lean#L558) · [第 8 条 · 并列三项任务](条文补录1101.lean#L650) · [第 9 条 · 周期办理](条文补录1201.lean#L455) · [第 10 条 · 义务](行为规范002.lean#L156) · [第 11 条 · 义务](行为规范002.lean#L160) · [第 12 条 · 鼓励事项](条文补录1501.lean#L502) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 14 条 · 明确要求的前件与履行记录](条文补录17201.lean#L48) · [15](青岛市实施《中华人民共和国献血法》若干规定.lean#L26) · [第 16 条 · 分句条件义务](条文补录601.lean#L820) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L263) · [第 18 条 · 直接负责事项](条文补录801.lean#L446) · [19](青岛市实施《中华人民共和国献血法》若干规定.lean#L60) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 22 条 · 鼓励事项](条文补录1501.lean#L516) · [第 23 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 24 条 · 何时开始施行](条文补录001.lean#L1772) |
| [青岛市客运出租汽车管理条例](原文/青岛市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 3 条 · 义务](行为规范002.lean#L206) · [第 4 条 · 职责分工事项](条文补录801.lean#L476) · [第 5 条 · 义务](行为规范002.lean#L210) · [第 6 条 · 会同办理义务核对](条文补录4401.lean#L60) · [第 7 条 · 并列两项任务](条文补录1101.lean#L676) · [第 8 条 · 义务](行为规范002.lean#L214) · [9](青岛市客运出租汽车管理条例.lean#L11) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 11 条 · 分项义务](条文补录301.lean#L485) · [第 12 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 13 条 · 期限余量](数值规则.lean#L478) · [第 14 条 · 分项义务](条文补录301.lean#L507) · [第 15 条 · 登记备案要求](条文补录2401.lean#L141) · [第 16 条 · 条件义务](条文补录401.lean#L1042) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L182) · [第 19 条 · 条件义务](条文补录401.lean#L1055) · [第 20 条 · 分项义务](条文补录301.lean#L531) · [第 21 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L351) · [第 23 条 · 义务](行为规范002.lean#L218) · [第 24 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 25 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L199) · [第 26 条 · 分项禁止](条文补录301.lean#L554) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 28 条 · 择一事由和适用性核对](条文补录7901.lean#L46) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 30 条 · 义务](行为规范002.lean#L222) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 32 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 33 条 · 义务](行为规范002.lean#L226) · [第 34 条 · 条件许可行为](条文补录901.lean#L506) · [第 35 条 · 条件义务](条文补录401.lean#L1068) · [第 36 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L30) · [第 37 条 · 任一情形](条文补录001.lean#L1785) · [第 38 条 · 任一情形](条文补录001.lean#L1801) · [第 39 条 · 罚款区间](条文补录001.lean#L1818) · [第 40 条 · 罚款区间](条文补录001.lean#L1831) · [第 41 条 · 罚款区间](条文补录001.lean#L1846) · [第 42 条 · 任一情形](条文补录001.lean#L1859) · [第 43 条 · 罚款区间](条文补录001.lean#L1877) · [第 44 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 45 条 · 任一情形](条文补录001.lean#L1896) · [第 46 条 · 适用语境与禁止行为](条文补录13801.lean#L283) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 48 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 49 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 51 条 · 何时开始施行](条文补录14203.lean#L525) |
| [青岛市崂山风景区条例](原文/青岛市崂山风景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 制定编制主体](条文补录2201.lean#L285) · [4](青岛市崂山风景区条例.lean#L11) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L27) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 8 条 · 组织活动](条文补录1701.lean#L259) · [第 9 条 · 义务](行为规范002.lean#L233) · [第 10 条 · 义务](行为规范002.lean#L237) · [第 11 条 · 分句条件义务](条文补录601.lean#L872) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 14 条 · 阶段义务](条文补录501.lean#L509) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 16 条 · 组织职责核对](条文补录2801.lean#L338) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L352) · [第 19 条 · 数量下限](条文补录101.lean#L591) · [第 20 条 · 协调关系核对](条文补录2701.lean#L246) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L205) · [第 22 条 · 义务](行为规范002.lean#L241) · [第 23 条 · 须事先取得批准](条文补录1301.lean#L507) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L220) · [第 25 条 · 义务](行为规范002.lean#L245) · [第 26 条 · 义务](行为规范002.lean#L249) · [第 27 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 28 条 · 禁止行为](条文补录001.lean#L1911) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L369) · [第 30 条 · 及时办理](条文补录1201.lean#L494) · [第 31 条 · 协调关系核对](条文补录2701.lean#L259) · [第 32 条 · 单独分句中的禁止行为](条文补录16401.lean#L281) · [第 33 条 · 条件义务](条文补录401.lean#L1081) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 35 条 · 义务](行为规范002.lean#L253) · [第 36 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 37 条 · 义务](行为规范002.lean#L257) · [第 38 条 · 义务](行为规范002.lean#L261) · [第 39 条 · 义务](行为规范002.lean#L265) · [第 40 条 · 义务](行为规范002.lean#L269) · [第 41 条 · 行动时效性核对](条文补录2501.lean#L260) · [第 42 条 · 许可条件与依据](条文补录2101.lean#L220) · [第 43 条 · 义务](行为规范002.lean#L273) · [第 44 条 · 义务](行为规范002.lean#L277) · [第 45 条 · 在字限定与同案行为核对](条文补录8101.lean#L161) · [第 46 条 · 完整引文语境下的履行义务](条文补录17801.lean#L83) · [第 47 条 · 义务](行为规范002.lean#L281) · [第 48 条 · 义务](行为规范002.lean#L285) · [第 49 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 50 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 51 条 · 罚款区间](数值规则.lean#L496) · [第 52 条 · 罚款区间](条文补录001.lean#L1933) · [第 53 条 · 罚款区间](条文补录001.lean#L1946) · [第 54 条 · 罚款区间](条文补录001.lean#L1959) · [第 55 条 · 罚款区间](条文补录001.lean#L1972) · [第 56 条 · 罚款区间](条文补录001.lean#L1986) · [第 57 条 · 罚款区间](条文补录001.lean#L2001) · [第 58 条 · 罚款区间](条文补录001.lean#L2015) · [第 59 条 · 罚款区间](条文补录001.lean#L2028) · [第 60 条 · 罚款区间](条文补录001.lean#L2042) · [第 61 条 · 罚款区间](条文补录001.lean#L2055) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 63 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 64 条 · 分项释义同一对象核对](条文补录9201.lean#L116) · [第 65 条 · 何时开始施行](条文补录001.lean#L2068) |
| [青岛市市容和环境卫生管理条例](原文/青岛市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 3 条 · 加强工作](条文补录1701.lean#L272) · [第 4 条 · 直接负责事项](条文补录801.lean#L491) · [第 5 条 · 义务](行为规范002.lean#L292) · [第 6 条 · 鼓励事项](条文补录1501.lean#L600) · [第 7 条 · 禁止](行为规范002.lean#L296) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [9](青岛市市容和环境卫生管理条例.lean#L11) · [第 10 条 · 依规办理核对](条文补录3801.lean#L124) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 12 条 · 罚款区间](条文补录001.lean#L2081) · [第 13 条 · 义务](行为规范002.lean#L300) · [第 14 条 · 标准规范核对](条文补录1401.lean#L351) · [第 15 条 · 罚款区间](条文补录001.lean#L2096) · [第 16 条 · 罚款区间](条文补录001.lean#L2111) · [第 17 条 · 罚款区间](数值规则.lean#L509) · [第 18 条 · 条件义务](条文补录401.lean#L1094) · [第 19 条 · 罚款区间](条文补录001.lean#L2124) · [第 20 条 · 罚款区间](条文补录001.lean#L2137) · [第 21 条 · 罚款区间](条文补录001.lean#L2150) · [第 22 条 · 罚款区间](条文补录001.lean#L2165) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 24 条 · 罚款区间](条文补录001.lean#L2179) · [第 25 条 · 罚款区间](条文补录001.lean#L2193) · [第 26 条 · 罚款区间](条文补录001.lean#L2208) · [第 27 条 · 罚款区间](条文补录001.lean#L2222) · [第 28 条 · 罚款区间](条文补录001.lean#L2236) · [第 29 条 · 罚款区间](条文补录001.lean#L2249) · [第 30 条 · 罚款区间](条文补录001.lean#L2264) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 32 条 · 义务](行为规范002.lean#L304) · [第 33 条 · 义务](行为规范002.lean#L308) · [第 34 条 · 列举情形之一](条文补录301.lean#L579) · [第 35 条 · 罚款区间](条文补录001.lean#L2277) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 37 条 · 义务](行为规范002.lean#L312) · [第 38 条 · 标准规范核对](条文补录1401.lean#L364) · [第 39 条 · 罚款区间](条文补录001.lean#L2291) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 41 条 · 义务](行为规范002.lean#L316) · [第 42 条 · 日数余量](条文补录001.lean#L2306) · [第 43 条 · 规定要求核对](条文补录1401.lean#L377) · [第 44 条 · 罚款区间](条文补录001.lean#L2320) · [第 45 条 · 罚款区间](条文补录001.lean#L2335) · [第 46 条 · 罚款区间](条文补录001.lean#L2349) · [第 47 条 · 罚款区间](条文补录001.lean#L2363) · [第 48 条 · 普遍义务](条文补录701.lean#L209) · [第 49 条 · 罚款区间](条文补录001.lean#L2377) · [第 50 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 51 条 · 罚款区间](条文补录001.lean#L2393) · [第 52 条 · 罚款区间](条文补录001.lean#L2407) · [第 53 条 · 普遍禁止](条文补录701.lean#L222) · [第 54 条 · 罚款区间](条文补录001.lean#L2422) · [第 55 条 · 罚款区间](条文补录001.lean#L2436) · [第 56 条 · 罚款区间](条文补录001.lean#L2451) · [第 57 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 58 条 · 义务](行为规范002.lean#L320) · [第 59 条 · 条件下的两项义务](条文补录601.lean#L898) · [第 60 条 · 主体权利行使](条文补录901.lean#L519) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L468) · [63](青岛市市容和环境卫生管理条例.lean#L21) · [第 64 条 · 释义及其明列示例核对](条文补录9201.lean#L131) · [第 65 条 · 何时开始施行](条文补录14203.lean#L539) |
| [青岛市应缴公物处理办法](原文/青岛市应缴公物处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181) | 14 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14807.lean#L11) · [第 2 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L62) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14812.lean#L64) · [5](青岛市应缴公物处理办法.lean#L11) · [6](青岛市应缴公物处理办法.lean#L26) · [第 7 条 · 主语或事项与履行记录](条文补录14806.lean#L12) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 9 条 · 履行时间限定核对](条文补录14803.lean#L26) · [第 10 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 11 条 · 刑事责任分支](条文补录14818.lean#L13) · [第 12 条 · 刑事责任分支](条文补录14818.lean#L26) · [第 13 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L79) · [第 14 条 · 何时开始施行](条文补录14203.lean#L553) |
| [青岛市房屋使用安全条例](原文/青岛市房屋使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L227) · [第 2 条 · 地域和事项](条文补录301.lean#L616) · [第 3 条 · 直接负责事项](条文补录801.lean#L521) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 5 条 · 会同办理](条文补录1201.lean#L507) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 7 条 · 及时办理](条文补录1201.lean#L520) · [第 8 条 · 分句条件义务](条文补录601.lean#L924) · [第 9 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 10 条 · 列举情形之一](条文补录301.lean#L632) · [第 11 条 · 日数余量](条文补录001.lean#L2485) · [第 12 条 · 分句条件义务](条文补录601.lean#L937) · [13](青岛市房屋使用安全条例.lean#L11) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L250) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 16 条 · 列举情形之一](条文补录301.lean#L651) · [第 17 条 · 条件义务](条文补录401.lean#L1120) · [第 18 条 · 履行时间限定核对](条文补录6201.lean#L58) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L265) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 21 条 · 义务](行为规范002.lean#L342) · [第 22 条 · 首项核对办理要求](条文补录17501.lean#L75) · [第 23 条 · 日数余量](条文补录001.lean#L2502) · [第 24 条 · 条件许可行为](条文补录901.lean#L545) · [第 25 条 · 可选办理方式](条文补录3101.lean#L278) · [第 26 条 · 条件义务](条文补录401.lean#L1133) · [第 27 条 · 分句条件义务](条文补录601.lean#L950) · [第 28 条 · 单独分句中的履行义务](条文补录16401.lean#L299) · [第 29 条 · 及时办理](条文补录1201.lean#L533) · [第 30 条 · 限定方式与履行义务](条文补录13801.lean#L300) · [第 31 条 · 直接负责事项](条文补录801.lean#L536) · [第 32 条 · 并列义务](条文补录401.lean#L1146) · [第 33 条 · 义务](行为规范002.lean#L346) · [第 34 条 · 同一记录可选事项核对](条文补录6701.lean#L235) · [第 35 条 · 义务](行为规范002.lean#L350) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 37 条 · 日数余量](条文补录001.lean#L2516) · [第 38 条 · 周期办理](条文补录1201.lean#L546) · [第 39 条 · 罚款区间](条文补录001.lean#L2530) · [第 40 条 · 罚款区间](条文补录001.lean#L2545) · [第 41 条 · 罚款区间](数值规则.lean#L537) · [第 42 条 · 罚款区间](条文补录001.lean#L2558) · [第 43 条 · 罚款区间](条文补录001.lean#L2571) · [第 44 条 · 罚款区间](条文补录002.lean#L14) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [49](青岛市房屋使用安全条例.lean#L21) · [第 50 条 · 何时开始施行](条文补录14203.lean#L601) |
| [青岛市教育督导条例](原文/青岛市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L162) · [第 3 条 · 义务限定核对·依据或标准](条文补录10001.lean#L222) · [第 4 条 · 加强工作](条文补录1701.lean#L285) · [第 5 条 · 并列三项任务](条文补录1101.lean#L702) · [第 6 条 · 义务](行为规范002.lean#L364) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L656) · [第 8 条 · 层级履行核对](条文补录4701.lean#L148) · [第 9 条 · 公示公开要求](条文补录2401.lean#L180) · [第 10 条 · 全部条件](条文补录002.lean#L27) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 12 条 · 列举情形之一](条文补录301.lean#L693) · [第 13 条 · 义务](行为规范002.lean#L368) · [第 14 条 · 义务](行为规范002.lean#L372) · [15](青岛市教育督导条例.lean#L11) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L198) · [第 19 条 · 适用语境与选择办理](条文补录13801.lean#L317) · [第 20 条 · 并列行为核对](条文补录2301.lean#L306) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 22 条 · 义务](行为规范002.lean#L376) · [第 23 条 · 清单许可适用](条文补录2001.lean#L69) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L295) · [第 26 条 · 条件许可行为](条文补录901.lean#L584) · [第 27 条 · 义务](行为规范002.lean#L380) · [第 28 条 · 义务](行为规范002.lean#L384) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 30 条 · 义务](行为规范002.lean#L388) · [第 31 条 · 义务](行为规范002.lean#L392) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L976) · [第 33 条 · 层级履行核对](条文补录4701.lean#L163) · [第 34 条 · 层级履行核对](条文补录4701.lean#L178) · [第 35 条 · 层级履行核对](条文补录4701.lean#L193) · [第 36 条 · 公示公开要求](条文补录2401.lean#L193) · [第 37 条 · 条件义务](条文补录401.lean#L1172) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 40 条 · 责任转致核对](条文补录3301.lean#L54) · [第 41 条 · 何时开始施行](条文补录002.lean#L47) |
| [青岛市文明行为促进条例](原文/青岛市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L713) · [第 3 条 · 清单职责适用](条文补录2001.lean#L83) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 5 条 · 村居委员会职责](条文补录701.lean#L235) · [第 6 条 · 义务](行为规范001.lean#L137) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 8 条 · 条件下的义务与禁止](条文补录601.lean#L989) · [第 9 条 · 鼓励事项](条文补录1501.lean#L670) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [11](青岛市文明行为促进条例.lean#L11) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 13 条 · 义务限定核对·接收方](条文补录10001.lean#L243) · [第 14 条 · 制定文件](条文补录1601.lean#L623) · [15](青岛市文明行为促进条例.lean#L21) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L351) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 18 条 · 单项政策用词核对](条文补录14816.lean#L10) · [第 19 条 · 鼓励事项](条文补录1501.lean#L684) · [第 20 条 · 条件义务](条文补录401.lean#L1185) · [第 21 条 · 并列义务](条文补录401.lean#L1198) · [第 22 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [第 23 条 · 结合特定情况办理](条文补录1801.lean#L181) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 27 条 · 义务](行为规范001.lean#L141) · [第 28 条 · 并列两项任务](条文补录1101.lean#L715) · [第 29 条 · 并列三项任务](条文补录1101.lean#L728) · [第 30 条 · 加强工作](条文补录1701.lean#L298) · [第 31 条 · 并列四项任务](条文补录1101.lean#L741) · [第 32 条 · 并列两项任务](条文补录1101.lean#L754) · [第 33 条 · 主体权利行使](条文补录901.lean#L597) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L364) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 38 条 · 何时开始施行](条文补录14203.lean#L646) |
| [青岛市无居民海岛管理条例](原文/青岛市无居民海岛管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a) | 35 | [1](青岛市无居民海岛管理条例.lean#L11) · [2](青岛市无居民海岛管理条例.lean#L22) · [第 3 条 · 会同分工核对](条文补录4401.lean#L76) · [第 4 条 · 直接负责事项](条文补录801.lean#L566) · [5](青岛市无居民海岛管理条例.lean#L34) · [6](青岛市无居民海岛管理条例.lean#L45) · [第 7 条 · 规划方案核对](条文补录1401.lean#L416) · [第 8 条 · 分句条件义务](条文补录601.lean#L1041) · [第 9 条 · 义务](行为规范002.lean#L474) · [10](青岛市无居民海岛管理条例.lean#L57) · [11](青岛市无居民海岛管理条例.lean#L75) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 13 条 · 禁止事项明示除外核对](条文补录8601.lean#L47) · [14](青岛市无居民海岛管理条例.lean#L87) · [第 15 条 · 依法办理主体核对](条文补录5501.lean#L40) · [16](青岛市无居民海岛管理条例.lean#L99) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 18 条 · 条件义务](条文补录401.lean#L1250) · [19](青岛市无居民海岛管理条例.lean#L111) · [20](青岛市无居民海岛管理条例.lean#L123) · [第 21 条 · 义务](行为规范002.lean#L478) · [第 22 条 · 义务](行为规范002.lean#L482) · [第 23 条 · 期限余量](数值规则.lean#L565) · [第 24 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 25 条 · 罚款上限](条文补录101.lean#L615) · [第 26 条 · 罚款区间](条文补录002.lean#L87) · [第 27 条 · 罚款区间](条文补录002.lean#L100) · [第 28 条 · 罚款区间](条文补录002.lean#L113) · [第 29 条 · 罚款区间](条文补录002.lean#L126) · [第 30 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 31 条 · 罚款上限](条文补录101.lean#L626) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L572) · [35](青岛市无居民海岛管理条例.lean#L136) |
| [青岛市无规定动物疫病区管理条例](原文/青岛市无规定动物疫病区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 6 条 · 并列义务](条文补录401.lean#L1263) · [第 7 条 · 层级履行核对](条文补录4701.lean#L208) · [8](青岛市无规定动物疫病区管理条例.lean#L11) · [9](青岛市无规定动物疫病区管理条例.lean#L25) · [第 10 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [11](青岛市无规定动物疫病区管理条例.lean#L39) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 13 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L119) · [14](青岛市无规定动物疫病区管理条例.lean#L53) · [第 15 条 · 义务](行为规范002.lean#L489) · [第 16 条 · 条件义务](条文补录401.lean#L1276) · [第 17 条 · 义务](行为规范002.lean#L493) · [第 18 条 · 义务](行为规范002.lean#L497) · [第 19 条 · 义务](行为规范002.lean#L501) · [第 20 条 · 条件禁止](条文补录401.lean#L1289) · [第 21 条 · 义务](行为规范002.lean#L505) · [第 22 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L559) · [24](青岛市无规定动物疫病区管理条例.lean#L67) · [第 25 条 · 条件义务](条文补录401.lean#L1302) · [26](青岛市无规定动物疫病区管理条例.lean#L81) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L192) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [29](青岛市无规定动物疫病区管理条例.lean#L96) · [第 30 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L50) · [第 31 条 · 阶段义务](条文补录501.lean#L522) · [32](青岛市无规定动物疫病区管理条例.lean#L114) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 34 条 · 罚款区间](条文补录002.lean#L139) · [第 35 条 · 罚款区间](条文补录002.lean#L154) · [第 36 条 · 罚款区间](条文补录002.lean#L170) · [第 37 条 · 罚款区间](数值规则.lean#L582) · [第 38 条 · 罚款区间](条文补录002.lean#L185) · [第 39 条 · 罚款区间](条文补录002.lean#L198) · [第 40 条 · 倍数罚款](条文补录101.lean#L637) · [第 41 条 · 单独分句中的选择办理](条文补录16401.lean#L317) · [第 42 条 · 任一情形](条文补录002.lean#L213) · [第 43 条 · 何时开始施行](条文补录002.lean#L231) |
| [青岛市档案管理条例](原文/青岛市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L245) · [2](青岛市档案管理条例.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L385) · [第 4 条 · 义务](行为规范002.lean#L575) · [第 5 条 · 义务](行为规范002.lean#L579) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 7 条 · 职责清单中适用项目的记录](条文补录12801.lean#L97) · [第 8 条 · 职责清单中适用项目的记录](条文补录12801.lean#L114) · [9](青岛市档案管理条例.lean#L26) · [第 10 条 · 制定编制主体](条文补录2201.lean#L337) · [第 11 条 · 义务](行为规范002.lean#L583) · [第 12 条 · 义务](行为规范002.lean#L587) · [13](青岛市档案管理条例.lean#L47) · [第 14 条 · 按项核对择一事由](条文补录9301.lean#L386) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 17 条 · 义务](行为规范002.lean#L591) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L403) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L161) · [第 20 条 · 并列行为核对](条文补录2301.lean#L362) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L420) · [第 23 条 · 后续时点下的义务记录](条文补录12301.lean#L98) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L296) · [第 25 条 · 适用语境与选择办理](条文补录13801.lean#L402) · [第 26 条 · 前件和对应事项之事前办理](条文补录19501.lean#L314) · [第 27 条 · 并列行为核对](条文补录2301.lean#L376) · [第 28 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 29 条 · 擅自行为限制](条文补录1301.lean#L572) · [第 30 条 · 适用语境与禁止行为](条文补录13801.lean#L419) · [第 31 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 32 条 · 并列行为核对](条文补录2301.lean#L390) · [第 33 条 · 义务](行为规范002.lean#L595) · [第 34 条 · 明文权利的行使记录](条文补录19201.lean#L28) · [第 35 条 · 可选办理方式](条文补录3101.lean#L292) · [36](青岛市档案管理条例.lean#L62) · [37](青岛市档案管理条例.lean#L77) · [第 38 条 · 前件和对应事项之同时办理](条文补录19501.lean#L332) · [第 39 条 · 按项核对择一事由](条文补录9301.lean#L437) · [40](青岛市档案管理条例.lean#L96) · [第 41 条 · 罚款区间](条文补录002.lean#L386) · [第 42 条 · 罚款区间](数值规则.lean#L608) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 45 条 · 前件和对应事项之事实前提](条文补录19501.lean#L350) · [第 46 条 · 条件许可行为](条文补录901.lean#L610) · [第 47 条 · 何时开始施行](条文补录14203.lean#L674) |
| [青岛市残疾人保障条例](原文/青岛市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc) | 52 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L174) · [第 2 条 · 普遍禁止](条文补录701.lean#L248) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L662) · [第 4 条 · 直接负责事项](条文补录801.lean#L596) · [5](青岛市残疾人保障条例.lean#L11) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L675) · [第 8 条 · 层级履行核对](条文补录4701.lean#L223) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 10 条 · 并列两项任务](条文补录1101.lean#L910) · [第 11 条 · 义务](行为规范001.lean#L167) · [第 12 条 · 组织开展职责核对](条文补录2801.lean#L403) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L688) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L701) · [第 15 条 · 并列义务](条文补录401.lean#L1367) · [第 16 条 · 义务](行为规范001.lean#L171) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 18 条 · 义务](行为规范001.lean#L175) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 20 条 · 所据情况和办理记录](条文补录10901.lean#L80) · [第 21 条 · 鼓励事项](条文补录1501.lean#L768) · [第 22 条 · 周期办理](条文补录1201.lean#L611) · [第 23 条 · 适用语境与禁止行为](条文补录13801.lean#L453) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 25 条 · 制定文件](条文补录1601.lean#L727) · [第 26 条 · 阶段义务](条文补录501.lean#L561) · [第 27 条 · 义务](行为规范001.lean#L179) · [第 28 条 · 义务](行为规范001.lean#L183) · [第 29 条 · 层级履行核对](条文补录4701.lean#L238) · [第 30 条 · 为字限定与同案行为核对](条文补录8101.lean#L221) · [第 31 条 · 逐年办理](条文补录1201.lean#L624) · [第 32 条 · 并列两项任务](条文补录1101.lean#L923) · [第 33 条 · 周期办理](条文补录1201.lean#L637) · [第 34 条 · 并列行为核对](条文补录2301.lean#L418) · [第 35 条 · 免费办理](条文补录1201.lean#L650) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 38 条 · 义务](行为规范001.lean#L187) · [第 39 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 40 条 · 纳入或列入事项](条文补录1601.lean#L753) · [第 41 条 · 并列行为核对](条文补录2301.lean#L432) · [第 42 条 · 实际情况和需要核对](条文补录7401.lean#L221) · [第 43 条 · 鼓励与支持事项](条文补录1501.lean#L782) · [第 44 条 · 配套多阶段核对](条文补录5601.lean#L37) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 46 条 · 分句条件义务](条文补录601.lean#L1119) · [第 47 条 · 鼓励事项](条文补录1501.lean#L796) · [第 48 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 49 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 50 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 51 条 · 另有规定援引核对](条文补录8001.lean#L176) · [第 52 条 · 何时开始施行](条文补录14203.lean#L702) |
| [青岛市河道管理条例](原文/青岛市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L207) · [第 3 条 · 按分工核对职责与协同记录](条文补录12601.lean#L43) · [第 4 条 · 另有规定援引核对](条文补录8001.lean#L206) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 6 条 · 数量上限](条文补录101.lean#L677) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L340) · [第 9 条 · 明确事项核对](条文补录3001.lean#L77) · [第 10 条 · 义务](行为规范002.lean#L656) · [第 11 条 · 组织实施主体](条文补录2201.lean#L363) · [第 12 条 · 分句条件义务](条文补录601.lean#L1171) · [第 13 条 · 周期办理](条文补录1201.lean#L728) · [第 14 条 · 办理管理主体](条文补录2201.lean#L376) · [第 15 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 16 条 · 条件禁止](条文补录401.lean#L1406) · [第 17 条 · 分句条件义务](条文补录601.lean#L1184) · [第 18 条 · 说明与告知内容核对](条文补录3001.lean#L90) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 20 条 · 阶段义务](条文补录501.lean#L587) · [第 21 条 · 阶段义务](条文补录501.lean#L600) · [第 22 条 · 阶段义务](条文补录501.lean#L613) · [第 23 条 · 分项禁止](条文补录301.lean#L825) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L598) · [25](青岛市河道管理条例.lean#L11) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 27 条 · 分句条件义务](条文补录601.lean#L1197) · [第 28 条 · 并列行为核对](条文补录2301.lean#L474) · [第 29 条 · 征求职责核对](条文补录2801.lean#L455) · [第 30 条 · 组织实施主体](条文补录2201.lean#L389) · [第 31 条 · 及时办理](条文补录1201.lean#L741) · [第 32 条 · 义务](行为规范002.lean#L660) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 40 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 41 条 · 全部条件](条文补录002.lean#L417) · [第 42 条 · 分句条件义务](条文补录601.lean#L1210) · [第 43 条 · 期限余量](数值规则.lean#L639) · [第 44 条 · 逐项履行和适用性核对](条文补录7901.lean#L136) · [第 45 条 · 条件义务](条文补录401.lean#L1419) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 47 条 · 有外部责任规定时转引](条文补录10501.lean#L145) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 50 条 · 何时开始施行](条文补录14203.lean#L730) |
| [青岛市海岸带保护与利用管理条例](原文/青岛市海岸带保护与利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L164) · [第 3 条 · 分句条件义务](条文补录601.lean#L1223) · [第 4 条 · 并列原则核对](条文补录1401.lean#L494) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L805) · [第 6 条 · 直接负责事项](条文补录801.lean#L641) · [第 7 条 · 并列两项任务](条文补录1101.lean#L975) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L468) · [第 9 条 · 条件义务](条文补录401.lean#L1445) · [第 10 条 · 义务](行为规范002.lean#L710) · [第 11 条 · 条件义务](条文补录401.lean#L1458) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L131) · [第 14 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [15](青岛市海岸带保护与利用管理条例.lean#L11) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L351) · [第 18 条 · 义务](行为规范002.lean#L714) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 20 条 · 办理程度核对](条文补录2501.lean#L364) · [第 21 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L76) · [第 22 条 · 并列两项任务](条文补录1101.lean#L988) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 24 条 · 单项禁止记录核对](条文补录10101.lean#L192) · [第 25 条 · 协调关系核对](条文补录2701.lean#L324) · [第 26 条 · 义务](行为规范002.lean#L718) · [第 27 条 · 义务](行为规范002.lean#L722) · [第 28 条 · 禁止行为与对象同案核对](条文补录7601.lean#L556) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 30 条 · 规定要求核对](条文补录1401.lean#L507) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 32 条 · 条件义务](条文补录401.lean#L1471) · [第 33 条 · 制定文件](条文补录1601.lean#L818) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 35 条 · 政策表述与方式](条文补录1901.lean#L531) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 37 条 · 并列义务](条文补录401.lean#L1484) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [第 40 条 · 鼓励事项](条文补录1501.lean#L810) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 42 条 · 日数余量](条文补录002.lean#L489) · [第 43 条 · 行动合法性核对](条文补录2501.lean#L377) · [第 44 条 · 办理依据核对](条文补录3801.lean#L152) · [第 45 条 · 编制文件](条文补录1601.lean#L831) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 47 条 · 组织活动](条文补录1701.lean#L376) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L481) · [第 49 条 · 建立与健全事项](条文补录1601.lean#L844) · [第 50 条 · 义务](行为规范002.lean#L726) · [第 51 条 · 期限余量](数值规则.lean#L667) · [第 52 条 · 义务](行为规范002.lean#L730) · [第 53 条 · 完整前件与适用依据分支](条文补录13201.lean#L181) · [第 54 条 · 倍数罚款](条文补录101.lean#L704) · [第 55 条 · 罚款区间](条文补录002.lean#L508) · [第 56 条 · 罚款区间](条文补录002.lean#L522) · [第 57 条 · 罚款区间](条文补录002.lean#L535) · [第 58 条 · 列举行为择一核对](条文补录4201.lean#L179) · [第 59 条 · 分项释义同一对象核对](条文补录9201.lean#L146) · [第 60 条 · 何时开始施行](条文补录14203.lean#L744) |
| [青岛市海洋渔业管理条例](原文/青岛市海洋渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L263) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 直接负责事项](条文补录801.lean#L656) · [第 4 条 · 义务](行为规范002.lean#L737) · [第 5 条 · 义务](行为规范002.lean#L741) · [第 6 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L436) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L454) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 9 条 · 日数余量](条文补录002.lean#L548) · [第 10 条 · 行动优先性核对](条文补录2501.lean#L390) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L453) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L403) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 14 条 · 制定编制主体](条文补录2201.lean#L402) · [第 15 条 · 办理管理主体](条文补录2201.lean#L415) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L471) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 19 条 · 期限余量](数值规则.lean#L681) · [第 20 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 21 条 · 逐项履行和适用性核对](条文补录7901.lean#L153) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L793) · [第 23 条 · 义务](行为规范002.lean#L745) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L416) · [第 25 条 · 单独分句中的禁止行为](条文补录16401.lean#L335) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L470) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 28 条 · 标准规范核对](条文补录1401.lean#L520) · [29](青岛市海洋渔业管理条例.lean#L11) · [第 30 条 · 制定编制主体](条文补录2201.lean#L428) · [第 31 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 32 条 · 普遍禁止](条文补录701.lean#L287) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 34 条 · 并列行为核对](条文补录2301.lean#L502) · [第 35 条 · 触发事实下的禁令记录](条文补录12301.lean#L115) · [第 36 条 · 周期办理](条文补录1201.lean#L806) · [第 37 条 · 并列行为核对](条文补录2301.lean#L516) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 39 条 · 罚款区间](条文补录002.lean#L561) · [第 40 条 · 罚款区间](条文补录002.lean#L574) · [第 41 条 · 罚款区间](条文补录002.lean#L589) · [第 42 条 · 前件和对应事项之事实前提](条文补录19501.lean#L386) · [第 43 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 44 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 45 条 · 前件和对应事项之事实前提](条文补录19501.lean#L404) · [第 46 条 · 禁止](行为规范002.lean#L749) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 48 条 · 列举行为行政处分核对](条文补录3401.lean#L110) · [第 49 条 · 何时开始施行](条文补录14203.lean#L758) |
| [青岛市海洋牧场管理条例](原文/青岛市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录301.lean#L847) · [第 3 条 · 并列原则核对](条文补录1401.lean#L533) · [第 4 条 · 加强工作](条文补录1701.lean#L389) · [第 5 条 · 直接负责事项](条文补录801.lean#L671) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L165) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 8 条 · 义务](行为规范002.lean#L756) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L355) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 11 条 · 条件义务](条文补录401.lean#L1497) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 13 条 · 条件义务](条文补录401.lean#L1510) · [第 14 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 15 条 · 鼓励事项](条文补录1501.lean#L824) · [第 16 条 · 鼓励事项](条文补录1501.lean#L838) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1001) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1236) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 20 条 · 分项义务](条文补录301.lean#L865) · [第 21 条 · 分项义务](条文补录301.lean#L886) · [第 22 条 · 阶段义务](条文补录501.lean#L652) · [第 23 条 · 分项义务](条文补录301.lean#L906) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 26 条 · 条件义务](条文补录401.lean#L1523) · [27](青岛市海洋牧场管理条例.lean#L11) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 30 条 · 义务](行为规范002.lean#L760) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L857) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L870) · [第 33 条 · 义务](行为规范002.lean#L764) · [第 34 条 · 义务](行为规范002.lean#L768) · [第 35 条 · 责任转致核对](条文补录3301.lean#L68) · [第 36 条 · 罚款区间](条文补录002.lean#L605) · [第 37 条 · 罚款区间](数值规则.lean#L694) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 39 条 · 何时开始施行](条文补录002.lean#L619) |
| [青岛市海洋环境保护规定](原文/青岛市海洋环境保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 3 条 · 原则适用核对](条文补录3801.lean#L194) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 5 条 · 义务](行为规范002.lean#L775) · [第 6 条 · 义务](行为规范002.lean#L779) · [第 7 条 · 义务](行为规范002.lean#L783) · [第 8 条 · 义务](行为规范002.lean#L787) · [第 9 条 · 分句条件义务](条文补录601.lean#L1249) · [第 10 条 · 义务](行为规范002.lean#L791) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 13 条 · 义务](行为规范002.lean#L795) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 15 条 · 组织职责核对](条文补录2801.lean#L494) · [第 16 条 · 结合特定情况办理](条文补录1801.lean#L259) · [第 17 条 · 并列行为核对](条文补录2301.lean#L530) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 19 条 · 条件义务](条文补录401.lean#L1536) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 21 条 · 条件禁止](条文补录401.lean#L1549) · [第 22 条 · 工作日数余量](条文补录002.lean#L632) · [第 23 条 · 义务](行为规范002.lean#L799) · [第 24 条 · 及时办理](条文补录1201.lean#L819) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 28 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L137) · [29](青岛市海洋环境保护规定.lean#L11) · [第 30 条 · 单独分句中的禁止行为](条文补录16401.lean#L353) · [第 31 条 · 另有规定例外核对](条文补录8001.lean#L221) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L1262) · [第 33 条 · 单独分句中的禁止行为](条文补录16401.lean#L371) · [第 34 条 · 会同办理](条文补录1201.lean#L832) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L183) · [第 37 条 · 罚款区间](数值规则.lean#L707) · [第 38 条 · 罚款区间](条文补录002.lean#L647) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 40 条 · 何时开始施行](条文补录14203.lean#L772) |
| [青岛市畜禽屠宰管理条例](原文/青岛市畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L208) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 直接负责事项](条文补录801.lean#L731) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 6 条 · 义务](行为规范002.lean#L943) · [7](青岛市畜禽屠宰管理条例.lean#L11) · [8](青岛市畜禽屠宰管理条例.lean#L27) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 11 条 · 明确适用的标准或规范](条文补录25501.lean#L41) · [12](青岛市畜禽屠宰管理条例.lean#L49) · [13](青岛市畜禽屠宰管理条例.lean#L63) · [第 14 条 · 分项义务](条文补录301.lean#L1043) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L987) · [16](青岛市畜禽屠宰管理条例.lean#L83) · [17](青岛市畜禽屠宰管理条例.lean#L97) · [第 18 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 19 条 · 明确要求的前件与履行记录](条文补录17201.lean#L66) · [第 20 条 · 禁止](行为规范002.lean#L947) · [第 21 条 · 数量下限](条文补录101.lean#L766) · [第 22 条 · 规定要求核对](条文补录1401.lean#L559) · [23](青岛市畜禽屠宰管理条例.lean#L113) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [25](青岛市畜禽屠宰管理条例.lean#L128) · [第 26 条 · 罚款区间](数值规则.lean#L746) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 28 条 · 条件许可行为](条文补录901.lean#L688) · [第 29 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 30 条 · 排除适用与事项核对](条文补录8501.lean#L95) · [第 31 条 · 何时开始施行](条文补录14203.lean#L814) |
| [青岛市禁止燃放烟花爆竹规定](原文/青岛市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1045dd8b07b3) | 15 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [3](青岛市禁止燃放烟花爆竹规定.lean#L11) · [4](青岛市禁止燃放烟花爆竹规定.lean#L41) · [5](青岛市禁止燃放烟花爆竹规定.lean#L59) · [第 6 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L164) · [第 7 条 · 直接负责事项](条文补录801.lean#L746) · [8](青岛市禁止燃放烟花爆竹规定.lean#L75) · [9](青岛市禁止燃放烟花爆竹规定.lean#L92) · [第 10 条 · 分句条件义务](条文补录601.lean#L1327) · [第 11 条 · 罚款区间](数值规则.lean#L778) · [12](青岛市禁止燃放烟花爆竹规定.lean#L121) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 14 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 15 条 · 何时开始施行](条文补录14401.lean#L28) |
| [青岛市种业促进条例](原文/青岛市种业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007) | 33 | [第 1 条 · 首条整组目的和明示背景核对](条文补录15001.lean#L11) · [2](青岛市种业促进条例.lean#L11) · [3](青岛市种业促进条例.lean#L36) · [第 4 条 · 加强工作](条文补录1701.lean#L415) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [7](青岛市种业促进条例.lean#L51) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 9 条 · 义务](行为规范002.lean#L954) · [10](青岛市种业促进条例.lean#L67) · [11](青岛市种业促进条例.lean#L85) · [第 12 条 · 义务](行为规范002.lean#L958) · [第 13 条 · 义务](行为规范002.lean#L962) · [第 14 条 · 义务](行为规范002.lean#L966) · [第 15 条 · 并列三项任务](条文补录1101.lean#L1300) · [第 16 条 · 义务](行为规范002.lean#L970) · [第 17 条 · 层级履行核对](条文补录4701.lean#L343) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 19 条 · 明示主体的整句选择办理](条文补录15003.lean#L11) · [第 20 条 · 并列三项任务](条文补录1101.lean#L1313) · [第 21 条 · 义务](行为规范002.lean#L974) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 23 条 · 并列两项任务](条文补录1101.lean#L1326) · [第 24 条 · 层级履行核对](条文补录4701.lean#L358) · [第 25 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 27 条 · 明示主体的整句履行义务](条文补录15003.lean#L28) · [第 28 条 · 并列三项任务](条文补录1101.lean#L1352) · [第 29 条 · 可选办理依据核对](条文补录6301.lean#L154) · [第 30 条 · 许可条件与方式](条文补录2101.lean#L285) · [第 31 条 · 义务](行为规范002.lean#L978) · [第 32 条 · 义务](行为规范002.lean#L982) · [第 33 条 · 何时开始施行](条文补录002.lean#L973) |
| [青岛市红十字会条例](原文/青岛市红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录301.lean#L1100) · [3](青岛市红十字会条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1091) · [第 5 条 · 办理程度核对](条文补录2501.lean#L442) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L415) · [7](青岛市红十字会条例.lean#L26) · [第 8 条 · 主体许可行为](条文补录901.lean#L727) · [第 9 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 10 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 11 条 · 分项义务](条文补录301.lean#L1116) · [第 12 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L572) · [第 14 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 15 条 · 支持职责核对](条文补录2801.lean#L585) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L1104) · [第 17 条 · 义务](行为规范002.lean#L1056) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1521) · [第 19 条 · 层级履行核对](条文补录4701.lean#L403) · [第 20 条 · 支持职责核对](条文补录2801.lean#L598) · [第 21 条 · 义务](行为规范002.lean#L1060) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 24 条 · 明示同意或批准门槛核对](条文补录6901.lean#L25) · [第 25 条 · 禁止行为与对象同案核对](条文补录7601.lean#L684) · [第 26 条 · 禁止事项正反记录核对](条文补录9701.lean#L732) · [第 27 条 · 可选组织及规划](条文补录3101.lean#L306) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L1418) · [第 29 条 · 条件义务](条文补录401.lean#L1731) · [第 30 条 · 分句条件义务](条文补录601.lean#L1431) · [第 31 条 · 期限余量](数值规则.lean#L792) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L728) · [33](青岛市红十字会条例.lean#L49) · [第 34 条 · 分句条件义务](条文补录601.lean#L1444) · [第 35 条 · 主体权利行使](条文补录901.lean#L740) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L202) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 40 条 · 何时开始施行](条文补录14203.lean#L856) |
| [青岛市职业教育条例](原文/青岛市职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 地域和事项](条文补录301.lean#L1140) · [3](青岛市职业教育条例.lean#L11) · [第 4 条 · 义务](行为规范002.lean#L1067) · [第 5 条 · 并列义务](条文补录401.lean#L1744) · [第 6 条 · 会同办理](条文补录1201.lean#L923) · [第 7 条 · 义务](行为规范002.lean#L1071) · [第 8 条 · 鼓励事项](条文补录1501.lean#L950) · [第 9 条 · 义务](行为规范002.lean#L1075) · [第 10 条 · 义务](行为规范002.lean#L1079) · [第 11 条 · 义务](行为规范002.lean#L1083) · [第 12 条 · 可选行为逐份记录核对](条文补录9101.lean#L246) · [第 13 条 · 主体许可行为](条文补录901.lean#L753) · [第 14 条 · 义务](行为规范002.lean#L1087) · [第 15 条 · 可选行为记录](条文补录9901.lean#L69) · [第 16 条 · 鼓励事项](条文补录1501.lean#L964) · [第 17 条 · 并列义务](条文补录401.lean#L1757) · [第 18 条 · 义务](行为规范002.lean#L1091) · [第 19 条 · 阶段义务](条文补录501.lean#L808) · [第 20 条 · 条件义务](条文补录401.lean#L1770) · [第 21 条 · 制定文件](条文补录1601.lean#L1117) · [第 22 条 · 并列行为核对](条文补录2301.lean#L558) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L370) · [第 24 条 · 条件许可行为](条文补录901.lean#L766) · [第 25 条 · 义务](行为规范002.lean#L1095) · [第 26 条 · 支持事项](条文补录1501.lean#L978) · [第 27 条 · 鼓励事项](条文补录1501.lean#L992) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L1006) · [第 29 条 · 制定编制主体](条文补录2201.lean#L480) · [第 30 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 31 条 · 义务](行为规范002.lean#L1099) · [第 32 条 · 条件义务](条文补录401.lean#L1783) · [第 33 条 · 组织活动](条文补录1701.lean#L480) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 35 条 · 普遍禁止](条文补录701.lean#L339) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L335) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 38 条 · 并列两项任务](条文补录1101.lean#L1534) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 40 条 · 义务](行为规范002.lean#L1103) · [第 41 条 · 按明文援引核对办理](条文补录9401.lean#L354) · [第 42 条 · 条件许可行为](条文补录901.lean#L779) · [第 43 条 · 许可条件与方式](条文补录2101.lean#L311) · [第 44 条 · 纳入或列入事项](条文补录1601.lean#L1130) · [第 45 条 · 比例下限](条文补录101.lean#L794) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L1143) · [第 47 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 48 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 49 条 · 支持事项](条文补录1501.lean#L1034) · [第 50 条 · 配合职责核对](条文补录2801.lean#L611) · [第 51 条 · 根据实际情况办理](条文补录1801.lean#L376) · [52](青岛市职业教育条例.lean#L26) · [第 53 条 · 义务](行为规范002.lean#L1107) · [第 54 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 55 条 · 罚款区间](条文补录002.lean#L1012) · [第 56 条 · 罚款区间](数值规则.lean#L807) · [第 57 条 · 法律法规转致](条文补录1001.lean#L767) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 59 条 · 何时开始施行](条文补录14203.lean#L870) |
| [青岛市胶州湾保护条例](原文/青岛市胶州湾保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c) | 69 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L228) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L176) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1156) · [第 6 条 · 主体权利行使](条文补录901.lean#L792) · [第 7 条 · 加强工作](条文补录1701.lean#L493) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 9 条 · 直接负责事项](条文补录801.lean#L791) · [第 10 条 · 制定编制主体](条文补录2201.lean#L493) · [第 11 条 · 直接负责事项](条文补录801.lean#L806) · [第 12 条 · 条件义务](条文补录401.lean#L1796) · [第 13 条 · 义务](行为规范003.lean#L12) · [第 14 条 · 组织活动](条文补录1701.lean#L506) · [第 15 条 · 义务](行为规范003.lean#L16) · [第 16 条 · 义务](行为规范003.lean#L20) · [第 17 条 · 前件合读与禁止行为](条文补录15301.lean#L947) · [第 18 条 · 义务](行为规范003.lean#L24) · [第 19 条 · 义务](行为规范003.lean#L28) · [第 20 条 · 分项禁止](条文补录301.lean#L1157) · [第 21 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L92) · [第 22 条 · 两项禁止](条文补录601.lean#L1457) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 24 条 · 禁止行为](条文补录002.lean#L1025) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L426) · [第 26 条 · 明示途径核对](条文补录2701.lean#L428) · [第 27 条 · 制定文件](条文补录1601.lean#L1169) · [第 28 条 · 义务](行为规范003.lean#L32) · [第 29 条 · 并列行为核对](条文补录2301.lean#L572) · [第 30 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L538) · [第 31 条 · 禁止分支的明文例外](条文补录11501.lean#L30) · [第 32 条 · 分项禁止](条文补录301.lean#L1176) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L1470) · [34](青岛市胶州湾保护条例.lean#L11) · [第 35 条 · 单独分句中的履行义务](条文补录16401.lean#L407) · [第 36 条 · 单独分句中的禁止行为](条文补录16401.lean#L425) · [第 37 条 · 并列两项任务](条文补录1101.lean#L1547) · [第 38 条 · 制定编制主体](条文补录2201.lean#L506) · [第 39 条 · 行动时效性核对](条文补录2501.lean#L455) · [第 40 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 41 条 · 登记备案要求](条文补录2401.lean#L219) · [第 42 条 · 义务](行为规范003.lean#L36) · [第 43 条 · 义务](行为规范003.lean#L40) · [第 44 条 · 义务](行为规范003.lean#L44) · [第 45 条 · 义务](行为规范003.lean#L48) · [第 46 条 · 义务](行为规范003.lean#L52) · [第 47 条 · 组织开展活动](条文补录1701.lean#L519) · [第 48 条 · 机构身份与应办事项记录](条文补录13401.lean#L64) · [第 49 条 · 义务](行为规范003.lean#L56) · [第 50 条 · 义务](行为规范003.lean#L60) · [第 51 条 · 义务](行为规范003.lean#L64) · [第 52 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 53 条 · 并列两项任务](条文补录1101.lean#L1560) · [第 54 条 · 义务](行为规范003.lean#L68) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L1182) · [第 56 条 · 首项明确行为的履行义务](条文补录18401.lean#L249) · [第 57 条 · 期限余量](数值规则.lean#L820) · [第 58 条 · 义务](行为规范003.lean#L72) · [第 59 条 · 有外部责任规定时转引](条文补录10501.lean#L221) · [第 60 条 · 罚款区间](条文补录002.lean#L1049) · [第 61 条 · 任一情形](条文补录002.lean#L1066) · [第 62 条 · 任一情形](条文补录002.lean#L1081) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 64 条 · 罚款区间](条文补录002.lean#L1096) · [第 65 条 · 罚款区间](条文补录002.lean#L1109) · [第 66 条 · 列举情形择一核对](条文补录4201.lean#L235) · [第 67 条 · 释义的正向归入](条文补录21201.lean#L34) · [第 68 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L96) · [第 69 条 · 何时开始施行](条文补录14203.lean#L884) |
| [青岛市表彰与保护见义勇为公民条例](原文/青岛市表彰与保护见义勇为公民条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca) | 17 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 4 条 · 任一情形](条文补录002.lean#L1122) · [5](青岛市表彰与保护见义勇为公民条例.lean#L11) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 7 条 · 前件和对应事项之事后办理](条文补录19501.lean#L440) · [第 8 条 · 义务](行为规范003.lean#L79) · [第 9 条 · 完整前件与适用依据分支](条文补录13201.lean#L215) · [第 10 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L113) · [第 11 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L198) · [第 12 条 · 义务](行为规范003.lean#L83) · [13](青岛市表彰与保护见义勇为公民条例.lean#L40) · [14](青岛市表彰与保护见义勇为公民条例.lean#L57) · [第 15 条 · 司法机关追究分支](条文补录1001.lean#L793) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L320) · [第 17 条 · 何时开始施行](条文补录14203.lean#L898) |
| [青岛市轨道交通条例](原文/青岛市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L237) · [第 3 条 · 适用语境与履行义务](条文补录14821.lean#L28) · [第 4 条 · 义务](行为规范003.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L821) · [第 6 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 8 条 · 协同原则与两端核对](条文补录14814.lean#L11) · [第 9 条 · 分句条件义务](条文补录601.lean#L1483) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L444) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L624) · [第 13 条 · 分句条件义务](条文补录601.lean#L1496) · [第 14 条 · 条件义务](条文补录401.lean#L1809) · [第 15 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 16 条 · 分句条件义务](条文补录601.lean#L1509) · [第 17 条 · 会同办理](条文补录1201.lean#L936) · [第 18 条 · 适用语境与履行义务](条文补录14821.lean#L45) · [第 19 条 · 义务](行为规范003.lean#L94) · [第 20 条 · 义务](行为规范003.lean#L98) · [第 21 条 · 两项明确义务](条文补录601.lean#L1522) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L462) · [第 23 条 · 并列原则核对](条文补录1401.lean#L572) · [第 24 条 · 分句条件义务](条文补录601.lean#L1535) · [第 25 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L458) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L480) · [第 28 条 · 与字限定与同案行为核对](条文补录8101.lean#L281) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 30 条 · 同句分段核对义务与禁止](条文补录14813.lean#L66) · [第 31 条 · 义务](行为规范003.lean#L102) · [第 32 条 · 义务](行为规范003.lean#L106) · [第 33 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 34 条 · 普遍禁止](条文补录701.lean#L352) · [第 35 条 · 前件合读与禁止行为](条文补录15301.lean#L965) · [第 36 条 · 条件义务](条文补录401.lean#L1822) · [第 37 条 · 分句条件义务](条文补录601.lean#L1548) · [38](青岛市轨道交通条例.lean#L11) · [第 39 条 · 加强工作](条文补录1701.lean#L532) · [第 40 条 · 条件义务](条文补录402.lean#L15) · [第 41 条 · 义务](行为规范003.lean#L110) · [第 42 条 · 义务](行为规范003.lean#L114) · [第 43 条 · 义务](行为规范003.lean#L118) · [第 44 条 · 义务](行为规范003.lean#L122) · [第 45 条 · 并列时效核对](条文补录2301.lean#L586) · [第 46 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 48 条 · 及时办理](条文补录1201.lean#L949) · [第 49 条 · 限定方式与履行义务](条文补录14821.lean#L62) · [第 50 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L191) · [第 51 条 · 罚款区间](条文补录002.lean#L1141) · [第 52 条 · 罚款区间](条文补录002.lean#L1159) · [第 53 条 · 罚款区间](条文补录002.lean#L1172) · [第 54 条 · 罚款区间](条文补录002.lean#L1188) · [第 55 条 · 罚款区间](数值规则.lean#L839) · [第 56 条 · 罚款区间](条文补录002.lean#L1201) · [第 57 条 · 分句条件义务](条文补录601.lean#L1561) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 59 条 · 处分对象及认定核对](条文补录14805.lean#L11) · [第 60 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 61 条 · 事项与原文指定办理方](条文补录18801.lean#L181) · [第 62 条 · 何时开始施行](条文补录002.lean#L1214) |
| [青岛市集会游行示威若干规定](原文/青岛市集会游行示威若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 规定要求核对](条文补录1401.lean#L598) · [3](青岛市集会游行示威若干规定.lean#L11) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L468) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 6 条 · 禁止](行为规范003.lean#L140) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 8 条 · 选项和选项分句分别核对](条文补录10301.lean#L108) · [第 9 条 · 条件义务](条文补录402.lean#L67) · [第 10 条 · 期限余量](数值规则.lean#L865) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L555) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 13 条 · 登记备案要求](条文补录2401.lean#L245) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L1019) · [第 15 条 · 并列分句核对权利与禁止](条文补录16501.lean#L12) · [第 16 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L62) · [第 17 条 · 数量上限](条文补录101.lean#L820) · [18](青岛市集会游行示威若干规定.lean#L40) · [第 19 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L212) · [第 21 条 · 列举情形之一](条文补录301.lean#L1216) · [第 22 条 · 追责前提及认定核对](条文补录13701.lean#L155) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [第 24 条 · 何时开始施行](条文补录14203.lean#L929) |
| [青岛市预算审查监督条例](原文/青岛市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140) | 52 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L246) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [第 4 条 · 及时办理](条文补录1201.lean#L962) · [第 5 条 · 条件许可行为](条文补录901.lean#L818) · [第 6 条 · 阶段义务](条文补录501.lean#L847) · [第 7 条 · 前件和对应事项之期间办理](条文补录19501.lean#L476) · [第 8 条 · 并列义务](条文补录402.lean#L80) · [第 9 条 · 层级履行核对](条文补录4701.lean#L448) · [第 10 条 · 义务](行为规范001.lean#L228) · [第 11 条 · 阶段义务](条文补录501.lean#L860) · [第 12 条 · 层级履行核对](条文补录4701.lean#L463) · [第 13 条 · 公示公开要求](条文补录2401.lean#L258) · [第 14 条 · 普遍禁止](条文补录701.lean#L365) · [第 15 条 · 义务](行为规范001.lean#L232) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L186) · [第 17 条 · 事项发生阶段核对](条文补录7001.lean#L71) · [第 18 条 · 及时办理](条文补录1201.lean#L975) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L505) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 21 条 · 文件送达要求](条文补录2401.lean#L271) · [第 22 条 · 义务](行为规范001.lean#L236) · [第 23 条 · 分项义务](条文补录301.lean#L1236) · [24](青岛市预算审查监督条例.lean#L11) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L1600) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L390) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L772) · [第 28 条 · 义务](行为规范001.lean#L240) · [第 29 条 · 义务](行为规范001.lean#L244) · [第 30 条 · 按项核对审议与决定事项](条文补录9301.lean#L522) · [第 31 条 · 报告报送要求](条文补录2401.lean#L284) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L498) · [第 34 条 · 阶段义务](条文补录501.lean#L873) · [第 35 条 · 说明与告知内容核对](条文补录3001.lean#L116) · [第 36 条 · 义务](行为规范001.lean#L248) · [第 37 条 · 按项核对审议与决定事项](条文补录9301.lean#L539) · [第 38 条 · 可选议事与提交程序](条文补录3101.lean#L334) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 40 条 · 并列行为核对](条文补录2301.lean#L628) · [第 41 条 · 义务](行为规范001.lean#L252) · [第 42 条 · 层级履行核对](条文补录4701.lean#L478) · [第 43 条 · 按项核对审议与决定事项](条文补录9301.lean#L556) · [第 44 条 · 分项义务](条文补录301.lean#L1256) · [第 45 条 · 义务](行为规范001.lean#L256) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L249) · [第 47 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L79) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 49 条 · 义务](行为规范001.lean#L260) · [第 50 条 · 转引依据与办理记录](条文补录13501.lean#L122) · [第 51 条 · 可选参照与事项核对](条文补录8501.lean#L165) · [第 52 条 · 何时开始施行](条文补录14203.lean#L946) |
| [青岛市预算绩效管理条例](原文/青岛市预算绩效管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L252) · [第 3 条 · 并列原则核对](条文补录1401.lean#L611) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1625) · [第 5 条 · 直接负责事项](条文补录801.lean#L881) · [第 6 条 · 逐年办理](条文补录1201.lean#L988) · [7](青岛市预算绩效管理条例.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L538) · [第 9 条 · 义务](行为规范003.lean#L147) · [第 10 条 · 分句条件义务](条文补录601.lean#L1613) · [第 11 条 · 并列行为核对](条文补录2301.lean#L642) · [第 12 条 · 数量上限](条文补录101.lean#L831) · [第 13 条 · 义务](行为规范003.lean#L151) · [第 14 条 · 清单义务适用](条文补录2001.lean#L111) · [第 15 条 · 条件许可行为](条文补录901.lean#L831) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 17 条 · 明示义务主体与共同条件](条文补录27201.lean#L93) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1626) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L418) · [第 20 条 · 义务](行为规范003.lean#L155) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L792) · [22](青岛市预算绩效管理条例.lean#L25) · [第 23 条 · 在字限定与同案行为核对](条文补录8101.lean#L296) · [第 24 条 · 对字限定与同案行为核对](条文补录8101.lean#L311) · [第 25 条 · 义务](行为规范003.lean#L159) · [第 26 条 · 任一情形](条文补录002.lean#L1309) · [第 27 条 · 并列义务](条文补录402.lean#L93) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 29 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 30 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L263) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 33 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L66) · [第 34 条 · 及时办理](条文补录1201.lean#L1001) · [第 35 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 36 条 · 何时开始施行](条文补录14203.lean#L960) |
| [青岛市专利保护规定](原文/青岛市专利保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 职责分工事项](条文补录801.lean#L11) · [第 4 条 · 层级履行核对](条文补录4701.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L267) · [第 6 条 · 义务](行为规范001.lean#L271) · [第 7 条 · 明确事项核对](条文补录3001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L275) · [第 9 条 · 加强工作](条文补录1701.lean#L12) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 12 条 · 并列行为核对](条文补录2301.lean#L12) · [第 13 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 15 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 16 条 · 主体许可行为](条文补录901.lean#L12) · [第 17 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 18 条 · 触发事实下的可选路径记录](条文补录12301.lean#L30) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 20 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 22 条 · 条件许可行为](条文补录901.lean#L25) · [第 23 条 · 罚款区间](条文补录001.lean#L14) · [第 24 条 · 罚款区间](条文补录001.lean#L27) · [第 25 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 26 条 · 何时开始施行](条文补录14203.lean#L14) |
| [青岛市中小企业发展促进条例](原文/青岛市中小企业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L282) · [第 7 条 · 义务](行为规范001.lean#L286) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 10 条 · 并列三项任务](条文补录1101.lean#L13) · [第 11 条 · 条件许可行为](条文补录901.lean#L90) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 13 条 · 分句条件义务](条文补录601.lean#L14) · [第 14 条 · 可选办理方式](条文补录3101.lean#L26) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 支持职责核对](条文补录2801.lean#L13) · [第 17 条 · 并列三项任务](条文补录1101.lean#L26) · [第 18 条 · 并列两项任务](条文补录1101.lean#L39) · [第 19 条 · 义务](行为规范001.lean#L290) · [第 20 条 · 鼓励事项](条文补录1501.lean#L26) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 22 条 · 鼓励事项](条文补录1501.lean#L40) · [第 23 条 · 义务](行为规范001.lean#L294) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 25 条 · 层级履行核对](条文补录4701.lean#L28) · [第 26 条 · 支持事项](条文补录1501.lean#L54) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 29 条 · 义务](行为规范001.lean#L298) · [第 30 条 · 并列三项任务](条文补录1101.lean#L52) · [第 31 条 · 支持职责核对](条文补录2801.lean#L26) · [第 32 条 · 及时办理](条文补录1201.lean#L13) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 34 条 · 并列两项任务](条文补录1101.lean#L65) · [第 35 条 · 并列三项任务](条文补录1101.lean#L78) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 37 条 · 条件义务](条文补录401.lean#L15) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 40 条 · 支持职责核对](条文补录2801.lean#L52) · [第 41 条 · 支持事项](条文补录1501.lean#L68) · [第 42 条 · 条件许可行为](条文补录901.lean#L103) · [第 43 条 · 并列两项任务](条文补录1101.lean#L91) · [第 44 条 · 会同办理](条文补录1201.lean#L26) · [第 45 条 · 并列两项任务](条文补录1101.lean#L104) · [第 46 条 · 推动职责核对](条文补录2801.lean#L65) · [第 47 条 · 两项禁止](条文补录601.lean#L27) · [第 48 条 · 并列原则核对](条文补录1401.lean#L13) · [第 49 条 · 明示途径核对](条文补录2701.lean#L38) · [第 50 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 52 条 · 何时开始施行](条文补录001.lean#L40) |
| [青岛市中小学校规划建设和校舍场地管理办法](原文/青岛市中小学校规划建设和校舍场地管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 阶段义务](条文补录501.lean#L15) · [第 6 条 · 分句条件义务](条文补录601.lean#L40) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 8 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 9 条 · 义务](行为规范001.lean#L305) · [第 10 条 · 规划方案核对](条文补录1401.lean#L26) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 16 条 · 并列行为核对](条文补录2301.lean#L40) · [第 17 条 · 并列义务](条文补录401.lean#L28) · [第 18 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 19 条 · 直接负责事项](条文补录801.lean#L26) · [第 20 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L309) · [第 22 条 · 义务](行为规范001.lean#L313) · [第 23 条 · 义务](行为规范001.lean#L317) · [第 24 条 · 分句条件义务](条文补录601.lean#L53) · [第 25 条 · 及时办理](条文补录1201.lean#L39) · [第 26 条 · 义务](行为规范001.lean#L321) · [第 27 条 · 义务](行为规范001.lean#L325) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 29 条 · 批准或同意等前提](条文补录501.lean#L41) · [第 30 条 · 禁止](行为规范001.lean#L329) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 33 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 34 条 · 罚款区间](数值规则.lean#L25) · [第 35 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 36 条 · 何时开始施行](条文补录14203.lean#L45) |
| [青岛市价格条例](原文/青岛市价格条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 4 条 · 机构身份与职责记录](条文补录14812.lean#L10) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 6 条 · 可选办理方式](条文补录3101.lean#L54) · [第 7 条 · 公示公开要求](条文补录2401.lean#L37) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 9 条 · 社会公开](条文补录1201.lean#L91) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 11 条 · 机构身份与可选事项记录](条文补录14812.lean#L28) · [第 12 条 · 分项义务](条文补录301.lean#L30) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 15 条 · 按项核对明列禁止](条文补录9301.lean#L63) · [第 16 条 · 同句分段核对义务与禁止](条文补录14813.lean#L12) · [第 17 条 · 主体许可行为](条文补录901.lean#L155) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 20 条 · 阶段义务](条文补录501.lean#L67) · [第 21 条 · 义务](行为规范001.lean#L390) · [第 22 条 · 办理管理主体](条文补录2201.lean#L38) · [第 23 条 · 数量下限](条文补录101.lean#L24) · [第 24 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 25 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L394) · [第 27 条 · 并列义务](条文补录401.lean#L67) · [第 28 条 · 义务](行为规范001.lean#L398) · [第 29 条 · 罚款区间](条文补录001.lean#L93) · [第 30 条 · 罚款区间](数值规则.lean#L51) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 32 条 · 法律法规转致](条文补录1001.lean#L39) · [第 33 条 · 何时开始施行](条文补录14203.lean#L59) |
| [青岛市优化营商环境条例](原文/青岛市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 正向行为及其限定核对](条文补录14817.lean#L12) · [第 3 条 · 各级职责](条文补录701.lean#L14) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L428) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 9 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 10 条 · 分句条件义务](条文补录601.lean#L105) · [第 11 条 · 义务](行为规范001.lean#L432) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 13 条 · 并列两项任务](条文补录1101.lean#L208) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L436) · [第 16 条 · 并列三项任务](条文补录1101.lean#L221) · [第 17 条 · 鼓励事项](条文补录1501.lean#L124) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 19 条 · 条件禁止](条文补录401.lean#L80) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 21 条 · 义务](行为规范001.lean#L440) · [第 22 条 · 条件义务](条文补录401.lean#L93) · [第 23 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 24 条 · 条件义务](条文补录401.lean#L106) · [第 25 条 · 可选事项正反记录核对](条文补录9701.lean#L112) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 27 条 · 条件义务](条文补录401.lean#L119) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 29 条 · 义务](行为规范001.lean#L444) · [第 30 条 · 义务](行为规范001.lean#L448) · [第 31 条 · 义务](行为规范001.lean#L452) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 33 条 · 义务](行为规范001.lean#L456) · [第 34 条 · 明示途径核对](条文补录2701.lean#L64) · [第 35 条 · 义务](行为规范001.lean#L460) · [第 36 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 37 条 · 义务](行为规范001.lean#L464) · [第 38 条 · 并列义务](条文补录401.lean#L132) · [第 39 条 · 阶段义务](条文补录501.lean#L106) · [第 40 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L468) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 43 条 · 条件义务](条文补录401.lean#L145) · [第 44 条 · 义务](行为规范001.lean#L472) · [第 45 条 · 鼓励事项](条文补录1501.lean#L138) · [第 46 条 · 加强工作](条文补录1701.lean#L77) · [第 47 条 · 并列两项任务](条文补录1101.lean#L234) · [第 48 条 · 并列两项任务](条文补录1101.lean#L247) · [第 49 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 50 条 · 鼓励事项](条文补录1501.lean#L152) · [第 51 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 52 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 53 条 · 任一情形](条文补录001.lean#L173) · [第 54 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 55 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 56 条 · 何时开始施行](条文补录001.lean#L190) |
| [青岛市供热条例](原文/青岛市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接负责事项](条文补录801.lean#L71) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 5 条 · 制定文件](条文补录1601.lean#L168) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 条件义务](条文补录401.lean#L158) · [第 8 条 · 普遍禁止](条文补录701.lean#L27) · [第 9 条 · 制定编制主体](条文补录2201.lean#L51) · [第 10 条 · 义务](行为规范001.lean#L479) · [第 11 条 · 分句条件禁止](条文补录601.lean#L131) · [第 12 条 · 义务](行为规范001.lean#L483) · [第 13 条 · 阶段义务](条文补录501.lean#L119) · [第 14 条 · 分句条件义务](条文补录601.lean#L144) · [第 15 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 17 条 · 阶段义务](条文补录501.lean#L132) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 20 条 · 日数余量](条文补录001.lean#L203) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L487) · [第 25 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 26 条 · 期限余量](数值规则.lean#L78) · [第 27 条 · 义务](行为规范001.lean#L491) · [第 28 条 · 义务](行为规范001.lean#L495) · [第 29 条 · 义务](行为规范001.lean#L499) · [第 30 条 · 提前量](条文补录101.lean#L39) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 32 条 · 层级履行核对](条文补录4701.lean#L43) · [第 33 条 · 义务](行为规范001.lean#L503) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 35 条 · 条件义务](条文补录401.lean#L171) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 38 条 · 阶段义务](条文补录501.lean#L145) · [第 39 条 · 分项禁止](条文补录301.lean#L69) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L52) · [第 41 条 · 义务](行为规范001.lean#L507) · [第 42 条 · 义务](行为规范001.lean#L511) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 44 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 45 条 · 符合要求核对](条文补录3801.lean#L12) · [第 46 条 · 禁止行为](条文补录001.lean#L217) · [第 47 条 · 义务](行为规范001.lean#L515) · [第 48 条 · 义务](行为规范001.lean#L519) · [第 49 条 · 日数余量](条文补录001.lean#L236) · [第 50 条 · 制定编制主体](条文补录2201.lean#L64) · [第 51 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 52 条 · 条件义务](条文补录401.lean#L184) · [第 53 条 · 另有约定例外核对](条文补录8001.lean#L56) · [第 54 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 55 条 · 任一情形](条文补录001.lean#L251) · [第 56 条 · 罚款区间](条文补录001.lean#L268) · [第 57 条 · 罚款区间](条文补录001.lean#L284) · [第 58 条 · 任一情形](条文补录001.lean#L297) · [第 59 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 61 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 62 条 · 何时开始施行](条文补录14203.lean#L87) |
| [青岛市农村集体资产管理条例](原文/青岛市农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210) | 22 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L161) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 6 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 7 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 8 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 职责清单中适用项目的记录](条文补录12801.lean#L46) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 18 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 22 条 · 何时开始施行](条文补录14203.lean#L177) |
| [青岛市制定地方性法规条例](原文/青岛市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 4 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 8 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 9 条 · 公示公开要求](条文补录2401.lean#L63) · [第 10 条 · 派员职责核对](条文补录2801.lean#L169) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 14 条 · 过半数](条文补录101.lean#L171) · [第 15 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 17 条 · 决定审批主体](条文补录2201.lean#L90) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L301) · [第 20 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 23 条 · 阶段义务](条文补录501.lean#L184) · [第 24 条 · 义务](行为规范001.lean#L692) · [第 25 条 · 过半数](条文补录101.lean#L184) · [第 26 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L166) · [第 28 条 · 派员职责核对](条文补录2801.lean#L182) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 30 条 · 条件义务](条文补录401.lean#L314) · [第 31 条 · 可选办理方式](条文补录3101.lean#L180) · [第 32 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 33 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 34 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 36 条 · 择一事由和适用性核对](条文补录7901.lean#L30) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 38 条 · 决定审批主体](条文补录2201.lean#L103) · [第 39 条 · 过半数](条文补录101.lean#L198) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 41 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 42 条 · 并列行为核对](条文补录2301.lean#L110) · [第 43 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 44 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 45 条 · 期限余量](数值规则.lean#L159) · [第 46 条 · 条件义务](条文补录401.lean#L327) · [第 47 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 48 条 · 何时开始施行](条文补录14203.lean#L191) |
| [青岛市历史建筑和传统风貌建筑保护利用条例](原文/青岛市历史建筑和传统风貌建筑保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L241) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L710) · [第 6 条 · 鼓励事项](条文补录1501.lean#L236) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 义务](行为规范001.lean#L714) · [第 9 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L46) · [第 10 条 · 列举条件择一核对](条文补录4201.lean#L67) · [第 11 条 · 阶段义务](条文补录501.lean#L197) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 14 条 · 办理管理主体](条文补录2201.lean#L116) · [第 15 条 · 数量上限](条文补录101.lean#L229) · [第 16 条 · 工作日数余量](条文补录001.lean#L536) · [第 17 条 · 阶段禁止](条文补录501.lean#L210) · [第 18 条 · 层级履行核对](条文补录4701.lean#L88) · [第 19 条 · 分项义务](条文补录301.lean#L259) · [第 20 条 · 禁止行为](条文补录001.lean#L550) · [第 21 条 · 条件义务](条文补录401.lean#L366) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 23 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 24 条 · 阶段义务](条文补录501.lean#L223) · [第 25 条 · 条件义务](条文补录401.lean#L379) · [第 26 条 · 条件义务](条文补录401.lean#L392) · [第 27 条 · 制定文件](条文补录1601.lean#L272) · [第 28 条 · 并列义务](条文补录401.lean#L405) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 31 条 · 条件义务](条文补录401.lean#L418) · [第 32 条 · 数量上限](条文补录101.lean#L241) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 35 条 · 主体许可行为](条文补录901.lean#L285) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 38 条 · 分项义务](条文补录301.lean#L279) · [第 39 条 · 义务](行为规范001.lean#L718) · [第 40 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 41 条 · 并列义务](条文补录401.lean#L431) · [第 42 条 · 并列义务](条文补录401.lean#L444) · [第 43 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 44 条 · 责任转致核对](条文补录3301.lean#L12) · [第 45 条 · 罚款区间](条文补录001.lean#L568) · [第 46 条 · 罚款区间](数值规则.lean#L186) · [第 47 条 · 罚款区间](条文补录001.lean#L585) · [第 48 条 · 罚款区间](条文补录001.lean#L598) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 50 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 51 条 · 释义及其明列示例核对](条文补录9201.lean#L26) · [第 52 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 53 条 · 何时开始施行](条文补录001.lean#L611) |
| [青岛市品牌建设促进条例](原文/青岛市品牌建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L302) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 并列四项任务](条文补录1101.lean#L299) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 6 条 · 推动职责核对](条文补录2801.lean#L195) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 9 条 · 并列四项任务](条文补录1101.lean#L312) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 11 条 · 并列三项任务](条文补录1101.lean#L325) · [第 12 条 · 并列四项任务](条文补录1101.lean#L338) · [第 13 条 · 并列五项任务](条文补录1101.lean#L351) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 15 条 · 义务](行为规范001.lean#L725) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 17 条 · 并列两项任务](条文补录1101.lean#L364) · [第 18 条 · 义务](行为规范001.lean#L729) · [第 19 条 · 鼓励事项](条文补录1501.lean#L264) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 24 条 · 并列三项任务](条文补录1101.lean#L377) · [第 25 条 · 并列四项任务](条文补录1101.lean#L390) · [第 26 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 27 条 · 加强工作](条文补录1701.lean#L129) · [第 28 条 · 并列义务](条文补录401.lean#L457) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 30 条 · 并列两项任务](条文补录1101.lean#L403) · [第 31 条 · 并列两项任务](条文补录1101.lean#L416) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 33 条 · 并列三项任务](条文补录1101.lean#L429) · [第 34 条 · 义务](行为规范001.lean#L733) · [第 35 条 · 义务](行为规范001.lean#L737) · [第 36 条 · 义务](行为规范001.lean#L741) · [第 37 条 · 并列三项任务](条文补录1101.lean#L442) · [第 38 条 · 何时开始施行](条文补录001.lean#L624) |
| [青岛市商品流通市场建设与管理条例](原文/青岛市商品流通市场建设与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L319) · [第 3 条 · 加强工作](条文补录1701.lean#L142) · [第 4 条 · 义务](行为规范001.lean#L748) · [第 5 条 · 明确事项核对](条文补录3001.lean#L38) · [第 6 条 · 分句条件义务](条文补录601.lean#L287) · [第 7 条 · 阶段义务](条文补录501.lean#L236) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 9 条 · 规划方案核对](条文补录1401.lean#L78) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 12 条 · 义务](行为规范001.lean#L752) · [第 13 条 · 鼓励事项](条文补录1501.lean#L278) · [第 14 条 · 并列两项任务](条文补录1101.lean#L455) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 16 条 · 分句条件义务](条文补录601.lean#L300) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 18 条 · 并列义务](条文补录401.lean#L470) · [第 19 条 · 鼓励事项](条文补录1501.lean#L292) · [第 20 条 · 会同办理](条文补录1201.lean#L221) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 22 条 · 支持事项](条文补录1501.lean#L306) · [第 23 条 · 并列两项任务](条文补录1101.lean#L468) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L208) · [第 25 条 · 鼓励事项](条文补录1501.lean#L320) · [第 26 条 · 实际情况和需要核对](条文补录7401.lean#L116) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 28 条 · 义务](行为规范001.lean#L756) · [第 29 条 · 条件义务](条文补录401.lean#L483) · [第 30 条 · 义务](行为规范001.lean#L760) · [第 31 条 · 许可条件与依据](条文补录2101.lean#L129) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 33 条 · 罚款区间](数值规则.lean#L199) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 35 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 36 条 · 何时开始施行](条文补录14203.lean#L236) |
| [青岛市国有土地上房屋征收与补偿条例](原文/青岛市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L336) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 7 条 · 义务](行为规范001.lean#L767) · [第 8 条 · 制定编制主体](条文补录2201.lean#L129) · [第 9 条 · 数量上限](条文补录101.lean#L266) · [第 10 条 · 清单义务适用](条文补录2001.lean#L27) · [第 11 条 · 数量下限](条文补录101.lean#L285) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 14 条 · 阶段义务](条文补录501.lean#L249) · [第 15 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 16 条 · 期限余量](数值规则.lean#L212) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L148) · [第 19 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L75) · [第 20 条 · 条件义务](条文补录401.lean#L496) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 26 条 · 条件义务](条文补录401.lean#L509) · [第 27 条 · 并列行为核对](条文补录2301.lean#L124) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 31 条 · 条件义务](条文补录401.lean#L522) · [第 32 条 · 义务](行为规范001.lean#L771) · [第 33 条 · 条件义务](条文补录401.lean#L535) · [第 34 条 · 分句条件义务](条文补录601.lean#L313) · [第 35 条 · 公示公开要求](条文补录2401.lean#L76) · [第 36 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 37 条 · 义务](行为规范001.lean#L775) · [第 38 条 · 条件下的两项禁止](条文补录601.lean#L326) · [第 39 条 · 条件许可行为](条文补录901.lean#L311) · [第 40 条 · 事后履责分支核对](条文补录3701.lean#L124) · [第 41 条 · 义务](行为规范001.lean#L779) · [第 42 条 · 义务](行为规范001.lean#L783) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 44 条 · 日数余量](条文补录001.lean#L637) · [第 45 条 · 制定编制主体](条文补录2201.lean#L142) · [第 46 条 · 普遍禁止](条文补录701.lean#L79) · [第 47 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 49 条 · 及时办理](条文补录1201.lean#L234) · [第 50 条 · 制定编制主体](条文补录2201.lean#L155) · [第 51 条 · 数量下限](条文补录101.lean#L297) · [第 52 条 · 何时开始施行](条文补录14203.lean#L250) |
| [青岛市地名管理条例](原文/青岛市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 3 条 · 地域和事项](条文补录301.lean#L352) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 分项义务](条文补录301.lean#L368) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 10 条 · 适应关系核对](条文补录2701.lean#L168) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L199) · [第 14 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 15 条 · 制定编制主体](条文补录2201.lean#L168) · [第 16 条 · 日数余量](条文补录001.lean#L697) · [第 17 条 · 日数余量](条文补录001.lean#L710) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 20 条 · 标准规范核对](条文补录1401.lean#L104) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 22 条 · 期限余量](数值规则.lean#L240) · [第 23 条 · 分句条件义务](条文补录601.lean#L378) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 25 条 · 罚款区间](条文补录001.lean#L723) · [第 26 条 · 限期指令核对](条文补录2601.lean#L12) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 29 条 · 何时开始施行](条文补录14203.lean#L264) |
| [青岛市城市供水条例](原文/青岛市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 分工和明示地域核对](条文补录6801.lean#L55) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 6 条 · 鼓励事项](条文补录1501.lean#L362) · [第 7 条 · 义务](行为规范001.lean#L820) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [第 11 条 · 条件义务](条文补录401.lean#L665) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 13 条 · 日数余量](条文补录001.lean#L822) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 15 条 · 日数余量](条文补录001.lean#L835) · [第 16 条 · 义务限定核对·实施方](条文补录10001.lean#L96) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 19 条 · 禁止](行为规范001.lean#L824) · [第 20 条 · 日数余量](条文补录001.lean#L849) · [第 21 条 · 签署事项核对](条文补录3001.lean#L64) · [第 22 条 · 义务](行为规范001.lean#L828) · [第 23 条 · 标准规范核对](条文补录1401.lean#L195) · [第 24 条 · 义务](行为规范001.lean#L832) · [第 25 条 · 办理程度核对](条文补录2501.lean#L91) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 27 条 · 日数余量](条文补录001.lean#L864) · [第 28 条 · 义务](行为规范001.lean#L836) · [第 29 条 · 义务](行为规范001.lean#L840) · [第 30 条 · 义务限定核对·行为方式](条文补录10001.lean#L117) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 32 条 · 期限余量](数值规则.lean#L267) · [第 33 条 · 义务](行为规范001.lean#L844) · [第 34 条 · 前件和对应事项之同时办理](条文补录19501.lean#L152) · [第 35 条 · 义务](行为规范001.lean#L848) · [第 36 条 · 擅自行为限制](条文补录1301.lean#L208) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 38 条 · 标准规范核对](条文补录1401.lean#L208) · [第 39 条 · 周期办理](条文补录1201.lean#L247) · [第 40 条 · 义务](行为规范001.lean#L852) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 42 条 · 义务](行为规范001.lean#L856) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 45 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L181) · [第 46 条 · 罚款区间](条文补录001.lean#L877) · [第 47 条 · 罚款区间](条文补录001.lean#L890) · [第 48 条 · 罚款区间](条文补录001.lean#L907) · [第 49 条 · 提前量](条文补录101.lean#L356) · [第 50 条 · 限定方式与履行义务](条文补录13801.lean#L96) · [第 51 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 52 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 53 条 · 适用语境与选择办理](条文补录13801.lean#L113) · [第 54 条 · 何时开始施行](条文补录14203.lean#L292) |
| [青岛市城市公共汽车客运管理条例](原文/青岛市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L389) · [第 3 条 · 直接负责事项](条文补录801.lean#L251) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 5 条 · 原则适用核对](条文补录3801.lean#L82) · [第 6 条 · 规定要求核对](条文补录1401.lean#L221) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 13 条 · 规定要求核对](条文补录1401.lean#L234) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 16 条 · 日数余量](条文补录001.lean#L930) · [第 17 条 · 日数余量](条文补录001.lean#L952) · [第 18 条 · 局部禁止事项与适用对象](条文补录21701.lean#L26) · [第 19 条 · 日数余量](条文补录001.lean#L966) · [第 20 条 · 数量上限](条文补录101.lean#L368) · [第 21 条 · 数量上限](条文补录101.lean#L380) · [第 22 条 · 义务](行为规范001.lean#L863) · [第 23 条 · 义务](行为规范001.lean#L867) · [第 24 条 · 配合办理义务核对](条文补录4401.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L871) · [第 26 条 · 周期办理](条文补录1201.lean#L260) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 28 条 · 年满周岁](条文补录101.lean#L396) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 30 条 · 完整引文语境下的行使权利](条文补录17801.lean#L47) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 32 条 · 会同分工核对](条文补录4401.lean#L44) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 34 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 37 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 38 条 · 期限余量](数值规则.lean#L281) · [第 39 条 · 罚款区间](条文补录001.lean#L979) · [第 40 条 · 罚款区间](条文补录001.lean#L992) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 42 条 · 单独分句中的选择办理](条文补录16401.lean#L173) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 44 条 · 何时开始施行](条文补录14203.lean#L306) |
| [青岛市城市房地产开发经营管理条例](原文/青岛市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 3 条 · 直接负责事项](条文补录801.lean#L281) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 6 条 · 日数余量](条文补录001.lean#L1069) · [第 7 条 · 分句条件义务](条文补录601.lean#L482) · [第 8 条 · 日数余量](条文补录001.lean#L1088) · [第 9 条 · 义务](行为规范001.lean#L913) · [第 10 条 · 义务](行为规范001.lean#L917) · [第 11 条 · 义务](行为规范001.lean#L921) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 13 条 · 义务](行为规范001.lean#L925) · [第 14 条 · 分句条件义务](条文补录601.lean#L495) · [第 15 条 · 义务](行为规范001.lean#L929) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 17 条 · 可选行为记录](条文补录9901.lean#L50) · [第 18 条 · 义务](行为规范001.lean#L933) · [第 19 条 · 日数余量](条文补录001.lean#L1102) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 22 条 · 条件义务](条文补录401.lean#L730) · [第 23 条 · 并列行为核对](条文补录2301.lean#L166) · [第 24 条 · 数量下限](条文补录101.lean#L418) · [第 25 条 · 条件义务](条文补录401.lean#L743) · [第 26 条 · 义务](行为规范001.lean#L937) · [第 27 条 · 条件禁止](条文补录401.lean#L756) · [第 28 条 · 义务](行为规范001.lean#L941) · [第 29 条 · 公示公开要求](条文补录2401.lean#L102) · [第 30 条 · 期限余量](数值规则.lean#L307) · [第 31 条 · 义务](行为规范001.lean#L945) · [第 32 条 · 分句条件义务](条文补录601.lean#L508) · [第 33 条 · 罚款区间](条文补录001.lean#L1116) · [第 34 条 · 罚款区间](条文补录001.lean#L1129) · [第 35 条 · 罚款区间](条文补录001.lean#L1146) · [第 36 条 · 罚款区间](条文补录001.lean#L1160) · [第 37 条 · 罚款区间](条文补录001.lean#L1173) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 39 条 · 法律法规转致](条文补录1001.lean#L273) · [第 40 条 · 何时开始施行](条文补录14203.lean#L334) |
| [青岛市城市管理综合行政执法条例](原文/青岛市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L405) · [第 3 条 · 单独分句中的履行义务](条文补录16401.lean#L209) · [第 4 条 · 村居委员会职责](条文补录701.lean#L105) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 7 条 · 组织开展活动](条文补录1701.lean#L181) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 9 条 · 条件权利行使](条文补录901.lean#L363) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 12 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 13 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 15 条 · 条件许可行为](条文补录901.lean#L376) · [第 16 条 · 义务](行为规范001.lean#L952) · [第 17 条 · 义务](行为规范001.lean#L956) · [第 18 条 · 如实提供](条文补录1201.lean#L286) · [第 19 条 · 办理程度核对](条文补录2501.lean#L169) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 21 条 · 义务](行为规范001.lean#L960) · [第 22 条 · 登记备案要求](条文补录2401.lean#L115) · [第 23 条 · 数量下限](条文补录101.lean#L430) · [第 24 条 · 加强工作](条文补录1701.lean#L194) · [第 25 条 · 义务](行为规范001.lean#L964) · [第 26 条 · 义务](行为规范001.lean#L968) · [第 27 条 · 期限余量](数值规则.lean#L321) · [第 28 条 · 义务](行为规范001.lean#L972) · [第 29 条 · 工作日数余量](条文补录001.lean#L1186) · [第 30 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L30) · [第 31 条 · 工作日数余量](条文补录001.lean#L1200) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 33 条 · 义务](行为规范001.lean#L976) · [第 34 条 · 义务](行为规范001.lean#L980) · [第 35 条 · 义务](行为规范001.lean#L984) · [第 36 条 · 并列两项任务](条文补录1101.lean#L520) · [第 37 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 38 条 · 责任转致核对](条文补录3301.lean#L26) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 40 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 43 条 · 何时开始施行](条文补录14203.lean#L348) |
| [青岛市城市绿化条例](原文/青岛市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 3 条 · 直接负责事项](条文补录801.lean#L296) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 6 条 · 并列三项任务](条文补录1101.lean#L533) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 会同办理](条文补录1201.lean#L312) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 11 条 · 条件义务](条文补录401.lean#L769) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 13 条 · 比例下限](条文补录101.lean#L443) · [第 14 条 · 数量下限](条文补录101.lean#L462) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 16 条 · 阶段义务](条文补录501.lean#L392) · [第 17 条 · 清单义务适用](条文补录2001.lean#L41) · [第 18 条 · 条件义务](条文补录401.lean#L782) · [第 19 条 · 工作日数余量](条文补录001.lean#L1213) · [第 20 条 · 义务](行为规范001.lean#L991) · [第 21 条 · 阶段义务](条文补录501.lean#L405) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 24 条 · 禁止](行为规范001.lean#L995) · [第 25 条 · 禁止](行为规范001.lean#L999) · [第 26 条 · 办理管理主体](条文补录2201.lean#L259) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 28 条 · 义务](行为规范001.lean#L1003) · [第 29 条 · 分句条件义务](条文补录601.lean#L521) · [第 30 条 · 日数余量](条文补录001.lean#L1226) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 32 条 · 分句条件义务](条文补录601.lean#L534) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 34 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 35 条 · 义务](行为规范001.lean#L1007) · [第 36 条 · 义务](行为规范001.lean#L1011) · [第 37 条 · 义务](行为规范001.lean#L1015) · [第 38 条 · 并列义务](条文补录401.lean#L795) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 40 条 · 义务与禁止](条文补录601.lean#L547) · [第 41 条 · 书面方式](条文补录1201.lean#L325) · [第 42 条 · 条件义务](条文补录401.lean#L808) · [第 43 条 · 日数余量](条文补录001.lean#L1246) · [第 44 条 · 期限余量](数值规则.lean#L338) · [第 45 条 · 任一情形](条文补录001.lean#L1266) · [第 46 条 · 任一情形](条文补录001.lean#L1282) · [第 47 条 · 任一情形](条文补录001.lean#L1301) · [第 48 条 · 倍数罚款](条文补录101.lean#L475) · [第 49 条 · 罚款区间](条文补录001.lean#L1317) · [第 50 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L45) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 53 条 · 何时开始施行](条文补录14203.lean#L362) |
| [青岛市城镇排水条例](原文/青岛市城镇排水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 加强工作](条文补录1701.lean#L233) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 6 条 · 并列三项任务](条文补录1101.lean#L546) · [第 7 条 · 义务](行为规范001.lean#L1049) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L312) · [第 9 条 · 义务](行为规范001.lean#L1053) · [第 10 条 · 并列五项任务](条文补录1101.lean#L559) · [第 11 条 · 分句条件义务](条文补录601.lean#L573) · [第 12 条 · 条件义务](条文补录401.lean#L847) · [第 13 条 · 分句条件禁止](条文补录601.lean#L586) · [第 14 条 · 条件义务](条文补录401.lean#L860) · [第 15 条 · 期限余量](数值规则.lean#L365) · [第 16 条 · 条件禁止](条文补录401.lean#L873) · [第 17 条 · 标准规范核对](条文补录1401.lean#L286) · [第 18 条 · 义务接收对象核对](条文补录2901.lean#L82) · [第 19 条 · 任一情形](条文补录001.lean#L1378) · [第 20 条 · 并列时效核对](条文补录2301.lean#L194) · [第 21 条 · 分句条件义务](条文补录601.lean#L599) · [第 22 条 · 条件下的义务与禁止](条文补录601.lean#L612) · [第 23 条 · 义务](行为规范001.lean#L1057) · [第 24 条 · 义务](行为规范001.lean#L1061) · [第 25 条 · 义务](行为规范001.lean#L1065) · [第 26 条 · 两项禁止](条文补录601.lean#L625) · [第 27 条 · 提前量](条文补录101.lean#L516) · [第 28 条 · 义务](行为规范001.lean#L1069) · [第 29 条 · 义务](行为规范001.lean#L1073) · [第 30 条 · 主体许可行为](条文补录901.lean#L415) · [第 31 条 · 及时办理](条文补录1201.lean#L364) · [第 32 条 · 条件义务](条文补录401.lean#L886) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 35 条 · 义务](行为规范001.lean#L1077) · [第 36 条 · 义务](行为规范001.lean#L1081) · [第 37 条 · 义务](行为规范001.lean#L1085) · [第 38 条 · 前件合读与禁止行为](条文补录15301.lean#L209) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 40 条 · 阶段义务](条文补录501.lean#L431) · [第 41 条 · 禁止](行为规范001.lean#L1089) · [第 42 条 · 禁止行为](条文补录001.lean#L1397) · [第 43 条 · 义务](行为规范001.lean#L1093) · [第 44 条 · 并列行为核对](条文补录2301.lean#L208) · [第 45 条 · 义务](行为规范001.lean#L1097) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 47 条 · 可选组织及规划](条文补录3101.lean#L222) · [第 48 条 · 义务](行为规范001.lean#L1101) · [第 49 条 · 办理程度核对](条文补录2501.lean#L182) · [第 50 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 51 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 52 条 · 罚款区间](条文补录001.lean#L1419) · [第 53 条 · 罚款区间](条文补录001.lean#L1432) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 55 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L62) · [第 56 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 57 条 · 何时开始施行](条文补录14203.lean#L393) |
| [青岛市大气污染防治条例](原文/青岛市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L117) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 4 条 · 职责分工事项](条文补录801.lean#L341) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L62) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 9 条 · 并列两项任务](条文补录1101.lean#L572) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 13 条 · 义务](行为规范001.lean#L66) · [第 14 条 · 义务](行为规范001.lean#L70) · [第 15 条 · 条件义务](条文补录401.lean#L899) · [第 16 条 · 条件禁止](条文补录401.lean#L912) · [第 17 条 · 阶段义务](条文补录501.lean#L444) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 20 条 · 义务](行为规范001.lean#L74) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 26 条 · 条件义务](条文补录401.lean#L925) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 28 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 29 条 · 罚款上限](条文补录101.lean#L530) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 31 条 · 何时开始施行](条文补录14203.lean#L407) |
| [青岛市安全生产条例](原文/青岛市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 4 条 · 规定要求核对](条文补录1401.lean#L338) · [第 5 条 · 各级职责](条文补录701.lean#L131) · [第 6 条 · 并列行为核对](条文补录2301.lean#L278) · [第 7 条 · 职责分工事项](条文补录801.lean#L371) · [第 8 条 · 义务](行为规范002.lean#L12) · [第 9 条 · 分句条件义务](条文补录601.lean#L690) · [第 10 条 · 义务](行为规范002.lean#L16) · [第 11 条 · 转引依据与办理记录](条文补录14810.lean#L42) · [第 12 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 13 条 · 义务](行为规范002.lean#L20) · [第 14 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 15 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 16 条 · 分句条件义务](条文补录601.lean#L703) · [第 17 条 · 分项义务](条文补录301.lean#L422) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 19 条 · 如实提供](条文补录1201.lean#L403) · [第 20 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 21 条 · 义务](行为规范002.lean#L24) · [第 22 条 · 义务](行为规范002.lean#L28) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 24 条 · 义务](行为规范002.lean#L32) · [第 25 条 · 义务](行为规范002.lean#L36) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 28 条 · 义务](行为规范002.lean#L40) · [第 29 条 · 及时办理](条文补录1201.lean#L416) · [第 30 条 · 义务](行为规范002.lean#L44) · [第 31 条 · 义务](行为规范002.lean#L48) · [第 32 条 · 分项义务](条文补录301.lean#L448) · [第 33 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 35 条 · 办理程度核对](条文补录2501.lean#L208) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 37 条 · 禁止行为](条文补录001.lean#L1532) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 39 条 · 并列两项任务](条文补录1101.lean#L611) · [第 40 条 · 适用语境与选择办理](条文补录13801.lean#L215) · [第 41 条 · 健全或完善事项](条文补录1601.lean#L493) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 43 条 · 工作日数余量](条文补录001.lean#L1550) · [第 44 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 45 条 · 阶段义务](条文补录501.lean#L470) · [第 46 条 · 任一情形](条文补录001.lean#L1568) · [第 47 条 · 条件义务](条文补录401.lean#L951) · [第 48 条 · 前件合读与禁止行为](条文补录15301.lean#L353) · [第 49 条 · 条件许可行为](条文补录901.lean#L428) · [第 50 条 · 统筹推进职责核对](条文补录2801.lean#L299) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L729) · [第 52 条 · 单独分句中的履行义务](条文补录16401.lean#L245) · [第 53 条 · 会同职责核对](条文补录2801.lean#L312) · [第 54 条 · 会同办理](条文补录1201.lean#L429) · [第 55 条 · 并列义务](条文补录401.lean#L964) · [第 56 条 · 义务](行为规范002.lean#L52) · [第 57 条 · 义务](行为规范002.lean#L56) · [第 58 条 · 日数余量](条文补录001.lean#L1587) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 60 条 · 阶段义务](条文补录501.lean#L483) · [第 61 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 62 条 · 罚款区间](数值规则.lean#L398) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 64 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L45) · [第 65 条 · 分项释义同一对象核对](条文补录9201.lean#L86) · [第 66 条 · 何时开始施行](条文补录001.lean#L1601) |
| [青岛市实施《中华人民共和国烟草专卖法》办法](原文/青岛市实施《中华人民共和国烟草专卖法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904) | 19 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L155) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 3 条 · 直接负责事项](条文补录801.lean#L416) · [第 4 条 · 加强工作](条文补录1701.lean#L246) · [第 5 条 · 义务限定核对·依据或标准](条文补录10001.lean#L159) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 7 条 · 期限余量](数值规则.lean#L450) · [第 8 条 · 义务限定核对·依据或标准](条文补录10001.lean#L180) · [第 9 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L317) · [第 10 条 · 完整引文语境下的选择办理](条文补录17801.lean#L65) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 12 条 · 部门的职能领域与原文称谓](条文补录32102.lean#L24) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 16 条 · 罚款上限](条文补录101.lean#L580) · [第 17 条 · 罚款区间](条文补录001.lean#L1755) · [第 18 条 · 履职行为行政处分核对](条文补录3401.lean#L68) · [第 19 条 · 何时开始施行](条文补录14203.lean#L483) |
| [青岛市实施《中华人民共和国老年人权益保障法》若干规定](原文/青岛市实施《中华人民共和国老年人权益保障法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515) | 27 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L191) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 义务](行为规范001.lean#L88) · [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 并列两项任务](条文补录1101.lean#L663) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 7 条 · 并列义务](条文补录401.lean#L1016) · [第 8 条 · 义务与禁止](条文补录601.lean#L833) · [第 9 条 · 义务与禁止](条文补录601.lean#L846) · [第 10 条 · 鼓励事项](条文补录1501.lean#L530) · [第 11 条 · 义务](行为规范001.lean#L92) · [第 12 条 · 各级职责](条文补录701.lean#L196) · [第 13 条 · 层级履行核对](条文补录4701.lean#L118) · [第 14 条 · 支持事项](条文补录1501.lean#L544) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L558) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L172) · [第 17 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 18 条 · 义务](行为规范001.lean#L96) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L572) · [第 20 条 · 鼓励事项](条文补录1501.lean#L586) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 22 条 · 义务](行为规范001.lean#L100) · [第 23 条 · 分句条件义务](条文补录601.lean#L859) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 25 条 · 阶段义务](条文补录501.lean#L496) · [第 26 条 · 履职行为行政处分核对](条文补录3401.lean#L82) · [第 27 条 · 何时开始施行](条文补录14203.lean#L497) |
| [青岛市审计监督条例](原文/青岛市审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 在字限定与同案行为核对](条文补录8101.lean#L146) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 7 条 · 行使条件与完整事项](条文补录2101.lean#L181) · [第 8 条 · 义务](行为规范002.lean#L167) · [第 9 条 · 逐年办理](条文补录1201.lean#L468) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L264) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L147) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 13 条 · 义务](行为规范002.lean#L171) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 16 条 · 条件权利行使](条文补录901.lean#L467) · [第 17 条 · 权利行使逐份记录核对](条文补录9101.lean#L174) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 19 条 · 条件许可行为](条文补录901.lean#L480) · [第 20 条 · 可选事项正反记录核对](条文补录9701.lean#L512) · [第 21 条 · 期限余量](数值规则.lean#L464) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 23 条 · 触发事实下的义务记录](条文补录12301.lean#L81) · [第 24 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 26 条 · 义务限定核对·用途限定](条文补录10001.lean#L201) · [第 27 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 28 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 29 条 · 义务](行为规范002.lean#L175) · [第 30 条 · 义务](行为规范002.lean#L179) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L481) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 33 条 · 条件权利行使](条文补录901.lean#L493) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 35 条 · 义务](行为规范002.lean#L183) · [第 36 条 · 行使条件与完整事项](条文补录2101.lean#L194) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 38 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 39 条 · 行使条件与完整事项](条文补录2101.lean#L207) · [第 40 条 · 可选行为逐份记录核对](条文补录9101.lean#L192) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 42 条 · 义务](行为规范002.lean#L187) · [第 43 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 45 条 · 义务](行为规范002.lean#L191) · [第 46 条 · 义务](行为规范002.lean#L195) · [第 47 条 · 义务](行为规范002.lean#L199) · [第 48 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 49 条 · 条件义务](条文补录401.lean#L1029) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 51 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 52 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 55 条 · 何时开始施行](条文补录14203.lean#L511) |
| [青岛市建筑废弃物资源化利用条例](原文/青岛市建筑废弃物资源化利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域边界与适用事项比对](条文补录14820.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L235) · [第 7 条 · 义务](行为规范002.lean#L327) · [第 8 条 · 清单义务适用](条文补录2001.lean#L55) · [第 9 条 · 工作日数余量](条文补录001.lean#L2470) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 11 条 · 并列义务](条文补录401.lean#L1107) · [第 12 条 · 义务](行为规范002.lean#L331) · [第 13 条 · 两项禁止](条文补录601.lean#L911) · [第 14 条 · 公示公开要求](条文补录2401.lean#L154) · [第 15 条 · 并列三项任务](条文补录1101.lean#L689) · [第 16 条 · 鼓励事项](条文补录1501.lean#L614) · [第 17 条 · 义务](行为规范002.lean#L335) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [第 20 条 · 并列行为核对](条文补录2301.lean#L292) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 23 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 24 条 · 罚款区间](数值规则.lean#L524) · [第 25 条 · 何时开始施行](条文补录14203.lean#L570) |
| [青岛市志愿服务条例](原文/青岛市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L209) · [第 2 条 · 地域和事项](条文补录301.lean#L600) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 5 条 · 义务](行为规范001.lean#L107) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 8 条 · 可选行为及其限定核对](条文补录7601.lean#L412) · [第 9 条 · 主体许可行为](条文补录901.lean#L532) · [第 10 条 · 完整引文语境下的履行义务](条文补录17801.lean#L101) · [第 11 条 · 义务](行为规范001.lean#L111) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 13 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 14 条 · 逐项权利行使核对](条文补录7901.lean#L63) · [第 15 条 · 逐项履行和适用性核对](条文补录7901.lean#L81) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 18 条 · 适应关系核对](条文补录2701.lean#L272) · [第 19 条 · 可选事项正反记录核对](条文补录9701.lean#L532) · [第 20 条 · 义务](行为规范001.lean#L115) · [第 21 条 · 择一事由和适用性核对](条文补录7901.lean#L99) · [第 22 条 · 禁止](行为规范001.lean#L119) · [第 23 条 · 鼓励事项](条文补录1501.lean#L628) · [第 24 条 · 将字限定与同案行为核对](条文补录8101.lean#L176) · [第 25 条 · 对字限定与同案行为核对](条文补录8101.lean#L191) · [第 26 条 · 鼓励事项](条文补录1501.lean#L642) · [第 27 条 · 公示公开要求](条文补录2401.lean#L167) · [第 28 条 · 机构身份与应办事项记录](条文补录14812.lean#L82) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L242) · [第 30 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [第 32 条 · 何时开始施行](条文补录14203.lean#L584) |
| [青岛市执法责任制工作条例](原文/青岛市执法责任制工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [第 4 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 5 条 · 决定审批主体](条文补录2201.lean#L298) · [第 6 条 · 条件下的两项义务](条文补录601.lean#L963) · [第 7 条 · 义务](行为规范001.lean#L126) · [第 8 条 · 义务](行为规范001.lean#L130) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 10 条 · 制定编制主体](条文补录2201.lean#L311) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 14 条 · 主体许可行为](条文补录901.lean#L558) · [第 15 条 · 条件许可行为](条文补录901.lean#L571) · [第 16 条 · 参照依据与可比性记录](条文补录13501.lean#L106) · [第 17 条 · 何时开始施行](条文补录14203.lean#L615) |
| [青岛市控制吸烟条例](原文/青岛市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 办理管理主体](条文补录2201.lean#L324) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L584) · [第 5 条 · 义务](行为规范002.lean#L357) · [第 6 条 · 层级权限核对](条文补录14809.lean#L13) · [第 7 条 · 前件和对应事项之事实前提](条文补录19501.lean#L278) · [第 8 条 · 分项义务](条文补录301.lean#L672) · [第 9 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L96) · [第 10 条 · 禁止行为与对象同案核对](条文补录7601.lean#L444) · [第 11 条 · 指定主体实际经办的核对](条文补录14811.lean#L27) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 13 条 · 层级履行核对](条文补录4701.lean#L133) · [第 14 条 · 并列义务](条文补录401.lean#L1159) · [第 15 条 · 罚款区间](数值规则.lean#L550) · [第 16 条 · 何时开始施行](条文补录14203.lean#L632) |
| [青岛市旅游条例](原文/青岛市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和事项](条文补录301.lean#L729) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 4 条 · 加强工作](条文补录1701.lean#L311) · [第 5 条 · 义务](行为规范002.lean#L399) · [第 6 条 · 并列义务](条文补录401.lean#L1211) · [第 7 条 · 并列两项任务](条文补录1101.lean#L767) · [第 8 条 · 义务](行为规范002.lean#L403) · [第 9 条 · 义务](行为规范002.lean#L407) · [第 10 条 · 义务](行为规范002.lean#L411) · [第 11 条 · 义务](行为规范002.lean#L415) · [第 12 条 · 并列两项任务](条文补录1101.lean#L780) · [第 13 条 · 义务](行为规范002.lean#L419) · [第 14 条 · 并列四项任务](条文补录1101.lean#L793) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L194) · [第 16 条 · 义务](行为规范002.lean#L423) · [第 17 条 · 规定要求核对](条文补录1401.lean#L390) · [第 18 条 · 并列两项任务](条文补录1101.lean#L806) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 20 条 · 并列三项任务](条文补录1101.lean#L819) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 22 条 · 鼓励事项](条文补录1501.lean#L698) · [第 23 条 · 支持职责核对](条文补录2801.lean#L377) · [第 24 条 · 鼓励事项](条文补录1501.lean#L712) · [第 25 条 · 义务](行为规范002.lean#L427) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 27 条 · 并列两项任务](条文补录1101.lean#L832) · [第 28 条 · 鼓励事项](条文补录1501.lean#L726) · [第 29 条 · 并列两项任务](条文补录1101.lean#L845) · [第 30 条 · 加强工作](条文补录1701.lean#L324) · [第 31 条 · 同案履行及禁止核对](条文补录6001.lean#L310) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L1002) · [第 33 条 · 鼓励事项](条文补录1501.lean#L740) · [第 34 条 · 提前量](条文补录101.lean#L602) · [第 35 条 · 立即办理](条文补录1201.lean#L559) · [第 36 条 · 加强工作](条文补录1701.lean#L337) · [第 37 条 · 并列行为核对](条文补录2301.lean#L320) · [第 38 条 · 条件义务](条文补录401.lean#L1224) · [第 39 条 · 禁止事项正反记录核对](条文补录9701.lean#L592) · [第 40 条 · 按明文援引核对办理](条文补录15002.lean#L12) · [第 41 条 · 义务](行为规范002.lean#L431) · [第 42 条 · 义务](行为规范002.lean#L435) · [第 43 条 · 标准规范核对](条文补录1401.lean#L403) · [第 44 条 · 义务](行为规范002.lean#L439) · [第 45 条 · 义务](行为规范002.lean#L443) · [第 46 条 · 并列两项任务](条文补录1101.lean#L858) · [第 47 条 · 义务](行为规范002.lean#L447) · [第 48 条 · 推进职责核对](条文补录2801.lean#L390) · [第 49 条 · 条件义务](条文补录401.lean#L1237) · [第 50 条 · 适用语境与履行义务](条文补录13801.lean#L368) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 52 条 · 分项义务](条文补录301.lean#L745) · [第 53 条 · 义务](行为规范002.lean#L451) · [第 54 条 · 义务](行为规范002.lean#L455) · [第 55 条 · 单项政策用词核对](条文补录14816.lean#L29) · [第 56 条 · 职责分工事项](条文补录801.lean#L551) · [第 57 条 · 鼓励与支持事项](条文补录1501.lean#L754) · [第 58 条 · 并列五项任务](条文补录1101.lean#L871) · [第 59 条 · 义务](行为规范002.lean#L459) · [第 60 条 · 并列五项任务](条文补录1101.lean#L884) · [第 61 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 62 条 · 并列三项任务](条文补录1101.lean#L897) · [第 63 条 · 条件下的两项义务](条文补录601.lean#L1015) · [第 64 条 · 健全或完善事项](条文补录1601.lean#L649) · [第 65 条 · 分句条件义务](条文补录601.lean#L1028) · [第 66 条 · 义务](行为规范002.lean#L463) · [第 67 条 · 义务](行为规范002.lean#L467) · [第 68 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 69 条 · 罚款区间](条文补录002.lean#L60) · [第 70 条 · 罚款区间](条文补录002.lean#L74) · [第 71 条 · 刑事责任分支](条文补录1001.lean#L546) · [72](施行日期.lean#L1) |
| [青岛市机动车驾驶员培训管理条例](原文/青岛市机动车驾驶员培训管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L177) · [第 3 条 · 直接负责事项](条文补录801.lean#L581) · [第 4 条 · 义务](行为规范002.lean#L512) · [第 5 条 · 并列原则核对](条文补录1401.lean#L429) · [第 6 条 · 义务](行为规范002.lean#L516) · [第 7 条 · 批准或同意等前提](条文补录501.lean#L535) · [第 8 条 · 全部条件](条文补录002.lean#L244) · [第 9 条 · 向字限定与同案行为核对](条文补录8101.lean#L206) · [第 10 条 · 义务](行为规范002.lean#L520) · [第 11 条 · 期限余量](数值规则.lean#L595) · [第 12 条 · 日数余量](条文补录002.lean#L261) · [第 13 条 · 条件义务](条文补录401.lean#L1315) · [第 14 条 · 并列行为核对](条文补录2301.lean#L334) · [第 15 条 · 条件义务](条文补录401.lean#L1328) · [第 16 条 · 条件义务](条文补录401.lean#L1341) · [第 17 条 · 义务](行为规范002.lean#L524) · [第 18 条 · 义务](行为规范002.lean#L528) · [第 19 条 · 义务](行为规范002.lean#L532) · [第 20 条 · 义务](行为规范002.lean#L536) · [第 21 条 · 数量上限](条文补录101.lean#L651) · [第 22 条 · 规定要求核对](条文补录1401.lean#L442) · [第 23 条 · 义务](行为规范002.lean#L540) · [第 24 条 · 规定要求核对](条文补录1401.lean#L455) · [第 25 条 · 义务](行为规范002.lean#L544) · [第 26 条 · 义务](行为规范002.lean#L548) · [第 27 条 · 义务](行为规范002.lean#L552) · [第 28 条 · 逐项履行和适用性核对](条文补录7901.lean#L116) · [第 29 条 · 并列义务](条文补录401.lean#L1354) · [第 30 条 · 义务](行为规范002.lean#L556) · [第 31 条 · 分句条件义务](条文补录601.lean#L1054) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L585) · [第 34 条 · 义务](行为规范002.lean#L560) · [第 35 条 · 义务与禁止](条文补录601.lean#L1067) · [第 36 条 · 并列行为核对](条文补录2301.lean#L348) · [第 37 条 · 义务](行为规范002.lean#L564) · [第 38 条 · 义务](行为规范002.lean#L568) · [第 39 条 · 工作日数余量](条文补录002.lean#L276) · [第 40 条 · 完整前件与适用依据分支](条文补录13201.lean#L130) · [第 41 条 · 罚款区间](条文补录002.lean#L289) · [第 42 条 · 罚款区间](条文补录002.lean#L302) · [第 43 条 · 罚款区间](条文补录002.lean#L315) · [第 44 条 · 罚款区间](条文补录002.lean#L332) · [第 45 条 · 罚款区间](条文补录002.lean#L354) · [第 46 条 · 罚款区间](条文补录002.lean#L371) · [第 47 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 48 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 50 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 51 条 · 何时开始施行](条文补录14203.lean#L660) |
| [青岛市森林防火条例](原文/青岛市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L192) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 义务](行为规范001.lean#L148) · [第 5 条 · 义务](行为规范001.lean#L152) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 8 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 9 条 · 同句分段核对义务与义务](条文补录14813.lean#L30) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 11 条 · 分项义务](条文补录301.lean#L768) · [第 12 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L31) · [第 13 条 · 义务](行为规范001.lean#L156) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L1080) · [第 15 条 · 义务](行为规范001.lean#L160) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 17 条 · 分项义务](条文补录301.lean#L789) · [第 18 条 · 并列行为核对](条文补录2301.lean#L404) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 22 条 · 分句条件义务](条文补录601.lean#L1093) · [第 23 条 · 同句分段核对义务与禁止](条文补录14813.lean#L48) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L1106) · [第 25 条 · 立即办理](条文补录1201.lean#L598) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 27 条 · 阶段义务](条文补录501.lean#L548) · [第 28 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 29 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 31 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 32 条 · 何时开始施行](条文补录14203.lean#L688) |
| [青岛市民用建筑节能条例](原文/青岛市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850) | 43 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 地域和事项](条文补录301.lean#L809) · [第 4 条 · 直接负责事项](条文补录801.lean#L611) · [第 5 条 · 并列原则核对](条文补录1401.lean#L468) · [第 6 条 · 会同办理](条文补录1201.lean#L663) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 8 条 · 完整前件与可选分支](条文补录14804.lean#L11) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L107) · [第 10 条 · 义务](行为规范002.lean#L602) · [第 11 条 · 义务](行为规范002.lean#L606) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 15 条 · 分句条件义务](条文补录601.lean#L1132) · [第 16 条 · 配套多阶段核对](条文补录5601.lean#L50) · [第 17 条 · 分句条件义务](条文补录601.lean#L1145) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 19 条 · 会同分工核对](条文补录4401.lean#L92) · [第 20 条 · 列举条件择一核对](条文补录4201.lean#L165) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L325) · [第 22 条 · 与字限定与同案行为核对](条文补录8101.lean#L236) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 24 条 · 制定编制主体](条文补录2201.lean#L350) · [第 25 条 · 并列三项任务](条文补录1101.lean#L936) · [第 26 条 · 义务](行为规范002.lean#L610) · [第 27 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 28 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 30 条 · 义务](行为规范002.lean#L614) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L368) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 33 条 · 并列行为核对](条文补录2301.lean#L446) · [第 34 条 · 另有约定例外核对](条文补录8001.lean#L191) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 36 条 · 行动与明示依据核对](条文补录2501.lean#L312) · [第 37 条 · 义务](行为规范002.lean#L618) · [第 38 条 · 周期办理](条文补录1201.lean#L676) · [第 39 条 · 义务](行为规范002.lean#L622) · [第 40 条 · 罚款区间](数值规则.lean#L626) · [第 41 条 · 法律法规转致](条文补录1001.lean#L585) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 43 条 · 何时开始施行](条文补录14203.lean#L716) |
| [青岛市气象灾害防御条例](原文/青岛市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d) | 42 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 并列三项任务](条文补录1101.lean#L949) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 6 条 · 村居委员会职责](条文补录701.lean#L261) · [第 7 条 · 义务](行为规范002.lean#L629) · [第 8 条 · 并列两项任务](条文补录1101.lean#L962) · [第 9 条 · 组织职责核对](条文补录2801.lean#L416) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 11 条 · 义务](行为规范002.lean#L633) · [第 12 条 · 加强工作](条文补录1701.lean#L350) · [第 13 条 · 组织职责核对](条文补录2801.lean#L429) · [第 14 条 · 义务](行为规范002.lean#L637) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 16 条 · 会同办理](条文补录1201.lean#L689) · [第 17 条 · 各级职责](条文补录701.lean#L274) · [第 18 条 · 层级履行核对](条文补录4701.lean#L253) · [第 19 条 · 条件义务](条文补录401.lean#L1380) · [第 20 条 · 条件义务](条文补录401.lean#L1393) · [第 21 条 · 义务](行为规范002.lean#L641) · [第 22 条 · 义务](行为规范002.lean#L645) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L442) · [第 24 条 · 分句条件义务](条文补录601.lean#L1158) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 26 条 · 层级履行核对](条文补录4701.lean#L268) · [第 27 条 · 阶段义务](条文补录501.lean#L574) · [第 28 条 · 及时办理](条文补录1201.lean#L702) · [第 29 条 · 及时办理](条文补录1201.lean#L715) · [第 30 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L28) · [第 31 条 · 义务](行为规范002.lean#L649) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 35 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 37 条 · 并列行为核对](条文补录2301.lean#L460) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L126) · [第 39 条 · 罚款上限](条文补录101.lean#L663) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 42 条 · 何时开始施行](条文补录002.lean#L404) |
| [青岛市浮山森林公园和太平山中央公园保护管理条例](原文/青岛市浮山森林公园和太平山中央公园保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L147) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 4 条 · 并列原则核对](条文补录1401.lean#L481) · [第 5 条 · 义务](行为规范002.lean#L667) · [第 6 条 · 直接负责事项](条文补录801.lean#L626) · [第 7 条 · 明示办理依据核对](条文补录6301.lean#L138) · [第 8 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 9 条 · 义务](行为规范002.lean#L671) · [第 10 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L113) · [第 11 条 · 办理程度核对](条文补录2501.lean#L325) · [第 12 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 13 条 · 直接禁止行为](条文补录14819.lean#L13) · [第 14 条 · 阶段义务](条文补录501.lean#L626) · [第 15 条 · 数量下限](条文补录101.lean#L690) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L338) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 19 条 · 层级权限核对](条文补录4701.lean#L283) · [第 20 条 · 义务](行为规范002.lean#L675) · [第 21 条 · 义务](行为规范002.lean#L679) · [第 22 条 · 义务](行为规范002.lean#L683) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 24 条 · 义务](行为规范002.lean#L687) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 26 条 · 直接禁止行为](条文补录14819.lean#L26) · [第 27 条 · 禁止行为](条文补录002.lean#L433) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L792) · [第 29 条 · 义务](行为规范002.lean#L691) · [第 30 条 · 会同办理](条文补录1201.lean#L754) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L311) · [第 32 条 · 加强工作](条文补录1701.lean#L363) · [第 33 条 · 义务](行为规范002.lean#L695) · [第 34 条 · 义务](行为规范002.lean#L699) · [第 35 条 · 阶段义务](条文补录501.lean#L639) · [第 36 条 · 并列义务](条文补录401.lean#L1432) · [第 37 条 · 并列行为核对](条文补录2301.lean#L488) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 39 条 · 禁止行为](条文补录002.lean#L454) · [第 40 条 · 会同办理](条文补录1201.lean#L767) · [第 41 条 · 及时办理](条文补录1201.lean#L780) · [第 42 条 · 有外部责任规定时转引](条文补录10501.lean#L164) · [第 43 条 · 罚款区间](数值规则.lean#L653) · [第 44 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 45 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 47 条 · 义务](行为规范002.lean#L703) · [第 48 条 · 何时开始施行](条文补录002.lean#L476) |
| [青岛市海洋经济促进条例](原文/青岛市海洋经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L546) · [第 4 条 · 并列三项任务](条文补录1101.lean#L1014) · [第 5 条 · 职责分工事项](条文补录801.lean#L686) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L272) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 8 条 · 鼓励事项](条文补录1501.lean#L852) · [第 9 条 · 义务](行为规范002.lean#L806) · [第 10 条 · 义务](行为规范002.lean#L810) · [第 11 条 · 并列五项任务](条文补录1101.lean#L1027) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 13 条 · 义务](行为规范002.lean#L814) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 16 条 · 义务](行为规范002.lean#L818) · [第 17 条 · 义务](行为规范002.lean#L822) · [第 18 条 · 义务](行为规范002.lean#L826) · [第 19 条 · 义务](行为规范002.lean#L830) · [第 20 条 · 并列四项任务](条文补录1101.lean#L1053) · [第 21 条 · 并列三项任务](条文补录1101.lean#L1066) · [第 22 条 · 并列三项任务](条文补录1101.lean#L1079) · [第 23 条 · 推动职责核对](条文补录2801.lean#L507) · [第 24 条 · 层级履行核对](条文补录4701.lean#L298) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L883) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1092) · [第 29 条 · 加强工作](条文补录1701.lean#L402) · [第 30 条 · 健全或完善事项](条文补录1601.lean#L896) · [第 31 条 · 并列三项任务](条文补录1101.lean#L1105) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 33 条 · 并列三项任务](条文补录1101.lean#L1131) · [第 34 条 · 协同职责核对](条文补录2801.lean#L520) · [第 35 条 · 义务](行为规范002.lean#L834) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 37 条 · 义务](行为规范002.lean#L838) · [第 38 条 · 并列三项任务](条文补录1101.lean#L1144) · [第 39 条 · 义务](行为规范002.lean#L842) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 41 条 · 层级履行核对](条文补录4701.lean#L313) · [第 42 条 · 层级履行核对](条文补录4701.lean#L328) · [第 43 条 · 并列两项任务](条文补录1101.lean#L1157) · [第 44 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 45 条 · 并列三项任务](条文补录1101.lean#L1170) · [第 46 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 47 条 · 并列三项任务](条文补录1101.lean#L1196) · [第 48 条 · 并列三项任务](条文补录1101.lean#L1209) · [第 49 条 · 义务](行为规范002.lean#L846) · [第 50 条 · 并列两项任务](条文补录1101.lean#L1222) · [第 51 条 · 健全或完善事项](条文补录1601.lean#L909) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 53 条 · 并列三项任务](条文补录1101.lean#L1235) · [第 54 条 · 建立与健全事项](条文补录1601.lean#L922) · [第 55 条 · 何时开始施行](条文补录002.lean#L660) |
| [青岛市燃气管理条例](原文/青岛市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L935) · [第 4 条 · 直接负责事项](条文补录801.lean#L701) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1248) · [第 6 条 · 义务](行为规范002.lean#L853) · [第 7 条 · 阶段义务](条文补录501.lean#L665) · [第 8 条 · 义务](行为规范002.lean#L857) · [第 9 条 · 明确事项核对](条文补录3001.lean#L103) · [第 10 条 · 普遍禁止](条文补录701.lean#L300) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 12 条 · 条件禁止](条文补录401.lean#L1562) · [第 13 条 · 并列四项任务](条文补录1101.lean#L1261) · [第 14 条 · 义务](行为规范002.lean#L861) · [第 15 条 · 条件许可行为](条文补录901.lean#L623) · [第 16 条 · 义务](行为规范002.lean#L865) · [第 17 条 · 义务](行为规范002.lean#L869) · [第 18 条 · 义务](行为规范002.lean#L873) · [第 19 条 · 分项禁止](条文补录301.lean#L926) · [第 20 条 · 义务](行为规范002.lean#L877) · [第 21 条 · 义务](行为规范002.lean#L881) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 23 条 · 义务](行为规范002.lean#L885) · [第 24 条 · 条件义务](条文补录401.lean#L1575) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L620) · [第 26 条 · 期限余量](数值规则.lean#L720) · [第 27 条 · 阶段义务](条文补录501.lean#L678) · [第 28 条 · 义务](行为规范002.lean#L889) · [第 29 条 · 条件义务](条文补录401.lean#L1588) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L470) · [第 31 条 · 分项禁止](条文补录301.lean#L952) · [第 32 条 · 义务](行为规范002.lean#L893) · [第 33 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L79) · [第 34 条 · 两项禁止](条文补录601.lean#L1275) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 36 条 · 首项核对明列禁止](条文补录17501.lean#L117) · [第 37 条 · 首项核对办理要求](条文补录17501.lean#L138) · [第 38 条 · 阶段义务](条文补录501.lean#L691) · [第 39 条 · 制定文件](条文补录1601.lean#L948) · [第 40 条 · 义务](行为规范002.lean#L897) · [第 41 条 · 立即办理](条文补录1201.lean#L845) · [第 42 条 · 义务](行为规范002.lean#L901) · [第 43 条 · 义务](行为规范002.lean#L905) · [第 44 条 · 适用语境与选择办理](条文补录13801.lean#L487) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 46 条 · 义务](行为规范002.lean#L909) · [第 47 条 · 组织实施主体](条文补录2201.lean#L441) · [第 48 条 · 完整前件与适用依据分支](条文补录13201.lean#L198) · [第 49 条 · 罚款区间](条文补录002.lean#L673) · [第 50 条 · 罚款区间](条文补录002.lean#L686) · [第 51 条 · 罚款区间](条文补录002.lean#L699) · [第 52 条 · 罚款区间](条文补录002.lean#L712) · [第 53 条 · 罚款区间](条文补录002.lean#L725) · [第 54 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 55 条 · 释义及其明列示例核对](条文补录9201.lean#L161) · [第 56 条 · 何时开始施行](条文补录14203.lean#L786) |
| [青岛市物业管理条例](原文/青岛市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5) | 92 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L977) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L46) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L961) · [第 5 条 · 直接负责事项](条文补录801.lean#L716) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 10 条 · 条件许可行为](条文补录901.lean#L636) · [第 11 条 · 日数余量](条文补录002.lean#L738) · [第 12 条 · 向字限定与同案行为核对](条文补录8101.lean#L251) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 14 条 · 清单义务适用](条文补录2001.lean#L97) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L636) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L389) · [第 17 条 · 逐项权利核对](条文补录4301.lean#L92) · [第 18 条 · 分项义务](条文补录301.lean#L995) · [第 19 条 · 明示前提的承办核对](条文补录10601.lean#L80) · [第 20 条 · 列举条件择一核对](条文补录4201.lean#L193) · [第 21 条 · 日数余量](条文补录002.lean#L752) · [第 22 条 · 日数余量](条文补录002.lean#L767) · [第 23 条 · 日数余量](条文补录002.lean#L785) · [第 24 条 · 组织职责核对](条文补录2801.lean#L533) · [第 25 条 · 条件许可行为](条文补录901.lean#L649) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 27 条 · 阶段义务](条文补录501.lean#L704) · [第 28 条 · 村居委员会职责](条文补录701.lean#L313) · [第 29 条 · 列举事项的分项归属](条文补录12801.lean#L182) · [第 30 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 31 条 · 日数余量](条文补录002.lean#L805) · [第 32 条 · 分项义务](条文补录301.lean#L1017) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 34 条 · 数量上限](条文补录101.lean#L718) · [第 35 条 · 日数余量](条文补录002.lean#L821) · [第 36 条 · 期限余量](数值规则.lean#L733) · [第 37 条 · 日数余量](条文补录002.lean#L834) · [第 38 条 · 禁止行为](条文补录002.lean#L847) · [第 39 条 · 择一事由和适用性核对](条文补录7901.lean#L170) · [第 40 条 · 条件许可行为](条文补录901.lean#L662) · [第 41 条 · 指定事件之前的办理记录](条文补录13601.lean#L26) · [第 42 条 · 义务](行为规范002.lean#L916) · [第 43 条 · 日数余量](条文补录002.lean#L866) · [第 44 条 · 义务](行为规范002.lean#L920) · [第 45 条 · 义务](行为规范002.lean#L924) · [第 46 条 · 义务](行为规范002.lean#L928) · [第 47 条 · 义务](行为规范002.lean#L932) · [第 48 条 · 日数余量](条文补录002.lean#L881) · [第 49 条 · 按项核对办理要求](条文补录9301.lean#L488) · [第 50 条 · 办理管理主体](条文补录2201.lean#L454) · [第 51 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L147) · [第 52 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 53 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L48) · [第 54 条 · 日数余量](条文补录002.lean#L895) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 56 条 · 条件下的义务与禁止](条文补录601.lean#L1288) · [第 57 条 · 及时办理](条文补录1201.lean#L858) · [第 58 条 · 行动合法性核对](条文补录2501.lean#L429) · [第 59 条 · 在字限定与同案行为核对](条文补录8101.lean#L266) · [第 60 条 · 禁止行为](条文补录002.lean#L910) · [第 61 条 · 擅自行为限制](条文补录1301.lean#L715) · [第 62 条 · 义务](行为规范002.lean#L936) · [第 63 条 · 另有约定例外核对](条文补录8001.lean#L236) · [第 64 条 · 提前量](条文补录101.lean#L730) · [第 65 条 · 分句条件义务](条文补录601.lean#L1301) · [第 66 条 · 两项禁止](条文补录601.lean#L1314) · [第 67 条 · 数量上限](条文补录101.lean#L742) · [第 68 条 · 并列两项任务](条文补录1101.lean#L1274) · [第 69 条 · 条件履责分支核对](条文补录3701.lean#L320) · [第 70 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 71 条 · 义务和义务分句分别核对](条文补录10301.lean#L92) · [第 72 条 · 督促职责核对](条文补录2801.lean#L546) · [第 73 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 74 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 75 条 · 条件义务](条文补录401.lean#L1601) · [第 76 条 · 条件禁止](条文补录401.lean#L1614) · [第 77 条 · 并列义务](条文补录401.lean#L1627) · [第 78 条 · 条件许可行为](条文补录901.lean#L675) · [第 79 条 · 阶段义务](条文补录501.lean#L717) · [第 80 条 · 组织实施主体](条文补录2201.lean#L467) · [第 81 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 82 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 83 条 · 阶段义务](条文补录501.lean#L730) · [第 84 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L48) · [第 85 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 86 条 · 罚款区间](条文补录002.lean#L927) · [第 87 条 · 罚款区间](条文补录002.lean#L942) · [第 88 条 · 罚款区间](条文补录002.lean#L955) · [第 89 条 · 列举情形择一核对](条文补录4201.lean#L207) · [第 90 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 91 条 · 数量下限](条文补录101.lean#L755) · [第 92 条 · 何时开始施行](条文补录14203.lean#L800) |
| [青岛市禁止焚烧抛撒丧葬祭奠物品规定](原文/青岛市禁止焚烧抛撒丧葬祭奠物品规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059) | 12 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L656) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 3 条 · 适用语境与选择办理](条文补录13801.lean#L504) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1287) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 6 条 · 条件义务](条文补录401.lean#L1640) · [第 7 条 · 倍数罚款](条文补录101.lean#L779) · [第 8 条 · 罚款区间](数值规则.lean#L759) · [第 9 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 10 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [第 11 条 · 并列义务](条文补录401.lean#L1653) · [第 12 条 · 何时开始施行](条文补录14203.lean#L828) |
| [青岛市科技创新促进条例](原文/青岛市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81) | 71 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L222) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 4 条 · 加强工作](条文补录1701.lean#L428) · [第 5 条 · 直接负责事项](条文补录801.lean#L761) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1000) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 8 条 · 义务](行为规范002.lean#L989) · [第 9 条 · 鼓励事项](条文补录1501.lean#L866) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L298) · [第 11 条 · 义务](行为规范002.lean#L993) · [第 12 条 · 鼓励事项](条文补录1501.lean#L880) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 18 条 · 并列依据核对](条文补录2301.lean#L544) · [第 19 条 · 条件许可行为](条文补录901.lean#L701) · [第 20 条 · 加强工作](条文补录1701.lean#L441) · [第 21 条 · 另有规定例外核对](条文补录8001.lean#L251) · [第 22 条 · 并列义务](条文补录401.lean#L1666) · [第 23 条 · 并列两项任务](条文补录1101.lean#L1365) · [第 24 条 · 引导职责核对](条文补录2801.lean#L559) · [第 25 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 26 条 · 并列三项任务](条文补录1101.lean#L1378) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 29 条 · 支持事项](条文补录1501.lean#L894) · [第 30 条 · 支持事项](条文补录1501.lean#L908) · [第 31 条 · 义务](行为规范002.lean#L997) · [第 32 条 · 鼓励事项](条文补录1501.lean#L922) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 34 条 · 义务](行为规范002.lean#L1001) · [第 35 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 36 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 37 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 38 条 · 并列三项任务](条文补录1101.lean#L1404) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 40 条 · 层级履行核对](条文补录4701.lean#L373) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1417) · [第 42 条 · 义务](行为规范002.lean#L1005) · [第 43 条 · 鼓励事项](条文补录1501.lean#L936) · [第 44 条 · 条件许可行为](条文补录901.lean#L714) · [第 45 条 · 义务](行为规范002.lean#L1009) · [第 46 条 · 层级履行核对](条文补录4701.lean#L388) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L1013) · [第 50 条 · 并列三项任务](条文补录1101.lean#L1430) · [第 51 条 · 义务](行为规范002.lean#L1013) · [第 52 条 · 义务](行为规范002.lean#L1017) · [第 53 条 · 并列三项任务](条文补录1101.lean#L1443) · [第 54 条 · 义务](行为规范002.lean#L1021) · [第 55 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L88) · [第 56 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 57 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 58 条 · 并列两项任务](条文补录1101.lean#L1456) · [第 59 条 · 义务](行为规范002.lean#L1025) · [第 60 条 · 建立与健全事项](条文补录1601.lean#L1026) · [第 61 条 · 义务](行为规范002.lean#L1029) · [第 62 条 · 义务](行为规范002.lean#L1033) · [第 63 条 · 并列两项任务](条文补录1101.lean#L1469) · [第 64 条 · 义务](行为规范002.lean#L1037) · [第 65 条 · 健全或完善事项](条文补录1601.lean#L1039) · [第 66 条 · 义务](行为规范002.lean#L1041) · [第 67 条 · 义务](行为规范002.lean#L1045) · [第 68 条 · 加强工作](条文补录1701.lean#L454) · [第 69 条 · 义务](行为规范002.lean#L1049) · [第 70 条 · 前件和对应事项之事实前提](条文补录19501.lean#L422) · [第 71 条 · 何时开始施行](条文补录002.lean#L986) |
| [青岛市税收征收协助条例](原文/青岛市税收征收协助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录301.lean#L1068) · [第 3 条 · 并列三项任务](条文补录1101.lean#L1482) · [第 4 条 · 组织活动](条文补录1701.lean#L467) · [第 5 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 6 条 · 义务](行为规范001.lean#L194) · [第 7 条 · 阶段义务](条文补录501.lean#L743) · [第 8 条 · 分句条件义务](条文补录601.lean#L1340) · [第 9 条 · 分句条件义务](条文补录601.lean#L1353) · [第 10 条 · 阶段义务](条文补录501.lean#L756) · [第 11 条 · 阶段义务](条文补录501.lean#L769) · [第 12 条 · 阶段义务](条文补录501.lean#L782) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L334) · [第 14 条 · 条件义务](条文补录401.lean#L1679) · [第 15 条 · 义务](行为规范001.lean#L198) · [第 16 条 · 阶段义务](条文补录501.lean#L795) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 18 条 · 义务](行为规范001.lean#L202) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 20 条 · 何时开始施行](条文补录14203.lean#L842) |
| [青岛市突发事件应对条例](原文/青岛市突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea) | 49 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1084) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 4 条 · 明示工作方针与协调关系](条文补录25101.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L776) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 8 条 · 并列两项任务](条文补录1101.lean#L1495) · [第 9 条 · 健全或完善事项](条文补录1601.lean#L1052) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L311) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 16 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 17 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 18 条 · 条件义务](条文补录401.lean#L1692) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L1078) · [第 20 条 · 首项核对列明范围](条文补录17501.lean#L180) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 22 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 24 条 · 并列三项任务](条文补录1101.lean#L1508) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 26 条 · 立即办理](条文补录1201.lean#L871) · [第 27 条 · 条件义务](条文补录401.lean#L1705) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 29 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L51) · [第 30 条 · 前件合读与选择办理](条文补录15301.lean#L875) · [第 31 条 · 公示公开要求](条文补录2401.lean#L206) · [第 32 条 · 分句条件义务](条文补录601.lean#L1366) · [第 33 条 · 条件义务](条文补录401.lean#L1718) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 36 条 · 分句条件义务](条文补录601.lean#L1379) · [第 37 条 · 立即办理](条文补录1201.lean#L884) · [第 38 条 · 立即办理](条文补录1201.lean#L897) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L1392) · [第 40 条 · 普遍禁止](条文补录701.lean#L326) · [第 41 条 · 及时办理](条文补录1201.lean#L910) · [第 42 条 · 根据实际情况办理](条文补录1801.lean#L350) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L266) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 45 条 · 处分对象与直接责任核对](条文补录8701.lean#L91) · [第 46 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 47 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L181) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L1405) · [第 49 条 · 何时开始施行](条文补录002.lean#L999) |
| [青岛市违法建设治理条例](原文/青岛市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 另有规定例外核对](条文补录8001.lean#L281) · [第 4 条 · 并列原则核对](条文补录1401.lean#L585) · [第 5 条 · 直接负责事项](条文补录801.lean#L836) · [第 6 条 · 职责分工事项](条文补录801.lean#L851) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 8 条 · 并列行为核对](条文补录2301.lean#L600) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 10 条 · 适用语境与行使权利](条文补录13801.lean#L521) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L1195) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L1208) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L716) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L441) · [第 17 条 · 分句条件义务](条文补录601.lean#L1574) · [第 18 条 · 工作日数余量](条文补录002.lean#L1227) · [第 19 条 · 义务](行为规范003.lean#L129) · [第 20 条 · 任一情形](条文补录002.lean#L1247) · [第 21 条 · 任一情形](条文补录002.lean#L1263) · [第 22 条 · 列举情形之一](条文补录301.lean#L1195) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 24 条 · 条件许可行为](条文补录901.lean#L805) · [第 25 条 · 工作日数余量](条文补录002.lean#L1283) · [第 26 条 · 条件义务](条文补录402.lean#L28) · [第 27 条 · 数量下限](条文补录101.lean#L808) · [第 28 条 · 阶段义务](条文补录501.lean#L821) · [第 29 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L1587) · [第 31 条 · 另有规定例外核对](条文补录8001.lean#L296) · [第 32 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 33 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 34 条 · 公示公开要求](条文补录2401.lean#L232) · [第 35 条 · 义务](行为规范003.lean#L133) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L209) · [第 37 条 · 罚款区间](数值规则.lean#L852) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L124) · [第 40 条 · 法律法规转致](条文补录1001.lean#L832) · [第 41 条 · 条件履责分支核对](条文补录3701.lean#L376) · [第 42 条 · 何时开始施行](条文补录002.lean#L1296) |
| [青岛市金融发展促进条例](原文/青岛市金融发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 3 条 · 并列义务](条文补录402.lean#L41) · [第 4 条 · 职责分工事项](条文补录801.lean#L866) · [第 5 条 · 义务](行为规范001.lean#L209) · [第 6 条 · 义务](行为规范001.lean#L213) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1573) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1048) · [第 10 条 · 并列义务](条文补录402.lean#L54) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 15 条 · 义务](行为规范001.lean#L217) · [第 16 条 · 实际情况和需要核对](条文补录7401.lean#L266) · [第 17 条 · 配合职责核对](条文补录2801.lean#L637) · [第 18 条 · 并列行为核对](条文补录2301.lean#L614) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 20 条 · 并列四项任务](条文补录1101.lean#L1586) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L1062) · [第 23 条 · 层级履行核对](条文补录4701.lean#L418) · [第 24 条 · 阶段义务](条文补录501.lean#L834) · [第 25 条 · 层级履行核对](条文补录4701.lean#L433) · [第 26 条 · 并列四项任务](条文补录1101.lean#L1599) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 29 条 · 并列四项任务](条文补录1101.lean#L1612) · [第 30 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L32) · [第 31 条 · 义务](行为规范001.lean#L221) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L1076) · [第 33 条 · 明示途径核对](条文补录2701.lean#L454) · [第 34 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 35 条 · 何时开始施行](条文补录14203.lean#L915) |
| [青岛市饮用水水源保护条例](原文/青岛市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 地域和事项](条文补录301.lean#L1275) · [第 3 条 · 各级职责](条文补录701.lean#L378) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1221) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1234) · [第 6 条 · 直接负责事项](条文补录801.lean#L896) · [第 7 条 · 村居委员会职责](条文补录701.lean#L391) · [第 8 条 · 义务](行为规范003.lean#L166) · [第 9 条 · 社会公开](条文补录1201.lean#L1014) · [第 10 条 · 层级履行核对](条文补录4701.lean#L493) · [第 11 条 · 转引依据与办理记录](条文补录13501.lean#L138) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L732) · [第 13 条 · 依规办理核对](条文补录3801.lean#L222) · [第 14 条 · 会同分工核对](条文补录4401.lean#L108) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L767) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 18 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L113) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L1037) · [第 20 条 · 禁止行为](条文补录002.lean#L1328) · [第 21 条 · 禁止行为](条文补录002.lean#L1349) · [第 22 条 · 禁止行为](条文补录002.lean#L1372) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 24 条 · 禁止行为](条文补录002.lean#L1391) · [第 25 条 · 规定要求核对](条文补录1401.lean#L624) · [第 26 条 · 条件义务](条文补录402.lean#L106) · [第 27 条 · 义务](行为规范003.lean#L170) · [第 28 条 · 层级履行核对](条文补录4701.lean#L508) · [第 29 条 · 办理程度核对](条文补录2501.lean#L481) · [第 30 条 · 条件义务](条文补录402.lean#L119) · [第 31 条 · 层级履行核对](条文补录4701.lean#L523) · [第 32 条 · 并列行为核对](条文补录2301.lean#L656) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L467) · [第 34 条 · 阶段义务](条文补录501.lean#L886) · [第 35 条 · 并列行为核对](条文补录2301.lean#L670) · [第 36 条 · 组织活动](条文补录1701.lean#L545) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1639) · [第 39 条 · 有外部责任规定时转引](条文补录10501.lean#L240) · [第 40 条 · 罚款区间](条文补录002.lean#L1408) · [第 41 条 · 罚款区间](条文补录002.lean#L1421) · [第 42 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 43 条 · 罚款区间](数值规则.lean#L878) · [第 44 条 · 罚款区间](条文补录002.lean#L1434) · [第 45 条 · 处理依据转引核对](条文补录13701.lean#L173) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 47 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 48 条 · 何时开始施行](条文补录14203.lean#L974) |
| [青岛市森林公园管理条例](原文/青岛市森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfd4162a5d19) | 待核 | [原文第 49 行](原文/青岛市森林公园管理条例.md?plain=1#L49) · [节选 · 适用范围](条文节选.lean#L8) |
| [青岛市海上交通安全条例](原文/青岛市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848dd7807e0) | 待核 | [原文第 316 行](原文/青岛市海上交通安全条例.md?plain=1#L316) · [节选 · 行为要求](条文节选.lean#L28) |
