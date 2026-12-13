# 武威市地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 9 件**　共归档 9 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 393 / 393 个可计条号，其中 384 条涉及具体规则，另有 9 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [武威市人民代表大会及其常务委员会立法程序规则](https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295)

按索引 2024-06-11 公布版本，2024-06-11 施行。

> 第四十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改、废止的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式向常务委员会法制工作机构提出，由法制工作机构负责收集、整理。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](武威市人民代表大会及其常务委员会立法程序规则.lean#L13)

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

### [武威市城市社会生活噪声污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第十二条　在举行中等学校招生考试、高等学校招生统一考试等特殊活动期间，教育部门应当会同公安、生态环境、住房和城乡建设（城市管理）、交通运输、文体广电旅游等部门，对可能产生噪声影响的活动，作出时间和区域的限制性规定，并于三日前向社会公告。

[第 12 条 · 考试等特殊活动期间的社会公告 · 查看 Lean 形式化](武威市城市社会生活噪声污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 考试等特殊活动期间的社会公告。对可能产生噪声影响的活动作出时段与区域限制，并检验向社会公告是否至少提前三日。 -/
def noiseRestrictionNoticeTimely (daysBefore : Nat) : Bool :=
  decide (3 ≤ daysBefore)

theorem announcementUnderThreeDaysIsLate (daysBefore : Nat) (h : daysBefore < 3) :
    noiseRestrictionNoticeTimely daysBefore = false := by
  simp [noiseRestrictionNoticeTimely, Nat.not_le.mpr h]

example : noiseRestrictionNoticeTimely 3 = true := by decide
example : noiseRestrictionNoticeTimely 2 = false := by decide
```

</details>

> 第十七条　车辆所有人或者使用人应当规范安装、合理使用车辆防盗报警装置，避免防盗报警装置长时间鸣响干扰周边居民的正常生活。

[第 17 条 · 防止车辆报警声扰民 · 查看 Lean 形式化](武威市城市社会生活噪声污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防止车辆报警声扰民。长时间鸣响且干扰周边居民正常生活时，不符合本条所选防噪要求。 -/
def vehicleAlarmNoiseRuleMet (installedProperly prolonged disturbsResidents : Bool) : Bool :=
  installedProperly && !(prolonged && disturbsResidents)

theorem properInstallationDoesNotExcuseProlongedDisturbance :
    vehicleAlarmNoiseRuleMet true true true = false := by decide

example : vehicleAlarmNoiseRuleMet true false false = true := by decide
example : vehicleAlarmNoiseRuleMet true true true = false := by decide
```

</details>

> 第二十三条　本条例自2026年8月15日起施行。

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [武威市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400)

索引公布日 2023-08-08，施行日 2023-10-01。

> 第十五条　城市绿化建设应当注重改善城市整体的生态环境，植物造景应当优先选用耐旱寒、耐瘠薄、抗风沙的本地适生植物，广泛栽植市树市花，均衡配置乔木、灌木、地被植物和花卉，保持植物群落的多样性和合理性。
> 坚持以节水为导向，优先使用再生水、雨水等资源；充分运用节水造林种草技术，提高水资源利用率。

[第 15 条 · 第二款再生水、雨水利用 · 查看 Lean 形式化](武威市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款再生水、雨水利用。城市绿化建设坚持节水导向，优先使用再生水、雨水等资源。 -/
def waterConservationDuties (urbanGreeningConstruction : Bool) : Bool × Bool :=
  if urbanGreeningConstruction then (true, true) else (false, false)

theorem urbanGreeningTriggersWaterConservation :
    waterConservationDuties true = (true, true) := rfl

example : (waterConservationDuties true).2 = true := rfl
example : waterConservationDuties false = (false, false) := rfl
```

</details>

> 第十七条　具备绿化条件的室外公共停车场、停车位，应当配植庇荫乔木、绿化隔离带，铺设植草地坪，建成生态停车场、停车位。

[第 17 条 · 室外公共停车场、停车位的绿化条件 · 查看 Lean 形式化](武威市城市绿化条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 室外公共停车场、停车位的绿化条件。具备绿化条件的室外公共停车场、停车位应同时配置庇荫乔木、绿化隔离带和植草地坪。 -/
def parkingGreeningSatisfied
    (outdoorPublicParking greeningFeasible shadeTrees greenBuffer grassPaving : Bool) : Bool :=
  !(outdoorPublicParking && greeningFeasible) || (shadeTrees && greenBuffer && grassPaving)

theorem eligibleParkingWithoutGrassPavingFails :
    parkingGreeningSatisfied true true true true false = false := rfl

example : parkingGreeningSatisfied true true true true true = true := rfl
example : parkingGreeningSatisfied true true false true true = false := rfl
example : parkingGreeningSatisfied true false false false false = true := rfl
```

</details>

> 第三十六条　城市绿化、林草行政主管部门应当加强绿化植物的防疫和有害生物防治，编制有害生物灾害事件应急预案，健全有害生物预警预防控制体系。
> 城市绿化行政主管部门应当在绿化、树木种植、养护、管理、有害生物防治等方面，向社会提供技术支持和咨询服务。
> 城市绿化不得使用带有检疫性有害生物的植物及植物材料等，不得使用剧毒药剂。

[第 36 条 · 第二款普通城市绿化事务的公众服务 · 查看 Lean 形式化](武威市城市绿化条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款普通城市绿化事务的公众服务。城市绿化行政主管部门在绿化、树木种植、养护和管理等事务向社会提供技术支持和咨询服务。 -/
def greeningPublicServiceSatisfied
    (urbanGreeningAuthority ordinaryGreeningMatter technicalSupport consultation : Bool) : Bool :=
  !(urbanGreeningAuthority && ordinaryGreeningMatter) || (technicalSupport && consultation)

theorem technicalSupportAloneInsufficient :
    greeningPublicServiceSatisfied true true true false = false := rfl

example : greeningPublicServiceSatisfied true true true true = true := rfl
example : greeningPublicServiceSatisfied true true false true = false := rfl
```

</details>

### [武威市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第三条　大气污染防治坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，建立政府主导、企业主体、公众参与、全民共治的防治机制。

[第 3 条 · 防治机制 · 查看 Lean 形式化](武威市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防治机制。机制由政府主导，落实企业主体责任，吸收公众参与并实行全民共治。 -/
def art3Requirements (governmentLed enterpriseResponsibility publicParticipation sharedGovernance : Bool) : Bool :=
  governmentLed && enterpriseResponsibility && publicParticipation && sharedGovernance

theorem mechanismNeedsGovernmentLeadership (enterpriseResponsibility publicParticipation sharedGovernance : Bool) :
    art3Requirements false enterpriseResponsibility publicParticipation sharedGovernance = false := by
  simp [art3Requirements]

example : art3Requirements true true true true = true := by decide
example : art3Requirements false true true true = false := by decide
```

</details>

> 第二十九条　下列产生含挥发性有机物废气的活动，应当在密闭空间或者设备中进行，并按照规定安装、使用大气污染防治设施；无法密闭的，应当采取措施减少废气排放：
> （一）煤炭加工与转化、石油化工生产；
> （二）燃油、溶剂的储存、运输和销售；
> （三）涂料、油墨、胶粘剂、农药等以挥发性有机物为原材料的生产；
> （四）涂装、印刷、粘合和工业清洗；
> （五）其他产生含挥发性有机物废气的活动。

[第 29 条 · 挥发性有机物废气控制 · 查看 Lean 形式化](武威市大气污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 挥发性有机物废气控制。对产生所列废气的活动，可密闭时应密闭并按规定安装、使用防治设施，无法密闭时应减少废气排放。 -/
def vocControlsMet (canEnclose enclosed installed used reduced : Bool) : Bool :=
  if canEnclose then enclosed && installed && used else reduced

theorem impossibleEnclosureRequiresEmissionReduction (enclosed installed used : Bool) :
    vocControlsMet false enclosed installed used false = false := by rfl

example : vocControlsMet true true true true false = true := by decide
example : vocControlsMet true true true false true = false := by decide
example : vocControlsMet false false false false true = true := by decide
```

</details>

> 第四十一条　城市道路园林绿化作业应当符合下列要求：
> （一）种植土、弃土不得在道路路面直接堆放。产生的弃土和垃圾及时清运，不能及时清运的，进行覆盖、洒水降尘；
> （二）栽植行道树，所挖树穴在二十四小时内不能栽植的，种植土和树穴采取覆盖、洒水等抑尘措施；
> （三）道路中心隔离带、分车带及路边绿化时，回填土边缘低于道牙三至五厘米；
> （四）绿化带、行道树下的裸露土地进行绿化或者铺装透水材料。

[第 41 条 · 道路园林绿化回填土高度 · 查看 Lean 形式化](武威市大气污染防治条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路园林绿化回填土高度。道路中心隔离带、分车带及路边绿化时，回填土边缘须低于道牙三至五厘米。 -/
def backfillDepthAllowed (centimeters : Int) : Bool :=
  decide (3 ≤ centimeters ∧ centimeters ≤ 5)

theorem backfillIncludesBothEndpoints :
    backfillDepthAllowed 3 = true ∧ backfillDepthAllowed 5 = true := by decide

example : backfillDepthAllowed 4 = true := by decide
example : backfillDepthAllowed 2 = false := by decide
example : backfillDepthAllowed 6 = false := by decide
```

</details>

> 第四十六条　禁止在人口集中或者活动频繁的区域对树木、花草喷洒剧毒、高毒农药。
> 园林绿化部门以及其他行政机关、企业事业单位、物业小区等在防治树木、花草病虫害时应当合理安排施药时间，并在一定范围内进行公示。

[第 46 条 · 防治病虫害的公示程序 · 查看 Lean 形式化](武威市大气污染防治条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防治病虫害的公示程序。开展条文所列树木、花草病虫害防治时，应合理安排施药时间，并在一定范围内公示。 -/
def art46Requirements (reasonablyScheduled publicizedWithinScope : Bool) : Bool :=
  reasonablyScheduled && publicizedWithinScope

theorem disclosureAloneDoesNotSatisfyScheduling (publicizedWithinScope : Bool) :
    art46Requirements false publicizedWithinScope = false := by
  simp [art46Requirements]

example : art46Requirements true true = true := by decide
example : art46Requirements false true = false := by decide
```

</details>

> 第五十一条　科学教育、医疗保健、餐饮住宿、娱乐购物、文化体育、交通运输等公共场所建筑物以及办公楼、居民住宅的室内外装修应当选用符合国家有关规范和标准的建筑和装饰材料，鼓励选用绿色环保材料，预防和控制环境污染。

[第 51 条 · 装修材料标准 · 查看 Lean 形式化](武威市大气污染防治条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 装修材料标准。适用场所的室内外装修应选用符合国家有关规范和标准的建筑及装饰材料。 -/
def art51ObligationMet (coveredRenovation materialsMeetNationalStandards : Bool) : Bool :=
  !coveredRenovation || materialsMeetNationalStandards

theorem coveredRenovationRequiresStandardMaterials :
    art51ObligationMet true false = false := by decide

example : art51ObligationMet true true = true := by decide
example : art51ObligationMet false false = true := by decide
```

</details>

> 第五十六条　城市人民政府应当加强对生产、运输、经营和燃放烟花爆竹的管理，确定并公布限制或者禁止燃放烟花爆竹的时段、区域和种类。
> 禁止生产、销售和燃放不符合质量标准的烟花爆竹。任何单位和个人不得在城市人民政府禁止的时段和区域内燃放烟花爆竹。

[第 56 条 · 政府确定并公布管理范围 · 查看 Lean 形式化](武威市大气污染防治条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府确定并公布管理范围。政府应确定并公布涉及限制或者禁止燃放的时段、区域和种类。 -/
def art56Requirements (periodsPublished areasPublished typesPublished : Bool) : Bool :=
  periodsPublished && areasPublished && typesPublished

theorem publicationNeedsTimePeriods (areasPublished typesPublished : Bool) :
    art56Requirements false areasPublished typesPublished = false := by
  simp [art56Requirements]

example : art56Requirements true true true = true := by decide
example : art56Requirements false true true = false := by decide
```

</details>

### [武威市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第八条　公民应当维护公共秩序，遵守下列行为规范：
> （一）着装得体，举止文明，不大声喧哗，不使用粗言秽语；
> （二）等候服务、乘坐公共交通工具等依次排队，保持“一米线”距离，上下楼梯靠右通行，乘坐电梯先下后上，有序礼让，主动为需要帮助的人提供方便；
> （三）遵守医疗秩序，文明就医，医患相互尊重；
> （四）爱护并合理使用公共设施，不侵占、损毁或者以不恰当方式使用公共设施；
> （五）观看电影、演出、比赛、展览或者参加群众性活动应当遵守秩序，服从管理，保持现场整洁；
> （六）尊重宗教信仰，遵守公序良俗，传承优秀文化传统，爱护文物古迹和风景名胜；
> （七）在公共场所和公共交通工具内控制手机及其他电子设备音量，开展娱乐、健身、商业宣传等活动时，合理使用场地和设施设备，避免影响他人；
> （八）其他维护公共场所秩序的行为。

[第 8 条 · 等候服务和乘坐公共交通的排队规范 · 查看 Lean 形式化](武威市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 等候服务和乘坐公共交通的排队规范。等候服务或乘坐公共交通时应当依次排队并保持一米线距离。 -/
def art8Requirements (queuesInOrder keepsOneMeterDistance : Bool) : Bool :=
  queuesInOrder && keepsOneMeterDistance

theorem spacingAloneDoesNotSatisfyQueueOrder (keepsOneMeterDistance : Bool) :
    art8Requirements false keepsOneMeterDistance = false := by
  simp [art8Requirements]

example : art8Requirements true true = true := by decide
example : art8Requirements false true = false := by decide
```

</details>

> 第九条　公民应当维护公共环境卫生，遵守下列行为规范：
> （一）不随地吐痰、便溺，文明如厕，保持公共厕所环境卫生整洁；
> （二）不乱扔纸屑、烟蒂、口香糖、包装袋、口罩等废弃物；
> （三）不乱张贴、乱涂写、乱刻画，不随意散发广告宣传单；
> （四）按照规定分类投放生活垃圾，不乱倾倒垃圾、污水及其他污秽物；
> （五）不在禁烟场所吸烟，在非禁烟场所吸烟时合理避开他人；
> （六）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有呼吸道传染性疾病时佩戴口罩；
> （七）其他维护公共环境卫生的行为。

[第 9 条 · 生活垃圾分类投放 · 查看 Lean 形式化](武威市文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类投放。生活垃圾投放应当按规定分类。 -/
def art9ObligationMet (disposingDomesticWaste sortedAsRequired : Bool) : Bool :=
  !disposingDomesticWaste || sortedAsRequired

theorem domesticWasteDisposalRequiresSorting :
    art9ObligationMet true false = false := by decide

example : art9ObligationMet true true = true := by decide
example : art9ObligationMet false false = true := by decide
```

</details>

> 第十二条　公民应当维护生态环境文明，遵守下列行为规范：
> （一）不得在饮用水水源和备用饮用水水源保护区从事可能污染水体的活动；
> （二）不侵占公共绿地，不践踏草坪，不攀折花木；
> （三）不得在禁止的区域和规定的时段露天焚烧秸秆荒草、枯枝落叶等产生烟尘污染的物质；
> （四）不得在禁止的时段和区域燃放烟花爆竹；
> （五）其他维护生态环境文明的行为。

[第 12 条 · 公共绿地和花木保护 · 查看 Lean 形式化](武威市文明行为促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共绿地和花木保护。公民不侵占公共绿地、不践踏草坪、不攀折花木。 -/
def greenSpaceRuleMet (occupiesPublicGreen tramplesLawn breaksPlants : Bool) : Bool :=
  !(occupiesPublicGreen || tramplesLawn || breaksPlants)

theorem occupationViolatesGreenSpaceRule (tramplesLawn breaksPlants : Bool) :
    greenSpaceRuleMet true tramplesLawn breaksPlants = false := by
  simp [greenSpaceRuleMet]

example : greenSpaceRuleMet false false false = true := by decide
example : greenSpaceRuleMet false true false = false := by decide
```

</details>

> 第十八条　市、县（区）人民政府及有关部门应当加强下列城市基础设施的规划、建设和管理，为践行文明行为提供保障：
> （一）图书馆、文化馆（站）、博物馆、美术馆、纪念馆、科技馆、体育场（馆）、城市书报刊亭、公共阅报栏（屏）等公共文化设施；
> （二）道路、桥梁、公交站（牌）、交通信号灯和标志标线、交通监控系统等交通管理设施；
> （三）人行横道、过街天桥、地下通道、道路交通护栏、隔离墩、绿化照明、停车泊位、公共充电桩、消防栓、路边座椅等市政设施；
> （四）公共卫生间、生活垃圾分类投放收集清运点、污水处理站等环卫设施和环卫工人临时休息场所；
> （五）盲道、轮椅通道、扶手、缘石坡道、电梯等无障碍设施；
> （六）行政区划、自然地理、居住小区、应急避难场所、街道、楼宇、门牌和文明行为引导提示牌等标识标志设施；
> （七）社会主义核心价值观主题景观、宣传牌、信息发布栏等公益广告设施；
> （八）公园、广场、社区、居民区等场所休闲健身文化娱乐设施；
> （九）其他与文明行为促进工作相关的基础设施。

[第 18 条 · 无障碍设施规划建设和管理 · 查看 Lean 形式化](武威市文明行为促进条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无障碍设施规划建设和管理。市、县（区）人民政府及有关部门应加强无障碍设施的规划、建设和管理。 -/
def art18Requirements (planningStrengthened constructionStrengthened managementStrengthened : Bool) : Bool :=
  planningStrengthened && constructionStrengthened && managementStrengthened

theorem constructionAndManagementStillRequirePlanning (constructionStrengthened managementStrengthened : Bool) :
    art18Requirements false constructionStrengthened managementStrengthened = false := by
  simp [art18Requirements]

example : art18Requirements true true true = true := by decide
example : art18Requirements false true true = false := by decide
```

</details>

> 第二十五条　建立健全道德模范、身边好人、新时代好少年、优秀志愿者等先进典型的推荐评选、表彰奖励、学习宣传、帮扶礼遇等机制，树立鲜明的时代价值取向，激励公民见贤思齐、崇德向善。

[第 25 条 · 先进典型机制 · 查看 Lean 形式化](武威市文明行为促进条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 先进典型机制。建立健全先进典型的推荐评选、表彰奖励、学习宣传与帮扶礼遇四方面机制。 -/
def art25Requirements (recommendationAndSelection recognitionAndRewards learningAndPublicity supportAndCourtesy : Bool) : Bool :=
  recommendationAndSelection && recognitionAndRewards && learningAndPublicity && supportAndCourtesy

theorem honorsAloneDoNotCompleteSelectionMechanism (recognitionAndRewards learningAndPublicity supportAndCourtesy : Bool) :
    art25Requirements false recognitionAndRewards learningAndPublicity supportAndCourtesy = false := by
  simp [art25Requirements]

example : art25Requirements true true true true = true := by decide
example : art25Requirements false true true true = false := by decide
```

</details>

### [武威市献血条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399)

索引公布日 2024-06-11，施行日 2024-07-01。

> 第一条　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，规范和推动献血事业健康发展，弘扬社会主义核心价值观，根据《中华人民共和国献血法》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](武威市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。选取规范并推动献血事业发展的目的，将规范与推动分别作为该项立法目标的要素。 -/
def art1Requirements (regulatesDonation promotesDevelopment : Bool) : Bool :=
  regulatesDonation && promotesDevelopment

theorem developmentAloneDoesNotCoverRegulation (promotesDevelopment : Bool) :
    art1Requirements false promotesDevelopment = false := by
  simp [art1Requirements]

example : art1Requirements true true = true := by decide
example : art1Requirements false true = false := by decide
```

</details>

> 第二条　本市行政区域内的献血、采血、供血、临床用血及其监督管理活动，适用本条例。
> 法律、法规对献血、采血、供血、临床用血及其监督管理活动已有规定的，依照其规定执行。

[第 2 条 · 地域范围与既有规定的衔接 · 查看 Lean 形式化](武威市献血条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域范围与既有规定的衔接。以市域内列举活动且法律、法规未已有规定界定可直接适用本条例所选规则的情形。 -/
def art2Requirements (inCity listedActivity noExistingRule : Bool) : Bool :=
  inCity && listedActivity && noExistingRule

theorem outOfCityActivityOutsideDirectScope (listedActivity noExistingRule : Bool) :
    art2Requirements false listedActivity noExistingRule = false := by
  simp [art2Requirements]

example : art2Requirements true true true = true := by decide
example : art2Requirements false true true = false := by decide
```

</details>

> 第三条　献血工作坚持政府主导、多方协同、社会参与、公民自愿的原则。

[第 3 条 · 工作原则 · 查看 Lean 形式化](武威市献血条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。将政府主导、多方协同、社会参与与公民自愿作为工作原则的并列要素。 -/
def art3Requirements (governmentLed coordinated publicParticipates voluntary : Bool) : Bool :=
  governmentLed && coordinated && publicParticipates && voluntary

theorem participatoryProcessStillNeedsGovernmentLeadership (coordinated publicParticipates voluntary : Bool) :
    art3Requirements false coordinated publicParticipates voluntary = false := by
  simp [art3Requirements]

example : art3Requirements true true true true = true := by decide
example : art3Requirements false true true true = false := by decide
```

</details>

> 第十三条　市中心血站应当严格遵守相关法律、法规和操作规程，依法执业，为献血者提供安全、卫生、便利的条件和良好的献血服务，公开固定献血屋（点）、流动献血车的服务时间、地址和联系方式等信息，方便公民献血。

[第 13 条 · 献血服务信息公开 · 查看 Lean 形式化](武威市献血条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血服务信息公开。固定献血屋（点）和流动献血车均应公开服务时间、地址和联系方式。 -/
def art13Requirements (siteSchedule siteAddress siteContact vehicleSchedule vehicleAddress vehicleContact : Bool) : Bool :=
  siteSchedule && siteAddress && siteContact && vehicleSchedule && vehicleAddress && vehicleContact

theorem missingScheduleLeavesDisclosureIncomplete (siteAddress siteContact vehicleSchedule vehicleAddress vehicleContact : Bool) :
    art13Requirements false siteAddress siteContact vehicleSchedule vehicleAddress vehicleContact = false := by
  simp [art13Requirements]

example : art13Requirements true true true true true true = true := by decide
example : art13Requirements false true true true true true = false := by decide
```

</details>

> 第十五条　全血献血者每次可以选择捐献全血二百毫升、三百毫升或者四百毫升血液，两次间隔时间不少于六个月；单采血小板献血者每次可以捐献一至两个治疗单位，两次间隔时间不少于两周；其他有关献血量和间隔时间按照国家规定执行。
> 严格禁止血站违反前款规定对献血者超量、频繁采集血液。

[第 15 条 · 末分句的转引范围 · 查看 Lean 形式化](武威市献血条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末分句的转引范围。对本条未列明的其他献血量和间隔时间事项转引国家规定。前两分句的具体条件及所引文件内容另核。 -/
inductive DonationQuestion where
  | amount | interval | other
  deriving DecidableEq

def nationalReference (q : DonationQuestion) (expresslyCovered : Bool) : Bool :=
  !expresslyCovered && (decide (q = .amount) || decide (q = .interval))

theorem otherIntervalReferred : nationalReference .interval false = true := rfl
example : nationalReference .amount false = true := rfl
example : nationalReference .amount true = false := rfl
example : nationalReference .other false = false := rfl
```

</details>

> 第十八条　对献血者及其配偶、直系亲属，医疗机构按照有关规定优先安排临床用血。

[第 18 条 · 用血优先安排的人员范围 · 查看 Lean 形式化](武威市献血条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用血优先安排的人员范围。献血者、其配偶和直系亲属属于条文明列的优先安排对象，具体安排按有关规定。 -/
inductive BloodPriorityRelationship where
  | donor | spouse | linealRelative | collateralRelative | other

def listedForBloodPriority : BloodPriorityRelationship → Bool
  | .donor | .spouse | .linealRelative => true
  | .collateralRelative | .other => false

theorem collateralRelativeNotListed : listedForBloodPriority .collateralRelative = false := by decide

example : listedForBloodPriority .donor = true := by decide
example : listedForBloodPriority .linealRelative = true := by decide
example : listedForBloodPriority .other = false := by decide
```

</details>

> 第二十条　荣获无偿献血奉献奖、无偿捐献造血干细胞奖的献血者在本市行政区域内免费游览政府投资主办的景区、免费乘坐城市公交、免交公立医疗机构普通门诊诊察费。

[第 20 条 · 免费乘坐城市公交 · 查看 Lean 形式化](武威市献血条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免费乘坐城市公交。取得条文所列任一奖项的献血者在本市行政区域内免费乘坐城市公交。 -/
def freeCityBus (inCity donationAward stemCellDonationAward : Bool) : Bool :=
  inCity && (donationAward || stemCellDonationAward)

theorem eitherAwardSufficesForLocalBus :
    freeCityBus true true false = true ∧ freeCityBus true false true = true := by decide

example : freeCityBus true false true = true := by decide
example : freeCityBus false true true = false := by decide
example : freeCityBus true false false = false := by decide
```

</details>

### [武威市电动车管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1)

索引公布日 2025-06-04，施行日 2025-09-01。

> 第十七条　使用电动车从事网约配送的经营者应当建立健全并落实安全生产主体责任，依法对本单位电动车驾驶人以及用于本单位业务经营的电动车进行管理，并遵守下列规定：
> （一）建立健全内部安全生产管理与考核制度，明确安全责任人；
> （二）对电动车及电动车驾驶人进行登记，对电动车驾驶人开展交通安全和消防安全法律、法规的培训、考核；
> （三）不得安排患有妨碍安全驾驶疾病、服用国家管制的精神药品或者麻醉药品以及其他存在安全隐患的驾驶人驾驶电动车；
> （四）做好电动车的维护、保养和定期检测等工作；
> （五）为电动自行车、电动摩托车驾驶人配备符合相关质量标准的安全防护用品，并监督、教育其按照使用规则佩戴、使用；
> （六）完善配送考核制度和订单分派机制，优化配送往返路线，合理设定配送时间，必要时进行防疲劳提示，引导电动车驾驶人安全守法文明配送；
> （七）法律、法规关于安全生产主体责任的其他规定。

[第 17 条 · 第二项经营者的车辆及驾驶人登记 · 查看 Lean 形式化](武威市电动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项经营者的车辆及驾驶人登记。使用电动车从事网约配送的经营者须对其业务车辆和驾驶人均进行登记。 -/
def deliveryRegistrationSatisfied (deliveryOperator vehiclesRegistered driversRegistered : Bool) : Bool :=
  !deliveryOperator || (vehiclesRegistered && driversRegistered)

theorem vehicleRegistrationAloneInsufficient :
    deliveryRegistrationSatisfied true true false = false := rfl

example : deliveryRegistrationSatisfied true true true = true := rfl
example : deliveryRegistrationSatisfied true false true = false := rfl
```

</details>

> 第二十二条　公共建筑、公共场所的管理者、经营者和居民住宅小区的物业服务人应当宣传、教育、引导电动车使用人规范停放电动车，加强管理区域内电动车停放、充电的日常巡查巡检，对违法停放、充电行为予以劝阻、制止，对不听劝阻、制止的，应当及时向公安机关、消防救援机构报告。

[第 22 条 · 劝阻、制止无效后的报告程序 · 查看 Lean 形式化](武威市电动车管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劝阻、制止无效后的报告程序。条文所列管理者、经营者和物业服务人，对不听劝阻、制止的违法停放或充电行为，应及时向公安机关、消防救援机构报告。 -/
def parkingChargeReportRequired
    (coveredManagementRole unlawfulParkingOrCharging interventionIgnored : Bool) : Bool :=
  coveredManagementRole && unlawfulParkingOrCharging && interventionIgnored

theorem ignoredInterventionTriggersReport :
    parkingChargeReportRequired true true true = true := rfl

example : parkingChargeReportRequired true true true = true := rfl
example : parkingChargeReportRequired true true false = false := rfl
example : parkingChargeReportRequired true false true = false := rfl
```

</details>

### [武威市防沙治沙条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第二十二条　市、县（区）人民政府林业草原行政主管部门应当加强对林草有害生物的监测预警、调查和防治工作，采取不污染环境及人畜和各种有益生物安全的防治措施，防止重大有害生物发生，保护沙区生物多样性。

[第 22 条 · 市、县（区）林业草原主管部门的防治措施 · 查看 Lean 形式化](武威市防沙治沙条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）林业草原主管部门的防治措施。主管部门采取的措施须同时满足不污染环境、保障人畜安全及保障有益生物安全的要求。各项安全评价由外部提供。 -/
def meetsEnvironmentalRequirement (pollutesEnvironment safeForPeopleAndLivestock safeForBeneficialOrganisms : Bool) : Bool :=
  !pollutesEnvironment && safeForPeopleAndLivestock && safeForBeneficialOrganisms

theorem pollutingMeasureFailsEnvironmentalRequirement (people beneficial : Bool) :
    meetsEnvironmentalRequirement true people beneficial = false := by
  rfl

example : meetsEnvironmentalRequirement false true true = true := rfl
example : meetsEnvironmentalRequirement true true true = false := rfl
example : meetsEnvironmentalRequirement false false true = false := rfl
example : meetsEnvironmentalRequirement false true false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [武威市人民代表大会及其常务委员会立法程序规则](原文/武威市人民代表大会及其常务委员会立法程序规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295) | 87 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 及时办理](条文补录1201.lean#L13) · [第 5 条 · 可选行为记录](条文补录9901.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L42) · [第 7 条 · 阶段义务](条文补录501.lean#L15) · [第 8 条 · 义务](行为规范001.lean#L46) · [第 9 条 · 义务](行为规范001.lean#L50) · [第 10 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 11 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 13 条 · 前件与履行记录](条文补录10701.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L15) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 分项义务](条文补录301.lean#L37) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 19 条 · 阶段义务](条文补录501.lean#L28) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 23 条 · 并列行为核对](条文补录2301.lean#L12) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 25 条 · 派员职责核对](条文补录2801.lean#L26) · [第 26 条 · 所列场合的承办核对](条文补录10601.lean#L12) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 31 条 · 过半数](条文补录101.lean#L13) · [第 32 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 33 条 · 条件许可行为](条文补录901.lean#L12) · [第 34 条 · 条件义务](条文补录401.lean#L41) · [第 35 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 37 条 · 分句条件义务](条文补录601.lean#L14) · [第 38 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 39 条 · 派员职责核对](条文补录2801.lean#L39) · [第 40 条 · 条件义务](条文补录401.lean#L54) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 42 条 · 报告报送要求](条文补录2401.lean#L11) · [第 43 条 · 报告报送要求](条文补录2401.lean#L24) · [44](武威市人民代表大会及其常务委员会立法程序规则.lean#L13) · [第 45 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 46 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 47 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 48 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 50 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 51 条 · 过半数](条文补录101.lean#L26) · [第 52 条 · 可选办理方式](条文补录3101.lean#L68) · [第 53 条 · 过半数](条文补录101.lean#L41) · [第 54 条 · 义务](行为规范001.lean#L54) · [第 55 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 56 条 · 义务中的两个备选分支](条文补录11801.lean#L12) · [第 57 条 · 日数余量](条文补录001.lean#L14) · [第 58 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 59 条 · 义务](行为规范001.lean#L58) · [第 60 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 61 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 62 条 · 制定编制主体](条文补录2201.lean#L12) · [第 63 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 64 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 65 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 66 条 · 日数余量](条文补录001.lean#L30) · [第 67 条 · 提请决定与决定记录](条文补录11601.lean#L13) · [第 68 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 69 条 · 条件许可行为](条文补录901.lean#L25) · [第 70 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 71 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 72 条 · 条件义务](条文补录401.lean#L67) · [第 73 条 · 义务](行为规范001.lean#L62) · [第 74 条 · 条件许可行为](条文补录901.lean#L38) · [第 75 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 76 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 77 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 78 条 · 日数余量](条文补录001.lean#L48) · [第 79 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 80 条 · 条件许可行为](条文补录901.lean#L51) · [第 81 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 82 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 83 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 84 条 · 直接负责事项](条文补录801.lean#L11) · [第 85 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 86 条 · 办理管理主体](条文补录2201.lean#L25) · [第 87 条 · 何时开始施行](条文补录14201.lean#L14) |
| [武威市城市社会生活噪声污染防治条例](原文/武威市城市社会生活噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L69) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L73) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 10 条 · 规定要求核对](条文补录1401.lean#L13) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [12](武威市城市社会生活噪声污染防治条例.lean#L11) · [第 13 条 · 并列行为核对](条文补录2301.lean#L26) · [第 14 条 · 明示途径核对](条文补录2701.lean#L25) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L82) · [17](武威市城市社会生活噪声污染防治条例.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L77) · [第 19 条 · 义务](行为规范001.lean#L81) · [第 20 条 · 并列义务](条文补录401.lean#L80) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 22 条 · 处理依据转引核对](条文补录13701.lean#L11) · [23](施行日期.lean#L1) |
| [武威市城市绿化条例](原文/武威市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L88) · [第 7 条 · 加强工作](条文补录1701.lean#L25) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 鼓励事项](条文补录1501.lean#L12) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 层级履行核对](条文补录4701.lean#L13) · [第 12 条 · 条件义务](条文补录401.lean#L93) · [第 13 条 · 明确事项核对](条文补录3001.lean#L12) · [第 14 条 · 会同办理](条文补录1201.lean#L26) · [15](武威市城市绿化条例.lean#L11) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [17](武威市城市绿化条例.lean#L26) · [第 18 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 19 条 · 工作日数余量](条文补录001.lean#L61) · [第 20 条 · 办理管理主体](条文补录2201.lean#L38) · [第 21 条 · 规定要求核对](条文补录1401.lean#L26) · [第 22 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 23 条 · 分项义务](条文补录301.lean#L59) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 25 条 · 数量上限](条文补录101.lean#L55) · [第 26 条 · 两项禁止](条文补录601.lean#L27) · [第 27 条 · 工作日数余量](条文补录001.lean#L75) · [第 28 条 · 任一情形](条文补录001.lean#L97) · [第 29 条 · 期限余量](数值规则.lean#L11) · [第 30 条 · 分句条件义务](条文补录601.lean#L40) · [第 31 条 · 日数余量](条文补录001.lean#L115) · [第 32 条 · 条件义务](条文补录401.lean#L106) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 34 条 · 义务](行为规范001.lean#L92) · [第 35 条 · 禁止行为](条文补录001.lean#L128) · [36](武威市城市绿化条例.lean#L42) · [第 37 条 · 义务](行为规范001.lean#L96) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 39 条 · 限期指令核对](条文补录2601.lean#L12) · [第 40 条 · 罚款区间](条文补录001.lean#L148) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 43 条 · 罚款区间](条文补录001.lean#L161) · [第 44 条 · 罚款区间](条文补录001.lean#L174) · [第 45 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 46 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 47 条 · 何时开始施行](条文补录001.lean#L187) |
| [武威市大气污染防治条例](原文/武威市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L26) · [3](武威市大气污染防治条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 7 条 · 义务](行为规范001.lean#L103) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 9 条 · 并列三项任务](条文补录1101.lean#L13) · [第 10 条 · 义务](行为规范001.lean#L107) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L111) · [第 13 条 · 并列两项任务](条文补录1101.lean#L26) · [第 14 条 · 分句条件禁止](条文补录601.lean#L66) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 推进职责核对](条文补录2801.lean#L52) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 20 条 · 条件禁止](条文补录401.lean#L119) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 22 条 · 明示途径核对](条文补录2701.lean#L51) · [第 23 条 · 并列两项任务](条文补录1101.lean#L39) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L115) · [第 26 条 · 数量下限](条文补录101.lean#L69) · [第 27 条 · 并列两项任务](条文补录1101.lean#L52) · [第 28 条 · 办理程度核对](条文补录2501.lean#L26) · [29](武威市大气污染防治条例.lean#L26) · [第 30 条 · 数量下限](条文补录101.lean#L83) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 32 条 · 普遍禁止](条文补录701.lean#L27) · [第 33 条 · 条件义务](条文补录401.lean#L132) · [第 34 条 · 加强工作](条文补录1701.lean#L38) · [第 35 条 · 义务](行为规范001.lean#L119) · [第 36 条 · 并列行为核对](条文补录2301.lean#L40) · [第 37 条 · 并列义务](条文补录401.lean#L145) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 39 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [41](武威市大气污染防治条例.lean#L46) · [第 42 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 43 条 · 层级履行核对](条文补录4701.lean#L43) · [第 44 条 · 适用语境与选择办理](条文补录14802.lean#L11) · [第 45 条 · 制定文件](条文补录1601.lean#L51) · [46](武威市大气污染防治条例.lean#L65) · [第 47 条 · 义务](行为规范001.lean#L123) · [第 48 条 · 义务](行为规范001.lean#L127) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 50 条 · 层级履行核对](条文补录4701.lean#L58) · [51](武威市大气污染防治条例.lean#L81) · [第 52 条 · 分项义务](条文补录301.lean#L81) · [第 53 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 54 条 · 普遍禁止](条文补录701.lean#L40) · [第 55 条 · 加强工作](条文补录1701.lean#L51) · [56](武威市大气污染防治条例.lean#L95) · [第 57 条 · 罚款区间](条文补录001.lean#L200) · [第 58 条 · 罚款区间](条文补录001.lean#L213) · [第 59 条 · 罚款区间](条文补录001.lean#L226) · [第 60 条 · 罚款区间](条文补录001.lean#L239) · [第 61 条 · 罚款区间](条文补录001.lean#L252) · [第 62 条 · 罚款区间](数值规则.lean#L29) · [第 63 条 · 法律法规转致](条文补录1001.lean#L65) · [第 64 条 · 何时开始施行](条文补录14201.lean#L28) |
| [武威市文明行为促进条例](原文/武威市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L100) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L77) · [8](武威市文明行为促进条例.lean#L11) · [9](武威市文明行为促进条例.lean#L34) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L28) · [12](武威市文明行为促进条例.lean#L55) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 14 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 15 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L77) · [18](武威市文明行为促进条例.lean#L75) · [第 19 条 · 鼓励事项](条文补录1501.lean#L26) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 21 条 · 并列三项任务](条文补录1101.lean#L65) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [25](武威市文明行为促进条例.lean#L99) · [第 26 条 · 依规办理核对](条文补录3801.lean#L12) · [第 27 条 · 并列两项任务](条文补录1101.lean#L78) · [第 28 条 · 义务](行为规范001.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L16) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 31 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 32 条 · 何时开始施行](条文补录14201.lean#L42) |
| [武威市献血条例](原文/武威市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399) | 23 | [1](武威市献血条例.lean#L11) · [2](武威市献血条例.lean#L26) · [3](武威市献血条例.lean#L42) · [第 4 条 · 可选决策程序](条文补录3101.lean#L96) · [第 5 条 · 加强工作](条文补录1701.lean#L64) · [第 6 条 · 职责分工事项](条文补录801.lean#L56) · [第 7 条 · 分项义务](条文补录301.lean#L117) · [第 8 条 · 并列三项任务](条文补录1101.lean#L91) · [第 9 条 · 鼓励事项](条文补录1501.lean#L40) · [第 10 条 · 并列两项任务](条文补录1101.lean#L104) · [第 11 条 · 义务](行为规范001.lean#L134) · [第 12 条 · 条件义务](条文补录401.lean#L158) · [13](武威市献血条例.lean#L57) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L65) · [15](武威市献血条例.lean#L72) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 17 条 · 义务](行为规范001.lean#L138) · [18](武威市献血条例.lean#L90) · [第 19 条 · 可选办理方式](条文补录3101.lean#L110) · [20](武威市献血条例.lean#L108) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 22 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 23 条 · 何时开始施行](条文补录001.lean#L265) |
| [武威市电动车管理条例](原文/武威市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 并列五项任务](条文补录1101.lean#L117) · [第 5 条 · 义务](行为规范001.lean#L145) · [第 6 条 · 义务](行为规范001.lean#L149) · [第 7 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 9 条 · 制度运行与推行核对](条文补录14801.lean#L26) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 未满周岁](条文补录101.lean#L94) · [第 12 条 · 分项义务](条文补录301.lean#L136) · [第 13 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 14 条 · 鼓励事项](条文补录1501.lean#L54) · [第 15 条 · 普遍禁止](条文补录701.lean#L66) · [第 16 条 · 罚款区间](数值规则.lean#L42) · [17](武威市电动车管理条例.lean#L11) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 19 条 · 鼓励事项](条文补录1501.lean#L68) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 21 条 · 禁止行为](条文补录001.lean#L278) · [22](武威市电动车管理条例.lean#L32) · [第 23 条 · 条件权利行使](条文补录901.lean#L64) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 25 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 26 条 · 何时开始施行](条文补录001.lean#L299) |
| [武威市防沙治沙条例](原文/武威市防沙治沙条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L164) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 逐年办理](条文补录1201.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 7 条 · 并列三项任务](条文补录1101.lean#L208) · [第 8 条 · 明示途径核对](条文补录2701.lean#L103) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L116) · [第 11 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L210) · [第 14 条 · 条件义务](条文补录401.lean#L223) · [第 15 条 · 并列义务](条文补录401.lean#L236) · [第 16 条 · 加强工作](条文补录1701.lean#L77) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 18 条 · 分句条件义务](条文补录601.lean#L105) · [第 19 条 · 并列四项任务](条文补录1101.lean#L221) · [第 20 条 · 层级履行核对](条文补录4701.lean#L73) · [第 21 条 · 加强工作](条文补录1701.lean#L90) · [22](武威市防沙治沙条例.lean#L11) · [第 23 条 · 并列两项任务](条文补录1101.lean#L234) · [第 24 条 · 加强工作](条文补录1701.lean#L103) · [第 25 条 · 层级履行核对](条文补录4701.lean#L88) · [第 26 条 · 层级履行核对](条文补录4701.lean#L103) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 28 条 · 阶段义务](条文补录501.lean#L41) · [第 29 条 · 阶段义务](条文补录501.lean#L54) · [第 30 条 · 条件义务](条文补录401.lean#L249) · [第 31 条 · 层级履行核对](条文补录4701.lean#L118) · [第 32 条 · 层级履行核对](条文补录4701.lean#L133) · [第 33 条 · 层级履行核对](条文补录4701.lean#L148) · [第 34 条 · 数量上限](条文补录101.lean#L111) · [第 35 条 · 条件义务](条文补录401.lean#L262) · [第 36 条 · 任一情形](条文补录001.lean#L312) · [第 37 条 · 办理程度核对](条文补录2501.lean#L117) · [第 38 条 · 责令事项核对](条文补录2601.lean#L40) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 40 条 · 分句条件义务](条文补录601.lean#L118) · [第 41 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 42 条 · 何时开始施行](条文补录14201.lean#L70) |
| [武威市节约用水条例](原文/武威市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 征求职责核对](条文补录2801.lean#L65) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 办理程度核对](条文补录2501.lean#L65) · [第 12 条 · 逐年办理](条文补录1201.lean#L52) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 15 条 · 分句条件禁止](条文补录601.lean#L92) · [第 16 条 · 条件义务](条文补录401.lean#L171) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 20 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 21 条 · 直接负责事项](条文补录801.lean#L86) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 25 条 · 并列义务](条文补录401.lean#L184) · [第 26 条 · 周期办理](条文补录1201.lean#L78) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 29 条 · 义务](行为规范001.lean#L27) · [第 30 条 · 义务](行为规范001.lean#L31) · [第 31 条 · 义务](行为规范001.lean#L35) · [第 32 条 · 并列两项任务](条文补录1101.lean#L130) · [第 33 条 · 并列四项任务](条文补录1101.lean#L143) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 36 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 39 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 40 条 · 并列两项任务](条文补录1101.lean#L156) · [第 41 条 · 并列两项任务](条文补录1101.lean#L169) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 43 条 · 并列三项任务](条文补录1101.lean#L182) · [第 44 条 · 并列两项任务](条文补录1101.lean#L195) · [第 45 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 46 条 · 限期指令核对](条文补录2601.lean#L26) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 48 条 · 法律法规转致](条文补录1001.lean#L130) · [第 49 条 · 何时开始施行](条文补录14201.lean#L56) |
