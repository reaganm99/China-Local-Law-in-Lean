# 遂宁市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 461 / 461 个可计条号，其中 451 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [遂宁市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8)

按索引 2024-08-05 公布版本，2024-08-05 施行。

> 第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](遂宁市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [遂宁市养老机构管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c)

索引公布日 2026-07-31，施行日 2026-10-01。

> 第十一条　养老机构发现入住老年人为传染病患者或者疑似传染病患者的，应当及时向所在地的疾病预防控制机构报告，并配合实施卫生处理、隔离等预防控制措施；发现入住老年人为疑似精神障碍患者的，应当及时通知其代理人，配合采取相应措施。

[第 11 条 · 疑似精神障碍情形下的代理人通知 · 查看 Lean 形式化](遂宁市养老机构管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疑似精神障碍情形下的代理人通知。发现入住老年人为疑似精神障碍患者时，应当及时通知其代理人。 -/
def noticeDutySatisfied (suspected timelyNotice : Bool) : Bool :=
  !suspected || timelyNotice

theorem suspicionRequiresAgentNotice (timelyNotice : Bool)
    (h : noticeDutySatisfied true timelyNotice = true) : timelyNotice = true := by
  simpa [noticeDutySatisfied] using h

example : noticeDutySatisfied true true = true := rfl
example : noticeDutySatisfied true false = false := rfl
```

</details>

> 第二十六条　本条例自2026年10月1日起施行。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [遂宁市城区农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66)

索引公布日 2022-12-06，施行日 2023-02-01。

> 第六条　市场监管部门是农贸市场管理协调机制的牵头部门，承担农贸市场监督管理的综合协调、考核评价等工作，负责对市场开办者、场内经营者进行登记注册，对农贸市场食品安全、交易秩序等进行监督管理。
> 商务部门负责制定农贸市场专项规划和建设规范，指导农贸市场建设和改造提升工作。
> 农业农村部门负责农贸市场动物防疫的监督管理，指导推进农贸市场活禽屠宰点建设。
> 卫生健康部门负责农贸市场病媒生物预防控制、传染病疫情防控的指导监督。
> 自然资源和规划部门负责将农贸市场建设统筹纳入国土空间规划，依法保障农贸市场建设用地。
> 公安机关、市容环境卫生、城管执法、住房城乡建设、生态环境、应急管理、消防救援等部门（机构）按照各自职责，做好农贸市场监督管理工作。

[第 6 条 · 市场监管部门牵头职责 · 查看 Lean 形式化](遂宁市城区农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场监管部门牵头职责。综合协调与考核评价均属牵头职责。 -/
def leadDepartmentWork (coordination evaluation : Bool) : Bool :=
  coordination && evaluation

theorem leadWorkIncludesEvaluation (coordination evaluation : Bool) (h : leadDepartmentWork coordination evaluation = true) :
    evaluation = true := by
  cases coordination <;> cases evaluation <;> simp [leadDepartmentWork] at *

example : leadDepartmentWork true true = true := rfl
example : leadDepartmentWork true false = false := rfl
```

</details>

> 第十五条　市场开办者应当制定农贸市场食品安全、市容环境卫生、公共安全、经营秩序、传染病疫情防控等经营管理制度，并配备具备相应能力的工作人员。

[第 15 条 · 市场开办者的管理制度和人员 · 查看 Lean 形式化](遂宁市城区农贸市场管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场开办者的管理制度和人员。开办者应制定所列经营管理制度并配备具备相应能力的工作人员。 -/
def operatorManagement (systemsEstablished qualifiedStaffAssigned : Bool) : Bool :=
  systemsEstablished && qualifiedStaffAssigned

theorem managementRequiresQualifiedStaff (systemsEstablished qualifiedStaffAssigned : Bool) (h : operatorManagement systemsEstablished qualifiedStaffAssigned = true) :
    qualifiedStaffAssigned = true := by
  cases systemsEstablished <;> cases qualifiedStaffAssigned <;> simp [operatorManagement] at *

example : operatorManagement true true = true := rfl
example : operatorManagement true false = false := rfl
```

</details>

> 第二十条　市场开办者应当配备传染病疫情防控相关设施设备，加强从业人员健康监测和风险排查，落实环境清洁、消毒、通风等措施。
> 发生传染病疫情时，市场开办者、场内经营者应当遵守疫情防控规定，服从辖区疫情防控管理，做好农贸市场内的疫情防控工作。

[第 20 条 · 疫情发生时的辖区管理 · 查看 Lean 形式化](遂宁市城区农贸市场管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疫情发生时的辖区管理。发生传染病疫情时，市场开办者和场内经营者均应服从辖区疫情防控管理。 -/
def localManagementSatisfied (outbreak operatorComplies vendorComplies : Bool) : Bool :=
  !outbreak || (operatorComplies && vendorComplies)

theorem outbreakRequiresBothPartiesToComply (operatorComplies vendorComplies : Bool)
    (h : localManagementSatisfied true operatorComplies vendorComplies = true) :
    operatorComplies = true ∧ vendorComplies = true := by
  cases operatorComplies <;> cases vendorComplies <;> simp [localManagementSatisfied] at *

example : localManagementSatisfied true true true = true := rfl
example : localManagementSatisfied true true false = false := rfl
```

</details>

### [遂宁市城区机动车公共停车场管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536)

索引公布日 2024-10-10，施行日 2025-01-01。

> 第二条　遂宁市城镇开发边界内以及市、县（市、区）人民政府确定实行城市化管理区域内的机动车公共停车场的规划、建设、使用和管理活动，适用本条例。
> 公共交通、道路客（货）运、危险物品运输等车辆专用的停车场，以及仅供本单位、本住宅区等特定对象停放车辆的专用停车场（站、泊位）的规划、建设、使用和管理等活动不适用本条例。

[第 2 条 · 停车场管理适用范围 · 查看 Lean 形式化](遂宁市城区机动车公共停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车场管理适用范围。仅覆盖城镇开发边界内或确定实行城市化管理的公共停车场，并排除专用停车场 -/
def dedicatedParkingExcludedRule (developmentBoundary urbanManagement publicParking dedicated : Bool) : Bool :=
  (developmentBoundary || urbanManagement) && publicParking && !dedicated

theorem dedicatedParkingExcluded (boundary urban publicParking : Bool) : dedicatedParkingExcludedRule boundary urban publicParking true = false := by
  simp [dedicatedParkingExcludedRule]

example : dedicatedParkingExcludedRule false true true false = true := by decide
example : dedicatedParkingExcludedRule true false true true = false := by decide
```

</details>

> 第九条　住房和城乡建设部门会同自然资源和规划、城管执法、公安机关交通管理等部门以及乡（镇）人民政府、街道办事处，可以在城市道路规划红线范围以外与建筑物、构筑物之间的开放式公共区域以及边角空地、高架桥下等场所设置临时公共停车场。
> 土地使用权人依法利用城市道路规划红线与建筑物、构筑物外缘之间共有或者独有的场地，或者待建土地、空闲厂区等设置临时公共停车场的，应当在设置前向所在地住房和城乡建设部门提出申请方案，由住房和城乡建设部门会同相关部门现场查勘并指导设置。
> 设置临时公共停车场不得违法占用绿化用地，不得占用消防通道或者妨碍消防设施使用，不得占用按照规划配建的专用设施用地，不得妨碍其他车辆、行人安全通行。

[第 9 条 · 土地使用权人设置临时场地 · 查看 Lean 形式化](遂宁市城区机动车公共停车场管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地使用权人设置临时场地。土地使用权人依法利用场地设置临时公共停车场前，应向所在地住房城乡建设部门提出申请方案 -/
def temporaryParkingApplicationRule (filedBeforeSetup atLocalHousingAuthority : Bool) : Bool :=
  filedBeforeSetup && atLocalHousingAuthority

theorem temporaryParkingApplication (filedBeforeSetup atLocalHousingAuthority : Bool) : temporaryParkingApplicationRule filedBeforeSetup atLocalHousingAuthority = true ↔ filedBeforeSetup = true ∧ atLocalHousingAuthority = true := by
  cases filedBeforeSetup <;> cases atLocalHousingAuthority <;> decide

example : temporaryParkingApplicationRule true true = true := by decide
example : temporaryParkingApplicationRule true false = false := by decide
```

</details>

> 第十一条　新建、改建、扩建大中型商场、车站、公交场站、学校、医院、农贸市场以及其他客流集中的公共场所，应当在规划用地范围内设置下客区，用于机动车临时停放、限时驶离。
> 公安机关交通管理部门可以根据交通条件，在客流集中的公共场所周边道路施划用于上下乘客的临时停放车位，标明临时停放时长。

[第 11 条 · 大中型等客流集中公共场所的建设 · 查看 Lean 形式化](遂宁市城区机动车公共停车场管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大中型等客流集中公共场所的建设。新改扩建所涵盖的客流集中场所须在规划用地内设置供临时停放、限时驶离的下客区 -/
def dropOffAreaRule (provided withinPlannedSite temporaryStops departureTimeLimit : Bool) : Bool :=
  provided && withinPlannedSite && temporaryStops && departureTimeLimit

theorem dropOffArea (provided withinPlannedSite temporaryStops departureTimeLimit : Bool) : dropOffAreaRule provided withinPlannedSite temporaryStops departureTimeLimit = true ↔ provided = true ∧ withinPlannedSite = true ∧ temporaryStops = true ∧ departureTimeLimit = true := by
  cases provided <;> cases withinPlannedSite <;> cases temporaryStops <;> cases departureTimeLimit <;> decide

example : dropOffAreaRule true true true true = true := by decide
example : dropOffAreaRule true true true false = false := by decide
```

</details>

### [遂宁市城市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
> 城市工业固体废物、医疗废物、危险废物、建筑垃圾、园林绿化垃圾、动物尸骸、市政污泥等，不属于生活垃圾，按照法律法规和其他有关规定进行管理。

[第 3 条 · 生活垃圾定义 · 查看 Lean 形式化](遂宁市城市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾定义。日常生活或其服务活动产生的固体废物，或依法视为生活垃圾的固体废物，排除另行管理的类别 -/
def excludedWasteRule (solid dailyLife dailyService deemed separate : Bool) : Bool :=
  solid && (dailyLife || dailyService || deemed) && !separate

theorem excludedWaste (solid dailyLife dailyService deemed : Bool) : excludedWasteRule solid dailyLife dailyService deemed true = false := by
  simp [excludedWasteRule]

example : excludedWasteRule true false false true false = true := by decide
example : excludedWasteRule true true false true true = false := by decide
```

</details>

> 第四条　本市生活垃圾分为以下四类：
> （一）可回收物，是指适宜回收和资源化利用的生活垃圾，包括废弃的塑料、金属、玻璃、织物、家具、电器电子产品等；
> （二）厨余垃圾，是指家庭、餐饮服务、农贸市场、超市等产生的易腐烂、含有有机质的生活垃圾，包括剩菜剩饭、食材废料、废弃油脂、瓜皮果核、腐肉和废弃的肉碎骨、畜禽内脏等；
> （三）有害垃圾，是指可能对生态环境或者人体健康造成有害影响、应当专门管理的生活垃圾，包括废弃的药品、消毒剂、荧光灯管、镍镉电池、氧化汞电池等；
> （四）其他垃圾，是指除可回收物、厨余垃圾和有害垃圾以外的其他生活垃圾，包括受污染的纸张、纸尿裤、餐巾纸和废弃的普通无汞电池及烟蒂、宠物粪便等。
> 市人民政府市容环境卫生部门应当发布生活垃圾的具体分类目录。

[第 4 条 · 生活垃圾分类目录 · 查看 Lean 形式化](遂宁市城市生活垃圾分类管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类目录。市人民政府市容环境卫生部门应发布生活垃圾具体分类目录 -/
def publishWasteCatalogueRule (citySanitationDepartment specificCatalogue published : Bool) : Bool :=
  citySanitationDepartment && specificCatalogue && published

theorem publishWasteCatalogue (citySanitationDepartment specificCatalogue published : Bool) : publishWasteCatalogueRule citySanitationDepartment specificCatalogue published = true ↔ citySanitationDepartment = true ∧ specificCatalogue = true ∧ published = true := by
  cases citySanitationDepartment <;> cases specificCatalogue <;> cases published <;> decide

example : publishWasteCatalogueRule true true true = true := by decide
example : publishWasteCatalogueRule true true false = false := by decide
```

</details>

> 第十七条　产生生活垃圾的单位和个人（以下简称投放人），应当按照管理责任人公示的时间、地点和方式分类投放生活垃圾，并遵守下列规定：
> （一）可回收物投放至可回收物收集容器、收集场所，或者交售给再生资源回收经营者。投放时尽量保持清洁干燥；
> （二）厨余垃圾投放至厨余垃圾收集容器。投放时不得混入餐具、塑料、木竹、玻璃、金属等不利于后续处理的杂物，家庭产生的厨余垃圾应当沥除液体；
> （三）有害垃圾投放至有害垃圾收集容器，或者交给有害垃圾回收站点。投放时保持完整，已破碎、易碎或者含有液体的有害垃圾，应当包裹封装后投放；
> （四）其他垃圾投放至其他垃圾收集容器；
> （五）废旧家具等大件生活垃圾和电器电子产品等，可以预约再生资源回收经营者上门回收，或者投放至指定的收集场所；
> （六）法律法规的其他规定。

[第 17 条 · 单位和个人投放生活垃圾 · 查看 Lean 形式化](遂宁市城市生活垃圾分类管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人投放生活垃圾。产生生活垃圾的投放人依管理责任人公示的时间、地点、方式分类投放 -/
def sortedDisposalRule (atPostedTime atPostedPlace followsPostedMethod sorted : Bool) : Bool :=
  atPostedTime && atPostedPlace && followsPostedMethod && sorted

theorem sortedDisposal (atPostedTime atPostedPlace followsPostedMethod sorted : Bool) : sortedDisposalRule atPostedTime atPostedPlace followsPostedMethod sorted = true ↔ atPostedTime = true ∧ atPostedPlace = true ∧ followsPostedMethod = true ∧ sorted = true := by
  cases atPostedTime <;> cases atPostedPlace <;> cases followsPostedMethod <;> cases sorted <;> decide

example : sortedDisposalRule true true true true = true := by decide
example : sortedDisposalRule true true true false = false := by decide
```

</details>

> 第二十二条　生活垃圾应当按照下列规定分类处理：
> （一）不得将已分类的生活垃圾混合处理；
> （二）可回收物交由再生资源回收利用企业处理；
> （三）厨余垃圾、有害垃圾按照规定进行资源化利用或者无害化处理；
> （四）其他垃圾采用焚烧发电等方式进行无害化处理；
> （五）处理单位及时治理生活垃圾处置设施排放的废气、残渣、污水、渗滤液、粉尘等污染物，定期向社会公开主要污染物排放数据及环境影响监测结果；
> （六）处理单位在管理台账中，如实记录每日处理的生活垃圾来源、类别、数量等情况；
> （七）法律法规的其他规定。

[第 22 条 · 分类处理与处理台账 · 查看 Lean 形式化](遂宁市城市生活垃圾分类管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类处理与处理台账。已分类生活垃圾不得混合处理；处理单位每日如实记录来源、类别、数量 -/
def sortedWasteTreatmentRule (keptSeparate dailyOriginRecorded dailyCategoryRecorded dailyQuantityRecorded : Bool) : Bool :=
  keptSeparate && dailyOriginRecorded && dailyCategoryRecorded && dailyQuantityRecorded

theorem sortedWasteTreatment (keptSeparate dailyOriginRecorded dailyCategoryRecorded dailyQuantityRecorded : Bool) : sortedWasteTreatmentRule keptSeparate dailyOriginRecorded dailyCategoryRecorded dailyQuantityRecorded = true ↔ keptSeparate = true ∧ dailyOriginRecorded = true ∧ dailyCategoryRecorded = true ∧ dailyQuantityRecorded = true := by
  cases keptSeparate <;> cases dailyOriginRecorded <;> cases dailyCategoryRecorded <;> cases dailyQuantityRecorded <;> decide

example : sortedWasteTreatmentRule true true true true = true := by decide
example : sortedWasteTreatmentRule true true true false = false := by decide
```

</details>

> 第三十四条　单位和个人发现违反生活垃圾分类规定的行为，有权劝阻和投诉举报。

[第 34 条 · 单位和个人劝阻及投诉举报 · 查看 Lean 形式化](遂宁市城市生活垃圾分类管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人劝阻及投诉举报。单位、个人发现违反分类规定的行为，有权劝阻和投诉举报 -/
def wasteReportingRightRule (observedViolation asksToDissuade asksToReport : Bool) : Bool :=
  observedViolation && (asksToDissuade || asksToReport)

theorem wasteReportingRight (report : Bool) : wasteReportingRightRule true true report = true := by
  decide +revert

example : wasteReportingRightRule true false true = true := by decide
example : wasteReportingRightRule false true true = false := by decide
```

</details>

### [遂宁市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十条　地下综合管廊应当同步配套消防、供水、供电、供气、照明、通信、监控与报警、通风、排水等设施。

[第 10 条 · 地下综合管廊的供水和排水配套 · 查看 Lean 形式化](遂宁市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下综合管廊的供水和排水配套。地下综合管廊应同步配套供水和排水设施。 -/
def utilityTunnelWaterFacilities (concurrentWaterSupply concurrentDrainage : Bool) : Bool :=
  concurrentWaterSupply && concurrentDrainage

theorem utilityTunnelRequiresDrainage (concurrentWaterSupply concurrentDrainage : Bool) (h : utilityTunnelWaterFacilities concurrentWaterSupply concurrentDrainage = true) :
    concurrentDrainage = true := by
  cases concurrentWaterSupply <;> cases concurrentDrainage <;> simp [utilityTunnelWaterFacilities] at *

example : utilityTunnelWaterFacilities true true = true := rfl
example : utilityTunnelWaterFacilities true false = false := rfl
```

</details>

> 第五十四条　公共汽车、巡游出租汽车、人力载客三轮车等车身应当简洁美观，不得使用反光等影响交通视线的材料，不得使用与交通标识标线混淆的色彩和图案，不得影响公众识别和乘坐。

[第 54 条 · 车身对公众识别和乘坐的影响 · 查看 Lean 形式化](遂宁市城市管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车身对公众识别和乘坐的影响。公共汽车等车身不得影响公众识别或乘坐。 -/
def bodyDesignAccess (preservesRecognition preservesAccess : Bool) : Bool :=
  preservesRecognition && preservesAccess

theorem bodyDesignMustPreserveAccess (preservesRecognition preservesAccess : Bool) (h : bodyDesignAccess preservesRecognition preservesAccess = true) :
    preservesAccess = true := by
  cases preservesRecognition <;> cases preservesAccess <;> simp [bodyDesignAccess] at *

example : bodyDesignAccess true true = true := rfl
example : bodyDesignAccess true false = false := rfl
```

</details>

> 第六十三条　已由城市管理综合行政执法部门相对集中行使的行政处罚权，原城市管理部门不再行使；继续行使的，其作出的行政处罚决定无效。原城市管理部门不得因行政处罚权的相对集中行使而改变或者放弃应当履行的行政管理和监督职责。

[第 63 条 · 相对集中实施行政处罚后的权限与职责 · 查看 Lean 形式化](遂宁市城市管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相对集中实施行政处罚后的权限与职责。原部门继续行使已集中的处罚权时决定无效，管理和监督职责仍应履行。 -/
def originalPenaltyPermitted (centralized : Bool) : Bool :=
  !centralized

def originalDepartmentComplies (centralized stillPunishes manages supervises : Bool) : Bool :=
  (!stillPunishes || originalPenaltyPermitted centralized) && manages && supervises

theorem centralizedPenaltyLeavesOversight :
    originalPenaltyPermitted true = false ∧
    originalDepartmentComplies true false true false = false := by
  decide

example : originalDepartmentComplies true false true true = true := rfl
example : originalDepartmentComplies true true true true = false := rfl
```

</details>

> 第七十二条　违反本条例第四十八条第一款规定，驾驶电动车未悬挂号牌、携带行驶证的，或者驾驶未经注册登记或者备案的电动车的，由公安机关交通管理部门责令改正，处警告或者五十元的罚款。

[第 72 条 · 未经登记或者备案驾驶电动车时的处理 · 查看 Lean 形式化](遂宁市城市管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经登记或者备案驾驶电动车时的处理。公安交管部门责令改正，并处警告或者五十元罚款。 -/
inductive Penalty where
  | warning
  | fine (amount : Nat)

def authorizedResponse (correctionOrdered : Bool) (penalty : Penalty) : Bool :=
  correctionOrdered && match penalty with
  | .warning => true
  | .fine amount => amount == 50

theorem differentFineExcluded (amount : Nat) (h : amount ≠ 50) :
    authorizedResponse true (.fine amount) = false := by
  simp [authorizedResponse, h]

example : authorizedResponse true (.fine 50) = true := rfl
example : authorizedResponse false .warning = false := rfl
```

</details>

### [遂宁市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c)

索引公布日 2020-10-12，施行日 2020-11-01。

> 第八条　积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。

[第 8 条 · 家庭美德的列举 · 查看 Lean 形式化](遂宁市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭美德的列举。勤俭持家、邻里互助均是本条列举的家庭美德。 -/
def familyVirtues (frugalHousekeeping neighborlyHelp : Bool) : Bool :=
  frugalHousekeeping && neighborlyHelp

theorem familyVirtuesIncludeNeighborlyHelp (frugalHousekeeping neighborlyHelp : Bool) (h : familyVirtues frugalHousekeeping neighborlyHelp = true) :
    neighborlyHelp = true := by
  cases frugalHousekeeping <;> cases neighborlyHelp <;> simp [familyVirtues] at *

example : familyVirtues true true = true := rfl
example : familyVirtues true false = false := rfl
```

</details>

> 第十三条　维护社区和谐，遵守下列规范：
> （一）爱护社区公共物业和其他公用设施设备；
> （二）文明饲养宠物，避免宠物影响环境卫生、惊扰他人；
> （三）规范有序停放车辆，电动车辆在指定位置充电；
> （四）保持公共通道畅通，不占用消防通道和公共区域；
> （五）其他维护社区和谐的文明行为规范。

[第 13 条 · 第三项车辆停放和充电 · 查看 Lean 形式化](遂宁市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项车辆停放和充电。应规范有序停放车辆，电动车辆应当在指定位置充电。 -/
def communityVehicleConduct (orderlyParking designatedCharging : Bool) : Bool :=
  orderlyParking && designatedCharging

theorem chargingRequiresDesignatedLocation (orderlyParking designatedCharging : Bool) (h : communityVehicleConduct orderlyParking designatedCharging = true) :
    designatedCharging = true := by
  cases orderlyParking <;> cases designatedCharging <;> simp [communityVehicleConduct] at *

example : communityVehicleConduct true true = true := rfl
example : communityVehicleConduct true false = false := rfl
```

</details>

### [遂宁市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第四条　海绵城市建设管理遵循生态优先、规划引领、政府引导、社会参与的原则。

[第 4 条 · 海绵城市建设管理原则 · 查看 Lean 形式化](遂宁市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市建设管理原则。建设管理遵循生态优先、规划引领、政府引导和社会参与原则 -/
def spongeCityPrinciplesRule (ecologicalPriority planningLeadership governmentGuidance publicParticipation : Bool) : Bool :=
  ecologicalPriority && planningLeadership && governmentGuidance && publicParticipation

theorem spongeCityPrinciples (ecologicalPriority planningLeadership governmentGuidance publicParticipation : Bool) : spongeCityPrinciplesRule ecologicalPriority planningLeadership governmentGuidance publicParticipation = true ↔ ecologicalPriority = true ∧ planningLeadership = true ∧ governmentGuidance = true ∧ publicParticipation = true := by
  cases ecologicalPriority <;> cases planningLeadership <;> cases governmentGuidance <;> cases publicParticipation <;> decide

example : spongeCityPrinciplesRule true true true true = true := by decide
example : spongeCityPrinciplesRule true true true false = false := by decide
```

</details>

> 第二十七条　禁止对市政道路、市政园林绿地、市政排水设施中的海绵城市设施实施下列危害行为：
> （一）向海绵城市设施倾倒厨余垃圾、渣土、施工泥浆、粪便等易堵塞物；
> （二）向海绵城市设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
> （三）损毁、穿凿或者擅自拆卸、移动、占压海绵城市设施；
> （四）其他危害海绵城市设施的行为。

[第 27 条 · 市政设施内海绵城市设施的保护 · 查看 Lean 形式化](遂宁市海绵城市建设管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政设施内海绵城市设施的保护。损毁、穿凿或擅自拆卸、移动、占压设施属于所列禁止行为 -/
inductive SpongeFacilityDamageKind where
  | damage
  | perforation
  | unauthorizedRemoval
  | unauthorizedMove
  | unauthorizedOccupation
  | routineInspection

def spongeFacilityDamageRule : SpongeFacilityDamageKind → Bool
  | .routineInspection => false
  | _ => true

theorem spongeFacilityDamage (kind : SpongeFacilityDamageKind) :
    spongeFacilityDamageRule kind = false ↔ kind = .routineInspection := by
  cases kind <;> simp [spongeFacilityDamageRule]

example : spongeFacilityDamageRule .unauthorizedMove = true := by decide
example : spongeFacilityDamageRule .routineInspection = false := by decide
```

</details>

> 第三十一条　建设项目的建设、勘察、设计、施工、监理、工程质量检测、施工图审查等单位违反本条例规定的行为，依照国家规定记入本市建筑市场信用监管系统。

[第 31 条 · 建筑市场信用监管系统记载 · 查看 Lean 形式化](遂宁市海绵城市建设管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑市场信用监管系统记载。建设项目相关单位违反本条例的行为依国家规定记入本市建筑市场信用监管系统 -/
def constructionCreditRecordRule (projectEntity violatedOrdinance recordedUnderNationalRules enteredInCitySystem : Bool) : Bool :=
  projectEntity && violatedOrdinance && recordedUnderNationalRules && enteredInCitySystem

theorem constructionCreditRecord (projectEntity violatedOrdinance recordedUnderNationalRules enteredInCitySystem : Bool) : constructionCreditRecordRule projectEntity violatedOrdinance recordedUnderNationalRules enteredInCitySystem = true ↔ projectEntity = true ∧ violatedOrdinance = true ∧ recordedUnderNationalRules = true ∧ enteredInCitySystem = true := by
  cases projectEntity <;> cases violatedOrdinance <;> cases recordedUnderNationalRules <;> cases enteredInCitySystem <;> decide

example : constructionCreditRecordRule true true true true = true := by decide
example : constructionCreditRecordRule true true true false = false := by decide
```

</details>

> 第三十四条　本条例所称海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，包括且不限于建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：
> （一）透水铺装、绿色屋顶、下沉式绿地、生物滞留设施（雨水花园、生物滞留池等）、渗透塘、渗井等滞蓄渗透设施；
> （二）湿塘、蓄水池、雨水罐等集蓄利用设施；
> （三）调节塘、调节池等调节设施；
> （四）植草沟、渗管、渗渠等转输设施；
> （五）植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨水湿地等净化设施。

[第 34 条 · 海绵城市设施的定义 · 查看 Lean 形式化](遂宁市海绵城市建设管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市设施的定义。以自然或人工模拟自然生态系统控制城市雨水径流的，符合设施定义所取特征 -/
def spongeFacilityDefinitionRule (natural simulated controlsRunoff : Bool) : Bool :=
  (natural || simulated) && controlsRunoff

theorem spongeFacilityDefinition (natural simulated : Bool) : spongeFacilityDefinitionRule natural simulated false = false := by
  simp [spongeFacilityDefinitionRule]

example : spongeFacilityDefinitionRule false true true = true := by decide
example : spongeFacilityDefinitionRule true true false = false := by decide
```

</details>

### [遂宁市观音湖保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第三条　观音湖保护范围东至黄荆壕堤、东区堤、广济堤堤脚，西至北固堤、城区堤、南强堤堤脚，南至过军渡电站枢纽大坝，北至唐家渡电航枢纽大坝。

[第 3 条 · 观音湖保护范围四至 · 查看 Lean 形式化](遂宁市观音湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 观音湖保护范围四至。以原文四至作为是否指认某一边界的依据 -/
inductive LakeLimit where
  | east | west | south | north
  deriving DecidableEq

def lakeLimit (side : LakeLimit) : String :=
  match side with
  | .east => "黄荆壕堤、东区堤、广济堤堤脚"
  | .west => "北固堤、城区堤、南强堤堤脚"
  | .south => "过军渡电站枢纽大坝"
  | .north => "唐家渡电航枢纽大坝"

theorem northSouthLimits :
    lakeLimit .south = "过军渡电站枢纽大坝" ∧
      lakeLimit .north = "唐家渡电航枢纽大坝" := by decide

example : lakeLimit .east = "黄荆壕堤、东区堤、广济堤堤脚" := by decide
example : lakeLimit .west ≠ "唐家渡电航枢纽大坝" := by decide
```

</details>

> 第四条　观音湖保护坚持科学规划、严格保护、合理利用、公众参与的原则。

[第 4 条 · 观音湖保护原则 · 查看 Lean 形式化](遂宁市观音湖保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 观音湖保护原则。保护须坚持科学规划、严格保护、合理利用、公众参与 -/
def lakeProtectionPrinciplesRule (scientificPlanning strictProtection reasonableUse publicParticipation : Bool) : Bool :=
  scientificPlanning && strictProtection && reasonableUse && publicParticipation

theorem lakeProtectionPrinciples (scientificPlanning strictProtection reasonableUse publicParticipation : Bool) : lakeProtectionPrinciplesRule scientificPlanning strictProtection reasonableUse publicParticipation = true ↔ scientificPlanning = true ∧ strictProtection = true ∧ reasonableUse = true ∧ publicParticipation = true := by
  cases scientificPlanning <;> cases strictProtection <;> cases reasonableUse <;> cases publicParticipation <;> decide

example : lakeProtectionPrinciplesRule true true true true = true := by decide
example : lakeProtectionPrinciplesRule true true true false = false := by decide
```

</details>

> 第十七条　在观音湖保护范围内新建、改建、扩建排污口，应当经过生态环境主管部门同意，并由生态环境主管部门对该建设项目的环境影响报告书进行审批。
> 禁止私设暗管，利用渗井、渗坑，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物。

[第 17 条 · 保护范围内排污口建设的审批条件 · 查看 Lean 形式化](遂宁市观音湖保护条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内排污口建设的审批条件。新建、改建、扩建排污口须经生态环境主管部门同意，且项目环境影响报告书须经该部门审批 -/
def outletEnvironmentalReviewRule (authorityConsent environmentalReportApproved : Bool) : Bool :=
  authorityConsent && environmentalReportApproved

theorem outletEnvironmentalReview (authorityConsent environmentalReportApproved : Bool) : outletEnvironmentalReviewRule authorityConsent environmentalReportApproved = true ↔ authorityConsent = true ∧ environmentalReportApproved = true := by
  cases authorityConsent <;> cases environmentalReportApproved <;> decide

example : outletEnvironmentalReviewRule true true = true := by decide
example : outletEnvironmentalReviewRule true false = false := by decide
```

</details>

> 第二十一条　禁止在观音湖保护范围内实施破坏植被、违法砍伐树木、违法猎捕和随意放生野生动物、随意引进外来物种等行为。

[第 21 条 · 保护范围内禁止行为 · 查看 Lean 形式化](遂宁市观音湖保护条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内禁止行为。观音湖保护范围内禁止破坏植被、违法砍伐和猎捕、随意放生野生动物、随意引进外来物种等行为。 -/
inductive LakeConduct where
  | vegetationDamage | unlawfulLogging | unlawfulHunting | arbitraryWildlifeRelease
  | arbitraryAlienSpeciesIntroduction | similarCoveredConduct | other
  deriving DecidableEq
def guanyinLakeConductBanned (withinProtectedArea : Bool) (conduct : LakeConduct) : Bool :=
  withinProtectedArea && (conduct != .other)
theorem guanyinLakeLoggingProhibitionIff (withinProtectedArea : Bool) :
    guanyinLakeConductBanned withinProtectedArea .unlawfulLogging = true ↔ withinProtectedArea = true := by
  cases withinProtectedArea <;> decide
example : guanyinLakeConductBanned true .vegetationDamage = true := by decide
example : guanyinLakeConductBanned false .vegetationDamage = false := by decide
```

</details>

> 第三十一条　本条例自2020年1月1日起施行。

[第 31 条 · 原文施行日起点 · 查看 Lean 形式化](遂宁市观音湖保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文施行日起点。以原文记载的2020年1月1日为起点 -/
def lakeCommencementRule (date : Nat) : Bool :=
  decide (20200101 ≤ date)

theorem lakeCommencementDay : lakeCommencementRule 20200101 = true := by decide

example : lakeCommencementRule 20200102 = true := by decide
example : lakeCommencementRule 20191231 = false := by decide
```

</details>

### [遂宁市集中式饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二十二条　禁止任何单位和个人擅自改变、破坏集中式饮用水水源保护标识标牌、隔离防护、监控、应急防护等设施。

[第 22 条 · 集中式饮用水水源保护标识标牌 · 查看 Lean 形式化](遂宁市集中式饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中式饮用水水源保护标识标牌。根据行为类别和是否擅自实施，判断本条关于标识标牌的禁止规则是否适用。 -/
inductive SignAction where
  | alter
  | damage
  | other
  deriving DecidableEq

def signProhibited (action : SignAction) (unauthorized : Bool) : Bool :=
  match action with
  | .alter | .damage => unauthorized
  | .other => false

theorem signProhibitionCriteria (action : SignAction) (unauthorized : Bool) :
    signProhibited action unauthorized = true ↔
      unauthorized = true ∧ (action = .alter ∨ action = .damage) := by
  cases action <;> cases unauthorized <;> decide

example : signProhibited .alter true = true := rfl
example : signProhibited .damage true = true := rfl
example : signProhibited .alter false = false := rfl
example : signProhibited .other true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [遂宁市人民代表大会及其常务委员会立法条例](原文/遂宁市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 直接负责事项](条文补录801.lean#L11) · [第 12 条 · 并列行为核对](条文补录2301.lean#L12) · [第 13 条 · 听取职责核对](条文补录2801.lean#L13) · [第 14 条 · 公示公开要求](条文补录2401.lean#L11) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 16 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 17 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 18 条 · 并列义务](条文补录401.lean#L15) · [第 19 条 · 并列行为核对](条文补录2301.lean#L26) · [第 20 条 · 并列行为核对](条文补录2301.lean#L40) · [第 21 条 · 条件义务](条文补录401.lean#L28) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 23 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 27 条 · 书面方式](条文补录1201.lean#L13) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 29 条 · 过半数](条文补录101.lean#L13) · [第 30 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 31 条 · 条件义务](条文补录401.lean#L41) · [第 32 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 35 条 · 明确事项核对](条文补录3001.lean#L12) · [第 36 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 38 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 39 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 40 条 · 条件义务](条文补录401.lean#L54) · [第 41 条 · 阶段义务](条文补录501.lean#L15) · [第 42 条 · 报告报送要求](条文补录2401.lean#L24) · [43](遂宁市人民代表大会及其常务委员会立法条例.lean#L13) · [第 44 条 · 文件送达要求](条文补录2401.lean#L37) · [第 45 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 46 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 47 条 · 可选决策程序](条文补录3101.lean#L68) · [第 48 条 · 过半数](条文补录101.lean#L26) · [第 49 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 50 条 · 可选办理方式](条文补录3101.lean#L82) · [第 51 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 52 条 · 日数余量](条文补录001.lean#L14) · [第 53 条 · 明确事项核对](条文补录3001.lean#L25) · [第 54 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 55 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 56 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 57 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 58 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 59 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L30) · [第 60 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 61 条 · 办理管理主体](条文补录2201.lean#L12) · [第 62 条 · 及时办理](条文补录1201.lean#L26) · [第 63 条 · 标准规范核对](条文补录1401.lean#L13) · [第 64 条 · 条件义务](条文补录401.lean#L67) · [第 65 条 · 条件义务](条文补录401.lean#L80) · [第 66 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 67 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 68 条 · 阶段义务](条文补录501.lean#L28) · [第 69 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 70 条 · 何时开始施行](条文补录14201.lean#L14) |
| [遂宁市养老机构管理条例](原文/遂宁市养老机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列四项任务](条文补录1101.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 义务与禁止](条文补录601.lean#L14) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [11](遂宁市养老机构管理条例.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 14 条 · 义务](行为规范001.lean#L24) · [第 15 条 · 义务](行为规范001.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L32) · [第 17 条 · 并列原则核对](条文补录1401.lean#L26) · [第 18 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 20 条 · 义务](行为规范001.lean#L36) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 22 条 · 并列依据核对](条文补录2301.lean#L54) · [第 23 条 · 责任转致核对](条文补录3301.lean#L12) · [第 24 条 · 罚款区间](条文补录001.lean#L27) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L13) · [26](施行日期.lean#L1) |
| [遂宁市城区农贸市场管理条例](原文/遂宁市城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 层级职责核对](条文补录4701.lean#L13) · [6](遂宁市城区农贸市场管理条例.lean#L11) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L43) · [第 9 条 · 义务](行为规范001.lean#L47) · [第 10 条 · 条件禁止](条文补录401.lean#L93) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 12 条 · 并列两项任务](条文补录1101.lean#L26) · [第 13 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 14 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [15](遂宁市城区农贸市场管理条例.lean#L31) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 18 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 19 条 · 清单义务适用](条文补录2001.lean#L13) · [20](遂宁市城区农贸市场管理条例.lean#L46) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 23 条 · 适用语境与履行义务](条文补录14801.lean#L11) · [第 24 条 · 普遍禁止](条文补录701.lean#L14) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 26 条 · 并列两项任务](条文补录1101.lean#L39) · [第 27 条 · 并列义务](条文补录401.lean#L106) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 29 条 · 罚款区间](数值规则.lean#L11) · [第 30 条 · 罚款区间](条文补录001.lean#L40) · [第 31 条 · 责任转致核对](条文补录3301.lean#L26) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 33 条 · 何时开始施行](条文补录14401.lean#L14) |
| [遂宁市城区机动车公共停车场管理条例](原文/遂宁市城区机动车公共停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [2](遂宁市城区机动车公共停车场管理条例.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L54) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L13) · [9](遂宁市城区机动车公共停车场管理条例.lean#L26) · [第 10 条 · 规定要求核对](条文补录1401.lean#L39) · [11](遂宁市城区机动车公共停车场管理条例.lean#L42) · [第 12 条 · 鼓励事项](条文补录1501.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L58) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 期限余量](数值规则.lean#L24) · [第 16 条 · 制定编制主体](条文补录2201.lean#L25) · [第 17 条 · 任一情形](条文补录001.lean#L53) · [第 18 条 · 分项义务](条文补录301.lean#L32) · [第 19 条 · 分项义务](条文补录301.lean#L55) · [第 20 条 · 分项禁止](条文补录301.lean#L77) · [第 21 条 · 罚款区间](条文补录001.lean#L69) · [第 22 条 · 罚款区间](条文补录001.lean#L82) · [第 23 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 24 条 · 何时开始施行](条文补录001.lean#L96) |
| [遂宁市城市生活垃圾分类管理条例](原文/遂宁市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 决定审批主体](条文补录2201.lean#L38) · [3](遂宁市城市生活垃圾分类管理条例.lean#L11) · [4](遂宁市城市生活垃圾分类管理条例.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 7 条 · 直接负责事项](条文补录801.lean#L56) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 义务](行为规范001.lean#L65) · [第 10 条 · 依规办理核对](条文补录3801.lean#L12) · [第 11 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L119) · [第 13 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L69) · [第 15 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L73) · [17](遂宁市城市生活垃圾分类管理条例.lean#L45) · [第 18 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 19 条 · 分项义务](条文补录301.lean#L98) · [第 20 条 · 阶段义务](条文补录501.lean#L41) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L12) · [22](遂宁市城市生活垃圾分类管理条例.lean#L65) · [第 23 条 · 分句条件义务](条文补录601.lean#L40) · [第 24 条 · 并列两项任务](条文补录1101.lean#L52) · [第 25 条 · 义务](行为规范001.lean#L77) · [第 26 条 · 清单义务适用](条文补录2001.lean#L27) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 30 条 · 义务](行为规范001.lean#L81) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 33 条 · 义务](行为规范001.lean#L85) · [34](遂宁市城市生活垃圾分类管理条例.lean#L86) · [第 35 条 · 责任转致核对](条文补录3301.lean#L54) · [第 36 条 · 罚款区间](条文补录001.lean#L109) · [第 37 条 · 罚款区间](数值规则.lean#L45) · [第 38 条 · 罚款区间](条文补录001.lean#L122) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 40 条 · 何时开始施行](条文补录14201.lean#L31) |
| [遂宁市城市管理条例](原文/遂宁市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L92) · [第 8 条 · 并列义务](条文补录401.lean#L132) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [10](遂宁市城市管理条例.lean#L11) · [第 11 条 · 分项义务](条文补录301.lean#L121) · [第 12 条 · 鼓励事项](条文补录1501.lean#L26) · [第 13 条 · 分项禁止](条文补录301.lean#L139) · [第 14 条 · 禁止](行为规范001.lean#L96) · [第 15 条 · 分项义务](条文补录301.lean#L160) · [第 16 条 · 禁止行为](条文补录001.lean#L138) · [第 17 条 · 义务](行为规范001.lean#L100) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 19 条 · 加强工作](条文补录1701.lean#L12) · [第 20 条 · 分项义务](条文补录301.lean#L183) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 22 条 · 编制文件](条文补录1601.lean#L90) · [第 23 条 · 分句条件义务](条文补录601.lean#L53) · [第 24 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 25 条 · 加强工作](条文补录1701.lean#L25) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 27 条 · 义务](行为规范001.lean#L104) · [第 28 条 · 标准规范核对](条文补录1401.lean#L52) · [第 29 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 30 条 · 分项义务](条文补录301.lean#L203) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 32 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 33 条 · 直接负责事项](条文补录801.lean#L86) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 35 条 · 逐项权限核对](条文补录4301.lean#L12) · [第 36 条 · 工作日数余量](条文补录001.lean#L155) · [第 37 条 · 条件义务](条文补录401.lean#L145) · [第 38 条 · 义务](行为规范001.lean#L108) · [第 39 条 · 禁止行为](条文补录001.lean#L170) · [第 40 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 41 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 42 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 44 条 · 制定编制主体](条文补录2201.lean#L51) · [第 45 条 · 直接负责事项](条文补录801.lean#L101) · [第 46 条 · 决定审批主体](条文补录2201.lean#L64) · [第 47 条 · 期限余量](数值规则.lean#L58) · [第 48 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 49 条 · 分项义务](条文补录301.lean#L224) · [第 50 条 · 两项禁止](条文补录601.lean#L66) · [第 51 条 · 条件禁止](条文补录401.lean#L158) · [第 52 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 53 条 · 普遍禁止](条文补录701.lean#L53) · [54](遂宁市城市管理条例.lean#L26) · [第 55 条 · 禁止行为](条文补录001.lean#L190) · [第 56 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 57 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 58 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 59 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 60 条 · 阶段义务](条文补录501.lean#L54) · [第 61 条 · 条件义务](条文补录401.lean#L171) · [第 62 条 · 主体许可行为](条文补录901.lean#L25) · [63](遂宁市城市管理条例.lean#L41) · [第 64 条 · 义务](行为规范001.lean#L112) · [第 65 条 · 义务](行为规范001.lean#L116) · [第 66 条 · 阶段义务](条文补录501.lean#L67) · [第 67 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 68 条 · 罚款区间](条文补录001.lean#L212) · [第 69 条 · 罚款区间](条文补录001.lean#L225) · [第 70 条 · 罚款区间](条文补录001.lean#L238) · [第 71 条 · 罚款区间](条文补录001.lean#L251) · [72](遂宁市城市管理条例.lean#L60) · [第 73 条 · 罚款区间](条文补录001.lean#L264) · [第 74 条 · 罚款区间](条文补录001.lean#L277) · [第 75 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 76 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 77 条 · 何时开始施行](条文补录14401.lean#L28) |
| [遂宁市文明行为促进条例](原文/遂宁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L41) · [第 5 条 · 村居委员会职责](条文补录701.lean#L66) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [8](遂宁市文明行为促进条例.lean#L11) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [13](遂宁市文明行为促进条例.lean#L26) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 16 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 21 条 · 层级履行核对](条文补录4701.lean#L43) · [第 22 条 · 层级履行核对](条文补录4701.lean#L58) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 24 条 · 制定文件](条文补录1601.lean#L155) · [第 25 条 · 义务](行为规范001.lean#L123) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 28 条 · 主体许可行为](条文补录901.lean#L38) · [第 29 条 · 分句条件义务](条文补录601.lean#L79) · [第 30 条 · 义务](行为规范001.lean#L127) · [第 31 条 · 制定编制主体](条文补录2201.lean#L77) · [第 32 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 33 条 · 责任转致核对](条文补录3301.lean#L82) · [第 34 条 · 罚款区间](条文补录001.lean#L290) · [第 35 条 · 罚款区间](条文补录001.lean#L304) · [第 36 条 · 罚款区间](条文补录001.lean#L319) · [第 37 条 · 罚款区间](数值规则.lean#L74) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 39 条 · 何时开始施行](条文补录14401.lean#L42) |
| [遂宁市海绵城市建设管理条例](原文/遂宁市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [4](遂宁市海绵城市建设管理条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 6 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 7 条 · 直接负责事项](条文补录801.lean#L116) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 义务限定核对·用途限定](条文补录10001.lean#L12) · [第 10 条 · 明确事项核对](条文补录3001.lean#L38) · [第 11 条 · 义务](行为规范001.lean#L134) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 16 条 · 义务与禁止](条文补录601.lean#L92) · [第 17 条 · 逐项分工核对](条文补录4301.lean#L28) · [第 18 条 · 逐项分工核对](条文补录4301.lean#L44) · [第 19 条 · 职责分工事项](条文补录801.lean#L131) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 21 条 · 条件义务](条文补录401.lean#L184) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 23 条 · 义务](行为规范001.lean#L138) · [第 24 条 · 义务](行为规范001.lean#L142) · [第 25 条 · 并列行为核对](条文补录2301.lean#L68) · [第 26 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [27](遂宁市海绵城市建设管理条例.lean#L25) · [第 28 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 29 条 · 罚款区间](数值规则.lean#L87) · [第 30 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [31](遂宁市海绵城市建设管理条例.lean#L53) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 33 条 · 责任转致核对](条文补录3301.lean#L96) · [34](遂宁市海绵城市建设管理条例.lean#L67) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 36 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 37 条 · 何时开始施行](条文补录14201.lean#L45) |
| [遂宁市观音湖保护条例](原文/遂宁市观音湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L124) · [3](遂宁市观音湖保护条例.lean#L11) · [4](遂宁市观音湖保护条例.lean#L34) · [第 5 条 · 义务](行为规范001.lean#L160) · [第 6 条 · 分项义务](条文补录301.lean#L292) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 8 条 · 可选办理方式](条文补录3101.lean#L96) · [第 9 条 · 义务](行为规范001.lean#L164) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 11 条 · 并列行为核对](条文补录2301.lean#L82) · [第 12 条 · 条件义务](条文补录401.lean#L288) · [第 13 条 · 规定要求核对](条文补录1401.lean#L91) · [第 14 条 · 阶段义务](条文补录501.lean#L80) · [第 15 条 · 阶段义务](条文补录501.lean#L93) · [第 16 条 · 并列行为核对](条文补录2301.lean#L96) · [17](遂宁市观音湖保护条例.lean#L48) · [第 18 条 · 条件义务](条文补录401.lean#L301) · [第 19 条 · 义务](行为规范001.lean#L168) · [第 20 条 · 未经批准等前提的核验](条文补录29201.lean#L8) · [21](遂宁市观音湖保护条例.lean#L86) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 24 条 · 规定要求核对](条文补录1401.lean#L104) · [第 25 条 · 禁止行为](条文补录001.lean#L487) · [第 26 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 27 条 · 责任转致核对](条文补录3301.lean#L138) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 29 条 · 责令事项核对](条文补录2601.lean#L12) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L78) · [31](遂宁市观音湖保护条例.lean#L63) |
| [遂宁市集中式饮用水水源保护条例](原文/遂宁市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L152) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 5 条 · 分项义务](条文补录301.lean#L314) · [第 6 条 · 义务](行为规范001.lean#L175) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 层级履行核对](条文补录4701.lean#L73) · [第 9 条 · 会同办理](条文补录1201.lean#L65) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 12 条 · 组织实施主体](条文补录2201.lean#L116) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 14 条 · 加强工作](条文补录1701.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L179) · [第 16 条 · 加强工作](条文补录1701.lean#L51) · [第 17 条 · 阶段禁止](条文补录501.lean#L106) · [第 18 条 · 组织职责核对](条文补录2801.lean#L39) · [第 19 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 20 条 · 分项义务](条文补录301.lean#L333) · [第 21 条 · 分项义务](条文补录301.lean#L357) · [22](遂宁市集中式饮用水水源保护条例.lean#L11) · [第 23 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 24 条 · 分项义务](条文补录301.lean#L378) · [第 25 条 · 职责分工事项](条文补录801.lean#L176) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 27 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 29 条 · 并列三项任务](条文补录1101.lean#L78) · [第 30 条 · 法律法规转致](条文补录1001.lean#L91) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 32 条 · 罚款区间](数值规则.lean#L117) · [第 33 条 · 罚款区间](条文补录001.lean#L506) · [第 34 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 35 条 · 可选申请及提议](条文补录3101.lean#L110) · [第 36 条 · 何时开始施行](条文补录14201.lean#L59) |
| [遂宁市物业管理条例](原文/遂宁市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 并列义务](条文补录401.lean#L197) · [第 5 条 · 分项义务](条文补录301.lean#L244) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 分项义务](条文补录301.lean#L267) · [第 8 条 · 义务](行为规范001.lean#L149) · [第 9 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 10 条 · 条件义务](条文补录401.lean#L210) · [第 11 条 · 期限余量](数值规则.lean#L103) · [第 12 条 · 工作日数余量](条文补录001.lean#L333) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 14 条 · 组织实施主体](条文补录2201.lean#L90) · [第 15 条 · 日数余量](条文补录001.lean#L347) · [第 16 条 · 数量下限](条文补录101.lean#L39) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 18 条 · 普遍禁止](条文补录701.lean#L79) · [第 19 条 · 日数余量](条文补录001.lean#L362) · [第 20 条 · 数量下限](条文补录101.lean#L51) · [第 21 条 · 直接负责事项](条文补录801.lean#L161) · [第 22 条 · 日数余量](条文补录001.lean#L377) · [第 23 条 · 数量上限](条文补录101.lean#L63) · [第 24 条 · 日数余量](条文补录001.lean#L396) · [第 25 条 · 明确事项核对](条文补录3001.lean#L51) · [第 26 条 · 日数余量](条文补录001.lean#L410) · [第 27 条 · 如实提供](条文补录1201.lean#L52) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 29 条 · 并列义务](条文补录401.lean#L223) · [第 30 条 · 条件义务](条文补录401.lean#L236) · [第 31 条 · 义务](行为规范001.lean#L153) · [第 32 条 · 在字限定与同案行为核对](条文补录8101.lean#L56) · [第 33 条 · 并列两项任务](条文补录1101.lean#L65) · [第 34 条 · 规定要求核对](条文补录1401.lean#L78) · [第 35 条 · 分句条件义务](条文补录601.lean#L131) · [第 36 条 · 条件义务](条文补录401.lean#L249) · [第 37 条 · 并列义务](条文补录401.lean#L262) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 39 条 · 数量下限](条文补录101.lean#L75) · [第 40 条 · 数量上限](条文补录101.lean#L87) · [第 41 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 42 条 · 条件义务](条文补录401.lean#L275) · [第 43 条 · 制定编制主体](条文补录2201.lean#L103) · [第 44 条 · 依规办理核对](条文补录3801.lean#L26) · [第 45 条 · 罚款区间](条文补录001.lean#L425) · [第 46 条 · 罚款区间](条文补录001.lean#L440) · [第 47 条 · 罚款区间](条文补录001.lean#L458) · [第 48 条 · 何时开始施行](条文补录001.lean#L474) |
