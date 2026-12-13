# 蚌埠市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 21 件**　共归档 21 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 728 / 728 个可计条号，其中 707 条涉及具体规则，另有 21 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [蚌埠市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413)

施行日 2016-06-01。

> 第一条　根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本规定。

[第 1 条 · 制定依据 · 查看 Lean 形式化](蚌埠市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。列举原文明示的两部制定依据。 -/
inductive LegislativeBasisCase where
  | legislationLaw | localOrganizationLaw | civilCode

def LegislativeBasisMatches : LegislativeBasisCase → Bool
  | .legislationLaw => true
  | .localOrganizationLaw => true
  | .civilCode => false

theorem LegislativeBasisListedCase : LegislativeBasisMatches .legislationLaw = true := by decide

example : LegislativeBasisMatches .localOrganizationLaw = true := by decide
example : LegislativeBasisMatches .civilCode = false := by decide
```

</details>

> 第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动。

[第 2 条 · 活动适用范围 · 查看 Lean 形式化](蚌埠市人民代表大会及其常务委员会立法程序规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动适用范围。市人大及其常委会的法规制定、修改、解释和废止属于适用范围。 -/
inductive LegislativeScopeCase where
  | enact | amend | interpret | repeal | enforce

def LegislativeScopeMatches : LegislativeScopeCase → Bool
  | .enact => true
  | .amend => true
  | .interpret => true
  | .repeal => true
  | .enforce => false

theorem LegislativeScopeListedCase : LegislativeScopeMatches .enact = true := by decide

example : LegislativeScopeMatches .repeal = true := by decide
example : LegislativeScopeMatches .enforce = false := by decide
```

</details>

> 第十八条　对拟提请常务委员会审议的法规案，有关的专门委员会或者工作委员会应当就立法的必要性、可行性和合法性，立法条件是否成熟、立法内容是否科学合理，进行审查，提出意见，向主任会议报告。

[第 18 条 · 法规案前置审查 · 查看 Lean 形式化](蚌埠市人民代表大会及其常务委员会立法程序规定.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规案前置审查。审查涵盖必要性、可行性、合法性、条件成熟度及内容科学合理性。 -/
inductive CommitteeReviewCase where
  | necessity | feasibility | legality | readiness | soundness | publication

def CommitteeReviewMatches : CommitteeReviewCase → Bool
  | .necessity => true
  | .feasibility => true
  | .legality => true
  | .readiness => true
  | .soundness => true
  | .publication => false

theorem CommitteeReviewListedCase : CommitteeReviewMatches .necessity = true := by decide

example : CommitteeReviewMatches .soundness = true := by decide
example : CommitteeReviewMatches .publication = false := by decide
```

</details>

> 第二十二条　常务委员会分组审议法规案时，应全文宣读法规草案或法规草案修改文本；提交常务委员会表决的法规草案表决稿，在表决前应在全体会议上全文宣读。

[第 22 条 · 全文宣读节点 · 查看 Lean 形式化](蚌埠市人民代表大会及其常务委员会立法程序规定.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文宣读节点。分组审议和全体会议表决前应在相应会议全文宣读。 -/
inductive FullReadingCase where
  | groupDeliberation | plenaryBeforeVote | plenaryAfterVote

def FullReadingMatches : FullReadingCase → Bool
  | .groupDeliberation => true
  | .plenaryBeforeVote => true
  | .plenaryAfterVote => false

theorem FullReadingListedCase : FullReadingMatches .groupDeliberation = true := by decide

example : FullReadingMatches .plenaryBeforeVote = true := by decide
example : FullReadingMatches .plenaryAfterVote = false := by decide
```

</details>

### [蚌埠市公共资源交易监督管理条例](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3)

索引公布日 2022-12-22，施行日 2023-03-01。

> 第十九条　公共资源交易综合监督管理部门、有关行业主管部门、监察机关、公安机关、审计机关应当加强协调配合，做好违法违规线索排查工作，依法查处专业陪标、操纵投标或者出借资质等违法违规行为。

[第 19 条 · 列明机关协同排查 · 查看 Lean 形式化](蚌埠市公共资源交易监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明机关协同排查。列明机关应协调配合排查违法违规线索。 -/
def meetsClueReviewRequirement (listedAgency coordinates screensClues : Bool) : Bool :=
  !listedAgency || (coordinates && screensClues)

theorem uncoordinatedReviewFails (screensClues : Bool) :
    meetsClueReviewRequirement true false screensClues = false := rfl

example : meetsClueReviewRequirement true true true = true := by decide
example : meetsClueReviewRequirement true true false = false := by decide
```

</details>

### [蚌埠市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573)

索引公布日 2022-10-08，施行日 2022-10-08。

> 第十条　对饲养的犬只依法实行狂犬病免疫制度。初生幼犬三月龄时进行狂犬病初次免疫，十二月龄时进行第二次免疫，以后每十二个月免疫一次。
> 养犬人应当按照免疫时限规定携带犬只到动物诊疗机构接种狂犬病疫苗，取得犬只免疫证。
> 狂犬病疫苗和免疫接种费用由养犬人承担。

[第 10 条 · 第三款费用承担 · 查看 Lean 形式化](蚌埠市养犬管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款费用承担。养犬人承担狂犬病疫苗和免疫接种费用 -/
inductive DogExpense where
  | rabiesVaccine | rabiesVaccination | other
  deriving DecidableEq

def keeperBearsCost : DogExpense → Bool
  | .rabiesVaccine | .rabiesVaccination => true
  | .other => false

theorem keeperBearsBothCosts :
    keeperBearsCost .rabiesVaccine = true ∧ keeperBearsCost .rabiesVaccination = true :=
  ⟨rfl, rfl⟩

example : keeperBearsCost .rabiesVaccination = true := by decide
example : keeperBearsCost .other = false := by decide
```

</details>

> 第二十七条　个人养犬的，每户限养一只。
> 禁止个人饲养烈性犬。
> 禁止个人饲养大型犬，但盲人饲养的导盲犬和肢体重度残疾人饲养的扶助犬除外。
> 大型犬的标准和烈性犬的名录由市公安部门会同农业农村部门确定，并向社会公布。

[第 27 条 · 个人每户限养及犬只类别 · 查看 Lean 形式化](蚌埠市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人每户限养及犬只类别。每户至多养一只，个人禁止饲养烈性犬，大型犬仅有条文规定的导盲犬和扶助犬例外。 -/
def meetsPersonalDogKeepingLimits (dogCount : Nat)
    (keepsFierceDog keepsNonExemptLargeDog : Bool) : Prop :=
  dogCount ≤ 1 ∧ keepsFierceDog = false ∧ keepsNonExemptLargeDog = false

def isExemptLargeDog
    (guideDogKeptByBlindPerson assistanceDogKeptBySeverelyPhysicallyDisabledPerson : Bool) :
    Bool :=
  guideDogKeptByBlindPerson || assistanceDogKeptBySeverelyPhysicallyDisabledPerson

theorem oneEligibleLargeDogMeetsLimits (guideDog assistanceDog : Bool)
    (h : isExemptLargeDog guideDog assistanceDog = true) :
    meetsPersonalDogKeepingLimits 1 false (!isExemptLargeDog guideDog assistanceDog) := by
  rw [h]
  unfold meetsPersonalDogKeepingLimits
  decide

example : meetsPersonalDogKeepingLimits 1 false (!isExemptLargeDog false true) := by
  unfold meetsPersonalDogKeepingLimits
  decide
example : ¬ meetsPersonalDogKeepingLimits 2 false false := by
  unfold meetsPersonalDogKeepingLimits
  decide
example : ¬ meetsPersonalDogKeepingLimits 1 true false := by
  unfold meetsPersonalDogKeepingLimits
  decide
```

</details>

### [蚌埠市农药包装废弃物回收处置条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第一条　为了规范和加强农药包装废弃物回收处置工作，防止污染环境，保障公众健康，根据《中华人民共和国生态环境法典》《农药管理条例》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 制定目的 · 查看 Lean 形式化](蚌埠市农药包装废弃物回收处置条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的。规范加强回收处置、防止环境污染和保障公众健康属于明示目的。 -/
inductive PackagingPurposeCase where
  | regulateRecovery | preventPollution | protectHealth | expandSales

def PackagingPurposeMatches : PackagingPurposeCase → Bool
  | .regulateRecovery => true
  | .preventPollution => true
  | .protectHealth => true
  | .expandSales => false

theorem PackagingPurposeListedCase : PackagingPurposeMatches .regulateRecovery = true := by decide

example : PackagingPurposeMatches .protectHealth = true := by decide
example : PackagingPurposeMatches .expandSales = false := by decide
```

</details>

> 第三条　农药包装废弃物回收处置实行农药生产者、经营者、使用者主动履行回收义务与政府支持引导相结合的原则，按照村归集、乡镇贮存、县（区）转运、专业机构处置的模式构建闭环运行体系。

[第 3 条 · 闭环分工 · 查看 Lean 形式化](蚌埠市农药包装废弃物回收处置条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭环分工。闭环模式包括村归集、乡镇贮存、县区转运和专业机构处置。 -/
inductive PackagingStagesCase where
  | villageCollection | townshipStorage | countyTransport | specialistDisposal | villageDisposal

def PackagingStagesMatches : PackagingStagesCase → Bool
  | .villageCollection => true
  | .townshipStorage => true
  | .countyTransport => true
  | .specialistDisposal => true
  | .villageDisposal => false

theorem PackagingStagesListedCase : PackagingStagesMatches .villageCollection = true := by decide

example : PackagingStagesMatches .specialistDisposal = true := by decide
example : PackagingStagesMatches .villageDisposal = false := by decide
```

</details>

> 第六条　农业农村、生态环境等部门和乡镇人民政府应当采取组织培训、发放明白纸、公布典型案例等方式开展农药包装废弃物回收处置的宣传。
> 鼓励农药生产者、经营者和社会组织开展农药包装废弃物回收处置的宣传和培训。

[第 6 条 · 宣传方式 · 查看 Lean 形式化](蚌埠市农药包装废弃物回收处置条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传方式。列举培训、发放明白纸、公布典型案例。 -/
inductive PublicityMethodCase where
  | training | informationSheet | typicalCases | buyerRegistration

def PublicityMethodMatches : PublicityMethodCase → Bool
  | .training => true
  | .informationSheet => true
  | .typicalCases => true
  | .buyerRegistration => false

theorem PublicityMethodListedCase : PublicityMethodMatches .training = true := by decide

example : PublicityMethodMatches .typicalCases = true := by decide
example : PublicityMethodMatches .buyerRegistration = false := by decide
```

</details>

> 第七条　农药生产者、经营者和使用者应当积极履行农药包装废弃物回收义务，及时回收农药包装废弃物。
> 农药经营者应当通过下列方式履行农药包装废弃物回收义务：
> （一）登记购买者姓名、联系电话和购买农药的名称、规格、数量等信息；
> （二）告知购买者，使用后将包装废弃物交回或者投放到村级回收点；
> （三）设立回收装置，回收其销售农药的包装废弃物。

[第 7 条 · 经营者回收义务 · 查看 Lean 形式化](蚌埠市农药包装废弃物回收处置条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者回收义务。经营者应登记购买信息、告知交回途径和设立回收装置。 -/
inductive SellerRecoveryCase where
  | registerPurchase | informBuyer | installCollectionUnit | issueLicence

def SellerRecoveryMatches : SellerRecoveryCase → Bool
  | .registerPurchase => true
  | .informBuyer => true
  | .installCollectionUnit => true
  | .issueLicence => false

theorem SellerRecoveryListedCase : SellerRecoveryMatches .registerPurchase = true := by decide

example : SellerRecoveryMatches .installCollectionUnit = true := by decide
example : SellerRecoveryMatches .issueLicence = false := by decide
```

</details>

> 第九条　村级回收点可以依托农药经营门店，以及种植大户、农民专业合作社、家庭农场、农业生产社会化服务组织设置；无法依托的，由村民委员会设置。

[第 9 条 · 村级回收点补充设置 · 查看 Lean 形式化](蚌埠市农药包装废弃物回收处置条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村级回收点补充设置。无法依托指定主体时，由村民委员会设置。 -/
inductive VillageFallbackCase where
  | villageCommittee | countyGovernment

def VillageFallbackMatches : VillageFallbackCase → Bool
  | .villageCommittee => true
  | .countyGovernment => false

theorem VillageFallbackListedCase : VillageFallbackMatches .villageCommittee = true := by decide

example : VillageFallbackMatches .villageCommittee = true := by decide
example : VillageFallbackMatches .countyGovernment = false := by decide
```

</details>

> 第十一条　农药经营者、村级回收点回收的农药包装废弃物应当分类捆扎打包，落实安全防护措施，及时归集至集中贮存点。
> 乡镇人民政府应当根据季节特点确定集中贮存点的收集时间，连同具体位置、管理人员姓名和联系电话等，告知农药经营者和村级回收点。
> 集中贮存点应当将资源化利用和无害化处置的农药包装废弃物分类登记、存放。

[第 11 条 · 集中贮存通知 · 查看 Lean 形式化](蚌埠市农药包装废弃物回收处置条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中贮存通知。乡镇应告知收集时间、具体位置、管理人员姓名和联系电话等。 -/
inductive TownshipNoticeCase where
  | collectionTime | location | managerName | managerPhone | townshipBudget

def TownshipNoticeMatches : TownshipNoticeCase → Bool
  | .collectionTime => true
  | .location => true
  | .managerName => true
  | .managerPhone => true
  | .townshipBudget => false

theorem TownshipNoticeListedCase : TownshipNoticeMatches .collectionTime = true := by decide

example : TownshipNoticeMatches .managerPhone = true := by decide
example : TownshipNoticeMatches .townshipBudget = false := by decide
```

</details>

> 第十四条　运输农药包装废弃物不得与生活垃圾等其他物品混装，不得丢弃、遗撒；运输工具应当满足防雨、防渗漏、防遗撒要求。

[第 14 条 · 运输禁止事项 · 查看 Lean 形式化](蚌埠市农药包装废弃物回收处置条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输禁止事项。运输时不得混装、丢弃或遗撒。 -/
inductive TransportBanCase where
  | mixWithHouseholdWaste | discard | spill | useRainProtection

def TransportBanMatches : TransportBanCase → Bool
  | .mixWithHouseholdWaste => true
  | .discard => true
  | .spill => true
  | .useRainProtection => false

theorem TransportBanListedCase : TransportBanMatches .mixWithHouseholdWaste = true := by decide

example : TransportBanMatches .spill = true := by decide
example : TransportBanMatches .useRainProtection = false := by decide
```

</details>

> 第十六条　市、县（区）人民政府应当按照事权划分的原则安排必要的资金用于农药包装废弃物回收处置工作。可以统筹生态环境保护与资源化利用等资金，用于农药包装废弃物回收处置体系建设、运行管理和维护，以及有偿回收。

[第 16 条 · 统筹资金用途 · 查看 Lean 形式化](蚌埠市农药包装废弃物回收处置条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统筹资金用途。统筹资金可用于建设、运行管理、维护及有偿回收。 -/
inductive PoolingUsesCase where
  | construction | operation | maintenance | paidRecovery | pesticideSales

def PoolingUsesMatches : PoolingUsesCase → Bool
  | .construction => true
  | .operation => true
  | .maintenance => true
  | .paidRecovery => true
  | .pesticideSales => false

theorem PoolingUsesListedCase : PoolingUsesMatches .construction = true := by decide

example : PoolingUsesMatches .paidRecovery = true := by decide
example : PoolingUsesMatches .pesticideSales = false := by decide
```

</details>

> 第十八条　任何单位和个人都可以对违反农药包装废弃物回收处置规定的行为进行监督举报。
> 农业农村和生态环境等部门应当公布举报方式，对举报的问题进行调查处理，对举报人的相关信息予以保密；对实名举报并查证属实的给予奖励。

[第 18 条 · 举报奖励 · 查看 Lean 形式化](蚌埠市农药包装废弃物回收处置条例.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报奖励。实名举报并查证属实的给予奖励。 -/
inductive ReportRewardCase where
  | namedConfirmed | namedUnconfirmed

def ReportRewardMatches : ReportRewardCase → Bool
  | .namedConfirmed => true
  | .namedUnconfirmed => false

theorem ReportRewardListedCase : ReportRewardMatches .namedConfirmed = true := by decide

example : ReportRewardMatches .namedConfirmed = true := by decide
example : ReportRewardMatches .namedUnconfirmed = false := by decide
```

</details>

> 第二十一条　市、县（区）人民政府有关部门、乡镇人民政府及其工作人员在农药包装废弃物回收处置工作中滥用职权、玩忽职守、徇私舞弊的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 21 条 · 处分范围 · 查看 Lean 形式化](蚌埠市农药包装废弃物回收处置条例.lean#L189)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处分范围。处分直接负责的主管人员和其他直接责任人员。 -/
inductive DisciplineSubjectsCase where
  | directSupervisor | otherDirectlyResponsible | noDirectResponsibility

def DisciplineSubjectsMatches : DisciplineSubjectsCase → Bool
  | .directSupervisor => true
  | .otherDirectlyResponsible => true
  | .noDirectResponsibility => false

theorem DisciplineSubjectsListedCase : DisciplineSubjectsMatches .directSupervisor = true := by decide

example : DisciplineSubjectsMatches .otherDirectlyResponsible = true := by decide
example : DisciplineSubjectsMatches .noDirectResponsibility = false := by decide
```

</details>

> 第二十三条　蚌埠高新技术产业开发区管理委员会、蚌埠经济开发区管理委员会，本市行政区域内涉农街道办事处、居民委员会，依照本条例做好辖区内农药包装废弃物回收处置工作。

[第 23 条 · 辖区办理主体 · 查看 Lean 形式化](蚌埠市农药包装废弃物回收处置条例.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辖区办理主体。两开发区管委会及本市涉农街道办事处和居民委员会依条例办理辖区工作。 -/
inductive SpecialLocalAuthoritiesCase where
  | highTechZone | economicZone | agricultureSubdistrict | agricultureResidentsCommittee | unrelatedSubdistrict

def SpecialLocalAuthoritiesMatches : SpecialLocalAuthoritiesCase → Bool
  | .highTechZone => true
  | .economicZone => true
  | .agricultureSubdistrict => true
  | .agricultureResidentsCommittee => true
  | .unrelatedSubdistrict => false

theorem SpecialLocalAuthoritiesListedCase : SpecialLocalAuthoritiesMatches .highTechZone = true := by decide

example : SpecialLocalAuthoritiesMatches .agricultureResidentsCommittee = true := by decide
example : SpecialLocalAuthoritiesMatches .unrelatedSubdistrict = false := by decide
```

</details>

> 第二十四条　本条例自2025年5月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](蚌埠市农药包装废弃物回收处置条例.lean#L227)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。日期使用有效的八位年月日编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def packagingEffective (yyyymmdd : Nat) : Bool :=
  decide (20250501 ≤ yyyymmdd)

theorem packagingEffectiveAtBoundary : packagingEffective 20250501 = true := by decide

example : packagingEffective 20250502 = true := by decide
example : packagingEffective 20250430 = false := by decide
```

</details>

### [蚌埠市医疗废物管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第一条　为了规范和加强医疗废物的安全管理，防止疾病传播和环境污染，保障公众健康，维护生态安全，根据《中华人民共和国生态环境法典》、国务院《医疗废物管理条例》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法依据 · 查看 Lean 形式化](蚌埠市医疗废物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法依据。列举原文具名的生态环境法典和医疗废物管理条例。 -/
inductive WasteLegalBasisCase where
  | ecologyCode | nationalMedicalWasteRegulation | trafficLaw

def WasteLegalBasisMatches : WasteLegalBasisCase → Bool
  | .ecologyCode => true
  | .nationalMedicalWasteRegulation => true
  | .trafficLaw => false

theorem WasteLegalBasisListedCase : WasteLegalBasisMatches .ecologyCode = true := by decide

example : WasteLegalBasisMatches .nationalMedicalWasteRegulation = true := by decide
example : WasteLegalBasisMatches .trafficLaw = false := by decide
```

</details>

> 第二条　本条例适用于本市行政区域内医疗废物的收集、贮存、运输、处置以及监督管理等活动。
> 医疗卫生机构收治的传染病病人或者疑似传染病病人所产生的生活垃圾，以及传染病医学观察和检测场所产生的生活垃圾，按照医疗废物进行管理和处置。
> 医疗卫生机构废弃的麻醉、精神、放射性、毒性等药品及其相关的废物的管理，依照有关法律、行政法规和国家有关规定、标准执行。

[第 2 条 · 本市活动范围 · 查看 Lean 形式化](蚌埠市医疗废物管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市活动范围。列举收集、贮存、运输、处置和监督管理等活动。 -/
inductive WasteActivityScopeCase where
  | collection | storage | transport | disposal | oversight | medicalBilling

def WasteActivityScopeMatches : WasteActivityScopeCase → Bool
  | .collection => true
  | .storage => true
  | .transport => true
  | .disposal => true
  | .oversight => true
  | .medicalBilling => false

theorem WasteActivityScopeListedCase : WasteActivityScopeMatches .collection = true := by decide

example : WasteActivityScopeMatches .oversight = true := by decide
example : WasteActivityScopeMatches .medicalBilling = false := by decide
```

</details>

> 第三条　本条例所称医疗废物，是指医疗卫生机构在医疗、预防、保健以及其他相关活动中产生的具有直接或者间接感染性、毒性以及其他危害性的废物。
> 医疗废物按照国家危险废物名录管理。

[第 3 条 · 名录管理 · 查看 Lean 形式化](蚌埠市医疗废物管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 名录管理。医疗废物按照国家危险废物名录管理。 -/
inductive WasteCatalogueCase where
  | nationalHazardousWasteCatalogue | localDirectory

def WasteCatalogueMatches : WasteCatalogueCase → Bool
  | .nationalHazardousWasteCatalogue => true
  | .localDirectory => false

theorem WasteCatalogueListedCase : WasteCatalogueMatches .nationalHazardousWasteCatalogue = true := by decide

example : WasteCatalogueMatches .nationalHazardousWasteCatalogue = true := by decide
example : WasteCatalogueMatches .localDirectory = false := by decide
```

</details>

> 第七条　医疗卫生机构污水处理过程中产生的栅渣、沉淀污泥纳入医疗废物，按照有关规定进行处置。

[第 7 条 · 行政分类 · 查看 Lean 形式化](蚌埠市医疗废物管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政分类。医疗卫生机构污水处理产生的栅渣、沉淀污泥纳入医疗废物。 -/
inductive WasteAdministrativeClassificationCase where
  | screenings | settledSludge | officePaper

def WasteAdministrativeClassificationMatches : WasteAdministrativeClassificationCase → Bool
  | .screenings => true
  | .settledSludge => true
  | .officePaper => false

theorem WasteAdministrativeClassificationListedCase : WasteAdministrativeClassificationMatches .screenings = true := by decide

example : WasteAdministrativeClassificationMatches .settledSludge = true := by decide
example : WasteAdministrativeClassificationMatches .officePaper = false := by decide
```

</details>

> 第十六条　医疗卫生机构和医疗废物集中处置单位应当分别建立登记台账，台账内容应当包含医疗废物来源、种类、重量或者数量、包装贮存时间、去向、处置方式、移交时间、移交人签名等项目。医疗废物台账资料至少保存三年。

[第 16 条 · 台账保存期限 · 查看 Lean 形式化](蚌埠市医疗废物管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 台账保存期限。医疗废物台账资料至少保存三年。 -/
def meetsWasteRetention (years : Nat) : Bool :=
  decide (3 ≤ years)

theorem meetsWasteRetentionAtBoundary : meetsWasteRetention 3 = true := by decide

example : meetsWasteRetention 4 = true := by decide
example : meetsWasteRetention 2 = false := by decide
```

</details>

> 第十八条　市、县、区人民政府卫生健康、生态环境部门应当按照各自职责对医疗卫生机构、医疗废物集中处置单位开展下列监督检查：
> （一）医疗废物管理制度建立和落实情况；
> （二）医疗废物分类收集、贮存、运输、处置情况；
> （三）医疗废物管理资料台账建立和保存情况；
> （四）相关人员安全防护措施落实情况；
> （五）医疗废物流失、泄漏、扩散和意外事故上报及调查处理情况；
> （六）法律、法规规定的其他监督检查事项。

[第 18 条 · 台账监督检查 · 查看 Lean 形式化](蚌埠市医疗废物管理条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 台账监督检查。台账建立和保存均为监督检查事项。 -/
inductive InspectionRecordsCase where
  | createManagementLedger | retainManagementLedger | checkPayroll

def InspectionRecordsMatches : InspectionRecordsCase → Bool
  | .createManagementLedger => true
  | .retainManagementLedger => true
  | .checkPayroll => false

theorem InspectionRecordsListedCase : InspectionRecordsMatches .createManagementLedger = true := by decide

example : InspectionRecordsMatches .retainManagementLedger = true := by decide
example : InspectionRecordsMatches .checkPayroll = false := by decide
```

</details>

> 第二十一条　医疗废物监督管理部门和单位、医疗卫生机构、医疗废物集中处置单位应当充分借助信息化手段，提高监管效能，推进医疗废物收集、贮存、运输、处置全过程视频监控，电子标签化处理，实现处理信息全程可追溯。

[第 21 条 · 信息化责任主体 · 查看 Lean 形式化](蚌埠市医疗废物管理条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息化责任主体。监管部门和单位、医疗卫生机构、集中处置单位均是列明主体。 -/
inductive WasteInformationRolesCase where
  | oversightAuthority | oversightUnit | healthcareInstitution | centralDisposalUnit | ordinaryResident

def WasteInformationRolesMatches : WasteInformationRolesCase → Bool
  | .oversightAuthority => true
  | .oversightUnit => true
  | .healthcareInstitution => true
  | .centralDisposalUnit => true
  | .ordinaryResident => false

theorem WasteInformationRolesListedCase : WasteInformationRolesMatches .oversightAuthority = true := by decide

example : WasteInformationRolesMatches .centralDisposalUnit = true := by decide
example : WasteInformationRolesMatches .ordinaryResident = false := by decide
```

</details>

> 第二十二条　在重大传染病疫情等突发事件发生时，市、县、区人民政府应当统筹协调医疗废物收集、贮存、运输、处置等工作，保障所需的车辆、场地、处置设施和防护物资。卫生健康、生态环境、住房和城乡建设、交通运输、城市管理等部门应当协同配合，依法履行应急处置职责。
> 市人民政府应当建立重大疫情医疗废物应急处置保障体系，将危险废物焚烧设施、生活垃圾焚烧设施等纳入应急处置资源，确保医疗废物安全处置。

[第 22 条 · 应急统筹主体 · 查看 Lean 形式化](蚌埠市医疗废物管理条例.lean#L145)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急统筹主体。突发事件发生时，市、县、区人民政府承担统筹协调职责。 -/
inductive EmergencyCoordinationCase where
  | city | county | district | village

def EmergencyCoordinationMatches : EmergencyCoordinationCase → Bool
  | .city => true
  | .county => true
  | .district => true
  | .village => false

theorem EmergencyCoordinationListedCase : EmergencyCoordinationMatches .city = true := by decide

example : EmergencyCoordinationMatches .district = true := by decide
example : EmergencyCoordinationMatches .village = false := by decide
```

</details>

> 第二十七条　本条例自2022年10月1日起施行。

[第 27 条 · 何时开始施行 · 查看 Lean 形式化](蚌埠市医疗废物管理条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。日期使用有效的八位年月日编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def wasteEffective (yyyymmdd : Nat) : Bool :=
  decide (20221001 ≤ yyyymmdd)

theorem wasteEffectiveAtBoundary : wasteEffective 20221001 = true := by decide

example : wasteEffective 20221002 = true := by decide
example : wasteEffective 20220930 = false := by decide
```

</details>

### [蚌埠市城市生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2)

索引公布日 2020-10-20，施行日 2020-10-20。

> 第二十六条　生活垃圾收集、运输企业应当执行行业规范和操作规程，并遵守下列规定：
> （一）配备符合生活垃圾分类要求的运输车辆，实行密闭方式运输，保持运输车辆完好、外观整洁；
> （二）及时保洁、复位集中收集点生活垃圾分类收集容器，清理作业场地，保持周边环境卫生整洁；
> （三）将生活垃圾分类运输至协议约定的转运设施或者处置场所；
> （四）建立生活垃圾收集、运输台账，并报送属地城市管理行政执法部门。

[第 26 条 · 收集运输台账 · 查看 Lean 形式化](蚌埠市城市生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收集运输台账。生活垃圾收集、运输企业应当建立台账并向属地城市管理行政执法部门报送。 -/
def meetsCollectionLedgerRequirement (keepsLedger submitsToLocalAuthority : Bool) : Bool :=
  keepsLedger && submitsToLocalAuthority

theorem ledgerWithoutLocalSubmissionFails (keepsLedger : Bool) :
    meetsCollectionLedgerRequirement keepsLedger false = false := by
  cases keepsLedger <;> rfl

example : meetsCollectionLedgerRequirement true true = true := by decide
example : meetsCollectionLedgerRequirement true false = false := by decide
```

</details>

> 第三十六条　任何单位和个人可以通过12345市长热线或者向有关部门投诉、举报违反生活垃圾管理规定的行为，接到投诉、举报的部门应当按照规定处理。

[第 36 条 · 投诉举报渠道 · 查看 Lean 形式化](蚌埠市城市生活垃圾管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报渠道。单位和个人可以通过12345市长热线或者向有关部门投诉、举报违反生活垃圾管理规定的行为。 -/
def usesListedWasteComplaintChannel (usesHotline submitsToRelevantDepartment : Bool) : Bool :=
  usesHotline || submitsToRelevantDepartment

theorem hotlineSatisfiesListedChannel (submitsToRelevantDepartment : Bool) :
    usesListedWasteComplaintChannel true submitsToRelevantDepartment = true := rfl

example : usesListedWasteComplaintChannel false true = true := by decide
example : usesListedWasteComplaintChannel false false = false := by decide
```

</details>

### [蚌埠市城市管理执法条例](https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016)

索引公布日 2017-12-25，施行日 2018-03-01。

> 第六条　市、县区城市管理行政执法部门集中行使住房城乡建设领域法律、法规规定的全部行政处罚权以及相应的行政强制权，有关行政管理部门划转的行政处罚权以及相应的行政强制权。
> 城市管理行政执法部门集中行使的行政处罚权以及相应的行政强制权，原有关行政管理部门不再行使；但相应事项的行政管理职责未一并划转的，原有关行政管理部门应当继续履行。

[第 6 条 · 集中执法与原部门管理职责 · 查看 Lean 形式化](蚌埠市城市管理执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中执法与原部门管理职责。采用第二款，集中行使处罚及相应强制权后，原部门停止行使这些权力，管理职责未划转的仍须继续履行。 -/
def originalDepartmentMustContinueManagement
    (enforcementCentralized managementTransferred : Bool) : Bool :=
  enforcementCentralized && !managementTransferred

theorem concentrationPreservesUntransferredManagement
    (enforcementCentralized : Bool) :
    originalDepartmentMustContinueManagement enforcementCentralized false =
      enforcementCentralized := by
  cases enforcementCentralized <;> rfl

example : originalDepartmentMustContinueManagement true false = true := by decide
example : originalDepartmentMustContinueManagement true true = false := by decide
```

</details>

> 第十四条　调查终结，应当根据不同情况，分别作出如下决定:
> （一）确有应受行政处罚的违法行为的，根据情节轻重以及具体情况，作出行政处罚决定；
> （二）违法行为轻微，依法可以不予行政处罚的，不予行政处罚；
> （三）违法事实不能成立的，不得给予行政处罚；
> （四）违法行为已构成犯罪的，移送司法机关。

[第 14 条 · 调查终结决定 · 查看 Lean 形式化](蚌埠市城市管理执法条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查终结决定。按条文四种调查结论选择相应的处理决定。 -/
inductive InvestigationFinding where
  | punishableViolation
  | minorViolationEligibleForNoPenalty
  | factsNotEstablished
  | crime
  deriving DecidableEq

inductive InvestigationDecision where
  | imposePenalty
  | withholdPenalty
  | noPenaltyPermitted
  | transferToJudiciary
  deriving DecidableEq

def decideAfterInvestigation : InvestigationFinding → InvestigationDecision
  | .punishableViolation => .imposePenalty
  | .minorViolationEligibleForNoPenalty => .withholdPenalty
  | .factsNotEstablished => .noPenaltyPermitted
  | .crime => .transferToJudiciary

theorem nonPenaltyOutcomes (finding : InvestigationFinding)
    (h : finding = .minorViolationEligibleForNoPenalty ∨ finding = .factsNotEstablished) :
    decideAfterInvestigation finding ≠ .imposePenalty := by
  rcases h with h | h <;> subst finding <;> decide

example : decideAfterInvestigation .crime = .transferToJudiciary := by decide
example : decideAfterInvestigation .factsNotEstablished ≠ .imposePenalty := by decide
```

</details>

### [蚌埠市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第三条　城市管理坚持以人为本、服务优先、疏管结合、权责一致、公众参与的原则。

[第 3 条 · 城市管理原则 · 查看 Lean 形式化](蚌埠市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理原则。原则同时包括公众参与和服务优先等五项要求。 -/
def managementPrinciples (people service guidance accountability publicParticipation : Bool) : Bool :=
  people && service && guidance && accountability && publicParticipation
theorem withoutPublicParticipation (people service guidance accountability : Bool) :
    managementPrinciples people service guidance accountability false = false := by
  simp [managementPrinciples]
example : managementPrinciples true true true true true = true := by decide
example : managementPrinciples true false true true true = false := by decide
```

</details>

> 第四条　城市管理由市人民政府统一领导，实行以市人民政府有关部门和县（区）人民政府为主，乡镇人民政府、街道办事处和社区为基础，属地管理、部门联动、综合执法的管理体制。

[第 4 条 · 城市管理体制 · 查看 Lean 形式化](蚌埠市城市管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理体制。市人民政府统一领导。以有关市级部门和县区政府为主，以乡镇、街道和社区为基础。 -/
def managementStructure (municipalLeadership mainBodies localFoundation territorialManagement jointAction integratedEnforcement : Bool) : Bool :=
  municipalLeadership && mainBodies && localFoundation && territorialManagement &&
    jointAction && integratedEnforcement
theorem requiresUnifiedMunicipalLeadership (mainBodies localFoundation territorialManagement jointAction integratedEnforcement : Bool) :
    managementStructure false mainBodies localFoundation territorialManagement jointAction integratedEnforcement = false := by
  simp [managementStructure]
example : managementStructure true true true true true true = true := by decide
example : managementStructure true true true true false true = false := by decide
```

</details>

> 第七条　市、县（区）人民政府城市管理行政执法部门相对集中行使城市管理行政处罚权。
> 高新技术产业开发区管理委员会、经济开发区管理委员会的城市管理行政执法机构，在其区域内集中行使城市管理行政处罚权。
> 自然资源和规划、住房和城乡建设、生态环境、公安、交通运输、市场监管、民政、农业农村、卫生健康、文化体育旅游等相关行政管理部门，按照各自职责，做好城市管理工作，行使城市管理相关行政处罚权。

[第 7 条 · 开发区行政处罚权的区域限制 · 查看 Lean 形式化](蚌埠市城市管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区行政处罚权的区域限制。高新区、经开区管委会的城市管理行政执法机构在本区域内集中行使城市管理行政处罚权。 -/
def zonePenaltyAuthority (listedEnforcementBody withinZone : Bool) : Bool :=
  listedEnforcementBody && withinZone
theorem outsideDevelopmentZone (listedEnforcementBody : Bool) :
    zonePenaltyAuthority listedEnforcementBody false = false := by simp [zonePenaltyAuthority]
example : zonePenaltyAuthority true true = true := by decide
example : zonePenaltyAuthority false true = false := by decide
```

</details>

> 第三十三条　噪声敏感建筑物集中区域不得在午间（中午十二时至十四时）和夜间（晚二十二时至晨六时）施工，抢修、抢险或者特殊需要必须连续作业的除外。

[第 33 条 · 噪声敏感建筑物集中区域的午间及夜间施工 · 查看 Lean 形式化](蚌埠市城市管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 噪声敏感建筑物集中区域的午间及夜间施工。以当日分钟表示午间及跨午夜夜间。抢修、抢险和因特殊需要必须连续作业为例外。 -/
def constructionProhibited (sensitiveArea emergencyRepair emergencyResponse necessaryContinuousWork : Bool)
    (minuteOfDay : Fin 1440) : Bool :=
  sensitiveArea &&
    (decide (720 ≤ minuteOfDay.val ∧ minuteOfDay.val < 840) ||
     decide (1320 ≤ minuteOfDay.val ∨ minuteOfDay.val < 360)) &&
    !(emergencyRepair || emergencyResponse || necessaryContinuousWork)
theorem continuousWorkException (sensitiveArea emergencyRepair emergencyResponse : Bool) (minute : Fin 1440) :
    constructionProhibited sensitiveArea emergencyRepair emergencyResponse true minute = false := by
  simp [constructionProhibited]
example : constructionProhibited true false false false 720 = true := by decide
example : constructionProhibited true false false false 840 = false := by decide
example : constructionProhibited true false false false 359 = true := by decide
example : constructionProhibited true false false false 360 = false := by decide
```

</details>

> 第四十三条　禁止在市、县人民政府划定的禁放区域内出售、燃放烟花爆竹。

[第 43 条 · 政府划定禁放区域的销售禁令 · 查看 Lean 形式化](蚌埠市城市管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府划定禁放区域的销售禁令。以市、县政府是否划定该区域为前提，表达烟花爆竹销售禁令的适用范围。 -/
def saleProhibited (governmentDesignatedArea sellingFireworks : Bool) : Bool :=
  governmentDesignatedArea && sellingFireworks
theorem saleInDesignatedArea :
    saleProhibited true true = true := by decide
example : saleProhibited true true = true := by decide
example : saleProhibited false true = false := by decide
```

</details>

### [蚌埠市城镇绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713)

索引公布日 2018-07-02，施行日 2018-07-02。

> 第五条　市、县（区）人民政府应当加强和扶持城镇绿化的科学研究，推广生物防治病虫害、环保等先进技术，推进海绵型公园和绿地建设，提高城镇绿化水平。

[第 5 条 · 政府推进海绵型公园和绿地建设 · 查看 Lean 形式化](蚌埠市城镇绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府推进海绵型公园和绿地建设。义务主体包括市、县及区人民政府。 -/
inductive GreeningConstructionActor where
  | cityGovernment | countyGovernment | districtGovernment | other
def mustPromoteSpongeLandscapes (actor : GreeningConstructionActor) : Bool :=
  match actor with
  | .cityGovernment | .countyGovernment | .districtGovernment => true
  | .other => false
theorem districtGovernmentIncluded :
    mustPromoteSpongeLandscapes .districtGovernment = true := by decide
example : mustPromoteSpongeLandscapes .countyGovernment = true := by decide
example : mustPromoteSpongeLandscapes .other = false := by decide
```

</details>

> 第三十三条　市、县（区）城镇绿化主管部门应当建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害生物预防预警控制体系。

[第 33 条 · 编制绿化防灾应急预案 · 查看 Lean 形式化](蚌埠市城镇绿化条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 编制绿化防灾应急预案。市、县及区的城镇绿化主管部门负有编制预案的义务。 -/
inductive GreeningPlanActor where
  | cityGreeningDepartment | countyGreeningDepartment | districtGreeningDepartment | other
def mustPrepareGreeningDisasterPlan (actor : GreeningPlanActor) : Bool :=
  match actor with
  | .cityGreeningDepartment | .countyGreeningDepartment | .districtGreeningDepartment => true
  | .other => false
theorem countyGreeningDepartmentIncluded :
    mustPrepareGreeningDisasterPlan .countyGreeningDepartment = true := by decide
example : mustPrepareGreeningDisasterPlan .districtGreeningDepartment = true := by decide
example : mustPrepareGreeningDisasterPlan .other = false := by decide
```

</details>

> 第三十七条
> 本条例所指城镇绿地，是指以自然植被和人工植被为主要存在形态的城镇用地，包括公园绿地、居住区绿地、
> 防护绿地、附属绿地、生产绿地、风景林地和其他绿地。

[第 37 条 · 城镇绿地定义 · 查看 Lean 形式化](蚌埠市城镇绿化条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇绿地定义。城镇用地以自然植被或人工植被为主要存在形态时满足定义的基本条件。 -/
def qualifiesAsUrbanGreenSpace (urbanLand vegetationIsPrimary : Bool) : Bool :=
  urbanLand && vegetationIsPrimary
theorem requiresUrbanLand (vegetationIsPrimary : Bool) :
    qualifiesAsUrbanGreenSpace false vegetationIsPrimary = false := by simp [qualifiesAsUrbanGreenSpace]
example : qualifiesAsUrbanGreenSpace true true = true := by decide
example : qualifiesAsUrbanGreenSpace true false = false := by decide
```

</details>

> 第三十九条　本条例所称城镇绿化设施，是指城镇绿地内的亭、台、楼、廊、假山、花坛、景石、雕塑、桥、广场、亮化照明设施、监控设施、音乐设施、道路、护栏、座椅、标识牌等园林建筑物、构筑物以及健身和服务设施等。

[第 39 条 · 城镇绿化设施定义中的区位要求 · 查看 Lean 形式化](蚌埠市城镇绿化条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇绿化设施定义中的区位要求。对属于本条列举或涵盖的设施，还要求位于城镇绿地内。 -/
def qualifiesAsUrbanGreeningFacility (inUrbanGreenSpace coveredFacility : Bool) : Bool :=
  inUrbanGreenSpace && coveredFacility
theorem requiresGreenSpaceLocation (coveredFacility : Bool) :
    qualifiesAsUrbanGreeningFacility false coveredFacility = false := by
  simp [qualifiesAsUrbanGreeningFacility]
example : qualifiesAsUrbanGreeningFacility true true = true := by decide
example : qualifiesAsUrbanGreeningFacility true false = false := by decide
```

</details>

### [蚌埠市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第三十七条　任何单位和个人都有权对文明行为促进工作提出意见和建议，对不文明行为予以批评、劝阻、投诉、举报，对有关部门和单位及其工作人员文明执法、文明办事、文明服务情况进行监督。

[第 37 条 · 单位和个人提出建议以及投诉举报的权利 · 查看 Lean 形式化](蚌埠市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人提出建议以及投诉举报的权利。单位和个人均可就文明行为促进工作提出建议，也可就不文明行为投诉和举报。 -/
inductive CivilConductParticipant where
  | individual | organization
inductive CivilConductSubject where
  | promotionWork | uncivilConduct | other
inductive CivilConductAction where
  | suggest | complain | report
def exercisesArticle37Right (_participant : CivilConductParticipant)
    (subject : CivilConductSubject) (action : CivilConductAction) : Bool :=
  match subject, action with
  | .promotionWork, .suggest => true
  | .uncivilConduct, .complain | .uncivilConduct, .report => true
  | _, _ => false
theorem individualsAndOrganizationsMayReport (participant : CivilConductParticipant) :
    exercisesArticle37Right participant .uncivilConduct .report = true := by rfl
example : exercisesArticle37Right .organization .promotionWork .suggest = true := by decide
example : exercisesArticle37Right .individual .other .report = false := by decide
```

</details>

### [蚌埠市电动自行车管理规定](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7)

2023年8月31日通过，2023年9月22日安徽省人大常委会批准，2023年10月9日公布。

> 第九条　驾驶电动自行车上道路行驶，不得有下列妨碍安全驾驶的行为：
> （一）醉酒驾驶、服用国家管制的精神药品或者麻醉药品后驾驶；
> （二）逆向行驶、追逐竞驶；
> （三）牵引动物、浏览电子设备、以手持方式拨打接听电话等；
> （四）牵引、助推车辆；
> （五）双手离把或者手中持物；
> （六）驶入高速公路、城市快速路等禁止非机动车通行的区域；
> （七）法律、法规规定的其他妨碍安全驾驶的行为。

[第 9 条 · 电动自行车道路驾驶禁止行为 · 查看 Lean 形式化](蚌埠市电动自行车管理规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车道路驾驶禁止行为。驾驶电动自行车上道路时，逐项禁止所列妨碍安全驾驶行为，保留第三项同类行为及其他依法禁止的妨碍安全驾驶行为 -/
inductive DrivingConduct where
  | drunkDriving | drivingAfterControlledPsychotropic | drivingAfterControlledNarcotic
  | wrongWay | racing | towingAnimal | browsingDevice | handheldCall | similarDistraction
  | towingVehicle | pushingVehicle | bothHandsOff | holdingObject
  | enteringNonMotorVehicleRestrictedArea | otherStatutorySafetyInterference | other
  deriving DecidableEq

def prohibitedWhenRidingOnRoad (onRoadOnElectricBicycle : Bool)
    (conduct : DrivingConduct) : Bool :=
  match conduct with
  | .other => false
  | _ => onRoadOnElectricBicycle

theorem enteringRestrictedAreaIsProhibited (onRoadOnElectricBicycle : Bool) :
    prohibitedWhenRidingOnRoad onRoadOnElectricBicycle .enteringNonMotorVehicleRestrictedArea =
      onRoadOnElectricBicycle := rfl

example : prohibitedWhenRidingOnRoad true .handheldCall = true := by decide
example : prohibitedWhenRidingOnRoad false .racing = false := by decide
example : prohibitedWhenRidingOnRoad true .other = false := by decide
```

</details>

> 第十四条　电动自行车集中充电设施经营者收取充电综合服务费应当明码标价。
> 住宅小区内电动自行车集中充电设施用电，执行居民生活合表电价并实行峰谷分时电价；住宅小区以外电动自行车集中充电设施用电，按其所在场所执行相应分类电价。物业服务企业或者其他管理人不得额外向电动自行车集中充电设施经营者加价收取电费。
> 鼓励电动自行车集中充电设施经营者降低充电服务费，或者在充电综合服务费不变的情况下延长充电时间，引导居民使用集中充电设施。鼓励物业服务企业或者其他管理人不向电动自行车集中充电设施经营者收取管理费用或者少收管理费用。

[第 14 条 · 全文 · 查看 Lean 形式化](蚌埠市电动自行车管理规定.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsMandatoryChargingRequirements (inResidentialCommunity chargesServiceFee priceDisclosed
    residentialTariff timeOfUseTariff siteTariff managerAddsElectricityMarkup : Bool) : Prop :=
  (chargesServiceFee = true → priceDisclosed = true) ∧
    (if inResidentialCommunity then residentialTariff = true ∧ timeOfUseTariff = true
     else siteTariff = true) ∧
    managerAddsElectricityMarkup = false

theorem manager_electricity_markup_precludes_compliance (inResidentialCommunity chargesServiceFee
    priceDisclosed residentialTariff timeOfUseTariff siteTariff : Bool) :
    ¬ meetsMandatoryChargingRequirements inResidentialCommunity chargesServiceFee priceDisclosed
      residentialTariff timeOfUseTariff siteTariff true := by
  intro meets
  cases meets.2.2

example : meetsMandatoryChargingRequirements true true true true true false false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements true true true true false false false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : meetsMandatoryChargingRequirements false false false false false true false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements false true false false false true false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements false true true false false true true := by
  unfold meetsMandatoryChargingRequirements
  decide
```

</details>

### [蚌埠市院前医疗急救条例](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe)

索引公布日 2025-07-18，施行日 2025-10-01。

> 第一条　为了规范院前医疗急救行为，提高院前医疗急救水平，促进院前医疗急救事业发展，保障公民生命安全和身体健康，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 制定目的 · 查看 Lean 形式化](蚌埠市院前医疗急救条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的。规范急救行为、提高水平、促进事业发展，保障生命安全和身体健康。 -/
inductive EmergencyCarePurposeCase where
  | regulateCare | improveCare | developServices | protectLife | protectHealth | commercialAdvertising

def EmergencyCarePurposeMatches : EmergencyCarePurposeCase → Bool
  | .regulateCare => true
  | .improveCare => true
  | .developServices => true
  | .protectLife => true
  | .protectHealth => true
  | .commercialAdvertising => false

theorem EmergencyCarePurposeListedCase : EmergencyCarePurposeMatches .regulateCare = true := by decide

example : EmergencyCarePurposeMatches .protectHealth = true := by decide
example : EmergencyCarePurposeMatches .commercialAdvertising = false := by decide
```

</details>

> 第三条　本条例所称院前医疗急救，是指急救中心、急救网络医院、急救站等（以下统称院前医疗急救机构）按照统一指挥调度，将患者送达医疗机构救治前开展的以现场抢救、运送途中紧急救治和监护为主的医疗活动。
> 本条例所称急救中心，是指接受卫生健康主管部门委托，负责本行政区域内院前医疗急救服务的指挥调度、组织实施工作的机构。
> 本条例所称急救网络医院，是指由卫生健康主管部门按照规定条件和程序确定，接受急救中心指令，承担急救任务的医疗机构。
> 本条例所称急救站，是指根据规划由急救中心、急救网络医院设置，用于院前医疗急救人员值守备勤、具体开展院前医疗急救服务的单位。
> 本条例所称急救车辆，是指符合卫生行业标准、用于院前医疗急救的救护车。

[第 3 条 · 机构分类 · 查看 Lean 形式化](蚌埠市院前医疗急救条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构分类。列举具名的院前医疗急救机构类型。 -/
inductive EmergencyProviderTypesCase where
  | emergencyCenter | networkHospital | station | dispatchVehicle

def EmergencyProviderTypesMatches : EmergencyProviderTypesCase → Bool
  | .emergencyCenter => true
  | .networkHospital => true
  | .station => true
  | .dispatchVehicle => false

theorem EmergencyProviderTypesListedCase : EmergencyProviderTypesMatches .emergencyCenter = true := by decide

example : EmergencyProviderTypesMatches .station = true := by decide
example : EmergencyProviderTypesMatches .dispatchVehicle = false := by decide
```

</details>

> 第十三条　市、县（区）人民政府应当按照医疗急救网络设置规划确定的配置数量和标准配备院前医疗急救车辆。
> 院前医疗急救车辆实行编号管理，按照规定喷涂统一的院前医疗急救标志以及名称，安装定位系统、通讯设备和视频监控系统，配备警报器、标志灯具、急救设备和药品。
> 市、县急救中心应当至少配备一辆急救指挥车。

[第 13 条 · 急救指挥车数量 · 查看 Lean 形式化](蚌埠市院前医疗急救条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救指挥车数量。市、县急救中心应至少配备一辆急救指挥车。 -/
def meetsCommandVehicleMinimum (vehicles : Nat) : Bool :=
  decide (1 ≤ vehicles)

theorem meetsCommandVehicleMinimumAtBoundary : meetsCommandVehicleMinimum 1 = true := by decide

example : meetsCommandVehicleMinimum 2 = true := by decide
example : meetsCommandVehicleMinimum 0 = false := by decide
```

</details>

> 第十四条　急救车辆由急救中心统一指挥调度，任何单位和个人不得擅自使用。
> 急救网络医院、急救站应当设立急救车辆专用通道和停车位，保证通畅，禁止其他车辆停放；不具备停车条件的，公安机关和城市管理部门可以根据具体条件，保障安全的前提下，就近在公共区域施划专用停车泊位。

[第 14 条 · 统一调度主体 · 查看 Lean 形式化](蚌埠市院前医疗急救条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一调度主体。急救车辆由急救中心统一指挥调度。 -/
inductive DispatchAuthorityCase where
  | emergencyCenter | individual

def DispatchAuthorityMatches : DispatchAuthorityCase → Bool
  | .emergencyCenter => true
  | .individual => false

theorem DispatchAuthorityListedCase : DispatchAuthorityMatches .emergencyCenter = true := by decide

example : DispatchAuthorityMatches .emergencyCenter = true := by decide
example : DispatchAuthorityMatches .individual = false := by decide
```

</details>

> 第十六条　公共交通工具、公共场所和其他人员密集场所的经营单位或者管理单位，应当制定具体的应急预案，配置必要的急救药品和自动体外除颤器等急救设备设施，组织人员接受急救知识和技能培训，在灾害事故发生时协助院前医疗急救人员进行现场救治。

[第 16 条 · 预案制定主体 · 查看 Lean 形式化](蚌埠市院前医疗急救条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预案制定主体。场所或公共交通工具的经营单位或者管理单位应制定具体应急预案。 -/
inductive EmergencyPlanningCase where
  | operator | manager | visitor

def EmergencyPlanningMatches : EmergencyPlanningCase → Bool
  | .operator => true
  | .manager => true
  | .visitor => false

theorem EmergencyPlanningListedCase : EmergencyPlanningMatches .operator = true := by decide

example : EmergencyPlanningMatches .manager = true := by decide
example : EmergencyPlanningMatches .visitor = false := by decide
```

</details>

> 第十八条　院前医疗急救专用呼叫号码为“120”，实行二十四小时急救呼叫受理服务。
> 急救中心应当设置“120”指挥调度中心，并根据人口规模、急救呼叫业务量设置足够数量的“120”专线电话线路、应急通信终端、受理席位和指挥调度人员。

[第 18 条 · 急救专用呼叫号码 · 查看 Lean 形式化](蚌埠市院前医疗急救条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救专用呼叫号码。院前医疗急救专用呼叫号码为120。 -/
def isEmergencyServiceNumber (number : String) : Bool :=
  number == "120"

theorem emergencyServiceNumberIs120 : isEmergencyServiceNumber "120" = true := by decide

example : isEmergencyServiceNumber "120" = true := by decide
example : isEmergencyServiceNumber "020" = false := by decide
```

</details>

> 第二十条　“120”指挥调度中心接到急救呼叫信息后，指挥调度人员应当及时接听呼救电话，向急救站发出调度指令，必要时可以对患者或者现场其他人员提供急救指导建议。

[第 20 条 · 调度职责 · 查看 Lean 形式化](蚌埠市院前医疗急救条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调度职责。调度人员应及时接听呼救电话并向急救站发出指令。 -/
inductive DispatchResponseCase where
  | answerPromptly | issueStationOrder | processBilling

def DispatchResponseMatches : DispatchResponseCase → Bool
  | .answerPromptly => true
  | .issueStationOrder => true
  | .processBilling => false

theorem DispatchResponseListedCase : DispatchResponseMatches .answerPromptly = true := by decide

example : DispatchResponseMatches .issueStationOrder = true := by decide
example : DispatchResponseMatches .processBilling = false := by decide
```

</details>

> 第二十九条　生活无着的流浪、乞讨人员符合救助条件的，其院前医疗急救救治费用按照国家、省和本市有关规定执行。
> 对在本市行政区域内发生急危重症需要急救且符合救助条件的患者所产生的急救费用，院前医疗急救机构和医疗机构可以按照国家、省和本市有关规定，申请使用疾病应急救助基金。

[第 29 条 · 疾病应急救助基金申请 · 查看 Lean 形式化](蚌埠市院前医疗急救条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疾病应急救助基金申请。对本市发生急危重症且需要急救并符合救助条件的患者，具名机构可依法申请使用基金。 -/
def mayApplyForEmergencyAid (listedInstitution localEmergency needsCare eligible : Bool) : Bool :=
  listedInstitution && localEmergency && needsCare && eligible

theorem aidEligibilityIsRequired (institution localEmergency needsCare : Bool) :
    mayApplyForEmergencyAid institution localEmergency needsCare false = false := by
  simp [mayApplyForEmergencyAid]

example : mayApplyForEmergencyAid true true true true = true := by decide
example : mayApplyForEmergencyAid true false true true = false := by decide
```

</details>

> 第三十二条　禁止下列扰乱院前医疗急救秩序的行为：
> （一）冒用院前医疗急救标志图案；
> （二）设置“120”以外的急救服务电话；
> （三）假冒“120”急救车辆开展院前医疗急救活动；
> （四）恶意拨打“120”急救服务电话；
> （五）阻碍“120”急救车辆通行；
> （六）损毁“120”急救车辆及急救器械、设备；
> （七）侮辱、殴打院前医疗急救人员；
> （八）阻碍院前医疗急救人员施救；
> （九）扰乱院前医疗急救秩序的其他行为。
> 有前款第五项至第八项行为之一，院前医疗急救人员拨打“110”求助的，公安机关接到求助后应当及时到达现场处置。

[第 32 条 · 急救服务电话秩序 · 查看 Lean 形式化](蚌埠市院前医疗急救条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救服务电话秩序。设置120以外的急救服务电话和恶意拨打120属于禁止行为。 -/
inductive ServiceOrderCase where
  | otherServiceNumber | malicious120Call | legitimate120Call

def ServiceOrderMatches : ServiceOrderCase → Bool
  | .otherServiceNumber => true
  | .malicious120Call => true
  | .legitimate120Call => false

theorem ServiceOrderListedCase : ServiceOrderMatches .otherServiceNumber = true := by decide

example : ServiceOrderMatches .malicious120Call = true := by decide
example : ServiceOrderMatches .legitimate120Call = false := by decide
```

</details>

> 第三十三条　市、县（区）人民政府应当统筹保障院前医疗急救经费，纳入财政预算管理。
> 院前医疗急救经费主要用于下列事项：
> （一）急救中心、急救站的建设和运行；
> （二）购置、更新和维护急救车辆、急救设备、急救器械、通讯设备等，储备应急药品和其他急救物资；
> （三）重大活动和突发事件的医疗急救保障处置；
> （四）院前医疗急救人员培训和演练，群众性自救、互救知识的宣传教育和公益培训；
> （五）其他应当由政府保障的与院前医疗急救相关的事项。
> 鼓励公民、法人和其他组织对院前医疗急救事业进行捐助和捐赠。

[第 33 条 · 经费保障主体 · 查看 Lean 形式化](蚌埠市院前医疗急救条例.lean#L182)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费保障主体。市、县（区）政府统筹保障并纳入财政预算管理。 -/
inductive BudgetAuthorityCase where
  | city | county | district | village

def BudgetAuthorityMatches : BudgetAuthorityCase → Bool
  | .city => true
  | .county => true
  | .district => true
  | .village => false

theorem BudgetAuthorityListedCase : BudgetAuthorityMatches .city = true := by decide

example : BudgetAuthorityMatches .district = true := by decide
example : BudgetAuthorityMatches .village = false := by decide
```

</details>

> 第三十五条　急救车辆执行院前医疗急救任务时，享有下列权利：
> （一）使用警报器、标志灯具；
> （二）在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制；
> （三）在禁停区域、路段临时停放；
> （四）使用公交专用车道、消防车通道，在高速公路上使用应急车道；
> （五）免交停车费；
> （六）法律、法规规定的其他权利。

[第 35 条 · 任务期间停车费 · 查看 Lean 形式化](蚌埠市院前医疗急救条例.lean#L208)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任务期间停车费。急救车辆执行院前医疗急救任务时享有免交停车费的权利。 -/
inductive AmbulanceParkingFeeCase where
  | activeEmergencyMission | unrelatedPrivateTrip

def AmbulanceParkingFeeMatches : AmbulanceParkingFeeCase → Bool
  | .activeEmergencyMission => true
  | .unrelatedPrivateTrip => false

theorem AmbulanceParkingFeeListedCase : AmbulanceParkingFeeMatches .activeEmergencyMission = true := by decide

example : AmbulanceParkingFeeMatches .activeEmergencyMission = true := by decide
example : AmbulanceParkingFeeMatches .unrelatedPrivateTrip = false := by decide
```

</details>

### [蚌埠市非物质文化遗产条例](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258)

索引公布日 2018-12-27，施行日 2019-03-01。

> 第三条　本条例所称非物质文化遗产，是指本市各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
> （一）传统口头文学以及作为其载体的语言；
> （二）传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技；
> （三）传统技艺、医药和历法；
> （四）传统礼仪、节庆等民俗；
> （五）传统体育和游艺；
> （六）其他非物质文化遗产。

[第 3 条 · 非物质文化遗产定义中的传统文化表现形式 · 查看 Lean 形式化](蚌埠市非物质文化遗产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非物质文化遗产定义中的传统文化表现形式。以本市各族人民世代相传且将该表现形式视为文化遗产组成部分为条件，表达传统文化表现形式这一分支。 -/
def isTraditionalHeritageExpression (traditionalExpression locallyTransmitted recognizedAsHeritage : Bool) : Bool :=
  traditionalExpression && locallyTransmitted && recognizedAsHeritage
theorem requiresHeritageRecognition (traditionalExpression locallyTransmitted : Bool) :
    isTraditionalHeritageExpression traditionalExpression locallyTransmitted false = false := by
  simp [isTraditionalHeritageExpression]
example : isTraditionalHeritageExpression true true true = true := by decide
example : isTraditionalHeritageExpression true false true = false := by decide
```

</details>

> 第十条　市、县、区人民政府文化行政主管部门应当会同本级经济和信息化、商务等部门，对本地传统工艺美术、老字号传统技艺的存续状态开展调查，对符合条件的，应当按照规定程序评审，报本级人民政府认定，列入本级非物质文化遗产代表性项目名录。

[第 10 条 · 符合条件项目的同级名录认定程序 · 查看 Lean 形式化](蚌埠市非物质文化遗产条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合条件项目的同级名录认定程序。对符合条件的项目依规定程序评审，并报本级政府认定后列入本级名录。 -/
def listingProcedureComplete (qualified reviewedAsPrescribed recognizedBySameLevelGovernment : Bool) : Bool :=
  qualified && reviewedAsPrescribed && recognizedBySameLevelGovernment
theorem requiresGovernmentRecognition (qualified reviewedAsPrescribed : Bool) :
    listingProcedureComplete qualified reviewedAsPrescribed false = false := by
  simp [listingProcedureComplete]
example : listingProcedureComplete true true true = true := by decide
example : listingProcedureComplete true false true = false := by decide
```

</details>

### [蚌埠市龙子湖景区条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第五条　龙子湖风景名胜区管理机构（以下简称风景名胜区管理机构）具体实施龙子湖景区的保护、利用和统一管理工作。

[第 5 条 · 景区具体实施职责 · 查看 Lean 形式化](蚌埠市龙子湖景区条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区具体实施职责。龙子湖风景名胜区管理机构负责实施景区保护、利用和统一管理 -/
inductive ScenicWork where
  | protection | use | unifiedManagement
  deriving DecidableEq

def implementsScenicWork (isManagementBody : Bool) (work : ScenicWork) : Bool :=
  match work with
  | .protection | .use | .unifiedManagement => isManagementBody

theorem managementBodyImplementsAll (work : ScenicWork) :
    implementsScenicWork true work = true := by cases work <;> rfl

example : implementsScenicWork true .unifiedManagement = true := by decide
example : implementsScenicWork false .protection = false := by decide
```

</details>

> 第六条　龙子湖风景名胜区规划是景区建设、保护、利用和管理的依据。

[第 6 条 · 景区规划的适用事项 · 查看 Lean 形式化](蚌埠市龙子湖景区条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区规划的适用事项。景区建设、保护、利用和管理均以龙子湖风景名胜区规划为依据 -/
inductive ScenicMatter where
  | construction | protection | use | management | unrelated
  deriving DecidableEq

def planIsBasis : ScenicMatter → Bool
  | .construction | .protection | .use | .management => true
  | .unrelated => false

theorem planGovernsConstructionAndManagement :
    planIsBasis .construction = true ∧ planIsBasis .management = true :=
  ⟨rfl, rfl⟩

example : planIsBasis .protection = true := by decide
example : planIsBasis .unrelated = false := by decide
```

</details>

> 第十六条　景区内的水资源、水环境，除按照规划要求整治、利用外，应当保持自然状态。禁止任何单位和个人占用、围圈、填堵水体水面。
> 景区内建设项目在河湖管理区域内的，或者取用龙子湖水资源的，应当经论证后，征得市水行政主管部门同意。

[第 16 条 · 第二款 · 查看 Lean 形式化](蚌埠市龙子湖景区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。景区内建设项目位于河湖管理区域内或者取用龙子湖水资源时，应先论证，再取得市水行政主管部门同意 -/
def article16ProjectComplies
    (inScenicArea inRiverLakeZone usesLongziLakeWater : Bool)
    (assessment consent : Option Nat) : Prop :=
  (inScenicArea = true ∧ (inRiverLakeZone = true ∨ usesLongziLakeWater = true)) →
    ∃ assessmentStep consentStep : Nat,
      assessment = some assessmentStep ∧ consent = some consentStep ∧
        assessmentStep < consentStep

theorem waterUseRequiresPriorAssessment
    (inRiverLakeZone : Bool) (assessment consent : Option Nat)
    (h : article16ProjectComplies true inRiverLakeZone true assessment consent) :
    ∃ assessmentStep consentStep : Nat,
      assessment = some assessmentStep ∧ consent = some consentStep ∧
        assessmentStep < consentStep :=
  h ⟨rfl, Or.inr rfl⟩

example : article16ProjectComplies true true false (some 3) (some 4) := by
  intro _
  exact ⟨3, 4, rfl, rfl, by decide⟩

example : ¬ article16ProjectComplies true false true (some 4) (some 3) := by
  intro h
  obtain ⟨a, c, ha, hc, hOrder⟩ := waterUseRequiresPriorAssessment false _ _ h
  have ha' : 4 = a := Option.some.inj ha
  have hc' : 3 = c := Option.some.inj hc
  exact (by decide : ¬ 4 < 3) (ha' ▸ hc' ▸ hOrder)
```

</details>

> 第三十条　公安机关交通管理部门可以根据景区道路和车流、客流、大型群众性活动等具体情况，依法对机动车、非机动车、行人采取限制通行、禁止通行等措施。

[第 30 条 · 景区通行措施的授权条件 · 查看 Lean 形式化](蚌埠市龙子湖景区条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区通行措施的授权条件。公安机关交通管理部门可根据景区道路、车流、客流、大型群众性活动等具体情况，依法对机动车、非机动车和行人采取限行、禁行等措施 -/
inductive RoadUser where
  | motorVehicle | nonMotorVehicle | pedestrian
  deriving DecidableEq

inductive PassageMeasure where
  | restriction | prohibition | otherPassageMeasure
  deriving DecidableEq

def trafficMeasureAllowed (trafficPolice basedOnLocalConditions lawful : Bool)
    (_roadUser : RoadUser) (_measure : PassageMeasure) : Bool :=
  trafficPolice && basedOnLocalConditions && lawful

theorem noTrafficAuthorityWithoutLegalBasis (police conditions : Bool)
    (roadUser : RoadUser) (measure : PassageMeasure) :
    trafficMeasureAllowed police conditions false roadUser measure = false := by
  cases police <;> cases conditions <;> rfl

example : trafficMeasureAllowed true true true .pedestrian .restriction = true := by decide
example : trafficMeasureAllowed true false true .nonMotorVehicle .prohibition = false := by decide
example : trafficMeasureAllowed false true true .motorVehicle .restriction = false := by decide
```

</details>

> 第四十一条　违反本条例规定的行为，依照有关法律、法规的规定，有关部门已经予以处罚的，风景名胜区管理机构不再处罚。

[第 41 条 · 全条 · 查看 Lean 形式化](蚌埠市龙子湖景区条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。有关部门已经依照有关法律、法规处罚同一违反本条例规定的行为时，风景名胜区管理机构不得再次处罚 -/
def article41Complies
    (violatesRegulation alreadyPenalizedByRelevantDepartment priorPenaltyHasLegalBasis
      scenicAuthorityPenalizes : Bool) : Prop :=
  (violatesRegulation = true ∧ alreadyPenalizedByRelevantDepartment = true ∧
    priorPenaltyHasLegalBasis = true) →
    scenicAuthorityPenalizes = false

theorem priorLawfulPenaltyPrecludesRepeat
    (violatesRegulation alreadyPenalizedByRelevantDepartment priorPenaltyHasLegalBasis
      scenicAuthorityPenalizes : Bool)
    (h : article41Complies violatesRegulation alreadyPenalizedByRelevantDepartment
      priorPenaltyHasLegalBasis scenicAuthorityPenalizes)
    (hViolation : violatesRegulation = true)
    (hPriorPenalty : alreadyPenalizedByRelevantDepartment = true)
    (hRepeat : scenicAuthorityPenalizes = true) :
    priorPenaltyHasLegalBasis = false := by
  cases priorPenaltyHasLegalBasis with
  | false => rfl
  | true =>
    exact Bool.noConfusion (hRepeat.symm.trans (h ⟨hViolation, hPriorPenalty, rfl⟩))

example : article41Complies true true true false := by
  unfold article41Complies
  decide

example : ¬ article41Complies true true true true := by
  unfold article41Complies
  decide
```

</details>

### [蚌埠市促进智能传感产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d)

索引公布日 2026-01-08。

> 第二十条　本条例自2026年3月1日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [蚌埠市人民代表大会及其常务委员会立法程序规定](原文/蚌埠市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413) | 35 | [1](蚌埠市人民代表大会及其常务委员会立法程序规定.lean#L11) · [2](蚌埠市人民代表大会及其常务委员会立法程序规定.lean#L29) · [第 3 条 · 主体许可行为](条文补录901.lean#L12) · [第 4 条 · 报告报送要求](条文补录2401.lean#L11) · [第 5 条 · 组织实施主体](条文补录2201.lean#L12) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 8 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L15) · [第 10 条 · 明确事项核对](条文补录3001.lean#L12) · [第 11 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 14 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L12) · [18](蚌埠市人民代表大会及其常务委员会立法程序规定.lean#L49) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 过半数](条文补录101.lean#L26) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [22](蚌埠市人民代表大会及其常务委员会立法程序规定.lean#L70) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 阶段义务](条文补录501.lean#L15) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 26 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 27 条 · 期限余量](数值规则.lean#L11) · [第 28 条 · 日数余量](条文补录001.lean#L14) · [第 29 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 30 条 · 决定审批主体](条文补录2201.lean#L25) · [第 31 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 32 条 · 过半数](条文补录101.lean#L42) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 34 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 35 条 · 何时开始施行](条文补录001.lean#L28) |
| [蚌埠市公共资源交易监督管理条例](原文/蚌埠市公共资源交易监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L266) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 并列五项任务](条文补录1101.lean#L182) · [第 5 条 · 分项义务](条文补录301.lean#L283) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 8 条 · 禁止行为](条文补录001.lean#L117) · [第 9 条 · 禁止行为](条文补录001.lean#L139) · [第 10 条 · 条件义务](条文补录401.lean#L80) · [第 11 条 · 禁止行为](条文补录001.lean#L157) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 14 条 · 期限余量](数值规则.lean#L72) · [第 15 条 · 并列时效核对](条文补录2301.lean#L12) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 17 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 18 条 · 鼓励事项](条文补录1501.lean#L40) · [19](蚌埠市公共资源交易监督管理条例.lean#L11) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L57) · [第 24 条 · 何时开始施行](条文补录001.lean#L178) |
| [蚌埠市养犬管理条例](原文/蚌埠市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 公告发布主体](条文补录2201.lean#L51) · [第 5 条 · 并列三项任务](条文补录1101.lean#L195) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 及时办理](条文补录1201.lean#L78) · [第 8 条 · 明示途径核对](条文补录2701.lean#L12) · [第 9 条 · 工作日数余量](条文补录001.lean#L191) · [10](蚌埠市养犬管理条例.lean#L55) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 12 条 · 全部条件](条文补录001.lean#L206) · [第 13 条 · 期限余量](数值规则.lean#L86) · [第 14 条 · 工作日数余量](条文补录001.lean#L223) · [第 15 条 · 任一情形](条文补录001.lean#L240) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 分项义务](条文补录301.lean#L305) · [第 18 条 · 分项义务](条文补录301.lean#L324) · [第 19 条 · 立即办理](条文补录1201.lean#L91) · [第 20 条 · 禁止行为](条文补录001.lean#L259) · [第 21 条 · 分句条件义务](条文补录601.lean#L92) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 鼓励事项](条文补录1501.lean#L54) · [第 24 条 · 数量下限](条文补录101.lean#L128) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [27](蚌埠市养犬管理条例.lean#L11) · [第 28 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 29 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 30 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L276) · [第 32 条 · 罚款区间](条文补录001.lean#L297) · [第 33 条 · 任一情形](条文补录001.lean#L315) · [第 34 条 · 法律法规转致](条文补录1001.lean#L39) · [第 35 条 · 日数余量](条文补录001.lean#L332) · [第 36 条 · 何时开始施行](条文补录14202.lean#L28) |
| [蚌埠市农药包装废弃物回收处置条例](原文/蚌埠市农药包装废弃物回收处置条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44) | 24 | [1](蚌埠市农药包装废弃物回收处置条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L344) · [3](蚌埠市农药包装废弃物回收处置条例.lean#L30) · [第 4 条 · 并列四项任务](条文补录1101.lean#L208) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [6](蚌埠市农药包装废弃物回收处置条例.lean#L50) · [7](蚌埠市农药包装废弃物回收处置条例.lean#L70) · [第 8 条 · 及时办理](条文补录1201.lean#L104) · [9](蚌埠市农药包装废弃物回收处置条例.lean#L93) · [第 10 条 · 义务](行为规范001.lean#L64) · [11](蚌埠市农药包装废弃物回收处置条例.lean#L110) · [第 12 条 · 数量上限](条文补录101.lean#L146) · [第 13 条 · 普遍禁止](条文补录701.lean#L27) · [14](蚌埠市农药包装废弃物回收处置条例.lean#L132) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L38) · [16](蚌埠市农药包装废弃物回收处置条例.lean#L151) · [第 17 条 · 义务](行为规范001.lean#L68) · [18](蚌埠市农药包装废弃物回收处置条例.lean#L171) · [第 19 条 · 罚款区间](条文补录001.lean#L345) · [第 20 条 · 罚款区间](数值规则.lean#L100) · [21](蚌埠市农药包装废弃物回收处置条例.lean#L189) · [第 22 条 · 法律行政法规转致](条文补录1001.lean#L52) · [23](蚌埠市农药包装废弃物回收处置条例.lean#L207) · [24](蚌埠市农药包装废弃物回收处置条例.lean#L227) |
| [蚌埠市医疗废物管理条例](原文/蚌埠市医疗废物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d) | 27 | [1](蚌埠市医疗废物管理条例.lean#L11) · [2](蚌埠市医疗废物管理条例.lean#L29) · [3](蚌埠市医疗废物管理条例.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L75) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L79) · [7](蚌埠市医疗废物管理条例.lean#L70) · [第 8 条 · 义务](行为规范001.lean#L83) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 10 条 · 义务](行为规范001.lean#L87) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 12 条 · 阶段义务](条文补录501.lean#L80) · [第 13 条 · 义务](行为规范001.lean#L91) · [第 14 条 · 义务](行为规范001.lean#L95) · [第 15 条 · 义务](行为规范001.lean#L99) · [16](蚌埠市医疗废物管理条例.lean#L88) · [第 17 条 · 义务](行为规范001.lean#L103) · [18](蚌埠市医疗废物管理条例.lean#L101) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 主体权利行使](条文补录901.lean#L64) · [21](蚌埠市医疗废物管理条例.lean#L125) · [22](蚌埠市医疗废物管理条例.lean#L145) · [第 23 条 · 罚款区间](数值规则.lean#L113) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L107) · [27](蚌埠市医疗废物管理条例.lean#L165) |
| [蚌埠市城市生活垃圾管理条例](原文/蚌埠市城市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L361) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 直接负责事项](条文补录801.lean#L101) · [第 8 条 · 义务](行为规范001.lean#L114) · [第 9 条 · 鼓励事项](条文补录1501.lean#L68) · [第 10 条 · 会同办理](条文补录1201.lean#L117) · [第 11 条 · 条件义务](条文补录401.lean#L119) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 13 条 · 禁止](行为规范001.lean#L118) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 18 条 · 鼓励事项](条文补录1501.lean#L82) · [第 19 条 · 义务](行为规范001.lean#L122) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 22 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L131) · [26](蚌埠市城市生活垃圾管理条例.lean#L11) · [第 27 条 · 数量上限](条文补录101.lean#L159) · [第 28 条 · 条件与行为同案核对](条文补录14801.lean#L11) · [第 29 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 30 条 · 提前量](条文补录101.lean#L173) · [第 31 条 · 并列四项任务](条文补录1101.lean#L221) · [第 32 条 · 并列义务](条文补录401.lean#L132) · [第 33 条 · 义务](行为规范001.lean#L126) · [第 34 条 · 义务](行为规范001.lean#L130) · [第 35 条 · 义务](行为规范001.lean#L134) · [36](蚌埠市城市生活垃圾管理条例.lean#L30) · [第 37 条 · 罚款区间](数值规则.lean#L131) · [第 38 条 · 罚款区间](条文补录001.lean#L359) · [第 39 条 · 责令事项核对](条文补录2601.lean#L12) · [第 40 条 · 任一情形](条文补录001.lean#L372) · [第 41 条 · 任一情形](条文补录001.lean#L389) · [第 42 条 · 罚款区间](条文补录001.lean#L406) · [第 43 条 · 任一情形](条文补录001.lean#L419) · [第 44 条 · 责任转致核对](条文补录3301.lean#L12) · [第 45 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 46 条 · 何时开始施行](条文补录14202.lean#L42) |
| [蚌埠市城市管理执法条例](原文/蚌埠市城市管理执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 完整前件与适用依据分支](条文补录14201.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [6](蚌埠市城市管理执法条例.lean#L11) · [第 7 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 8 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 9 条 · 办理管理主体](条文补录2201.lean#L64) · [第 10 条 · 义务](行为规范001.lean#L141) · [第 11 条 · 分句条件义务](条文补录601.lean#L144) · [第 12 条 · 条件义务](条文补录401.lean#L145) · [第 13 条 · 分句条件义务](条文补录601.lean#L157) · [14](蚌埠市城市管理执法条例.lean#L30) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 17 条 · 并列两项任务](条文补录1101.lean#L234) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 20 条 · 及时办理](条文补录1201.lean#L130) · [第 21 条 · 期限余量](数值规则.lean#L144) · [第 22 条 · 义务](行为规范001.lean#L145) · [第 23 条 · 及时办理](条文补录1201.lean#L143) · [第 24 条 · 加强工作](条文补录1701.lean#L51) · [第 25 条 · 分句条件义务](条文补录601.lean#L170) · [第 26 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 27 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 29 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 31 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 32 条 · 何时开始施行](条文补录14202.lean#L56) |
| [蚌埠市城市管理条例](原文/蚌埠市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](蚌埠市城市管理条例.lean#L11) · [4](蚌埠市城市管理条例.lean#L24) · [第 5 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 6 条 · 并列义务](条文补录401.lean#L158) · [7](蚌埠市城市管理条例.lean#L38) · [第 8 条 · 条件义务](条文补录401.lean#L171) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 10 条 · 罚款区间](条文补录001.lean#L436) · [第 11 条 · 罚款区间](条文补录001.lean#L453) · [第 12 条 · 并列三项任务](条文补录1101.lean#L247) · [第 13 条 · 罚款区间](条文补录001.lean#L471) · [第 14 条 · 条件禁止](条文补录401.lean#L184) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 16 条 · 鼓励事项](条文补录1501.lean#L96) · [第 17 条 · 罚款区间](条文补录001.lean#L486) · [第 18 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 19 条 · 直接负责事项](条文补录801.lean#L131) · [第 20 条 · 罚款区间](条文补录001.lean#L505) · [第 21 条 · 分项义务](条文补录301.lean#L377) · [第 22 条 · 罚款区间](条文补录001.lean#L525) · [第 23 条 · 周期办理](条文补录1201.lean#L156) · [第 24 条 · 分项义务](条文补录301.lean#L396) · [第 25 条 · 分项义务](条文补录301.lean#L416) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 27 条 · 罚款区间](条文补录001.lean#L544) · [第 28 条 · 罚款区间](条文补录001.lean#L562) · [第 29 条 · 罚款区间](条文补录001.lean#L577) · [第 30 条 · 罚款区间](条文补录001.lean#L592) · [第 31 条 · 罚款区间](条文补录001.lean#L606) · [第 32 条 · 罚款区间](数值规则.lean#L162) · [33](蚌埠市城市管理条例.lean#L52) · [第 34 条 · 条件义务](条文补录401.lean#L197) · [第 35 条 · 罚款区间](条文补录001.lean#L621) · [第 36 条 · 罚款区间](条文补录001.lean#L637) · [第 37 条 · 罚款区间](条文补录001.lean#L655) · [第 38 条 · 分项义务](条文补录301.lean#L435) · [第 39 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 40 条 · 层级履行核对](条文补录4701.lean#L73) · [第 41 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L91) · [43](蚌埠市城市管理条例.lean#L71) · [第 44 条 · 表彰适用对象核对](条文补录4801.lean#L12) · [第 45 条 · 层级职责核对](条文补录4701.lean#L88) · [第 46 条 · 义务](行为规范001.lean#L152) · [第 47 条 · 任一情形](条文补录001.lean#L672) · [第 48 条 · 法律法规转致](条文补录1001.lean#L78) · [第 49 条 · 何时开始施行](条文补录14401.lean#L14) |
| [蚌埠市城镇绿化条例](原文/蚌埠市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 4 条 · 职责分工事项](条文补录801.lean#L146) · [5](蚌埠市城镇绿化条例.lean#L11) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 7 条 · 主体许可行为](条文补录901.lean#L77) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 组织活动](条文补录1701.lean#L64) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 11 条 · 会同办理](条文补录1201.lean#L182) · [第 12 条 · 义务](行为规范001.lean#L159) · [第 13 条 · 数量下限](条文补录101.lean#L185) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 比例下限](条文补录101.lean#L203) · [第 16 条 · 数量上限](条文补录101.lean#L218) · [第 17 条 · 督促职责核对](条文补录2801.lean#L52) · [第 18 条 · 通知告知要求](条文补录2401.lean#L24) · [第 19 条 · 比例下限](条文补录101.lean#L234) · [第 20 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 21 条 · 条件义务](条文补录401.lean#L210) · [第 22 条 · 工作日数余量](条文补录001.lean#L691) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 24 条 · 办理程度核对](条文补录2501.lean#L78) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 26 条 · 禁止](行为规范001.lean#L163) · [第 27 条 · 普遍禁止](条文补录701.lean#L40) · [第 28 条 · 禁止](行为规范001.lean#L167) · [第 29 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L171) · [第 31 条 · 禁止行为](条文补录001.lean#L705) · [第 32 条 · 并列三项任务](条文补录1101.lean#L260) · [33](蚌埠市城镇绿化条例.lean#L27) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 35 条 · 罚款区间](数值规则.lean#L176) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L91) · [37](蚌埠市城镇绿化条例.lean#L43) · [第 38 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [39](蚌埠市城镇绿化条例.lean#L57) · [第 40 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 41 条 · 义务](行为规范001.lean#L175) · [第 42 条 · 何时开始施行](条文补录14401.lean#L28) |
| [蚌埠市文明行为促进条例](原文/蚌埠市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L532) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 8 条 · 分项义务](条文补录301.lean#L549) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 10 条 · 禁止行为](条文补录001.lean#L769) · [第 11 条 · 禁止行为](条文补录001.lean#L787) · [第 12 条 · 禁止行为](条文补录001.lean#L809) · [第 13 条 · 禁止行为](条文补录001.lean#L833) · [第 14 条 · 禁止行为](条文补录001.lean#L854) · [第 15 条 · 禁止行为](条文补录001.lean#L872) · [第 16 条 · 义务](行为规范001.lean#L212) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 18 条 · 并列三项任务](条文补录1101.lean#L299) · [第 19 条 · 并列两项任务](条文补录1101.lean#L312) · [第 20 条 · 并列两项任务](条文补录1101.lean#L325) · [第 21 条 · 义务](行为规范001.lean#L216) · [第 22 条 · 义务](行为规范001.lean#L220) · [第 23 条 · 义务](行为规范001.lean#L224) · [第 24 条 · 义务](行为规范001.lean#L228) · [第 25 条 · 义务](行为规范001.lean#L232) · [第 26 条 · 义务](行为规范001.lean#L236) · [第 27 条 · 义务](行为规范001.lean#L240) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 29 条 · 分句条件义务](条文补录601.lean#L196) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 31 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 32 条 · 鼓励事项](条文补录1501.lean#L152) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 34 条 · 义务](行为规范001.lean#L244) · [第 35 条 · 鼓励事项](条文补录1501.lean#L166) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L129) · [37](蚌埠市文明行为促进条例.lean#L11) · [第 38 条 · 责任转致核对](条文补录3301.lean#L26) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 40 条 · 何时开始施行](条文补录14202.lean#L84) |
| [蚌埠市电动自行车管理规定](原文/蚌埠市电动自行车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L577) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 7 条 · 条件义务](条文补录401.lean#L275) · [第 8 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L28) · [9](蚌埠市电动自行车管理规定.lean#L65) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 12 条 · 分项禁止](条文补录301.lean#L593) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [14](蚌埠市电动自行车管理规定.lean#L16) · [第 15 条 · 法律法规转致](条文补录1001.lean#L130) · [第 16 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 17 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 18 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 19 条 · 何时开始施行](条文补录001.lean#L891) |
| [蚌埠市院前医疗急救条例](原文/蚌埠市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe) | 45 | [1](蚌埠市院前医疗急救条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L615) · [3](蚌埠市院前医疗急救条例.lean#L32) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 分项义务](条文补录301.lean#L631) · [第 6 条 · 分项义务](条文补录301.lean#L653) · [第 7 条 · 义务](行为规范001.lean#L251) · [第 8 条 · 义务](行为规范001.lean#L255) · [第 9 条 · 分项义务](条文补录301.lean#L675) · [第 10 条 · 分项义务](条文补录301.lean#L696) · [第 11 条 · 并列时效核对](条文补录2301.lean#L40) · [第 12 条 · 义务](行为规范001.lean#L259) · [13](蚌埠市院前医疗急救条例.lean#L55) · [14](蚌埠市院前医疗急救条例.lean#L70) · [第 15 条 · 条件义务](条文补录401.lean#L288) · [16](蚌埠市院前医疗急救条例.lean#L88) · [第 17 条 · 并列四项任务](条文补录1101.lean#L338) · [18](蚌埠市院前医疗急救条例.lean#L106) · [第 19 条 · 义务](行为规范001.lean#L263) · [20](蚌埠市院前医疗急救条例.lean#L120) · [第 21 条 · 阶段义务](条文补录501.lean#L93) · [第 22 条 · 条件许可行为](条文补录901.lean#L90) · [第 23 条 · 条件义务](条文补录401.lean#L301) · [第 24 条 · 任一情形](条文补录001.lean#L904) · [第 25 条 · 立即办理](条文补录1201.lean#L221) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 27 条 · 义务](行为规范001.lean#L267) · [第 28 条 · 义务](行为规范001.lean#L271) · [29](蚌埠市院前医疗急救条例.lean#L138) · [第 30 条 · 鼓励事项](条文补录1501.lean#L180) · [第 31 条 · 义务](行为规范001.lean#L275) · [32](蚌埠市院前医疗急救条例.lean#L154) · [33](蚌埠市院前医疗急救条例.lean#L182) · [第 34 条 · 制定编制主体](条文补录2201.lean#L77) · [35](蚌埠市院前医疗急救条例.lean#L208) · [第 36 条 · 条件许可行为](条文补录901.lean#L103) · [第 37 条 · 周期办理](条文补录1201.lean#L234) · [第 38 条 · 明示途径核对](条文补录2701.lean#L64) · [第 39 条 · 义务](行为规范001.lean#L279) · [第 40 条 · 法律法规转致](条文补录1001.lean#L143) · [第 41 条 · 罚款区间](条文补录001.lean#L922) · [第 42 条 · 罚款区间](数值规则.lean#L225) · [第 43 条 · 罚款区间](条文补录001.lean#L935) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 45 条 · 何时开始施行](条文补录001.lean#L948) |
| [蚌埠市非物质文化遗产条例](原文/蚌埠市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L716) · [3](蚌埠市非物质文化遗产条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 分项义务](条文补录301.lean#L732) · [第 7 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 8 条 · 期限余量](数值规则.lean#L238) · [第 9 条 · 主体许可行为](条文补录901.lean#L116) · [10](蚌埠市非物质文化遗产条例.lean#L30) · [第 11 条 · 按项核对权利行使](条文补录9301.lean#L80) · [第 12 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 14 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 15 条 · 按项核对权利行使](条文补录9301.lean#L114) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 17 条 · 层级履行核对](条文补录4701.lean#L133) · [第 18 条 · 支持事项](条文补录1501.lean#L194) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 21 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 22 条 · 层级履行核对](条文补录4701.lean#L148) · [第 23 条 · 政策表述与资格](条文补录1901.lean#L167) · [第 24 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 27 条 · 任一情形](条文补录001.lean#L961) · [第 28 条 · 责令事项核对](条文补录2601.lean#L26) · [第 29 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 30 条 · 法律法规转致](条文补录1001.lean#L156) · [第 31 条 · 并列分句核对义务与可选行为](条文补录16501.lean#L12) · [第 32 条 · 何时开始施行](条文补录14401.lean#L42) |
| [蚌埠市龙子湖景区条例](原文/蚌埠市龙子湖景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 4 条 · 义务](行为规范001.lean#L286) · [5](蚌埠市龙子湖景区条例.lean#L88) · [6](蚌埠市龙子湖景区条例.lean#L107) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 8 条 · 条件义务](条文补录401.lean#L314) · [第 9 条 · 分句条件义务](条文补录601.lean#L209) · [第 10 条 · 义务](行为规范001.lean#L290) · [第 11 条 · 协调关系核对](条文补录2701.lean#L77) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 13 条 · 义务](行为规范001.lean#L294) · [第 14 条 · 义务](行为规范001.lean#L298) · [第 15 条 · 义务](行为规范001.lean#L302) · [16](蚌埠市龙子湖景区条例.lean#L11) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 18 条 · 普遍禁止](条文补录701.lean#L157) · [第 19 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L12) · [第 20 条 · 周期办理](条文补录1201.lean#L247) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 22 条 · 分项禁止](条文补录301.lean#L757) · [第 23 条 · 义务](行为规范001.lean#L306) · [第 24 条 · 义务](行为规范001.lean#L310) · [第 25 条 · 义务](行为规范001.lean#L314) · [第 26 条 · 条件义务](条文补录401.lean#L327) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 29 条 · 义务](行为规范001.lean#L318) · [30](蚌埠市龙子湖景区条例.lean#L127) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 32 条 · 罚款区间](数值规则.lean#L258) · [第 33 条 · 罚款区间](条文补录001.lean#L979) · [第 34 条 · 罚款区间](条文补录001.lean#L992) · [第 35 条 · 罚款区间](条文补录001.lean#L1008) · [第 36 条 · 罚款区间](条文补录001.lean#L1021) · [第 37 条 · 罚款区间](条文补录001.lean#L1039) · [第 38 条 · 罚款区间](条文补录001.lean#L1066) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L169) · [41](蚌埠市龙子湖景区条例.lean#L44) · [第 42 条 · 责任转致核对](条文补录3301.lean#L40) · [第 43 条 · 何时开始施行](条文补录14202.lean#L98) |
| [蚌埠市优化营商环境条例](原文/蚌埠市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 义务](行为规范001.lean#L12) · [第 4 条 · 并列四项任务](条文补录1101.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 加强工作](条文补录1701.lean#L12) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 11 条 · 条件义务](条文补录401.lean#L41) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L13) · [第 13 条 · 办理程度核对](条文补录2501.lean#L13) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 15 条 · 并列三项任务](条文补录1101.lean#L26) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 21 条 · 依规办理核对](条文补录3801.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L20) · [第 23 条 · 及时办理](条文补录1201.lean#L13) · [第 24 条 · 并列三项任务](条文补录1101.lean#L52) · [第 25 条 · 及时办理](条文补录1201.lean#L26) · [第 26 条 · 并列两项任务](条文补录1101.lean#L65) · [第 27 条 · 义务](行为规范001.lean#L24) · [第 28 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 29 条 · 层级履行核对](条文补录4701.lean#L13) · [第 30 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 31 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 32 条 · 何时开始施行](条文补录001.lean#L41) |
| [蚌埠市住宅物业管理条例](原文/蚌埠市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 分项义务](条文补录301.lean#L46) · [第 6 条 · 分项义务](条文补录301.lean#L72) · [第 7 条 · 村居委员会职责](条文补录701.lean#L14) · [第 8 条 · 加强工作](条文补录1701.lean#L25) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 10 条 · 义务](行为规范001.lean#L31) · [第 11 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 14 条 · 条件许可行为](条文补录901.lean#L25) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 16 条 · 鼓励事项](条文补录1501.lean#L12) · [第 17 条 · 数量下限](条文补录101.lean#L55) · [第 18 条 · 可选决策程序](条文补录3101.lean#L40) · [第 19 条 · 分项禁止](条文补录301.lean#L97) · [第 20 条 · 数量上限](条文补录101.lean#L76) · [第 21 条 · 并列义务](条文补录401.lean#L54) · [第 22 条 · 数量上限](条文补录101.lean#L88) · [第 23 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 24 条 · 义务](行为规范001.lean#L35) · [第 25 条 · 并列四项任务](条文补录1101.lean#L78) · [第 26 条 · 阶段义务](条文补录501.lean#L28) · [第 27 条 · 分句条件义务](条文补录601.lean#L27) · [第 28 条 · 办理管理主体](条文补录2201.lean#L38) · [第 29 条 · 条件许可行为](条文补录901.lean#L38) · [第 30 条 · 分项义务](条文补录301.lean#L124) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 32 条 · 条件许可行为](条文补录901.lean#L51) · [第 33 条 · 义务](行为规范001.lean#L39) · [第 34 条 · 分项禁止](条文补录301.lean#L147) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 36 条 · 分项禁止](条文补录301.lean#L175) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 38 条 · 阶段义务](条文补录501.lean#L41) · [第 39 条 · 可选办理方式](条文补录3101.lean#L54) · [第 40 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 42 条 · 分句条件义务](条文补录601.lean#L53) · [第 43 条 · 会同办理](条文补录1201.lean#L52) · [第 44 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 46 条 · 并列五项任务](条文补录1101.lean#L91) · [第 47 条 · 法律法规转致](条文补录1001.lean#L13) · [第 48 条 · 罚款上限](条文补录101.lean#L105) · [第 49 条 · 罚款区间](数值规则.lean#L38) · [第 50 条 · 罚款区间](条文补录001.lean#L54) · [第 51 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 52 条 · 何时开始施行](条文补录001.lean#L67) |
| [蚌埠市促进智能传感产业发展条例](原文/蚌埠市促进智能传感产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L207) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L46) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 层级履行核对](条文补录4701.lean#L28) · [第 8 条 · 并列三项任务](条文补录1101.lean#L104) · [第 9 条 · 层级履行核对](条文补录4701.lean#L43) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 11 条 · 并列四项任务](条文补录1101.lean#L117) · [第 12 条 · 并列四项任务](条文补录1101.lean#L130) · [第 13 条 · 促进职责核对](条文补录2801.lean#L39) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L50) · [第 16 条 · 并列三项任务](条文补录1101.lean#L143) · [第 17 条 · 层级履行核对](条文补录4701.lean#L58) · [第 18 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 19 条 · 另有规定援引核对](条文补录8001.lean#L11) · [20](施行日期.lean#L1) |
| [蚌埠市停车管理条例](原文/蚌埠市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L224) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 并列四项任务](条文补录1101.lean#L156) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 办理程度核对](条文补录2501.lean#L52) · [第 8 条 · 分句条件义务](条文补录601.lean#L66) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [第 11 条 · 可选办理方式](条文补录3101.lean#L68) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 14 条 · 鼓励事项](条文补录1501.lean#L26) · [第 15 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 16 条 · 条件义务](条文补录401.lean#L67) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 18 条 · 并列两项任务](条文补录1101.lean#L169) · [第 19 条 · 加强工作](条文补录1701.lean#L38) · [第 20 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 22 条 · 期限余量](数值规则.lean#L51) · [第 23 条 · 罚款区间](条文补录001.lean#L80) · [第 24 条 · 罚款区间](条文补录001.lean#L95) · [第 25 条 · 会同办理](条文补录1201.lean#L65) · [第 26 条 · 分项义务](条文补录301.lean#L240) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 28 条 · 数量上限](条文补录101.lean#L116) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 30 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 31 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L11) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 33 条 · 何时开始施行](条文补录14202.lean#L14) |
| [蚌埠市大遗址保护条例](原文/蚌埠市大遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L453) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [第 5 条 · 分项义务](条文补录301.lean#L470) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 条件义务](条文补录401.lean#L223) · [第 8 条 · 并列依据核对](条文补录2301.lean#L26) · [第 9 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 10 条 · 及时办理](条文补录1201.lean#L195) · [第 11 条 · 日数余量](条文补录001.lean#L726) · [第 12 条 · 义务](行为规范001.lean#L182) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 14 条 · 加强工作](条文补录1701.lean#L77) · [第 15 条 · 义务](行为规范001.lean#L186) · [第 16 条 · 并列三项任务](条文补录1101.lean#L273) · [第 17 条 · 办理程度核对](条文补录2501.lean#L91) · [第 18 条 · 层级权限核对](条文补录4701.lean#L103) · [第 19 条 · 义务](行为规范001.lean#L190) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 21 条 · 明示途径核对](条文补录2701.lean#L51) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 23 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 24 条 · 任一情形](条文补录001.lean#L740) · [第 25 条 · 罚款区间](数值规则.lean#L197) · [第 26 条 · 法律法规转致](条文补录1001.lean#L104) · [第 27 条 · 何时开始施行](条文补录14202.lean#L70) |
| [蚌埠市居家养老服务条例](原文/蚌埠市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L493) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 分项义务](条文补录301.lean#L510) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 9 条 · 村居委员会职责](条文补录701.lean#L79) · [第 10 条 · 层级履行核对](条文补录4701.lean#L118) · [第 11 条 · 支持事项](条文补录1501.lean#L124) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 13 条 · 条件义务](条文补录401.lean#L236) · [第 14 条 · 鼓励职责核对](条文补录2801.lean#L65) · [第 15 条 · 条件义务](条文补录401.lean#L249) · [第 16 条 · 鼓励事项](条文补录1501.lean#L138) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 18 条 · 可选行为及其限定核对](条文补录14802.lean#L12) · [第 19 条 · 村居委员会职责](条文补录701.lean#L92) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 22 条 · 并列两项任务](条文补录1101.lean#L286) · [第 23 条 · 义务](行为规范001.lean#L197) · [第 24 条 · 并列义务](条文补录401.lean#L262) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 26 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 28 条 · 义务](行为规范001.lean#L201) · [第 29 条 · 罚款区间](数值规则.lean#L210) · [第 30 条 · 倍数罚款](条文补录101.lean#L250) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L117) · [第 33 条 · 义务](行为规范001.lean#L205) · [第 34 条 · 何时开始施行](条文补录001.lean#L756) |
| [（已记录）蚌埠市电梯安全管理条例](原文/（已记录）蚌埠市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 并列两项任务](条文补录1101.lean#L351) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 义务](行为规范001.lean#L325) · [第 7 条 · 义务](行为规范001.lean#L329) · [第 8 条 · 与字限定与同案行为核对](条文补录8101.lean#L71) · [第 9 条 · 阶段义务](条文补录501.lean#L106) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 12 条 · 分句条件禁止](条文补录601.lean#L222) · [第 13 条 · 另有约定援引核对](条文补录8001.lean#L26) · [第 14 条 · 日数余量](条文补录001.lean#L1079) · [第 15 条 · 日数余量](条文补录001.lean#L1103) · [第 16 条 · 分项禁止](条文补录301.lean#L786) · [第 17 条 · 期限余量](数值规则.lean#L272) · [第 18 条 · 数量下限](条文补录101.lean#L264) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 20 条 · 工作日数余量](条文补录001.lean#L1120) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 22 条 · 阶段义务](条文补录501.lean#L119) · [第 23 条 · 可选行为记录](条文补录9901.lean#L12) · [第 24 条 · 并列行为核对](条文补录2301.lean#L54) · [第 25 条 · 立即办理](条文补录1201.lean#L260) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 27 条 · 条件义务](条文补录401.lean#L340) · [第 28 条 · 并列四项任务](条文补录1101.lean#L364) · [第 29 条 · 罚款区间](条文补录001.lean#L1138) · [第 30 条 · 罚款区间](条文补录001.lean#L1154) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 32 条 · 罚款区间](条文补录001.lean#L1167) · [第 33 条 · 罚款区间](条文补录001.lean#L1183) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 35 条 · 法律法规转致](条文补录1001.lean#L208) · [第 36 条 · 何时开始施行](条文补录14202.lean#L112) |
