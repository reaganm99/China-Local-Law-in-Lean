# 酒泉市地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 10 件**　共归档 10 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 417 / 417 个可计条号，其中 407 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [酒泉市人民代表大会及其常务委员会立法程序规则](https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294)

按索引 2024-08-13 公布版本，2024-08-13 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式提出，由常务委员会工作机构负责收集、整理。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](酒泉市人民代表大会及其常务委员会立法程序规则.lean#L13)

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

> 第六十八条　市人民代表大会及其常务委员会制定的地方性法规的修改和废止程序，适用本规则第三章、第四章的规定。

[第 68 条 · 地方性法规修改废止的程序准据 · 查看 Lean 形式化](酒泉市人民代表大会及其常务委员会立法程序规则.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规修改废止的程序准据。市人大及常委会制定的地方性法规，修改废止适用本规则第三章第四章 -/
def regulationAmendmentRepealProcedure (madeByMunicipalCongressOrStandingCommittee localRegulation amendment repeal : Bool) : Bool :=
  madeByMunicipalCongressOrStandingCommittee && localRegulation && (amendment || repeal)

theorem regulationAmendmentRepealProcedureBoundary :
    regulationAmendmentRepealProcedure true true true true = true ∧ regulationAmendmentRepealProcedure true false true true = false := by decide

example : regulationAmendmentRepealProcedure true true true true = true := by decide
example : regulationAmendmentRepealProcedure true false true true = false := by decide
```

</details>

### [酒泉市农田防护林保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a)

索引公布日 2025-10-13，施行日 2026-01-01。

> 第三条　农田防护林建设、管理和保护遵循政府主导、社会参与、统一规划、科学管理、严格保护的原则。

[第 3 条 · 防护林管理原则 · 查看 Lean 形式化](酒泉市农田防护林保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防护林管理原则。建设、管理和保护须遵循政府主导、社会参与、统一规划、科学管理、严格保护。 -/
def socialParticipationRequiredRule (government participation unified scientific strict : Bool) : Bool :=
  government && participation && unified && scientific && strict

theorem socialParticipationRequired : socialParticipationRequiredRule true false true true true = false := by
  decide

example : socialParticipationRequiredRule true true true true true = true := by decide
example : socialParticipationRequiredRule true true false true true = false := by decide
```

</details>

> 第五条　市、县（市、区）人民政府统一领导本行政区域内农田防护林规划、建设、管理和保护工作，将农田防护林规划、建设、管理和保护工作纳入国民经济和社会发展规划及年度计划，所需经费列入本级财政预算。
> 农田防护林建设、管理和保护工作，实行属地管理，纳入发展目标责任考核和林长制考核体系。

[第 5 条 · 市县政府计划预算和考核 · 查看 Lean 形式化](酒泉市农田防护林保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府计划预算和考核。工作须纳入发展规划和年度计划，经费列入本级预算，并纳入两项考核。 -/
def budgetRequiredRule (plan annual budget targetReview forestChiefReview : Bool) : Bool :=
  plan && annual && budget && targetReview && forestChiefReview

theorem budgetRequired : budgetRequiredRule true true false true true = false := by
  decide

example : budgetRequiredRule true true true true true = true := by decide
example : budgetRequiredRule true true true true false = false := by decide
```

</details>

> 第七条　乡镇人民政府严格落实属地管理职责，履行农田防护林管理和保护责任。
> 村（居）民委员会协助做好农田防护林灌溉、病虫害防治、巡护等相关工作。加强宣传教育，引导村民自觉参与农田防护林建设和保护。

[第 7 条 · 基层职责分工 · 查看 Lean 形式化](酒泉市农田防护林保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层职责分工。乡镇政府履行属地管理和保护责任，村居委员会承担协助和宣传引导工作。 -/
def villageCommitteeAssistsRule (township assistanceRole : Bool) : Bool :=
  township != assistanceRole

theorem villageCommitteeAssists : villageCommitteeAssistsRule false true = true := by
  decide

example : villageCommitteeAssistsRule true false = true := by decide
example : villageCommitteeAssistsRule false false = false := by decide
```

</details>

> 第十条　农田防护林规划建设应当坚持为农业生产服务，遵循因害设防、因地制宜、节约用地的原则，充分利用农村道路、沟渠、田坎等现有空间新建和完善农田林网。现有空间不足的，在符合国土空间规划等有关规划和用途管制的前提下，可以通过适当调整土地利用类型和优化用地布局，合理规划建设农田防护林，而且应当符合农田防护林建设相关标准，尽量少占耕地、避让永久基本农田，防止或者避免挤占耕地空间、影响农作物播种面积。

[第 10 条 · 现有空间不足时的调整条件 · 查看 Lean 形式化](酒泉市农田防护林保护条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现有空间不足时的调整条件。在现有空间不足时，调整土地利用和布局以建设防护林须符合相关规划、用途管制和建设标准。 -/
def landUseControlsRequiredRule (insufficient planning useControls standards : Bool) : Bool :=
  insufficient && planning && useControls && standards

theorem landUseControlsRequired : landUseControlsRequiredRule true true false true = false := by
  decide

example : landUseControlsRequiredRule true true true true = true := by decide
example : landUseControlsRequiredRule false true true true = false := by decide
```

</details>

> 第十四条　农田防护林建设应当优先使用抗逆性强的乡土树种和林木良种，注重优化树种结构和配置模式，因地制宜合理布局林带的走向、间距和宽度。农田防护林栽植应当达到相关技术规程规定的标准。
> 引进林木种苗应当依照有关法律法规。不得引进危害生物安全的外来树种，不得使用未经检疫、带有病虫害的林木种苗以及其他不符合质量标准的苗木。

[第 14 条 · 栽植技术规程 · 查看 Lean 形式化](酒泉市农田防护林保护条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 栽植技术规程。防护林栽植须达到相关技术规程标准。 -/
def plantingStandardRequiredRule (sensibleLayout meetsPlantingStandard : Bool) : Bool :=
  sensibleLayout && meetsPlantingStandard

theorem plantingStandardRequired : plantingStandardRequiredRule true false = false := by
  decide

example : plantingStandardRequiredRule true true = true := by decide
example : plantingStandardRequiredRule false true = false := by decide
```

</details>

> 第二十一条　市、县（市、区）人民政府根据生态保护需要，可以划定农田防护林禁伐的范围和期限，并向社会公布。
> 禁伐期内，除更新改造、有害生物防治、应对自然灾害、土地整治项目、重大工程建设和科学研究外，一律禁止采伐农田防护林。

[第 21 条 · 禁伐公布和期限 · 查看 Lean 形式化](酒泉市农田防护林保护条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁伐公布和期限。市县政府可以因生态保护需要划定禁伐范围和期限，并向社会公布。 -/
def publicationRequiredRule (scopeSet durationSet published : Bool) : Bool :=
  scopeSet && durationSet && published

theorem publicationRequired : publicationRequiredRule true true false = false := by
  decide

example : publicationRequiredRule true true true = true := by decide
example : publicationRequiredRule true false true = false := by decide
```

</details>

> 第二十七条　违反本条例规定，依法应当给予处罚的，依照有关法律、法规。

[第 27 条 · 处罚依据 · 查看 Lean 形式化](酒泉市农田防护林保护条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚依据。违反条例且依法应处罚的，依照有关法律法规处理。 -/
def penaltyBasisRequiredRule (violation legallyPunishable : Bool) : Bool :=
  violation && legallyPunishable

theorem penaltyBasisRequired : penaltyBasisRequiredRule true false = false := by
  decide

example : penaltyBasisRequiredRule true true = true := by decide
example : penaltyBasisRequiredRule false true = false := by decide
```

</details>

> 第二十九条　本条例自2026年1月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [酒泉市城市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第十四条　属于下列情形的，不需要办理建筑垃圾排放许可：
> （一）因抢险、救灾等特殊情况需要紧急施工的；
> （二）市政零星施工、维修的；
> （三）单位零星施工或者个人居住房屋装饰装修、维修的；
> （四）依法不需要办理施工许可证的限额小型工程、文物保护建筑工程等施工的。

[第 14 条 · 建筑垃圾排放许可豁免 · 查看 Lean 形式化](酒泉市城市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾排放许可豁免。将抢险救灾等紧急施工、市政零星施工维修、单位零星施工或个人居住房屋装修维修、依法免施工许可证的所列工程分别作为豁免条件 -/
def wasteDischargePermitExempt (emergency municipalMinor unitOrHomeMinor legallyPermitFreeWork : Bool) : Bool :=
  emergency || municipalMinor || unitOrHomeMinor || legallyPermitFreeWork

theorem municipalMinorWorksAreExempt (emergency unitOrHomeMinor legallyPermitFreeWork : Bool) :
    wasteDischargePermitExempt emergency true unitOrHomeMinor legallyPermitFreeWork = true := by
  simp [wasteDischargePermitExempt]

example : wasteDischargePermitExempt false false false true = true := by decide
example : wasteDischargePermitExempt false false false false = false := by decide
```

</details>

> 第十七条　单位零星施工或者个人居住房屋装饰装修、维修以及依法不需要办理施工许可证的限额小型工程、文物保护建筑工程等施工排放建筑垃圾的，业主或者施工单位应当实行袋装化收集或者采取其他防撒漏措施，并自行清运至住房和城乡建设主管部门指定的建筑垃圾堆放点；未能自行清运的，按照下列规定处置：
> （一）实行物业管理的，委托物业服务企业或者其他管理人通过取得建筑垃圾运输经营资格的运输企业或者个人处置；
> （二）未实行物业管理的，委托环境卫生专业服务单位或者取得建筑垃圾运输经营资格的运输企业、个人处置。
> 按前款规定处置建筑垃圾所产生的费用由排放建筑垃圾的单位或者个人承担。

[第 17 条 · 所列工程不能自行清运时的委托处置方式 · 查看 Lean 形式化](酒泉市城市建筑垃圾管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列工程不能自行清运时的委托处置方式。有物业管理时委托物业服务企业或管理人经有资格运输方处置，无物业管理时可委托环卫专业单位或有资格运输方 -/
def delegatedWasteDisposal (propertyManaged throughProperty qualifiedCarrier directSanitation directQualifiedCarrier : Bool) : Bool :=
  if propertyManaged then throughProperty && qualifiedCarrier
  else directSanitation || directQualifiedCarrier

theorem managedSiteRequiresPropertyRoute (throughProperty qualifiedCarrier sanitation carrier : Bool) :
    delegatedWasteDisposal true throughProperty qualifiedCarrier sanitation carrier =
      (throughProperty && qualifiedCarrier) := by rfl

example : delegatedWasteDisposal false false false true false = true := by decide
example : delegatedWasteDisposal true true false true true = false := by decide
```

</details>

> 第十九条　承运建筑垃圾的运输车辆，需要在限制、禁止通行的区域或者路段通行、停靠的，应当在实施运输前，持建筑垃圾运输合同和运输申报表向建筑垃圾运出地的交通综合执法部门申请办理通行证件。

[第 19 条 · 建筑垃圾运输车辆进入限制或禁止通行区域路段的通行证申请 · 查看 Lean 形式化](酒泉市城市建筑垃圾管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾运输车辆进入限制或禁止通行区域路段的通行证申请。运输前向运出地交通综合执法部门申请时须持运输合同与运输申报表 -/
def restrictedTransportApplication (beforeTransport departureEnforcementAgency contract declarationForm : Bool) : Bool :=
  beforeTransport && departureEnforcementAgency && contract && declarationForm

theorem restrictedTransportNeedsDeclaration (beforeTransport agency contract : Bool) :
    restrictedTransportApplication beforeTransport agency contract false = false := by
  simp [restrictedTransportApplication]

example : restrictedTransportApplication true true true true = true := by decide
example : restrictedTransportApplication false true true true = false := by decide
```

</details>

### [酒泉市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第二条　本条例适用于本市行政区域内建设工程施工，装饰装修施工，绿化工程施工，道路清扫保洁，物料贮存、装卸与运输，矿产资源开发利用和生态环境恢复治理，草原、荒漠戈壁区建设等活动以及裸露土地（除耕地外）产生的环境空气颗粒物对大气造成的扬尘污染防治及其监督管理活动。

[第 2 条 · 裸露土地扬尘 · 查看 Lean 形式化](酒泉市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 裸露土地扬尘。市域内裸露土地导致的扬尘纳入适用范围，耕地除外。 -/
def croplandExcludedRule (inCity bare cropland dust : Bool) : Bool :=
  inCity && bare && !cropland && dust

theorem croplandExcluded : croplandExcludedRule true true true true = false := by
  decide

example : croplandExcludedRule true true false true = true := by decide
example : croplandExcludedRule false true false true = false := by decide
```

</details>

> 第八条　市人民政府生态环境主管部门及其派出机构分别对市、县（市、区）扬尘污染防治实施统一监督管理；负责协调和督促有关主管部门履行行业监督管理职责。
> 市、县（市、区）人民政府其他有关主管部门在各自职责范围内，重点履行以下扬尘污染防治监督管理职责：
> （一）住房和城乡建设主管部门负责房屋建筑及其附属设施建设工程施工，市政工程施工，建（构）筑物拆除工程施工，物料堆放，城市绿化工程施工，城市道路清扫保洁，以及生活垃圾、建筑垃圾排放、运输、消纳等扬尘污染防治的监督管理。
> （二）城市管理和综合执法部门负责城市规划区内违法建（构）筑物拆除工程施工，装饰装修施工，以及煤炭、渣土、砂石、土方、灰浆等散装、流体物料运输过程中扬尘污染防治的监督管理。
> （三）自然资源主管部门负责城市规划区内储备土地，未确定建设单位的建设用地等扬尘污染防治的监督管理。
> （四）交通运输主管部门负责除市政工程以外的交通基础设施建设工程施工扬尘污染防治的监督管理。
> （五）水务主管部门负责水利设施施工，河道管理范围内生产作业，以及水利工程建设用地等扬尘污染防治的监督管理。
> （六）能源主管部门负责新能源建设项目施工扬尘污染防治的监督管理。
> （七）商务主管部门负责再生资源回收经营场所扬尘污染防治的监督管理。
> （八）公安机关交通管理部门负责设定煤炭、渣土、砂石、土方、灰浆等散装、流体物料运输车辆限制、禁止通行的区域、路段和时间。
> 其他负有扬尘污染防治监督管理职责的部门，在各自职责范围内负责扬尘污染防治的监督管理工作。

[第 8 条 · 生态环境主管部门职责 · 查看 Lean 形式化](酒泉市扬尘污染防治条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境主管部门职责。市级由市生态环境主管部门统一监管，县级由其派出机构统一监管。 -/
def branchSupervisesCountyRule (county branch : Bool) : Bool :=
  county == branch

theorem branchSupervisesCounty : branchSupervisesCountyRule true true = true := by
  decide

example : branchSupervisesCountyRule false false = true := by decide
example : branchSupervisesCountyRule true false = false := by decide
```

</details>

> 第十三条　建设工程施工，应当采取下列扬尘污染防治措施：
> （一）施工工地周围设置连续硬质密闭围挡。城区主要路段的工地围挡高度不低于2.5米，一般路段的工地围挡高度不低于1.8米；
> （二）施工工地内裸露地面覆盖防尘布或者防尘网；
> （三）施工工地车辆出入口内侧设置洗车设施和污水沉淀池，车辆冲洗干净后方可驶出工地；
> （四）施工工地车行道路、材料加工区、生活区采用混凝土、沥青或者细石等材料实施硬化处理，并采取定时洒水、喷淋等防尘措施，其他非施工场地进行固化、覆盖或者临时绿化，不得有裸露地面；
> （五）施工现场内建筑土方、工程渣土、建筑垃圾应及时清运，清运时应当采取完全密闭或者其他措施防止遗撒、泄漏、飞扬，在场内存放的，应采用防尘网或者防尘布遮盖；
> （六）土石方作业、地下工程作业、爆破作业等易产生扬尘的施工作业，应当采取洒水抑尘等防尘措施；
> （七）城区施工工地按照规定使用预拌混凝土、预拌砂浆；
> （八）水泥、粉煤灰、灰土、砂石等易产生扬尘的细颗粒建筑材料密闭存放或者覆盖，使用过程中采取有效措施防止扬尘；
> （九）在大风气象条件下不适宜室外作业时，应当停止土石方作业、拆除作业等易产生扬尘的施工作业，并采取洒水抑尘等防尘措施；
> （十）法律、法规规定应当采取的其他扬尘污染防治措施。

[第 13 条 · 城区围挡高度 · 查看 Lean 形式化](酒泉市扬尘污染防治条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城区围挡高度。城区主要路段围挡至少250厘米，一般路段至少180厘米。 -/
def mainRoadBelowMinimumRule (mainRoad : Bool) (heightCm : Nat) : Bool :=
  decide ((if mainRoad then 250 else 180) ≤ heightCm)

theorem mainRoadBelowMinimum : mainRoadBelowMinimumRule true 249 = false := by
  decide

example : mainRoadBelowMinimumRule true 250 = true := by decide
example : mainRoadBelowMinimumRule false 179 = false := by decide
```

</details>

> 第十六条　建（构）筑物拆除工程施工，除符合本条例第十三条规定外，还应当采取下列扬尘污染防治措施：
> （一）人口密集区及临街区域拆除作业，设置防护排架，并外挂不低于2000目/100平方厘米的密目防尘网；
> （二）全程实行持续洒水、喷淋方式进行湿法作业，但采取洒水、喷淋可能导致危及施工安全的除外；
> （三）采取爆破方式进行拆除的，爆破前采取内外洒水、喷淋等方式淋湿建（构）筑物，爆破后立即采取相应防尘措施。
> 建（构）筑物拆除工程完成后，应当对裸露地面进行覆盖；裸露时间超过三个月的，应当采取绿化、铺装等防尘措施。需要停止拆除施工超过一个月的，应当采取适宜方式围挡建（构）筑物。

[第 16 条 · 拆除完工后的裸露地面 · 查看 Lean 形式化](酒泉市扬尘污染防治条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除完工后的裸露地面。完工后覆盖裸露地面。裸露时间超过三个月时，还须采取绿化、铺装等防尘措施。 -/
def threeMonthsNoExtraMeasureRule (months : Nat) (covered extraMeasure : Bool) : Bool :=
  covered && (decide (months ≤ 3) || extraMeasure)

theorem threeMonthsNoExtraMeasure : threeMonthsNoExtraMeasureRule 3 true false = true := by
  decide

example : threeMonthsNoExtraMeasureRule 4 true true = true := by decide
example : threeMonthsNoExtraMeasureRule 4 true false = false := by decide
```

</details>

### [酒泉市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293)

索引公布日 2024-08-12，施行日 2024-10-01。

> 第四条　文明行为促进工作坚持党委统一领导、政府组织推进、部门各负其责、全社会共同参与原则，形成共建、共治、共享的长效机制。

[第 4 条 · 文明行为促进工作原则 · 查看 Lean 形式化](酒泉市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进工作原则。工作坚持党委统一领导、政府组织推进、部门各负其责、全社会共同参与。 -/
def departmentResponsibilitiesRequiredRule (party government departments publicParticipation : Bool) : Bool :=
  party && government && departments && publicParticipation

theorem departmentResponsibilitiesRequired : departmentResponsibilitiesRequiredRule true true false true = false := by decide

example : departmentResponsibilitiesRequiredRule true true true true = true := by decide
example : departmentResponsibilitiesRequiredRule true true true false = false := by decide
```

</details>

> 第九条　公民应当爱护公共环境卫生，自觉遵守下列规范：
> （一）维护公共场所干净整洁，不随地吐痰、吐口香糖、便溺，不乱扔果皮、纸屑、烟蒂、包装物等废弃物，文明如厕；
> （二）分类投放垃圾，不乱倒垃圾、污水；
> （三）不在禁止的区域内露天烧烤；
> （四）开展户外活动，自觉清理废弃物，不污染破坏环境；
> （五）维护公共设施整洁，不随意涂写、刻画、粘贴、喷涂；
> （六）爱护花草树木和绿化设施，不采摘花果、攀折树木、损坏绿地；
> （七）不在禁止区域、禁止时段燃放烟花爆竹；
> （八）文明绿色祭祀，不随意抛洒、焚烧丧葬祭奠物品；
> （九）在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩；
> （十）法律、法规的其他规定。
> 国家机关、社会团体、企业事业单位及个体经营者对其所辖区域内的环境卫生负责。

[第 9 条 · 垃圾投放和倾倒规范 · 查看 Lean 形式化](酒泉市文明行为促进条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾投放和倾倒规范。应分类投放垃圾，不乱倒垃圾或污水。 -/
def sortedWasteDoesNotPermitDumpingRule (sorted dumpedWaste dumpedWastewater : Bool) : Bool :=
  sorted && !dumpedWaste && !dumpedWastewater

theorem sortedWasteDoesNotPermitDumping : sortedWasteDoesNotPermitDumpingRule true false true = false := by decide

example : sortedWasteDoesNotPermitDumpingRule true false false = true := by decide
example : sortedWasteDoesNotPermitDumpingRule true true false = false := by decide
```

</details>

> 第十条　公民应当文明出行，自觉遵守下列规范：
> （一）应当走人行道，按照交通信号指示通行，不随意横穿道路、跨越道路隔离设施，遇机动车礼让时在保证安全的前提下快速通过；
> （二）乘坐公共交通工具时有序上下，主动为老、幼、病、残、孕乘客让座，不强行占座；
> （三）驾驶非机动车按照交通信号指示通行，在非机动车道内或者靠车行道的右侧行驶，不在人行道行驶，不逆向行驶、横穿马路或者追逐竞驶；
> （四）驾驶机动车和非机动车礼让行人，规范使用灯光和喇叭，低速通过扬尘和积水路段，不向车外抛洒物品，不得有妨碍安全驾驶的行为；
> （五）驾驶机动车和非机动车主动避让执行紧急任务的消防车、救护车、工程救险车、警车等应急车辆，禁止违法占用应急车道；
> （六）公交车、出租车、网约车等要规范服务、文明待客，保持车辆干净整洁；不抢客、不拒载，有序停靠和上下乘客；
> （七）车辆停放规范有序、服从管理，不占用人行道、盲道、消防通道等；
> （八）不损坏、抛弃和私自占用共享单车等交通工具；
> （九）法律、法规的其他规定。

[第 10 条 · 公共交通文明乘车 · 查看 Lean 形式化](酒泉市文明行为促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通文明乘车。乘坐公共交通有序上下，向所列应让座乘客主动让座，不强行占座。 -/
def offerSeatWhenRequiredRule (orderly priorityPassenger offered forcedOccupation : Bool) : Bool :=
  orderly && (!priorityPassenger || offered) && !forcedOccupation

theorem offerSeatWhenRequired : offerSeatWhenRequiredRule true true false false = false := by decide

example : offerSeatWhenRequiredRule true false false false = true := by decide
example : offerSeatWhenRequiredRule true true true true = false := by decide
```

</details>

> 第十八条　公民应当文明饲养宠物，自觉遵守下列规范：
> （一）不在公共楼道、楼顶、绿地、地下室等公共区域饲养宠物；
> （二）携犬出户时用束犬链牵领，戴防咬罩，主动避让他人，不进入禁犬区域；
> （三）做好宠物疫苗接种、疫病防治等工作；
> （四）及时清理宠物在公共区域排泄的粪便；
> （五）不遗弃、虐待宠物，依法科学收容处置弃养和流浪宠物，不随意丢弃宠物尸体；
> （六）法律、法规的其他规定。

[第 18 条 · 公共区域宠物排泄物清理 · 查看 Lean 形式化](酒泉市文明行为促进条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共区域宠物排泄物清理。应及时清理宠物在公共区域排泄的粪便。 -/
def publicPetWasteCleanupRequiredRule (publicArea petDefecated promptlyCleaned : Bool) : Bool :=
  publicArea && petDefecated && !promptlyCleaned

theorem publicPetWasteCleanupRequired : publicPetWasteCleanupRequiredRule true true false = true := by decide

example : publicPetWasteCleanupRequiredRule true true false = true := by decide
example : publicPetWasteCleanupRequiredRule true true true = false := by decide
```

</details>

> 第二十一条　倡导鼓励下列社会互助行为：
> （一）关爱特殊群体，积极参与扶弱、济困、助学、助残、救孤等慈善公益活动；
> （二）鼓励个人依法无偿献血、自愿捐献造血干细胞、人体组织和器官。

[第 21 条 · 社会互助倡导 · 查看 Lean 形式化](酒泉市文明行为促进条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会互助倡导。倡导关爱特殊群体，积极参与扶弱、济困、助学、助残、救孤等慈善公益活动。 -/
def educationAidEncouragedRule (helpWeak povertyAid educationAid disabilityAid orphanAid : Bool) : Bool :=
  helpWeak || povertyAid || educationAid || disabilityAid || orphanAid

theorem educationAidEncouraged : educationAidEncouragedRule false false true false false = true := by decide

example : educationAidEncouragedRule false true false false false = true := by decide
example : educationAidEncouragedRule false false false false false = false := by decide
```

</details>

> 第三十条　违反本条例规定，依法应当给予行政处罚的，由相关行政执法部门依照有关法律、法规的规定，予以处罚。

[第 30 条 · 行政执法处罚依据 · 查看 Lean 形式化](酒泉市文明行为促进条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法处罚依据。违反条例且依法应给予行政处罚时，由相关行政执法部门依据有关法律法规处罚。 -/
def administrativePenaltyTriggerRule (violation administrativePenaltyRequired : Bool) : Bool :=
  violation && administrativePenaltyRequired

theorem administrativePenaltyTrigger : administrativePenaltyTriggerRule true false = false := by decide

example : administrativePenaltyTriggerRule true true = true := by decide
example : administrativePenaltyTriggerRule false true = false := by decide
```

</details>

### [酒泉市电动车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第三条　本条例所称电动车，包括电动自行车、电动普通摩托车（电动普通两轮摩托车和电动普通三轮摩托车）、电动轻便摩托车（电动轻便两轮摩托车和电动轻便三轮摩托车）、电动三轮汽车、电动四轮低速汽车。

[第 3 条 · 电动车定义 · 查看 Lean 形式化](酒泉市电动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动车定义。本条列举七种细分类别。 -/
inductive CoveredvehicleKind where
  | bicycle | ordinaryTwoWheel | ordinaryThreeWheel
  | mopedTwoWheel | mopedThreeWheel | threeWheelCar | lowSpeedFourWheelCar | other

def coveredVehicleRule : CoveredvehicleKind → Bool
  | .bicycle | .ordinaryTwoWheel | .ordinaryThreeWheel | .mopedTwoWheel | .mopedThreeWheel | .threeWheelCar | .lowSpeedFourWheelCar => true
  | _ => false

theorem coveredVehicle : coveredVehicleRule .mopedThreeWheel = true := by decide

example : coveredVehicleRule .lowSpeedFourWheelCar = true := by decide
example : coveredVehicleRule .other = false := by decide
```

</details>

> 第二十七条　电动车行经人行横道时应当减速慢行，遇行人正在通过人行横道的，应当停车让行。
> 电动车行经没有交通信号的道路时，遇行人横过道路，应当避让。

[第 27 条 · 人行横道停车让行 · 查看 Lean 形式化](酒泉市电动车管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人行横道停车让行。行经人行横道须减速，行人正在通过时还须停车让行。 -/
def stopForCrossingPedestrianRule (crossing pedestrian slows stopsAndYields : Bool) : Bool :=
  (!crossing || slows) && (!(crossing && pedestrian) || stopsAndYields)

theorem stopForCrossingPedestrian : stopForCrossingPedestrianRule true true true false = false := by decide

example : stopForCrossingPedestrianRule true true true true = true := by decide
example : stopForCrossingPedestrianRule true false false false = false := by decide
```

</details>

> 第三十二条　饮酒、服用国家管制的精神药品或者麻醉药品不得驾驶电动车。

[第 32 条 · 饮酒后禁止驾驶 · 查看 Lean 形式化](酒泉市电动车管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮酒后禁止驾驶。饮酒后不得驾驶电动车。 -/
def drivingAfterDrinkingProhibitedRule (drove drankAlcohol : Bool) : Bool :=
  drove && drankAlcohol

theorem drivingAfterDrinkingProhibited : drivingAfterDrinkingProhibitedRule true true = true := by decide

example : drivingAfterDrinkingProhibitedRule true true = true := by decide
example : drivingAfterDrinkingProhibitedRule false true = false := by decide
```

</details>

> 第三十六条　电动车充电时应当确保安全，任何单位和个人不得违反用电安全规定私拉电线、插座为电动车充电。
> 禁止电动车在住宅楼、公共建筑的公共门厅、共用走道、楼梯间、楼道等共用部位，以及疏散通道、安全出口、消防车通道及其两侧影响通行的区域、人员密集场所的室内区域停放、充电。

[第 36 条 · 共用部位禁停禁充 · 查看 Lean 形式化](酒泉市电动车管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共用部位禁停禁充。电动车不得在住宅楼或公共建筑的公共门厅等所列共用部位停放或充电。 -/
def parkingInCommonAreaProhibitedRule (listedCommonArea parked charging : Bool) : Bool :=
  listedCommonArea && (parked || charging)

theorem parkingInCommonAreaProhibited : parkingInCommonAreaProhibitedRule true true false = true := by decide

example : parkingInCommonAreaProhibitedRule true false true = true := by decide
example : parkingInCommonAreaProhibitedRule false true true = false := by decide
```

</details>

> 第四十二条　公安机关交通管理部门及其交通警察应当依据事实和法律、法规的有关规定，对道路交通安全违法行为予以处罚。对于情节轻微，未影响道路通行的，指出违法行为，给予口头警告后放行。

[第 42 条 · 轻微违法口头警告 · 查看 Lean 形式化](酒泉市电动车管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微违法口头警告。道路交通安全违法情节轻微且未影响道路通行时，指出违法行为、口头警告后放行。 -/
def obstructionPrecludesWarningReleaseRule (violation minor affectedPassage : Bool) : Bool :=
  violation && minor && !affectedPassage

theorem obstructionPrecludesWarningRelease : obstructionPrecludesWarningReleaseRule true true true = false := by decide

example : obstructionPrecludesWarningReleaseRule true true false = true := by decide
example : obstructionPrecludesWarningReleaseRule true false false = false := by decide
```

</details>

> 第四十八条　本条例所称电动车中，电动自行车属于非机动车；电动普通摩托车、电动轻便摩托车、电动三轮汽车、电动四轮低速汽车属于机动车。

[第 48 条 · 电动车的机动车分类 · 查看 Lean 形式化](酒泉市电动车管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动车的机动车分类。电动自行车属于非机动车，其余本条例所称电动车属于机动车。 -/
def article48MotorVehicle : CoveredvehicleKind → Bool
  | .ordinaryTwoWheel | .ordinaryThreeWheel
  | .mopedTwoWheel | .mopedThreeWheel
  | .threeWheelCar | .lowSpeedFourWheelCar => true
  | .bicycle | .other => false

theorem ordinaryTricycleIsMotorVehicle : article48MotorVehicle .ordinaryThreeWheel = true := by decide

example : article48MotorVehicle .threeWheelCar = true := by decide
example : article48MotorVehicle .bicycle = false := by decide
```

</details>

### [酒泉市锁阳城遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第十一条　锁阳城遗址的抢险加固工程、修缮工程、保护性设施工程、安全技术防范工程和监测工程等重大保护工程，应当编制专项技术方案并经过专家论证后，由锁阳城遗址文物保护管理机构向上级文物行政部门申请，依照国家有关规定审核批准。

[第 11 条 · 重大保护工程的申请程序 · 查看 Lean 形式化](酒泉市锁阳城遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大保护工程的申请程序。管理机构向上级文物行政部门申请前须已编制专项方案并完成专家论证 -/
def majorHeritageApplicationPrerequisites (specialPlan expertReview : Bool) : Bool :=
  specialPlan && expertReview

theorem heritageApplicationNeedsExpertReview (specialPlan : Bool) :
    majorHeritageApplicationPrerequisites specialPlan false = false := by
  cases specialPlan <;> rfl

example : majorHeritageApplicationPrerequisites true true = true := by decide
example : majorHeritageApplicationPrerequisites true false = false := by decide
```

</details>

> 第十八条　在锁阳城遗址保护范围内不得进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业；因特殊情况需要进行的，必须保证锁阳城遗址的安全，并依法办理审批手续。

[第 18 条 · 保护范围内文物保护工程以外的其他建设工程 · 查看 Lean 形式化](酒泉市锁阳城遗址保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内文物保护工程以外的其他建设工程。特殊情形、遗址安全保障和依法审批是建设工程适用例外的条件 -/
def heritageConstructionException (inProtectedArea otherConstruction specialNeed siteSafety approved : Bool) : Bool :=
  inProtectedArea && otherConstruction && specialNeed && siteSafety && approved

theorem heritageConstructionExceptionNeedsApproval (area construction need safety : Bool) :
    heritageConstructionException area construction need safety false = false := by
  simp [heritageConstructionException]

example : heritageConstructionException true true true true true = true := by decide
example : heritageConstructionException true true false true true = false := by decide
```

</details>

### [酒泉市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第六条　跨县（市、区）的饮用水水源地保护由相关县（市、区）人民政府及其有关部门共同负责，市人民政府生态环境行政主管部门实施监督管理。

[第 6 条 · 跨县级行政区域的水源地 · 查看 Lean 形式化](酒泉市饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨县级行政区域的水源地。相关县级政府及其部门共同负责，市生态环境主管部门监督 -/
def crossCountyProtection (crossesCounty localJointResponsibility cityOversight : Bool) : Bool :=
  !crossesCounty || (localJointResponsibility && cityOversight)

theorem crossCountyRequiresBothRoles (localJointResponsibility cityOversight : Bool) :
    crossCountyProtection true localJointResponsibility cityOversight =
      (localJointResponsibility && cityOversight) := by rfl

example : crossCountyProtection true true true = true := by decide
example : crossCountyProtection true true false = false := by decide
```

</details>

> 第二十条　禁止在分散式饮用水水源保护范围内从事下列活动：
> （一）修建与供水设施和保护水源无关的建筑物；
> （二）畜禽放养，丢弃、掩埋动物尸体；
> （三）使用农药；
> （四）挖坑、挖沟、取土、堆渣、爆破、打桩；
> （五）堆放、倾倒垃圾、粪便、农业生产废弃物；
> （六）修建墓地；
> （七）其他可能污染饮用水水源的行为。

[第 20 条 · 分散式饮用水水源保护范围内的无关建筑、废弃物及墓地情形 · 查看 Lean 形式化](酒泉市饮用水水源地保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分散式饮用水水源保护范围内的无关建筑、废弃物及墓地情形。区域内有无关建筑施工、所列废弃物堆放倾倒或墓地施工即触发相应禁令 -/
def dispersedSourceProhibition (inScope unrelatedBuilding listedWasteDisposal cemeteryConstruction : Bool) : Bool :=
  inScope && (unrelatedBuilding || listedWasteDisposal || cemeteryConstruction)

theorem outsideDispersedSourceScope (building waste cemetery : Bool) :
    dispersedSourceProhibition false building waste cemetery = false := by rfl

example : dispersedSourceProhibition true false true false = true := by decide
example : dispersedSourceProhibition true false false false = false := by decide
```

</details>

> 第二十七条　饮用水水源流域范围内的农业生产者应当采用新技术和病虫害绿色综合防控技术，安全、合理使用化肥、农药，减少使用量，降低农业面源污染。

[第 27 条 · 饮用水水源流域内农业生产者的减量职责 · 查看 Lean 形式化](酒泉市饮用水水源地保护条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源流域内农业生产者的减量职责。以农业生产者身份且处于该流域作为减量职责的适用条件 -/
def agriculturalInputReductionDuty (agriculturalProducer inSourceBasin : Bool) : Bool :=
  agriculturalProducer && inSourceBasin

theorem farmProducerInBasinHasReductionDuty :
    agriculturalInputReductionDuty true true = true := by decide

example : agriculturalInputReductionDuty true true = true := by decide
example : agriculturalInputReductionDuty true false = false := by decide
```

</details>

> 第四十二条　违反本条例的规定，造成饮用水水源污染或者损害饮用水水源保护区、分散式饮用水水源保护范围内生态环境的，应当限期采取治理措施，消除污染或者实施生态修复，所需费用由违法者承担。

[第 42 条 · 违规造成水源污染或保护区域生态损害 · 查看 Lean 形式化](酒泉市饮用水水源地保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规造成水源污染或保护区域生态损害。违规且造成所列后果时须限期治理，由违法者承担费用 -/
def waterSourceRemediationDuty (violation sourcePollution protectedAreaDamage : Bool) : Bool :=
  violation && (sourcePollution || protectedAreaDamage)

theorem noRemediationTriggerWithoutListedHarm (violation : Bool) :
    waterSourceRemediationDuty violation false false = false := by
  cases violation <;> rfl

example : waterSourceRemediationDuty true false true = true := by decide
example : waterSourceRemediationDuty false true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [酒泉市人民代表大会及其常务委员会立法程序规则](原文/酒泉市人民代表大会及其常务委员会立法程序规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L14) · [第 5 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 6 条 · 办理程度核对](条文补录2501.lean#L13) · [第 7 条 · 阶段义务](条文补录501.lean#L15) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 10 条 · 条件义务](条文补录401.lean#L15) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 12 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L13) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 24 条 · 过半数](条文补录101.lean#L13) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 26 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 27 条 · 条件许可行为](条文补录901.lean#L12) · [第 28 条 · 条件义务](条文补录401.lean#L28) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 33 条 · 派员职责核对](条文补录2801.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L41) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 36 条 · 报告报送要求](条文补录2401.lean#L11) · [第 37 条 · 报告报送要求](条文补录2401.lean#L24) · [38](酒泉市人民代表大会及其常务委员会立法程序规则.lean#L13) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 40 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 41 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 42 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 44 条 · 过半数](条文补录101.lean#L26) · [第 45 条 · 可选办理方式](条文补录3101.lean#L82) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 47 条 · 义务](行为规范001.lean#L16) · [第 48 条 · 主体许可行为](条文补录901.lean#L25) · [第 49 条 · 直接负责事项](条文补录801.lean#L11) · [第 50 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 51 条 · 可选办理方式](条文补录3101.lean#L96) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 54 条 · 决定审批主体](条文补录2201.lean#L12) · [第 55 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 56 条 · 过半数](条文补录101.lean#L39) · [第 57 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 58 条 · 日数余量](条文补录001.lean#L14) · [第 59 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 60 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 61 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 62 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 63 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 64 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 65 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 66 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 67 条 · 分句条件义务](条文补录601.lean#L14) · [68](酒泉市人民代表大会及其常务委员会立法程序规则.lean#L44) · [第 69 条 · 日数余量](条文补录001.lean#L27) · [第 70 条 · 何时开始施行](条文补录14201.lean#L14) |
| [酒泉市农田防护林保护条例](原文/酒泉市农田防护林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L74) · [3](酒泉市农田防护林保护条例.lean#L11) · [第 4 条 · 社会公开](条文补录1201.lean#L26) · [5](酒泉市农田防护林保护条例.lean#L25) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [7](酒泉市农田防护林保护条例.lean#L40) · [第 8 条 · 加强工作](条文补录1701.lean#L25) · [第 9 条 · 加强工作](条文补录1701.lean#L38) · [10](酒泉市农田防护林保护条例.lean#L55) · [第 11 条 · 会同办理](条文补录1201.lean#L39) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 普遍禁止](条文补录701.lean#L14) · [14](酒泉市农田防护林保护条例.lean#L69) · [第 15 条 · 并列两项任务](条文补录1101.lean#L13) · [第 16 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 17 条 · 并列两项任务](条文补录1101.lean#L26) · [第 18 条 · 组织职责核对](条文补录2801.lean#L39) · [第 19 条 · 并列原则核对](条文补录1401.lean#L13) · [第 20 条 · 办理管理主体](条文补录2201.lean#L25) · [21](酒泉市农田防护林保护条例.lean#L84) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 23 条 · 并列义务](条文补录401.lean#L93) · [第 24 条 · 组织活动](条文补录1701.lean#L51) · [第 25 条 · 禁止行为](条文补录001.lean#L130) · [第 26 条 · 义务](行为规范001.lean#L38) · [27](酒泉市农田防护林保护条例.lean#L99) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L26) · [29](施行日期.lean#L1) |
| [酒泉市城市建筑垃圾管理条例](原文/酒泉市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14802.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L106) · [第 9 条 · 两项禁止](条文补录601.lean#L53) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 11 条 · 会同分工核对](条文补录4401.lean#L12) · [第 12 条 · 工作日数余量](条文补录001.lean#L149) · [第 13 条 · 阶段义务](条文补录501.lean#L67) · [14](酒泉市城市建筑垃圾管理条例.lean#L11) · [第 15 条 · 分项义务](条文补录301.lean#L92) · [第 16 条 · 分句条件义务](条文补录601.lean#L79) · [17](酒泉市城市建筑垃圾管理条例.lean#L30) · [第 18 条 · 期限余量](数值规则.lean#L26) · [19](酒泉市城市建筑垃圾管理条例.lean#L49) · [第 20 条 · 分项义务](条文补录301.lean#L112) · [第 21 条 · 分句条件义务](条文补录601.lean#L92) · [第 22 条 · 社会公开](条文补录1201.lean#L52) · [第 23 条 · 义务限定核对·用途限定](条文补录10001.lean#L12) · [第 24 条 · 工作日数余量](条文补录001.lean#L168) · [第 25 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 26 条 · 分项义务](条文补录301.lean#L135) · [第 27 条 · 提前量](条文补录101.lean#L80) · [第 28 条 · 义务](行为规范001.lean#L45) · [第 29 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 32 条 · 义务](行为规范001.lean#L49) · [第 33 条 · 标准规范核对](条文补录1401.lean#L39) · [第 34 条 · 禁止](行为规范001.lean#L53) · [第 35 条 · 会同办理](条文补录1201.lean#L65) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 37 条 · 会同办理](条文补录1201.lean#L78) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 39 条 · 义务](行为规范001.lean#L57) · [第 40 条 · 罚款区间](条文补录001.lean#L186) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 43 条 · 何时开始施行](条文补录14201.lean#L31) |
| [酒泉市扬尘污染防治条例](原文/酒泉市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [2](酒泉市扬尘污染防治条例.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 4 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L87) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L27) · [8](酒泉市扬尘污染防治条例.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L91) · [第 10 条 · 义务](行为规范001.lean#L95) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 12 条 · 层级履行核对](条文补录4701.lean#L13) · [13](酒泉市扬尘污染防治条例.lean#L49) · [第 14 条 · 清单义务适用](条文补录2001.lean#L69) · [第 15 条 · 清单义务适用](条文补录2001.lean#L83) · [16](酒泉市扬尘污染防治条例.lean#L73) · [第 17 条 · 清单义务适用](条文补录2001.lean#L97) · [第 18 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 19 条 · 分句条件义务](条文补录601.lean#L144) · [第 20 条 · 清单义务适用](条文补录2001.lean#L111) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 23 条 · 清单义务适用](条文补录2001.lean#L125) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 25 条 · 对应履行行为与禁止行为](条文补录14803.lean#L12) · [第 26 条 · 组织开展活动](条文补录1701.lean#L64) · [第 27 条 · 义务](行为规范001.lean#L99) · [第 28 条 · 罚款区间](条文补录001.lean#L252) · [第 29 条 · 罚款区间](数值规则.lean#L58) · [第 30 条 · 罚款区间](条文补录001.lean#L265) · [第 31 条 · 罚款区间](条文补录001.lean#L279) · [第 32 条 · 罚款区间](条文补录001.lean#L292) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 35 条 · 何时开始施行](条文补录14201.lean#L59) |
| [酒泉市文明行为促进条例](原文/酒泉市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L219) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [4](酒泉市文明行为促进条例.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 办理程度核对](条文补录2501.lean#L78) · [第 7 条 · 分项义务](条文补录301.lean#L235) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L28) · [9](酒泉市文明行为促进条例.lean#L24) · [10](酒泉市文明行为促进条例.lean#L48) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 16 条 · 义务](行为规范001.lean#L106) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L92) · [18](酒泉市文明行为促进条例.lean#L70) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L27) · [21](酒泉市文明行为促进条例.lean#L89) · [第 22 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 28 条 · 职责分工事项](条文补录801.lean#L56) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L51) · [30](酒泉市文明行为促进条例.lean#L104) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 32 条 · 何时开始施行](条文补录001.lean#L305) |
| [酒泉市电动车管理条例](原文/酒泉市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L255) · [3](酒泉市电动车管理条例.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 办理程度核对](条文补录2501.lean#L91) · [第 8 条 · 组织活动](条文补录1701.lean#L77) · [第 9 条 · 并列两项任务](条文补录1101.lean#L39) · [第 10 条 · 社会公开](条文补录1201.lean#L117) · [第 11 条 · 标准规范核对](条文补录1401.lean#L52) · [第 12 条 · 分句条件义务](条文补录601.lean#L170) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L108) · [第 14 条 · 义务与禁止](条文补录601.lean#L183) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 16 条 · 分句条件义务](条文补录601.lean#L196) · [第 17 条 · 期限余量](数值规则.lean#L71) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 19 条 · 义务](行为规范001.lean#L113) · [第 20 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 21 条 · 并列行为核对](条文补录2301.lean#L54) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 23 条 · 年满周岁](条文补录101.lean#L92) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L31) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 26 条 · 当时履责分支核对](条文补录3701.lean#L54) · [27](酒泉市电动车管理条例.lean#L29) · [第 28 条 · 分句条件义务](条文补录601.lean#L209) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [32](酒泉市电动车管理条例.lean#L43) · [第 33 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 34 条 · 条件义务](条文补录401.lean#L132) · [第 35 条 · 鼓励事项](条文补录1501.lean#L40) · [36](酒泉市电动车管理条例.lean#L56) · [第 37 条 · 分句条件义务](条文补录601.lean#L222) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 39 条 · 义务](行为规范001.lean#L117) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 41 条 · 两项禁止](条文补录601.lean#L235) · [42](酒泉市电动车管理条例.lean#L70) · [第 43 条 · 罚款区间](条文补录001.lean#L318) · [第 44 条 · 当场办理](条文补录1201.lean#L130) · [第 45 条 · 条件许可行为](条文补录901.lean#L64) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 47 条 · 另有规定援引核对](条文补录8001.lean#L71) · [48](酒泉市电动车管理条例.lean#L83) · [第 49 条 · 何时开始施行](条文补录14201.lean#L73) |
| [酒泉市锁阳城遗址保护条例](原文/酒泉市锁阳城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 释义及其明列示例核对](条文补录9201.lean#L26) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 6 条 · 规划方案核对](条文补录1401.lean#L65) · [第 7 条 · 职责分工事项](条文补录801.lean#L86) · [第 8 条 · 分项义务](条文补录301.lean#L271) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 10 条 · 阶段义务](条文补录501.lean#L106) · [11](酒泉市锁阳城遗址保护条例.lean#L11) · [第 12 条 · 并列行为核对](条文补录2301.lean#L68) · [第 13 条 · 义务](行为规范001.lean#L124) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 15 条 · 义务](行为规范001.lean#L128) · [第 16 条 · 义务](行为规范001.lean#L132) · [第 17 条 · 禁止行为](条文补录001.lean#L331) · [18](酒泉市锁阳城遗址保护条例.lean#L26) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 20 条 · 分句条件义务](条文补录601.lean#L248) · [第 21 条 · 及时办理](条文补录1201.lean#L143) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 23 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 24 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L29) · [第 25 条 · 罚款区间](数值规则.lean#L94) · [第 26 条 · 任一情形](条文补录001.lean#L351) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 28 条 · 何时开始施行](条文补录14201.lean#L87) |
| [酒泉市饮用水水源地保护条例](原文/酒泉市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L295) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 村居委员会职责](条文补录701.lean#L79) · [6](酒泉市饮用水水源地保护条例.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L52) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 行动优先性核对](条文补录2501.lean#L117) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L51) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 14 条 · 普遍禁止](条文补录701.lean#L92) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 17 条 · 逐项禁令核对](条文补录4301.lean#L124) · [第 18 条 · 分句条件义务](条文补录601.lean#L261) · [第 19 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [20](酒泉市饮用水水源地保护条例.lean#L26) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 22 条 · 及时办理](条文补录1201.lean#L156) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 25 条 · 义务](行为规范001.lean#L139) · [第 26 条 · 义务](行为规范001.lean#L143) · [27](酒泉市饮用水水源地保护条例.lean#L47) · [第 28 条 · 并列三项任务](条文补录1101.lean#L65) · [第 29 条 · 并列两项任务](条文补录1101.lean#L78) · [第 30 条 · 周期办理](条文补录1201.lean#L169) · [第 31 条 · 并列行为核对](条文补录2301.lean#L82) · [第 32 条 · 并列三项任务](条文补录1101.lean#L91) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 34 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 35 条 · 罚款上限](条文补录101.lean#L103) · [第 36 条 · 罚款区间](条文补录001.lean#L366) · [第 37 条 · 罚款区间](条文补录001.lean#L379) · [第 38 条 · 罚款区间](条文补录001.lean#L393) · [第 39 条 · 罚款区间](条文补录001.lean#L409) · [第 40 条 · 罚款区间](条文补录001.lean#L427) · [第 41 条 · 罚款区间](数值规则.lean#L112) · [42](酒泉市饮用水水源地保护条例.lean#L61) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 45 条 · 何时开始施行](条文补录14201.lean#L101) |
| [酒泉市住宅物业管理条例](原文/酒泉市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 清单义务适用](条文补录2001.lean#L13) · [第 7 条 · 清单义务适用](条文补录2001.lean#L27) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 按项核对权利行使](条文补录9301.lean#L29) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 12 条 · 全部条件](条文补录001.lean#L40) · [第 13 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 分项义务](条文补录301.lean#L54) · [第 15 条 · 清单义务适用](条文补录2001.lean#L55) · [第 16 条 · 任一情形](条文补录001.lean#L60) · [第 17 条 · 分句条件义务](条文补录601.lean#L27) · [第 18 条 · 条件义务](条文补录401.lean#L54) · [第 19 条 · 数量上限](条文补录101.lean#L52) · [第 20 条 · 条件义务](条文补录401.lean#L67) · [第 21 条 · 并列行为核对](条文补录2301.lean#L26) · [第 22 条 · 阶段义务](条文补录501.lean#L28) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 24 条 · 日数余量](条文补录001.lean#L76) · [第 25 条 · 义务](行为规范001.lean#L27) · [第 26 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L31) · [第 28 条 · 条件义务](条文补录401.lean#L80) · [第 29 条 · 分句条件义务](条文补录601.lean#L40) · [第 30 条 · 阶段义务](条文补录501.lean#L41) · [第 31 条 · 及时办理](条文补录1201.lean#L13) · [第 32 条 · 并列行为核对](条文补录2301.lean#L40) · [第 33 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 34 条 · 条件许可行为](条文补录901.lean#L38) · [第 35 条 · 限期指令核对](条文补录2601.lean#L12) · [第 36 条 · 罚款上限](条文补录101.lean#L69) · [第 37 条 · 罚款区间](条文补录001.lean#L90) · [第 38 条 · 罚款区间](条文补录001.lean#L103) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 42 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 43 条 · 何时开始施行](条文补录001.lean#L117) |
| [酒泉市城市绿化管理条例](原文/酒泉市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 5 条 · 分项义务](条文补录301.lean#L156) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 7 条 · 办理程度核对](条文补录2501.lean#L39) · [第 8 条 · 主体许可行为](条文补录901.lean#L51) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L64) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 13 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 14 条 · 办理程度核对](条文补录2501.lean#L52) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 办理管理主体](条文补录2201.lean#L38) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L68) · [第 19 条 · 阶段义务](条文补录501.lean#L93) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 21 条 · 条件义务](条文补录401.lean#L119) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 23 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 24 条 · 法律法规转致](条文补录1001.lean#L39) · [第 25 条 · 列举情形之一](条文补录301.lean#L177) · [第 26 条 · 禁止](行为规范001.lean#L72) · [第 27 条 · 列举情形之一](条文补录301.lean#L198) · [第 28 条 · 期限余量](数值规则.lean#L43) · [第 29 条 · 任一情形](条文补录001.lean#L199) · [第 30 条 · 分句条件义务](条文补录601.lean#L118) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 32 条 · 禁止行为](条文补录001.lean#L215) · [第 33 条 · 义务](行为规范001.lean#L76) · [第 34 条 · 义务](行为规范001.lean#L80) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 36 条 · 同版引款前件](条文补录10201.lean#L12) · [第 37 条 · 分句条件义务](条文补录601.lean#L131) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 40 条 · 罚款区间](条文补录001.lean#L238) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 42 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 43 条 · 何时开始施行](条文补录14201.lean#L45) |
