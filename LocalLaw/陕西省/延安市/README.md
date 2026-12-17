# 延安市地方性法规

[返回陕西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 19 件**　共归档 19 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 728 / 728 个可计条号，其中 710 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [延安市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865)

索引公布日 2024-03-29，施行日 2024-07-01。

> 第五条　公安机关是养犬管理工作的行政主管部门，负责养犬管理登记，养犬证的核发、年检，查处涉犬引发违反治安管理的行为，配合有关部门开展相关执法、应急处置及依法捕杀狂犬等工作。
> 城市管理行政执法部门负责查处养犬影响市容市貌和环境卫生的违法行为，配合做好流浪犬的控制、处置工作。
> 农业农村部门负责犬只的防疫和检疫、狂犬病等犬类疫情监测和处置，犬只无害化处理、犬只诊疗和收容留检场所动物防疫的监督管理工作，查处饲养犬只未按照规定定期进行狂犬病免疫接种行为。
> 卫生健康部门负责人患狂犬病疫情监测、健康教育和犬伤规范化处置，做好人用狂犬病疫苗接种及狂犬病人救治工作。
> 财政、市场监督管理、住房和城乡建设等有关部门按照各自职责共同做好养犬管理工作。

[第 5 条 · 登记职责 · 查看 Lean 形式化](延安市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记职责。公安机关负责养犬登记、养犬证核发和年检 -/
inductive DogOffice where
  | police | urbanManagement | agriculture | health | other

inductive DogRegistrationTask where
  | register | issueCertificate | annualInspection

def handlesDogRegistration (office : DogOffice) (task : DogRegistrationTask) : Bool :=
  match office, task with
  | .police, .register | .police, .issueCertificate | .police, .annualInspection => true
  | _, _ => false

theorem policeHandleRegistrationMatters (task : DogRegistrationTask) :
    handlesDogRegistration .police task = true := by cases task <;> decide

example : handlesDogRegistration .police .annualInspection = true := by decide
example : handlesDogRegistration .urbanManagement .issueCertificate = false := by decide
```

</details>

> 第十七条　除专门为犬只提供服务或者开设专门的犬只服务区域外，禁止携带犬只进入下列区域：
> （一）国家机关、企业事业单位办公区域；
> （二）学校、幼儿园、托育机构、医院；
> （三）革命旧址、烈士陵园、纪念馆、文物保护单位；
> （四）影剧院、图书馆、宾馆、商场、餐饮场所、娱乐场所；
> （五）其他明示禁止携带犬只进入的区域。

[第 17 条 · 携犬进入区域 · 查看 Lean 形式化](延安市养犬管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬进入区域。列举场所和明示禁止区域原则上禁止携犬进入，专门犬只服务场所或区域除外 -/
inductive DogEntryZone where
  | office | educationOrCare | historicSite | publicVenue | other

def dogEntryProhibited (zone : DogEntryZone) (postedBan dedicatedDogService : Bool) : Bool :=
  !dedicatedDogService && (match zone with
    | .other => postedBan
    | _ => true)

theorem serviceAreaException (zone : DogEntryZone) (postedBan : Bool) :
    dogEntryProhibited zone postedBan true = false := by rfl

example : dogEntryProhibited .office false false = true := by decide
example : dogEntryProhibited .other false false = false := by decide
```

</details>

> 第十八条　犬只伤害他人的，养犬人、养犬单位应当立即将受害人送至医疗机构诊治，并依法承担相应的责任。养犬人、养犬单位应当在二十四小时内将伤人犬只送至依法设立的动物防疫机构或动物诊疗机构进行狂犬病抗体检测，不得隐匿、转移犬只。
> 遗弃、逃逸的犬只在遗弃、逃逸期间造成他人损害的，由养犬人、养犬单位依法承担侵权责任。
> 鼓励养犬人投保犬只责任保险。

[第 18 条 · 遗弃或逃逸期间的侵权责任 · 查看 Lean 形式化](延安市养犬管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗弃或逃逸期间的侵权责任。遗弃或逃逸期间犬只造成他人损害的，由养犬人或养犬单位依法承担侵权责任 -/
inductive DogCustody where
  | inCustody | abandoned | escaped

def strayPeriodLiabilityRule (custody : DogCustody) (harmsAnother : Bool) : Bool :=
  harmsAnother && (match custody with
    | .abandoned | .escaped => true
    | .inCustody => false)

theorem escapeLiabilityRequiresHarm (harmsAnother : Bool) :
    strayPeriodLiabilityRule .escaped harmsAnother = harmsAnother := by
  cases harmsAnother <;> decide

example : strayPeriodLiabilityRule .abandoned true = true := by decide
example : strayPeriodLiabilityRule .escaped false = false := by decide
```

</details>

> 第二十条　市、县（市、区）人民政府根据需要，可以通过购买服务、委托、设置等方式提供犬只收容留检场所。
> 鼓励、支持有条件的动物保护组织或者个人设立犬只收容留检场所。设立的收容留检场所应当符合动物防疫条件，接受相关部门监督。

[第 20 条 · 政府提供场所的方式 · 查看 Lean 形式化](延安市养犬管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府提供场所的方式。市、县级人民政府根据需要可购买服务、委托或者设置场所 -/
inductive GovernmentLevel where
  | city | countyLevel | other

inductive FacilityProvision where
  | purchaseService | commission | establish | other

def listedFacilityProvision (level : GovernmentLevel) (needed : Bool)
    (method : FacilityProvision) : Bool :=
  needed && (match level with
    | .city | .countyLevel => true
    | .other => false) && (match method with
    | .purchaseService | .commission | .establish => true
    | .other => false)

theorem countyMayCommissionFacility :
    listedFacilityProvision .countyLevel true .commission = true := by decide

example : listedFacilityProvision .city true .purchaseService = true := by decide
example : listedFacilityProvision .city false .establish = false := by decide
```

</details>

> 第三十条　违反本条例规定，养犬人、养犬单位一年内受到三次以上行政处罚的，公安机关吊销养犬登记证，自吊销之日起两年内不予办理养犬登记。

[第 30 条 · 重复处罚和登记限制 · 查看 Lean 形式化](延安市养犬管理条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重复处罚和登记限制。一年内因违反本条例受三次以上行政处罚触发吊销，吊销之日起两年内不予登记 -/
def mustRevokeDogCertificate (violationsPunishedWithinYear : Nat) : Bool :=
  decide (3 ≤ violationsPunishedWithinYear)

def registrationBlockedAfterRevocation (revoked : Bool) (completedYears : Nat) : Bool :=
  revoked && decide (completedYears < 2)

theorem revocationAndYearBoundary :
    mustRevokeDogCertificate 3 = true ∧ registrationBlockedAfterRevocation true 2 = false := by
  decide

example : mustRevokeDogCertificate 2 = false := by decide
example : registrationBlockedAfterRevocation true 1 = true := by decide
example : registrationBlockedAfterRevocation false 0 = false := by decide
```

</details>

### [延安市农村供水用水条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f)

索引公布日 2026-09-30，施行日 2026-12-01。

> 第三条　农村供水是指通过农村供水工程或者城市供水管网延伸工程向农村提供生产生活用水和公共服务用水的活动，不包括农业灌溉供水。
> 农村供水工程包括集中式供水工程和分散式供水工程。

[第 3 条 · 供水定义 · 查看 Lean 形式化](延安市农村供水用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水定义。通过两类工程之一向农村提供规定用途的用水，农业灌溉供水除外 -/
inductive SupplyNetwork where
  | ruralWorks | urbanExtension | other

inductive WaterUse where
  | production | household | publicService | irrigation | other

def isRuralSupply (toRuralArea : Bool) (network : SupplyNetwork) (purpose : WaterUse) : Bool :=
  toRuralArea && (match network with
    | .ruralWorks | .urbanExtension => true
    | .other => false) && (match purpose with
    | .production | .household | .publicService => true
    | .irrigation | .other => false)

theorem irrigationExcluded (rural : Bool) (network : SupplyNetwork) :
    isRuralSupply rural network .irrigation = false := by
  cases rural <;> cases network <;> decide

example : isRuralSupply true .urbanExtension .publicService = true := by decide
example : isRuralSupply true .ruralWorks .irrigation = false := by decide
```

</details>

> 第八条　农村供水工程建设以政府投资为主，鼓励和引导社会资本、农村集体经济组织、受益群众通过投资、捐赠等方式参与建设。

[第 8 条 · 建设参与方式 · 查看 Lean 形式化](延安市农村供水用水条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设参与方式。鼓励社会资本、农村集体经济组织和受益群众投资或捐赠，政府投资为主 -/
inductive Participant where
  | socialCapital | ruralCollective | beneficiary | other

inductive Contribution where
  | investment | donation | other

def listedConstructionSupport (participant : Participant) (contribution : Contribution) : Bool :=
  (match participant with
    | .socialCapital | .ruralCollective | .beneficiary => true
    | .other => false) && (match contribution with
    | .investment | .donation => true
    | .other => false)

theorem collectiveInvestmentEncouraged :
    listedConstructionSupport .ruralCollective .investment = true := by decide

example : listedConstructionSupport .beneficiary .donation = true := by decide
example : listedConstructionSupport .socialCapital .other = false := by decide
```

</details>

> 第十四条　市、县（市、区）水行政主管部门应当按照国家和省、市有关规定，划定农村供水工程保护范围。
> 农村供水工程保护范围内，禁止从事影响供水工程运行和危害供水工程安全的爆破、打井、采石、取土等活动。

[第 14 条 · 保护范围划定机关 · 查看 Lean 形式化](延安市农村供水用水条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围划定机关。市及县、市辖区等县级水行政主管部门应按有关规定划定保护范围 -/
inductive WaterAuthorityLevel where
  | city | countyLevel | other

def mustDelineateSupplyProtection (level : WaterAuthorityLevel) (waterAuthority : Bool) : Bool :=
  waterAuthority && (match level with
    | .city | .countyLevel => true
    | .other => false)

theorem countyWaterAuthorityDelineates (waterAuthority : Bool) :
    mustDelineateSupplyProtection .countyLevel waterAuthority = waterAuthority := by
  cases waterAuthority <;> decide

example : mustDelineateSupplyProtection .city true = true := by decide
example : mustDelineateSupplyProtection .countyLevel false = false := by decide
```

</details>

> 第三十二条　本条例中下列用语的含义：
> （一）集中式供水工程，是指从水源集中取水，经必要的净化消毒后，通过配水管网输送到用户或集中供水点，设计日供水规模十立方米以上或者供水人口一百人以上的供水工程。包括：
> 1.规模化供水工程，是指设计日供水规模一千立方米以上，或者设计供水人口一万人以上的集中供水工程。
> 2.小型集中供水工程，是指设计日供水规模小于一千立方米且设计供水人口小于一万人的集中式供水工程。
> （二）分散式供水工程，是指设计日供水规模小于十立方米且供水人口小于一百人的供水工程。包括：以村组或者以户为单元的集雨水窖、引泉、土井、浅机井等小型供水工程。

[第 32 条 · 规模和供水人口阈值 · 查看 Lean 形式化](延安市农村供水用水条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规模和供水人口阈值。日供水规模达到十立方米或供水人口达到一百人即满足集中式工程数值门槛，集中式工程达到一千立方米或一万人即属于规模化工程，分散式工程须低于两个集中式数值门槛 -/
def meetsCentralSupplyThreshold (dailyVolume population : Nat) : Bool :=
  decide (10 ≤ dailyVolume) || decide (100 ≤ population)

def meetsDispersedSupplyThreshold (dailyVolume population : Nat) : Bool :=
  decide (dailyVolume < 10) && decide (population < 100)

def isLargeCentralSupply (central : Bool) (dailyVolume population : Nat) : Bool :=
  central && (decide (1000 ≤ dailyVolume) || decide (10000 ≤ population))

def isSmallCentralSupply (central : Bool) (dailyVolume population : Nat) : Bool :=
  central && decide (dailyVolume < 1000) && decide (population < 10000)

theorem populationCutoffExcludesDispersed (dailyVolume : Nat) :
    meetsDispersedSupplyThreshold dailyVolume 100 = false := by
  unfold meetsDispersedSupplyThreshold
  cases decide (dailyVolume < 10) <;> decide

example : meetsCentralSupplyThreshold 10 0 = true := by decide
example : meetsDispersedSupplyThreshold 9 99 = true := by decide
example : meetsDispersedSupplyThreshold 10 99 = false := by decide
example : isLargeCentralSupply true 999 10000 = true := by decide
example : isSmallCentralSupply true 1000 9999 = false := by decide
```

</details>

### [延安市农村集体聚餐食品安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d)

索引公布日 2023-05-08，施行日 2023-06-01。

> 第十四条　食品留样按照品种分别盛放于清洗消毒后的密闭容器内，在专用冷藏设备中冷藏存放四十八小时以上，每个品种的留样量不少于一百二十五克，并标注留样食品名称、时间、人员等。使用非统一供应居民生活用水的，对用水留样。

[第 14 条 · 食品留样量、冷藏时长、非统一供水留样 · 查看 Lean 形式化](延安市农村集体聚餐食品安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 食品留样量、冷藏时长、非统一供水留样。每个品种至少留样125克并冷藏至少48小时；用水非统一供应时另须留样。 -/
def sampleRequirements (grams hours : Nat) (unifiedWater waterSampled : Bool) : Prop :=
  125 ≤ grams ∧ 48 ≤ hours ∧ (unifiedWater = false → waterSampled = true)

theorem sampleRequiredForNonUnifiedWater {grams hours : Nat} {waterSampled : Bool}
    (h : sampleRequirements grams hours false waterSampled) : waterSampled = true :=
  h.2.2 rfl

example : sampleRequirements 125 48 false true := by
  exact ⟨by decide, by decide, fun _ => rfl⟩

example : ¬ sampleRequirements 125 48 false false := by
  intro h
  have impossible := sampleRequiredForNonUnifiedWater h
  cases impossible
```

</details>

### [延安市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10)

按索引 2024-10-09 公布版本，2024-10-09 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](延安市地方立法条例.lean#L13)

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

### [延安市宝塔山保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0)

索引公布日 2024-12-04，施行日 2025-05-01。

> 第十七条　任何单位、个人不得从事下列活动：
> （一）擅自在宝塔保护区内爆破、削坡、进行工程建设以及从事其他可能引发地质灾害的活动；
> （二）转让、抵押宝塔山文物，将文物作为企业资产经营；
> （三）擅自改变保护区内国有土地使用用途；
> （四）保护区内设置固体废弃物堆放场所；
> （五）未经无人驾驶航空器飞行主管部门批准，在宝塔山禁飞区域实施无人驾驶航空器飞行、拍摄活动；
> （六）在宝塔山从事种植、放牧等破坏植被的活动；
> （七）携带火种、易燃、易爆物品等危险物品进入保护区；
> （八）从事法律法规禁止的其他活动。

[第 17 条 · 第二、三、四、六项 · 查看 Lean 形式化](延安市宝塔山保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三、四、六项。将转让、抵押、企业资产经营、擅自改变国有土地用途、设置固废堆放场所及破坏植被纳入本模型。 -/
def enumeratedBan (transfer mortgage businessUse unauthorizedLandUse wasteSite vegetationDamage : Bool) : Bool :=
  transfer || mortgage || businessUse || unauthorizedLandUse || wasteSite || vegetationDamage

theorem wasteSiteTriggersBan (transfer mortgage businessUse unauthorizedLandUse vegetationDamage : Bool) :
    enumeratedBan transfer mortgage businessUse unauthorizedLandUse true vegetationDamage = true := by
  cases transfer <;> cases mortgage <;> cases businessUse <;> cases unauthorizedLandUse <;> rfl

example : enumeratedBan false false false false true false = true := by decide
example : enumeratedBan false false false false false false = false := by decide
```

</details>

> 第二十五条　市林业部门、保护管理责任人应当在各自管辖范围内采取抚育间伐、补植补造和林分改造和病虫害防治等措施，保护宝塔山山体生态多样性，促进林木更新，提高森林覆盖率和水源涵养能力，增强宝塔山山体的生态功能。

[第 25 条 · 职责主体及管辖范围 · 查看 Lean 形式化](延安市宝塔山保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职责主体及管辖范围。市林业部门和保护管理责任人各在其管辖范围内负有采取生态保护措施的职责。 -/
inductive ForestActor where
  | cityForestry
  | protectionManager
  | other

def forestMeasureDuty : ForestActor → Bool → Bool
  | .cityForestry, within | .protectionManager, within => within
  | .other, _ => false

theorem managerDutyWithinJurisdiction :
    forestMeasureDuty .protectionManager true = true := rfl

example : forestMeasureDuty .cityForestry true = true := rfl
example : forestMeasureDuty .protectionManager false = false := rfl
```

</details>

### [延安市实施《陕西省延安革命旧址保护条例》办法](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b)

索引公布日 2020-09-01，施行日 2020-10-01。

> 第二十四条　革命旧址保护范围内的建设活动，应当符合下列规定：
> （一）不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在革命旧址保护范围内进行爆破、钻探、挖掘等作业的，应当保证革命旧址的安全和历史风貌的完整性，并依法履行报批手续；
> （二）实施与革命旧址保护有关的建设工程，应当制定文物保护工程方案，并依法履行报批手续；
> （三）布设消防、安防、通信等必要设施不得对革命旧址本体及历史风貌造成损害，外观色彩应当与革命旧址及周边环境相协调；
> （四）法律、法规规定的其他要求。

[第 24 条 · 第二项保护工程 · 查看 Lean 形式化](延安市实施《陕西省延安革命旧址保护条例》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项保护工程。保护范围内实施与革命旧址保护有关的建设工程须制定文物保护工程方案并依法履行报批手续。 -/
def heritageProjectRequirements (hasPlan approvalProcedure : Bool) : Bool :=
  hasPlan && approvalProcedure

theorem planAloneInsufficient :
    heritageProjectRequirements true false = false := rfl

example : heritageProjectRequirements true true = true := rfl
example : heritageProjectRequirements false true = false := rfl
```

</details>

> 第二十六条　市、县（市、区）人民政府应当做好下列革命旧址空间特征保护工作：
> 禁止从事采矿、挖石、取土及移山造地等可能破坏革命旧址周边山形水系的活动；
> （二）防止山体滑坡对位于黄土梁峁上革命旧址的破坏；
> （三）严格控制战争遗址保护区划内的生产活动类型，防止对革命旧址历史风貌和周边自然环境的破坏；
> （四）法律、法规和保护规划规定的其他要求。

[第 26 条 · 市县政府及空间特征保护工作 · 查看 Lean 形式化](延安市实施《陕西省延安革命旧址保护条例》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府及空间特征保护工作。对市、县（市、区）政府的三类列举工作，分别记录禁止可能破坏山形水系的活动、防滑坡和严控战争遗址保护区划内生产活动类型，另记录规范规定的其他适用要求。 -/
def spatialProtectionRequirements (terrainActivityBan landslidePrevention productionControl otherRequirementsMet : Bool) : Prop :=
  terrainActivityBan = true ∧ landslidePrevention = true ∧
  productionControl = true ∧ otherRequirementsMet = true

theorem conservationRequiresProductionControls {terrainActivityBan landslidePrevention productionControl otherRequirementsMet : Bool}
    (h : spatialProtectionRequirements terrainActivityBan landslidePrevention productionControl otherRequirementsMet) :
    productionControl = true :=
  h.2.2.1

example : spatialProtectionRequirements true true true true := ⟨rfl, rfl, rfl, rfl⟩
example : ¬ spatialProtectionRequirements true true false true := by
  intro h
  have impossible := conservationRequiresProductionControls h
  cases impossible
```

</details>

> 第四十五条　对破坏革命旧址等损害国家利益和社会公共利益的行为，检察机关可依法向人民法院提起公益诉讼。

[第 45 条 · 检察机关公益诉讼 · 查看 Lean 形式化](延安市实施《陕西省延安革命旧址保护条例》办法.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检察机关公益诉讼。检察机关对破坏革命旧址等损害国家利益和社会公共利益的行为，可依法向人民法院提起公益诉讼。 -/
inductive SuitActor where
  | procuratorate
  | other

def publicInterestSuitAllowed : SuitActor → Bool → Bool
  | .procuratorate, qualifyingHarm => qualifyingHarm
  | .other, _ => false

theorem qualifyingCaseAllowsProcuratorialSuit :
    publicInterestSuitAllowed .procuratorate true = true := rfl

example : publicInterestSuitAllowed .procuratorate false = false := rfl
example : publicInterestSuitAllowed .other true = false := rfl
```

</details>

### [延安市延河流域水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d)

索引公布日 2026-08-01，施行日 2026-08-15。

> 第六条　市、县（区）、乡（镇）实行河长制。河长定期巡河，分级分段组织领导本行政区域延河流域水污染防治工作。
> 街道办事处在其派出的人民政府领导下履行河长制有关职责。

[第 6 条 · 街道办事处履行河长制职责 · 查看 Lean 形式化](延安市延河流域水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道办事处履行河长制职责。街道办事处在派出它的人民政府领导下履行有关职责。 -/
def streetOfficeResponsibilityRule (streetOffice : Bool) (underSendingGovernment : Bool) : Bool :=
  streetOffice && underSendingGovernment

theorem streetOfficeResponsibility : streetOfficeResponsibilityRule true true = true := by decide

example : streetOfficeResponsibilityRule true true = true := by decide
example : streetOfficeResponsibilityRule true false = false := by decide
```

</details>

### [延安市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03)

索引公布日 2026-08-01，施行日 2026-08-15。

> 第九条　在维护公共环境卫生方面，自觉遵守下列行为规范：
> （一）爱护公共环境卫生，保持干净、整洁；
> （二）减少垃圾生成，依法依规分类投放垃圾；
> （三）文明如厕，保持公共厕所卫生；
> （四）遵守控烟规定，在非禁止吸烟场所或者区域吸烟时合理避开他人；
> （五）在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩，保持社交距离；
> （六）其他行为规范。

[第 9 条 · 公共环境卫生中的垃圾投放 · 查看 Lean 形式化](延安市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共环境卫生中的垃圾投放。垃圾投放须依法依规分类。 -/
def wasteSortingRequirementRule (discards : Bool) (sorted : Bool) : Bool :=
  !discards || sorted

theorem wasteSortingRequirement : wasteSortingRequirementRule true true = true := by decide

example : wasteSortingRequirementRule false false = true := by decide
example : wasteSortingRequirementRule true false = false := by decide
```

</details>

> 第十五条　在维护医院文明方面，自觉遵守下列行为规范：
> （一）遵守医疗机构有关就诊、治疗、检查的规定，文明候诊、有序排队，配合开展诊疗活动，保持诊疗场所的整洁和安静；
> （二）患有传染病或者与传染病患者有密切接触的，依法配合相关检验检疫、隔离治疗、健康管理等措施，如实提供有关情况；
> （三）尊重和理解医务人员，通过合法途径处理医疗纠纷，不得侮辱、威胁、恐吓、故意伤害医务人员或者非法限制医务人员人身自由，不得在医疗场所聚众滋事、扰乱医疗秩序；
> （四）医务人员应当恪守职业道德规范，尊重、关心、爱护患者，依法保护患者隐私和个人信息；
> （五）其他行为规范。

[第 15 条 · 维护医院文明中的纠纷处理 · 查看 Lean 形式化](延安市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护医院文明中的纠纷处理。处理医疗纠纷须通过合法途径。 -/
def lawfulDisputeHandlingRule (handlingDispute : Bool) (lawfulChannel : Bool) : Bool :=
  !handlingDispute || lawfulChannel

theorem lawfulDisputeHandling : lawfulDisputeHandlingRule true true = true := by decide

example : lawfulDisputeHandlingRule false false = true := by decide
example : lawfulDisputeHandlingRule true false = false := by decide
```

</details>

> 第十七条　在维护网络文明方面，自觉遵守下列行为规范：
> （一）维护安全、健康的网络环境；
> （二）文明上网，理性表达，尊重他人权利；
> （三）抵制互联网违法和不良信息，不得编造、发布、传播虚假、低俗污秽和损害他人合法权益的信息，拒绝网络暴力；
> （四）培养和提高公民的网络素养，增强公民科学、文明、安全、合理使用网络的意识和能力；
> （五）其他行为规范。

[第 17 条 · 网络文明中的信息传播 · 查看 Lean 形式化](延安市文明行为促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络文明中的信息传播。禁止编造、发布或传播该款列举的信息。 -/
def coveredOnlineInformationRule (coveredInformation : Bool) (fabricates : Bool) (publishes : Bool) (spreads : Bool) : Bool :=
  coveredInformation && (fabricates || publishes || spreads)

theorem coveredOnlineInformation : coveredOnlineInformationRule true false false true = true := by decide

example : coveredOnlineInformationRule true true false false = true := by decide
example : coveredOnlineInformationRule false false true true = false := by decide
```

</details>

> 第十八条　在文明饲养宠物方面，自觉遵守下列行为规范：
> （一）管理好所养宠物，避免干扰他人正常生活；
> （二）饲养宠物的种类应当符合规定，依法为所养宠物注射疫苗；
> （三）携带犬只或者其他宠物外出，由成年人用牵引带牵领或者装入笼内，主动避让行人；
> （四）不得虐待遗弃宠物；
> （五）其他行为规范。

[第 18 条 · 携带宠物外出 · 查看 Lean 形式化](延安市文明行为促进条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携带宠物外出。携带宠物外出须由成年人用牵引带牵领或者装入笼内，并主动避让行人。 -/
def petOutingRequirementRule (outing : Bool) (adultLeash : Bool) (caged : Bool) (yields : Bool) : Bool :=
  !outing || ((adultLeash || caged) && yields)

theorem petOutingRequirement : petOutingRequirementRule true true false true = true := by decide

example : petOutingRequirementRule true false true true = true := by decide
example : petOutingRequirementRule true false true false = false := by decide
```

</details>

> 第十九条　在移风易俗方面，自觉遵守和倡导下列行为规范：
> （一）节俭办理婚丧喜庆事宜，不铺张浪费、不奢侈攀比，提倡不收礼金；
> （二）厚养薄葬，提倡火葬，提倡网上祭扫、鲜花祭扫等文明祭扫方式；
> （三）办理丧事活动时，不在道路、居民区和其他公共区域焚烧、抛撒丧葬祭奠物品，不燃放烟花爆竹；
> （四）禁止低俗表演、闹婚、冥婚等陋俗；
> （五）其他行为规范。

[第 19 条 · 丧事中的公共区域祭奠物品处置 · 查看 Lean 形式化](延安市文明行为促进条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 丧事中的公共区域祭奠物品处置。办理丧事时禁止在道路、居民区等公共区域焚烧或抛撒丧葬祭奠物品。 -/
def publicFuneralDispersalRule (funeral : Bool) (publicArea : Bool) (burns : Bool) (scatters : Bool) : Bool :=
  funeral && publicArea && (burns || scatters)

theorem publicFuneralDispersal : publicFuneralDispersalRule true true false true = true := by decide

example : publicFuneralDispersalRule true true true false = true := by decide
example : publicFuneralDispersalRule true false false true = false := by decide
```

</details>

> 第二十一条　在弘扬社会正气方面，鼓励和倡导下列行为规范：
> （一）实施紧急现场救护、扶助等救助行为；
> （二）参加扶老、助残、纾困、助学、赈灾、优抚和医疗救助、社会治理、公共服务等慈善公益、志愿服务；
> （三）无偿献血和依法捐献造血干细胞、人体器官（组织）、遗体；
> （四）参加红色教育、红色研学和红色旅游，讲好红色故事，传唱红色歌曲；
> （五）向相关部门提供、捐献革命文史资料、革命文物；
> （六）崇尚、学习、捍卫英雄烈士，宣传、弘扬英雄烈士事迹和精神；
> （七）其他行为规范。

[第 21 条 · 向相关部门提供或捐献革命文史资料和革命文物 · 查看 Lean 形式化](延安市文明行为促进条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向相关部门提供或捐献革命文史资料和革命文物。倡导向相关部门提供、捐献革命文史资料或革命文物。 -/
def revolutionaryMaterialsContributionRule (relevantDepartment : Bool) (historicalMaterials : Bool) (culturalRelics : Bool) (provides : Bool) (donates : Bool) : Bool :=
  relevantDepartment && (historicalMaterials || culturalRelics) && (provides || donates)

theorem revolutionaryMaterialsContribution : revolutionaryMaterialsContributionRule true false true false true = true := by decide

example : revolutionaryMaterialsContributionRule true true false true false = true := by decide
example : revolutionaryMaterialsContributionRule false false true false true = false := by decide
```

</details>

> 第二十三条　在公共场所秩序方面，重点治理下列不文明行为：
> （一）大声喧哗，争吵谩骂，酗酒滋事；
> （二）踩踏、躺卧公共座椅，在公共交通工具内追逐、攀爬、霸占座位或者强迫他人让座，妨碍他人乘坐；
> （三）侵占、损毁公共绿地和绿化设施；
> （四）遇有突发事件时，不服从现场指挥，不配合应急处置措施。

[第 23 条 · 公共绿地和绿化设施秩序 · 查看 Lean 形式化](延安市文明行为促进条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共绿地和绿化设施秩序。侵占、损毁公共绿地或绿化设施属于重点治理行为。 -/
def publicGreenSpaceMisconductRule (greenSpace : Bool) (greenFacility : Bool) (occupies : Bool) (damages : Bool) : Bool :=
  (greenSpace || greenFacility) && (occupies || damages)

theorem publicGreenSpaceMisconduct : publicGreenSpaceMisconductRule false true false true = true := by decide

example : publicGreenSpaceMisconductRule true false true false = true := by decide
example : publicGreenSpaceMisconductRule false false false true = false := by decide
```

</details>

> 第二十五条　在交通安全与秩序、文明出行方面，重点治理下列不文明行为：
> （一）驾驶机动车时逆行、追逐竞驶、随意变道，经人行横道不礼让行人；
> （二）驾驶机动车时以手持方式使用手机等电子设备妨碍安全驾驶；
> （三）行人闯红灯、乱穿马路，翻越交通护栏、绿化隔离带；
> （四）在车行道上乞讨、兜售物品、散发宣传品；
> （五）机动车、非机动车不按照规定停放，占用、堵塞盲道、应急通道、消防通道等禁止停车区域和残障车位；
> （六）在限行的区域、路段以及时间内行驶；
> （七）公交车、出租车和网约车等公共交通工具驾驶员拒载、乱收费、中途甩客、故意绕道行驶，未经乘客同意招徕其他乘客同乘。

[第 25 条 · 机动车经人行横道礼让 · 查看 Lean 形式化](延安市文明行为促进条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车经人行横道礼让。驾驶机动车经人行横道不礼让行人属于重点治理行为。 -/
def crosswalkPriorityMisconductRule (drivingMotorVehicle : Bool) (crossingCrosswalk : Bool) (yieldsToPedestrians : Bool) : Bool :=
  drivingMotorVehicle && crossingCrosswalk && !yieldsToPedestrians

theorem crosswalkPriorityMisconduct : crosswalkPriorityMisconductRule true true false = true := by decide

example : crosswalkPriorityMisconductRule true true false = true := by decide
example : crosswalkPriorityMisconductRule true true true = false := by decide
```

</details>

### [延安市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998)

索引公布日 2024-10-09，施行日 2024-12-01。

> 第十条　建设项目有下列情形的，对其海绵城市建设管控指标不作强制性要求：
> （一）位于容易发生滑坡、崩塌、泥石流、地面塌陷等地质条件不适宜进行海绵城市建设区域的；
> （二）石油化工生产基地、加油站、大量生产或者使用重金属企业、垃圾填埋场、综合性医院、传染病医院、危险化学品仓储区等因水污染防治需要，无法进行海绵城市建设的；
> （三）属于桥梁、隧道、照明、保密工程、应急抢险、临时建筑、河道清淤、文物保护、通讯设施等工程类型的；
> （四）对已有建筑物进行翻新、改建等不涉及室外工程的；
> （五）其他因场地条件、项目类型等制约因素无法进行海绵城市建设的。

[第 10 条 · 既有建筑翻新改建的指标豁免 · 查看 Lean 形式化](延安市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有建筑翻新改建的指标豁免。已有建筑物翻新或改建等不涉及室外工程的，其海绵城市建设管控指标不作强制性要求。 -/
def existingBuildingIndoorExemptionRule (existingBuilding : Bool) (renovation : Bool) (alteration : Bool) (outdoorWork : Bool) : Bool :=
  existingBuilding && (renovation || alteration) && !outdoorWork

theorem existingBuildingIndoorExemption : existingBuildingIndoorExemptionRule true false true false = true := by decide

example : existingBuildingIndoorExemptionRule true true false false = true := by decide
example : existingBuildingIndoorExemptionRule true true false true = false := by decide
```

</details>

> 第十五条　政府投资建设的海绵城市设施由相关部门运营维护，或者采取政府购买服务等方式引进专业运营维护单位。
> 社会投资建设的海绵城市设施由所有权人或者其委托单位运营维护。
> 通过特许经营、政府与社会资本合作等投资模式建设的海绵城市设施，按照合同约定运营维护。
> 运营维护单位不明确的，按照“谁使用、谁维护”的原则确定运营维护主体。

[第 15 条 · 社会投资建设设施的运营维护 · 查看 Lean 形式化](延安市海绵城市建设管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会投资建设设施的运营维护。社会投资建设的海绵城市设施由所有权人或其委托单位运营维护。 -/
def privateInvestmentMaintenanceRule (privateInvestment : Bool) (owner : Bool) (ownerDelegate : Bool) : Bool :=
  !privateInvestment || owner || ownerDelegate

theorem privateInvestmentMaintenance : privateInvestmentMaintenanceRule true false true = true := by decide

example : privateInvestmentMaintenanceRule true true false = true := by decide
example : privateInvestmentMaintenanceRule true false false = false := by decide
```

</details>

> 第十九条　禁止向海绵城市设施排放、倾倒易堵塞物以及易燃易爆、有毒有害、易腐蚀性物质等危害海绵城市设施的行为。

[第 19 条 · 海绵城市设施防堵塞 · 查看 Lean 形式化](延安市海绵城市建设管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市设施防堵塞。禁止向海绵城市设施排放或倾倒易堵塞物。 -/
def spongeFacilityCloggingProhibitionRule (intoFacility : Bool) (cloggingMaterial : Bool) (discharges : Bool) (dumps : Bool) : Bool :=
  intoFacility && cloggingMaterial && (discharges || dumps)

theorem spongeFacilityCloggingProhibition : spongeFacilityCloggingProhibitionRule true true false true = true := by decide

example : spongeFacilityCloggingProhibitionRule true true true false = true := by decide
example : spongeFacilityCloggingProhibitionRule false true true false = false := by decide
```

</details>

### [延安市行政审批中介服务规定](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118)

索引公布日 2025-09-26，施行日 2025-11-01。

> 第三条　本规定所称行政审批中介服务（以下简称中介服务），是指审批部门在行政审批过程中，根据法律法规或者国务院决定要求申请人委托企业、事业单位、社会组织等机构（以下统称中介服务机构）开展的作为行政审批办理条件的有偿服务，包括各类技术审查、论证、评估、评价、检验、检测、鉴证、鉴定、证明、咨询、试验等。

[第 3 条 · 中介服务定义 · 查看 Lean 形式化](延安市行政审批中介服务规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中介服务定义。在审批过程中，审批部门依据法律法规或国务院决定要求申请人委托中介服务机构办理，并作为审批条件的有偿服务属于所称中介服务 -/
inductive ApprovalBasis where
  | lawOrRegulation | stateCouncilDecision | other

def isApprovalIntermediaryService
    (withinApproval requiredByDepartment applicantCommissionsInstitution approvalCondition paid : Bool)
    (basis : ApprovalBasis) : Bool :=
  paid && withinApproval && requiredByDepartment && applicantCommissionsInstitution &&
    approvalCondition && (match basis with
      | .lawOrRegulation | .stateCouncilDecision => true
      | .other => false)

theorem unpaidServiceExcluded (withinApproval required commission condition : Bool)
    (basis : ApprovalBasis) :
    isApprovalIntermediaryService withinApproval required commission condition false basis =
      false := by rfl

example : isApprovalIntermediaryService true true true true true .stateCouncilDecision =
    true := by decide
example : isApprovalIntermediaryService true true true false true .lawOrRegulation =
    false := by decide
```

</details>

### [延安市非物质文化遗产条例](https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be)

索引公布日 2021-08-13，施行日 2021-10-01。

> 第四条　非物质文化遗产保护工作应当贯彻保护为主、抢救第一、合理利用、传承发展的方针，按照政府主导、社会参与、权责明确、突出重点、属地与分级管理相结合，取其精华、剔除糟粕，注重真实性、整体性和传承性的原则。

[第 4 条 · 保护原则 · 查看 Lean 形式化](延安市非物质文化遗产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则。保护工作兼顾真实性、整体性和传承性 -/
def observesHeritageQualities (authenticity integrity continuity : Bool) : Bool :=
  authenticity && integrity && continuity

theorem authenticityNecessary (integrity continuity : Bool) :
    observesHeritageQualities false integrity continuity = false := by rfl

example : observesHeritageQualities true true true = true := by decide
example : observesHeritageQualities true true false = false := by decide
```

</details>

> 第二十三条　市、县（市、区）文化主管部门根据需要采取下列措施，支持非物质文化遗产代表性传承人开展传承、传播活动：
> 提供必要的传习活动场所；
> 提供必要经费，资助传承人开展授徒、传艺、交流等活动；
> 指导、支持其开展非物质文化遗产记录、整理、建档、研究、出版、展览、展示、展演等活动；
> （四）支持其参加学习、培训等活动；
> （五）支持其参与社会公益性活动；
> （六）支持其开展传承、传播等活动的其他措施。

[第 23 条 · 对代表性传承人的支持 · 查看 Lean 形式化](延安市非物质文化遗产条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对代表性传承人的支持。市、县级文化主管部门按需支持传承传播，建档和学习属于列举措施 -/
inductive CultureAuthority where
  | city | countyLevel | other

inductive HeritageSupport where
  | venue | funding | documentation | training | publicService | otherTransmission | unrelated

def heritageSupportApplies (authority : CultureAuthority) (needed representative : Bool)
    (measure : HeritageSupport) : Bool :=
  needed && representative && (match authority with
    | .city | .countyLevel => true
    | .other => false) && (match measure with
    | .unrelated => false
    | _ => true)

theorem countyMaySupportArchiving :
    heritageSupportApplies .countyLevel true true .documentation = true := by decide

example : heritageSupportApplies .city true true .training = true := by decide
example : heritageSupportApplies .city false true .venue = false := by decide
```

</details>

> 第三十四条　鼓励非物质文化遗产代表性传承人、生产单位、保护单位和其他社会力量，在有效保护的基础上，采取下列方式合理开发利用：
> 开展传统技艺的应用推广和产品设计研发工作，促进非物质文化遗产技术研究和成果转化；
> （二）建立工坊、传习所、新型创业基地等场所，为非物质文化遗产传播提供平台；
> （三）通过融资、合作、入股等市场机制，合理利用非物质文化遗产资源，开发具有地方特色的传统文化产品和服务；
> （四）开展非物质文化遗产原始文献、典籍、资料的整理、翻译、出版，开展以弘扬优秀非物质文化遗产为主题的文化艺术创作；
> （五）开展非物质文化遗产代表性项目对外合作与交流。

[第 34 条 · 合理开发利用 · 查看 Lean 形式化](延安市非物质文化遗产条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合理开发利用。有效保护是鼓励有关主体采用条内列举方式进行合理开发利用的前提 -/
inductive HeritageDevelopment where
  | craftResearch | platform | marketMechanism | publicationOrArt | externalExchange | other

def listedHeritageDevelopment (effectivelyProtected : Bool) (method : HeritageDevelopment) :
    Bool :=
  effectivelyProtected && (match method with
    | .other => false
    | _ => true)

theorem effectiveProtectionRequired (method : HeritageDevelopment) :
    listedHeritageDevelopment false method = false := by rfl

example : listedHeritageDevelopment true .marketMechanism = true := by decide
example : listedHeritageDevelopment false .externalExchange = false := by decide
```

</details>

### [延安市魏长城保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161)

索引公布日 2026-09-30，施行日 2026-12-01。

> 第十一条　在魏长城保护范围内不得进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业；因特殊情况需要进行的，依法报请批准，并必须保证魏长城的安全。

[第 11 条 · 保护范围内非文物保护建设工程的特别程序 · 查看 Lean 形式化](延安市魏长城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内非文物保护建设工程的特别程序。魏长城保护范围内其他建设工程因特殊情况需要进行的，须依法报请批准并保证魏长城安全。 -/
def greatWallConstructionExceptionRule (inside : Bool) (nonPreservationWork : Bool) (specialNeed : Bool) (approved : Bool) (safeguards : Bool) : Bool :=
  inside && nonPreservationWork && specialNeed && approved && safeguards

theorem greatWallConstructionException : greatWallConstructionExceptionRule true true true true true = true := by decide

example : greatWallConstructionExceptionRule true true true true true = true := by decide
example : greatWallConstructionExceptionRule true true true false true = false := by decide
```

</details>

> 第二十四条　本条例自2026年12月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [延安市养犬管理条例](原文/延安市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 决定审批主体](条文补录2201.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [5](延安市养犬管理条例.lean#L11) · [第 6 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 7 条 · 主体权利行使](条文补录901.lean#L12) · [第 8 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 日数余量](条文补录001.lean#L14) · [第 11 条 · 期限余量](数值规则.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L15) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 14 条 · 条件义务](条文补录401.lean#L28) · [第 15 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 16 条 · 分项义务](条文补录301.lean#L14) · [17](延安市养犬管理条例.lean#L37) · [18](延安市养犬管理条例.lean#L61) · [第 19 条 · 前件合读与禁止行为](条文补录16001.lean#L11) · [20](延安市养犬管理条例.lean#L83) · [第 21 条 · 日数余量](条文补录001.lean#L37) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L41) · [第 24 条 · 罚款区间](条文补录001.lean#L50) · [第 25 条 · 罚款区间](条文补录001.lean#L63) · [第 26 条 · 罚款区间](条文补录001.lean#L77) · [第 27 条 · 罚款区间](条文补录001.lean#L90) · [第 28 条 · 罚款区间](条文补录001.lean#L107) · [第 29 条 · 罚款区间](条文补录001.lean#L120) · [30](延安市养犬管理条例.lean#L109) · [第 31 条 · 主体许可行为](条文补录901.lean#L25) · [第 32 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 33 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 34 条 · 何时开始施行](条文补录001.lean#L134) |
| [延安市农村供水用水条例](原文/延安市农村供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L41) · [3](延安市农村供水用水条例.lean#L11) · [第 4 条 · 层级履行核对](条文补录4701.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 规划方案核对](条文补录1401.lean#L13) · [8](延安市农村供水用水条例.lean#L37) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 11 条 · 规定要求核对](条文补录1401.lean#L26) · [第 12 条 · 条件禁止](条文补录401.lean#L54) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L26) · [14](延安市农村供水用水条例.lean#L61) · [第 15 条 · 条件义务](条文补录401.lean#L67) · [第 16 条 · 普遍禁止](条文补录701.lean#L27) · [第 17 条 · 义务](行为规范001.lean#L12) · [第 18 条 · 清单义务适用](条文补录2001.lean#L13) · [第 19 条 · 禁止](行为规范001.lean#L16) · [第 20 条 · 禁止](行为规范001.lean#L20) · [第 21 条 · 组织活动](条文补录1701.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L80) · [第 23 条 · 分项义务](条文补录301.lean#L57) · [第 24 条 · 条件禁止](条文补录401.lean#L93) · [第 25 条 · 禁止](行为规范001.lean#L24) · [第 26 条 · 罚款区间](条文补录001.lean#L147) · [第 27 条 · 罚款区间](条文补录001.lean#L160) · [第 28 条 · 罚款区间](数值规则.lean#L25) · [第 29 条 · 罚款区间](条文补录001.lean#L173) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 责任转致核对](条文补录3301.lean#L26) · [32](延安市农村供水用水条例.lean#L82) · [第 33 条 · 何时开始施行](条文补录001.lean#L186) |
| [延安市农村集体聚餐食品安全管理条例](原文/延安市农村集体聚餐食品安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L79) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 全部条件](条文补录001.lean#L199) · [第 9 条 · 义务](行为规范001.lean#L31) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 11 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L96) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [14](延安市农村集体聚餐食品安全管理条例.lean#L11) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 17 条 · 禁止行为](条文补录001.lean#L217) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 19 条 · 逐项可选行为核对](条文补录7901.lean#L12) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 21 条 · 两项禁止](条文补录601.lean#L14) · [第 22 条 · 责令事项核对](条文补录2601.lean#L12) · [第 23 条 · 责令事项核对](条文补录2601.lean#L26) · [第 24 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 25 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 26 条 · 何时开始施行](条文补录001.lean#L239) |
| [延安市地方立法条例](原文/延安市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 8 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 10 条 · 办理管理主体](条文补录2201.lean#L25) · [第 11 条 · 督促职责核对](条文补录2801.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L38) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 20 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L39) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 条件义务](条文补录401.lean#L106) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 33 条 · 派员职责核对](条文补录2801.lean#L52) · [第 34 条 · 可选办理方式](条文补录3101.lean#L54) · [第 35 条 · 分句条件义务](条文补录601.lean#L27) · [第 36 条 · 阶段义务](条文补录501.lean#L28) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L54) · [38](延安市地方立法条例.lean#L13) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 40 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 41 条 · 并列行为核对](条文补录2301.lean#L12) · [第 42 条 · 过半数](条文补录101.lean#L26) · [第 43 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 44 条 · 可选办理方式](条文补录3101.lean#L68) · [第 45 条 · 办理管理主体](条文补录2201.lean#L38) · [第 46 条 · 及时办理](条文补录1201.lean#L13) · [第 47 条 · 及时办理](条文补录1201.lean#L26) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 49 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 50 条 · 决定审批主体](条文补录2201.lean#L51) · [第 51 条 · 过半数](条文补录101.lean#L41) · [第 52 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 54 条 · 义务](行为规范001.lean#L42) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 56 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 57 条 · 数量下限](条文补录101.lean#L54) · [第 58 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 59 条 · 条件义务](条文补录401.lean#L119) · [第 60 条 · 义务](行为规范001.lean#L46) · [第 61 条 · 阶段义务](条文补录501.lean#L41) · [第 62 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 63 条 · 义务](行为规范001.lean#L50) · [第 64 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 65 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 66 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 67 条 · 制定编制主体](条文补录2201.lean#L64) · [第 68 条 · 本市两类规范的地域范围](条文补录29301.lean#L8) · [第 69 条 · 本市法规与规章的效力位阶](条文补录29301.lean#L23) · [第 70 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 71 条 · 日数余量](条文补录001.lean#L252) · [第 72 条 · 日数余量](条文补录001.lean#L265) · [第 73 条 · 任一情形](条文补录001.lean#L278) · [第 74 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 75 条 · 选项和选项分句分别核对](条文补录10301.lean#L28) · [第 76 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 77 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 78 条 · 义务](行为规范001.lean#L54) · [第 79 条 · 何时开始施行](条文补录14201.lean#L14) |
| [延安市宝塔山保护条例](原文/延安市宝塔山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0) | 28 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 组织活动](条文补录1701.lean#L38) · [第 8 条 · 及时办理](条文补录1201.lean#L65) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 义务](行为规范001.lean#L126) · [第 11 条 · 条件义务](条文补录401.lean#L210) · [第 12 条 · 禁止](行为规范001.lean#L130) · [第 13 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 14 条 · 加强工作](条文补录1701.lean#L51) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L118) · [17](延安市宝塔山保护条例.lean#L11) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 19 条 · 并列两项任务](条文补录1101.lean#L117) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 21 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L134) · [第 23 条 · 并列三项任务](条文补录1101.lean#L130) · [第 24 条 · 办理管理主体](条文补录2201.lean#L77) · [25](延安市宝塔山保护条例.lean#L34) · [第 26 条 · 罚款区间](数值规则.lean#L64) · [第 27 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 28 条 · 何时开始施行](条文补录001.lean#L511) |
| [延安市实施《陕西省延安革命旧址保护条例》办法](原文/延安市实施《陕西省延安革命旧址保护条例》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b) | 46 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 4 条 · 制定编制主体](条文补录2201.lean#L90) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 7 条 · 义务](行为规范001.lean#L141) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 9 条 · 逐年办理](条文补录1201.lean#L78) · [第 10 条 · 义务](行为规范001.lean#L145) · [第 11 条 · 明示途径核对](条文补录2701.lean#L116) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 13 条 · 并列义务](条文补录401.lean#L223) · [第 14 条 · 期限余量](数值规则.lean#L79) · [第 15 条 · 及时办理](条文补录1201.lean#L91) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 17 条 · 可选行为记录](条文补录9901.lean#L12) · [第 18 条 · 条件义务](条文补录401.lean#L236) · [第 19 条 · 并列行为核对](条文补录2301.lean#L54) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 21 条 · 禁止](行为规范001.lean#L149) · [第 22 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 23 条 · 条件许可行为](条文补录901.lean#L51) · [24](延安市实施《陕西省延安革命旧址保护条例》办法.lean#L11) · [第 25 条 · 分项义务](条文补录301.lean#L151) · [26](延安市实施《陕西省延安革命旧址保护条例》办法.lean#L29) · [第 27 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 29 条 · 条件许可行为](条文补录901.lean#L64) · [第 30 条 · 条件义务](条文补录401.lean#L249) · [第 31 条 · 阶段义务](条文补录501.lean#L67) · [第 32 条 · 普遍禁止](条文补录701.lean#L79) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 34 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 35 条 · 鼓励事项](条文补录1501.lean#L40) · [第 36 条 · 直接负责事项](条文补录801.lean#L101) · [第 37 条 · 并列两项任务](条文补录1101.lean#L143) · [第 38 条 · 日数余量](条文补录001.lean#L524) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 43 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 44 条 · 法律法规转致](条文补录1001.lean#L104) · [45](延安市实施《陕西省延安革命旧址保护条例》办法.lean#L53) · [第 46 条 · 何时开始施行](条文补录001.lean#L539) |
| [延安市延河流域水污染防治条例](原文/延安市延河流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [6](延安市延河流域水污染防治条例.lean#L11) · [第 7 条 · 村居委员会职责](条文补录701.lean#L92) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 9 条 · 阶段义务](条文补录501.lean#L80) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 11 条 · 并列义务](条文补录401.lean#L262) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 14 条 · 义务](行为规范001.lean#L156) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 17 条 · 并列三项任务](条文补录1101.lean#L156) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 19 条 · 规划方案核对](条文补录1401.lean#L91) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 21 条 · 及时办理](条文补录1201.lean#L104) · [第 22 条 · 清单义务适用](条文补录2001.lean#L41) · [第 23 条 · 义务](行为规范001.lean#L160) · [第 24 条 · 禁止](行为规范001.lean#L164) · [第 25 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 26 条 · 并列两项任务](条文补录1101.lean#L169) · [第 27 条 · 登记备案要求](条文补录2401.lean#L24) · [第 28 条 · 规定要求核对](条文补录1401.lean#L104) · [第 29 条 · 禁止行为](条文补录001.lean#L552) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 31 条 · 普遍禁止](条文补录701.lean#L105) · [第 32 条 · 义务](行为规范001.lean#L168) · [第 33 条 · 会同办理](条文补录1201.lean#L117) · [第 34 条 · 配合职责核对](条文补录2801.lean#L91) · [第 35 条 · 条件义务](条文补录401.lean#L275) · [第 36 条 · 罚款区间](数值规则.lean#L92) · [第 37 条 · 法律法规转致](条文补录1001.lean#L117) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 39 条 · 条件授权分支核对](条文补录3701.lean#L110) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 41 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 42 条 · 何时开始施行](条文补录14201.lean#L59) |
| [延安市文明行为促进条例](原文/延安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 义务](行为规范001.lean#L175) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L63) · [9](延安市文明行为促进条例.lean#L11) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L114) · [15](延安市文明行为促进条例.lean#L30) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L131) · [17](延安市文明行为促进条例.lean#L48) · [18](延安市文明行为促进条例.lean#L66) · [19](延安市文明行为促进条例.lean#L84) · [第 20 条 · 按项核对政策支持](条文补录9301.lean#L148) · [21](延安市文明行为促进条例.lean#L102) · [第 22 条 · 并列行为核对](条文补录2301.lean#L68) · [23](延安市文明行为促进条例.lean#L122) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [25](延安市文明行为促进条例.lean#L139) · [第 26 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 27 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 28 条 · 条件许可行为](条文补录901.lean#L77) · [第 29 条 · 组织开展职责核对](条文补录2801.lean#L104) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 31 条 · 鼓励事项](条文补录1501.lean#L68) · [第 32 条 · 条件下的两项禁止](条文补录601.lean#L131) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 34 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 35 条 · 职责分工事项](条文补录801.lean#L131) · [第 36 条 · 条件义务](条文补录401.lean#L288) · [第 37 条 · 制定文件](条文补录1601.lean#L181) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 39 条 · 办理程度核对](条文补录2501.lean#L65) · [第 40 条 · 许可条件与方式](条文补录2101.lean#L77) · [第 41 条 · 主体许可行为](条文补录901.lean#L90) · [第 42 条 · 罚款区间](条文补录001.lean#L569) · [第 43 条 · 罚款区间](数值规则.lean#L105) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 45 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 47 条 · 法律法规转致](条文补录1001.lean#L156) · [第 48 条 · 何时开始施行](条文补录14201.lean#L73) |
| [延安市海绵城市建设管理条例](原文/延安市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L170) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 条件权利行使](条文补录901.lean#L103) · [第 7 条 · 分句条件义务](条文补录601.lean#L144) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L182) · [10](延安市海绵城市建设管理条例.lean#L11) · [第 11 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 13 条 · 分句条件义务](条文补录601.lean#L157) · [第 14 条 · 义务](行为规范001.lean#L182) · [15](延安市海绵城市建设管理条例.lean#L29) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 17 条 · 并列行为核对](条文补录2301.lean#L82) · [第 18 条 · 制定文件](条文补录1601.lean#L233) · [19](延安市海绵城市建设管理条例.lean#L45) · [第 20 条 · 并列两项任务](条文补录1101.lean#L182) · [第 21 条 · 并列两项任务](条文补录1101.lean#L195) · [第 22 条 · 鼓励支持职责核对](条文补录2801.lean#L117) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 24 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 26 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 27 条 · 术语与末尾属类同一对象核对](条文补录15001.lean#L11) · [第 28 条 · 何时开始施行](条文补录001.lean#L582) |
| [延安市行政审批中介服务规定](原文/延安市行政审批中介服务规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118) | 18 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [3](延安市行政审批中介服务规定.lean#L11) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 分句条件禁止](条文补录601.lean#L170) · [第 7 条 · 同句分段核对权利与义务](条文补录13001.lean#L30) · [第 8 条 · 社会公开](条文补录1201.lean#L130) · [第 9 条 · 并列三项任务](条文补录1101.lean#L286) · [第 10 条 · 层级履行核对](条文补录4701.lean#L103) · [第 11 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 15 条 · 分项禁止](条文补录301.lean#L202) · [第 16 条 · 任一情形](条文补录001.lean#L628) · [第 17 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 18 条 · 何时开始施行](条文补录001.lean#L651) |
| [延安市非物质文化遗产条例](原文/延安市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [4](延安市非物质文化遗产条例.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 主体许可行为](条文补录901.lean#L116) · [第 8 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 10 条 · 分项义务](条文补录301.lean#L323) · [第 11 条 · 过半数](条文补录101.lean#L85) · [第 12 条 · 数量下限](条文补录101.lean#L100) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 14 条 · 分项义务](条文补录301.lean#L345) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 16 条 · 分项义务](条文补录301.lean#L368) · [第 17 条 · 分项义务](条文补录301.lean#L389) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 19 条 · 分项义务](条文补录301.lean#L410) · [第 20 条 · 制定文件](条文补录1601.lean#L363) · [第 21 条 · 任一情形](条文补录001.lean#L889) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [23](延安市非物质文化遗产条例.lean#L25) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 26 条 · 条件义务](条文补录401.lean#L379) · [第 27 条 · 数量下限](条文补录101.lean#L111) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 29 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 30 条 · 会同办理](条文补录1201.lean#L169) · [第 31 条 · 为字限定与同案行为核对](条文补录8101.lean#L56) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L209) · [34](延安市非物质文化遗产条例.lean#L56) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 36 条 · 主体许可行为](条文补录901.lean#L129) · [第 37 条 · 明示途径核对](条文补录2701.lean#L168) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 41 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 43 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 44 条 · 法律法规转致](条文补录1001.lean#L247) · [第 45 条 · 何时开始施行](条文补录001.lean#L907) |
| [延安市魏长城保护条例](原文/延安市魏长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L429) · [第 3 条 · 配合职责核对](条文补录2801.lean#L156) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 10 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [11](延安市魏长城保护条例.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 14 条 · 条件义务](条文补录401.lean#L392) · [第 15 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 17 条 · 推进职责核对](条文补录2801.lean#L169) · [第 18 条 · 组织开展活动](条文补录1701.lean#L142) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 22 条 · 责任转致核对](条文补录3301.lean#L40) · [第 23 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [24](施行日期.lean#L1) |
| [延安市城市市容市貌管理条例](原文/延安市城市市容市貌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 标准规范核对](条文补录1401.lean#L39) · [第 7 条 · 义务](行为规范001.lean#L61) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L65) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 11 条 · 并列义务](条文补录401.lean#L132) · [第 12 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 13 条 · 协调关系核对](条文补录2701.lean#L38) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 16 条 · 日数余量](条文补录001.lean#L295) · [第 17 条 · 条件义务](条文补录401.lean#L145) · [第 18 条 · 标准规范核对](条文补录1401.lean#L52) · [第 19 条 · 条件义务](条文补录401.lean#L158) · [第 20 条 · 及时办理](条文补录1201.lean#L39) · [第 21 条 · 可选决策程序](条文补录3101.lean#L82) · [第 22 条 · 层级履行核对](条文补录4701.lean#L28) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 25 条 · 义务和禁令分句分别核对](条文补录14802.lean#L12) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 27 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 28 条 · 禁止](行为规范001.lean#L69) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 30 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 31 条 · 并列时效核对](条文补录2301.lean#L26) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 33 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 34 条 · 规划方案核对](条文补录1401.lean#L65) · [第 35 条 · 条件义务](条文补录401.lean#L171) · [第 36 条 · 任一情形](条文补录001.lean#L308) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 38 条 · 条件义务](条文补录401.lean#L184) · [第 39 条 · 分句条件义务](条文补录601.lean#L40) · [第 40 条 · 分句条件义务](条文补录601.lean#L53) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 42 条 · 禁止](行为规范001.lean#L73) · [第 43 条 · 禁止](行为规范001.lean#L77) · [第 44 条 · 前件合读与禁止行为](条文补录15301.lean#L83) · [第 45 条 · 禁止行为](条文补录001.lean#L325) · [第 46 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 48 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 49 条 · 禁令和义务分句分别核对](条文补录10301.lean#L44) · [第 50 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L60) · [第 51 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 52 条 · 及时办理](条文补录1201.lean#L52) · [第 53 条 · 禁止行为](条文补录001.lean#L344) · [第 54 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 56 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 57 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 58 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 59 条 · 组织开展职责核对](条文补录2801.lean#L65) · [第 60 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 61 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 62 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 63 条 · 罚款区间](条文补录001.lean#L367) · [第 64 条 · 限期指令核对](条文补录2601.lean#L40) · [第 65 条 · 罚款区间](条文补录001.lean#L380) · [第 66 条 · 罚款区间](条文补录001.lean#L393) · [第 67 条 · 罚款区间](条文补录001.lean#L406) · [第 68 条 · 罚款区间](条文补录001.lean#L419) · [第 69 条 · 罚款区间](条文补录001.lean#L432) · [第 70 条 · 罚款区间](条文补录001.lean#L445) · [第 71 条 · 罚款区间](条文补录001.lean#L458) · [第 72 条 · 罚款区间](数值规则.lean#L38) · [第 73 条 · 罚款区间](条文补录001.lean#L471) · [第 74 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 75 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 76 条 · 司法机关追究分支](条文补录1001.lean#L26) · [第 77 条 · 法律法规转致](条文补录1001.lean#L39) · [第 78 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 79 条 · 何时开始施行](条文补录14201.lean#L31) |
| [延安市大气污染防治条例](原文/延安市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L115) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 并列两项任务](条文补录1101.lean#L26) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 并列义务](条文补录401.lean#L197) · [第 8 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 9 条 · 义务](行为规范001.lean#L84) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 11 条 · 并列公开核对](条文补录2301.lean#L40) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 13 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 16 条 · 登记备案要求](条文补录2401.lean#L11) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 18 条 · 条件许可行为](条文补录901.lean#L38) · [第 19 条 · 并列三项任务](条文补录1101.lean#L39) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 21 条 · 层级履行核对](条文补录4701.lean#L43) · [第 22 条 · 义务](行为规范001.lean#L88) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 25 条 · 制定文件](条文补录1601.lean#L77) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 28 条 · 义务](行为规范001.lean#L92) · [第 29 条 · 并列两项任务](条文补录1101.lean#L52) · [第 30 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 31 条 · 分句条件义务](条文补录601.lean#L79) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 33 条 · 义务](行为规范001.lean#L96) · [第 34 条 · 义务](行为规范001.lean#L100) · [第 35 条 · 加强工作](条文补录1701.lean#L25) · [第 36 条 · 推进职责核对](条文补录2801.lean#L78) · [第 37 条 · 层级履行核对](条文补录4701.lean#L58) · [第 38 条 · 并列四项任务](条文补录1101.lean#L65) · [第 39 条 · 分句条件义务](条文补录601.lean#L92) · [第 40 条 · 层级履行核对](条文补录4701.lean#L73) · [第 41 条 · 并列三项任务](条文补录1101.lean#L78) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 43 条 · 义务](行为规范001.lean#L104) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 46 条 · 义务](行为规范001.lean#L108) · [第 47 条 · 普遍禁止](条文补录701.lean#L53) · [第 48 条 · 规定要求核对](条文补录1401.lean#L78) · [第 49 条 · 罚款区间](数值规则.lean#L51) · [第 50 条 · 罚款区间](条文补录001.lean#L484) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 52 条 · 法律法规转致](条文补录1001.lean#L65) · [第 53 条 · 何时开始施行](条文补录14201.lean#L45) |
| [延安市安塞腰鼓保护传承发展条例](原文/延安市安塞腰鼓保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 义务](行为规范001.lean#L115) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 清单义务适用](条文补录2001.lean#L27) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L119) · [第 9 条 · 并列三项任务](条文补录1101.lean#L91) · [第 10 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 11 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 12 条 · 分项义务](条文补录301.lean#L131) · [第 13 条 · 并列三项任务](条文补录1101.lean#L104) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 15 条 · 鼓励事项](条文补录1501.lean#L26) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 18 条 · 阶段义务](条文补录501.lean#L54) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 21 条 · 何时开始施行](条文补录001.lean#L498) |
| [延安市苹果产业高质量发展条例](原文/延安市苹果产业高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L186) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 条件义务](条文补录401.lean#L301) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 9 条 · 并列两项任务](条文补录1101.lean#L208) · [第 10 条 · 条件义务](条文补录401.lean#L314) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 12 条 · 并列三项任务](条文补录1101.lean#L221) · [第 13 条 · 指导职责核对](条文补录2801.lean#L130) · [第 14 条 · 并列三项任务](条文补录1101.lean#L234) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 16 条 · 禁止行为](条文补录001.lean#L595) · [第 17 条 · 推进职责核对](条文补录2801.lean#L143) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 19 条 · 条件义务](条文补录401.lean#L327) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 22 条 · 加强工作](条文补录1701.lean#L64) · [第 23 条 · 义务](行为规范001.lean#L189) · [第 24 条 · 加强工作](条文补录1701.lean#L77) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 27 条 · 义务](行为规范001.lean#L193) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 29 条 · 开展活动](条文补录1701.lean#L90) · [第 30 条 · 并列四项任务](条文补录1101.lean#L247) · [第 31 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 32 条 · 并列三项任务](条文补录1101.lean#L260) · [第 33 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 34 条 · 鼓励事项](条文补录1501.lean#L124) · [第 35 条 · 加强工作](条文补录1701.lean#L103) · [第 36 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 39 条 · 并列三项任务](条文补录1101.lean#L273) · [第 40 条 · 同版引条前件](条文补录10201.lean#L12) · [第 41 条 · 罚款区间](数值规则.lean#L118) · [第 42 条 · 同版引款前件](条文补录10201.lean#L30) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 44 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 45 条 · 何时开始施行](条文补录001.lean#L615) |
| [延安市陕北民歌保护传承发展条例](原文/延安市陕北民歌保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L225) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L200) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 9 条 · 按项核对列明范围](条文补录9301.lean#L199) · [第 10 条 · 分项义务](条文补录301.lean#L242) · [第 11 条 · 并列四项任务](条文补录1101.lean#L299) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 13 条 · 义务](行为规范001.lean#L204) · [第 14 条 · 鼓励事项](条文补录1501.lean#L152) · [第 15 条 · 分项义务](条文补录301.lean#L263) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 17 条 · 加强工作](条文补录1701.lean#L116) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 19 条 · 义务](行为规范001.lean#L208) · [第 20 条 · 鼓励事项](条文补录1501.lean#L166) · [第 21 条 · 加强工作](条文补录1701.lean#L129) · [第 22 条 · 鼓励事项](条文补录1501.lean#L180) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 24 条 · 机构职责及分工核对](条文补录8401.lean#L26) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 26 条 · 并列两项任务](条文补录1101.lean#L312) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 29 条 · 并列两项任务](条文补录1101.lean#L325) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 31 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 32 条 · 何时开始施行](条文补录001.lean#L664) |
| [延安市集中供热条例](原文/延安市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L284) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 4 条 · 分项义务](条文补录301.lean#L300) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 7 条 · 分句条件义务](条文补录601.lean#L183) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 9 条 · 标准规范核对](条文补录1401.lean#L130) · [第 10 条 · 阶段义务](条文补录501.lean#L93) · [第 11 条 · 分句条件义务](条文补录601.lean#L196) · [第 12 条 · 分句条件义务](条文补录601.lean#L209) · [第 13 条 · 义务与禁止](条文补录601.lean#L222) · [第 14 条 · 期限余量](数值规则.lean#L131) · [第 15 条 · 条件义务](条文补录401.lean#L340) · [第 16 条 · 全部条件](条文补录001.lean#L677) · [第 17 条 · 义务](行为规范001.lean#L215) · [第 18 条 · 日数余量](条文补录001.lean#L698) · [第 19 条 · 阶段义务](条文补录501.lean#L106) · [第 20 条 · 可选决策程序](条文补录3101.lean#L96) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 22 条 · 条件义务](条文补录401.lean#L353) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 24 条 · 禁止行为](条文补录001.lean#L712) · [第 25 条 · 日数余量](条文补录001.lean#L729) · [第 26 条 · 提前量](条文补录101.lean#L66) · [第 27 条 · 禁止行为](条文补录001.lean#L743) · [第 28 条 · 日数余量](条文补录001.lean#L761) · [第 29 条 · 条件义务](条文补录401.lean#L366) · [第 30 条 · 立即办理](条文补录1201.lean#L143) · [第 31 条 · 及时办理](条文补录1201.lean#L156) · [第 32 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 33 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 34 条 · 义务](行为规范001.lean#L219) · [第 35 条 · 并列两项任务](条文补录1101.lean#L338) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L350) · [第 37 条 · 禁止行为](条文补录001.lean#L775) · [第 38 条 · 工作日数余量](条文补录001.lean#L795) · [第 39 条 · 罚款区间](条文补录001.lean#L808) · [第 40 条 · 罚款区间](条文补录001.lean#L821) · [第 41 条 · 罚款区间](条文补录001.lean#L835) · [第 42 条 · 罚款区间](条文补录001.lean#L848) · [第 43 条 · 罚款区间](条文补录001.lean#L861) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 45 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 46 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 47 条 · 何时开始施行](条文补录001.lean#L876) |
| [延安市物业服务管理条例](原文/延安市物业服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fa7f2d9017faa0425990587) | 待核 | [原文第 42 行](原文/延安市物业服务管理条例.md?plain=1#L42) · [节选 · 适用范围](条文节选.lean#L8) |
