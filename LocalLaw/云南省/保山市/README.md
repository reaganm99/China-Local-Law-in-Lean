# 保山市地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 9 件**　共归档 9 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 314 / 314 个可计条号，其中 306 条涉及具体规则，另有 8 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [保山市乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a)

2021年11月29日公布，2022年1月1日施行。

> 第二条　本市除纳入城市综合管理区域以外的乡村垃圾、污水、废弃物的清扫、收集、处理等乡村清洁管理活动适用本条例。

[第 2 条 · 全文 · 查看 Lean 形式化](保山市乡村清洁条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。本市未纳入城市综合管理区域的乡村垃圾、污水和废弃物清扫、收集、处理等适用。 -/
def ruralCleaningScope2 (inCity ruralArea integratedUrbanManagement waste wastewater otherDiscard collecting sweeping treating : Bool) : Bool := inCity && ruralArea && !integratedUrbanManagement && (waste || wastewater || otherDiscard) && (collecting || sweeping || treating)
theorem ruralCleaningScope2Positive : ruralCleaningScope2 true true false false true false false false true = true := rfl
example : ruralCleaningScope2 true true false false true false false false true = true := rfl
example : ruralCleaningScope2 true true true true false false true true true = false := rfl
```

</details>

> 第十七条　乡村范围内的集贸市场、旅游景点、酒店等公共场所应当定期开展环境卫生保洁消杀工作，落实卫生防疫和灭杀老鼠、蟑螂、苍蝇、蚊子等病媒生物的措施。

[第 17 条 · 行政管理义务 · 查看 Lean 形式化](保山市乡村清洁条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政管理义务。乡村公共场所需定期保洁消杀并落实卫生防疫及病媒生物防制措施。 -/
def ruralPublicHygiene17 (ruralArea publicSite regularCleaning hygienePrevention vectorControl : Bool) : Bool := ruralArea && publicSite && regularCleaning && hygienePrevention && vectorControl
theorem ruralPublicHygiene17Positive : ruralPublicHygiene17 true true true true true = true := rfl
example : ruralPublicHygiene17 true true true true true = true := rfl
example : ruralPublicHygiene17 true true false true true = false := rfl
```

</details>

> 第十八条　任何单位和个人不得侵占、破坏乡村清洁设施，不得阻止、妨碍乡村清洁设施的建设或者运行。

[第 18 条 · 全条 · 查看 Lean 形式化](保山市乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
structure Conduct where
  occupiesFacility : Bool
  damagesFacility : Bool
  stopsConstruction : Bool
  obstructsConstruction : Bool
  stopsOperation : Bool
  obstructsOperation : Bool

/-- 输入对象是本条例适用范围内的乡村清洁设施。 -/
def prohibited (conduct : Conduct) : Bool :=
  conduct.occupiesFacility || conduct.damagesFacility ||
  conduct.stopsConstruction || conduct.obstructsConstruction ||
  conduct.stopsOperation || conduct.obstructsOperation

theorem obstructingConstructionAloneIsProhibited (conduct : Conduct)
    (h : conduct.obstructsConstruction = true) : prohibited conduct = true := by
  simp [prohibited, h]

example : prohibited ⟨false, false, false, true, false, false⟩ = true := by decide
example : prohibited ⟨false, false, false, false, false, true⟩ = true := by decide
example : prohibited ⟨false, false, false, false, false, false⟩ = false := by decide
```

</details>

### [保山市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895)

索引公布日 2025-04-02，施行日 2025-04-02。

> 第二条　市地方性法规的制定、修改和废止，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](保山市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。市地方性法规制定、修改和废止适用本条例。 -/
def covered (city make amend repeal : Bool) : Bool :=
  city && (make || amend || repeal)

theorem coveredHolds : covered true false true false = true := by decide

example : covered true false true false = true := by decide
example : covered false false true false = false := by decide
```

</details>

> 第七条　市人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究地方性法规案的职权。

[第 7 条 · 委员会职权 · 查看 Lean 形式化](保山市人民代表大会及其常务委员会立法条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委员会职权。市人大专门委员会及常委会工作委员会依法审议研究地方性法规案。 -/
def review (special working bill : Bool) : Bool :=
  bill && (special || working)

theorem reviewHolds : review false true true = true := by decide

example : review false true true = true := by decide
example : review true false false = false := by decide
```

</details>

> 第八条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的地方性法规项目，一般不列入常务委员会会议议程。

[第 8 条 · 会议议程 · 查看 Lean 形式化](保山市人民代表大会及其常务委员会立法条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议议程。年度立法计划制约通常的议程安排。 -/
def ordinaryAgenda (listed entered : Bool) : Bool :=
  !entered || listed

theorem ordinaryAgendaHolds : ordinaryAgenda true true = true := by decide

example : ordinaryAgenda true true = true := by decide
example : ordinaryAgenda false true = false := by decide
```

</details>

> 第二十九条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会及其他有关委员会。

[第 29 条 · 会议简报 · 查看 Lean 形式化](保山市人民代表大会及其常务委员会立法条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议简报。记录须全面准确，经整理后发送会议及相关委员会。 -/
def briefing (full accurate arranged meeting legal legalWork other : Bool) : Bool :=
  full && accurate && arranged && meeting && legal && legalWork && other

theorem briefingHolds : briefing true true true true true true true = true := by decide

example : briefing true true true true true true true = true := by decide
example : briefing true true true true true false true = false := by decide
```

</details>

> 第三十八条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。

[第 38 条 · 多次审议 · 查看 Lean 形式化](保山市人民代表大会及其常务委员会立法条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 多次审议。第三次及以后由法制委员会报告，分组会议审议修改稿。 -/
def laterReview (later report groupReview : Bool) : Bool :=
  !later || (report && groupReview)

theorem laterReviewHolds : laterReview true true true = true := by decide

example : laterReview true true true = true := by decide
example : laterReview true true false = false := by decide
```

</details>

> 第四十一条　报请批准的地方性法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由市人民代表大会或者常务委员会审议通过后，重新报请批准。

[第 41 条 · 修改后重报 · 查看 Lean 形式化](保山市人民代表大会及其常务委员会立法条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修改后重报。依意见审议修改并报告，经主任会议决定及市级审议通过后重报。 -/
def resubmit (revised reported chair congress standing : Bool) : Bool :=
  revised && reported && chair && (congress || standing)

theorem resubmitHolds : resubmit true true true false true = true := by decide

example : resubmit true true true false true = true := by decide
example : resubmit true true false true false = false := by decide
```

</details>

> 第四十四条　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。常务委员会对地方性法规的解释同地方性法规具有同等效力。

[第 44 条 · 法规解释 · 查看 Lean 形式化](保山市人民代表大会及其常务委员会立法条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规解释。常委会对本市人大及常委会制定的地方性法规的解释具有同等效力。 -/
def equalEffect (cityLaw standingInterpretation : Bool) : Bool :=
  cityLaw && standingInterpretation

theorem equalEffectHolds : equalEffect true true = true := by decide

example : equalEffect true true = true := by decide
example : equalEffect true false = false := by decide
```

</details>

> 第五十一条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。

[第 51 条 · 区域协同立法 · 查看 Lean 形式化](保山市人民代表大会及其常务委员会立法条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法。按协调发展需要与有关设区市或自治州协作，在本市或有关区域实施。 -/
def regional (need partner cooperation cityArea otherArea : Bool) : Bool :=
  need && partner && cooperation && (cityArea || otherArea)

theorem regionalHolds : regional true true true false true = true := by decide

example : regional true true true false true = true := by decide
example : regional true true true false false = false := by decide
```

</details>

> 第五十五条　本条例自公布之日起施行。

[第 55 条 · 施行时间 · 查看 Lean 形式化](保山市人民代表大会及其常务委员会立法条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行时间。当地档案记载公布日为2025年4月2日。 -/
def effectiveOn (date : Nat) : Bool :=
  decide (20250402 ≤ date)

theorem publicationBoundary : effectiveOn 20250401 = false ∧ effectiveOn 20250402 = true := by decide

example : effectiveOn 20250402 = true := by decide
example : effectiveOn 20250401 = false := by decide
```

</details>

### [保山市和顺古镇保护条例](https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497)

索引公布日 2021-04-09，施行日 2021-07-01。

> 第二条　本条例适用于和顺古镇的规划、建设、保护和管理等活动。

[第 2 条 · 适用范围 · 查看 Lean 形式化](保山市和顺古镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。覆盖和顺古镇规划、建设、保护、管理活动。 -/
def townCoverage (town planning building protecting managing : Bool) : Bool :=
  town && (planning || building || protecting || managing)

theorem townCoverageHolds : townCoverage true false false true false = true := by decide

example : townCoverage true false false true false = true := by decide
example : townCoverage false true false false false = false := by decide
```

</details>

> 第十八条　和顺古镇核心保护区内的招牌、旗幌、门面装修、室外灯具款式和照明光色等应当体现和顺古镇传统特色，与和顺古镇风貌相协调。

[第 18 条 · 古镇风貌 · 查看 Lean 形式化](保山市和顺古镇保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古镇风貌。核心保护区有关招牌、旗幌、门面装修及室外照明等应体现传统特色且与风貌协调。 -/
def appearance (core feature traditional harmonious : Bool) : Bool :=
  !(core && feature) || (traditional && harmonious)

theorem appearanceHolds : appearance true true true true = true := by decide

example : appearance true true true true = true := by decide
example : appearance true true true false = false := by decide
```

</details>

> 第十九条　和顺古镇核心保护区实行机动车辆准入制度，市政工程、观光游览、运送货物或者施工等车辆应当按照规定的路线和时间行驶。执行公务的公安、消防、救护、抢险等特种车辆除外。
> 驶入核心保护区和建设控制区的机动车、非机动车应当在指定区域停放，禁止在主干道、巷道、月台等非停车区域停放。

[第 19 条 · 车辆通行与停车 · 查看 Lean 形式化](保山市和顺古镇保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆通行与停车。核心区有关车辆依准入及规定路线时段行驶，公务特种车辆例外；两区停车限指定区域。 -/
def vehicleConduct (core controlled regulated official admitted route time parking designated : Bool) : Bool :=
  (!(core && regulated && !official) || (admitted && route && time)) && (!((core || controlled) && parking) || designated)

theorem vehicleConductHolds : vehicleConduct true false true false true true true true true = true := by decide

example : vehicleConduct true false true false true true true true true = true := by decide
example : vehicleConduct false true false false true true true true false = false := by decide
```

</details>

### [保山市城市环境卫生管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e)

索引公布日 2019-08-19，施行日 2019-10-01。

> 第二十三条　燃放烟花爆竹应当符合有关规定，产生的纸屑等废弃物由燃放单位或者个人及时清除。

[第 23 条 · 燃放单位或者个人及其产生的废弃物 · 查看 Lean 形式化](保山市城市环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃放单位或者个人及其产生的废弃物。燃放应符合有关规定，产生的纸屑等废弃物由燃放者及时清除。 -/
def fireworksWasteComplies
    (followsRules createsWaste removedPromptlyByOperator : Bool) : Bool :=
  followsRules && (!createsWaste || removedPromptlyByOperator)

theorem fireworksWasteMustBeRemovedPromptly :
    fireworksWasteComplies true true false = false := by
  decide

example : fireworksWasteComplies true true true = true := by decide
example : fireworksWasteComplies false true true = false := by decide
example : fireworksWasteComplies true false false = true := by decide
```

</details>

### [保山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0)

索引公布日 2022-12-08，施行日 2023-01-01。

> 第三条　文明行为促进工作坚持党委领导、政府主导、部门负责、社会共建、全民参与的原则。

[第 3 条 · 工作原则 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。党委领导、政府主导、部门负责、社会共建、全民参与。 -/
def principles (party government departments community participation : Bool) : Bool :=
  party && government && departments && community && participation

theorem principlesHolds : principles true true true true true = true := by decide

example : principles true true true true true = true := by decide
example : principles true true true true false = false := by decide
```

</details>

> 第九条　倡导和遵守下列维护公共秩序的行为：
> （一）言行举止得体，不大声喧哗、争吵谩骂、使用低俗语言；
> （二）等候服务时，依次排队，相互礼让；
> （三）乘坐公共交通工具时，有序先下后上，主动为老、弱、病、残、孕、幼及其他有需要的乘客让座；
> （四）乘坐厢式电梯先出后进，上下楼梯靠右行走；
> （五）开展娱乐、集会、健身、宣传等活动，不影响他人正常学习、工作和生活；
> （六）着装整洁，不在公共场所赤膊、袒露；
> （七）观看展览、电影、演出、竞赛等，遵守场馆管理规定；
> （八）维护管线安全，不私拉乱接电线、网线；
> （九）遇到突发事件，服从现场指挥，配合应急处置，不聚集围观。

[第 9 条 · 公共秩序 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共秩序。核对言行、排队、公交、电梯楼梯、活动、着装、场馆、管线与应急秩序。 -/
def publicOrder (courtesy queue transit elevators activities attire venue wiring emergency : Bool) : Bool :=
  courtesy && queue && transit && elevators && activities && attire && venue && wiring && emergency

theorem publicOrderHolds : publicOrder true true true true true true true true true = true := by decide

example : publicOrder true true true true true true true true true = true := by decide
example : publicOrder true false true true true true true true true = false := by decide
```

</details>

> 第十条　倡导和遵守下列维护公共卫生的行为：
> （一）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性、传染性等呼吸道疾病时佩戴口罩；
> （二）爱护环境，不随地吐痰、便溺，不乱扔烟蒂、果皮、纸屑、包装袋等废弃物，不随意刻画、涂写、喷绘、张贴广告和宣传品；
> （三）文明如厕，保持公共厕所卫生；
> （四）保持车辆车体清洁；
> （五）不在室内公共场所、工作场所或者公共交通工具内及其他非吸烟区域吸烟，在非禁止吸烟场所吸烟时合理避开他人；
> （六）爱护公共卫生设施、设备。

[第 10 条 · 公共卫生 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共卫生。核对环境、公厕、车辆车体、吸烟区域及卫生设施行为。 -/
def cleanliness (environment toilets vehicles smoking facilities : Bool) : Bool :=
  environment && toilets && vehicles && smoking && facilities

theorem cleanlinessHolds : cleanliness true true true true true = true := by decide

example : cleanliness true true true true true = true := by decide
example : cleanliness true true true false true = false := by decide
```

</details>

> 第十一条　倡导和遵守下列保护生态环境的行为：
> （一）节约使用水、电、油、气等资源；
> （二）减少垃圾生成，按照规定分类投放垃圾；
> （三）爱护山、水、林、田、湖、草、沙等生态环境，维护河道、湖泊、水库、塘坝、沟渠干净整洁，积极参加义务植树、养绿护绿等活动；
> （四）按照规定处理废气、废水、废渣等污染物；
> （五）开展户外运动、郊游踏青、野外宿营、野炊等活动,爱护自然环境，自行清理产生的垃圾；
> （六）爱护野生植物及其生长环境；
> （七）爱护野生动物资源及其栖息地生态；
> （八）爱护公共绿地的树木、花草。

[第 11 条 · 生态环境 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境。涵盖节约、垃圾分类、环境维护、污染物、户外垃圾、动植物及公共绿地。 -/
def ecology (saving sorting maintaining disposal outdoor plants animals greenery : Bool) : Bool :=
  saving && sorting && maintaining && disposal && outdoor && plants && animals && greenery

theorem ecologyHolds : ecology true true true true true true true true = true := by decide

example : ecology true true true true true true true true = true := by decide
example : ecology true false true true true true true true = false := by decide
```

</details>

> 第十二条　倡导和遵守下列安全出行行为：
> （一）机动车、非机动车、行人各行其道，遵守交通信号，不闯红灯，不抢黄灯，行人不横穿马路、翻越或者倚坐道路隔离设施；
> （二）驾驶车辆时，不抽烟、接打手持电话和观看电视，不往车窗外抛物，文明使用车灯，不乱鸣喇叭和随意变更车道，礼让行人和特种车辆，通过积水、泥泞、易扬尘等路段减速慢行；
> （三）驾乘汽车系好安全带，驾乘摩托车、电动车佩戴安全头盔；
> （四）按照规定指向标识停放车辆，在指定位置充电；
> （五）不以摆放物品、设置地桩等方式霸占公共停车位；
> （六）爱惜和规范使用互联网租赁车辆，不损毁、污染和乱停乱放。

[第 12 条 · 安全出行 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全出行。涵盖道路秩序、驾驶、乘车防护、停车充电、公共车位和租赁车辆。 -/
def travel (road driving protection parking spaces rental : Bool) : Bool :=
  road && driving && protection && parking && spaces && rental

theorem travelHolds : travel true true true true true true = true := by decide

example : travel true true true true true true = true := by decide
example : travel true true false true true true = false := by decide
```

</details>

> 第十三条　倡导和遵守下列网络使用行为：
> （一）文明办网、用网、上网；
> （二）抵制编造、传播虚假和低俗、庸俗、媚俗等不良信息；
> （三）保守网络用户居住地、身份和通讯等个人信息秘密；
> （四）尊重他人名誉、荣誉、隐私、知识产权等合法权益；
> （五）文明互动，理性表达，拒绝网络暴力，不以发布、传播图文视频信息等方式侮辱、诽谤他人；
> （六）抵制网络谣言，不造谣、信谣、传谣。

[第 13 条 · 网络使用 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络使用。涵盖文明办网用网、抵制不良信息、保守秘密、尊重权益、文明互动与抵制网络谣言。 -/
def online (civil content secrecy rights interaction rumors : Bool) : Bool :=
  civil && content && secrecy && rights && interaction && rumors

theorem onlineHolds : online true true true true true true = true := by decide

example : online true true true true true true = true := by decide
example : online true true false true true true = false := by decide
```

</details>

> 第十五条　倡导和遵守下列维护医疗秩序的行为：
> （一）遵守医疗规范；
> （二）配合医护人员开展诊疗活动；
> （三）恪守医德，尊重患者，规范诊疗，保护患者个人隐私；
> （四）通过合法途径解决医患纠纷。

[第 15 条 · 患者隐私和纠纷解决 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 患者隐私和纠纷解决。保护患者隐私，并依法定途径处理医患纠纷。 -/
def patientRights (privacy lawfulDispute : Bool) : Bool :=
  privacy && lawfulDispute

theorem patientRightsHolds : patientRights true true = true := by decide

example : patientRights true true = true := by decide
example : patientRights false true = false := by decide
```

</details>

> 第十八条　倡导和遵守下列乡风文明行为：
> （一）邻里和谐互助，维护乡风良俗,遵守村规民约，通过合法途径解决矛盾纠纷；
> （二）爱护传统民居，传承和发扬优秀乡土文化；
> （三）崇尚科学，自觉抵制封建迷信；
> （四）节俭办理婚丧祭贺、节庆等事宜，抵制索要高价彩礼、铺张浪费、恶俗闹婚、薄养厚葬等陋习；
> （五）保持村庄、房前屋后、庭院和室内卫生整洁;
> （六）爱护公共活动场地和设施设备，保持村庄道路畅通；
> （七）规范圈养家畜家禽，及时清理处置畜禽粪便、污水；
> （八）按照规定处置农药、兽药、化肥包装物、农用塑料薄膜等农业生产废弃物。

[第 18 条 · 乡风文明 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L141)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡风文明。涵盖邻里村约、民居文化、崇尚科学、节俭、卫生、设施道路、圈养及农业废弃物管理。 -/
def village (neighbors culture science frugal clean facilities livestock waste : Bool) : Bool :=
  neighbors && culture && science && frugal && clean && facilities && livestock && waste

theorem villageHolds : village true true true true true true true true = true := by decide

example : village true true true true true true true true = true := by decide
example : village true true true true true false true true = false := by decide
```

</details>

> 第十九条　倡导和遵守下列社区文明行为：
> （一）遵守市民公约，履行居民公约，依法依规处理矛盾纠纷；
> （二）保持公共走道、楼梯畅通；
> （三）在阳台、屋顶摆放、吊挂物品，应当避免影响公共安全和市容环境；
> （四）装修装饰房屋或者居家开展健身、娱乐等活动，应当采取有效防范措施，避免干扰其他居民正常生活；
> （五）爱护公共消防设施、器材，保持疏散通道、安全出口、消防通道通畅；
> （六）爱护社区公用设施、设备。

[第 19 条 · 社区文明 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区文明。涵盖公约及纠纷处理、走道、安全摆放、不扰民、消防设施通道和公用设施。 -/
def community (covenants passages safePlacement quiet fire facilities : Bool) : Bool :=
  covenants && passages && safePlacement && quiet && fire && facilities

theorem communityHolds : community true true true true true true = true := by decide

example : community true true true true true true = true := by decide
example : community true false true true true true = false := by decide
```

</details>

> 第二十条　倡导和遵守下列用餐行为：
> （一）推行分餐制，使用公筷公勺；
> （二）按需点餐，适量取餐，提倡"光盘行动"；
> （三）文明饮酒，拒绝赌酒、斗酒、酗酒。

[第 20 条 · 用餐行为 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用餐行为。涵盖分餐公筷、适量点餐以及文明饮酒。 -/
def dining (serving portions drinking : Bool) : Bool :=
  serving && portions && drinking

theorem diningHolds : dining true true true = true := by decide

example : dining true true true = true := by decide
example : dining true false true = false := by decide
```

</details>

> 第二十一条　倡导和遵守下列养宠行为：
> （一）饲养宠物，应当采取安全、卫生措施；
> （二）定期为宠物接种疫苗；
> （三）出户遛犬用束犬链（绳）牵领，及时清理宠物粪便；
> （四）善待宠物，不遗弃、虐待宠物和乱扔宠物尸体。

[第 21 条 · 养宠行为 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L197)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养宠行为。核对卫生安全、出户牵犬与清理粪便、善待宠物。 -/
def pets (safe outdoors leash cleanup humane : Bool) : Bool :=
  safe && (!outdoors || (leash && cleanup)) && humane

theorem petsHolds : pets true true true true true = true := by decide

example : pets true true true true true = true := by decide
example : pets true true false true true = false := by decide
```

</details>

> 第二十二条　倡导和遵守下列社会互助行为：
> （一）关爱特殊群体，积极参与扶老、助残、救孤、济困、助学、赈灾、医疗救助等慈善和公益活动；
> （二）参与社会治理、环境保护、应急救助、社区建设等志愿服务活动；
> （三）见义勇为，尊重和关爱见义勇为人员及其亲属；
> （四）无偿献血，自愿捐献造血干细胞或者遗体、人体组织和器官，尊重和保护捐献人的捐献意愿、捐献行为和人格尊严。

[第 22 条 · 社会互助 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L214)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会互助。涵盖慈善公益、志愿服务、见义勇为及尊重捐献意愿、行为和人格尊严。 -/
def mutualAid (charity volunteering courage dignity : Bool) : Bool :=
  charity && volunteering && courage && dignity

theorem mutualAidHolds : mutualAid true true true true = true := by decide

example : mutualAid true true true true = true := by decide
example : mutualAid true true false true = false := by decide
```

</details>

> 第三十条　对违反本条例规定的行为，依照有关法律、法规规定予以处罚。

[第 30 条 · 处罚衔接 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L231)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚衔接。违反规定的行为依有关法律法规处罚。 -/
def penalty (violation applicableLaw : Bool) : Bool :=
  violation && applicableLaw

theorem penaltyHolds : penalty true true = true := by decide

example : penalty true true = true := by decide
example : penalty true false = false := by decide
```

</details>

> 第三十一条　采取威胁、侮辱、殴打等方式打击报复劝阻人、举报人、投诉人，或者妨碍、阻挠执法人员依法执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》有关规定予以处罚。

[第 31 条 · 治安处罚 · 查看 Lean 形式化](保山市文明行为促进条例.lean#L244)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治安处罚。打击报复受保护人员或妨碍依法执行公务，由公安机关依治安管理处罚法处理。 -/
def policeReferral (reprisal protectedPerson obstruct lawfulDuty police applicable : Bool) : Bool :=
  ((reprisal && protectedPerson) || (obstruct && lawfulDuty)) && police && applicable

theorem policeReferralHolds : policeReferral false false true true true true = true := by decide

example : policeReferral false false true true true true = true := by decide
example : policeReferral true false false true true true = false := by decide
```

</details>

### [保山市昌宁田园城市保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429)

索引公布日 2017-10-13，施行日 2017-10-13。

> 第四条　昌宁田园城市保护，坚持科学规划、公众参与、社会监督、损害担责的原则。

[第 4 条 · 保护原则 · 查看 Lean 形式化](保山市昌宁田园城市保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则。科学规划、公众参与、社会监督、损害担责。 -/
def parkPrinciples (planning participation oversight liability : Bool) : Bool :=
  planning && participation && oversight && liability

theorem parkPrinciplesHolds : parkPrinciples true true true true = true := by decide

example : parkPrinciples true true true true = true := by decide
example : parkPrinciples true true false true = false := by decide
```

</details>

> 第二十四条　三级保护区内还禁止下列行为：
> 1.  在城乡道路、田间阡道占道摆摊设点、堆放杂物、晾晒物品；
> （二）在指定地点以外倾倒、堆放生活垃圾、建筑垃圾和其他废弃物；
> （三）在县城建成区运载砂石、渣土和粉尘物等车辆不采取覆盖封闭措施，造成泼洒、扬尘污染环境。

[第 24 条 · 三级保护区禁止行为 · 查看 Lean 形式化](保山市昌宁田园城市保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三级保护区禁止行为。禁止道路占用、非指定地点倾倒堆放、县城建成区运输无覆盖造成泼洒或扬尘污染。 -/
def prohibited (zone roadUse offsiteWaste urbanTransport uncovered pollution : Bool) : Bool :=
  zone && (roadUse || offsiteWaste || (urbanTransport && uncovered && pollution))

theorem prohibitedHolds : prohibited true false false true true true = true := by decide

example : prohibited true false false true true true = true := by decide
example : prohibited true false false true true false = false := by decide
```

</details>

### [保山市集中式饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5)

索引公布日 2023-12-04，施行日 2024-01-01。

> 第二十条　在地下水集中式饮用水水源保护区内，人工回灌补给地下水不得恶化地下水质，农田灌溉的水质应当符合国家农田灌溉水质标准，从事地质钻探、隧道挖掘、地下施工、地下勘探等活动应当采取防护措施，防止破坏和污染地下水集中式饮用水水源。

[第 20 条 · 地下水集中式饮用水水源保护区内的活动 · 查看 Lean 形式化](保山市集中式饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水集中式饮用水水源保护区内的活动。人工回灌不得恶化水质，农田灌溉水质须达标，地质钻探等活动须采取防护措施。 -/
def protectedGroundwaterActivityComplies
    (insideZone recharges worsensQuality irrigates meetsStandard undergroundWork precautions : Bool) : Bool :=
  !insideZone || ((!recharges || !worsensQuality) &&
    (!irrigates || meetsStandard) && (!undergroundWork || precautions))

theorem protectedGroundwaterWorkRequiresPrecautions
    (recharges worsensQuality irrigates meetsStandard : Bool) :
    protectedGroundwaterActivityComplies
      true recharges worsensQuality irrigates meetsStandard true false = false := by
  simp [protectedGroundwaterActivityComplies]

example : protectedGroundwaterActivityComplies true true false true true true true = true := by decide
example : protectedGroundwaterActivityComplies true true true true true true true = false := by decide
example : protectedGroundwaterActivityComplies true false false true false false false = false := by decide
```

</details>

> 第二十六条　市、县（市、区）人民政府应当建立集中式饮用水水源地安全巡查制度，加强安全技术防范设施建设，对集中式饮用水水源地及相关设施进行巡查，发现影响集中式饮用水水源地安全的行为，应当及时采取措施、消除影响并依法处理。

[第 26 条 · 市、县（市、区）人民政府发现影响水源地安全行为后的处置义务 · 查看 Lean 形式化](保山市集中式饮用水水源地保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）人民政府发现影响水源地安全行为后的处置义务。发现后应及时采取措施、消除影响并依法处理。 -/
def waterSourceResponseComplies
    (detected timelyMeasures impactRemoved handledLawfully : Bool) : Bool :=
  !detected || (timelyMeasures && impactRemoved && handledLawfully)

theorem detectedSourceImpactRequiresResolution
    (timelyMeasures handledLawfully : Bool) :
    waterSourceResponseComplies true timelyMeasures false handledLawfully = false := by
  simp [waterSourceResponseComplies]

example : waterSourceResponseComplies true true true true = true := by decide
example : waterSourceResponseComplies true false true true = false := by decide
example : waterSourceResponseComplies false false false false = true := by decide
```

</details>

### [保山市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70)

索引公布日 2025-12-02。

> 第四十七条　本条例自2026年1月1日起施行。

[第 47 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [保山市乡村清洁条例](原文/保山市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](保山市乡村清洁条例.lean#L47) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 5 条 · 分项义务](条文补录301.lean#L14) · [第 6 条 · 分项义务](条文补录301.lean#L36) · [第 7 条 · 直接负责事项](条文补录801.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 11 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 13 条 · 办理程度核对](条文补录2501.lean#L13) · [第 14 条 · 并列两项任务](条文补录1101.lean#L13) · [第 15 条 · 及时办理](条文补录1201.lean#L13) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [17](保山市乡村清洁条例.lean#L57) · [18](保山市乡村清洁条例.lean#L11) · [第 19 条 · 鼓励事项](条文补录1501.lean#L12) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 21 条 · 分项禁止](条文补录301.lean#L62) · [第 22 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 23 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 24 条 · 何时开始施行](条文补录001.lean#L14) |
| [保山市人民代表大会及其常务委员会立法条例](原文/保山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](保山市人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L19) · [7](保山市人民代表大会及其常务委员会立法条例.lean#L24) · [8](保山市人民代表大会及其常务委员会立法条例.lean#L37) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 17 条 · 派员职责核对](条文补录2801.lean#L13) · [第 18 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L13) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 24 条 · 报告报送要求](条文补录2401.lean#L11) · [第 25 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 可选行为记录](条文补录9901.lean#L12) · [第 28 条 · 可选办理方式](条文补录3101.lean#L54) · [29](保山市人民代表大会及其常务委员会立法条例.lean#L50) · [第 30 条 · 派员职责核对](条文补录2801.lean#L26) · [第 31 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 条件义务](条文补录401.lean#L15) · [第 34 条 · 过半数](条文补录101.lean#L26) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 36 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 37 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [38](保山市人民代表大会及其常务委员会立法条例.lean#L63) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 40 条 · 期限余量](数值规则.lean#L11) · [41](保山市人民代表大会及其常务委员会立法条例.lean#L76) · [第 42 条 · 日数余量](条文补录001.lean#L27) · [第 43 条 · 日数余量](条文补录001.lean#L41) · [44](保山市人民代表大会及其常务委员会立法条例.lean#L89) · [第 45 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 46 条 · 条件义务](条文补录401.lean#L28) · [第 47 条 · 数量下限](条文补录101.lean#L39) · [第 48 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 49 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 50 条 · 主体许可行为](条文补录901.lean#L25) · [51](保山市人民代表大会及其常务委员会立法条例.lean#L102) · [第 52 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 53 条 · 义务](行为规范001.lean#L23) · [第 54 条 · 义务](行为规范001.lean#L27) · [55](保山市人民代表大会及其常务委员会立法条例.lean#L115) |
| [保山市和顺古镇保护条例](原文/保山市和顺古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](保山市和顺古镇保护条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L61) · [第 6 条 · 分项义务](条文补录301.lean#L100) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 9 条 · 义务](行为规范001.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L69) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L73) · [第 13 条 · 义务](行为规范001.lean#L77) · [第 14 条 · 义务](行为规范001.lean#L81) · [第 15 条 · 制定文件](条文补录1601.lean#L38) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 17 条 · 主体许可行为](条文补录901.lean#L38) · [18](保山市和顺古镇保护条例.lean#L24) · [19](保山市和顺古镇保护条例.lean#L37) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 22 条 · 禁止行为](条文补录001.lean#L54) · [第 23 条 · 禁止行为](条文补录001.lean#L74) · [第 24 条 · 禁止行为](条文补录001.lean#L90) · [第 25 条 · 罚款区间](数值规则.lean#L24) · [第 26 条 · 罚款区间](条文补录001.lean#L106) · [第 27 条 · 罚款区间](条文补录001.lean#L125) · [第 28 条 · 罚款区间](条文补录001.lean#L140) · [第 29 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 30 条 · 法律法规转致](条文补录1001.lean#L52) · [第 31 条 · 义务](行为规范001.lean#L85) · [第 32 条 · 何时开始施行](条文补录001.lean#L156) |
| [保山市城市环境卫生管理条例](原文/保山市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L96) · [第 8 条 · 及时办理](条文补录1201.lean#L39) · [第 9 条 · 加强工作](条文补录1701.lean#L51) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 分项义务](条文补录301.lean#L121) · [第 13 条 · 条件下的两项禁止](条文补录601.lean#L40) · [第 14 条 · 禁止行为](条文补录001.lean#L169) · [第 15 条 · 义务](行为规范001.lean#L100) · [第 16 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 17 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 19 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 22 条 · 及时办理](条文补录1201.lean#L52) · [23](保山市城市环境卫生管理条例.lean#L11) · [第 24 条 · 罚款区间](条文补录001.lean#L188) · [第 25 条 · 罚款区间](条文补录001.lean#L201) · [第 26 条 · 罚款区间](条文补录001.lean#L214) · [第 27 条 · 罚款区间](条文补录001.lean#L231) · [第 28 条 · 罚款区间](条文补录001.lean#L244) · [第 29 条 · 罚款区间](数值规则.lean#L37) · [第 30 条 · 罚款区间](条文补录001.lean#L257) · [第 31 条 · 罚款区间](条文补录001.lean#L271) · [第 32 条 · 罚款区间](条文补录001.lean#L284) · [第 33 条 · 罚款区间](条文补录001.lean#L297) · [第 34 条 · 罚款区间](条文补录001.lean#L310) · [第 35 条 · 罚款区间](条文补录001.lean#L323) · [第 36 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 37 条 · 法律法规转致](条文补录1001.lean#L65) · [第 38 条 · 何时开始施行](条文补录001.lean#L336) |
| [保山市文明行为促进条例](原文/保山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L139) · [3](保山市文明行为促进条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L68) · [第 7 条 · 办理程度核对](条文补录2501.lean#L39) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [9](保山市文明行为促进条例.lean#L24) · [10](保山市文明行为促进条例.lean#L46) · [11](保山市文明行为促进条例.lean#L65) · [12](保山市文明行为促进条例.lean#L86) · [13](保山市文明行为促进条例.lean#L105) · [第 14 条 · 按项核对政策支持](条文补录9301.lean#L12) · [15](保山市文明行为促进条例.lean#L124) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 17 条 · 按项核对政策支持](条文补录9301.lean#L46) · [18](保山市文明行为促进条例.lean#L141) · [19](保山市文明行为促进条例.lean#L162) · [20](保山市文明行为促进条例.lean#L181) · [21](保山市文明行为促进条例.lean#L197) · [22](保山市文明行为促进条例.lean#L214) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 26 条 · 主体许可行为](条文补录901.lean#L51) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 28 条 · 主体权利行使](条文补录901.lean#L64) · [第 29 条 · 义务](行为规范001.lean#L107) · [30](保山市文明行为促进条例.lean#L231) · [31](保山市文明行为促进条例.lean#L244) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 33 条 · 何时开始施行](条文补录001.lean#L349) |
| [保山市昌宁田园城市保护条例](原文/保山市昌宁田园城市保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [4](保山市昌宁田园城市保护条例.lean#L11) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 社会公开](条文补录1201.lean#L65) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L51) · [第 9 条 · 周期办理](条文补录1201.lean#L78) · [第 10 条 · 普遍禁止](条文补录701.lean#L27) · [第 11 条 · 组织活动](条文补录1701.lean#L64) · [第 12 条 · 结合情形核对](条文补录2701.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L114) · [第 14 条 · 可选行为记录](条文补录9901.lean#L31) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 17 条 · 义务](行为规范001.lean#L118) · [第 18 条 · 并列两项任务](条文补录1101.lean#L65) · [第 19 条 · 义务](行为规范001.lean#L122) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 21 条 · 禁止行为](条文补录001.lean#L362) · [第 22 条 · 禁止行为](条文补录001.lean#L384) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [24](保山市昌宁田园城市保护条例.lean#L24) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 26 条 · 罚款区间](条文补录001.lean#L401) · [第 27 条 · 罚款区间](条文补录001.lean#L423) · [第 28 条 · 罚款区间](数值规则.lean#L50) · [第 29 条 · 罚款区间](条文补录001.lean#L440) · [第 30 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 31 条 · 义务](行为规范001.lean#L126) · [第 32 条 · 何时开始施行](条文补录14201.lean#L14) |
| [保山市集中式饮用水水源地保护条例](原文/保山市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L156) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 并列三项任务](条文补录1101.lean#L78) · [第 7 条 · 义务](行为规范001.lean#L133) · [第 8 条 · 社会公开](条文补录1201.lean#L91) · [第 9 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 12 条 · 会同职责核对](条文补录2801.lean#L65) · [第 13 条 · 依规办理核对](条文补录3801.lean#L12) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 16 条 · 普遍禁止](条文补录701.lean#L53) · [第 17 条 · 禁止行为](条文补录001.lean#L453) · [第 18 条 · 禁止行为](条文补录001.lean#L469) · [第 19 条 · 禁止行为](条文补录001.lean#L489) · [20](保山市集中式饮用水水源地保护条例.lean#L11) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 22 条 · 加强工作](条文补录1701.lean#L77) · [第 23 条 · 条件义务](条文补录401.lean#L54) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 组织活动](条文补录1701.lean#L90) · [26](保山市集中式饮用水水源地保护条例.lean#L31) · [第 27 条 · 并列两项任务](条文补录1101.lean#L91) · [第 28 条 · 层级履行核对](条文补录4701.lean#L43) · [第 29 条 · 义务](行为规范001.lean#L137) · [第 30 条 · 责令事项核对](条文补录2601.lean#L12) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 32 条 · 法律法规转致](条文补录1001.lean#L78) · [第 33 条 · 何时开始施行](条文补录001.lean#L505) |
| [保山市养老服务促进条例](原文/保山市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L83) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 指定主体实际经办的核对](条文补录14401.lean#L10) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 9 条 · 分句条件义务](条文补录601.lean#L14) · [第 10 条 · 鼓励事项](条文补录1501.lean#L26) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 12 条 · 明示途径核对](条文补录2701.lean#L25) · [第 13 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 16 条 · 推进职责核对](条文补录2801.lean#L39) · [第 17 条 · 并列两项任务](条文补录1101.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L41) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 20 条 · 义务](行为规范001.lean#L34) · [第 21 条 · 义务](行为规范001.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L42) · [第 23 条 · 义务](行为规范001.lean#L46) · [第 24 条 · 并列行为核对](条文补录2301.lean#L26) · [第 25 条 · 社会公开](条文补录1201.lean#L26) · [第 26 条 · 督促职责核对](条文补录2801.lean#L52) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 29 条 · 政策表述与资格](条文补录1901.lean#L41) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 31 条 · 义务](行为规范001.lean#L50) · [第 32 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 34 条 · 支持事项](条文补录1501.lean#L54) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 36 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 37 条 · 加强工作](条文补录1701.lean#L25) · [第 38 条 · 并列两项任务](条文补录1101.lean#L39) · [第 39 条 · 并列两项任务](条文补录1101.lean#L52) · [第 40 条 · 数量上限](条文补录101.lean#L51) · [第 41 条 · 阶段义务](条文补录501.lean#L41) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 43 条 · 义务](行为规范001.lean#L54) · [第 44 条 · 法律法规转致](条文补录1001.lean#L13) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L39) · [47](施行日期.lean#L1) |
| [保山市龙陵松山战役战场遗址保护条例](原文/保山市龙陵松山战役战场遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L144) · [第 7 条 · 分项义务](条文补录301.lean#L173) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 9 条 · 主体许可行为](条文补录901.lean#L77) · [第 10 条 · 禁止行为](条文补录001.lean#L518) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 14 条 · 罚款区间](条文补录001.lean#L541) · [第 15 条 · 罚款区间](条文补录001.lean#L559) · [第 16 条 · 罚款区间](条文补录001.lean#L574) · [第 17 条 · 罚款区间](数值规则.lean#L63) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 19 条 · 法律法规转致](条文补录1001.lean#L104) · [第 20 条 · 何时开始施行](条文补录001.lean#L587) |
