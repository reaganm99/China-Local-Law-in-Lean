# 巴中市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 487 / 487 个可计条号，其中 479 条涉及具体规则，另有 8 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [巴中市乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第四十条　乡村生活污水的排放、处理和设施建设等适用《巴中市城乡污水处理条例》的有关规定。

[第 40 条 · 乡村生活污水事项的法规适用 · 查看 Lean 形式化](巴中市乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村生活污水事项的法规适用。排放、处理和设施建设这三类明确列举的乡村生活污水事项，适用《巴中市城乡污水处理条例》的有关规定。 -/
inductive Article40Subject where
  | ruralDomesticSewage
  | other
  deriving DecidableEq

inductive Article40Matter where
  | discharge
  | treatment
  | facilityConstruction
  | other
  deriving DecidableEq

def article40ReferencedRegulation (subject : Article40Subject)
    (matter : Article40Matter) : Option String :=
  match subject, matter with
  | .ruralDomesticSewage, .discharge
  | .ruralDomesticSewage, .treatment
  | .ruralDomesticSewage, .facilityConstruction =>
      some "巴中市城乡污水处理条例"
  | _, _ => none

theorem listedRuralDomesticSewageMattersReferToTreatmentRegulation
    (matter : Article40Matter)
    (listed : matter = .discharge ∨ matter = .treatment ∨ matter = .facilityConstruction) :
    article40ReferencedRegulation .ruralDomesticSewage matter =
      some "巴中市城乡污水处理条例" := by
  rcases listed with h | h | h <;> subst matter <;> rfl

example : article40ReferencedRegulation .ruralDomesticSewage .facilityConstruction =
    some "巴中市城乡污水处理条例" := rfl

example : article40ReferencedRegulation .other .treatment = none := rfl
```

</details>

### [巴中市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124)

按索引 2025-04-01 公布版本，2025-04-01 施行。

> 第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 49 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](巴中市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [巴中市城乡污水处理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第三十条　禁止从事下列危及城乡污水处理设施安全的活动：
> （一）损毁、盗窃污水处理设施；
> （二）穿凿、堵塞或者擅自拆除、改建、填埋、覆盖、占压污水管网；
> （三）擅自改动沟渠、操作阀（闸）门以及向污水管网加压排水；
> （四）向污水管网排放、倾倒剧毒、易燃易爆、腐蚀性、挥发性、放射性废液和废渣；
> （五）向污水管网倾倒垃圾、渣土、施工泥浆、淤泥、油脂等易堵塞物；
> （六）在污水管网、沟渠覆土面上取土、埋杆、打桩以及栽植高大乔木；
> （七）建设占压污水管网的建筑物、构筑物或者其他设施；
> （八）其他危及污水处理设施安全的活动。

[第 30 条 · 禁止建筑物占压污水管网 · 查看 Lean 形式化](巴中市城乡污水处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止建筑物占压污水管网。建设占压污水管网的建筑物、构筑物或者其他设施，触发第七项禁止。 -/
def constructionOverSewagePipesProhibitedRule (construction occupiesPipeline building civilStructure otherFacility : Bool) : Bool :=
  construction && occupiesPipeline && (building || civilStructure || otherFacility)

theorem constructionOverSewagePipesProhibited (occupiesPipeline : Bool) (h : occupiesPipeline = true) : constructionOverSewagePipesProhibitedRule true occupiesPipeline true false false = true := by
  simp [constructionOverSewagePipesProhibitedRule, *]

example : constructionOverSewagePipesProhibitedRule true true false true false = true := by decide
example : constructionOverSewagePipesProhibitedRule true false false true false = false := by decide
```

</details>

### [巴中市城市道路交通秩序管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07)

索引公布日 2019-08-01，施行日 2019-08-01。

> 第二十四条　市、县级人民政府公安机关交通管理部门可以确定并提前向社会公告限制或者禁止进入城市中心城区行驶的车辆、区域和时段，在禁入路口设置明显标志并明示绕行路线；在允许通行区域和时段，应当保障城市配送等车辆通行便利。

[第 24 条 · 中心城区通行限制公告的内容 · 查看 Lean 形式化](巴中市城市道路交通秩序管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中心城区通行限制公告的内容。选用中心城区车辆通行限制时，提前向社会公告的事项包括车辆、区域和时段。 -/
def advanceAnnouncementCoversRestrictionsRule (advance publicNotice identifiesVehicles identifiesArea identifiesPeriod : Bool) : Bool :=
  advance && publicNotice && identifiesVehicles && identifiesArea && identifiesPeriod

theorem advanceAnnouncementCoversRestrictions (advance : Bool) (h : advance = true) : advanceAnnouncementCoversRestrictionsRule advance true true true true = true := by
  simp [advanceAnnouncementCoversRestrictionsRule, *]

example : advanceAnnouncementCoversRestrictionsRule true true true true true = true := by decide
example : advanceAnnouncementCoversRestrictionsRule true true true true false = false := by decide
```

</details>

> 第二十八条　公交专用道在规定时间内，除下列车辆可以通行外，其他车辆不得通行：
> （一）城市公共汽车；
> （二）执行紧急任务的警车、消防车、救护车、工程救险车；
> （三）实施道路清障施救作业的车辆；
> （四）符合《校车安全管理条例》规定的校车；
> （五）核定载客人数二十人以上的载客汽车；
> （六）其他依法可以通行的车辆。

[第 28 条 · 公交专用道载客汽车通行例外 · 查看 Lean 形式化](巴中市城市道路交通秩序管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公交专用道载客汽车通行例外。在公交专用道规定时间内，载客汽车核定载客人数达到二十人即满足第五项通行例外。 -/
def passengerCarMeetsBusLaneCapacityRule (passengerVehicle : Bool) (approvedSeats : Nat) : Bool :=
  passengerVehicle && decide (20 ≤ approvedSeats)

theorem passengerCarMeetsBusLaneCapacity (approvedSeats : Nat) (h : 20 ≤ approvedSeats) : passengerCarMeetsBusLaneCapacityRule true approvedSeats = true := by
  simp [passengerCarMeetsBusLaneCapacityRule, *]

example : passengerCarMeetsBusLaneCapacityRule true 20 = true := by decide
example : passengerCarMeetsBusLaneCapacityRule true 19 = false := by decide
```

</details>

> 第三十九条　市、县级人民政府公安机关交通管理部门可以在城市公共汽车上安装自动抓拍设备，对违反规定占用公交专用道或者公交站点等交通违法行为进行抓拍取证。

[第 39 条 · 交通违法取证授权的机关 · 查看 Lean 形式化](巴中市城市道路交通秩序管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通违法取证授权的机关。该条取证授权的主体为市、县级人民政府公安机关交通管理部门。 -/
def trafficEvidenceCollectingAuthorityRule (municipal county policeTrafficDepartment : Bool) : Bool :=
  (municipal || county) && policeTrafficDepartment

theorem trafficEvidenceCollectingAuthority (county : Bool) : trafficEvidenceCollectingAuthorityRule true county true = true := by
  simp [trafficEvidenceCollectingAuthorityRule, *]

example : trafficEvidenceCollectingAuthorityRule false true true = true := by decide
example : trafficEvidenceCollectingAuthorityRule true false false = false := by decide
```

</details>

> 第五十八条　本条例所称城市道路是指城市供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施，以及虽在单位管辖范围但允许社会机动车通行的地方，包括广场、公共停车场等用于公众通行的场所。

[第 58 条 · 单位管辖场所纳入城市道路的条件 · 查看 Lean 形式化](巴中市城市道路交通秩序管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位管辖场所纳入城市道路的条件。单位管辖且允许社会机动车通行的场所纳入条例的城市道路范围。 -/
def publicMotorTrafficOnUnitPremisesRule (underUnitJurisdiction openToPublicMotorTraffic : Bool) : Bool :=
  underUnitJurisdiction && openToPublicMotorTraffic

theorem publicMotorTrafficOnUnitPremises (permitted : Bool) (h : permitted = true) : publicMotorTrafficOnUnitPremisesRule true permitted = true := by
  simp [publicMotorTrafficOnUnitPremisesRule, *]

example : publicMotorTrafficOnUnitPremisesRule true true = true := by decide
example : publicMotorTrafficOnUnitPremisesRule true false = false := by decide
```

</details>

### [巴中市城市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十四条　发生严重干旱、重大水污染事故、饮用水安全受到威胁、生态应急调水等特殊情况时，市、县级人民政府防汛抗旱指挥机构或者水利主管部门应当按照经批准的应急调度预案，实行应急调度，优先保障居民生活用水，合理安排生产和生态用水，相关流域的人民政府和有关部门及灌溉、供水、水电等各类水工程的使用者、所有者必须执行。

[第 14 条 · 应急调度的用水优先顺序 · 查看 Lean 形式化](巴中市城市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急调度的用水优先顺序。特殊情形下按经批准的预案实施应急调度时，居民生活用水优先。 -/
def residentialWaterTakesPriorityRule (specialSituation approvedPlan : Bool) : Bool :=
  specialSituation && approvedPlan

theorem residentialWaterTakesPriority (approvedPlan : Bool) (h : approvedPlan = true) : residentialWaterTakesPriorityRule true approvedPlan = true := by
  simp [residentialWaterTakesPriorityRule, *]

example : residentialWaterTakesPriorityRule true true = true := by decide
example : residentialWaterTakesPriorityRule true false = false := by decide
```

</details>

> 第十七条　在城市饮用水水源准保护区内，禁止下列行为：
> （一）新建、扩建对水体污染严重的建设项目；改建建设项目，增加排污量；
> （二）新建、改建、扩建产生含汞、镉、铬、砷、铅、镍、氰化物、放射性等有毒有害物质的项目和设施；
> （三）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
> （四）设置易溶性、有毒有害废弃物和危险废物的暂存和转运场所，设置生活垃圾和工业固体废物的处置场所；
> （五）在水域内清洗装贮过油类或者有毒有害物品的车辆、船舶、机械和容器；
> （六）向水体排放、倾倒油类、酸液、碱液、有毒废液废水、含病原体的污水、放射性固体废物、工业废渣、城镇垃圾和医疗垃圾；
> （七）禁止船舶向水体倾倒垃圾或者排放含油污水、生活污水；
> （八）可能严重影响城市饮用水水源水质的矿产勘查、开采；
> （九）通行装载剧毒化学品或者危险废物的船舶、车辆。装载其他危险品的船舶、车辆确需驶入饮用水水源保护区内的，应当在驶入该区域的二十四小时前向当地海事管理机构或者公安机关交通管理部门报告，配备防止污染物散落、溢流、渗漏的设施设备，指定专人保障危险品运输安全；
> （十）非更新性、非抚育性采伐以及破坏饮用水水源涵养林、护岸林和其他植被；
> （十一）使用炸药、毒药、电具等捕杀各种水生动物；
> （十二）法律、法规规定的其他可能污染饮用水水源的行为。

[第 17 条 · 准保护区内改建项目的排污量 · 查看 Lean 形式化](巴中市城市饮用水水源保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 准保护区内改建项目的排污量。准保护区内改建建设项目增加排污量的，触发该项禁止。 -/
def reconstructionDischargeIncreaseProhibitedRule (inQuasiProtectionZone reconstruction : Bool) (before after : Nat) : Bool :=
  inQuasiProtectionZone && reconstruction && decide (before < after)

theorem reconstructionDischargeIncreaseProhibited (before after : Nat) (h : before < after) : reconstructionDischargeIncreaseProhibitedRule true true before after = true := by
  simp [reconstructionDischargeIncreaseProhibitedRule, *]

example : reconstructionDischargeIncreaseProhibitedRule true true 10 11 = true := by decide
example : reconstructionDischargeIncreaseProhibitedRule true true 10 10 = false := by decide
```

</details>

> 第十九条　在城市饮用水水源一级保护区内，除本条例第十八条、第十九条禁止的行为外，还禁止下列行为：
> （一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
> （二）与保护水源无关的船舶停靠、装卸；
> （三）使用化肥；
> （四）清洗车辆、机械；
> （五）爆破、焚烧垃圾、洗涤、放养禽畜；
> （六）旅游、游泳、垂钓；
> （七）法律、法规规定的其他可能污染饮用水水源的行为。
> 已建成的与供水设施和保护水源无关的建设项目，由市或县级人民政府依法责令拆除或者关闭。

[第 19 条 · 一级保护区已建项目的处置 · 查看 Lean 形式化](巴中市城市饮用水水源保护条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级保护区已建项目的处置。一级保护区内已建成项目同时与供水设施和保护水源无关的，触发市或县级政府依法责令拆除或者关闭的规定。 -/
def completedUnrelatedProjectTriggersOrderRule (inPrimaryZone completed relatesToSupply relatesToProtection : Bool) : Bool :=
  inPrimaryZone && completed && !relatesToSupply && !relatesToProtection

theorem completedUnrelatedProjectTriggersOrder (completed : Bool) (h : completed = true) : completedUnrelatedProjectTriggersOrderRule true completed false false = true := by
  simp [completedUnrelatedProjectTriggersOrderRule, *]

example : completedUnrelatedProjectTriggersOrderRule true true false false = true := by decide
example : completedUnrelatedProjectTriggersOrderRule true true false true = false := by decide
```

</details>

> 第二十九条　市、县级人民政府卫生健康主管部门应当履行下列主要职责：
> （一）负责城市饮用水水源保护区及其上游区域影响饮用水水质的卫生防疫工作；
> （二）负责饮用水安全卫生的监督管理；
> （三）会同生态环境主管部门监督医疗废水及其产生污泥的无害化处理；
> （四）法律、法规规定的其他监督管理职责。

[第 29 条 · 饮用水安全卫生的监督管理机关 · 查看 Lean 形式化](巴中市城市饮用水水源保护条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水安全卫生的监督管理机关。市和县级人民政府的卫生健康主管部门负责饮用水安全卫生监督管理。 -/
def healthDepartmentSupervisesDrinkingWaterRule (municipal county healthDepartment : Bool) : Bool :=
  (municipal || county) && healthDepartment

theorem healthDepartmentSupervisesDrinkingWater (municipal : Bool) : healthDepartmentSupervisesDrinkingWaterRule municipal true true = true := by
  simp [healthDepartmentSupervisesDrinkingWaterRule, *]

example : healthDepartmentSupervisesDrinkingWaterRule false true true = true := by decide
example : healthDepartmentSupervisesDrinkingWaterRule true false false = false := by decide
```

</details>

### [巴中市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十二条　市、县级人民政府应当建立扬尘污染巡查制度，组织生态环境、城市管理行政执法、住房和城乡建设、交通运输、公安、自然资源和规划等负有扬尘污染防治监督管理职责的部门，分别或者联合开展扬尘污染的日常巡查，及时发现并制止扬尘污染违法行为。
> 对重点区域、重点时段以及投诉举报反映较多的企业事业单位和其他生产经营者可以加强现场检查。

[第 12 条 · 加强现场检查 · 查看 Lean 形式化](巴中市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 加强现场检查。重点区域、重点时段或投诉举报较多的经营主体，可以加强现场检查。 -/
def enhancedInspectionAllowedRule (priorityArea priorityPeriod frequentReports : Bool) : Bool := priorityArea || priorityPeriod || frequentReports

theorem enhancedInspectionAllowed : enhancedInspectionAllowedRule false false true = true := by decide
example : enhancedInspectionAllowedRule false false true = true := by decide
example : enhancedInspectionAllowedRule false false false = false := by decide
```

</details>

> 第十三条　市、县级人民政府应当将扬尘污染防治应急响应措施纳入重污染天气应急预案，根据重污染天气的预警等级，可以责令有关施工单位或者个人停止爆破、土石方作业、建筑（构）物拆除施工和有关企业停产、限产以及采取其他减少扬尘排放的必要措施。
> 有关施工单位和个人应当根据所在地人民政府发布的重污染天气预警等级和应急预案，执行相应的扬尘管理和控制措施。

[第 13 条 · 应急预案 · 查看 Lean 形式化](巴中市扬尘污染防治条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急预案。市、县级人民政府须将扬尘防治应急响应措施纳入重污染天气应急预案。 -/
def planIncludesResponseRule (municipal county incorporatesResponse : Bool) : Bool := (municipal || county) && incorporatesResponse

theorem planIncludesResponse : planIncludesResponseRule false true true = true := by decide
example : planIncludesResponseRule false true true = true := by decide
example : planIncludesResponseRule true false false = false := by decide
```

</details>

> 第十九条　城镇规划区内的房屋建筑、市政基础设施、道路交通、水利水运、地下管线、园林绿化等建设工程，应当符合下列防尘规定：
> （一）在施工工地周边按照规范要求设置硬质密闭围挡或者围墙，并在顶端设置喷淋设施。位于城市、县城主要路段的，围挡或者围墙高度不低于2.5米；位于其他路段的，围挡或者围墙高度不低于1.8米；
> （二）对施工现场出入口通道、场内道路和材料存放区、加工区以及生活区等地坪硬化并保持地面整洁，其他裸露地面覆盖或者临时绿化；
> （三）在施工工地车辆出入口安装或者设置车辆冲洗设施、设备，配套设置排水、泥浆沉淀设施。车辆经除泥、冲洗干净后方可驶出施工工地；
> （四）在施工工地露天堆放砂石、水泥、土方等易产生扬尘的物料的，设置不低于堆放高度的密闭围栏，并对堆放物料覆盖防尘布或者符合标准的密目防尘网；
> （五）土方施工、主体施工、总坪施工以及爆破、拆除、切割作业时，采取洒水、喷淋、冲洗、湿法工艺等降尘措施；
> （六）建筑土方、工程渣土、建筑垃圾在四十八小时内清运完毕。不能及时清运的，实行集中堆放并完全覆盖；
> （七）确需现场搅拌混凝土（砂浆）等建筑材料的，采取密闭搅拌方式；
> （八）法律法规的其他规定。
> 城镇规划区外的建设工程施工应当依照有关规定因地制宜采取扬尘污染防治措施，严格控制材料、渣土运输和施工活动产生的扬尘，加强绿化修复。

[第 19 条 · 工地围挡和清运 · 查看 Lean 形式化](巴中市扬尘污染防治条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工地围挡和清运。城镇规划区内工程按路段确定围挡高度，逾四十八小时须集中堆放并完全覆盖。 -/
def meetsDustLimits (majorRoad : Bool) (heightCm elapsedHours : Nat)
    (centralized covered : Bool) : Bool :=
  decide ((if majorRoad then 250 else 180) ≤ heightCm) &&
    (decide (elapsedHours ≤ 48) || (centralized && covered))

theorem meetsMajorRoadLimits : meetsDustLimits true 250 48 false false = true := by decide
example : meetsDustLimits false 180 49 true true = true := by decide
example : meetsDustLimits true 249 48 false false = false := by decide
example : meetsDustLimits false 180 49 true false = false := by decide
```

</details>

### [巴中市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8)

索引公布日 2020-06-17，施行日 2020-08-01。

> 第七条　每月最后一日为本市新时代文明实践推动日。

[第 7 条 · 推动日 · 查看 Lean 形式化](巴中市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 推动日。识别已经给定当月末日的日期是否为推动日。 -/
def isPromotionDay (day lastDay : Nat) : Bool :=
  decide (0 < lastDay) && (day == lastDay)

theorem onLastDay (lastDay : Nat) (h : 0 < lastDay) :
    isPromotionDay lastDay lastDay = true := by simp [isPromotionDay, h]
example : isPromotionDay 29 29 = true := by decide
example : isPromotionDay 28 29 = false := by decide
```

</details>

> 第十条　在生产生活中应当珍惜生态环境资源，维护公共环境整洁卫生，遵守下列规定：
> （一）不乱扔烟蒂、纸屑、果皮、包装物等废弃物，对生活垃圾进行分类、定点投放；
> （二）不随意排放、倾倒、泼洒污水；
> （三）不在露天场所或者垃圾收集容器内焚烧秸秆、树叶、垃圾或者其他废弃物，不在禁止区域、禁止时段露天烧烤、燃放烟花爆竹；
> （四）不在城镇建（构）筑物临街外墙面晾晒、吊挂影响市容市貌的物品。

[第 10 条 · 生活垃圾 · 查看 Lean 形式化](巴中市文明行为促进条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾。不得乱扔，生活垃圾应分类定点投放。 -/
def properlyDisposesWasteRule (litter sorts designated : Bool) : Bool := !litter && sorts && designated

theorem properlyDisposesWaste : properlyDisposesWasteRule false true true = true := by decide
example : properlyDisposesWasteRule false true true = true := by decide
example : properlyDisposesWasteRule false true false = false := by decide
```

</details>

> 第十一条　在日常生活中应当养成健康生活习惯，维护公共卫生安全，遵守下列规定：
> （一）不随地吐痰、吐口香糖，不随地便溺；
> （二）不在禁止吸烟的场所吸烟；
> （三）就餐时使用公筷公勺，有条件的实行分餐制；
> （四）患有或者疑似患有流行性感冒等传染性呼吸系统疾病时佩戴口罩，咳嗽、打喷嚏使用纸巾、手帕、肘袖等遮住口鼻并避免对着他人；
> （五）患有或者疑似患有传染病、携带或者可能携带有病原时，配合相关检验、隔离、观察、治疗等措施，如实提供有关情况；
> （六）不违法猎捕野生动物，不违法买卖野生动物及其制品，不滥食野生动物。

[第 11 条 · 公共卫生文明习惯 · 查看 Lean 形式化](巴中市文明行为促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共卫生文明习惯。在公共环境中不得随地吐痰、吐口香糖、便溺，禁止吸烟的场所不得吸烟。 -/
def followsPublicConductRule (spits gum relieves smokingBanned smokes : Bool) : Bool := !(spits || gum || relieves || (smokingBanned && smokes))

theorem followsPublicConduct : followsPublicConductRule false false false true false = true := by decide
example : followsPublicConductRule false false false true false = true := by decide
example : followsPublicConductRule false false false true true = false := by decide
```

</details>

> 第十二条　在社区生活中应当遵守物业管理规定，维护社区公共秩序和环境整洁，遵守下列规定：
> （一）不私拉乱接电力、通讯、燃气等管线；
> （二）不占用、阻塞消防通道；
> （三）不在城镇住宅区饲养家禽家畜；
> （四）不从建（构）筑物内向外或者其他高空处抛掷物品；
> （五）装饰装修按照规定时间和规范要求作业，不干扰居民正常生活。

[第 12 条 · 装修与社区秩序 · 查看 Lean 形式化](巴中市文明行为促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 装修与社区秩序。装修须遵守规定时间和规范，并避免干扰居民生活。 -/
def renovatesProperlyRule (scheduled compliant disturbs : Bool) : Bool := scheduled && compliant && !disturbs

theorem renovatesProperly : renovatesProperlyRule true true false = true := by decide
example : renovatesProperlyRule true true false = true := by decide
example : renovatesProperlyRule true true true = false := by decide
```

</details>

> 第十五条　祭祀祭扫活动应当摒弃陈规陋习，鼓励采用家庭追思、鲜花祭奠、清扫墓碑、网上祭奠等形式祭祀祭拜，并遵守下列规定：
> （一）不在城市道路、广场、公园、绿地、居住小区等公共区域进行祭祀祭扫活动；
> （二）不在山林、草地、风景区等野外焚烧或者燃放香蜡、纸钱、冥币、烟花爆竹等祭祀物品；
> （三）不携带火种和易燃易爆物品进入林区，不焚烧树木、杂草、垃圾等物品。

[第 15 条 · 公共区域祭扫 · 查看 Lean 形式化](巴中市文明行为促进条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共区域祭扫。祭祀祭扫活动不得在所列公共区域进行。 -/
def publicMemorialProhibitedRule (memorial listedPublicArea : Bool) : Bool := memorial && listedPublicArea

theorem publicMemorialProhibited : publicMemorialProhibitedRule true true = true := by decide
example : publicMemorialProhibitedRule true true = true := by decide
example : publicMemorialProhibitedRule true false = false := by decide
```

</details>

> 第十八条　在医疗服务场所应当保持安静，尊重医务人员，配合开展诊疗活动，不侮辱、谩骂、威胁医务人员，不扰乱正常的医疗秩序，通过合法途径处理医疗纠纷。

[第 18 条 · 医疗服务场所公共秩序 · 查看 Lean 形式化](巴中市文明行为促进条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗服务场所公共秩序。在场所内应保持安静、尊重人员，并通过合法途径处理纠纷。 -/
def maintainsServiceOrderRule (quiet respectful hasDispute lawfulChannel : Bool) : Bool := quiet && respectful && (!hasDispute || lawfulChannel)

theorem maintainsServiceOrder : maintainsServiceOrderRule true true true true = true := by decide
example : maintainsServiceOrderRule true true true true = true := by decide
example : maintainsServiceOrderRule true true true false = false := by decide
```

</details>

> 第十九条　使用互联网应当遵守网络行为规范，保守国家秘密，不编造、发布、传播虚假信息、低俗淫秽信息和损害他人合法权益的信息，不攻击、谩骂、侮辱、诽谤他人，尊重他人隐私和人格，维护网络安全和网络秩序。

[第 19 条 · 互联网文明行为 · 查看 Lean 形式化](巴中市文明行为促进条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 互联网文明行为。禁止侮辱诽谤他人，并应尊重他人隐私和人格。 -/
def respectsOnlineRightsRule (insults defames respectsPrivacy respectsPersonality : Bool) : Bool := !(insults || defames) && respectsPrivacy && respectsPersonality

theorem respectsOnlineRights : respectsOnlineRightsRule false false true true = true := by decide
example : respectsOnlineRightsRule false false true true = true := by decide
example : respectsOnlineRightsRule false true true true = false := by decide
```

</details>

> 第二十四条　互联网租赁车辆运营者应当有序投放车辆，科学调度车辆，采用电子围栏等技术手段引导车辆租赁人规范停放车辆，及时清理违规停放、存在安全隐患和不能使用的车辆，维护车辆干净整洁。

[第 24 条 · 共享车辆停放 · 查看 Lean 形式化](巴中市文明行为促进条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共享车辆停放。运营者应引导规范停放并及时清理违规停放车辆。 -/
def managesRentalParkingRule (guides improperlyParked timelyRemoval : Bool) : Bool := guides && (!improperlyParked || timelyRemoval)

theorem managesRentalParking : managesRentalParkingRule true true true = true := by decide
example : managesRentalParkingRule true true true = true := by decide
example : managesRentalParkingRule true true false = false := by decide
```

</details>

> 第三十一条　市、县级精神文明建设委员会办事机构应当会同教育、民政、共青团、妇联、红十字会等单位依托全国志愿服务系统，建立完善志愿服务组织和志愿者的注册、记录、评价以及保障激励机制。
> 志愿服务组织和志愿者开展志愿服务活动，有关单位应当提供便利和必要的保障。城市社区、政务大厅、机场、车站、医院、景区景点、文化体育场馆等人员密集的公共服务场所应当建设（设置）志愿服务站（点），配备必要的急救药品、设备和便民设施并保证正常使用。

[第 31 条 · 志愿服务制度 · 查看 Lean 形式化](巴中市文明行为促进条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务制度。建立注册、记录、评价和保障激励机制。 -/
def establishesVolunteerMechanismsRule (register record evaluate support : Bool) : Bool := register && record && evaluate && support

theorem establishesVolunteerMechanisms : establishesVolunteerMechanismsRule true true true true = true := by decide
example : establishesVolunteerMechanismsRule true true true true = true := by decide
example : establishesVolunteerMechanismsRule true true true false = false := by decide
```

</details>

> 第三十四条　违反本条例规定，有下列行为之一不听公共场所管理人员劝阻的，由接到报警的公安机关责令改正；违反治安管理的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚：
> （一）在公共场所赤膊；
> （二）在公共场所争吵谩骂；
> （三）在应当保持安静的场所大声喧哗；
> （四）在公共场所等候服务强行插队；
> （五）霸占、躺卧公共座椅；
> （六）乘坐公共交通工具霸占他人座位。

[第 34 条 · 责令改正 · 查看 Lean 形式化](巴中市文明行为促进条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正。实施列举行为、不听公共场所管理人员劝阻并由公安机关接报，触发责令改正。 -/
def correctionTriggeredRule (listed ignoredWarning policeNotified : Bool) : Bool := listed && ignoredWarning && policeNotified

theorem correctionTriggered : correctionTriggeredRule true true true = true := by decide
example : correctionTriggeredRule true true true = true := by decide
example : correctionTriggeredRule true false true = false := by decide
```

</details>

> 第三十七条　本条例自2020年8月1日起施行。
> PAGE
> — 4 —

[第 37 条 · 原文施行日期 · 查看 Lean 形式化](巴中市文明行为促进条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文施行日期。用原文日期比较，不判断现行效力。 -/
def reachesStart (ymd : Nat) : Bool := decide (20200801 ≤ ymd)

theorem onStartDate : reachesStart 20200801 = true := by decide
example : reachesStart 20200801 = true := by decide
example : reachesStart 20200731 = false := by decide
```

</details>

### [巴中市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第一条　为了加强烟花爆竹燃放管理，减少空气污染和噪声扰民，保障公共安全和人身安全、财产安全，根据《中华人民共和国生态环境法典》、《烟花爆竹安全管理条例》等法律法规，结合巴中市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](巴中市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。立法目的涵盖减少污染、扰民和保障安全。 -/
def addressesStatutoryAimRule (airPollution noise publicSafety personalSafety propertySafety : Bool) : Bool := airPollution || noise || publicSafety || personalSafety || propertySafety

theorem addressesStatutoryAim : addressesStatutoryAimRule false true false false false = true := by decide
example : addressesStatutoryAimRule false true false false false = true := by decide
example : addressesStatutoryAimRule false false false false false = false := by decide
```

</details>

> 第五条　除第四条规定的禁止区域外，还禁止在下列地点、场所和区域燃放烟花爆竹：
> （一）文物保护单位、历史文化街区、历史建筑、古树名木的保护范围内，集中式饮用水水源一级保护区；
> （二）车站、码头、机场等交通枢纽以及铁路线路安全保护区，广播电视、通讯线路安全保护区，军事设施保护区；
> （三）易燃易爆物品生产、储存、经营场所，粮、棉、油等重要物资储存仓库，输油（气）管线、加（配）油（气）站、输变电设施安全保护区，污水处理厂、垃圾填埋场；
> （四）地质公园、风景名胜区、自然保护地和重点林地、草地等防火区以及严禁被污染的湿地；
> （五）医疗机构、养老机构、学校（幼儿园）、儿童福利院、商场（集贸市场）、文化娱乐体育场馆等；
> （六）法律、法规规定禁止燃放烟花爆竹的其他地点、场所或者区域。
> 前款规定的禁止燃放烟花爆竹的地点、场所和区域，其所有权人、使用权人或者管理单位应当设置明显的禁止燃放烟花爆竹警示标识。

[第 5 条 · 第二款 · 查看 Lean 形式化](巴中市烟花爆竹燃放管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。第一款所列禁放地点、场所或区域的所有权人、使用权人或者管理单位应设置明显禁放警示标识。 -/
inductive SiteRole5 where
  | owner | useRightHolder | manager | other

def mustPostWarning5 (listedSite : Bool) (role : SiteRole5) : Bool :=
  listedSite && (match role with
    | .owner | .useRightHolder | .manager => true
    | .other => false)

theorem listed_site_manager_must_post : mustPostWarning5 true .manager = true := rfl
example : mustPostWarning5 true .useRightHolder = true := rfl
example : mustPostWarning5 false .owner = false := rfl
example : mustPostWarning5 true .other = false := rfl
```

</details>

> 第六条　除第四条、第五条规定的禁止区域、地点和场所外，因举办重大活动等特殊情形的需要，市、县级人民政府可以设定特定区域、特定时间禁止燃放烟花爆竹，并向社会公布。
> 重污染天气预警期间，高考、中考期间，禁止在相关区域范围燃放烟花爆竹。有关部门、新闻媒体在重污染天气预警和高考、中考期间发布相关信息时，应当提示社会公众禁止燃放烟花爆竹。

[第 6 条 · 第一款及第二款提示义务 · 查看 Lean 形式化](巴中市烟花爆竹燃放管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款及第二款提示义务。既有禁放区以外，因特殊情形需要，市、县级人民政府可设定特定区域和时间的禁放规则，并向社会公布。有关部门和新闻媒体在法定期间发布相关信息时应向公众提示禁放。 -/
inductive DesignatingAuthority6 where
  | cityGovernment | countyGovernment | other

inductive InformationPublisher6 where
  | relevantDepartment | newsMedia | other

def mayDesignate6 (outsideExistingZones specialNeed areaSpecified timeSpecified : Bool)
    (authority : DesignatingAuthority6) : Bool :=
  outsideExistingZones && specialNeed && areaSpecified && timeSpecified &&
    (match authority with
     | .cityGovernment | .countyGovernment => true
     | .other => false)

def mustAnnounce6 (designationMade : Bool) (authority : DesignatingAuthority6) : Bool :=
  designationMade && (match authority with
    | .cityGovernment | .countyGovernment => true
    | .other => false)

def mustIncludeReminder6 (pollutionAlert entranceExam secondaryExam relatedRelease : Bool)
    (publisher : InformationPublisher6) : Bool :=
  (pollutionAlert || entranceExam || secondaryExam) && relatedRelease &&
    (match publisher with
     | .relevantDepartment | .newsMedia => true
     | .other => false)

theorem city_may_designate_and_must_announce :
    mayDesignate6 true true true true .cityGovernment = true ∧
    mustAnnounce6 true .cityGovernment = true ∧
    mustIncludeReminder6 false false true true .newsMedia = true :=
  ⟨rfl, rfl, rfl⟩
example : mayDesignate6 true true true true .countyGovernment = true := rfl
example : mayDesignate6 false true true true .countyGovernment = false := rfl
example : mustAnnounce6 false .cityGovernment = false := rfl
example : mustIncludeReminder6 true false false false .newsMedia = false := rfl
```

</details>

> 第七条　在禁止燃放烟花爆竹的区域、地点和场所，不得布设烟花爆竹零售网点，不得销售烟花爆竹。

[第 7 条 · 全文 · 查看 Lean 形式化](巴中市烟花爆竹燃放管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。禁放区域、地点或场所内，禁止布设零售网点及销售烟花爆竹。 -/
inductive RetailActivity7 where
  | siteOutlet | sellFireworks | other

def prohibitedRetailActivity7 (prohibitedSite : Bool) (activity : RetailActivity7) : Bool :=
  prohibitedSite && (match activity with
    | .siteOutlet | .sellFireworks => true
    | .other => false)

theorem prohibited_site_bars_outlets_and_sales :
    prohibitedRetailActivity7 true .siteOutlet = true ∧
    prohibitedRetailActivity7 true .sellFireworks = true := ⟨rfl, rfl⟩
example : prohibitedRetailActivity7 true .sellFireworks = true := rfl
example : prohibitedRetailActivity7 false .sellFireworks = false := rfl
example : prohibitedRetailActivity7 true .other = false := rfl
```

</details>

> 第十二条　任何单位和个人发现有违反本条例禁止行为的，有权向公安机关或者其他监督管理部门举报。有关部门接到举报后应当对相关举报及时查处，将查处结果答复举报人，并对举报人的信息予以保密。

[第 12 条 · 举报处理 · 查看 Lean 形式化](巴中市烟花爆竹燃放管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报处理。有关部门收到相关举报后履行查处、答复、保密义务。 -/
def properlyHandlesReportRule (received timely reply confidential : Bool) : Bool := received && timely && reply && confidential

theorem properlyHandlesReport : properlyHandlesReportRule true true true true = true := by decide
example : properlyHandlesReportRule true true true true = true := by decide
example : properlyHandlesReportRule true true true false = false := by decide
```

</details>

> 第十九条　本条例自2022年1月1日起施行。

[第 19 条 · 原文施行日期 · 查看 Lean 形式化](巴中市烟花爆竹燃放管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文施行日期。用原文日期比较，不判断现行效力。 -/
def reachesStart (ymd : Nat) : Bool := decide (20220101 ≤ ymd)

theorem onStartDate : reachesStart 20220101 = true := by decide
example : reachesStart 20220101 = true := by decide
example : reachesStart 20211231 = false := by decide
```

</details>

### [巴中市石窟保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f)

索引公布日 2019-08-01，施行日 2019-08-01。

> 第十八条　建设石窟保护设施和公共服务设施所需用地，由市、县级人民政府无偿划拨供给。

[第 18 条 · 设施建设所需用地的划拨 · 查看 Lean 形式化](巴中市石窟保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施建设所需用地的划拨。建设石窟保护设施或公共服务设施所需用地，由市、县级人民政府无偿划拨。 -/
def requiredFacilityLandAllocatedFreeRule (required conservationFacility publicServiceFacility : Bool) : Bool :=
  required && (conservationFacility || publicServiceFacility)

theorem requiredFacilityLandAllocatedFree (conservationFacility : Bool) : requiredFacilityLandAllocatedFreeRule true conservationFacility true = true := by
  simp [requiredFacilityLandAllocatedFreeRule, *]

example : requiredFacilityLandAllocatedFreeRule true true false = true := by decide
example : requiredFacilityLandAllocatedFreeRule false true false = false := by decide
```

</details>

> 第二十条　石窟所在景区、公园、宗教活动场所的管理人，应当依照法律法规和石窟保护具体规定，承担石窟的安全保护责任，完整配备安全防护设施设备，落实防火、防盗、防水、防损毁等措施，及时报告安全状况，整治和消除安全隐患，并服从文物、公安、应急管理、消防等相关行政主管部门的监督、检查和指导。

[第 20 条 · 石窟所在地管理人的监督义务 · 查看 Lean 形式化](巴中市石窟保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 石窟所在地管理人的监督义务。石窟所在景区、公园或宗教活动场所的管理人应服从相关行政主管部门的监督、检查和指导。 -/
def grottoSiteManagerSubjectToOversightRule (manager scenicArea park religiousVenue : Bool) : Bool :=
  manager && (scenicArea || park || religiousVenue)

theorem grottoSiteManagerSubjectToOversight (religiousVenue : Bool) : grottoSiteManagerSubjectToOversightRule true false true religiousVenue = true := by
  simp [grottoSiteManagerSubjectToOversightRule, *]

example : grottoSiteManagerSubjectToOversightRule true false false true = true := by decide
example : grottoSiteManagerSubjectToOversightRule false true true true = false := by decide
```

</details>

### [巴中市红军文物保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62)

索引公布日 2019-08-01，施行日 2019-08-01。

> 第一条　为了加强对红军文物的保护、管理和合理利用，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省\<中华人民共和国文物保护法\>实施办法》等有关法律、法规，结合巴中市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](巴中市红军文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。保护、管理和合理利用均属于条例目的。 -/
def servesRelicPurposeRule (protect manage reasonableUse : Bool) : Bool := protect || manage || reasonableUse

theorem servesRelicPurpose : servesRelicPurposeRule false false true = true := by decide
example : servesRelicPurposeRule false false true = true := by decide
example : servesRelicPurposeRule false false false = false := by decide
```

</details>

> 第三条　本条例所称红军文物，是指在本市行政区域内，与川陕苏区和其他苏区革命斗争史相关，反映苏区革命斗争的重要历史活动、进程、思想、文化等，具有重要纪念意义、教育意义或者史料价值的下列文物：
> （一）重要机构、重要会议旧址；
> （二）重要人物故居、旧居、活动地；
> （三）重要事件、战斗遗址；
> （四）具有重要影响的烈士事迹发生地和墓地；
> （五）与川陕苏区和其他苏区革命斗争史相关的各类纪念碑、纪念馆等纪念设施；
> （六）具有历史、科学、艺术价值的石刻标语、墨书文献、手稿和其他文献资料；
> （七）反映川陕苏区革命活动、工作制度、生产生活等代表性实物；
> （八）其他应当保护的红军文物。

[第 3 条 · 文物认定 · 查看 Lean 形式化](巴中市红军文物保护条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物认定。市域内的苏区史相关文物，体现有关历史并属于规定类别，且具备任一规定价值。 -/
def qualifiesAsRelicRule (withinCity related reflectsHistory listed commemorative educational sourceValue : Bool) : Bool := withinCity && related && reflectsHistory && listed && (commemorative || educational || sourceValue)

theorem qualifiesAsRelic : qualifiesAsRelicRule true true true true false false true = true := by decide
example : qualifiesAsRelicRule true true true true false false true = true := by decide
example : qualifiesAsRelicRule false true true true true true true = false := by decide
```

</details>

> 第四条　红军文物保护工作应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循统一规划、分类保护、属地管理、专业管理与群众管理相结合的原则。

[第 4 条 · 保护原则 · 查看 Lean 形式化](巴中市红军文物保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则。专业管理和群众管理应当结合。 -/
def combinesManagementRule (professional publicParticipation : Bool) : Bool := professional && publicParticipation

theorem combinesManagement : combinesManagementRule true true = true := by decide
example : combinesManagementRule true true = true := by decide
example : combinesManagementRule true false = false := by decide
```

</details>

> 第十六条　红军文物保护单位的保护范围和建设控制地带自依法公布之日起一年内，由当地人民政府文物行政主管部门设置保护和控制标识。

[第 16 条 · 标识设置 · 查看 Lean 形式化](巴中市红军文物保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标识设置。当地文物行政主管部门应在依法公布后一年内设置保护和控制标识。 -/
def satisfiesMarkingDutyRule (competent timely protection control : Bool) : Bool := competent && timely && protection && control

theorem satisfiesMarkingDuty : satisfiesMarkingDutyRule true true true true = true := by decide
example : satisfiesMarkingDutyRule true true true true = true := by decide
example : satisfiesMarkingDutyRule true false true true = false := by decide
```

</details>

> 第十九条　红军文物保护单位的保护范围内不得进行除文物保护工程外的其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在红军文物保护单位的保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证红军文物保护单位的安全，并经核定公布该文物保护单位的人民政府批准，在批准前应当征得上一级人民政府文物行政主管部门同意；在全国重点红军文物保护单位的保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须经省人民政府批准，在批准前应当征得国务院文物行政主管部门同意。

[第 19 条 · 普通建设工程行政审批 · 查看 Lean 形式化](巴中市红军文物保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通建设工程行政审批。特殊情形的全国重点保护单位范围内普通建设工程，须确保文物安全、事前取得国务院文物行政主管部门同意并获省政府批准。 -/
def nationalRelicConstructionApprovalRule (special protectsRelic priorNationalConsent provincialApproval : Bool) : Bool := special && protectsRelic && priorNationalConsent && provincialApproval

theorem nationalRelicConstructionApproval : nationalRelicConstructionApprovalRule true true true true = true := by decide
example : nationalRelicConstructionApprovalRule true true true true = true := by decide
example : nationalRelicConstructionApprovalRule true true false true = false := by decide
```

</details>

> 第五十四条　本条例自2018年1月1日起施行。

[第 54 条 · 原文施行日期 · 查看 Lean 形式化](巴中市红军文物保护条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文施行日期。用原文日期比较，不判断现行效力。 -/
def reachesStart (ymd : Nat) : Bool := decide (20180101 ≤ ymd)

theorem onStartDate : reachesStart 20180101 = true := by decide
example : reachesStart 20180101 = true := by decide
example : reachesStart 20171231 = false := by decide
```

</details>

### [巴中市优化涉企服务若干规定](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402)

索引公布日 2025-10-10。

> 第二十六条　本规定自2025年11月1日起施行。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251101 day

theorem boundary : ¬ started 20251031 ∧ started 20251101 := by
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
| [巴中市乡村清洁条例](原文/巴中市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 并列原则核对](条文补录1401.lean#L13) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 14 条 · 组织职责核对](条文补录2801.lean#L13) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 督促职责核对](条文补录2801.lean#L26) · [第 18 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L24) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 21 条 · 条件义务](条文补录401.lean#L15) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 23 条 · 义务](行为规范001.lean#L28) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [第 25 条 · 条件义务](条文补录401.lean#L41) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 27 条 · 可选办理方式](条文补录3101.lean#L12) · [第 28 条 · 及时办理](条文补录1201.lean#L13) · [第 29 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 30 条 · 义务](行为规范001.lean#L32) · [第 31 条 · 列举首项与共同条件之按项核对政策支持](条文补录18701.lean#L12) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 33 条 · 义务](行为规范001.lean#L36) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 35 条 · 公示公开要求](条文补录2401.lean#L11) · [第 36 条 · 法律法规转致](条文补录1001.lean#L13) · [第 37 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 38 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 39 条 · 罚款区间](数值规则.lean#L11) · [40](巴中市乡村清洁条例.lean#L11) · [第 41 条 · 何时开始施行](条文补录14201.lean#L14) |
| [巴中市人民代表大会及其常务委员会立法条例](原文/巴中市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L43) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 11 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 12 条 · 阶段义务](条文补录501.lean#L15) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 主体许可行为](条文补录901.lean#L12) · [第 15 条 · 并列行为核对](条文补录2301.lean#L26) · [第 16 条 · 直接负责事项](条文补录801.lean#L26) · [第 17 条 · 听取职责核对](条文补录2801.lean#L39) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 20 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 21 条 · 条件义务](条文补录401.lean#L54) · [第 22 条 · 并列行为核对](条文补录2301.lean#L40) · [第 23 条 · 阶段义务](条文补录501.lean#L41) · [第 24 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L67) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 28 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 30 条 · 决定审批主体](条文补录2201.lean#L12) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 32 条 · 并列行为核对](条文补录2301.lean#L54) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 34 条 · 过半数](条文补录101.lean#L13) · [第 35 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 36 条 · 条件义务](条文补录401.lean#L80) · [第 37 条 · 报告报送要求](条文补录2401.lean#L24) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 39 条 · 阶段义务](条文补录501.lean#L54) · [第 40 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 44 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 45 条 · 条件义务](条文补录401.lean#L93) · [第 46 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 47 条 · 阶段义务](条文补录501.lean#L67) · [第 48 条 · 报告报送要求](条文补录2401.lean#L37) · [49](巴中市人民代表大会及其常务委员会立法条例.lean#L13) · [第 50 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 51 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 52 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 53 条 · 可选决策程序](条文补录3101.lean#L96) · [第 54 条 · 过半数](条文补录101.lean#L26) · [第 55 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 56 条 · 可选办理方式](条文补录3101.lean#L110) · [第 57 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 58 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 59 条 · 日数余量](条文补录001.lean#L14) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 61 条 · 及时办理](条文补录1201.lean#L26) · [第 62 条 · 标准规范核对](条文补录1401.lean#L26) · [第 63 条 · 日数余量](条文补录001.lean#L27) · [第 64 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 65 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 66 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 67 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 68 条 · 阶段义务](条文补录501.lean#L80) · [第 69 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 70 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 71 条 · 何时开始施行](条文补录14201.lean#L28) |
| [巴中市城乡污水处理条例](原文/巴中市城乡污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 6 条 · 并列四项任务](条文补录1101.lean#L39) · [第 7 条 · 及时办理](条文补录1201.lean#L39) · [第 8 条 · 并列行为核对](条文补录2301.lean#L96) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 10 条 · 分句条件义务](条文补录601.lean#L27) · [第 11 条 · 条件义务](条文补录401.lean#L119) · [第 12 条 · 会同职责核对](条文补录2801.lean#L52) · [第 13 条 · 条件禁止](条文补录401.lean#L132) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 15 条 · 并列义务](条文补录401.lean#L145) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 17 条 · 鼓励事项](条文补录1501.lean#L26) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 19 条 · 并列行为核对](条文补录2301.lean#L110) · [第 20 条 · 规划方案核对](条文补录1401.lean#L52) · [第 21 条 · 标准规范核对](条文补录1401.lean#L65) · [第 22 条 · 并列行为核对](条文补录2301.lean#L124) · [第 23 条 · 阶段义务](条文补录501.lean#L93) · [第 24 条 · 分句条件义务](条文补录601.lean#L40) · [第 25 条 · 周期办理](条文补录1201.lean#L52) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L50) · [第 29 条 · 单项政策用词核对](条文补录6401.lean#L10) · [30](巴中市城乡污水处理条例.lean#L11) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 32 条 · 并列行为核对](条文补录2301.lean#L138) · [第 33 条 · 数量下限](条文补录101.lean#L39) · [第 34 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 35 条 · 提前量](条文补录101.lean#L51) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 37 条 · 会同职责核对](条文补录2801.lean#L65) · [第 38 条 · 并列行为核对](条文补录2301.lean#L152) · [第 39 条 · 义务](行为规范001.lean#L54) · [第 40 条 · 层级履行核对](条文补录4701.lean#L43) · [第 41 条 · 公示公开要求](条文补录2401.lean#L50) · [第 42 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 43 条 · 法律法规转致](条文补录1001.lean#L26) · [第 44 条 · 任一情形](条文补录001.lean#L53) · [第 45 条 · 罚款区间](数值规则.lean#L24) · [第 46 条 · 罚款区间](条文补录001.lean#L72) · [第 47 条 · 罚款区间](条文补录001.lean#L85) · [第 48 条 · 罚款区间](条文补录001.lean#L98) · [第 49 条 · 罚款区间](条文补录001.lean#L111) · [第 50 条 · 罚款区间](条文补录001.lean#L124) · [第 51 条 · 罚款区间](条文补录001.lean#L137) · [第 52 条 · 罚款区间](条文补录001.lean#L150) · [第 53 条 · 何时开始施行](条文补录14201.lean#L45) |
| [巴中市城市道路交通秩序管理条例](原文/巴中市城市道路交通秩序管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 并列六项任务](条文补录1101.lean#L52) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 条件许可行为](条文补录901.lean#L38) · [第 7 条 · 义务](行为规范001.lean#L61) · [第 8 条 · 并列三项任务](条文补录1101.lean#L65) · [第 9 条 · 条件义务](条文补录401.lean#L158) · [第 10 条 · 禁止](行为规范001.lean#L65) · [第 11 条 · 条件义务](条文补录401.lean#L171) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 13 条 · 并列原则核对](条文补录1401.lean#L78) · [第 14 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 16 条 · 分句条件义务](条文补录601.lean#L53) · [第 17 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 18 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 20 条 · 条件义务](条文补录401.lean#L184) · [第 21 条 · 条件义务](条文补录401.lean#L197) · [第 22 条 · 禁止](行为规范001.lean#L69) · [第 23 条 · 同一记录可选事项核对](条文补录14801.lean#L11) · [24](巴中市城市道路交通秩序管理条例.lean#L11) · [第 25 条 · 标准规范核对](条文补录1401.lean#L91) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 27 条 · 分句条件义务](条文补录601.lean#L66) · [28](巴中市城市道路交通秩序管理条例.lean#L25) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 30 条 · 禁止行为](条文补录001.lean#L163) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 32 条 · 禁止行为](条文补录001.lean#L180) · [第 33 条 · 督促职责核对](条文补录2801.lean#L78) · [第 34 条 · 组织职责核对](条文补录2801.lean#L91) · [第 35 条 · 并列三项任务](条文补录1101.lean#L78) · [第 36 条 · 分句条件义务](条文补录601.lean#L79) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 38 条 · 条件许可行为](条文补录901.lean#L51) · [39](巴中市城市道路交通秩序管理条例.lean#L45) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 41 条 · 主体许可行为](条文补录901.lean#L64) · [第 42 条 · 周期办理](条文补录1201.lean#L78) · [第 43 条 · 主体许可行为](条文补录901.lean#L77) · [第 44 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 47 条 · 工作日数余量](条文补录001.lean#L198) · [第 48 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 49 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 50 条 · 责令事项及前提核对](条文补录14401.lean#L11) · [第 51 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 52 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 53 条 · 任一情形](条文补录001.lean#L212) · [第 54 条 · 责令事项核对](条文补录2601.lean#L12) · [第 55 条 · 罚款区间](数值规则.lean#L37) · [第 56 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 57 条 · 分句条件义务](条文补录601.lean#L92) · [58](巴中市城市道路交通秩序管理条例.lean#L59) · [第 59 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 60 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 61 条 · 何时开始施行](条文补录14402.lean#L14) |
| [巴中市城市饮用水水源保护条例](原文/巴中市城市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 村居委员会职责](条文补录701.lean#L14) · [第 7 条 · 义务](行为规范001.lean#L76) · [第 8 条 · 主体权利行使](条文补录901.lean#L90) · [第 9 条 · 层级履行核对](条文补录4701.lean#L58) · [第 10 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 12 条 · 标准规范核对](条文补录1401.lean#L104) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L51) · [14](巴中市城市饮用水水源保护条例.lean#L11) · [第 15 条 · 条件义务](条文补录401.lean#L210) · [第 16 条 · 层级履行核对](条文补录4701.lean#L73) · [17](巴中市城市饮用水水源保护条例.lean#L25) · [第 18 条 · 分项禁止](条文补录301.lean#L31) · [19](巴中市城市饮用水水源保护条例.lean#L51) · [第 20 条 · 组织职责核对](条文补录2801.lean#L104) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 22 条 · 条件义务](条文补录401.lean#L223) · [第 23 条 · 加强工作](条文补录1701.lean#L38) · [第 24 条 · 层级履行核对](条文补录4701.lean#L88) · [第 25 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L29) · [第 26 条 · 清单义务适用](条文补录2001.lean#L27) · [第 27 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L46) · [第 28 条 · 清单义务适用](条文补录2001.lean#L41) · [29](巴中市城市饮用水水源保护条例.lean#L73) · [第 30 条 · 办理程度核对](条文补录2501.lean#L26) · [第 31 条 · 直接负责事项](条文补录801.lean#L56) · [第 32 条 · 直接负责事项](条文补录801.lean#L71) · [第 33 条 · 清单义务适用](条文补录2001.lean#L55) · [第 34 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 35 条 · 组织职责核对](条文补录2801.lean#L117) · [第 36 条 · 条件义务](条文补录401.lean#L236) · [第 37 条 · 法律法规转致](条文补录1001.lean#L39) · [第 38 条 · 罚款区间](数值规则.lean#L53) · [第 39 条 · 任一情形](条文补录001.lean#L229) · [第 40 条 · 何时开始施行](条文补录14402.lean#L28) |
| [巴中市扬尘污染防治条例](原文/巴中市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 并列五项任务](条文补录1101.lean#L91) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L83) · [第 9 条 · 办理依据核对](条文补录3801.lean#L54) · [第 10 条 · 两项禁止](条文补录601.lean#L118) · [第 11 条 · 主体许可行为](条文补录901.lean#L103) · [12](巴中市扬尘污染防治条例.lean#L11) · [13](巴中市扬尘污染防治条例.lean#L23) · [第 14 条 · 义务](行为规范001.lean#L87) · [第 15 条 · 工作日数余量](条文补录001.lean#L248) · [第 16 条 · 义务](行为规范001.lean#L91) · [第 17 条 · 义务](行为规范001.lean#L95) · [第 18 条 · 义务](行为规范001.lean#L99) · [19](巴中市扬尘污染防治条例.lean#L35) · [第 20 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 21 条 · 清单义务适用](条文补录2001.lean#L69) · [第 22 条 · 义务和义务分句分别核对](条文补录10301.lean#L60) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 24 条 · 清单义务适用](条文补录2001.lean#L83) · [第 25 条 · 清单义务适用](条文补录2001.lean#L97) · [第 26 条 · 办理程度核对](条文补录2501.lean#L39) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 28 条 · 清单义务适用](条文补录2001.lean#L111) · [第 29 条 · 条件义务](条文补录401.lean#L249) · [第 30 条 · 层级履行核对](条文补录4701.lean#L103) · [第 31 条 · 义务和义务分句分别核对](条文补录10301.lean#L76) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 33 条 · 分句条件义务](条文补录601.lean#L131) · [第 34 条 · 法律法规转致](条文补录1001.lean#L52) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 36 条 · 罚款区间](条文补录001.lean#L263) · [第 37 条 · 罚款区间](条文补录001.lean#L277) · [第 38 条 · 罚款区间](条文补录001.lean#L290) · [第 39 条 · 罚款区间](条文补录001.lean#L303) · [第 40 条 · 罚款区间](条文补录001.lean#L321) · [第 41 条 · 罚款区间](数值规则.lean#L66) · [第 42 条 · 罚款区间](条文补录001.lean#L338) · [第 43 条 · 罚款区间](条文补录001.lean#L351) · [第 44 条 · 罚款区间](条文补录001.lean#L364) · [第 45 条 · 何时开始施行](条文补录14201.lean#L59) |
| [巴中市文明行为促进条例](原文/巴中市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L74) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 义务与禁止](条文补录601.lean#L144) · [7](巴中市文明行为促进条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L106) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [10](巴中市文明行为促进条例.lean#L24) · [11](巴中市文明行为促进条例.lean#L39) · [12](巴中市文明行为促进条例.lean#L56) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L30) · [第 14 条 · 办理程度核对](条文补录2501.lean#L52) · [15](巴中市文明行为促进条例.lean#L72) · [第 16 条 · 规定要求核对](条文补录1401.lean#L117) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [18](巴中市文明行为促进条例.lean#L86) · [19](巴中市文明行为促进条例.lean#L97) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 22 条 · 条件许可行为](条文补录901.lean#L116) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L83) · [24](巴中市文明行为促进条例.lean#L108) · [第 25 条 · 并列三项任务](条文补录1101.lean#L104) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 28 条 · 鼓励事项](条文补录1501.lean#L54) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 30 条 · 主体许可行为](条文补录901.lean#L129) · [31](巴中市文明行为促进条例.lean#L119) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 33 条 · 责任转致核对](条文补录3301.lean#L40) · [34](巴中市文明行为促进条例.lean#L131) · [第 35 条 · 罚款区间](数值规则.lean#L79) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [37](巴中市文明行为促进条例.lean#L148) |
| [巴中市烟花爆竹燃放管理条例](原文/巴中市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731) | 19 | [1](巴中市烟花爆竹燃放管理条例.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 村居委员会职责](条文补录701.lean#L40) · [第 4 条 · 指定主体实际经办的核对](条文补录15001.lean#L10) · [5](巴中市烟花爆竹燃放管理条例.lean#L54) · [6](巴中市烟花爆竹燃放管理条例.lean#L79) · [7](巴中市烟花爆竹燃放管理条例.lean#L120) · [第 8 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 9 条 · 分项禁止](条文补录301.lean#L91) · [第 10 条 · 分句条件义务](条文补录601.lean#L157) · [第 11 条 · 并列两项任务](条文补录1101.lean#L117) · [12](巴中市烟花爆竹燃放管理条例.lean#L22) · [第 13 条 · 罚款区间](条文补录001.lean#L379) · [第 14 条 · 罚款区间](数值规则.lean#L97) · [第 15 条 · 罚款区间](条文补录001.lean#L392) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 17 条 · 法律法规转致](条文补录1001.lean#L78) · [第 18 条 · 文内指定范围与参照适用](条文补录21301.lean#L25) · [19](巴中市烟花爆竹燃放管理条例.lean#L33) |
| [巴中市石窟保护条例](原文/巴中市石窟保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 义务](行为规范001.lean#L113) · [第 7 条 · 鼓励事项](条文补录1501.lean#L82) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 9 条 · 期限余量](数值规则.lean#L110) · [第 10 条 · 工作日数余量](条文补录001.lean#L406) · [第 11 条 · 规划方案核对](条文补录1401.lean#L130) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 13 条 · 登记备案要求](条文补录2401.lean#L63) · [第 14 条 · 规定要求核对](条文补录1401.lean#L143) · [第 15 条 · 协调关系核对](条文补录2701.lean#L25) · [第 16 条 · 禁止行为](条文补录001.lean#L420) · [第 17 条 · 禁止行为](条文补录001.lean#L437) · [18](巴中市石窟保护条例.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L262) · [20](巴中市石窟保护条例.lean#L25) · [第 21 条 · 单项禁止记录核对](条文补录14802.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L117) · [第 23 条 · 周期办理](条文补录1201.lean#L104) · [第 24 条 · 及时办理](条文补录1201.lean#L117) · [第 25 条 · 并列五项任务](条文补录1101.lean#L130) · [第 26 条 · 义务](行为规范001.lean#L121) · [第 27 条 · 鼓励事项](条文补录1501.lean#L96) · [第 28 条 · 条件义务](条文补录401.lean#L275) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 30 条 · 责任转致核对](条文补录3301.lean#L54) · [第 31 条 · 罚款区间](条文补录001.lean#L460) · [第 32 条 · 罚款区间](条文补录001.lean#L473) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 34 条 · 罚款区间](条文补录001.lean#L486) · [第 35 条 · 罚款区间](条文补录001.lean#L499) · [第 36 条 · 罚款区间](条文补录001.lean#L512) · [第 37 条 · 罚款区间](条文补录001.lean#L525) · [第 38 条 · 罚款区间](条文补录001.lean#L538) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 40 条 · 何时开始施行](条文补录14201.lean#L73) |
| [巴中市红军文物保护条例](原文/巴中市红军文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62) | 54 | [1](巴中市红军文物保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L113) · [3](巴中市红军文物保护条例.lean#L22) · [4](巴中市红军文物保护条例.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L128) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 9 条 · 制定文件](条文补录1601.lean#L155) · [第 10 条 · 会同办理](条文补录1201.lean#L130) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 12 条 · 组织职责核对](条文补录2801.lean#L156) · [第 13 条 · 组织实施主体](条文补录2201.lean#L25) · [第 14 条 · 层级履行核对](条文补录4701.lean#L118) · [第 15 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [16](巴中市红军文物保护条例.lean#L52) · [第 17 条 · 禁止行为](条文补录001.lean#L551) · [第 18 条 · 禁止行为](条文补录001.lean#L567) · [19](巴中市红军文物保护条例.lean#L63) · [第 20 条 · 规划方案核对](条文补录1401.lean#L156) · [第 21 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 22 条 · 逐年办理](条文补录1201.lean#L143) · [第 23 条 · 分项义务](条文补录301.lean#L129) · [第 24 条 · 制定文件](条文补录1601.lean#L181) · [第 25 条 · 分项义务](条文补录301.lean#L150) · [第 26 条 · 条件下的义务与禁止](条文补录601.lean#L170) · [第 27 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 29 条 · 日数余量](条文补录001.lean#L588) · [第 30 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 31 条 · 分句条件义务](条文补录601.lean#L183) · [第 32 条 · 标准规范核对](条文补录1401.lean#L169) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 35 条 · 层级履行核对](条文补录4701.lean#L133) · [第 36 条 · 阶段义务](条文补录501.lean#L106) · [第 37 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 38 条 · 加强工作](条文补录1701.lean#L51) · [第 39 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 40 条 · 阶段义务](条文补录501.lean#L119) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 42 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 43 条 · 分句条件义务](条文补录601.lean#L196) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 45 条 · 层级履行核对](条文补录4701.lean#L148) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 47 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 48 条 · 罚款上限](条文补录101.lean#L62) · [第 49 条 · 罚款区间](条文补录001.lean#L602) · [第 50 条 · 罚款区间](条文补录001.lean#L618) · [第 51 条 · 罚款区间](数值规则.lean#L123) · [第 52 条 · 罚款区间](条文补录001.lean#L634) · [第 53 条 · 任一情形](条文补录001.lean#L647) · [54](巴中市红军文物保护条例.lean#L74) |
| [巴中市优化涉企服务若干规定](原文/巴中市优化涉企服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 条件许可行为](条文补录901.lean#L25) · [第 6 条 · 并列行为核对](条文补录2301.lean#L68) · [第 7 条 · 日数余量](条文补录001.lean#L40) · [第 8 条 · 选项和禁令分句分别核对](条文补录10301.lean#L12) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 10 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 12 条 · 并列行为核对](条文补录2301.lean#L82) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 14 条 · 并列两项任务](条文补录1101.lean#L13) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 16 条 · 鼓励事项](条文补录1501.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 层级履行核对](条文补录4701.lean#L28) · [第 21 条 · 并列两项任务](条文补录1101.lean#L26) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 23 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [26](施行日期.lean#L1) |
