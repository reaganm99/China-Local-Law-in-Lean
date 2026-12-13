# 宜昌市地方性法规

[返回湖北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 508 / 508 个可计条号，其中 495 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宜昌市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10)

索引公布日 2021-12-13，施行日 2022-03-01。

> 第二十九条　建设单位应当在新建住宅建设项目竣工验收合格之日起三个月内，将符合国家标准和技术规范的供水、排水、供电、供气、通讯等专业经营设施设备移交给专业经营单位管理和养护，专业经营单位应当接收。

[第 29 条 · 新建住宅专业经营设施设备移交 · 查看 Lean 形式化](宜昌市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建住宅专业经营设施设备移交。建设项目竣工验收合格后三个月内，建设单位须向专业经营单位移交符合标准规范的设施设备 -/
def meetsHandoverRequirements (meetsStandards : Bool) (monthsSinceAccepted : Nat) : Prop :=
  meetsStandards = true ∧ monthsSinceAccepted ≤ 3

theorem handover_within_three_months (months : Nat) (h : months ≤ 3) :
    meetsHandoverRequirements true months := by
  exact ⟨rfl, h⟩

example : meetsHandoverRequirements true 3 := by unfold meetsHandoverRequirements; decide
example : ¬ meetsHandoverRequirements true 4 := by unfold meetsHandoverRequirements; decide
example : ¬ meetsHandoverRequirements false 2 := by unfold meetsHandoverRequirements; decide
```

</details>

> 第三十八条　住宅小区供水、供电、供气、通讯等专业经营单位应当向最终用户收取有关费用，不得强制物业服务人代收，不得因物业服务人拒绝代收而停止提供服务。
> 物业服务人接受委托代收前款费用的，不得向业主收取手续费等额外费用。

[第 38 条 · 供水、供电、供气、通讯等费用收取 · 查看 Lean 形式化](宜昌市住宅小区物业管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水、供电、供气、通讯等费用收取。专业经营单位须向最终用户收费，不得强制物业服务人代收或因其拒绝代收停止服务 -/
def operatorMeetsFeeRules (chargesEndUser forcesAgent stopsForRefusal : Bool) : Bool :=
  chargesEndUser && !forcesAgent && !stopsForRefusal

theorem forced_collection_violates_rule (stops : Bool) :
    operatorMeetsFeeRules true true stops = false := by
  simp [operatorMeetsFeeRules]

example : operatorMeetsFeeRules true false false = true := by decide
example : operatorMeetsFeeRules true false true = false := by decide
example : operatorMeetsFeeRules false false false = false := by decide
```

</details>

### [宜昌市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e)

2022年10月28日通过，2022年11月25日湖北省人大常委会批准。

> 第十一条  本市依法实行犬只狂犬病强制免疫制度。养犬人应当在犬只出生满九十日起十五日内到农业农村部门确定的动物狂犬病免疫接种点接种狂犬病疫苗，并领取免疫证明。已经取得免疫证明的，养犬人应当在免疫有效期届满前，再次对犬只接种疫苗。
> 农业农村部门应当合理设置动物狂犬病免疫接种点，指导、督促动物狂犬病免疫接种点建立犬只免疫数据库，及时汇总、整理犬只免疫信息。
> 禁止饲养未经狂犬病免疫的犬只。

[第 11 条 · 第一款 · 查看 Lean 形式化](宜昌市养犬管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def renewalTimely (vaccinationTime expiryTime : Nat) : Prop :=
  vaccinationTime < expiryTime

theorem renewal_at_expiry_is_late (expiryTime : Nat) :
    ¬ renewalTimely expiryTime expiryTime := by
  simp [renewalTimely]

example : renewalTimely 99 100 := by unfold renewalTimely; decide
example : ¬ renewalTimely 100 100 := by unfold renewalTimely; decide
example : ¬ renewalTimely 101 100 := by unfold renewalTimely; decide
```

</details>

> 第二十二条　犬只死亡的，养犬人、动物经营机构、动物诊疗机构、犬只收容场所应当按照国家有关动物防疫规定做好病死犬、病害犬的无害化处理，或者委托无害化处理场所收集和处理，不得随意丢弃。

[第 22 条 · 部分建模：犬只死亡前提、四类法定责任主体与禁止随意丢弃 · 查看 Lean 形式化](宜昌市养犬管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部分建模：犬只死亡前提、四类法定责任主体与禁止随意丢弃。犬只死亡后，养犬人、动物经营机构、动物诊疗机构、犬只收容场所属于本条责任主体，对其适用不得随意丢弃的规定。 -/
inductive Actor where
  | dogKeeper
  | animalBusiness
  | animalClinic
  | dogShelter
  | other
  deriving DecidableEq

def isResponsibleActor : Actor → Bool
  | .dogKeeper | .animalBusiness | .animalClinic | .dogShelter => true
  | .other => false

def arbitraryDiscardViolates (dogDied : Bool) (actor : Actor)
    (discardedArbitrarily : Bool) : Bool :=
  dogDied && isResponsibleActor actor && discardedArbitrarily

theorem arbitraryDiscardViolates_iff (dogDied : Bool) (actor : Actor)
    (discardedArbitrarily : Bool) :
    arbitraryDiscardViolates dogDied actor discardedArbitrarily = true ↔
      dogDied = true ∧ isResponsibleActor actor = true ∧ discardedArbitrarily = true := by
  cases dogDied <;> cases actor <;> cases discardedArbitrarily <;> decide

example : arbitraryDiscardViolates true .dogKeeper true = true := rfl
example : arbitraryDiscardViolates true .animalBusiness true = true := rfl
example : arbitraryDiscardViolates true .animalClinic true = true := rfl
example : arbitraryDiscardViolates true .dogShelter true = true := rfl
example : arbitraryDiscardViolates true .other true = false := rfl
example : arbitraryDiscardViolates false .dogKeeper true = false := rfl
example : arbitraryDiscardViolates true .dogKeeper false = false := rfl
```

</details>

### [宜昌市城区建筑物外立面管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5)

索引公布日 2017-04-07，施行日 2017-07-01。

> 第十四条　任何单位和个人不得有下列行为：
> （一）在本市城区主要街道两侧建筑物和重点地区临街建筑物的阳台外、窗外和屋顶吊挂、堆放有碍市容的物品；
> （二）损坏、擅自拆除建筑物外立面统一设置的各类设施或者改变其位置、规格、式样以及颜色；
> [（三）擅自]{.smallcaps}在建筑物外立面开门开窗，改设橱窗；
> （四）擅自在建筑物外立面设置显示屏等发光设施；
> （五）擅自在建筑物外立面涂写、刻画、张贴；
> （六）擅自在建筑物外立面搭建建筑物、构筑物；
> （七）其他违反本市城市容貌标准的行为。

[第 14 条 · 第（四）项擅设发光设施 · 查看 Lean 形式化](宜昌市城区建筑物外立面管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（四）项擅设发光设施。禁止擅自在建筑物外立面设置显示屏等发光设施。 -/
def prohibitedFacadeLighting (installsLightEmittingFacility onBuildingFacade unauthorized : Bool) : Bool :=
  installsLightEmittingFacility && onBuildingFacade && unauthorized

theorem prohibitedFacadeLighting_requires_unauthorized (installsLightEmittingFacility onBuildingFacade unauthorized : Bool)
    (h : prohibitedFacadeLighting installsLightEmittingFacility onBuildingFacade unauthorized = true) : unauthorized = true := by
  unfold prohibitedFacadeLighting at h
  exact (Bool.and_eq_true_iff.mp h).2

example : prohibitedFacadeLighting true true true = true := by decide
example : prohibitedFacadeLighting true true false = false := by decide
```

</details>

### [宜昌市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十二条　建设工程、建（构）筑物装修以及拆除工程等施工现场应当采取下列扬尘污染防治措施：
> （一）硬质围挡应当连续设置，城市主干道、景观地区、繁华区域周边的围挡高度不得低于二百五十厘米，其他区域围挡高度不得低于一百八十厘米，在建工程外立面应当使用密目式安全网实现全封闭围护；
> （二）城市建成区内，不得现场露天搅拌混凝土、消化石灰以及拌石灰土等；
> （三）爆破、拆除、开挖、填筑等容易产生粉尘的土石方工程作业，应当采取喷淋、洒水等措施；
> （四）施工工地内以及工地出口至铺装道路间的车行道路，应当采取铺设钢板、混凝土等方式进行硬化处理，并保持路面清洁；
> （五）施工工地的出入口设置车辆冲洗设施，车辆冲洗干净后方可驶出施工工地；
> （六）及时清运建筑垃圾、建筑土方，并投放到指定地点；在场地内堆存的，应当采用密闭式防尘网遮盖；
> （七）绿化建设、路面养护和修筑、下水道疏浚等建设工程，应当及时清理废弃物；
> （八）法律、法规规定的其他措施。

[第 12 条 · 第（一）项硬质围挡最低高度 · 查看 Lean 形式化](宜昌市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）项硬质围挡最低高度。城市主干道、景观地区、繁华区域周边的围挡最低250厘米，其他区域最低180厘米。 -/
def enclosureHeightComplies (priorityArea : Bool) (centimeters : Nat) : Bool :=
  decide ((if priorityArea then 250 else 180) ≤ centimeters)

theorem priorityAreaAccepts250 : enclosureHeightComplies true 250 = true := by decide

example : enclosureHeightComplies true 249 = false := by decide
example : enclosureHeightComplies false 180 = true := by decide
example : enclosureHeightComplies false 179 = false := by decide
```

</details>

### [宜昌市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第七条　鼓励和支持下列文明行为：
> （一）积极参加扶贫帮困、扶老助残、慈善捐助、支教助学、医疗救助、应急救护、文明劝导等新时代文明实践志愿服务活动；
> （二）见义勇为，参加抢险救灾，依法制止违法犯罪行为；
> （三）无偿献血，依法自愿捐献人体细胞、人体组织、人体器官、遗体；
> （四）国家机关、企业事业单位以及其他社会组织利用本单位场所、设施设立爱心服务点，为环卫工人、园林工人和其他户外劳动者提供饮用水、餐食加热、免费停车、休息、如厕等便利服务；
> （五）其他鼓励和支持的文明行为。

[第 7 条 · 第（四）项爱心服务点 · 查看 Lean 形式化](宜昌市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（四）项爱心服务点。鼓励有关单位或组织利用本单位场所、设施设立爱心服务点，为户外劳动者提供便利。 -/
def encouragedWorkerServicePoint (eligibleOrganization usesOwnPremises establishesPoint servesOutdoorWorkers : Bool) : Bool :=
  eligibleOrganization && usesOwnPremises && establishesPoint && servesOutdoorWorkers

theorem encouragedWorkerServicePoint_requires_servesOutdoorWorkers (eligibleOrganization usesOwnPremises establishesPoint servesOutdoorWorkers : Bool)
    (h : encouragedWorkerServicePoint eligibleOrganization usesOwnPremises establishesPoint servesOutdoorWorkers = true) : servesOutdoorWorkers = true := by
  unfold encouragedWorkerServicePoint at h
  exact (Bool.and_eq_true_iff.mp h).2

example : encouragedWorkerServicePoint true true true true = true := by decide
example : encouragedWorkerServicePoint true true true false = false := by decide
```

</details>

> 第十九条　本市持续治理违反法律、法规规定，损害他人合法权益，与文明行为规范不符的顽瘴痼疾和陈规陋习，以及与经济社会发展不相适应的不文明行为。

[第 19 条 · 持续治理中违反法律法规的一类行为 · 查看 Lean 形式化](宜昌市文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 持续治理中违反法律法规的一类行为。市持续治理违反法律法规、损害他人合法权益且与文明行为规范不符的顽瘴痼疾和陈规陋习。 -/
def persistentPracticeTarget (persistentPractice violatesLaw harmsLawfulRights inconsistentWithNorms : Bool) : Bool :=
  persistentPractice && violatesLaw && harmsLawfulRights && inconsistentWithNorms

theorem persistentPracticeTarget_requires_inconsistentWithNorms (persistentPractice violatesLaw harmsLawfulRights inconsistentWithNorms : Bool)
    (h : persistentPracticeTarget persistentPractice violatesLaw harmsLawfulRights inconsistentWithNorms = true) : inconsistentWithNorms = true := by
  unfold persistentPracticeTarget at h
  exact (Bool.and_eq_true_iff.mp h).2

example : persistentPracticeTarget true true true true = true := by decide
example : persistentPracticeTarget true true true false = false := by decide
```

</details>

> 第二十三条　在旅游文明和网络文明方面，重点治理下列不文明行为：
> （一）旅游经营者和从业人员虚假宣传、强迫消费、欺诈游客；
> （二）以刻划、涂污或者其他方式损坏文物古迹、旅游设施；
> （三）在网络上编造和传播虚假信息以及低俗、迷信、淫秽、暴力等信息；
> （四）擅自泄露他人信息和隐私；
> （五）拨打骚扰、诈骗电话，发送骚扰、诈骗信息。

[第 23 条 · 第（一）项虚假宣传 · 查看 Lean 形式化](宜昌市文明行为促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）项虚假宣传。重点治理旅游经营者或从业人员的虚假宣传。 -/
def tourismAdvertisingTarget (tourismOperatorOrWorker falseAdvertising : Bool) : Bool :=
  tourismOperatorOrWorker && falseAdvertising

theorem tourismAdvertisingTarget_requires_falseAdvertising (tourismOperatorOrWorker falseAdvertising : Bool)
    (h : tourismAdvertisingTarget tourismOperatorOrWorker falseAdvertising = true) : falseAdvertising = true := by
  unfold tourismAdvertisingTarget at h
  exact (Bool.and_eq_true_iff.mp h).2

example : tourismAdvertisingTarget true true = true := by decide
example : tourismAdvertisingTarget true false = false := by decide
```

</details>

> 第二十四条　在交通安全秩序方面，重点治理下列不文明行为：
> （一）行人闯红灯、随意横穿道路、翻越交通护栏；
> （二）驾驶机动车随意变道、加塞、占用应急车道，不按照规定使用远光灯和鸣笛，行至人行横道不礼让行人，驾驶机动车时使用手持电话或者影响交通安全的其他电子设备；穿高跟鞋、穿拖鞋、赤足、赤膊等驾驶机动车；
> （三）驾驶机动车使用高音喇叭进行商业宣传，在车身张贴低俗、庸俗、媚俗广告等；
> （四）驾驶摩托车、电动三轮车、电动自行车等不按照规定车道行驶，不按照交通信号通行；
> （五）驾驶或者乘坐机动车时，向车外抛洒物品；
> （六）使用互联网租赁车辆不按照规定停放；
> （七）占用人行道、消防通道、医疗急救通道、无障碍设施等停放车辆。

[第 24 条 · 第（六）项互联网租赁车辆停车 · 查看 Lean 形式化](宜昌市文明行为促进条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（六）项互联网租赁车辆停车。重点治理使用互联网租赁车辆未按规定停放的行为。 -/
def rentalParkingTarget (usesOnlineRentalVehicle parkingContraryToRules : Bool) : Bool :=
  usesOnlineRentalVehicle && parkingContraryToRules

theorem rentalParkingTarget_requires_parkingContraryToRules (usesOnlineRentalVehicle parkingContraryToRules : Bool)
    (h : rentalParkingTarget usesOnlineRentalVehicle parkingContraryToRules = true) : parkingContraryToRules = true := by
  unfold rentalParkingTarget at h
  exact (Bool.and_eq_true_iff.mp h).2

example : rentalParkingTarget true true = true := by decide
example : rentalParkingTarget true false = false := by decide
```

</details>

> 第二十五条　在社区文明方面，重点治理下列不文明行为：
> （一）在楼道等公共区域堆放杂物；
> （二）违反规定装修作业或者室内产生噪声，干扰周围居民正常生活；
> （三）在公共区域内擅自设置地桩、地锁或者其他障碍物，阻碍机动车停放和通行；
> （四）在建筑物内的共用走道、楼梯间、安全出口处等公共区域停放电动车或者为电动车充电；
> （五）车辆未按照设置或者划定的车库、车位有序停放；
> （六）占用、堵塞、封闭消防通道或者疏散通道；
> （七）在建筑物楼顶、外立面、地下车库等公共区域进行违法建设。

[第 25 条 · 第（一）项公共区域堆放杂物 · 查看 Lean 形式化](宜昌市文明行为促进条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）项公共区域堆放杂物。重点治理在楼道等公共区域堆放杂物。 -/
def communityClutterTarget (storesClutter inCommonArea : Bool) : Bool :=
  storesClutter && inCommonArea

theorem communityClutterTarget_requires_inCommonArea (storesClutter inCommonArea : Bool)
    (h : communityClutterTarget storesClutter inCommonArea = true) : inCommonArea = true := by
  unfold communityClutterTarget at h
  exact (Bool.and_eq_true_iff.mp h).2

example : communityClutterTarget true true = true := by decide
example : communityClutterTarget true false = false := by decide
```

</details>

> 第四十三条　有下列情形之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：
> （一）拒不配合行政执法工作，拒不履行行政处罚决定；
> （二）以威胁、侮辱、殴打等方式打击报复行政执法人员或者劝阻人、投诉人、举报人；
> （三）违反本条例规定，情节严重、影响恶劣的其他情形。
> 对于前款规定的情形，有关行政执法部门可以依法告知行为人所在单位或者村（居）民委员会。

[第 43 条 · 第二款告知权限及告知对象 · 查看 Lean 形式化](宜昌市文明行为促进条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款告知权限及告知对象。有关行政执法部门对第一款所列情形可依法告知行为人所在单位或者村（居）民委员会。 -/
inductive NoticeRecipient where
  | employer | villageCommittee | residentsCommittee | other

def mayNotify (listedCase relevantDepartment lawful : Bool) (recipient : NoticeRecipient) : Bool :=
  listedCase && relevantDepartment && lawful &&
    (match recipient with
    | .employer | .villageCommittee | .residentsCommittee => true
    | .other => false)

theorem noNoticeOutsideListedCases (department lawful : Bool) (recipient : NoticeRecipient) :
    mayNotify false department lawful recipient = false := rfl

example : mayNotify true true true .residentsCommittee = true := by decide
example : mayNotify true true true .other = false := by decide
```

</details>

> 第四十九条　本条例自2021年12月31日起施行。

[第 49 条 · 何时开始施行 · 查看 Lean 形式化](宜昌市文明行为促进条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。条文写明自2021年12月31日起施行，日期用八位年月日整数表示。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def startsBy (date : Nat) : Bool :=
  decide (20211231 ≤ date)

theorem article49IncludesStartDate : startsBy 20211231 = true := by decide

example : startsBy 20220101 = true := by decide
example : startsBy 20211230 = false := by decide
```

</details>

### [宜昌市沮漳河流域保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十六条　县级以上人民政府农业农村主管部门应当推行农药、化肥等农业投入品减量化使用和农业废弃物资源化利用，开展测土配方施肥，推广有机肥、高效低毒低残留农药的使用，推广生物防治、物理防治等绿色防控技术；开展废旧农用薄膜、农药包装废弃物等的回收和无害化处理，防治农业面源污染。

[第 26 条 · 农业面源污染防治中的废旧农用薄膜管理 · 查看 Lean 形式化](宜昌市沮漳河流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业面源污染防治中的废旧农用薄膜管理。县级以上人民政府农业农村主管部门开展废旧农用薄膜的回收和无害化处理。 -/
inductive FilmMeasure where
  | collect
  | renderHarmless
deriving DecidableEq

def filmMeasureRequired (countyOrAbove agricultureDepartment : Bool)
    (measure : FilmMeasure) : Bool :=
  countyOrAbove && agricultureDepartment &&
    (measure == .collect || measure == .renderHarmless)

theorem countyFilmDuties (measure : FilmMeasure) :
    filmMeasureRequired true true measure = true := by
  cases measure <;> decide

example : filmMeasureRequired true true .collect = true := by decide
example : filmMeasureRequired true false .renderHarmless = false := by decide
```

</details>

> 第四十一条　人民检察院或者法律规定的社会组织对污染沮漳河流域水环境、破坏沮漳河水生态，损害社会公共利益的行为，依法提起环境公益诉讼。

[第 41 条 · 环境公益诉讼的起诉主体及行为条件 · 查看 Lean 形式化](宜昌市沮漳河流域保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境公益诉讼的起诉主体及行为条件。人民检察院或者法律规定的社会组织，对污染沮漳河流域水环境或者破坏沮漳河水生态并损害社会公共利益的行为，依法提起环境公益诉讼。 -/
def meetsPublicInterestSuitConditions
    (procuratorate legallyDesignatedOrganization waterPollution ecologicalDamage
      publicInterestHarm : Bool) : Bool :=
  (procuratorate || legallyDesignatedOrganization) &&
    (waterPollution || ecologicalDamage) && publicInterestHarm

theorem publicInterestHarmRequired (p s w e : Bool) :
    meetsPublicInterestSuitConditions p s w e false = false := by
  simp [meetsPublicInterestSuitConditions]

example : meetsPublicInterestSuitConditions true false true false true = true := by decide
example : meetsPublicInterestSuitConditions false true false true true = true := by decide
example : meetsPublicInterestSuitConditions false false true true true = false := by decide
```

</details>

### [宜昌市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173)

索引公布日 2018-12-04，施行日 2019-05-01。

> 第二十六条　违反本条例第十一条第一款第二项规定，限制退出期满后上道路行驶的，公安机关交通管理部门可以对驾驶人处五百元罚款；驾驶人拒绝接受罚款处罚的，可以扣留其电动自行车，驾驶人接受处理后，应当立即发还电动自行车。

[第 26 条 · 退出期满后上道路行驶 · 查看 Lean 形式化](宜昌市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退出期满后上道路行驶。违反第十一条第一款第二项的，交管部门可处五百元罚款，拒绝接受罚款处罚时可以扣车 -/
def mayDetain (unlawfulRoadUse refusesFine : Bool) : Bool :=
  unlawfulRoadUse && refusesFine

theorem detention_requires_refusal (roadUse refusal : Bool)
    (h : mayDetain roadUse refusal = true) : refusal = true := by
  cases roadUse <;> cases refusal <;> simp_all [mayDetain]

example : mayDetain true true = true := by decide
example : mayDetain true false = false := by decide
example : mayDetain false true = false := by decide
```

</details>

> 第二十八条　违反本条例第二十三条第二款规定，停放电动自行车占用盲道或者妨碍其他车辆、行人通行或者影响市容环境的，城市管理部门可以处二十元罚款；占用或者堵塞楼道、疏散通道、安全出口、公共走道、消防车通道停放电动自行车的，由应急管理部门依照《中华人民共和国消防法》等有关法律法规规定处理。

[第 28 条 · 违反第二十三条第二款的停放行为 · 查看 Lean 形式化](宜昌市电动自行车管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第二十三条第二款的停放行为。占用盲道、妨碍通行或影响市容环境的，城管部门可以处二十元罚款 -/
def mayFineTwenty (violatesParkingRule blocksTactilePath obstructsTraffic affectsCityscape : Bool) : Bool :=
  violatesParkingRule && (blocksTactilePath || obstructsTraffic || affectsCityscape)

theorem environmental_impact_suffices (blocks obstructs : Bool) :
    mayFineTwenty true blocks obstructs true = true := by
  simp [mayFineTwenty]

example : mayFineTwenty true false true false = true := by decide
example : mayFineTwenty true false false false = false := by decide
example : mayFineTwenty false true false false = false := by decide
```

</details>

### [宜昌市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8)

索引公布日 2019-01-24，施行日 2019-06-01。

> 第三条　非物质文化遗产保护工作应当贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、部门负责、社会协同、公众参与，注重真实性、整体性、传承性。

[第 3 条 · 真实性、整体性、传承性三项保护要求 · 查看 Lean 形式化](宜昌市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 真实性、整体性、传承性三项保护要求。保护工作同时注重真实性、整体性、传承性。 -/
def meetsHeritagePrinciples (authentic integral transmissible : Bool) : Bool :=
  authentic && integral && transmissible

theorem meetsHeritagePrinciples_requires_transmissible (authentic integral transmissible : Bool)
    (h : meetsHeritagePrinciples authentic integral transmissible = true) : transmissible = true := by
  unfold meetsHeritagePrinciples at h
  exact (Bool.and_eq_true_iff.mp h).2

example : meetsHeritagePrinciples true true true = true := by decide
example : meetsHeritagePrinciples true true false = false := by decide
```

</details>

> 第十二条　对存续状态好、有一定消费群体、具有市场潜力和发展优势的传统技艺、传统美术和传统医药药物炮制类非物质文化遗产代表性项目，在保持传统工艺流程整体性和核心技艺真实性的基础上，县级以上人民政府应当采取下列措施实行生产性保护：
> （一）制定生产性保护规划和扶持政策；
> （二）建设生产性保护示范基地；
> （三）挖掘、记录、整理和研究传统工艺；
> （四）开展传统技艺类传承人群研修研习培训；
> （五）鼓励、引导社会力量兴办传统工艺企业；
> （六）支持、指导传承基地、传承人、农户与行业协会、合作社、公司等合作发展相关产业。

[第 12 条 · 传统美术项目生产性保护及第（一）项 · 查看 Lean 形式化](宜昌市非物质文化遗产保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统美术项目生产性保护及第（一）项。存续状态好、有一定消费群体并具有市场潜力和发展优势的传统美术代表性项目，在保持传统工艺整体性和核心技艺真实性的基础上，县级以上人民政府应制定生产性保护规划和扶持政策。 -/
def requiresProductiveProtectionPlan (representativeTraditionalArt healthy hasConsumers marketPotential developmentAdvantage processIntegrity coreAuthenticity : Bool) : Bool :=
  representativeTraditionalArt && healthy && hasConsumers && marketPotential && developmentAdvantage && processIntegrity && coreAuthenticity

theorem requiresProductiveProtectionPlan_requires_coreAuthenticity (representativeTraditionalArt healthy hasConsumers marketPotential developmentAdvantage processIntegrity coreAuthenticity : Bool)
    (h : requiresProductiveProtectionPlan representativeTraditionalArt healthy hasConsumers marketPotential developmentAdvantage processIntegrity coreAuthenticity = true) : coreAuthenticity = true := by
  unfold requiresProductiveProtectionPlan at h
  exact (Bool.and_eq_true_iff.mp h).2

example : requiresProductiveProtectionPlan true true true true true true true = true := by decide
example : requiresProductiveProtectionPlan true true true true true true false = false := by decide
```

</details>

> 第二十四条　鼓励和支持非物质文化遗产代表性项目的代表性传承人和保护单位将符合条件的项目依法申请获得国内外的商标、版权、地理标志和民俗文化、传统知识、遗传资源等知识产权保护。

[第 24 条 · 商标保护申请的鼓励和支持 · 查看 Lean 形式化](宜昌市非物质文化遗产保护条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商标保护申请的鼓励和支持。鼓励和支持代表性传承人及保护单位对符合条件的项目依法申请商标保护。 -/
def encouragedTrademarkApplication (eligibleApplicant eligibleProject lawful : Bool) : Bool :=
  eligibleApplicant && eligibleProject && lawful

theorem encouragedTrademarkApplication_requires_lawful (eligibleApplicant eligibleProject lawful : Bool)
    (h : encouragedTrademarkApplication eligibleApplicant eligibleProject lawful = true) : lawful = true := by
  unfold encouragedTrademarkApplication at h
  exact (Bool.and_eq_true_iff.mp h).2

example : encouragedTrademarkApplication true true true = true := by decide
example : encouragedTrademarkApplication true true false = false := by decide
```

</details>

### [宜昌市黄柏河流域保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十七条　流域内的船舶应当按照规定配备污水、废油、垃圾、粪便等污染物、废弃物收集设施，不得向水体排放、弃置船舶污染物和废弃物。
> 流域内车辆载运货物的，应当采取密闭、覆盖等措施，防止货物脱落、扬撒、滴漏造成污染。载运有毒有害货物的，还应当根据货物危险特性采取相应的安全防护措施，并配备必要的防溢、防漏、防晒等防护用品和应急救援器材。

[第 27 条 · 流域内船舶污染物和废弃物管理 · 查看 Lean 形式化](宜昌市黄柏河流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域内船舶污染物和废弃物管理。船舶须按规定配备收集设施，且不得向水体排放或弃置船舶污染物和废弃物 -/
def vesselMeetsWasteRules (equipped dischargesToWater discardsToWater : Bool) : Bool :=
  equipped && !dischargesToWater && !discardsToWater

theorem equipped_vessel_cannot_discharge (discard : Bool) :
    vesselMeetsWasteRules true true discard = false := by
  simp [vesselMeetsWasteRules]

example : vesselMeetsWasteRules true false false = true := by decide
example : vesselMeetsWasteRules true false true = false := by decide
example : vesselMeetsWasteRules false false false = false := by decide
```

</details>

> 第二十九条　流域内禁止从事下列活动：
> （一）新建引水式水电站；
> （二）使用剧毒、高毒、高残留农药（含除草剂）等对水土有害的农业投入品；
> （三）在经批准的渣场以外的区域堆放、存贮、弃置固体废弃物和其他污染物；
> （四）未经许可或者在禁止采砂区和禁止采砂期从事采砂、采石、取土等；
> （五）向水体丢弃畜禽尸体；
> （六）网箱养殖；
> （七）法律法规禁止在流域内从事的其他活动。

[第 29 条 · 流域内渣场外堆放、存贮或弃置 · 查看 Lean 形式化](宜昌市黄柏河流域保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域内渣场外堆放、存贮或弃置。流域内禁止在经批准的渣场以外堆放、存贮或弃置固体废弃物和其他污染物 -/
def prohibitedWasteHandling (inBasin approvedSite piles stores discards : Bool) : Bool :=
  inBasin && !approvedSite && (piles || stores || discards)

theorem storage_outside_approved_site_prohibited (piles discards : Bool) :
    prohibitedWasteHandling true false piles true discards = true := by
  simp [prohibitedWasteHandling]

example : prohibitedWasteHandling true false false false true = true := by decide
example : prohibitedWasteHandling true true true false false = false := by decide
example : prohibitedWasteHandling false false false true false = false := by decide
```

</details>

### [宜昌市城区滨江风貌管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8)

索引公布日 2025-10-17。

> 第四十五条　本条例自2026年3月1日起施行。

[第 45 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [宜昌市住宅小区物业管理条例](原文/宜昌市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L14) · [第 5 条 · 分项义务](条文补录301.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L23) · [第 7 条 · 条件义务](条文补录401.lean#L67) · [第 8 条 · 义务](行为规范001.lean#L27) · [第 9 条 · 义务与禁止](条文补录601.lean#L27) · [第 10 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 11 条 · 日数余量](条文补录001.lean#L53) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 期限余量](数值规则.lean#L24) · [第 14 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 15 条 · 分句条件义务](条文补录601.lean#L40) · [第 16 条 · 数量下限](条文补录101.lean#L79) · [第 17 条 · 数量上限](条文补录101.lean#L92) · [第 18 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 19 条 · 日数余量](条文补录001.lean#L68) · [第 20 条 · 分项禁止](条文补录301.lean#L62) · [第 21 条 · 任一情形](条文补录001.lean#L84) · [第 22 条 · 过半数](条文补录101.lean#L104) · [第 23 条 · 日数余量](条文补录001.lean#L102) · [第 24 条 · 数量下限](条文补录101.lean#L119) · [第 25 条 · 义务](行为规范001.lean#L31) · [第 26 条 · 逐年办理](条文补录1201.lean#L13) · [第 27 条 · 阶段义务](条文补录501.lean#L28) · [第 28 条 · 日数余量](条文补录001.lean#L117) · [29](宜昌市住宅小区物业管理条例.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L35) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 32 条 · 日数余量](条文补录001.lean#L132) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 34 条 · 条件义务](条文补录401.lean#L80) · [第 35 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 36 条 · 主体许可行为](条文补录901.lean#L51) · [第 37 条 · 县级以上职责](条文补录701.lean#L14) · [38](宜昌市住宅小区物业管理条例.lean#L27) · [第 39 条 · 提前量](条文补录101.lean#L138) · [第 40 条 · 分句条件义务](条文补录601.lean#L66) · [第 41 条 · 条件义务](条文补录401.lean#L93) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 44 条 · 分项禁止](条文补录301.lean#L86) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 46 条 · 阶段义务](条文补录501.lean#L41) · [第 47 条 · 义务](行为规范001.lean#L39) · [第 48 条 · 可选办理方式](条文补录3101.lean#L68) · [第 49 条 · 业主参与及四分之三同意](条文补录201.lean#L42) · [第 50 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 51 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 52 条 · 限期指令核对](条文补录2601.lean#L12) · [第 53 条 · 罚款区间](条文补录001.lean#L147) · [第 54 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 55 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 56 条 · 何时开始施行](条文补录001.lean#L160) |
| [宜昌市养犬管理条例](原文/宜昌市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L46) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 7 条 · 并列四项任务](条文补录1101.lean#L13) · [第 8 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 10 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [11](宜昌市养犬管理条例.lean#L15) · [第 12 条 · 工作措施与目标分列核对](条文补录14803.lean#L12) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 15 条 · 工作日数余量](条文补录001.lean#L173) · [第 16 条 · 义务](行为规范001.lean#L50) · [第 17 条 · 直接禁止行为](条文补录14804.lean#L13) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 19 条 · 分项义务](条文补录301.lean#L109) · [第 20 条 · 分项义务](条文补录301.lean#L127) · [第 21 条 · 日数余量](条文补录001.lean#L188) · [22](宜昌市养犬管理条例.lean#L41) · [第 23 条 · 条件义务](条文补录401.lean#L106) · [第 24 条 · 立即办理](条文补录1201.lean#L26) · [第 25 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 26 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 27 条 · 条件义务](条文补录401.lean#L119) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 29 条 · 明确适用的标准或规范](条文补录25501.lean#L9) · [第 30 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 31 条 · 责任转致核对](条文补录3301.lean#L40) · [第 32 条 · 罚款区间](条文补录001.lean#L202) · [第 33 条 · 罚款区间](条文补录001.lean#L215) · [第 34 条 · 罚款区间](条文补录001.lean#L228) · [第 35 条 · 罚款区间](条文补录001.lean#L241) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 37 条 · 罚款区间](条文补录001.lean#L254) · [第 38 条 · 罚款区间](条文补录001.lean#L267) · [第 39 条 · 罚款区间](条文补录001.lean#L280) · [第 40 条 · 处分对象及认定核对](条文补录14801.lean#L11) · [第 41 条 · 何时开始施行](条文补录001.lean#L295) |
| [宜昌市城区建筑物外立面管理条例](原文/宜昌市城区建筑物外立面管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L57) · [第 7 条 · 并列行为核对](条文补录2301.lean#L40) · [第 8 条 · 条件义务](条文补录401.lean#L132) · [第 9 条 · 条件义务](条文补录401.lean#L145) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 11 条 · 标准规范核对](条文补录1401.lean#L13) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 13 条 · 及时办理](条文补录1201.lean#L39) · [14](宜昌市城区建筑物外立面管理条例.lean#L11) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 16 条 · 罚款区间](数值规则.lean#L37) · [第 17 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 19 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 20 条 · 何时开始施行](条文补录001.lean#L308) |
| [宜昌市扬尘污染防治条例](原文/宜昌市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L151) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 层级职责核对](条文补录4701.lean#L13) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 10 条 · 分项义务](条文补录301.lean#L167) · [第 11 条 · 办理程度核对](条文补录2501.lean#L39) · [12](宜昌市扬尘污染防治条例.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L158) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 15 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [第 17 条 · 分句条件义务](条文补录601.lean#L170) · [第 18 条 · 义务](行为规范001.lean#L150) · [第 19 条 · 义务](行为规范001.lean#L154) · [第 20 条 · 义务](行为规范001.lean#L158) · [第 21 条 · 义务](行为规范001.lean#L162) · [第 22 条 · 登记备案要求](条文补录2401.lean#L63) · [第 23 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 24 条 · 罚款区间](条文补录001.lean#L342) · [第 25 条 · 罚款区间](数值规则.lean#L69) · [第 26 条 · 罚款区间](条文补录001.lean#L359) · [第 27 条 · 罚款区间](条文补录001.lean#L375) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 29 条 · 何时开始施行](条文补录14201.lean#L45) |
| [宜昌市文明行为促进条例](原文/宜昌市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L188) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 分项义务](条文补录301.lean#L205) · [第 5 条 · 义务](行为规范001.lean#L169) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [7](宜昌市文明行为促进条例.lean#L11) · [第 8 条 · 分项义务](条文补录301.lean#L227) · [第 9 条 · 分项义务](条文补录301.lean#L250) · [第 10 条 · 分项义务](条文补录301.lean#L271) · [第 11 条 · 分项义务](条文补录301.lean#L290) · [第 12 条 · 分项义务](条文补录301.lean#L312) · [第 13 条 · 分项义务](条文补录301.lean#L332) · [第 14 条 · 分项义务](条文补录301.lean#L352) · [第 15 条 · 分项义务](条文补录301.lean#L371) · [第 16 条 · 分项义务](条文补录301.lean#L390) · [第 17 条 · 分项义务](条文补录301.lean#L410) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L12) · [19](宜昌市文明行为促进条例.lean#L32) · [第 20 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 21 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 22 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [23](宜昌市文明行为促进条例.lean#L48) · [24](宜昌市文明行为促进条例.lean#L69) · [25](宜昌市文明行为促进条例.lean#L92) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 28 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L173) · [第 31 条 · 义务](行为规范001.lean#L177) · [第 32 条 · 义务](行为规范001.lean#L181) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 34 条 · 义务](行为规范001.lean#L185) · [第 35 条 · 办理程度核对](条文补录2501.lean#L52) · [第 36 条 · 义务](行为规范001.lean#L189) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 38 条 · 并列两项任务](条文补录1101.lean#L39) · [第 39 条 · 义务](行为规范001.lean#L193) · [第 40 条 · 分句条件义务](条文补录601.lean#L183) · [第 41 条 · 义务](行为规范001.lean#L197) · [第 42 条 · 法律法规转致](条文补录1001.lean#L78) · [43](宜昌市文明行为促进条例.lean#L115) · [第 44 条 · 罚款区间](条文补录001.lean#L388) · [第 45 条 · 罚款区间](数值规则.lean#L82) · [第 46 条 · 罚款区间](条文补录001.lean#L403) · [第 47 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L91) · [49](宜昌市文明行为促进条例.lean#L139) |
| [宜昌市沮漳河流域保护条例](原文/宜昌市沮漳河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L204) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 县级以上职责](条文补录701.lean#L40) · [第 7 条 · 义务](行为规范001.lean#L208) · [第 8 条 · 义务](行为规范001.lean#L212) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 10 条 · 条件禁止](条文补录401.lean#L171) · [第 11 条 · 义务](行为规范001.lean#L216) · [第 12 条 · 义务](行为规范001.lean#L220) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L224) · [第 17 条 · 义务](行为规范001.lean#L228) · [第 18 条 · 义务](行为规范001.lean#L232) · [第 19 条 · 义务](行为规范001.lean#L236) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L240) · [第 22 条 · 会同办理](条文补录1201.lean#L52) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L244) · [第 25 条 · 义务](行为规范001.lean#L248) · [26](宜昌市沮漳河流域保护条例.lean#L11) · [第 27 条 · 加强工作](条文补录1701.lean#L25) · [第 28 条 · 义务](行为规范001.lean#L252) · [第 29 条 · 义务](行为规范001.lean#L256) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 31 条 · 义务](行为规范001.lean#L260) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L196) · [第 33 条 · 义务](行为规范001.lean#L264) · [第 34 条 · 加强工作](条文补录1701.lean#L38) · [第 35 条 · 义务](行为规范001.lean#L268) · [第 36 条 · 义务](行为规范001.lean#L272) · [第 37 条 · 义务](行为规范001.lean#L276) · [第 38 条 · 并列两项任务](条文补录1101.lean#L52) · [第 39 条 · 并列两项任务](条文补录1101.lean#L65) · [第 40 条 · 义务](行为规范001.lean#L280) · [41](宜昌市沮漳河流域保护条例.lean#L33) · [第 42 条 · 周期办理](条文补录1201.lean#L65) · [第 43 条 · 义务](行为规范001.lean#L284) · [第 44 条 · 义务](行为规范001.lean#L288) · [第 45 条 · 分句条件义务](条文补录601.lean#L209) · [第 46 条 · 义务](行为规范001.lean#L292) · [第 47 条 · 可选行为及其限定核对](条文补录7601.lean#L76) · [第 48 条 · 义务](行为规范001.lean#L296) · [第 49 条 · 法律法规转致](条文补录1001.lean#L104) · [第 50 条 · 罚款区间](条文补录001.lean#L418) · [第 51 条 · 罚款区间](数值规则.lean#L95) · [第 52 条 · 罚款区间](条文补录001.lean#L431) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 54 条 · 何时开始施行](条文补录14201.lean#L59) |
| [宜昌市电动自行车管理条例](原文/宜昌市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173) | 31 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L447) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 5 条 · 义务](行为规范001.lean#L358) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 7 条 · 义务与禁止](条文补录601.lean#L248) · [第 8 条 · 禁止行为](条文补录001.lean#L457) · [第 9 条 · 工作措施与目标分列核对](条文补录14803.lean#L31) · [第 10 条 · 期限余量](数值规则.lean#L121) · [第 11 条 · 数量上限](条文补录101.lean#L188) · [第 12 条 · 并列行为核对](条文补录2301.lean#L68) · [第 13 条 · 普遍禁止](条文补录701.lean#L66) · [第 14 条 · 条件义务](条文补录401.lean#L197) · [第 15 条 · 义务](行为规范001.lean#L362) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 规定要求核对](条文补录1401.lean#L39) · [第 18 条 · 年满周岁](条文补录101.lean#L203) · [第 19 条 · 禁止行为](条文补录001.lean#L473) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 21 条 · 义务](行为规范001.lean#L366) · [第 22 条 · 义务](行为规范001.lean#L370) · [第 23 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 24 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 25 条 · 处罚条件及认定核对](条文补录14401.lean#L29) · [26](宜昌市电动自行车管理条例.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L492) · [28](宜昌市电动自行车管理条例.lean#L27) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 31 条 · 何时开始施行](条文补录14402.lean#L14) |
| [宜昌市非物质文化遗产保护条例](原文/宜昌市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L464) · [3](宜昌市非物质文化遗产保护条例.lean#L11) · [第 4 条 · 制定文件](条文补录1601.lean#L90) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 6 条 · 义务](行为规范001.lean#L377) · [第 7 条 · 义务](行为规范001.lean#L381) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 9 条 · 义务](行为规范001.lean#L385) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 11 条 · 清单义务适用](条文补录2001.lean#L41) · [12](宜昌市非物质文化遗产保护条例.lean#L27) · [第 13 条 · 清单义务适用](条文补录2001.lean#L55) · [第 14 条 · 清单义务适用](条文补录2001.lean#L69) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 17 条 · 普遍禁止](条文补录701.lean#L92) · [第 18 条 · 义务](行为规范001.lean#L389) · [第 19 条 · 县级以上职责](条文补录701.lean#L105) · [第 20 条 · 义务](行为规范001.lean#L393) · [第 21 条 · 义务](行为规范001.lean#L397) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L97) · [24](宜昌市非物质文化遗产保护条例.lean#L49) · [第 25 条 · 罚款区间](数值规则.lean#L136) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 27 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 28 条 · 何时开始施行](条文补录001.lean#L505) |
| [宜昌市黄柏河流域保护条例](原文/宜昌市黄柏河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L404) · [第 6 条 · 义务](行为规范001.lean#L408) · [第 7 条 · 直接负责事项](条文补录801.lean#L101) · [第 8 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 12 条 · 义务](行为规范001.lean#L412) · [第 13 条 · 义务](行为规范001.lean#L416) · [第 14 条 · 义务](行为规范001.lean#L420) · [第 15 条 · 义务](行为规范001.lean#L424) · [第 16 条 · 义务](行为规范001.lean#L428) · [第 17 条 · 义务](行为规范001.lean#L432) · [第 18 条 · 义务](行为规范001.lean#L436) · [第 19 条 · 义务](行为规范001.lean#L440) · [第 20 条 · 组织职责核对](条文补录2801.lean#L104) · [第 21 条 · 义务](行为规范001.lean#L444) · [第 22 条 · 义务](行为规范001.lean#L448) · [第 23 条 · 并列行为核对](条文补录2301.lean#L82) · [第 24 条 · 义务](行为规范001.lean#L452) · [第 25 条 · 义务](行为规范001.lean#L456) · [第 26 条 · 义务](行为规范001.lean#L460) · [27](宜昌市黄柏河流域保护条例.lean#L11) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L38) · [29](宜昌市黄柏河流域保护条例.lean#L28) · [第 30 条 · 清单禁止适用](条文补录2001.lean#L83) · [第 31 条 · 清单禁止适用](条文补录2001.lean#L97) · [第 32 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 33 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 34 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 35 条 · 罚款区间](数值规则.lean#L149) · [第 36 条 · 罚款区间](条文补录001.lean#L518) · [第 37 条 · 罚款区间](条文补录001.lean#L537) · [第 38 条 · 罚款区间](条文补录001.lean#L551) · [第 39 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 41 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 42 条 · 何时开始施行](条文补录14402.lean#L28) |
| [宜昌市人民代表大会及其常务委员会立法条例](原文/宜昌市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 报告报送要求](条文补录2401.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 主体许可行为](条文补录901.lean#L12) · [第 8 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 11 条 · 报告报送要求](条文补录2401.lean#L24) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L13) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L13) · [第 22 条 · 日数余量](条文补录001.lean#L14) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 25 条 · 提前量](条文补录101.lean#L26) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 27 条 · 派员职责核对](条文补录2801.lean#L26) · [第 28 条 · 主体许可行为](条文补录901.lean#L25) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 30 条 · 条件义务](条文补录401.lean#L15) · [第 31 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 报告报送要求](条文补录2401.lean#L37) · [第 33 条 · 数量下限](条文补录101.lean#L38) · [第 34 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 36 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 37 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 40 条 · 过半数](条文补录101.lean#L51) · [第 41 条 · 可选决策程序](条文补录3101.lean#L54) · [第 42 条 · 期限余量](数值规则.lean#L11) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 44 条 · 主体许可行为](条文补录901.lean#L38) · [第 45 条 · 决定审批主体](条文补录2201.lean#L12) · [第 46 条 · 日数余量](条文补录001.lean#L27) · [第 47 条 · 并列行为核对](条文补录2301.lean#L26) · [第 48 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 49 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 50 条 · 数量下限](条文补录101.lean#L65) · [第 51 条 · 条件义务](条文补录401.lean#L28) · [第 52 条 · 条件义务](条文补录401.lean#L41) · [第 53 条 · 报告报送要求](条文补录2401.lean#L50) · [第 54 条 · 条件义务](条文补录401.lean#L54) · [第 55 条 · 日数余量](条文补录001.lean#L40) · [第 56 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 57 条 · 何时开始施行](条文补录14201.lean#L14) |
| [宜昌市城区滨江风貌管理条例](原文/宜昌市城区滨江风貌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 6 条 · 义务](行为规范001.lean#L64) · [第 7 条 · 职责分工事项](条文补录801.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L68) · [第 9 条 · 义务](行为规范001.lean#L72) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L76) · [第 12 条 · 数量下限](条文补录101.lean#L150) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 14 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 15 条 · 数量上限](条文补录101.lean#L161) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L80) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L84) · [第 20 条 · 并列原则核对](条文补录1401.lean#L26) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L88) · [第 23 条 · 义务](行为规范001.lean#L92) · [第 24 条 · 加强工作](条文补录1701.lean#L12) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 26 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 28 条 · 义务](行为规范001.lean#L96) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L100) · [第 31 条 · 义务](行为规范001.lean#L104) · [第 32 条 · 义务](行为规范001.lean#L108) · [第 33 条 · 义务](行为规范001.lean#L112) · [第 34 条 · 明示途径核对](条文补录2701.lean#L12) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 37 条 · 义务](行为规范001.lean#L116) · [第 38 条 · 并列两项任务](条文补录1101.lean#L26) · [第 39 条 · 义务](行为规范001.lean#L120) · [第 40 条 · 法律法规转致](条文补录1001.lean#L26) · [第 41 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 44 条 · 可选行为记录](条文补录9901.lean#L12) · [45](施行日期.lean#L1) |
| [宜昌市城区重点绿地保护条例](原文/宜昌市城区重点绿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L127) · [第 7 条 · 义务](行为规范001.lean#L131) · [第 8 条 · 义务](行为规范001.lean#L135) · [第 9 条 · 义务](行为规范001.lean#L139) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L105) · [第 12 条 · 数量上限](条文补录101.lean#L175) · [第 13 条 · 禁止](行为规范001.lean#L143) · [第 14 条 · 普遍禁止](条文补录701.lean#L27) · [第 15 条 · 禁止行为](条文补录001.lean#L321) · [第 16 条 · 罚款区间](数值规则.lean#L56) · [第 17 条 · 分句条件义务](条文补录601.lean#L118) · [第 18 条 · 分句条件义务](条文补录601.lean#L131) · [第 19 条 · 组织实施主体](条文补录2201.lean#L25) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 21 条 · 何时开始施行](条文补录14201.lean#L31) |
| [宜昌市海绵城市建设管理条例](原文/宜昌市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L430) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L303) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L307) · [第 7 条 · 义务](行为规范001.lean#L311) · [第 8 条 · 义务](行为规范001.lean#L315) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 11 条 · 办理程度核对](条文补录2501.lean#L78) · [第 12 条 · 并列行为核对](条文补录2301.lean#L54) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L319) · [第 15 条 · 义务与禁止](条文补录601.lean#L222) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 17 条 · 分句条件禁止](条文补录601.lean#L235) · [第 18 条 · 义务](行为规范001.lean#L323) · [第 19 条 · 义务](行为规范001.lean#L327) · [第 20 条 · 决定审批主体](条文补录2201.lean#L38) · [第 21 条 · 条件义务](条文补录401.lean#L184) · [第 22 条 · 普遍禁止](条文补录701.lean#L53) · [第 23 条 · 禁止](行为规范001.lean#L331) · [第 24 条 · 权利行使逐份记录核对](条文补录9101.lean#L30) · [第 25 条 · 义务](行为规范001.lean#L335) · [第 26 条 · 义务](行为规范001.lean#L339) · [第 27 条 · 义务](行为规范001.lean#L343) · [第 28 条 · 义务](行为规范001.lean#L347) · [第 29 条 · 义务](行为规范001.lean#L351) · [第 30 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 32 条 · 罚款区间](数值规则.lean#L108) · [第 33 条 · 同版引款前件](条文补录10201.lean#L12) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 35 条 · 何时开始施行](条文补录001.lean#L444) |
