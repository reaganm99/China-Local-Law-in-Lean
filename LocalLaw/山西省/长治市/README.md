# 长治市地方性法规

[返回山西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 22 件**　共归档 22 件，其中 4 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 796 / 796 个可计条号，其中 778 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [长治市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541)

索引公布日 2024-02-01，施行日 2024-05-01。

> 第三十条　住宅建设项目配建幼儿园所需用地，符合《划拨用地目录》中非营利性教育设施用地有关规定，经有批准权的人民政府批准，以划拨方式供地；住宅建设项目配建营利性幼儿园所需用地，以出让方式供地。
> 在保障适龄儿童幼儿园学位供给基础上，可以适当增加用地面积建设幼儿园托班，用于招收2至3岁的幼儿。

[第 30 条 · 住宅建设项目配建幼儿园的供地方式 · 查看 Lean 形式化](长治市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅建设项目配建幼儿园的供地方式。营利性幼儿园以出让方式供地；符合划拨用地目录有关规定、经有批准权的人民政府批准的非营利性教育设施用地以划拨方式供地。 -/
inductive KindergartenLandSupply where
  | allocation
  | grant
  | undetermined
  deriving DecidableEq

def kindergartenLandSupply (forProfit catalogueEligible approved : Bool) : KindergartenLandSupply :=
  if forProfit then .grant
  else if catalogueEligible && approved then .allocation
  else .undetermined

theorem allocationNeedsApproval (catalogueEligible : Bool) :
    kindergartenLandSupply false catalogueEligible false ≠ .allocation := by
  cases catalogueEligible <;> decide

example : kindergartenLandSupply false true true = .allocation := by decide
example : kindergartenLandSupply false true false ≠ .allocation := by decide
example : kindergartenLandSupply true false false = .grant := by decide
```

</details>

> 第三十一条　配建的居民住宅小区幼儿园的性质、建设规模、建设标准、建设时序、移交方式、移交期限、违约责任等主要事项应当作为国有土地使用权划拨决定书公告和合同、国有土地使用权出让公告和合同的组成部分予以明确。

[第 31 条 · 配建住宅小区幼儿园的供地文书所列主要事项 · 查看 Lean 形式化](长治市中小学校幼儿园规划建设条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配建住宅小区幼儿园的供地文书所列主要事项。供地文书应明确幼儿园性质、建设规模、建设标准、建设时序、移交方式、移交期限和违约责任等主要事项。 -/
def listedKindergartenTerms (nature scale standards schedule handoverMethod handoverDeadline breachLiability : Bool) :
    Bool :=
  nature && scale && standards && schedule && (handoverMethod && handoverDeadline) && breachLiability

theorem handoverTermsExplicit {nature scale standards schedule handoverMethod handoverDeadline breachLiability : Bool}
    (h : listedKindergartenTerms nature scale standards schedule handoverMethod handoverDeadline breachLiability = true) :
    handoverMethod = true ∧ handoverDeadline = true := by
  simp [listedKindergartenTerms, Bool.and_eq_true] at h
  exact h.1.2

example : listedKindergartenTerms true true true true true true true = true := by decide
example : listedKindergartenTerms true true true true true false true = false := by decide
```

</details>

### [长治市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe)

索引公布日 2019-01-31，施行日 2019-07-01。

> 第二十二条　犬只死亡的，养犬人应当按照动物防疫相关规定，将犬只尸体送至指定的无害化处理场所处理，不得随意处置。

[第 22 条 · 犬只死亡后的养犬人义务 · 查看 Lean 形式化](长治市养犬管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只死亡后的养犬人义务。按动物防疫规定送指定无害化处理场所处理，禁止随意处置 -/
def art22Satisfied (dogDied followedApplicableRules sentToDesignatedFacility
    disposedArbitrarily : Bool) : Bool :=
  !dogDied ||
    (followedApplicableRules && sentToDesignatedFacility && !disposedArbitrarily)

theorem arbitraryDisposalFailsDeathDuty :
    art22Satisfied true true true true = false := rfl

example : art22Satisfied true true true false = true := rfl
example : art22Satisfied true true false false = false := rfl
```

</details>

> 第三十五条　违反本条例第八条规定，在重点管理区域内饲养禁养犬或者繁殖、经营禁养犬的，由公安机关予以没收。

[第 35 条 · 违反第八条的没收 · 查看 Lean 形式化](长治市养犬管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第八条的没收。重点管理区域内饲养、繁殖或者经营禁养犬的，由公安机关没收 -/
inductive DogActivity where
  | keeping | breeding | trade | other
  deriving DecidableEq

inductive Art35Disposition where
  | confiscationByPublicSecurity | outsideArt35
  deriving DecidableEq

def art35Disposition (keyArea prohibitedDog : Bool) (activity : DogActivity) :
    Art35Disposition :=
  if keyArea && prohibitedDog && activity != .other then
    .confiscationByPublicSecurity
  else
    .outsideArt35

theorem tradeInKeyAreaTriggersConfiscation :
    art35Disposition true true .trade = .confiscationByPublicSecurity := rfl

example : art35Disposition true true .breeding = .confiscationByPublicSecurity := rfl
example : art35Disposition false true .keeping = .outsideArt35 := rfl
```

</details>

> 第三十六条　违反本条例第九条、第十八条第二款规定，在集体公寓、集体宿舍养犬，占用楼道、通道、走廊等公共区域养犬或者在重点管理区域内个人饲养犬只超出限养数量的，由公安机关予以警告，并责令改正；拒不改正的，没收犬只。

[第 36 条 · 违反列举养犬限制的处罚 · 查看 Lean 形式化](长治市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反列举养犬限制的处罚。集体公寓或宿舍养犬、占用公共区域养犬，或者重点管理区域内个人养犬超出限养数量的，由公安机关警告并责令改正；拒不改正则没收犬只。 -/
def article36Violation (collectiveHousing commonArea keyArea individual overLimit : Bool) : Bool :=
  collectiveHousing || commonArea || (keyArea && individual && overLimit)

def article36Confiscation
    (collectiveHousing commonArea keyArea individual overLimit refusedCorrection : Bool) : Bool :=
  article36Violation collectiveHousing commonArea keyArea individual overLimit && refusedCorrection

theorem overLimitRefusalConfiscation (collectiveHousing commonArea : Bool) :
    article36Confiscation collectiveHousing commonArea true true true true = true := by
  simp [article36Confiscation, article36Violation]

example : article36Confiscation true false false false false true = true := rfl
example : article36Confiscation false false false true true true = false := rfl
example : article36Confiscation false true false false false false = false := rfl
```

</details>

> 第四十六条　违反本条例第三十一条第二款规定，销售未取得检疫证明的犬只的，由动物卫生监督机构责令改正，处同类检疫合格犬只货值金额百分之十以上百分之五十以下罚款。

[第 46 条 · 无检疫证明销售的责令改正和罚款 · 查看 Lean 形式化](长治市养犬管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无检疫证明销售的责令改正和罚款。动物卫生监督机构责令改正，罚款金额为同类检疫合格犬只货值的百分之十至百分之五十，含两端 -/
def art46CorrectionByAnimalHealthAgency (sold hasCertificate : Bool) : Bool :=
  sold && !hasCertificate

def art46FineInRange (sold hasCertificate : Bool) (comparableValue fine : Nat) : Bool :=
  art46CorrectionByAnimalHealthAgency sold hasCertificate &&
    decide (10 * comparableValue ≤ 100 * fine ∧ 100 * fine ≤ 50 * comparableValue)

theorem upperFineBoundaryAndCorrection :
    art46CorrectionByAnimalHealthAgency true false = true ∧
    art46FineInRange true false 100 50 = true := by decide

example : art46FineInRange true false 100 10 = true := rfl
example : art46FineInRange true false 100 51 = false := rfl
example : art46FineInRange true true 100 25 = false := rfl
```

</details>

> 第四十七条　违反本条例第三十二条规定，在从事犬只寄养、美容等经营性活动中，犬只扰民的，由公安机关责令改正；拒不改正的，处五百元以上一千元以下罚款。
> 违反本条例第三十二条规定，在从事犬只寄养、美容等经营性活动中，乱倒垃圾、污水、粪便等废弃物，破坏环境卫生的，由城市管理执法部门责令改正，并处五百元以上一千元以下罚款。

[第 47 条 · 经营性活动中的两类罚款 · 查看 Lean 形式化](长治市养犬管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性活动中的两类罚款。寄养、美容等经营性活动中犬只扰民经公安责令改正后拒不改正的，以及乱倒废弃物破坏环境卫生的，均适用五百至一千元罚款幅度；后者由城管责令改正并处罚。 -/
def policeFineTrigger (commercial disturbing refusedCorrection : Bool) : Bool :=
  commercial && disturbing && refusedCorrection

def sanitationFineTrigger (commercial dumpedWaste damagedSanitation : Bool) : Bool :=
  commercial && dumpedWaste && damagedSanitation

def article47FineInRange (trigger : Bool) (yuan : Nat) : Bool :=
  trigger && decide (500 ≤ yuan ∧ yuan ≤ 1000)

theorem sanitationFineEndpoints (commercial dumpedWaste damagedSanitation : Bool)
    (hCommercial : commercial = true) (hDumped : dumpedWaste = true)
    (hDamaged : damagedSanitation = true) :
    article47FineInRange (sanitationFineTrigger commercial dumpedWaste damagedSanitation) 500 = true ∧
    article47FineInRange (sanitationFineTrigger commercial dumpedWaste damagedSanitation) 1000 = true := by
  subst commercial
  subst dumpedWaste
  subst damagedSanitation
  decide

example : article47FineInRange (policeFineTrigger true true true) 750 = true := rfl
example : article47FineInRange (policeFineTrigger true true false) 750 = false := rfl
example : article47FineInRange (sanitationFineTrigger true true true) 1001 = false := rfl
```

</details>

> 第五十一条　军用、警用犬只以及动物园、科研机构等单位特定用途犬只的管理，按照国家有关规定执行。

[第 51 条 · 特定用途犬只管理的规范转介 · 查看 Lean 形式化](长治市养犬管理条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定用途犬只管理的规范转介。军用、警用及动物园、科研机构等单位特定用途犬只依国家有关规定管理 -/
inductive DogUse where
  | military | police | zooSpecialUse | researchInstitutionSpecialUse
  | otherInstitutionSpecialUse | ordinary
  deriving DecidableEq

def art51RefersToNationalRules (use : DogUse) : Bool :=
  use != .ordinary

theorem researchInstitutionSpecialUseReferred :
    art51RefersToNationalRules .researchInstitutionSpecialUse = true := rfl

example : art51RefersToNationalRules .zooSpecialUse = true := rfl
example : art51RefersToNationalRules .ordinary = false := rfl
```

</details>

### [长治市养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49)

索引公布日 2025-12-08，施行日 2026-01-01。

> 第二十六条　从事居家社区养老服务的机构应当依法经营、诚实守信、按照有关标准和规范提供服务，配备与服务项目相适应的设施设备、场所和工作人员；制定服务细则，明确服务项目、服务内容以及收费标准等，并在显著位置公示，接受相关行政主管部门、服务对象和社会公众监督。

[第 26 条 · 居家社区养老服务机构的服务细则公示 · 查看 Lean 形式化](长治市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居家社区养老服务机构的服务细则公示。应在显著位置公示明确服务项目、服务内容及收费标准等的服务细则 -/
def serviceRulesDisclosure (projects content rates conspicuous : Bool) : Bool :=
  projects && content && rates && conspicuous

theorem disclosureWithoutRatesFails (projects content conspicuous : Bool) :
    serviceRulesDisclosure projects content false conspicuous = false := by
  simp [serviceRulesDisclosure]

example : serviceRulesDisclosure true true true true = true := by decide
example : serviceRulesDisclosure true true true false = false := by decide
```

</details>

> 第四十八条　提供公众服务的企业事业单位应当尊重并支持老年人使用符合其能力和习惯的服务方式，提供的智能终端设备、移动应用程序应当具备大字体、大图标、语音提示等适老化功能；推动养老服务线上线下融合，保留并完善现场服务、现金支付等传统服务渠道；对老年人使用智能技术遇到困难的，提供现场引导、电话指导等帮助。

[第 48 条 · 公众服务单位对老年人使用智能技术遇到困难时的帮助及传统渠道 · 查看 Lean 形式化](长治市养老服务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众服务单位对老年人使用智能技术遇到困难时的帮助及传统渠道。提供现场引导、电话指导等帮助，同时保留并完善现场服务、现金支付等传统渠道 -/
def channelsAndAssistance
    (onsiteService cashPayment elderHasDigitalDifficulty assistanceProvided : Bool) : Bool :=
  onsiteService && cashPayment && (!elderHasDigitalDifficulty || assistanceProvided)

theorem traditionalChannelsDoNotDischargeAssistance :
    channelsAndAssistance true true true false = false := by decide

example : channelsAndAssistance true true true true = true := by decide
example : channelsAndAssistance true false true true = false := by decide
```

</details>

> 第六十一条　本条例自2026年1月1日起施行。

[第 61 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [长治市农村自建房管理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751)

索引公布日 2021-10-09，施行日 2022-07-01。

> 第七条　村民宅基地以户为单位计算，一户只能拥有一处宅基地。新申请的宅基地面积每户不超过200平方米。

[第 7 条 · 新申请情形下的户宅数量和面积上限 · 查看 Lean 形式化](长治市农村自建房管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新申请情形下的户宅数量和面积上限。新申请面积至多二百平方米，且获准后仍须满足一户至多一处宅基地。 -/
def meetsNewHomesteadLimits (existingSites newAreaSquareMetres : Nat) : Bool :=
  decide (existingSites + 1 ≤ 1) && decide (newAreaSquareMetres ≤ 200)

theorem existingSiteBarsAdditionalSite (newAreaSquareMetres : Nat) :
    meetsNewHomesteadLimits 1 newAreaSquareMetres = false := rfl

example : meetsNewHomesteadLimits 0 200 = true := by decide
example : meetsNewHomesteadLimits 0 201 = false := by decide
```

</details>

> 第十五条　农村自建房建筑活动应当执行房屋建设相关标准、规范和操作规程等，确保工程质量和安全。

[第 15 条 · 农村自建房施工义务 · 查看 Lean 形式化](长治市农村自建房管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村自建房施工义务。建筑活动须执行相关标准、规范及操作规程等，并确保工程质量和安全 -/
def art15Satisfied (followsStandards followsSpecifications followsProcedures
    followsOtherApplicableRequirements ensuresQuality ensuresSafety : Bool) : Bool :=
  followsStandards && followsSpecifications && followsProcedures &&
    followsOtherApplicableRequirements && ensuresQuality && ensuresSafety

theorem constructionSafetyIsRequired (standards specifications procedures other quality : Bool) :
    art15Satisfied standards specifications procedures other quality false = false := by
  simp [art15Satisfied]

example : art15Satisfied true true true true true true = true := rfl
example : art15Satisfied true false true true true true = false := rfl
```

</details>

> 第二十二条　施工单位或者个人必须按照设计图、国家规定的施工技术标准和操作规程施工。施工单位或者个人完成设计图要求、施工合同约定的各项内容后，建房人应当组织设计、施工、监理等参建各方进行竣工验收。施工单位或者个人对承揽的自建房施工质量负责。
> 自建房通过验收后，建房人可以向不动产登记部门申请办理不动产登记。

[第 22 条 · 第二款竣工验收结果与登记申请 · 查看 Lean 形式化](长治市农村自建房管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款竣工验收结果与登记申请。自建房通过验收后可以申请不动产登记，组织验收与通过验收是不同状态。 -/
inductive AcceptanceStage where
  | notOrganized
  | organizedWithoutPass
  | passed

def registrationApplicationPermitted (stage : AcceptanceStage) : Bool :=
  match stage with
  | .passed => true
  | .notOrganized | .organizedWithoutPass => false

theorem organizedAcceptanceInsufficient :
    registrationApplicationPermitted .organizedWithoutPass = false := rfl

example : registrationApplicationPermitted .passed = true := rfl
example : registrationApplicationPermitted .notOrganized = false := rfl
```

</details>

### [长治市国家湿地公园保护条例](https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f)

索引公布日 2022-04-11，施行日 2022-07-01。

> 第十条　国家湿地公园应当划定保育区。根据自然条件和管理需要，可划分恢复重建区、合理利用区，实行分区管理。
> 保育区除开展保护、监测、科学研究等必需的保护管理活动外，不得进行任何与湿地生态系统保护和管理无关的其他活动。恢复重建区应当开展培育和恢复湿地的相关活动。合理利用区应当开展以生态展示、科普教育为主的宣教活动，可开展不损害湿地生态系统功能的生态体验及管理服务等活动。

[第 10 条 · 第二款合理利用区规定 · 查看 Lean 形式化](长治市国家湿地公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款合理利用区规定。生态体验及管理服务适用合理利用区规定时，要求不损害湿地生态系统功能 -/
def permitsReasonableUseActivity (reasonableUseZone experience managementService harmsFunction : Bool) : Prop :=
  reasonableUseZone = true ∧ (experience = true ∨ managementService = true) ∧ harmsFunction = false

theorem reasonableUseRequiresNoEcosystemHarm {experience service harm}
    (h : permitsReasonableUseActivity true experience service harm) :
    harm = false :=
  h.2.2

example : permitsReasonableUseActivity true false true false := by
  unfold permitsReasonableUseActivity
  decide

example : ¬ permitsReasonableUseActivity true true false true := by
  unfold permitsReasonableUseActivity
  decide
```

</details>

> 第十五条　除国家另有规定外，国家湿地公园内禁止下列行为：
> （一）开（围）垦、填埋或者排干湿地；
> （二）截断湿地水源；
> （三）挖沙、采矿；
> （四）倾倒有毒有害物质、废弃物、垃圾；
> （五）从事房地产、度假村、高尔夫球场、风力发电、光伏发电等任何不符合主体功能定位的建设项目和开发活动；
> （六）破坏野生动物栖息地和迁徙通道、鱼类洄游通道，滥采滥捕野生动植物；
> （七）引入外来物种；
> （八）擅自放牧、捕捞、取土、取水、排污、放生；
> （九）其他破坏湿地及其生态功能的活动。

[第 15 条 · 总括例外及第一、二项 · 查看 Lean 形式化](长治市国家湿地公园保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总括例外及第一、二项。建模垦填排干或截断水源的列举行为，以及国家另有规定时的例外 -/
def prohibitedWetlandAlteration (insidePark reclamation landfill draining interruptsWater nationalException : Bool) : Prop :=
  insidePark = true ∧
    (reclamation = true ∨ landfill = true ∨ draining = true ∨ interruptsWater = true) ∧
    nationalException = false

theorem wetlandWaterInterruptionProhibited {reclamation landfill draining exception : Bool}
    (noException : exception = false) :
    prohibitedWetlandAlteration true reclamation landfill draining true exception :=
  ⟨rfl, Or.inr (Or.inr (Or.inr rfl)), noException⟩

example : prohibitedWetlandAlteration true false true false false false := by
  unfold prohibitedWetlandAlteration
  decide

example : ¬ prohibitedWetlandAlteration true false false false true true := by
  unfold prohibitedWetlandAlteration
  decide
```

</details>

### [长治市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f)

按索引 2023-08-03 公布版本，2023-08-03 施行。

> 第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案及其起草、修改的说明在长治人大网等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](长治市地方立法条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [长治市城市照明管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101)

索引公布日 2021-04-13，施行日 2021-07-01。

> 第十二条　下列区域应当设置景观照明设施：
> （一）重点道路、城市快速路两侧高层建（构）筑物；
> （二）主要景观河道、水库以及两岸建（构）筑物；
> （三）城市广场、公园绿地、图书馆、体育场（馆）、博物馆、商业街（区）、机场、车站、码头、桥梁、高架桥、立交桥以及其他大型公共场所；
> （四）城市地标性建（构）筑物、具有历史纪念意义的建（构）筑物（群）；
> （五）其他需要设置景观照明设施的区域。

[第 12 条 · 第一、二项列举情形 · 查看 Lean 形式化](长治市城市照明管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二项列举情形。重点道路或城市快速路两侧的高层建构筑物以及主要景观河道、水库和两岸建构筑物应设置景观照明 -/
def requiresLandscapeLightingUnderFirstTwoItems
    (alongKeyRoad alongCityExpressway highRiseStructure mainScenicWatercourseOrReservoir
      structureOnBanksOfCoveredWaters : Bool) : Bool :=
  ((alongKeyRoad || alongCityExpressway) && highRiseStructure) ||
    mainScenicWatercourseOrReservoir || structureOnBanksOfCoveredWaters

theorem expresswayHighRiseRequiresLandscapeLighting (alongKeyRoad water bank : Bool) :
    requiresLandscapeLightingUnderFirstTwoItems alongKeyRoad true true water bank = true := by
  simp [requiresLandscapeLightingUnderFirstTwoItems]

example : requiresLandscapeLightingUnderFirstTwoItems false true false false false = false := by decide
example : requiresLandscapeLightingUnderFirstTwoItems false false false false true = true := by decide
```

</details>

> 第三十八条　城市照明设施、室外灯光广告应当符合有关环境照明技术规范的要求,不得影响周围居民的正常生活。

[第 38 条 · 技术规范和居民生活 · 查看 Lean 形式化](长治市城市照明管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术规范和居民生活。城市照明设施和室外灯光广告同时受技术规范与居民正常生活保护要求约束 -/
def breachesLightingRequirements
    (urbanLightingFacility outdoorIlluminatedAdvertisement meetsTechnicalStandards
      affectsNormalResidentialLife : Bool) : Bool :=
  (urbanLightingFacility || outdoorIlluminatedAdvertisement) &&
    (!meetsTechnicalStandards || affectsNormalResidentialLife)

theorem compliantTechnologyDoesNotExcuseDisturbance (facility advertisement : Bool) :
    breachesLightingRequirements facility advertisement true true =
      (facility || advertisement) := by
  simp [breachesLightingRequirements]

example : breachesLightingRequirements true false true true = true := by decide
example : breachesLightingRequirements false true true false = false := by decide
example : breachesLightingRequirements false true false false = true := by decide
```

</details>

### [长治市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc)

索引公布日 2019-01-30，施行日 2019-07-01。

> 第二十七条　市政河道以及河道沿线、公共用地的裸露地面以及其他城镇裸露地面，应当由下列单位或者个人采取绿化、硬化、遮盖或者透水铺装等方法防治扬尘污染:
> （一）国有土地由使用人或者管理人负责;
> （二）没有使用人或者管理人的国有土地，由市、县（区）人民政府确定的部门负责;
> （三）城市建成区内的集体土地，由所有人或者使用人负责。

[第 27 条 · 国有土地城镇裸露地面责任主体 · 查看 Lean 形式化](长治市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有土地城镇裸露地面责任主体。有使用人或者管理人时由其负责，二者均无时由市、县（区）人民政府确定的部门负责 -/
def governmentDesignatedDepartmentResponsible (hasUser hasManager : Bool) : Bool :=
  !hasUser && !hasManager

theorem department_fallback_without_manager (hasManager : Bool) :
    governmentDesignatedDepartmentResponsible false hasManager = !hasManager := rfl

example : governmentDesignatedDepartmentResponsible false false = true := rfl
example : governmentDesignatedDepartmentResponsible false true = false := rfl
```

</details>

> 第二十八条　在用机动车排放实行定期检验制度。机动车排放污染物检验应当与安全技术检验同时进行。

[第 28 条 · 在用机动车排放检验安排 · 查看 Lean 形式化](长治市大气污染防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在用机动车排放检验安排。在用机动车排放实行定期检验，排放污染物检验与安全技术检验同时进行 -/
def inUseVehicleInspectionSchedule (periodicEmissionTest synchronizedWithSafetyTest : Bool) :
    Bool :=
  periodicEmissionTest && synchronizedWithSafetyTest

theorem periodic_testing_also_needs_synchronization (synchronized : Bool) :
    inUseVehicleInspectionSchedule true synchronized = synchronized := rfl

example : inUseVehicleInspectionSchedule true true = true := rfl
example : inUseVehicleInspectionSchedule true false = false := rfl
```

</details>

### [长治市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e)

索引公布日 2021-04-20，施行日 2021-07-01。

> 第五十二条　公民、法人和其他组织有权投诉和举报不文明行为，有关主管部门接到投诉、举报后，应当及时处理，并为投诉人、举报人保密。

[第 52 条 · 主管部门接到投诉、举报后的义务 · 查看 Lean 形式化](长治市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门接到投诉、举报后的义务。主管部门接到不文明行为投诉或举报后，应及时处理并为投诉人或举报人保密。 -/
def complaintDutySatisfied
    (receivedComplaint receivedReport handledPromptly protectedIdentity : Bool) : Bool :=
  !(receivedComplaint || receivedReport) || (handledPromptly && protectedIdentity)

theorem receivedReportRequiresHandlingAndConfidentiality (timely confidential : Bool) :
    complaintDutySatisfied false true timely confidential = (timely && confidential) := by
  rfl

example : complaintDutySatisfied true false true true = true := by decide
example : complaintDutySatisfied false true true false = false := by decide
```

</details>

> 第五十三条　精神文明建设工作机构、有关部门应当建立不文明行为公开曝光制度，对情节严重的不文明行为依法以适当的方式予以公开曝光，但是涉及个人隐私、国家秘密、商业秘密、未成年人个人信息以及法律、法规规定不得公开曝光的信息除外。

[第 53 条 · 严重不文明行为的公开曝光和例外 · 查看 Lean 形式化](长治市文明行为促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重不文明行为的公开曝光和例外。以合法、适当方式公开曝光严重不文明行为时，须排除涉及个人隐私、国家秘密、商业秘密、未成年人个人信息及其他法定不得曝光的信息。 -/
def exposureUnderArticle53
    (serious lawfulAppropriate privacy stateSecret tradeSecret minorInfo otherExclusion : Bool) :
    Bool :=
  serious && lawfulAppropriate &&
    !(privacy || stateSecret || tradeSecret || minorInfo || otherExclusion)

theorem minorInformationPrecludesExposure (otherExclusion : Bool) :
    exposureUnderArticle53 true true false false false true otherExclusion = false := by
  rfl

example : exposureUnderArticle53 true true false false false false false = true := by decide
example : exposureUnderArticle53 true true false false true false false = false := by decide
```

</details>

### [长治市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434)

索引公布日 2023-04-06，施行日 2023-05-01。

> 第十六条　市住房和城乡建设主管部门应当会同有关部门，结合本地实际确定可以不进行海绵城市建设的建设工程项目类别，并向社会公布。

[第 16 条 · 可不进行海绵城市建设的工程项目类别 · 查看 Lean 形式化](长治市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可不进行海绵城市建设的工程项目类别。市住房和城乡建设主管部门会同有关部门，结合本地实际确定类别并向社会公布。 -/
def exemptionCategoryProcedure (jointlyDetermined reflectsLocalConditions publiclyAnnounced : Bool) : Bool :=
  jointlyDetermined && reflectsLocalConditions && publiclyAnnounced

theorem undisclosedCategoryProcedureIncomplete (jointlyDetermined reflectsLocalConditions : Bool) :
    exemptionCategoryProcedure jointlyDetermined reflectsLocalConditions false = false := by
  cases jointlyDetermined <;> cases reflectsLocalConditions <;> rfl

example : exemptionCategoryProcedure true true true = true := rfl
example : exemptionCategoryProcedure false true true = false := rfl
```

</details>

> 第二十九条　违反本条例规定，建设、勘察、设计、施工、监理单位的违法行为，依照国家规定记入本市建筑市场信用监管系统。

[第 29 条 · 信用系统记入 · 查看 Lean 形式化](长治市海绵城市建设管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用系统记入。建设、勘察、设计、施工、监理单位违反本条例的违法行为，依国家规定记入本市建筑市场信用监管系统。 -/
inductive SpongeCityEntity where
  | developer | siteSurvey | design | construction | supervision | other
  deriving DecidableEq
def constructionMarketCreditRecording (entity : SpongeCityEntity) (violatesOrdinance : Bool) : Bool :=
  (entity != .other) && violatesOrdinance
theorem constructionMarketCreditRecordingIff (entity : SpongeCityEntity) (violatesOrdinance : Bool) :
    constructionMarketCreditRecording entity violatesOrdinance = true ↔
    entity ≠ .other ∧ violatesOrdinance = true := by
  cases entity <;> cases violatesOrdinance <;> decide
example : constructionMarketCreditRecording .supervision true = true := by decide
example : constructionMarketCreditRecording .design false = false := by decide
```

</details>

### [长治市漳河流域生态修复与保护条例](https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a)

索引公布日 2022-12-18，施行日 2023-03-01。

> 第十一条　市人民政府根据需要与上游同级人民政府在政府规章制定、规划编制、监督执法等方面，建立协作机制。
> 市人民政府应当与上游同级人民政府协商建立监测信息共享、生态环境风险报告与预警、突发生态环境事件应急联动工作机制。

[第 11 条 · 同级政府协作 · 查看 Lean 形式化](长治市漳河流域生态修复与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级政府协作。第一款协作机制依需要建立，第二款三类机制由市政府与上游同级政府协商建立。 -/
def coordination (need general sharing warning emergency : Bool) : Bool :=
  (!need || general) && sharing && warning && emergency

theorem coordination_without_general_need (general sharing warning emergency : Bool) :
    coordination false general sharing warning emergency = (sharing && warning && emergency) := by
  rfl

example : coordination false false true true true = true := by decide
example : coordination true false true true true = false := by decide
example : coordination false true true false true = false := by decide
```

</details>

> 第二十八条　市、县（区）人民政府有关部门应当采取措施，加强农业面源污染治理工作，指导农产品产地环境管理和农业清洁生产，积极推广节水灌溉、测土配方施肥等技术以及低毒低残留农药，倡导使用生物农药，组织开展病虫害绿色防控，实施农药、化肥减量增效工作。
> 禁止不达标的污泥进入农田。

[第 28 条 · 不达标污泥进入农田 · 查看 Lean 形式化](长治市漳河流域生态修复与保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不达标污泥进入农田。仅建模第二款的禁止规则。 -/
def sludgeEntryProhibited (entersFarmland meetsStandards : Bool) : Bool :=
  entersFarmland && !meetsStandards

theorem compliant_sludge_not_prohibited (entersFarmland : Bool) :
    sludgeEntryProhibited entersFarmland true = false := by
  cases entersFarmland <;> rfl

example : sludgeEntryProhibited true false = true := by decide
example : sludgeEntryProhibited false false = false := by decide
```

</details>

### [长治市漳泽湖生态保护与修复条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016)

索引公布日 2023-04-05，施行日 2023-07-01。

> 第四条　漳泽湖生态保护与修复工作应当遵循科学规划、生态优先、绿色发展、综合治理、永续利用、公众参与的原则，实施水量、水质、生态、功能和生物多样性等保护与修复。

[第 4 条 · 保护与修复工作的规划原则 · 查看 Lean 形式化](长治市漳泽湖生态保护与修复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护与修复工作的规划原则。仅建模科学规划、生态优先与公众参与三项原则 -/
def selectedPlanningPrinciples (scientific ecological publicParticipation : Bool) : Bool :=
  scientific && ecological && publicParticipation

theorem planningWithoutParticipationFails (scientific ecological : Bool) :
    selectedPlanningPrinciples scientific ecological false = false := by
  simp [selectedPlanningPrinciples]

example : selectedPlanningPrinciples true true true = true := by decide
example : selectedPlanningPrinciples true true false = false := by decide
```

</details>

> 第十一条　漳泽湖的开发利用应当以不影响湖区功能和不超过生态环境承载力为前提，开发利用项目应当以生态、文化、旅游、康养、休闲为主。

[第 11 条 · 开发利用的前提 · 查看 Lean 形式化](长治市漳泽湖生态保护与修复条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发利用的前提。开发利用须同时不影响湖区功能且不超过生态环境承载力 -/
def satisfiesDevelopmentPrerequisites (preservesFunction withinCapacity : Bool) : Bool :=
  preservesFunction && withinCapacity

theorem overCapacityFailsDespitePreservedFunction :
    satisfiesDevelopmentPrerequisites true false = false := by decide

example : satisfiesDevelopmentPrerequisites true true = true := by decide
example : satisfiesDevelopmentPrerequisites false true = false := by decide
```

</details>

### [长治市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23)

索引公布日 2020-12-14，施行日 2021-07-01。

> 第二十一条　现有居住小区未配套建设垃圾房或者垃圾房不符合生活垃圾分类投放要求的，由乡（镇）人民政府、街道办事处按照有关规定，配齐生活垃圾分类收集容器。
> 农村地区根据实际需要，可以配套建设符合生活垃圾分类要求的垃圾房，配备生活垃圾分类收集容器。

[第 21 条 · 第一款 · 查看 Lean 形式化](长治市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。现有居住小区无配套垃圾房或其垃圾房不符合分类投放要求时，由乡镇政府、街道办事处配齐分类收集容器 -/
def mustProvideContainers (existingCommunity hasRoom compliantRoom : Bool) : Bool :=
  existingCommunity && (!hasRoom || !compliantRoom)

theorem existingCommunityWithNonconformingRoom (hasRoom : Bool) :
    mustProvideContainers true hasRoom false = true := by
  cases hasRoom <;> decide

example : mustProvideContainers true false false = true := by decide
example : mustProvideContainers true true true = false := by decide
example : mustProvideContainers false false false = false := by decide
```

</details>

> 第二十五条　国家机关、事业单位和使用财政性资金的其他组织应当实行绿色办公，推广无纸化办公，优先采购可以循环利用、资源化利用的办公用品，不得采购办公场所使用的一次性杯具。集中用餐的，不得提供一次性餐具。\
>
> 鼓励其他单位和社会组织使用可以循环利用、资源化利用的办公用品，减少使用一次性杯具和餐具。鼓励个人减少使用或者不使用一次性用品。

[第 25 条 · 第一款的一次性餐具规则 · 查看 Lean 形式化](长治市生活垃圾分类管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的一次性餐具规则。国家机关、事业单位及使用财政性资金的其他组织集中用餐时不得提供一次性餐具 -/
inductive OfficeKind
  | stateAgency | publicInstitution | other (usesFiscalFunds : Bool)

def disposableTablewareForbidden (kind : OfficeKind) (organizedMeal : Bool) : Bool :=
  organizedMeal && (match kind with
    | .stateAgency | .publicInstitution => true
    | .other usesFiscalFunds => usesFiscalFunds)

theorem publiclyFundedOrganizedMeal :
    disposableTablewareForbidden (.other true) true = true := by decide

example : disposableTablewareForbidden .publicInstitution true = true := by decide
example : disposableTablewareForbidden .stateAgency false = false := by decide
example : disposableTablewareForbidden (.other false) true = false := by decide
```

</details>

### [长治市电动车管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce)

索引公布日 2021-12-07，施行日 2022-03-01。

> 第十五条　电动车销售者、维修者、废旧电动车回收者应当提供电动车废旧铅蓄电池更换、回收服务，建立台账，并将收集的废旧铅蓄电池交由生产企业回收利用或者交由具有危险废物经营资质的单位统一处理。

[第 15 条 · 电动车废旧铅蓄电池处理 · 查看 Lean 形式化](长治市电动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动车废旧铅蓄电池处理。列明主体须提供更换、回收服务并建台账，收集后交生产企业回收利用或交有危险废物经营资质的单位统一处理 -/
def batteryDutyMet (replacementService collectionService ledger producerRecycles qualifiedUnitTreats : Bool) : Bool :=
  replacementService && collectionService && ledger && (producerRecycles || qualifiedUnitTreats)

theorem producer_route_still_requires_both_services (replacementService collectionService : Bool) :
    batteryDutyMet replacementService collectionService true true false =
      (replacementService && collectionService) := by
  cases replacementService <;> cases collectionService <;> decide

example : batteryDutyMet true true true false true = true := by decide
example : batteryDutyMet true false true true false = false := by decide
example : batteryDutyMet true true true false false = false := by decide
```

</details>

> 第三十五条　电动车充电时应当确保安全，任何单位和个人不得违反用电安全要求私拉电线和插座为电动车充电。
> 禁止电动车在住宅楼、公共建筑的公共门厅、共用走道、楼梯间、楼道等共用部位，以及疏散通道、安全出口、消防车通道及其两侧影响通行的区域、人员密集场所的室内区域停放、充电。

[第 35 条 · 列明场所的电动车停放与充电 · 查看 Lean 形式化](长治市电动车管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明场所的电动车停放与充电。疏散通道和安全出口禁止停放或充电，消防车通道两侧仅纳入影响通行的区域 -/
inductive ListedLocation where
  | sharedBuildingArea | evacuationPassage | exit | fireLane
  | fireLaneSide (obstructsPassage : Bool) | crowdedIndoorArea

def parkingOrChargingProhibited : ListedLocation → Bool
  | .fireLaneSide obstructsPassage => obstructsPassage
  | _ => true

theorem fire_lane_side_depends_on_obstruction (obstructsPassage : Bool) :
    parkingOrChargingProhibited (.fireLaneSide obstructsPassage) = obstructsPassage := rfl

example : parkingOrChargingProhibited .evacuationPassage = true := by decide
example : parkingOrChargingProhibited (.fireLaneSide true) = true := by decide
example : parkingOrChargingProhibited (.fireLaneSide false) = false := by decide
```

</details>

### [长治市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4)

索引公布日 2024-11-28，施行日 2025-07-01。

> 第十五条　电梯使用单位是指实际行使电梯使用管理权的单位，符合下列情形之一的为电梯使用单位：
> （一）新安装未移交所有权人的，项目建设单位是使用单位；
> （二）单一产权且自行管理的，电梯所有权人是使用单位；
> （三）委托物业服务企业等市场主体管理的，受委托方是使用单位；
> （四）出租房屋内安装的电梯或者出租电梯的，出租单位是使用单位，法律另有规定或者当事人另有约定的，从其规定或者约定；
> （五）属于共有产权的，共有人须委托物业服务企业、维护保养单位或者专业公司等市场主体管理电梯，受委托方是使用单位。
> 除上述情形之外无法确定使用单位的，由电梯所在地乡（镇）人民政府、街道办事处协调确定使用单位，或者由电梯所在地乡（镇）人民政府、街道办事处承担使用单位责任。
> 在明确电梯使用单位之前，电梯不得投入使用。

[第 15 条 · 出租情形的使用单位 · 查看 Lean 形式化](长治市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租情形的使用单位。出租单位为默认使用单位，但法律或者约定另行确定的除外 -/
def lessorIsDefaultUseEntity (rented otherLaw otherAgreement : Bool) : Bool :=
  rented && !(otherLaw || otherAgreement)

theorem rentalOverrideDisablesDefault (rented otherLaw otherAgreement : Bool)
    (h : (otherLaw || otherAgreement) = true) :
    lessorIsDefaultUseEntity rented otherLaw otherAgreement = false := by
  simp [lessorIsDefaultUseEntity, h]

example : lessorIsDefaultUseEntity true false false = true := by decide
example : lessorIsDefaultUseEntity true false true = false := by decide
example : lessorIsDefaultUseEntity true true false = false := by decide
```

</details>

> 第三十二条　发生电梯事故的，电梯使用单位应当立即启动应急专项预案，通知维护保养单位进行排险救援，同时保护现场，防止事故扩大，做好被困人员的安抚和救援配合工作，并按照规定及时报告电梯所在地市场监督管理部门。
> 除不可抗力外，电梯维护保养单位应当在接到通知后及时抵达现场实施救援，市、县（区）城区范围内抵达时间不超过三十分钟，其他地区不超过一个小时。救援结束后应当做好记录，并对电梯及时进行检修，排除故障。
> 接到电梯事故报告后，电梯所在地市场监督管理部门应当立即赶赴现场，调查了解情况，指导电梯使用单位、维护保养单位进行现场救援，并按照国家有关规定进行调查处理。
> 电梯事故造成人身伤害，已投保电梯安全责任保险的，电梯使用单位应当及时通知保险人。

[第 32 条 · 维护保养单位抵达时限 · 查看 Lean 形式化](长治市电梯安全管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护保养单位抵达时限。以接到通知为起点，无不可抗力时城区适用三十分钟上限，其他地区适用六十分钟上限 -/
def rescueArrivalWithinLimit (urban forceMajeure : Bool) (minutes : Nat) : Prop :=
  forceMajeure = false → minutes ≤ (if urban then 30 else 60)

theorem urbanArrivalMeetsOtherAreaLimit (forceMajeure : Bool) (minutes : Nat)
    (h : rescueArrivalWithinLimit true forceMajeure minutes) :
    rescueArrivalWithinLimit false forceMajeure minutes := by
  intro hForce
  exact Nat.le_trans (h hForce) (by decide : 30 ≤ 60)

example : rescueArrivalWithinLimit true false 30 := by
  intro _
  decide
example : ¬ rescueArrivalWithinLimit true false 31 := by
  intro h
  exact (by decide : ¬ 31 ≤ 30) (h rfl)
example : rescueArrivalWithinLimit false false 60 := by
  intro _
  decide
```

</details>

### [长治市禁止燃放烟花爆竹规定](https://flk.npc.gov.cn/detail?id=ff8080817321d556017345d1359a1752)

索引公布日 2019-01-31，施行日 2019-07-01。

> 第二条　本规定所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。

[第 2 条 · 定义范围 · 查看 Lean 形式化](长治市禁止燃放烟花爆竹规定.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义范围。成品及所列生产用物品纳入，其他生产用物品须先认定属于同类 -/
inductive FireworkCategory where
  | finishedProduct | civilianBlackPowder | pyrotechnicComposition | fuse
  | analogousProductionMaterial | unrelated
  deriving DecidableEq

def coveredFirework : FireworkCategory → Bool
  | .unrelated => false
  | _ => true

theorem analogousProductionMaterialIncluded :
    coveredFirework .analogousProductionMaterial = true := rfl

example : coveredFirework .finishedProduct = true := rfl
example : coveredFirework .unrelated = false := rfl
```

</details>

> 第四条　在本规定第三条以外的下列地点，禁止燃放烟花爆竹：
> （一）文物保护单位；
> （二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
> （三）易燃易爆物品生产、储存单位；
> （四）幼儿园、学校、养老机构、医疗机构；
> （五）输变电设施安全保护区内；
> （六）山林、草原等重点防火区；
> （七）市、县（区）人民政府规定的禁止燃放烟花爆竹的其他地点。

[第 4 条 · 第三条以外地点的禁放规则 · 查看 Lean 形式化](长治市禁止燃放烟花爆竹规定.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条以外地点的禁放规则。七类地点属于第四条的禁放范围，其余地点不由第四条单独认定 -/
inductive SiteCategory where
  | culturalRelicProtectionUnit | transportHubOrRailwayProtectionZone
  | flammableOrExplosiveProductionOrStorageUnit
  | kindergartenSchoolElderCareOrMedicalInstitution
  | transmissionOrTransformationProtectionZone | keyFirePreventionArea
  | cityOrCountyLevelGovernmentDesignation
  deriving DecidableEq

def prohibitedByArt4 (withinArt3 : Bool) (categories : List SiteCategory) : Bool :=
  !withinArt3 && !categories.isEmpty

theorem designatedOutsideArt3Prohibited :
    prohibitedByArt4 false [.cityOrCountyLevelGovernmentDesignation] = true := rfl

example : prohibitedByArt4 false [.culturalRelicProtectionUnit] = true := rfl
example : prohibitedByArt4 false [] = false := rfl
example : prohibitedByArt4 true [.keyFirePreventionArea] = false := rfl
```

</details>

> 第五条　各级人民政府负责本行政区域内禁止燃放烟花爆竹的工作。
> 公安机关负责烟花爆竹的公共安全管理，是禁止燃放烟花爆竹工作的主管部门，具体组织实施本规定。
> 应急管理、生态环境、市场监督管理、交通运输等部门按照法定职责，做好烟花爆竹安全管理相关工作。
> 城市管理、市容环境卫生、供销等单位和街道办事处、居民委员会、村民委员会以及物业服务企业，应当按照各自职责，配合相关部门做好禁止燃放烟花爆竹有关工作。

[第 5 条 · 第一款 · 查看 Lean 形式化](长治市禁止燃放烟花爆竹规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。各级人民政府对本行政区域内的相关工作负有职责 -/
def localGovernmentDuty (peopleGovernment withinJurisdiction : Bool) : Prop :=
  peopleGovernment = true ∧ withinJurisdiction = true

theorem localGovernmentDuty_conditions (peopleGovernment withinJurisdiction : Bool)
    (duty : localGovernmentDuty peopleGovernment withinJurisdiction) :
    peopleGovernment = true ∧ withinJurisdiction = true :=
  ⟨duty.1, duty.2⟩

example : localGovernmentDuty true true := by unfold localGovernmentDuty; decide
example : ¬ localGovernmentDuty true false := by unfold localGovernmentDuty; decide
```

</details>

> 第八条　各级人民政府及其有关部门，街道办事处、居民委员会、村民委员会，社会团体，学校、医院等企业事业单位和其他组织，应当开展禁止燃放烟花爆竹的宣传教育活动。
> 未成年人的监护人应当对未成年人进行禁止燃放烟花爆竹的教育，制止未成年人在禁止燃放烟花爆竹的区域燃放烟花爆竹。

[第 8 条 · 第二款教育义务 · 查看 Lean 形式化](长治市禁止燃放烟花爆竹规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款教育义务。监护人对其监护的未成年人负有相关教育义务 -/
def guardianEducationDuty (isGuardian isMinor : Bool) : Prop :=
  isGuardian = true ∧ isMinor = true

theorem guardianEducation_required (isGuardian isMinor : Bool)
    (guardian : isGuardian = true) (minor : isMinor = true) :
    guardianEducationDuty isGuardian isMinor :=
  ⟨guardian, minor⟩

example : guardianEducationDuty true true := by unfold guardianEducationDuty; decide
example : ¬ guardianEducationDuty false true := by unfold guardianEducationDuty; decide
```

</details>

> 第十条　违反本规定，未经许可非法生产、经营、储存、运输烟花爆竹的，由有关主管部门按照有关法律、法规的规定处罚。

[第 10 条 · 非法经营等活动的处罚职责 · 查看 Lean 形式化](长治市禁止燃放烟花爆竹规定.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非法经营等活动的处罚职责。未经许可非法从事四类活动的，由有关主管部门依相关法律法规处罚 -/
inductive FireworkActivity where
  | production | trade | storage | transport | other
  deriving DecidableEq

inductive Art10Disposition where
  | competentDepartmentUnderApplicableLaws | outsideArt10
  deriving DecidableEq

def art10Disposition (activity : FireworkActivity)
    (licensed otherwiseClassifiedAsIllegal : Bool) : Art10Disposition :=
  if !licensed && otherwiseClassifiedAsIllegal && activity != .other then
    .competentDepartmentUnderApplicableLaws
  else
    .outsideArt10

theorem unlicensedIllegalTradeReferred :
    art10Disposition .trade false true = .competentDepartmentUnderApplicableLaws := rfl

example : art10Disposition .storage false true = .competentDepartmentUnderApplicableLaws := rfl
example : art10Disposition .transport true true = .outsideArt10 := rfl
```

</details>

### [长治市见义勇为人员奖励和保障条例](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9)

索引公布日 2024-02-01，施行日 2024-05-01。

> 第十一条　申报确认见义勇为人员的，应当自行为发生之日起三年内向见义勇为主管机构提出，见义勇为有连续、持续或者继续状态的，自见义勇为行为终了之日起计算。确有特殊原因逾期申报的，由见义勇为主管机构决定是否受理。

[第 11 条 · 申报期间及逾期处理 · 查看 Lean 形式化](长治市见义勇为人员奖励和保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申报期间及逾期处理。行为具有连续、持续或者继续状态时从终了日计算三年，其余从发生日计算。确有特殊原因的逾期申报由主管机构决定是否受理。 -/
inductive FilingRoute where
  | withinDeadline | authorityDecision | lateWithoutSpecialReason
  deriving DecidableEq

def filingRoute (ongoing specialReason : Bool)
    (occurrenceDeadline endDeadline filed : Nat) : FilingRoute :=
  let deadline := if ongoing then endDeadline else occurrenceDeadline
  if filed ≤ deadline then .withinDeadline
  else if specialReason then .authorityDecision
  else .lateWithoutSpecialReason

theorem ongoingActFiledWithinDeadline (specialReason : Bool)
    (occurrenceDeadline endDeadline filed : Nat) (h : filed ≤ endDeadline) :
    filingRoute true specialReason occurrenceDeadline endDeadline filed =
      .withinDeadline := by
  simp [filingRoute, h]

example : filingRoute true false 10 15 15 = .withinDeadline := by decide
example : filingRoute false true 10 15 15 = .authorityDecision := by decide
example : filingRoute false false 10 15 15 = .lateWithoutSpecialReason := by decide
```

</details>

> 第十九条　表彰、奖励见义勇为人员应当公开进行，将见义勇为人员名单和事迹向社会公布，授予荣誉称号的应当按照规定向社会公示。但见义勇为行为人及其近亲属要求保密或者因其他原因需要保密的除外。

[第 19 条 · 表彰及奖励公开 · 查看 Lean 形式化](长治市见义勇为人员奖励和保障条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰及奖励公开。公开表彰奖励并公布名单、事迹。授予荣誉称号还应按规定公示。有保密请求或其他保密需要时适用例外。 -/
def recognitionDisclosure (requestConfidentiality otherConfidentiality honorTitle : Bool) :
    Bool × Bool :=
  let disclose := !(requestConfidentiality || otherConfidentiality)
  (disclose, disclose && honorTitle)

theorem confidentialityExceptionBlocksPublication (otherConfidentiality honorTitle : Bool) :
    recognitionDisclosure true otherConfidentiality honorTitle = (false, false) := by
  rfl

example : recognitionDisclosure false false true = (true, true) := by decide
example : recognitionDisclosure false false false = (true, false) := by decide
example : recognitionDisclosure false true true = (false, false) := by decide
```

</details>

### [长治市辛安泉饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d)

索引公布日 2024-12-05，施行日 2024-12-05。

> 第十七条　辛安泉饮用水水源地一级保护区内已建成的与供水设施、防洪设施和保护水源无关的建设项目，二级保护区内已建成的炼焦、化工、炼油、冶炼、电镀、皮革、造纸、制浆、印染、染料、放射性以及其他排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。

[第 17 条 · 已建成项目的拆除或关闭 · 查看 Lean 形式化](长治市辛安泉饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建成项目的拆除或关闭。一级保护区考察项目是否与供水设施、防洪设施或保护水源相关，二级保护区考察项目是否属于列举类别或其他排污项目 -/
inductive ProtectionZone
  | primary
  | secondary

def requiresRemovalOrClosure (zone : ProtectionZone)
    (built waterSupply floodControl waterProtection listedIndustry polluting : Bool) : Bool :=
  built && match zone with
    | .primary => !(waterSupply || floodControl || waterProtection)
    | .secondary => listedIndustry || polluting

theorem listedSecondaryProjectTriggersOrder
    (waterSupply floodControl waterProtection : Bool) :
    requiresRemovalOrClosure .secondary true waterSupply floodControl waterProtection true false = true := by
  rfl

example : requiresRemovalOrClosure .primary true false false false false false = true := by decide
example : requiresRemovalOrClosure .primary true false true false true true = false := by decide
example : requiresRemovalOrClosure .secondary false false false false true true = false := by decide
```

</details>

> 第十八条　生态环境主管部门定期对辛安泉饮用水水源保护区、水源补给区以及供水单位周边区域的环境状况和污染风险进行调查评估，筛查可能存在的污染风险因素，并采取相应的风险防范措施。

[第 18 条 · 生态环境主管部门对水源相关区域的职责 · 查看 Lean 形式化](长治市辛安泉饮用水水源地保护条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境主管部门对水源相关区域的职责。定期调查评估三类区域的环境状况和污染风险，筛查风险因素并采取相应防范措施 -/
inductive WaterSourceArea where
  | protectionZone | rechargeZone | waterSupplierSurroundings | other
  deriving DecidableEq

def art18DistinguishedArea (area : WaterSourceArea) : Bool :=
  area != .other

def art18DutySatisfied (area : WaterSourceArea)
    (periodicConditionAssessment periodicRiskAssessment screenedRiskFactors
      tookCorrespondingPrecautions : Bool) : Bool :=
  !art18DistinguishedArea area ||
    (periodicConditionAssessment && periodicRiskAssessment && screenedRiskFactors &&
      tookCorrespondingPrecautions)

theorem waterSupplierSurroundingsNeedScreening :
    art18DutySatisfied .waterSupplierSurroundings true true false true = false := rfl

example : art18DutySatisfied .protectionZone true true true true = true := rfl
example : art18DutySatisfied .rechargeZone true true true false = false := rfl
```

</details>

> 第二十二条　市人民政府水行政主管部门严格控制辛安泉岩溶地下水开采，实行区域限制许可制度，制定各县（区）岩溶水开采控制指标。对岩溶水取水量已达到或者超过控制指标的县（区），暂停新增岩溶水取水许可；对岩溶水取水量接近控制指标的县（区），限制新增岩溶水取水许可。

[第 22 条 · 新增岩溶水取水许可 · 查看 Lean 形式化](长治市辛安泉饮用水水源地保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增岩溶水取水许可。达到或超过控制指标的县区暂停新增许可，低于指标但接近时限制新增许可，接近状态作为外部事实输入 -/
inductive NewPermitMeasure
  | suspend
  | restrict
  | noQuotaMeasure
  deriving DecidableEq

def newPermitMeasure (withdrawal quota : Nat) (nearQuota : Bool) : NewPermitMeasure :=
  if quota ≤ withdrawal then .suspend
  else if nearQuota then .restrict
  else .noQuotaMeasure

theorem quotaEqualitySuspendsNewPermits (quota : Nat) (nearQuota : Bool) :
    newPermitMeasure quota quota nearQuota = .suspend := by
  simp [newPermitMeasure]

example : newPermitMeasure 99 100 true = .restrict := by decide
example : newPermitMeasure 101 100 false = .suspend := by decide
example : newPermitMeasure 80 100 false = .noQuotaMeasure := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [长治市中小学校幼儿园规划建设条例](原文/长治市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 8 条 · 义务](行为规范001.lean#L39) · [第 9 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L12) · [第 10 条 · 组织活动](条文补录1701.lean#L12) · [第 11 条 · 数量下限](条文补录101.lean#L13) · [第 12 条 · 并列公开核对](条文补录2301.lean#L12) · [第 13 条 · 分句条件义务](条文补录601.lean#L14) · [第 14 条 · 义务](行为规范001.lean#L43) · [第 15 条 · 数量上限](条文补录101.lean#L25) · [第 16 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 17 条 · 禁止行为](条文补录001.lean#L14) · [第 18 条 · 会同分工核对](条文补录4401.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L47) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 层级履行核对](条文补录4701.lean#L13) · [第 22 条 · 义务](行为规范001.lean#L51) · [第 23 条 · 义务](行为规范001.lean#L55) · [第 24 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 25 条 · 数量下限](条文补录101.lean#L44) · [第 26 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 并列义务](条文补录401.lean#L15) · [第 28 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L59) · [30](长治市中小学校幼儿园规划建设条例.lean#L11) · [31](长治市中小学校幼儿园规划建设条例.lean#L36) · [第 32 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 34 条 · 条件禁止](条文补录401.lean#L28) · [第 35 条 · 分句条件义务](条文补录601.lean#L27) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 办理管理主体](条文补录2201.lean#L12) · [第 38 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 39 条 · 责任转致核对](条文补录3301.lean#L12) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 41 条 · 何时开始施行](条文补录001.lean#L31) |
| [长治市养犬管理条例](原文/长治市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe) | 52 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 同句分段核对义务与禁止](条文补录14803.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 全部条件](条文补录001.lean#L44) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 12 条 · 工作日数余量](条文补录001.lean#L61) · [第 13 条 · 清单义务适用](条文补录2001.lean#L13) · [第 14 条 · 工作日数余量](条文补录001.lean#L76) · [第 15 条 · 期限余量](数值规则.lean#L11) · [第 16 条 · 任一情形](条文补录001.lean#L89) · [第 17 条 · 日数余量](条文补录001.lean#L104) · [第 18 条 · 规定要求核对](条文补录1401.lean#L13) · [第 19 条 · 分项义务](条文补录301.lean#L31) · [第 20 条 · 立即办理](条文补录1201.lean#L13) · [第 21 条 · 立即办理](条文补录1201.lean#L26) · [22](长治市养犬管理条例.lean#L70) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 25 条 · 工作日数余量](条文补录001.lean#L117) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 27 条 · 日数余量](条文补录001.lean#L131) · [第 28 条 · 鼓励事项](条文补录1501.lean#L12) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 30 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 31 条 · 工作日数余量](条文补录001.lean#L145) · [第 32 条 · 明示途径核对](条文补录2701.lean#L12) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 34 条 · 责任转致核对](条文补录3301.lean#L26) · [35](长治市养犬管理条例.lean#L86) · [36](长治市养犬管理条例.lean#L11) · [第 37 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 38 条 · 罚款上限](条文补录101.lean#L63) · [第 39 条 · 罚款区间](条文补录001.lean#L160) · [第 40 条 · 罚款区间](条文补录001.lean#L173) · [第 41 条 · 责令改正事项核对](条文补录14801.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L186) · [第 43 条 · 罚款上限](条文补录101.lean#L74) · [第 44 条 · 罚款上限](条文补录101.lean#L85) · [第 45 条 · 罚款区间](条文补录001.lean#L199) · [46](长治市养犬管理条例.lean#L112) · [47](长治市养犬管理条例.lean#L31) · [第 48 条 · 罚款区间](条文补录001.lean#L213) · [第 49 条 · 罚款区间](条文补录001.lean#L226) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L26) · [51](长治市养犬管理条例.lean#L132) · [第 52 条 · 何时开始施行](条文补录001.lean#L239) |
| [长治市养老服务条例](原文/长治市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49) | 61 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L55) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 村居委员会职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L54) · [第 10 条 · 条件义务](条文补录401.lean#L67) · [第 11 条 · 条件禁令分支核对](条文补录3701.lean#L26) · [第 12 条 · 分句条件义务](条文补录601.lean#L40) · [第 13 条 · 层级履行核对](条文补录4701.lean#L28) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 15 条 · 两项禁止](条文补录601.lean#L53) · [第 16 条 · 加强工作](条文补录1701.lean#L25) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 18 条 · 组织开展活动](条文补录1701.lean#L38) · [第 19 条 · 并列两项任务](条文补录1101.lean#L13) · [第 20 条 · 层级履行核对](条文补录4701.lean#L43) · [第 21 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 22 条 · 数量上限](条文补录101.lean#L97) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 24 条 · 义务](行为规范001.lean#L66) · [第 25 条 · 支持事项](条文补录1501.lean#L26) · [26](长治市养老服务条例.lean#L11) · [第 27 条 · 条件许可行为](条文补录901.lean#L12) · [第 28 条 · 支持事项](条文补录1501.lean#L40) · [第 29 条 · 义务](行为规范001.lean#L70) · [第 30 条 · 数量下限](条文补录101.lean#L110) · [第 31 条 · 并列行为核对](条文补录2301.lean#L54) · [第 32 条 · 数量上限](条文补录101.lean#L129) · [第 33 条 · 义务](行为规范001.lean#L74) · [第 34 条 · 提前量](条文补录101.lean#L147) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 36 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 38 条 · 义务](行为规范001.lean#L78) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 40 条 · 支持事项](条文补录1501.lean#L54) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 42 条 · 政策表述与资格](条文补录1901.lean#L83) · [第 43 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 45 条 · 并列两项任务](条文补录1101.lean#L26) · [第 46 条 · 并列两项任务](条文补录1101.lean#L39) · [第 47 条 · 鼓励事项](条文补录1501.lean#L68) · [48](长治市养老服务条例.lean#L26) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 51 条 · 并列五项任务](条文补录1101.lean#L52) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 53 条 · 义务](行为规范001.lean#L82) · [第 54 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 56 条 · 责任转致核对](条文补录3301.lean#L40) · [第 57 条 · 罚款上限](条文补录101.lean#L159) · [第 58 条 · 罚款区间](条文补录001.lean#L252) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 60 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [61](施行日期.lean#L1) |
| [长治市农村自建房管理条例](原文/长治市农村自建房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 4 条 · 规划方案核对](条文补录1401.lean#L26) · [第 5 条 · 条件义务](条文补录401.lean#L80) · [第 6 条 · 义务](行为规范001.lean#L12) · [7](长治市农村自建房管理条例.lean#L11) · [第 8 条 · 直接负责事项](条文补录801.lean#L41) · [第 9 条 · 并列行为核对](条文补录2301.lean#L68) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 11 条 · 规定要求核对](条文补录1401.lean#L39) · [第 12 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 义务](行为规范001.lean#L16) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [15](长治市农村自建房管理条例.lean#L57) · [第 16 条 · 直接负责事项](条文补录801.lean#L56) · [第 17 条 · 层级履行核对](条文补录4701.lean#L58) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 19 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L29) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 21 条 · 事前履责分支核对](条文补录3701.lean#L54) · [22](长治市农村自建房管理条例.lean#L25) · [第 23 条 · 义务](行为规范001.lean#L20) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L24) · [第 26 条 · 主体许可行为](条文补录901.lean#L25) · [第 27 条 · 并列行为核对](条文补录2301.lean#L82) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 29 条 · 义务](行为规范001.lean#L28) · [第 30 条 · 责任转致核对](条文补录3301.lean#L68) · [第 31 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L32) · [第 33 条 · 何时开始施行](条文补录14201.lean#L14) |
| [长治市国家湿地公园保护条例](原文/长治市国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f) | 22 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L72) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 加强工作](条文补录1701.lean#L64) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L93) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [10](长治市国家湿地公园保护条例.lean#L11) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 12 条 · 办理程度核对](条文补录2501.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L89) · [第 14 条 · 义务](行为规范001.lean#L93) · [15](长治市国家湿地公园保护条例.lean#L33) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 17 条 · 并列两项任务](条文补录1101.lean#L65) · [第 18 条 · 规划方案核对](条文补录1401.lean#L65) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 20 条 · 责任转致核对](条文补录3301.lean#L82) · [第 21 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 22 条 · 何时开始施行](条文补录001.lean#L265) |
| [长治市地方立法条例](原文/长治市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 8 条 · 原则适用核对](条文补录3801.lean#L12) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 10 条 · 义务限定核对·实施方](条文补录10001.lean#L33) · [第 11 条 · 可选行为记录](条文补录9901.lean#L12) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 14 条 · 条件义务](条文补录401.lean#L106) · [第 15 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L100) · [第 17 条 · 义务](行为规范001.lean#L104) · [第 18 条 · 公示公开要求](条文补录2401.lean#L11) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 20 条 · 分句条件义务](条文补录601.lean#L79) · [第 21 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 22 条 · 阶段义务](条文补录501.lean#L28) · [第 23 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 24 条 · 条件许可行为](条文补录901.lean#L38) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 26 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 30 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 31 条 · 条件义务](条文补录401.lean#L119) · [第 32 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 33 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 34 条 · 会议承办候选逐项核对](条文补录6601.lean#L10) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 36 条 · 派员职责核对](条文补录2801.lean#L13) · [第 37 条 · 分句条件义务](条文补录601.lean#L105) · [第 38 条 · 条件义务](条文补录401.lean#L132) · [39](长治市地方立法条例.lean#L13) · [第 40 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 42 条 · 可选决策程序](条文补录3101.lean#L26) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 44 条 · 过半数](条文补录101.lean#L179) · [第 45 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 46 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 48 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 49 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 50 条 · 过半数](条文补录101.lean#L193) · [第 51 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 52 条 · 条件禁止](条文补录401.lean#L145) · [第 53 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 54 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 55 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 57 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 58 条 · 日数余量](条文补录001.lean#L278) · [第 59 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 60 条 · 日数余量](条文补录001.lean#L291) · [第 61 条 · 并列公开核对](条文补录2301.lean#L96) · [第 62 条 · 及时办理](条文补录1201.lean#L39) · [第 63 条 · 条件义务](条文补录401.lean#L158) · [第 64 条 · 登记备案要求](条文补录2401.lean#L24) · [第 65 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 66 条 · 主体许可行为](条文补录901.lean#L51) · [第 67 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 68 条 · 义务](行为规范001.lean#L108) · [第 69 条 · 何时开始施行](条文补录14201.lean#L28) |
| [长治市城市照明管理条例](原文/长治市城市照明管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 鼓励事项](条文补录1501.lean#L82) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 7 条 · 义务](行为规范001.lean#L115) · [第 8 条 · 义务](行为规范001.lean#L119) · [第 9 条 · 义务](行为规范001.lean#L123) · [第 10 条 · 清单义务适用](条文补录2001.lean#L27) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [12](长治市城市照明管理条例.lean#L11) · [第 13 条 · 阶段义务](条文补录501.lean#L41) · [第 14 条 · 条件义务](条文补录401.lean#L171) · [第 15 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 17 条 · 条件禁止](条文补录401.lean#L184) · [第 18 条 · 分项义务](条文补录301.lean#L89) · [第 19 条 · 条件义务](条文补录401.lean#L197) · [第 20 条 · 分项义务](条文补录301.lean#L110) · [第 21 条 · 清单义务适用](条文补录2001.lean#L41) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 23 条 · 日数余量](条文补录001.lean#L304) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 25 条 · 日数余量](条文补录001.lean#L319) · [第 26 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 27 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 29 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 30 条 · 义务](行为规范001.lean#L127) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 32 条 · 义务](行为规范001.lean#L131) · [第 33 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 34 条 · 义务](行为规范001.lean#L135) · [第 35 条 · 义务](行为规范001.lean#L139) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 37 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [38](长治市城市照明管理条例.lean#L34) · [第 39 条 · 责任转致核对](条文补录3301.lean#L96) · [第 40 条 · 罚款区间](条文补录001.lean#L333) · [第 41 条 · 罚款区间](数值规则.lean#L24) · [第 42 条 · 罚款区间](条文补录001.lean#L346) · [第 43 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 44 条 · 罚款区间](条文补录001.lean#L359) · [第 45 条 · 罚款区间](条文补录001.lean#L372) · [第 46 条 · 条件义务](条文补录401.lean#L210) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 49 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 50 条 · 何时开始施行](条文补录001.lean#L385) |
| [长治市大气污染防治条例](原文/长治市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L129) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 层级履行核对](条文补录4701.lean#L73) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 公示公开要求](条文补录2401.lean#L37) · [第 7 条 · 明示途径核对](条文补录2701.lean#L64) · [第 8 条 · 义务](行为规范001.lean#L146) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 办理程度核对](条文补录2501.lean#L65) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 12 条 · 层级职责核对](条文补录4701.lean#L103) · [第 13 条 · 义务](行为规范001.lean#L150) · [第 14 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 16 条 · 义务](行为规范001.lean#L154) · [第 17 条 · 义务](行为规范001.lean#L158) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L162) · [第 20 条 · 加强工作](条文补录1701.lean#L77) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 23 条 · 数量下限](条文补录101.lean#L207) · [第 24 条 · 提前量](条文补录101.lean#L219) · [第 25 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 26 条 · 加强工作](条文补录1701.lean#L90) · [27](长治市大气污染防治条例.lean#L11) · [28](长治市大气污染防治条例.lean#L28) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 31 条 · 层级履行核对](条文补录4701.lean#L118) · [第 32 条 · 分项义务](条文补录301.lean#L145) · [第 33 条 · 并列行为核对](条文补录2301.lean#L110) · [第 34 条 · 义务](行为规范001.lean#L166) · [第 35 条 · 直接负责事项](条文补录801.lean#L101) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 37 条 · 责任转致核对](条文补录3301.lean#L110) · [第 38 条 · 倍数罚款](条文补录101.lean#L231) · [第 39 条 · 罚款区间](条文补录001.lean#L398) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 41 条 · 罚款区间](条文补录001.lean#L414) · [第 42 条 · 罚款区间](条文补录001.lean#L427) · [第 43 条 · 罚款区间](数值规则.lean#L37) · [第 44 条 · 罚款区间](条文补录001.lean#L440) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 46 条 · 何时开始施行](条文补录001.lean#L453) |
| [长治市文明行为促进条例](原文/长治市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e) | 67 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L163) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 清单职责适用](条文补录2001.lean#L69) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 10 条 · 规定要求核对](条文补录1401.lean#L91) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 14 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 15 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 23 条 · 鼓励事项](条文补录1501.lean#L96) · [第 24 条 · 鼓励事项](条文补录1501.lean#L110) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 27 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 29 条 · 义务](行为规范001.lean#L173) · [第 30 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 32 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 33 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L80) · [第 34 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 35 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 37 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 38 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 39 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 40 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 42 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 43 条 · 义务](行为规范001.lean#L177) · [第 44 条 · 并列两项任务](条文补录1101.lean#L78) · [第 45 条 · 及时办理](条文补录1201.lean#L52) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 47 条 · 推进职责核对](条文补录2801.lean#L26) · [第 48 条 · 明示途径核对](条文补录2701.lean#L77) · [第 49 条 · 并列义务](条文补录401.lean#L223) · [第 50 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [52](长治市文明行为促进条例.lean#L11) · [53](长治市文明行为促进条例.lean#L27) · [第 54 条 · 条件许可行为](条文补录901.lean#L64) · [第 55 条 · 可选办理方式](条文补录3101.lean#L40) · [第 56 条 · 义务](行为规范001.lean#L181) · [第 57 条 · 会同办理](条文补录1201.lean#L65) · [第 58 条 · 责任转致核对](条文补录3301.lean#L124) · [第 59 条 · 当时履责分支核对](条文补录3701.lean#L96) · [第 60 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 61 条 · 责令事项核对](条文补录2601.lean#L26) · [第 62 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 63 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 65 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 67 条 · 何时开始施行](条文补录001.lean#L466) |
| [长治市海绵城市建设管理条例](原文/长治市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 义务](行为规范001.lean#L188) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 7 条 · 并列两项任务](条文补录1101.lean#L91) · [第 8 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 会同办理](条文补录1201.lean#L78) · [第 10 条 · 义务](行为规范001.lean#L192) · [第 11 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 12 条 · 义务](行为规范001.lean#L196) · [第 13 条 · 清单义务适用](条文补录2001.lean#L83) · [第 14 条 · 按项核对办理要求](条文补录14202.lean#L12) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L90) · [16](长治市海绵城市建设管理条例.lean#L11) · [第 17 条 · 禁止行为](条文补录001.lean#L479) · [第 18 条 · 职责分工事项](条文补录801.lean#L131) · [第 19 条 · 义务](行为规范001.lean#L200) · [第 20 条 · 义务](行为规范001.lean#L204) · [第 21 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 23 条 · 并列行为核对](条文补录2301.lean#L124) · [第 24 条 · 义务](行为规范001.lean#L208) · [第 25 条 · 直接负责事项](条文补录801.lean#L146) · [第 26 条 · 清单许可适用](条文补录2001.lean#L97) · [第 27 条 · 义务](行为规范001.lean#L212) · [第 28 条 · 责任转致核对](条文补录3301.lean#L138) · [29](长治市海绵城市建设管理条例.lean#L36) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 31 条 · 依规办理核对](条文补录3801.lean#L26) · [第 32 条 · 何时开始施行](条文补录001.lean#L497) |
| [长治市漳河流域生态修复与保护条例](原文/长治市漳河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L179) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 8 条 · 并列两项任务](条文补录1101.lean#L104) · [第 9 条 · 义务](行为规范001.lean#L219) · [第 10 条 · 义务](行为规范001.lean#L223) · [11](长治市漳河流域生态修复与保护条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L227) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 15 条 · 条件禁止](条文补录401.lean#L236) · [第 16 条 · 层级履行核对](条文补录4701.lean#L133) · [第 17 条 · 层级履行核对](条文补录4701.lean#L148) · [第 18 条 · 加强工作](条文补录1701.lean#L103) · [第 19 条 · 义务](行为规范001.lean#L231) · [第 20 条 · 办理程度核对](条文补录2501.lean#L78) · [第 21 条 · 并列义务](条文补录401.lean#L249) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 23 条 · 鼓励事项](条文补录1501.lean#L138) · [第 24 条 · 层级履行核对](条文补录4701.lean#L163) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 27 条 · 会同办理](条文补录1201.lean#L91) · [28](长治市漳河流域生态修复与保护条例.lean#L28) · [第 29 条 · 义务](行为规范001.lean#L235) · [第 30 条 · 会同办理](条文补录1201.lean#L104) · [第 31 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 32 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 33 条 · 组织活动](条文补录1701.lean#L116) · [第 34 条 · 层级职责核对](条文补录4701.lean#L178) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 37 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 38 条 · 层级履行核对](条文补录4701.lean#L193) · [第 39 条 · 层级履行核对](条文补录4701.lean#L208) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 41 条 · 层级职责核对](条文补录4701.lean#L223) · [第 42 条 · 分句条件义务](条文补录601.lean#L131) · [第 43 条 · 并列四项任务](条文补录1101.lean#L117) · [第 44 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 45 条 · 周期办理](条文补录1201.lean#L117) · [第 46 条 · 责任转致核对](条文补录3301.lean#L152) · [第 47 条 · 罚款区间](条文补录001.lean#L510) · [第 48 条 · 罚款区间](数值规则.lean#L50) · [第 49 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 51 条 · 义务](行为规范001.lean#L239) · [第 52 条 · 何时开始施行](条文补录001.lean#L525) |
| [长治市漳泽湖生态保护与修复条例](原文/长治市漳泽湖生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列义务](条文补录401.lean#L262) · [4](长治市漳泽湖生态保护与修复条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L246) · [第 6 条 · 并列两项任务](条文补录1101.lean#L130) · [第 7 条 · 主体权利行使](条文补录901.lean#L77) · [第 8 条 · 义务](行为规范001.lean#L250) · [第 9 条 · 分句条件义务](条文补录601.lean#L144) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [11](长治市漳泽湖生态保护与修复条例.lean#L26) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 13 条 · 义务](行为规范001.lean#L254) · [第 14 条 · 禁止行为](条文补录001.lean#L538) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 16 条 · 并列三项任务](条文补录1101.lean#L143) · [第 17 条 · 明示途径核对](条文补录2701.lean#L116) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 19 条 · 义务](行为规范001.lean#L258) · [第 20 条 · 转引依据与办理记录](条文补录14802.lean#L10) · [第 21 条 · 并列义务](条文补录401.lean#L275) · [第 22 条 · 并列义务](条文补录401.lean#L288) · [第 23 条 · 责任转致核对](条文补录3301.lean#L166) · [第 24 条 · 义务](行为规范001.lean#L262) · [第 25 条 · 何时开始施行](条文补录001.lean#L561) |
| [长治市生活垃圾分类管理条例](原文/长治市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L196) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 6 条 · 村居委员会职责](条文补录701.lean#L66) · [第 7 条 · 并列两项任务](条文补录1101.lean#L156) · [第 8 条 · 义务](行为规范001.lean#L269) · [第 9 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 11 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 12 条 · 条件义务](条文补录401.lean#L301) · [第 13 条 · 并列三项任务](条文补录1101.lean#L169) · [第 14 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 15 条 · 鼓励事项](条文补录1501.lean#L152) · [第 16 条 · 并列行为核对](条文补录2301.lean#L138) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 20 条 · 并列义务](条文补录401.lean#L314) · [21](长治市生活垃圾分类管理条例.lean#L11) · [第 22 条 · 禁止](行为规范001.lean#L273) · [第 23 条 · 并列两项任务](条文补录1101.lean#L182) · [第 24 条 · 办理程度核对](条文补录2501.lean#L91) · [25](长治市生活垃圾分类管理条例.lean#L28) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 27 条 · 并列三项任务](条文补录1101.lean#L195) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 31 条 · 义务](行为规范001.lean#L277) · [第 32 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 33 条 · 前件合读与禁止行为](条文补录15301.lean#L155) · [第 34 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 35 条 · 条件许可行为](条文补录901.lean#L90) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 37 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 38 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 39 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 41 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 42 条 · 分项义务](条文补录301.lean#L212) · [第 43 条 · 条件义务](条文补录401.lean#L327) · [第 44 条 · 阶段义务](条文补录501.lean#L54) · [第 45 条 · 义务](行为规范001.lean#L281) · [第 46 条 · 逐项分工核对](条文补录4301.lean#L92) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 48 条 · 社会公开](条文补录1201.lean#L130) · [第 49 条 · 会同办理](条文补录1201.lean#L143) · [第 50 条 · 并列义务](条文补录401.lean#L340) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 52 条 · 主体权利行使](条文补录901.lean#L103) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 54 条 · 责任转致核对](条文补录3301.lean#L180) · [第 55 条 · 罚款区间](条文补录001.lean#L574) · [第 56 条 · 罚款区间](条文补录001.lean#L593) · [第 57 条 · 罚款区间](条文补录001.lean#L606) · [第 58 条 · 罚款区间](条文补录001.lean#L624) · [第 59 条 · 罚款区间](数值规则.lean#L63) · [第 60 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 61 条 · 何时开始施行](条文补录001.lean#L639) |
| [长治市电动车管理条例](原文/长治市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L236) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 9 条 · 义务](行为规范001.lean#L288) · [第 10 条 · 社会公开](条文补录1201.lean#L156) · [第 11 条 · 标准规范核对](条文补录1401.lean#L104) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L246) · [15](长治市电动车管理条例.lean#L11) · [第 16 条 · 鼓励事项](条文补录1501.lean#L180) · [第 17 条 · 禁止行为](条文补录001.lean#L652) · [第 18 条 · 期限余量](数值规则.lean#L76) · [第 19 条 · 日数余量](条文补录001.lean#L670) · [第 20 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 21 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 23 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 24 条 · 义务](行为规范001.lean#L292) · [第 25 条 · 年满周岁](条文补录101.lean#L245) · [第 26 条 · 义务](行为规范001.lean#L296) · [第 27 条 · 分项义务](条文补录301.lean#L252) · [第 28 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 29 条 · 年满周岁](条文补录101.lean#L256) · [第 30 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [第 31 条 · 条件权利行使](条文补录901.lean#L116) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 33 条 · 条件义务](条文补录401.lean#L353) · [第 34 条 · 鼓励事项](条文补录1501.lean#L194) · [35](长治市电动车管理条例.lean#L28) · [第 36 条 · 分句条件义务](条文补录601.lean#L170) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 38 条 · 义务](行为规范001.lean#L300) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 40 条 · 两项禁止](条文补录601.lean#L183) · [第 41 条 · 责任转致核对](条文补录3301.lean#L194) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 45 条 · 责令事项核对](条文补录2601.lean#L40) · [第 46 条 · 协同原则与两端核对](条文补录14804.lean#L11) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 48 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 49 条 · 何时开始施行](条文补录001.lean#L684) |
| [长治市电梯安全管理条例](原文/长治市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L272) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 7 条 · 义务](行为规范001.lean#L307) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 9 条 · 分句条件义务](条文补录601.lean#L196) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 11 条 · 条件禁止](条文补录401.lean#L366) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 13 条 · 标准规范核对](条文补录1401.lean#L117) · [第 14 条 · 标准规范核对](条文补录1401.lean#L130) · [15](长治市电梯安全管理条例.lean#L11) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 18 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 19 条 · 日数余量](条文补录001.lean#L697) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 21 条 · 数量下限](条文补录101.lean#L270) · [第 22 条 · 列举情形之一](条文补录301.lean#L289) · [第 23 条 · 分项禁止](条文补录301.lean#L310) · [第 24 条 · 分句条件禁止](条文补录601.lean#L235) · [第 25 条 · 阶段义务](条文补录501.lean#L67) · [第 26 条 · 分句条件义务](条文补录601.lean#L248) · [第 27 条 · 列举情形之一](条文补录301.lean#L329) · [第 28 条 · 加强工作](条文补录1701.lean#L129) · [第 29 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 30 条 · 义务](行为规范001.lean#L311) · [第 31 条 · 义务](行为规范001.lean#L315) · [32](长治市电梯安全管理条例.lean#L35) · [第 33 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 34 条 · 责任转致核对](条文补录3301.lean#L208) · [第 35 条 · 罚款区间](数值规则.lean#L90) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 38 条 · 何时开始施行](条文补录001.lean#L711) |
| [长治市禁止燃放烟花爆竹规定](原文/长治市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d556017345d1359a1752) | 12 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L57) · [2](长治市禁止燃放烟花爆竹规定.lean#L57) · [第 3 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [4](长治市禁止燃放烟花爆竹规定.lean#L77) · [5](长治市禁止燃放烟花爆竹规定.lean#L11) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 7 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [8](长治市禁止燃放烟花爆竹规定.lean#L30) · [第 9 条 · 责任转致核对](条文补录3301.lean#L222) · [10](长治市禁止燃放烟花爆竹规定.lean#L107) · [第 11 条 · 罚款区间](数值规则.lean#L103) · [第 12 条 · 何时开始施行](条文补录001.lean#L724) |
| [长治市见义勇为人员奖励和保障条例](原文/长治市见义勇为人员奖励和保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L351) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 6 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 7 条 · 鼓励事项](条文补录1501.lean#L222) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 10 条 · 条件义务](条文补录401.lean#L379) · [11](长治市见义勇为人员奖励和保障条例.lean#L11) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 14 条 · 分句条件义务](条文补录601.lean#L261) · [第 15 条 · 期限余量](数值规则.lean#L117) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 18 条 · 主体许可行为](条文补录901.lean#L129) · [19](长治市见义勇为人员奖励和保障条例.lean#L37) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 21 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 22 条 · 鼓励事项](条文补录1501.lean#L236) · [第 23 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 25 条 · 并列两项任务](条文补录1101.lean#L208) · [第 26 条 · 条件下的义务与禁止](条文补录601.lean#L274) · [第 27 条 · 条件权利行使](条文补录901.lean#L142) · [第 28 条 · 条件义务](条文补录401.lean#L392) · [第 29 条 · 前件和对应事项之事后办理](条文补录19501.lean#L26) · [第 30 条 · 办理管理主体](条文补录2201.lean#L25) · [第 31 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 32 条 · 及时办理](条文补录1201.lean#L169) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 34 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 35 条 · 条件义务](条文补录401.lean#L405) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 37 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 41 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 42 条 · 责任转致核对](条文补录3301.lean#L236) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 44 条 · 何时开始施行](条文补录001.lean#L737) |
| [长治市辛安泉饮用水水源地保护条例](原文/长治市辛安泉饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 4 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 6 条 · 义务](行为规范001.lean#L322) · [第 7 条 · 直接负责事项](条文补录801.lean#L206) · [第 8 条 · 义务](行为规范001.lean#L326) · [第 9 条 · 义务](行为规范001.lean#L330) · [第 10 条 · 义务](行为规范001.lean#L334) · [第 11 条 · 适用语境与行使权利](条文补录13801.lean#L96) · [第 12 条 · 义务](行为规范001.lean#L338) · [第 13 条 · 义务](行为规范001.lean#L342) · [第 14 条 · 禁止行为](条文补录001.lean#L750) · [第 15 条 · 禁止行为](条文补录001.lean#L768) · [第 16 条 · 禁止行为](条文补录001.lean#L788) · [17](长治市辛安泉饮用水水源地保护条例.lean#L11) · [18](长治市辛安泉饮用水水源地保护条例.lean#L69) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 20 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 21 条 · 并列行为核对](条文补录2301.lean#L152) · [22](长治市辛安泉饮用水水源地保护条例.lean#L35) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 25 条 · 义务](行为规范001.lean#L346) · [第 26 条 · 义务](行为规范001.lean#L350) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 29 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 30 条 · 加强工作](条文补录1701.lean#L142) · [第 31 条 · 逐年办理](条文补录1201.lean#L182) · [第 32 条 · 责任转致核对](条文补录3301.lean#L250) · [第 33 条 · 任一情形](条文补录001.lean#L808) · [第 34 条 · 罚款区间](条文补录001.lean#L824) · [第 35 条 · 罚款区间](条文补录001.lean#L838) · [第 36 条 · 罚款区间](条文补录001.lean#L852) · [第 37 条 · 罚款上限](条文补录101.lean#L290) · [第 38 条 · 罚款区间](条文补录001.lean#L865) · [第 39 条 · 罚款区间](数值规则.lean#L130) · [第 40 条 · 罚款区间](条文补录001.lean#L878) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 42 条 · 何时开始施行](条文补录14201.lean#L42) |
| [长治市不可移动文物保护条例](原文/长治市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f017475f23ce50821) | 待核 | [原文第 28 行](原文/长治市不可移动文物保护条例.md?plain=1#L28) · [节选 · 适用范围](条文节选.lean#L8) |
| [长治市城市绿化条例](原文/长治市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53c40e846f02) | 待核 | [原文第 37 行](原文/长治市城市绿化条例.md?plain=1#L37) · [节选 · 适用范围](条文节选.lean#L28) |
| [长治市沁河流域生态修复与保护条例](原文/长治市沁河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd204e1264f2d) | 待核 | [原文第 109 行](原文/长治市沁河流域生态修复与保护条例.md?plain=1#L109) · [节选 · 禁止](条文节选.lean#L48) |
| [长治市红色文化遗址保护利用条例](原文/长治市红色文化遗址保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b119acd138d) | 待核 | [原文第 31 行](原文/长治市红色文化遗址保护利用条例.md?plain=1#L31) · [节选 · 适用范围](条文节选.lean#L73) |
