# 娄底市地方性法规

[返回湖南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 399 / 399 个可计条号，其中 387 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [娄底市人民代表大会及其常务委员会制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c)

索引公布日 2020-04-08，施行日 2020-05-01。

> 第二条　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](娄底市人民代表大会及其常务委员会制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。以办理机关和地方性法规制定、修改、废止、解释及其相关活动确定是否适用。 -/
inductive LegislativeBody where
  | cityCongress | standingCommittee | other
inductive LegislativeActivity where
  | enact | amend | repeal | interpret | related | other
def ordinanceApplies (body : LegislativeBody) (activity : LegislativeActivity) : Bool :=
  match body, activity with
  | .other, _ | _, .other => false
  | _, _ => true
theorem standingCommitteeAmendmentApplies : ordinanceApplies .standingCommittee .amend = true := rfl
example : ordinanceApplies .cityCongress .related = true := rfl
example : ordinanceApplies .other .enact = false := rfl
```

</details>

> 第四十四条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。

[第 44 条 · 未通过法规案的重新提出和议程决定 · 查看 Lean 形式化](娄底市人民代表大会及其常务委员会制定地方性法规条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未通过法规案的重新提出和议程决定。会议表决未通过且提案人认为必须制定的，可以依规定程序重提，是否列入议程由主席团或主任会议决定。 -/
inductive VoteForum where
  | cityCongress | standingCommittee
inductive AgendaDecider where
  | presidium | chairpersonsMeeting
  deriving DecidableEq
def resubmissionDecider (forum : VoteForum) (voteFailed proposerDeemsNecessary followsProcedure : Bool) :
    Option AgendaDecider :=
  if voteFailed && proposerDeemsNecessary && followsProcedure then
    match forum with
    | .cityCongress => some .presidium
    | .standingCommittee => some .chairpersonsMeeting
  else none
theorem failedBillRequiresAgendaDecision :
    resubmissionDecider .cityCongress true true true = some .presidium := rfl
example : resubmissionDecider .standingCommittee true true true = some .chairpersonsMeeting := rfl
example : resubmissionDecider .cityCongress true true false = none := rfl
```

</details>

### [娄底市仙女寨区域生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc)

索引公布日 2025-10-20，施行日 2025-10-20。

> 第六条　对于本条例授权仙女寨区域管理机构实施行政处罚的事项，仙女寨区域管理机构应当依法履行职责。
> 对于本条例未授权仙女寨区域管理机构实施行政处罚的事项，娄底市人民政府有关部门和娄星区人民政府有关部门可以在其法定权限内委托仙女寨区域管理机构在仙女寨区域范围内实施行政处罚。
> 对于本条例未授权、娄底市人民政府有关部门和娄星区人民政府有关部门未委托仙女寨区域管理机构实施行政处罚的事项，仙女寨区域管理机构发现相关违法行为后，应当予以劝阻并告知有关部门和仙女寨区域所在地乡镇人民政府、街道办事处处理，有关部门和乡镇人民政府、街道办事处应当及时处理并将处理结果书面告知仙女寨区域管理机构。

[第 6 条 · 行政处罚权限与移交 · 查看 Lean 形式化](娄底市仙女寨区域生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚权限与移交。条例授权的依法履职，未授权的可由市、区有关部门在法定权限内委托区域内处罚。两种依据均无而发现违法的，劝阻并通知有关部门与属地乡镇政府或街道办事处处理，处理结果书面告知管理机构。 -/
inductive AreaPenaltyRoute where
  | statutory | delegated | departmentAndLocalReferral | noDetectedViolation
  deriving DecidableEq
def areaPenaltyRoute (authorized validDelegation insideArea violationDetected : Bool) : AreaPenaltyRoute :=
  if authorized then .statutory
  else if validDelegation && insideArea then .delegated
  else if violationDetected then .departmentAndLocalReferral
  else .noDetectedViolation
theorem detectedCaseRequiresLocalReferral :
    areaPenaltyRoute false false true true = .departmentAndLocalReferral := rfl
example : areaPenaltyRoute false true true true = .delegated := rfl
example : areaPenaltyRoute false true false false ≠ .delegated := by decide
```

</details>

> 第十一条　在仙女寨区域二级保护区内禁止从事下列建设活动：
> （一）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
> （二）建设造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、化肥、石棉、水泥、玻璃、钢铁、火电等污染环境的企业；
> （三）开发建设商业住宅区、高尔夫球场、风力和光伏发电项目；
> （四）建设畜禽养殖场、养殖小区；
> （五）其他破坏生态环境的建设活动。
> 已经建成的，娄星区人民政府应当依法组织予以拆除或者搬迁。

[第 11 条 · 二级保护区内已建成的禁止建设项目处置 · 查看 Lean 形式化](娄底市仙女寨区域生态环境保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二级保护区内已建成的禁止建设项目处置。对二级保护区内属本条禁止建设范围且已经建成的项目，由娄星区人民政府依法组织拆除或搬迁。 -/
inductive ConstructionStage where
  | planned | underConstruction | completed
def districtMustArrangeRemovalOrRelocation (secondaryZone prohibitedProject : Bool)
    (stage : ConstructionStage) : Bool :=
  match stage with
  | .completed => secondaryZone && prohibitedProject
  | _ => false
theorem completedProhibitedProjectRequiresDisposition :
    districtMustArrangeRemovalOrRelocation true true .completed = true := rfl
example : districtMustArrangeRemovalOrRelocation true true .planned = false := rfl
example : districtMustArrangeRemovalOrRelocation false true .completed = false := rfl
```

</details>

### [娄底市促进先进材料产业发展若干规定](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749)

索引公布日 2023-12-18，施行日 2024-02-01。

> 第九条　市、县（市、区）人民政府应当加强以先进材料企业为主体、市场为导向、产学研相结合的技术创新体系建设，健全稳定的投入机制，引导各类市场主体技术创新，对取得重大攻关突破并实现成果转化应用的给予奖励或者补助。具体奖励和补助办法由市人民政府制定。
> 市、县（市、区）人民政府应当争取国家和省先进材料重点实验室、工程研究中心、企业技术中心、新型研发机构等重大科技创新平台在本市落户或者设立分支机构；支持本市先进材料科研院所、技术研发中心等创新平台创建和优化升级。

[第 9 条 · 重大技术攻关成果奖励和补助 · 查看 Lean 形式化](娄底市促进先进材料产业发展若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大技术攻关成果奖励和补助。取得重大攻关突破并实现成果转化应用的给予奖励或者补助，具体办法由市人民政府制定。 -/
inductive InnovationSupport where
  | rewardOrSubsidyUnderCityMeasures | noSupportUnderThisRule
  deriving DecidableEq
def innovationSupport (majorBreakthrough appliedResults : Bool) : InnovationSupport :=
  if majorBreakthrough && appliedResults then .rewardOrSubsidyUnderCityMeasures
  else .noSupportUnderThisRule
theorem breakthroughAndApplicationTriggerSupport :
    innovationSupport true true = .rewardOrSubsidyUnderCityMeasures := rfl
example : innovationSupport true false = .noSupportUnderThisRule := rfl
example : innovationSupport false true = .noSupportUnderThisRule := rfl
```

</details>

### [娄底市农村人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54)

索引公布日 2026-10-22，施行日 2026-10-22。

> 第十三条　任何单位和个人不得违反市、县（市、区）人民政府有关限制或者禁止的时间、地点和种类的规定燃放烟花爆竹。在非禁止区域内，村民委员会可以通过村规民约规范烟花爆竹燃放。

[第 13 条 · 第二句所规定的村民委员会制定村规民约的区域条件 · 查看 Lean 形式化](娄底市农村人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句所规定的村民委员会制定村规民约的区域条件。村民委员会通过村规民约对本条所涉事项作出规范的授权，以该区域属于非禁止区域为条件。 -/
def villageRulePermitted (areaProhibited usesVillageCovenant : Bool) : Bool :=
  !areaProhibited && usesVillageCovenant

theorem villageRulePermissionRequiresNonProhibitedArea
    (areaProhibited usesVillageCovenant : Bool)
    (h : villageRulePermitted areaProhibited usesVillageCovenant = true) :
    areaProhibited = false := by
  cases areaProhibited
  · rfl
  · simp [villageRulePermitted] at h

example : villageRulePermitted false true = true := by decide
example : villageRulePermitted true true = false := by decide
example : villageRulePermitted false false = false := by decide
```

</details>

### [娄底市农村住房建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55)

索引公布日 2026-10-22，施行日 2026-10-22。

> 第二十条　未经批准和定位放线，村民不得建设住房。
> 未经批准建设住房的，供水、供电、供气单位不得提供用水、用电、用气服务。
> 农村建筑工匠或者建筑施工企业应当严格按照定位放线位置、设计图纸、施工技术标准和操作规程施工，做好施工记录，保留施工资料。

[第 20 条 · 第一款，村民建房前置条件 · 查看 Lean 形式化](娄底市农村住房建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，村民建房前置条件。村民建设住房须经批准及定位放线。 -/
def article20Ready (approved settingOutComplete : Bool) : Bool :=
  approved && settingOutComplete

theorem article20_both_prerequisites (approved positioned : Bool) :
    article20Ready approved positioned = true ↔ approved = true ∧ positioned = true := by
  cases approved <;> cases positioned <;> decide

example : article20Ready true true = true := by decide
example : article20Ready true false = false := by decide
```

</details>

> 第二十六条　除依法不得拆除的情形外，村民原址改建住房的，应当在入住新房后六个月内拆除超出批准用地面积的原有住房；异地新建住房或者已经享受政府安置的，应当在入住新房后六个月内拆除原有住房。

[第 26 条 · 异地新建或享受政府安置时原有住房拆除 · 查看 Lean 形式化](娄底市农村住房建设管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 异地新建或享受政府安置时原有住房拆除。除依法不得拆除情形外，自入住新房起六个月内拆除原有住房。 -/
def article26Compliant
    (prohibitedToDemolish relocated governmentResettled demolished : Bool)
    (monthsFromMoveIn : Nat) : Bool :=
  prohibitedToDemolish || !(relocated || governmentResettled) ||
    (demolished && decide (monthsFromMoveIn ≤ 6))

theorem article26_month_six_is_in_time :
    article26Compliant false true false true 6 = true := by decide

example : article26Compliant true true false false 7 = true := by decide
example : article26Compliant false false true true 7 = false := by decide
```

</details>

> 第二十七条　下列原有宅基地，除依法不得拆除旧房的情形外，集体经济组织应当依法予以收回：
> （一）已经异地新建住房的；
> （二）已经享受政府安置的；
> （三）住房已经灭失且宅基地使用权人已经死亡的；
> （四）依法应当收回的其他情形。

[第 27 条 · 原有宅基地收回第一至三项 · 查看 Lean 形式化](娄底市农村住房建设管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原有宅基地收回第一至三项。依法不得拆除旧房时适用例外。第三项须住房已灭失且使用权人已死亡。 -/
def article27RecoveryRequired
    (protectedHouse relocated governmentResettled houseLost holderDeceased : Bool) : Bool :=
  !protectedHouse && (relocated || governmentResettled || (houseLost && holderDeceased))

theorem article27_loss_and_death (lost deceased : Bool) :
    article27RecoveryRequired false false false lost deceased = (lost && deceased) := by rfl

example : article27RecoveryRequired false false false true true = true := by decide
example : article27RecoveryRequired true true true true true = false := by decide
```

</details>

### [娄底市大熊山国家森林公园条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b)

索引公布日 2026-10-22，施行日 2026-10-22。

> 第五条　新化县人民政府设立的森林公园管理机构履行以下职责：
> （一）宣传、贯彻有关森林公园保护和管理的法律、法规；
> （二）组织森林公园总体规划、专项规划和详细规划的编制、修改和实施；
> （三）建立并实施森林公园生态环境保护、应急救援、交通管理、经营服务等方面的制度；
> （四）组织开展森林公园内自然和人文资源的调查、评估、登记等保护和管理工作；
> （五）负责建设、管理和维护森林公园内的公共基础设施；
> （六）负责森林公园旅游发展、旅游安全、经营秩序、环境卫生等工作；
> （七）开展森林防火、有害生物无公害防治等工作；
> （八）监督管理森林公园内的建设项目和有关活动；
> （九）负责森林公园的日常巡查；
> （十）依法处理森林公园内的违法行为；
> （十一）依法应当履行的其他职责。

[第 5 条 · 森林公园管理机构的规划及公共设施职责 · 查看 Lean 形式化](娄底市大熊山国家森林公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林公园管理机构的规划及公共设施职责。新化县人民政府设立的管理机构负责组织各级规划编制、修改和实施，负责公共基础设施建设、管理和维护。 -/
inductive ParkWork where
  | overallPlan | specialPlan | detailedPlan | publicInfrastructure | privateInfrastructure
def assignedPlanningOrInfrastructureWork (work : ParkWork) : Bool :=
  match work with
  | .overallPlan | .specialPlan | .detailedPlan | .publicInfrastructure => true
  | .privateInfrastructure => false
theorem managementHandlesPlanAndInfrastructure :
    assignedPlanningOrInfrastructureWork .detailedPlan = true ∧
    assignedPlanningOrInfrastructureWork .publicInfrastructure = true := ⟨rfl, rfl⟩
example : assignedPlanningOrInfrastructureWork .overallPlan = true := rfl
example : assignedPlanningOrInfrastructureWork .privateInfrastructure = false := rfl
```

</details>

> 第六条　对本条例授权森林公园管理机构实施行政处罚的事项，森林公园管理机构应当依法履行职责。
> 对于本条例未授权森林公园管理机构实施行政处罚的事项，有关部门可以在其法定权限内委托森林公园管理机构实施行政处罚。
> 对于本条例未授权、有关部门未委托森林公园管理机构实施行政处罚的事项，森林公园管理机构发现违法行为后，应当予以劝阻并告知有关部门处理，有关部门应当及时处理并将处理结果书面告知森林公园管理机构。

[第 6 条 · 行政处罚权限与移交 · 查看 Lean 形式化](娄底市大熊山国家森林公园条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚权限与移交。有条例授权则依法履职，未授权可依法定权限接受委托，均无而发现违法时劝阻并告知有关部门，由其及时处理并书面反馈。 -/
inductive ParkPenaltyRoute where
  | statutory | delegated | referralAndWrittenReply | noDetectedViolation
  deriving DecidableEq
def parkPenaltyRoute (authorized validDelegation violationDetected : Bool) : ParkPenaltyRoute :=
  if authorized then .statutory
  else if validDelegation then .delegated
  else if violationDetected then .referralAndWrittenReply
  else .noDetectedViolation
theorem detectedViolationRequiresReferral : parkPenaltyRoute false false true = .referralAndWrittenReply := rfl
example : parkPenaltyRoute false true true = .delegated := rfl
example : parkPenaltyRoute false false false ≠ .referralAndWrittenReply := by decide
```

</details>

> 第十九条　任何单位和个人未经批准，不得擅自引进、释放或者丢弃外来物种。
> 任何单位和个人不得运输、携带、使用未经检疫的动植物、木材、木制品包装材料和木制电（光）缆盘。

[第 19 条 · 外来物种相关行为的审批限制 · 查看 Lean 形式化](娄底市大熊山国家森林公园条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外来物种相关行为的审批限制。单位或个人未经批准擅自引进、释放或者丢弃外来物种，适用第一款禁止规则。 -/
inductive ApprovalControlledAct where
  | introduce | release | discard | other
def prohibitedUnderFirstParagraph (act : ApprovalControlledAct) (alienSpecies approved : Bool) : Bool :=
  let controlled := match act with
    | .introduce | .release | .discard => true
    | .other => false
  controlled && alienSpecies && !approved
theorem unapprovedAlienReleaseProhibited :
    prohibitedUnderFirstParagraph .release true false = true := rfl
example : prohibitedUnderFirstParagraph .discard true false = true := rfl
example : prohibitedUnderFirstParagraph .introduce true true = false := rfl
```

</details>

### [娄底市孙水河保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3)

索引公布日 2026-10-22，施行日 2026-10-22。

> 第十九条　直接或者间接向孙水河流域水体排放工业废水、医疗污水以及其他按照规定应当取得排污许可证方可排放废水、污水的企业事业单位和其他生产经营者，应当取得入河排污口设置许可和排污许可证；城镇污水集中处理设施的运营单位，也应当取得入河排污口设置许可和排污许可证。
> 禁止企业事业单位和其他生产经营者无入河排污口设置许可、排污许可证或者违反排污许可证的规定向孙水河流域水体排放前款规定的废水、污水。

[第 19 条 · 第一款，孙水河流域排放许可 · 查看 Lean 形式化](娄底市孙水河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，孙水河流域排放许可。许可规定覆盖相关排放单位及城镇污水集中处理设施运营单位。 -/
def article19Compliant (regulatedDischarger treatmentOperator outletPermit dischargePermit : Bool) : Bool :=
  !(regulatedDischarger || treatmentOperator) || (outletPermit && dischargePermit)

theorem article19_requires_both_permits (outlet discharge : Bool) :
    article19Compliant false true outlet discharge = (outlet && discharge) ∧
    article19Compliant true false outlet discharge = (outlet && discharge) := by
  constructor <;> rfl

example : article19Compliant false true true true = true := by decide
example : article19Compliant true false false true = false := by decide
```

</details>

> 第二十二条　孙水河流域县级以上人民政府应当在孙水河流域依法划定禁止建设畜禽养殖场、养殖小区的区域。禁止建设畜禽养殖场、养殖小区的区域和禁养畜禽的规模应当向社会公布。
> 禁养区范围内现有的畜禽养殖场、养殖小区，应当依法限期退出。

[第 22 条 · 第二款，禁养区内现有养殖场和养殖小区退出 · 查看 Lean 形式化](娄底市孙水河保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，禁养区内现有养殖场和养殖小区退出。禁养区内现有的养殖场、小区应当依法限期退出。 -/
def article22ExitRequired (insideZone existingFarm existingCommunity : Bool) : Bool :=
  insideZone && (existingFarm || existingCommunity)

theorem article22_existing_facilities_must_exit (farm community : Bool) :
    article22ExitRequired true farm community = (farm || community) := by rfl

example : article22ExitRequired true false true = true := by decide
example : article22ExitRequired false true true = false := by decide
```

</details>

> 第四十五条　违反本条例第三十条第二款规定，运输危险化学品的车辆未经批准进入孙水河流域饮用水水源保护区，由孙水河流域县级以上人民政府公安机关责令改正，处五万元以上十万元以下罚款；经批准进入，但未采取适当的防护措施、配备必要的防护用品和应急救援器材的，由孙水河流域县级以上人民政府交通运输主管部门责令改正，处五万元以上十万元以下罚款。

[第 45 条 · 仅建模两类既定违法情形的执法主体、责令改正及罚款幅度。执法机关均属于孙水河流域县级以上人民政府 · 查看 Lean 形式化](娄底市孙水河保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅建模两类既定违法情形的执法主体、责令改正及罚款幅度。执法机关均属于孙水河流域县级以上人民政府。未经批准进入保护区的由公安机关处理。经批准进入但仍违反法定防护和配备义务的由交通运输主管部门处理。两类情形均须责令改正，罚款为五万元以上十万元以下。 -/
inductive Article45Violation where
  | unauthorizedEntry
  | approvedEntryWithUnmetDuties
  deriving DecidableEq

inductive Article45Authority where
  | publicSecurity
  | transport
  deriving DecidableEq

def article45Authority : Article45Violation → Article45Authority
  | .unauthorizedEntry => .publicSecurity
  | .approvedEntryWithUnmetDuties => .transport

def article45Enforcement (violation : Article45Violation)
    (authority : Article45Authority) (ordersCorrection : Bool) (fineYuan : Nat) : Prop :=
  authority = article45Authority violation ∧ ordersCorrection = true ∧
    50000 ≤ fineYuan ∧ fineYuan ≤ 100000

theorem article45_enforcement (ordersCorrection : Bool) (fineYuan : Nat) :
    (article45Enforcement .unauthorizedEntry .publicSecurity ordersCorrection fineYuan ∧
      article45Enforcement .approvedEntryWithUnmetDuties .transport ordersCorrection fineYuan) ↔
    ordersCorrection = true ∧ 50000 ≤ fineYuan ∧ fineYuan ≤ 100000 := by
  constructor
  · intro h
    exact h.1.2
  · intro h
    exact ⟨⟨rfl, h⟩, ⟨rfl, h⟩⟩

example : article45Enforcement .unauthorizedEntry .publicSecurity true 50000 := by
  unfold article45Enforcement article45Authority
  decide

example : article45Enforcement .approvedEntryWithUnmetDuties .transport true 100000 := by
  unfold article45Enforcement article45Authority
  decide

example : ¬ article45Enforcement .approvedEntryWithUnmetDuties .publicSecurity true 50000 := by
  unfold article45Enforcement article45Authority
  decide

example : ¬ article45Enforcement .unauthorizedEntry .publicSecurity true 100001 := by
  unfold article45Enforcement article45Authority
  decide
```

</details>

### [娄底市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f)

索引公布日 2021-10-13，施行日 2021-11-20。

> 第十三条　公民应当遵守下列乡村文明行为规范：
> （一）遵守村民自治章程、村规民约；
> （二）保持房屋周边卫生整洁，不随意堆放垃圾、柴草、土石等杂物；
> （三）圈养家禽，保持家禽家畜圈舍卫生，不影响周边环境；
> （四）不在公路上晾晒粮食；
> （五）不随意丢弃农药化肥包装物、塑料薄膜等废弃物；
> （六）其他维护乡村文明的行为规范。

[第 13 条 · 乡村文明规范，第二至四项 · 查看 Lean 形式化](娄底市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村文明规范，第二至四项。覆盖房屋周边卫生、家禽圈养及圈舍卫生和环境影响、公路晾晒粮食。 -/
def article13Compliant (yardClean pilesWaste pensPoultry penClean
    disturbsEnvironment driesGrainOnRoad : Bool) : Bool :=
  yardClean && !pilesWaste && pensPoultry && penClean &&
    !disturbsEnvironment && !driesGrainOnRoad

theorem article13_road_drying_fails :
    article13Compliant true false true true false true = false := by decide

example : article13Compliant true false true true false false = true := by decide
example : article13Compliant true false false true false false = false := by decide
```

</details>

### [娄底市资江保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902)

索引公布日 2021-12-27，施行日 2022-03-01。

> 第十六条　市、资江流域县（市）人民政府农业农村、生态环境等有关主管部门应当指导农业生产者科学合理施用化肥和农药，推广有机肥使用，推进农作物秸秆资源化利用、农用薄膜与农业投入品包装回收处置，净化农田排水及地表径流，防止农业面源污染。

[第 16 条 · 农业主管部门相关工作，农用薄膜和包装回收处置 · 查看 Lean 形式化](娄底市资江保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业主管部门相关工作，农用薄膜和包装回收处置。推进农用薄膜和农业投入品包装两类废弃物的回收处置。 -/
def article16RecoveryCoverage (film packaging : Bool) : Bool := film && packaging

theorem article16_film_alone_is_insufficient :
    article16RecoveryCoverage true false = false := by decide

example : article16RecoveryCoverage true true = true := by decide
example : article16RecoveryCoverage false true = false := by decide
```

</details>

### [娄底市户外广告和招牌设置管理规定](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a)

索引公布日 2026-02-26。

> 第十四条　本规定自2026年5月1日起施行。

[第 14 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [娄底市人民代表大会及其常务委员会制定地方性法规条例](原文/娄底市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](娄底市人民代表大会及其常务委员会制定地方性法规条例.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 派员职责核对](条文补录2801.lean#L13) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 14 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 决定审批主体](条文补录2201.lean#L12) · [第 20 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L39) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 数量下限](条文补录101.lean#L26) · [第 29 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 30 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 32 条 · 过半数](条文补录101.lean#L37) · [第 33 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 34 条 · 期限余量](数值规则.lean#L11) · [第 35 条 · 日数余量](条文补录001.lean#L14) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 37 条 · 决定审批主体](条文补录2201.lean#L25) · [第 38 条 · 日数余量](条文补录001.lean#L29) · [第 39 条 · 编制文件](条文补录1601.lean#L12) · [第 40 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 41 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 42 条 · 并列行为核对](条文补录2301.lean#L12) · [第 43 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [44](娄底市人民代表大会及其常务委员会制定地方性法规条例.lean#L28) · [第 45 条 · 报告报送要求](条文补录2401.lean#L11) · [第 46 条 · 期间授权分支核对](条文补录3701.lean#L54) · [第 47 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 48 条 · 条件义务](条文补录401.lean#L41) · [第 49 条 · 主体许可行为](条文补录901.lean#L12) · [第 50 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 51 条 · 何时开始施行](条文补录001.lean#L42) |
| [娄底市仙女寨区域生态环境保护条例](原文/娄底市仙女寨区域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 义务](行为规范001.lean#L19) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [6](娄底市仙女寨区域生态环境保护条例.lean#L11) · [第 7 条 · 办理管理主体](条文补录2201.lean#L38) · [第 8 条 · 制定编制主体](条文补录2201.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L23) · [第 10 条 · 协调关系核对](条文补录2701.lean#L12) · [11](娄底市仙女寨区域生态环境保护条例.lean#L31) · [第 12 条 · 条件义务](条文补录401.lean#L54) · [第 13 条 · 及时办理](条文补录1201.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L27) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L31) · [第 17 条 · 办理程度核对](条文补录2501.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L35) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 20 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 21 条 · 禁止行为](条文补录001.lean#L55) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L39) · [第 24 条 · 义务](行为规范001.lean#L43) · [第 25 条 · 罚款区间](条文补录001.lean#L78) · [第 26 条 · 倍数罚款](条文补录101.lean#L52) · [第 27 条 · 罚款区间](数值规则.lean#L24) · [第 28 条 · 罚款区间](条文补录001.lean#L92) · [第 29 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 30 条 · 任一情形](条文补录001.lean#L111) · [第 31 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 32 条 · 何时开始施行](条文补录14201.lean#L14) |
| [娄底市促进先进材料产业发展若干规定](原文/娄底市促进先进材料产业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749) | 13 | [第 1 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 2 条 · 直接负责事项](条文补录801.lean#L26) · [第 3 条 · 并列五项任务](条文补录1101.lean#L13) · [第 4 条 · 并列四项任务](条文补录1101.lean#L26) · [第 5 条 · 层级履行核对](条文补录4701.lean#L13) · [第 6 条 · 并列三项任务](条文补录1101.lean#L39) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 8 条 · 并列两项任务](条文补录1101.lean#L52) · [9](娄底市促进先进材料产业发展若干规定.lean#L11) · [第 10 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 12 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 13 条 · 何时开始施行](条文补录001.lean#L128) |
| [娄底市农村人居环境治理条例](原文/娄底市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 主体许可行为](条文补录901.lean#L25) · [第 4 条 · 按项核对列明工作](条文补录9301.lean#L29) · [第 5 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 6 条 · 条件义务](条文补录401.lean#L67) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 9 条 · 罚款区间](条文补录001.lean#L141) · [第 10 条 · 罚款上限](条文补录101.lean#L67) · [第 11 条 · 罚款区间](条文补录001.lean#L165) · [第 12 条 · 罚款区间](数值规则.lean#L38) · [13](娄底市农村人居环境治理条例.lean#L11) · [第 14 条 · 鼓励事项](条文补录1501.lean#L12) · [第 15 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 16 条 · 何时开始施行](条文补录14201.lean#L28) |
| [娄底市农村住房建设管理条例](原文/娄底市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 主体许可行为](条文补录901.lean#L38) · [第 7 条 · 阶段义务](条文补录501.lean#L28) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 9 条 · 主体许可行为](条文补录901.lean#L51) · [第 10 条 · 明示途径核对](条文补录2701.lean#L25) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 12 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 13 条 · 清单义务适用](条文补录2001.lean#L13) · [第 14 条 · 日数余量](条文补录001.lean#L179) · [第 15 条 · 工作日数余量](条文补录001.lean#L193) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 17 条 · 任一情形](条文补录001.lean#L208) · [第 18 条 · 义务](行为规范001.lean#L50) · [第 19 条 · 期限余量](数值规则.lean#L54) · [20](娄底市农村住房建设管理条例.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L54) · [第 22 条 · 条件义务](条文补录401.lean#L80) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 24 条 · 工作日数余量](条文补录001.lean#L231) · [第 25 条 · 义务与禁止](条文补录601.lean#L14) · [26](娄底市农村住房建设管理条例.lean#L28) · [27](娄底市农村住房建设管理条例.lean#L45) · [第 28 条 · 义务与禁止](条文补录601.lean#L27) · [第 29 条 · 制定编制主体](条文补录2201.lean#L64) · [第 30 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 31 条 · 任一情形](条文补录001.lean#L247) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 33 条 · 罚款区间](条文补录001.lean#L265) · [第 34 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 35 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 36 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 37 条 · 何时开始施行](条文补录14401.lean#L14) |
| [娄底市大熊山国家森林公园条例](原文/娄底市大熊山国家森林公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L61) · [5](娄底市大熊山国家森林公园条例.lean#L11) · [6](娄底市大熊山国家森林公园条例.lean#L39) · [第 7 条 · 制定编制主体](条文补录2201.lean#L77) · [第 8 条 · 期限余量](数值规则.lean#L67) · [第 9 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 10 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 11 条 · 清单禁止适用](条文补录2001.lean#L41) · [第 12 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L65) · [第 16 条 · 分项禁止](条文补录301.lean#L14) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [19](娄底市大熊山国家森林公园条例.lean#L58) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 22 条 · 会同办理](条文补录1201.lean#L26) · [第 23 条 · 义务与禁止](条文补录601.lean#L40) · [第 24 条 · 鼓励事项](条文补录1501.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L69) · [第 26 条 · 并列三项任务](条文补录1101.lean#L78) · [第 27 条 · 规定要求核对](条文补录1401.lean#L39) · [第 28 条 · 义务](行为规范001.lean#L73) · [第 29 条 · 义务](行为规范001.lean#L77) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 31 条 · 义务](行为规范001.lean#L81) · [第 32 条 · 罚款区间](条文补录001.lean#L280) · [第 33 条 · 罚款区间](条文补录001.lean#L294) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 36 条 · 何时开始施行](条文补录14201.lean#L42) |
| [娄底市孙水河保护条例](原文/娄底市孙水河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L88) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L92) · [第 8 条 · 义务](行为规范001.lean#L96) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 11 条 · 村居委员会职责](条文补录701.lean#L14) · [第 12 条 · 直接负责事项](条文补录801.lean#L56) · [第 13 条 · 义务](行为规范001.lean#L100) · [第 14 条 · 义务](行为规范001.lean#L104) · [第 15 条 · 义务](行为规范001.lean#L108) · [第 16 条 · 义务](行为规范001.lean#L112) · [第 17 条 · 职责分工事项](条文补录801.lean#L71) · [第 18 条 · 义务](行为规范001.lean#L116) · [19](娄底市孙水河保护条例.lean#L11) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 21 条 · 会同办理](条文补录1201.lean#L52) · [22](娄底市孙水河保护条例.lean#L28) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 24 条 · 周期办理](条文补录1201.lean#L65) · [第 25 条 · 义务](行为规范001.lean#L120) · [第 26 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L124) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 29 条 · 义务](行为规范001.lean#L128) · [第 30 条 · 条件义务](条文补录401.lean#L93) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 32 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 33 条 · 义务](行为规范001.lean#L132) · [第 34 条 · 会同办理](条文补录1201.lean#L78) · [第 35 条 · 义务](行为规范001.lean#L136) · [第 36 条 · 义务](行为规范001.lean#L140) · [第 37 条 · 义务](行为规范001.lean#L144) · [第 38 条 · 罚款区间](条文补录001.lean#L308) · [第 39 条 · 罚款区间](条文补录001.lean#L322) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 41 条 · 罚款区间](数值规则.lean#L83) · [第 42 条 · 罚款上限](条文补录101.lean#L81) · [第 43 条 · 罚款区间](条文补录001.lean#L341) · [第 44 条 · 罚款区间](条文补录001.lean#L354) · [45](娄底市孙水河保护条例.lean#L53) · [第 46 条 · 罚款区间](条文补录001.lean#L368) · [第 47 条 · 任一情形](条文补录001.lean#L381) · [第 48 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 49 条 · 指定事件之后的办理记录](条文补录14402.lean#L10) |
| [娄底市文明行为促进条例](原文/娄底市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L42) · [第 3 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L58) · [第 5 条 · 村居委员会职责](条文补录701.lean#L27) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 7 条 · 清单义务适用](条文补录2001.lean#L83) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 9 条 · 清单义务适用](条文补录2001.lean#L97) · [第 10 条 · 清单义务适用](条文补录2001.lean#L111) · [第 11 条 · 清单义务适用](条文补录2001.lean#L125) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [13](娄底市文明行为促进条例.lean#L11) · [第 14 条 · 清单义务适用](条文补录2001.lean#L139) · [第 15 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 17 条 · 鼓励事项](条文补录1501.lean#L40) · [第 18 条 · 制定文件](条文补录1601.lean#L77) · [第 19 条 · 层级履行核对](条文补录4701.lean#L28) · [第 20 条 · 义务](行为规范001.lean#L151) · [第 21 条 · 鼓励事项](条文补录1501.lean#L54) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 23 条 · 并列义务](条文补录401.lean#L106) · [第 24 条 · 会同办理](条文补录1201.lean#L117) · [第 25 条 · 并列两项任务](条文补录1101.lean#L91) · [第 26 条 · 罚款区间](条文补录001.lean#L452) · [第 27 条 · 罚款区间](条文补录001.lean#L467) · [第 28 条 · 罚款区间](数值规则.lean#L96) · [第 29 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 30 条 · 条件义务](条文补录401.lean#L119) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 32 条 · 何时开始施行](条文补录001.lean#L481) |
| [娄底市资江保护条例](原文/娄底市资江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 3 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 鼓励事项](条文补录1501.lean#L96) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 7 条 · 并列两项任务](条文补录1101.lean#L117) · [第 8 条 · 并列依据核对](条文补录2301.lean#L40) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 10 条 · 义务](行为规范001.lean#L227) · [第 11 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L231) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 14 条 · 并列两项任务](条文补录1101.lean#L130) · [第 15 条 · 并列义务](条文补录401.lean#L132) · [16](娄底市资江保护条例.lean#L11) · [第 17 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 21 条 · 义务](行为规范001.lean#L235) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 25 条 · 明示途径核对](条文补录2701.lean#L51) · [第 26 条 · 明示途径核对](条文补录2701.lean#L64) · [第 27 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 29 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 30 条 · 并列三项任务](条文补录1101.lean#L143) · [第 31 条 · 明列经办方与办理记录](条文补录15001.lean#L12) · [第 32 条 · 及时办理](条文补录1201.lean#L169) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 34 条 · 并列两项任务](条文补录1101.lean#L156) · [第 35 条 · 并列三项任务](条文补录1101.lean#L169) · [第 36 条 · 协同职责核对](条文补录2801.lean#L52) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 39 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 40 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 41 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 42 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 43 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 44 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 45 条 · 任一情形](条文补录001.lean#L677) · [第 46 条 · 法律法规转致](条文补录1001.lean#L39) · [第 47 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 48 条 · 何时开始施行](条文补录001.lean#L694) |
| [娄底市户外广告和招牌设置管理规定](原文/娄底市户外广告和招牌设置管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 规定要求核对](条文补录1401.lean#L52) · [第 6 条 · 规划方案核对](条文补录1401.lean#L65) · [第 7 条 · 任一情形](条文补录001.lean#L400) · [第 8 条 · 任一情形](条文补录001.lean#L421) · [第 9 条 · 数量上限](条文补录101.lean#L92) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 11 条 · 及时办理](条文补录1201.lean#L91) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 13 条 · 罚款区间](条文补录001.lean#L438) · [14](施行日期.lean#L1) |
| [娄底市机动车停车管理条例](原文/娄底市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178) | 16 | [第 1 条 · 地域和事项](条文补录301.lean#L80) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 3 条 · 义务](行为规范001.lean#L158) · [第 4 条 · 鼓励事项](条文补录1501.lean#L68) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 6 条 · 罚款区间](条文补录001.lean#L494) · [第 7 条 · 义务](行为规范001.lean#L162) · [第 8 条 · 义务](行为规范001.lean#L166) · [第 9 条 · 罚款区间](条文补录001.lean#L510) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 11 条 · 罚款区间](数值规则.lean#L109) · [第 12 条 · 分项义务](条文补录301.lean#L97) · [第 13 条 · 分项义务](条文补录301.lean#L117) · [第 14 条 · 并列两项任务](条文补录1101.lean#L104) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 16 条 · 何时开始施行](条文补录001.lean#L532) |
| [娄底市湄江风景名胜区条例](原文/娄底市湄江风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L173) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 7 条 · 义务](行为规范001.lean#L177) · [第 8 条 · 并列行为核对](条文补录2301.lean#L26) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L181) · [第 12 条 · 禁止事项正反记录核对](条文补录9701.lean#L32) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 14 条 · 阶段义务](条文补录501.lean#L54) · [第 15 条 · 规划方案核对](条文补录1401.lean#L78) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 18 条 · 及时办理](条文补录1201.lean#L130) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L185) · [第 22 条 · 义务](行为规范001.lean#L189) · [第 23 条 · 义务](行为规范001.lean#L193) · [第 24 条 · 义务](行为规范001.lean#L197) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L201) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 28 条 · 禁止行为](条文补录001.lean#L545) · [第 29 条 · 分项禁止](条文补录301.lean#L137) · [第 30 条 · 义务](行为规范001.lean#L205) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 33 条 · 义务](行为规范001.lean#L209) · [第 34 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 36 条 · 义务](行为规范001.lean#L213) · [第 37 条 · 罚款区间](条文补录001.lean#L570) · [第 38 条 · 罚款区间](数值规则.lean#L126) · [第 39 条 · 罚款区间](条文补录001.lean#L583) · [第 40 条 · 罚款区间](条文补录001.lean#L597) · [第 41 条 · 罚款区间](条文补录001.lean#L612) · [第 42 条 · 任一情形](条文补录001.lean#L631) · [第 43 条 · 任一情形](条文补录001.lean#L647) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 45 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 46 条 · 何时开始施行](条文补录14201.lean#L56) |
| [娄底市电动汽车充电设施管理规定](原文/娄底市电动汽车充电设施管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301972026f44a1762) | 9 | [第 1 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 3 条 · 义务](行为规范001.lean#L220) · [第 4 条 · 标准规范核对](条文补录1401.lean#L91) · [第 5 条 · 鼓励事项](条文补录1501.lean#L82) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 立即办理](条文补录1201.lean#L156) · [第 8 条 · 罚款区间](数值规则.lean#L139) · [第 9 条 · 何时开始施行](条文补录001.lean#L664) |
