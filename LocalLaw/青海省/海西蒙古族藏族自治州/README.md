# 海西蒙古族藏族自治州地方性法规

[返回青海省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 10 件**　共归档 10 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 364 / 364 个可计条号，其中 354 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf)

索引公布日 2024-07-08，施行日 2024-08-01。

> 第五条　自治州人民代表大会及其常务委员会根据本行政区域的具体情况和实际需要，在不与宪法、法律、行政法规和本省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对制定地方性法规事项另有规定的，从其规定。

[第 5 条 · 州人大及其常委会制定地方性法规的一般条件 · 查看 Lean 形式化](海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州人大及其常委会制定地方性法规的一般条件。限定列举事项的一般立法路径，法律有另行规定时退出该路径。 -/
def ordinaryLegislation (localNeed listedMatter superiorConflict specialLaw : Bool) : Bool :=
  localNeed && listedMatter && !superiorConflict && !specialLaw

theorem conflictBlocksOrdinaryRoute (need matter special : Bool) : ordinaryLegislation need matter true special = false := by
  simp [ordinaryLegislation]

example : ordinaryLegislation true true false false = true := by decide
example : ordinaryLegislation true true false true = false := by decide
```

</details>

> 第二十一条　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，进行统一审议，向主席团提出审议结果报告和草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。

[第 21 条 · 列入州人大会议议程的法规案审议与印发 · 查看 Lean 形式化](海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入州人大会议议程的法规案审议与印发。核对统一审议、报告和修改稿提交、重要不同意见说明及主席团审议通过。 -/
def circulationReady (reviewed report draft dissent explained approved : Bool) : Bool :=
  reviewed && report && draft && (!dissent || explained) && approved

theorem omittedDissentBlocksCirculation (reviewed report draft approved : Bool) : circulationReady reviewed report draft true false approved = false := by
  simp [circulationReady]

example : circulationReady true true true true true true = true := by decide
example : circulationReady true true true true false true = false := by decide
```

</details>

> 第三十一条　常务委员会会议第一次审议地方性法规案，听取提案人的说明。会议对地方性法规草案的合法性、必要性、可行性及可操作性等主要问题进行审议。
> 常务委员会会议第二次审议地方性法规案，听取法制委员会关于地方性法规草案审议结果报告和修改情况及主要问题的汇报。会议对地方性法规草案修改稿的重点、难点及主要分歧意见进行审议。

[第 31 条 · 常委会会议前两次审议地方性法规案 · 查看 Lean 形式化](海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议前两次审议地方性法规案。按审次核对听取说明或汇报的主体及相应审议事项。 -/
def reviewComplete (reading : Nat) (sponsorExplanation committeeReport mainIssues revisedIssues : Bool) : Bool :=
  match reading with
  | 1 => sponsorExplanation && mainIssues
  | 2 => committeeReport && revisedIssues
  | _ => false

theorem firstReviewDoesNotSatisfySecond :
    reviewComplete 1 true false true false = true ∧
    reviewComplete 2 true false true false = false := by decide

example : reviewComplete 2 false true false true = true := by decide
example : reviewComplete 2 false true false false = false := by decide
```

</details>

> 第五十一条　自治州人民代表大会闭会期间，常务委员会可以对州人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。

[第 51 条 · 闭会期间常委会对州人大制定的地方性法规作部分补充和修改 · 查看 Lean 形式化](海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间常委会对州人大制定的地方性法规作部分补充和修改。核对闭会、制定主体、修改范围和基本原则限制。 -/
def partialAmendmentAllowed (inRecess enactedByCongress partialChange principleConflict : Bool) : Bool :=
  inRecess && enactedByCongress && partialChange && !principleConflict

theorem principleConflictBlocksAmendment (recess congress partialChange : Bool) : partialAmendmentAllowed recess congress partialChange true = false := by
  simp [partialAmendmentAllowed]

example : partialAmendmentAllowed true true true false = true := by decide
example : partialAmendmentAllowed false true true false = false := by decide
```

</details>

### [海西蒙古族藏族自治州农牧区人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f)

索引公布日 2024-09-10，施行日 2024-10-01。

> 第十四条　政府建设的农牧区人居环境治理基础设施可以选择以下运营维护方式：
> （一）由乡镇人民政府、街道办事处运营维护；
> （二）委托所在村民委员会运营维护；
> （三）通过招投标、竞争性谈判等公平竞争方式确定符合条件的单位运营维护。
> 村民自筹自建的农牧区人居环境治理基础设施，可以由所有权人自行管理或者参照前款规定的方式运营维护。

[第 14 条 · 两款 · 查看 Lean 形式化](海西蒙古族藏族自治州农牧区人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款。政府建设的设施可由乡镇政府或街道办事处、受委托的所在村委会或经公平竞争确定的合格单位运营维护；村民自筹自建的设施还可由所有权人自行管理。 -/
inductive MaintenanceMode where
  | townshipOrSubdistrict
  | delegatedLocalCommittee
  | qualifiedUnitSelectedFairly
  | ownerManaged

def maintenanceAllowed (residentBuiltAndFunded : Bool) (mode : MaintenanceMode) : Bool :=
  match mode with
  | .ownerManaged => residentBuiltAndFunded
  | _ => true

theorem ownerManagementForResidentBuilt :
    maintenanceAllowed true .ownerManaged = true ∧
    maintenanceAllowed false .ownerManaged = false := ⟨rfl, rfl⟩

example : maintenanceAllowed false .qualifiedUnitSelectedFairly = true := by decide
example : maintenanceAllowed false .ownerManaged = false := by decide
```

</details>

> 第四十条　违反本条例第三十八条规定的，由县级以上人民政府相关职能部门给予警告，并责令限期改正；逾期不改正的，处五百元以下罚款。

[第 40 条 · 罚款部分 · 查看 Lean 形式化](海西蒙古族藏族自治州农牧区人居环境治理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款部分。违反第三十八条并经责令限期改正后逾期不改正的，适用五百元以下罚款。 -/
def fineWithinArticle (article38Violation orderedToCorrect overdueUncorrected : Bool)
    (yuan : Nat) : Bool :=
  article38Violation && orderedToCorrect && overdueUncorrected &&
    decide (0 < yuan ∧ yuan ≤ 500)

theorem fineLimitAtFiveHundred :
    fineWithinArticle true true true 500 = true ∧
    fineWithinArticle true true true 501 = false := by decide

example : fineWithinArticle true true true 350 = true := by decide
example : fineWithinArticle true true false 350 = false := by decide
```

</details>

### [海西蒙古族藏族自治州冷湖天文观测环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed)

索引公布日 2022-10-13，施行日 2023-01-01。

> 第二条　冷湖天文观测环境保护、开发、利用及其管理活动，适用于本条例。

[第 2 条 · 全文 · 查看 Lean 形式化](海西蒙古族藏族自治州冷湖天文观测环境保护条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。冷湖天文观测环境保护、开发、利用和管理适用本条例。 -/
def observatoryScope2 (lenghuAstronomicalEnvironment protection development use management : Bool) : Bool := lenghuAstronomicalEnvironment && (protection || development || use || management)
theorem observatoryScope2Positive : observatoryScope2 true false false true false = true := rfl
example : observatoryScope2 true false false true false = true := rfl
example : observatoryScope2 false true false true true = false := rfl
```

</details>

> 第八条　自治州冷湖科技创新产业园区管理委员会（以下简称科创园管委会）在自治州科学技术主管部门指导下负责冷湖天文观测环境保护日常工作。

[第 8 条 · 全文 · 查看 Lean 形式化](海西蒙古族藏族自治州冷湖天文观测环境保护条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。科创园管委会在自治州科技主管部门指导下承担冷湖天文观测环境保护日常工作。 -/
def observatoryAdministration8 (scienceParkCommittee prefectureScienceAuthorityGuidance dailyProtection workInLenghu : Bool) : Bool := scienceParkCommittee && prefectureScienceAuthorityGuidance && dailyProtection && workInLenghu
theorem observatoryAdministration8Positive : observatoryAdministration8 true true true true = true := rfl
example : observatoryAdministration8 true true true true = true := rfl
example : observatoryAdministration8 true false true true = false := rfl
```

</details>

> 第九条　冷湖天文观测环境暗夜保护核心区内，严格控制光源种类和亮度，所有户外固定夜间照明设施的照射方向应当低于水平线向下30度。
> 冷湖天文观测环境暗夜保护缓冲区内，所有户外固定夜间照明设施的照射方向应当控制在水平线以下。

[第 9 条 · 暗夜保护核心区及缓冲区的户外固定夜间照明 · 查看 Lean 形式化](海西蒙古族藏族自治州冷湖天文观测环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暗夜保护核心区及缓冲区的户外固定夜间照明。以千分之一度为计量单位，水平线为零且向下为正，核心区照射方向须向下超过30度，缓冲区须向下超过0度。 -/
inductive DarkSkyLightingZone where
  | core | buffer

def fixedNightLightDirectionComplies
    (zone : DarkSkyLightingZone) (downwardMillidegrees : Int) : Prop :=
  match zone with
  | .core => 30000 < downwardMillidegrees
  | .buffer => 0 < downwardMillidegrees

theorem coreLightDirectionMeetsBufferThreshold (angle : Int)
    (h : fixedNightLightDirectionComplies .core angle) :
    fixedNightLightDirectionComplies .buffer angle := by
  change (30000 : Int) < angle at h
  change (0 : Int) < angle
  omega

example : fixedNightLightDirectionComplies .core 30001 := by
  unfold fixedNightLightDirectionComplies
  decide

example : ¬ fixedNightLightDirectionComplies .core 30000 := by
  unfold fixedNightLightDirectionComplies
  decide

example : ¬ fixedNightLightDirectionComplies .buffer 0 := by
  unfold fixedNightLightDirectionComplies
  decide
```

</details>

> 第十条　冷湖天文观测环境暗夜保护核心区内拟规划建设项目应当由项目建设单位组织开展天文观测环境影响专项评价，评价报告应当经自治州科学技术主管部门审批；暗夜保护缓冲区内拟规划建设项目，应当向自治州科学技术主管部门备案。
> 冷湖天文观测环境暗夜保护核心区内禁止规划建设对当地天文观测环境产生影响的项目，禁止开展影响天文观测环境的活动。

[第 10 条 · 暗夜保护核心区及缓冲区拟规划建设项目 · 查看 Lean 形式化](海西蒙古族藏族自治州冷湖天文观测环境保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暗夜保护核心区及缓冲区拟规划建设项目。核心区项目由建设单位组织专项评价并取得州科技主管部门对报告的审批，且禁止规划建设影响当地天文观测环境的项目。缓冲区项目须备案。 -/
inductive DarkSkyProjectZone where
  | core | buffer

def meetsObservatoryProjectRequirements
    (zone : DarkSkyProjectZone)
    (assessmentOrganized reportApproved filed affectsObservations : Bool) : Prop :=
  match zone with
  | .core =>
    assessmentOrganized = true ∧ reportApproved = true ∧ affectsObservations = false
  | .buffer => filed = true

theorem approvedCoreProjectFailsIfItAffectsObservations (filed : Bool) :
    ¬ meetsObservatoryProjectRequirements .core true true filed true := by
  simp [meetsObservatoryProjectRequirements]

example : meetsObservatoryProjectRequirements .core true true false false := by
  unfold meetsObservatoryProjectRequirements
  decide

example : meetsObservatoryProjectRequirements .buffer false false true false := by
  unfold meetsObservatoryProjectRequirements
  decide

example : ¬ meetsObservatoryProjectRequirements .buffer true true false false := by
  unfold meetsObservatoryProjectRequirements
  decide
```

</details>

### [海西蒙古族藏族自治州城镇管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08)

索引公布日 2017-10-11，施行日 2017-12-01。

> 第二十三条　城镇公共设施在验收合格后应当按合同约定的时间或者规定的时间办理移交接管手续。未完成移交的，由建设单位负责养护管理；已完成移交的，由城镇管理主管部门直接负责管理或者通过招标等方式确定的管理单位负责管理。

[第 23 条 · 公共设施移交及养护管理 · 查看 Lean 形式化](海西蒙古族藏族自治州城镇管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施移交及养护管理。验收合格后按合同约定或规定时间办理移交接管。未移交由建设单位养护管理，已移交由主管部门或依法确定的管理单位管理。 -/
inductive Article23Manager where
  | builder
  | authority
  | selectedOperator
  deriving DecidableEq

def facilityHandoverDue (accepted deadlineReached : Bool) : Bool :=
  accepted && deadlineReached

def facilityManagerAllowed (handedOver : Bool) (manager : Article23Manager) : Bool :=
  if handedOver then
    decide (manager = .authority ∨ manager = .selectedOperator)
  else
    decide (manager = .builder)

theorem builderMaintainsBeforeHandover (manager : Article23Manager) :
    facilityManagerAllowed false manager = true ↔ manager = .builder := by
  cases manager <;> decide

example : facilityManagerAllowed true .selectedOperator = true := by decide
example : facilityManagerAllowed true .builder = false := by decide
```

</details>

> 第三十条　危险化学品的运输，应当按照规定的时间和路线运行，运输途中不得随意停车。装载剧毒、易燃易爆物品的车辆，禁止在居民区、集市等人口稠密处以及学校、机关、水源保护地、风景名胜区等地停放。

[第 30 条 · 行政通行及停放条件 · 查看 Lean 形式化](海西蒙古族藏族自治州城镇管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政通行及停放条件。危险化学品运输遵守规定时间路线，不得随意停车；法定危险货物车辆不得在列举地点停放。 -/
def hazardTransportCompliance30 (hazardousChemicalTransport requiredTime requiredRoute arbitraryStop : Bool) : Bool := hazardousChemicalTransport && requiredTime && requiredRoute && !arbitraryStop
theorem hazardTransportCompliance30Positive : hazardTransportCompliance30 true true true false = true := rfl
example : hazardTransportCompliance30 true true true false = true := rfl
example : hazardTransportCompliance30 true true true true = false := rfl
def parkingProhibited30 (loadsHighlyToxicOrCombustible denselyPopulatedOrListedPlace : Bool) : Bool :=
  loadsHighlyToxicOrCombustible && denselyPopulatedOrListedPlace
example : parkingProhibited30 true true = true := rfl
example : parkingProhibited30 false true = false := rfl
```

</details>

> 第三十四条　市、县人民政府、行委应当建立养犬检疫、免疫和登记制度。
> 饲养犬只不得影响公共环境卫生和他人生活；携带犬只外出应当束犬绳。
> 禁止携带犬只进入学校、医院、博物馆、图书馆、体育馆、商场以及县级以上人民政府确定的其他公共场所，但盲人携带导盲犬或者肢体重残人携带辅助犬的除外。公共场所的管理者或者经营者应当明确提示并劝阻携犬进入。

[第 34 条 · 第三款携犬进入公共场所禁令及例外 · 查看 Lean 形式化](海西蒙古族藏族自治州城镇管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款携犬进入公共场所禁令及例外。所列及依法确定的公共场所一般禁止携犬进入，盲人携带导盲犬和肢体重残人携带辅助犬除外。 -/
def dogEntryProhibited
    (coveredPlace blind handlerHasGuideDog severePhysicalDisability handlerHasAssistanceDog : Bool) : Bool :=
  coveredPlace && !((blind && handlerHasGuideDog) ||
    (severePhysicalDisability && handlerHasAssistanceDog))

theorem guideDogException (coveredPlace severePhysicalDisability handlerHasAssistanceDog : Bool) :
    dogEntryProhibited coveredPlace true true severePhysicalDisability handlerHasAssistanceDog = false := by
  cases coveredPlace <;> rfl

example : dogEntryProhibited true false false true true = false := by decide
example : dogEntryProhibited true false true false false = true := by decide
```

</details>

### [海西蒙古族藏族自治州木里矿区生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde)

索引公布日 2023-08-28，施行日 2023-10-01。

> 第四条　自治州、天峻县人民政府应当将木里矿区生态环境保护纳入国民经济和社会发展规划，制定木里矿区年度生态环境保护工作计划，将木里矿区生态环境保护工作经费纳入本级财政预算，建立常态化、长效化保护和修复工作机制。
> 自治州人民政府应当将木里矿区生态环境保护目标完成情况纳入本级人民政府负有生态环境保护监督管理职责的部门、天峻县人民政府和州木里煤田生态环境保护局年度目标责任考核的内容。

[第 4 条 · 自治州、天峻县人民政府的规划和经费职责 · 查看 Lean 形式化](海西蒙古族藏族自治州木里矿区生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州、天峻县人民政府的规划和经费职责。生态环境保护须纳入发展规划，同时制定年度计划、列入同级财政预算并建立长效保护和修复机制 -/
def protectionPlanningCompliance (developmentPlan annualPlan fiscalBudget longTermMechanism : Bool) : Bool :=
  developmentPlan && annualPlan && fiscalBudget && longTermMechanism

theorem planningRequiresAnnualPlanAndBudget {development annual budget mechanism : Bool}
    (h : protectionPlanningCompliance development annual budget mechanism = true) :
    annual = true ∧ budget = true := by
  cases annual <;> cases budget <;> simp_all [protectionPlanningCompliance]

example : protectionPlanningCompliance true true true true = true := by decide
example : protectionPlanningCompliance true true false true = false := by decide
```

</details>

> 第十二条　自治州、天峻县人民政府自然资源、生态环境、林业和草原、水利、气象等部门及州木里煤田生态环境保护局应当建立健全生态环境监测、信息传输、预警服务、技术保障、评价服务系统，对木里矿区生态保护修复与利用实行专项监测。

[第 12 条 · 有关部门和州木里煤田生态环境保护局的监测职责 · 查看 Lean 形式化](海西蒙古族藏族自治州木里矿区生态环境保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门和州木里煤田生态环境保护局的监测职责。须建全五项服务保障系统并对生态保护修复与利用实行专项监测 -/
def ecologicalMonitoringCompliance (monitoring transmission warning technical evaluation specialMonitoring : Bool) : Bool :=
  monitoring && transmission && warning && technical && evaluation && specialMonitoring

theorem systemsAloneDoNotMeetMonitoringRule (monitoring transmission warning technical evaluation : Bool) :
    ecologicalMonitoringCompliance monitoring transmission warning technical evaluation false = false := by
  simp [ecologicalMonitoringCompliance]

example : ecologicalMonitoringCompliance true true true true true true = true := by decide
example : ecologicalMonitoringCompliance true true true true true false = false := by decide
```

</details>

### [海西蒙古族藏族自治州水资源管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7)

索引公布日 2019-06-18，施行日 2019-07-01。

> 第六条　全面推行州、市（县、行委）、乡（镇）、村四级河（湖）长制，加强水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监管。

[第 6 条 · 四级河湖长制 · 查看 Lean 形式化](海西蒙古族藏族自治州水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四级河湖长制。按州、市县行委、乡镇和村四级核对河湖长制覆盖。 -/
def riverChiefCoverage (prefecture county township village : Bool) : Bool :=
  prefecture && county && township && village

theorem villageCoverageRequired (prefecture county township : Bool) : riverChiefCoverage prefecture county township false = false := by
  simp [riverChiefCoverage]

example : riverChiefCoverage true true true true = true := by decide
example : riverChiefCoverage true true false true = false := by decide
```

</details>

### [海西蒙古族藏族自治州消防条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555)

索引公布日 2026-04-10，施行日 2026-06-01。

> 第七条　任何单位和个人有维护消防安全、保护消防设施、预防火灾、报告火警的义务；有权举报、控告和制止危害消防安全的行为。

[第 7 条 · 任何单位和个人的消防义务与权利 · 查看 Lean 形式化](海西蒙古族藏族自治州消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任何单位和个人的消防义务与权利。区分维护安全、保护设施、预防火灾、报告火警四项义务以及举报、控告、制止三项权利。 -/
inductive FireSafetyAction
  | maintainSafety | protectFacilities | preventFire | reportAlarm
  | reportHazardousConduct | fileComplaint | stopHazardousConduct

def fireSafetyDuty (action : FireSafetyAction) : Bool :=
  match action with
  | .maintainSafety | .protectFacilities | .preventFire | .reportAlarm => true
  | .reportHazardousConduct | .fileComplaint | .stopHazardousConduct => false

theorem reportingAlarmIsDuty : fireSafetyDuty .reportAlarm = true := rfl

example : fireSafetyDuty .protectFacilities = true := by decide
example : fireSafetyDuty .reportHazardousConduct = false := by decide
```

</details>

> 第八条　具有固定生产经营场所的个体工商户，应当依其生产经营特性，强化生产经营场所用火、用电、用油、用气以及仓储物品的消防安全工作。按照国家标准、行业标准配置消防设施、器材，设置消防安全标志，开展经常性的防火安全自查，消除火灾隐患。

[第 8 条 · 固定经营场所个体工商户的标志和自查义务 · 查看 Lean 形式化](海西蒙古族藏族自治州消防条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固定经营场所个体工商户的标志和自查义务。对有固定场所的个体工商户核对消防安全标志及经常性自查。 -/
def fixedSiteReview (fixedSite signs regularChecks : Bool) : Bool :=
  !fixedSite || (signs && regularChecks)

theorem regularChecksRequired (signs : Bool) : fixedSiteReview true signs false = false := by
  simp [fixedSiteReview]

example : fixedSiteReview true true true = true := by decide
example : fixedSiteReview true false true = false := by decide
```

</details>

> 第十条　工业园区应当加强易燃易爆、危险化学品储存场所的安全防范，统筹考虑规划面积、产业结构和布局、产能规模、重大危险源和事故风险等因素，按照国家和省相关标准，科学规划建设企业消防救援站，确保人员、车辆、装备、器材满足工业园区危险化学品事故救援处置需要。
> 储能电站、光伏发电站、风力发电站等能源运营单位应当加强储能系统热失控预警、光伏电气火灾防控、风机高空灭火风险防范，建立并落实消防安全责任制，制定科学合理、切实可行的灭火和应急疏散预案，明确各岗位消防安全职责。
> 生产、经营、储存易燃易爆危险化学品的消防安全重点单位，应当指定掌握工艺流程、具备应急处置能力的专业人员承担先期处置工作，专项保存应急救援相关资料，配备专用灭火器材、储备专用灭火药剂并保持完好有效；发生火灾事故时，应当立即启动应急救援预案，调派专业人员进行处置。
> 工矿企业应当按照应急管理、卫生健康、公安、生态环境、市场监督管理等部门和消防救援机构的要求，健全一体化应急响应机制，构建与周边单位的应急联动体系，对消防安全生产状况实行二十四小时实时监测，防范消防安全事故发生。

[第 10 条 · 能源运营单位的消防安全管理程序 · 查看 Lean 形式化](海西蒙古族藏族自治州消防条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 能源运营单位的消防安全管理程序。核对建立并落实责任制、制定灭火和应急疏散预案及明确岗位职责。 -/
def energyOperatorReview (systemEstablished systemImplemented responsePlan postDuties : Bool) : Bool :=
  systemEstablished && systemImplemented && responsePlan && postDuties

theorem postDutiesRequired (established implemented plan : Bool) : energyOperatorReview established implemented plan false = false := by
  simp [energyOperatorReview]

example : energyOperatorReview true true true true = true := by decide
example : energyOperatorReview true false true true = false := by decide
```

</details>

> 第十三条　容易发生火灾且发生火灾可能造成重大人身伤亡或者财产损失的人员密集场所、大型商业综合体、易燃易爆单位和高层、地下公共建筑等火灾高危单位，应当建立消防安全评估制度，由符合从业条件的消防技术服务机构每年开展评估，评估结果向社会公开。
> 鼓励火灾高危单位组建消防安全专业管理团队，优先聘用取得注册消防工程师执业资格或者中级以上消防设施操作人员担任消防安全管理人，并投保火灾公众责任保险。

[第 13 条 · 火灾高危单位的消防安全评估 · 查看 Lean 形式化](海西蒙古族藏族自治州消防条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 火灾高危单位的消防安全评估。对适用单位核对评估制度、合格服务机构、年度评估和结果公开。 -/
def assessmentReview (highRisk system qualifiedProvider annual published : Bool) : Bool :=
  !highRisk || (system && qualifiedProvider && annual && published)

theorem assessmentPublicationRequired (system qualified annual : Bool) : assessmentReview true system qualified annual false = false := by
  simp [assessmentReview]

example : assessmentReview true true true true true = true := by decide
example : assessmentReview true true false true true = false := by decide
```

</details>

> 第二十七条　本条例自2026年6月1日起施行。

[第 27 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [海西蒙古族藏族自治州生态旅游高质量发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456)

索引公布日 2023-08-21，施行日 2023-10-01。

> 第三十五条　生态旅游区域内发生自然灾害、安全事故、公共卫生事件或者其他可能危及旅游者生命财产安全的情形时，经营者及其从业人员应当依法履行突发事件报告义务，州、县（市）人民政府、大柴旦行委文化和旅游主管部门应当依据有关部门发布的通告，及时、准确地向旅游经营者和旅游者发布旅游安全警示信息，必要时可以要求旅游经营者调整、暂停或者终止旅游活动。

[第 35 条 · 生态旅游区域内发生自然灾害时旅游主管部门发布警示的程序 · 查看 Lean 形式化](海西蒙古族藏族自治州生态旅游高质量发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态旅游区域内发生自然灾害时旅游主管部门发布警示的程序。有相关部门通告时，旅游主管部门应据此及时、准确地向经营者和旅游者发布警示。 -/
def meetsNaturalDisasterWarningProcedure
    (hasDepartmentNotice basedOnNotice timely accurate sentToOperators sentToTourists : Bool) : Bool :=
  !hasDepartmentNotice ||
    (basedOnNotice && timely && accurate && sentToOperators && sentToTourists)

theorem noticeWithoutOperatorWarningFallsShort :
    meetsNaturalDisasterWarningProcedure true true true true false true = false := by
  decide

example : meetsNaturalDisasterWarningProcedure true true true true true true = true := by
  decide

example : meetsNaturalDisasterWarningProcedure true false true true true true = false := by
  decide
```

</details>

> 第三十七条　禁止游客违反规定擅自进入未开发、未开放区域；游客擅自进入未开发、未开放区域陷入困境或者危险状态需要救援的，相关组织和机构应当按照先救援后追偿、有偿救援与公共救援相结合、教育与警示相结合的原则完成救援后，由旅游活动组织者及被救助人承担相应的救援费用。

[第 37 条 · 擅自进入未开发、未开放区域后需要救援的费用追偿 · 查看 Lean 形式化](海西蒙古族藏族自治州生态旅游高质量发展促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自进入未开发、未开放区域后需要救援的费用追偿。游客擅自进入未开发、未开放区域陷入困境或危险并需要救援的，完成救援后由旅游活动组织者及被救助人承担相应费用。 -/
def triggersPostRescueCostAllocation
    (undevelopedAndUnopened unauthorizedEntry strandedOrInDanger needsRescue rescueComplete : Bool) : Bool :=
  undevelopedAndUnopened && unauthorizedEntry && strandedOrInDanger &&
    needsRescue && rescueComplete

theorem coveredRescueCostsFollowRescueCompletion :
    triggersPostRescueCostAllocation true true true true false = false := by
  decide

example : triggersPostRescueCostAllocation true true true true true = true := by
  decide

example : triggersPostRescueCostAllocation true false true true true = false := by
  decide
```

</details>

> 第四十六条　旅游开发经营者及其主要负责人、旅游从业人员存在以下行为之一的，由相关主管部门依法处理：
> （一）在生态旅游区域内从事矿产资源开发破坏旅游资源活动的；
> （二）在旅游景区内堆放、贮存、处置废弃物和危险物品的；
> （三）未依法开展安全生产工作，发生旅游安全事故的；
> （四）未依法公开服务项目、内容和收费标准的；
> （五）扰乱旅游市场秩序，存在不正当竞争等违法经营行为的；
> （六）泄露在旅游经营活动中获悉的旅游者个人信息，损害旅游者合法权益的；
> （七）其他扰乱旅游市场秩序或损害旅游者合法权益的行为。

[第 46 条 · 旅游开发经营者及其主要负责人、旅游从业人员的服务信息公开 · 查看 Lean 形式化](海西蒙古族藏族自治州生态旅游高质量发展促进条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游开发经营者及其主要负责人、旅游从业人员的服务信息公开。存在未依法公开服务项目、内容或收费标准的情形，由相关主管部门依法处理。 -/
def disclosureFailureTriggersHandling
    (serviceItemsLawfullyDisclosed serviceContentLawfullyDisclosed pricesLawfullyDisclosed : Bool) : Bool :=
  !(serviceItemsLawfullyDisclosed && serviceContentLawfullyDisclosed && pricesLawfullyDisclosed)

theorem missingPriceDisclosureTriggersHandling :
    disclosureFailureTriggersHandling true true false = true := by
  decide

example : disclosureFailureTriggersHandling true true true = false := by
  decide

example : disclosureFailureTriggersHandling false true true = true := by
  decide
```

</details>

### [海西蒙古族藏族自治州移风易俗促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280)

索引公布日 2024-12-02，施行日 2025-01-01。

> 第九条　婚事倡导举办文明节俭的家庭婚礼、公益婚礼、集体婚礼等，不收取彩礼或收取礼节性彩礼，不盲目攀比礼金、礼品，抵制铺张浪费、攀比摆阔、低俗婚闹以及收取高价彩礼或变相收取高价彩礼等不良风气。
> 操办贺岁、剪发礼、乔迁、祝寿等喜事倡导内办、简办，重礼节、轻礼金，树立健康的人情观，自觉抵制大操大办、跟风攀比、人情攀附和借机敛财的不良风气。

[第 9 条 · 婚事办理中明示倡导的彩礼安排 · 查看 Lean 形式化](海西蒙古族藏族自治州移风易俗促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 婚事办理中明示倡导的彩礼安排。以是否收取彩礼和所收彩礼是否仅属礼节性核对彩礼倡导。 -/
def bridePriceGuidance (collected ceremonial : Bool) : Bool :=
  !collected || ceremonial

theorem nonCeremonialBridePriceOutsideGuidance : bridePriceGuidance true false = false := by
  simp [bridePriceGuidance]

example : bridePriceGuidance true true = true := by decide
example : bridePriceGuidance true false = false := by decide
```

</details>

> 第十条　孝亲敬老倡导从经济供养、生活照料、精神抚慰等方面弘扬尊老爱老的传统美德。

[第 10 条 · 孝亲敬老倡导中明示的方面 · 查看 Lean 形式化](海西蒙古族藏族自治州移风易俗促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 孝亲敬老倡导中明示的方面。按具体行动所属类别识别经济供养、生活照料和精神抚慰。 -/
inductive ElderCareKind
  | financialSupport | dailyCare | emotionalSupport | unspecified

def expresslyListedCare (kind : ElderCareKind) : Bool :=
  match kind with
  | .financialSupport | .dailyCare | .emotionalSupport => true
  | .unspecified => false

theorem emotionalSupportListed : expresslyListedCare .emotionalSupport = true := rfl

example : expresslyListedCare .dailyCare = true := by decide
example : expresslyListedCare .unspecified = false := by decide
```

</details>

> 第十二条　丧事简办倡导厚养薄葬，文明治丧，节俭办丧：
> （一）鼓励生态葬、火葬及其他文明殡葬形式，抵制散埋乱葬和修建豪华坟墓；
> （二）倡导合理控制丧事规模、天数、丧餐、礼金等，抵制大操大办；
> （三）群众自愿对照移风易俗促进工作要求办理丧事的，任何组织和个人不得干涉；
> （四）倡导采用文明环保的吊唁、祭奠形式，禁止在非指定公共区域内焚烧殡葬祭祀用品和燃放烟花爆竹。

[第 12 条 · 群众自愿依移风易俗促进工作要求办理丧事 · 查看 Lean 形式化](海西蒙古族藏族自治州移风易俗促进条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 群众自愿依移风易俗促进工作要求办理丧事。自愿且对照工作要求办理时，禁止组织和个人干涉。 -/
def funeralInterferenceProhibited (voluntary followsRequirements : Bool) : Bool :=
  voluntary && followsRequirements

theorem voluntaryCompliantFuneralProtected : funeralInterferenceProhibited true true = true := by
  simp [funeralInterferenceProhibited]

example : funeralInterferenceProhibited true true = true := by decide
example : funeralInterferenceProhibited false true = false := by decide
```

</details>

> 第十七条　对拒不执行移风易俗促进工作有关规定的，或者以暴力抗拒监督、检查的，或者打击报复监督人、举报人的，依照村规民约、居民公约或者相关法律法规规定处理。

[第 17 条 · 违反移风易俗促进工作相关规定的处理触发 · 查看 Lean 形式化](海西蒙古族藏族自治州移风易俗促进条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反移风易俗促进工作相关规定的处理触发。以拒不执行、暴力抗拒监督检查或打击报复为并列触发条件。 -/
def handlingTriggered (refusal violentResistance retaliation : Bool) : Bool :=
  refusal || violentResistance || retaliation

theorem retaliationTriggersHandling (refusal resistance : Bool) : handlingTriggered refusal resistance true = true := by
  simp [handlingTriggered]

example : handlingTriggered false true false = true := by decide
example : handlingTriggered false false false = false := by decide
```

</details>

> 第十八条　自治州各级人民政府有关部门及其工作人员在移风易俗促进工作中有滥用职权、玩忽职守、徇私舞弊和其他不履行职责行为的，对直接负责的主管人员和其他责任人员依法给予处分，构成犯罪的，依法追究刑事责任。

[第 18 条 · 移风易俗促进工作中有关部门及其工作人员失职的处分 · 查看 Lean 形式化](海西蒙古族藏族自治州移风易俗促进条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移风易俗促进工作中有关部门及其工作人员失职的处分。核对不履职等违法情形及人员是否属于直接负责的主管人员或其他责任人员。 -/
def disciplineRequired (misconduct directSupervisor otherResponsible : Bool) : Bool :=
  misconduct && (directSupervisor || otherResponsible)

theorem responsibleSupervisorSubjectToDiscipline (other : Bool) : disciplineRequired true true other = true := by
  simp [disciplineRequired]

example : disciplineRequired true false true = true := by decide
example : disciplineRequired true false false = false := by decide
```

</details>

### [海西蒙古族藏族自治州餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43)

索引公布日 2025-10-16，施行日 2026-01-01。

> 第十条　餐厨垃圾产生者和收集、运输、处置单位应当建立餐厨垃圾管理台账，真实、完整记录餐厨垃圾的种类、数量、去向、用途等情况，并按月向当地餐厨垃圾管理主管部门报备。台账资料应当至少保存两年，以备核查。

[第 10 条 · 餐厨垃圾管理台账的记录、报备和保存 · 查看 Lean 形式化](海西蒙古族藏族自治州餐厨垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨垃圾管理台账的记录、报备和保存。适用主体应建立台账并如实完整记录，按月报备，台账资料至少保存两年。 -/
def wasteLedgerComplies (accurateComplete monthlyReport : Bool) (yearsRetained : Nat) : Prop :=
  accurateComplete = true ∧ monthlyReport = true ∧ 2 ≤ yearsRetained

theorem shortRetentionFailsWasteLedger (accurateComplete monthlyReport : Bool)
    (yearsRetained : Nat) (short : yearsRetained < 2) :
    ¬ wasteLedgerComplies accurateComplete monthlyReport yearsRetained := by
  intro compliance
  exact Nat.not_lt_of_ge compliance.2.2 short

example : wasteLedgerComplies true true 2 := by
  unfold wasteLedgerComplies
  decide

example : ¬ wasteLedgerComplies true false 3 := by
  unfold wasteLedgerComplies
  decide
```

</details>

> 第十八条　餐厨垃圾收集、运输、处置单位不得擅自停业、歇业。确需停业、歇业的，应当提前六个月向当地餐厨垃圾管理主管部门报告，经同意后方可停业或者歇业。

[第 18 条 · 餐厨垃圾收集、运输、处置单位停业或歇业 · 查看 Lean 形式化](海西蒙古族藏族自治州餐厨垃圾管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨垃圾收集、运输、处置单位停业或歇业。确需停业或歇业的，应提前六个月向当地主管部门报告并获得同意。 -/
def wasteClosureAllowed (necessary approved : Bool) (noticeMonths : Nat) : Prop :=
  necessary = true ∧ 6 ≤ noticeMonths ∧ approved = true

theorem closureAtSixMonthsRequiresApproval (approved : Bool) :
    wasteClosureAllowed true approved 6 ↔ approved = true := by
  constructor
  · intro permission
    exact permission.2.2
  · intro consent
    exact ⟨rfl, Nat.le_refl 6, consent⟩

example : wasteClosureAllowed true true 6 := by
  unfold wasteClosureAllowed
  decide

example : ¬ wasteClosureAllowed true true 5 := by
  unfold wasteClosureAllowed
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例](原文/海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 行使条件与依据](条文补录2101.lean#L12) · [5](海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [第 6 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 11 条 · 明示途径核对](条文补录2701.lean#L12) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 18 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L13) · [第 20 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [21](海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例.lean#L25) · [第 22 条 · 报告报送要求](条文补录2401.lean#L11) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 条件许可行为](条文补录901.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L15) · [第 28 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 29 条 · 征求职责核对](条文补录2801.lean#L26) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L12) · [31](海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例.lean#L39) · [第 32 条 · 阶段义务](条文补录501.lean#L15) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 34 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 35 条 · 条件义务](条文补录401.lean#L28) · [第 36 条 · 报告报送要求](条文补录2401.lean#L24) · [第 37 条 · 数量下限](条文补录101.lean#L26) · [第 38 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 40 条 · 过半数](条文补录101.lean#L37) · [第 41 条 · 可选办理方式](条文补录3101.lean#L40) · [第 42 条 · 可选决策程序](条文补录3101.lean#L54) · [第 43 条 · 分句条件义务](条文补录601.lean#L14) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 45 条 · 过半数](条文补录101.lean#L52) · [第 46 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 47 条 · 条件义务](条文补录401.lean#L41) · [第 48 条 · 前件与履行记录](条文补录10701.lean#L12) · [第 49 条 · 条件义务](条文补录401.lean#L54) · [第 50 条 · 主体许可行为](条文补录901.lean#L25) · [51](海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例.lean#L58) · [第 52 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 53 条 · 加强工作](条文补录1701.lean#L12) · [第 54 条 · 义务](行为规范001.lean#L12) · [第 55 条 · 义务](行为规范001.lean#L16) · [第 56 条 · 期限余量](数值规则.lean#L11) · [第 57 条 · 日数余量](条文补录001.lean#L14) · [第 58 条 · 何时开始施行](条文补录14201.lean#L14) |
| [海西蒙古族藏族自治州农牧区人居环境治理条例](原文/海西蒙古族藏族自治州农牧区人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14035.lean#L11) · [第 3 条 · 并列工作原则逐项记录](条文补录14032.lean#L12) · [第 4 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 5 条 · 同一义务下的连续要求记录](条文补录14001.lean#L28) · [第 6 条 · 同一义务下的连续要求记录](条文补录14001.lean#L45) · [第 7 条 · 机构身份与职责记录](条文补录14027.lean#L10) · [第 8 条 · 同一义务下的连续要求记录](条文补录14001.lean#L62) · [第 9 条 · 特定人义务与承担记录](条文补录21401.lean#L9) · [第 10 条 · 转引依据与办理记录](条文补录14020.lean#L10) · [第 11 条 · 同一义务下的连续要求记录](条文补录14001.lean#L79) · [第 12 条 · 适用语境与履行义务](条文补录14036.lean#L11) · [第 13 条 · 同一义务下的连续要求记录](条文补录14001.lean#L96) · [14](海西蒙古族藏族自治州农牧区人居环境治理条例.lean#L11) · [第 15 条 · 机构身份与应办事项记录](条文补录14027.lean#L28) · [第 16 条 · 列举事项的分项归属](条文补录14013.lean#L12) · [第 17 条 · 适用语境与履行义务](条文补录14036.lean#L28) · [第 18 条 · 同一义务下的连续要求记录](条文补录14001.lean#L113) · [第 19 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 20 条 · 同一义务下的连续要求记录](条文补录14001.lean#L130) · [第 21 条 · 适用语境与履行义务](条文补录14036.lean#L45) · [第 22 条 · 主语或事项与履行记录](条文补录14011.lean#L12) · [第 23 条 · 同一义务下的连续要求记录](条文补录14001.lean#L147) · [第 24 条 · 分工和事项分别核对](条文补录14010.lean#L10) · [第 25 条 · 同一义务下的连续要求记录](条文补录14001.lean#L164) · [第 26 条 · 列举禁令的行为命中](条文补录14013.lean#L29) · [第 27 条 · 两项措施逐项核对](条文补录14031.lean#L12) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 30 条 · 同一义务下的连续要求记录](条文补录14001.lean#L181) · [第 31 条 · 主语或事项与履行记录](条文补录14011.lean#L30) · [第 32 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 33 条 · 同一义务下的连续要求记录](条文补录14001.lean#L198) · [第 34 条 · 逐项要求的履行记录](条文补录14013.lean#L46) · [第 35 条 · 指定主体实际经办的核对](条文补录14025.lean#L10) · [第 36 条 · 同一义务下的连续要求记录](条文补录14001.lean#L215) · [第 37 条 · 主语或事项与履行记录](条文补录14011.lean#L48) · [第 38 条 · 列举前两项禁止核对](条文补录14016.lean#L11) · [第 39 条 · 处理依据转引核对](条文补录14009.lean#L11) · [40](海西蒙古族藏族自治州农牧区人居环境治理条例.lean#L38) · [第 41 条 · 处分对象及认定核对](条文补录14009.lean#L29) · [第 42 条 · 参照依据与可比性记录](条文补录14020.lean#L26) · [第 43 条 · 何时开始施行](条文补录14201.lean#L28) |
| [海西蒙古族藏族自治州冷湖天文观测环境保护条例](原文/海西蒙古族藏族自治州冷湖天文观测环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed) | 22 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L29) · [2](海西蒙古族藏族自治州冷湖天文观测环境保护条例.lean#L88) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14019.lean#L12) · [第 4 条 · 同版术语与属类核对](条文补录14038.lean#L12) · [第 5 条 · 并列工作原则逐项记录](条文补录14032.lean#L29) · [第 6 条 · 适用语境与履行义务](条文补录14036.lean#L62) · [第 7 条 · 指定主体实际经办的核对](条文补录14025.lean#L27) · [8](海西蒙古族藏族自治州冷湖天文观测环境保护条例.lean#L98) · [9](海西蒙古族藏族自治州冷湖天文观测环境保护条例.lean#L11) · [10](海西蒙古族藏族自治州冷湖天文观测环境保护条例.lean#L45) · [第 11 条 · 指定主体实际经办的核对](条文补录14025.lean#L44) · [第 12 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 14 条 · 适用语境与履行义务](条文补录14036.lean#L79) · [第 15 条 · 同一义务下的连续要求记录](条文补录14001.lean#L232) · [第 16 条 · 机构身份与应办事项记录](条文补录14027.lean#L46) · [第 17 条 · 指定主体实际经办的核对](条文补录14025.lean#L61) · [第 18 条 · 处理依据转引核对](条文补录14009.lean#L47) · [第 19 条 · 责令事项及前提核对](条文补录14009.lean#L65) · [第 20 条 · 责令事项及前提核对](条文补录14009.lean#L83) · [第 21 条 · 处分对象及认定核对](条文补录14009.lean#L101) · [第 22 条 · 何时开始施行](条文补录14201.lean#L42) |
| [海西蒙古族藏族自治州城镇管理条例](原文/海西蒙古族藏族自治州城镇管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08) | 69 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 同一义务下的连续要求记录](条文补录14001.lean#L249) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14036.lean#L96) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 6 条 · 同一义务下的连续要求记录](条文补录14001.lean#L266) · [第 7 条 · 机构身份与应办事项记录](条文补录14027.lean#L64) · [第 8 条 · 适用语境与履行义务](条文补录14802.lean#L11) · [第 9 条 · 主语或事项与履行记录](条文补录14011.lean#L66) · [第 10 条 · 职责清单中适用项目的记录](条文补录14013.lean#L63) · [第 11 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 12 条 · 职责清单中适用项目的记录](条文补录14013.lean#L80) · [第 13 条 · 正向行为及其限定核对](条文补录14033.lean#L12) · [第 14 条 · 适用语境与履行义务](条文补录14036.lean#L113) · [第 15 条 · 明示承办与办理环节](条文补录14801.lean#L10) · [第 16 条 · 适用语境与履行义务](条文补录14036.lean#L130) · [第 17 条 · 同句分段核对义务与义务](条文补录14029.lean#L12) · [第 18 条 · 正向行为及其限定核对](条文补录14033.lean#L28) · [第 19 条 · 适用语境与履行义务](条文补录14036.lean#L147) · [第 20 条 · 加强工作力度核对](条文补录14030.lean#L13) · [第 21 条 · 义务中的两项关联记录](条文补录14018.lean#L12) · [第 22 条 · 同一义务下的连续要求记录](条文补录14001.lean#L283) · [23](海西蒙古族藏族自治州城镇管理条例.lean#L11) · [第 24 条 · 指定主体实际经办的核对](条文补录14025.lean#L78) · [第 25 条 · 逐项履行和适用性核对](条文补录14026.lean#L12) · [第 26 条 · 条件与规范方向核对](条文补录14014.lean#L11) · [第 27 条 · 义务和禁令分句分别核对](条文补录14037.lean#L12) · [第 28 条 · 分句条件禁止](条文补录14004.lean#L14) · [第 29 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [30](海西蒙古族藏族自治州城镇管理条例.lean#L67) · [第 31 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 32 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 33 条 · 同句分段核对义务与义务](条文补录14029.lean#L30) · [34](海西蒙古族藏族自治州城镇管理条例.lean#L38) · [第 35 条 · 适用语境与履行义务](条文补录14036.lean#L164) · [第 36 条 · 触发事实下的义务记录](条文补录14015.lean#L13) · [第 37 条 · 适用语境与禁止行为](条文补录14036.lean#L181) · [第 38 条 · 禁令中的两个并列分支](条文补录14028.lean#L12) · [第 39 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 40 条 · 分句前提与独立行权核查](条文补录19701.lean#L11) · [第 41 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 42 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 43 条 · 可选办理事项与权限核对](条文补录14022.lean#L12) · [第 44 条 · 计量要求的包含式下限](条文补录14024.lean#L11) · [第 45 条 · 禁止行为与对象同案核对](条文补录14033.lean#L44) · [第 46 条 · 适用语境与行使权利](条文补录14036.lean#L198) · [第 47 条 · 完整前件与应办分支](条文补录14008.lean#L11) · [第 48 条 · 机构身份与应办事项记录](条文补录14027.lean#L82) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 50 条 · 完整前件与应办分支](条文补录14008.lean#L28) · [第 51 条 · 公示公开要求](条文补录14006.lean#L11) · [第 52 条 · 制度建立和完善分项核对](条文补录14021.lean#L11) · [第 53 条 · 指定主体实际经办的核对](条文补录14025.lean#L95) · [第 54 条 · 机构身份与可选事项记录](条文补录14027.lean#L100) · [第 55 条 · 机构身份与可选事项记录](条文补录14027.lean#L118) · [第 56 条 · 加强工作力度核对](条文补录14030.lean#L26) · [第 57 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 58 条 · 处理依据转引核对](条文补录14009.lean#L119) · [第 59 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 60 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 61 条 · 同版引条前件](条文补录14005.lean#L12) · [第 62 条 · 同版引条前件](条文补录14005.lean#L30) · [第 63 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 65 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 66 条 · 后续条件和初始情形分开核对](条文补录14007.lean#L12) · [第 67 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 68 条 · 指定主体实际经办的核对](条文补录14025.lean#L112) · [第 69 条 · 何时开始施行](条文补录14201.lean#L56) |
| [海西蒙古族藏族自治州木里矿区生态环境保护条例](原文/海西蒙古族藏族自治州木里矿区生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde) | 17 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录14003.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录14001.lean#L300) · [4](海西蒙古族藏族自治州木里矿区生态环境保护条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14025.lean#L129) · [第 6 条 · 适用语境与履行义务](条文补录14036.lean#L215) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14036.lean#L232) · [第 9 条 · 适用语境与履行义务](条文补录14036.lean#L249) · [第 10 条 · 按项核对明列禁止](条文补录14017.lean#L12) · [第 11 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L29) · [12](海西蒙古族藏族自治州木里矿区生态环境保护条例.lean#L28) · [第 13 条 · 指定主体实际经办的核对](条文补录14025.lean#L146) · [第 14 条 · 处罚条件及认定核对](条文补录14009.lean#L137) · [第 15 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 16 条 · 处理依据转引核对](条文补录14009.lean#L155) · [第 17 条 · 何时开始施行](条文补录14201.lean#L70) |
| [海西蒙古族藏族自治州水资源管理条例](原文/海西蒙古族藏族自治州水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [6](海西蒙古族藏族自治州水资源管理条例.lean#L11) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 8 条 · 适应关系核对](条文补录2701.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L23) · [第 10 条 · 登记备案要求](条文补录2401.lean#L37) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 12 条 · 规划方案核对](条文补录1401.lean#L26) · [第 13 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L27) · [第 15 条 · 制定文件](条文补录1601.lean#L25) · [第 16 条 · 加强工作](条文补录1701.lean#L25) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 18 条 · 鼓励事项](条文补录1501.lean#L12) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 20 条 · 义务](行为规范001.lean#L31) · [第 21 条 · 规划方案核对](条文补录1401.lean#L39) · [第 22 条 · 明示途径核对](条文补录2701.lean#L51) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 25 条 · 并列时效核对](条文补录2301.lean#L40) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 27 条 · 并列义务](条文补录401.lean#L67) · [第 28 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 29 条 · 罚款区间](条文补录001.lean#L28) · [第 30 条 · 罚款区间](数值规则.lean#L24) · [第 31 条 · 何时开始施行](条文补录001.lean#L41) |
| [海西蒙古族藏族自治州消防条例](原文/海西蒙古族藏族自治州消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L35) · [第 3 条 · 鼓励事项](条文补录1501.lean#L26) · [第 4 条 · 分项义务](条文补录301.lean#L51) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 6 条 · 条件义务](条文补录401.lean#L80) · [7](海西蒙古族藏族自治州消防条例.lean#L11) · [8](海西蒙古族藏族自治州消防条例.lean#L30) · [第 9 条 · 数量下限](条文补录101.lean#L66) · [10](海西蒙古族藏族自治州消防条例.lean#L44) · [第 11 条 · 条件义务](条文补录401.lean#L93) · [第 12 条 · 分句条件义务](条文补录601.lean#L27) · [13](海西蒙古族藏族自治州消防条例.lean#L61) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L38) · [第 16 条 · 条件义务](条文补录401.lean#L106) · [第 17 条 · 义务](行为规范001.lean#L42) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 19 条 · 标准规范核对](条文补录1401.lean#L52) · [第 20 条 · 分项禁止](条文补录301.lean#L71) · [第 21 条 · 普遍禁止](条文补录701.lean#L14) · [第 22 条 · 规划方案核对](条文补录1401.lean#L65) · [第 23 条 · 罚款区间](条文补录001.lean#L54) · [第 24 条 · 罚款区间](条文补录001.lean#L67) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 26 条 · 处罚转致核对](条文补录3301.lean#L26) · [27](施行日期.lean#L1) |
| [海西蒙古族藏族自治州生态旅游高质量发展促进条例](原文/海西蒙古族藏族自治州生态旅游高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456) | 47 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 明示途径核对](条文补录2701.lean#L64) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 10 条 · 及时办理](条文补录1201.lean#L13) · [第 11 条 · 办理程度核对](条文补录2501.lean#L26) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 14 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 15 条 · 衔接关系核对](条文补录2701.lean#L77) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 19 条 · 鼓励职责核对](条文补录2801.lean#L91) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L121) · [第 22 条 · 引导职责核对](条文补录2801.lean#L104) · [第 23 条 · 阶段义务](条文补录501.lean#L28) · [第 24 条 · 引导职责核对](条文补录2801.lean#L117) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 28 条 · 推动职责核对](条文补录2801.lean#L143) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 32 条 · 推动职责核对](条文补录2801.lean#L156) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 34 条 · 并列义务](条文补录401.lean#L119) · [35](海西蒙古族藏族自治州生态旅游高质量发展促进条例.lean#L11) · [第 36 条 · 义务](行为规范001.lean#L49) · [37](海西蒙古族藏族自治州生态旅游高质量发展促进条例.lean#L31) · [第 38 条 · 加强工作](条文补录1701.lean#L38) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 40 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 43 条 · 责任转致核对](条文补录3301.lean#L40) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 45 条 · 罚款区间](数值规则.lean#L37) · [46](海西蒙古族藏族自治州生态旅游高质量发展促进条例.lean#L51) · [第 47 条 · 何时开始施行](条文补录001.lean#L80) |
| [海西蒙古族藏族自治州移风易俗促进条例](原文/海西蒙古族藏族自治州移风易俗促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280) | 21 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 指导职责核对](条文补录2801.lean#L182) · [第 5 条 · 阶段义务](条文补录501.lean#L41) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 明示途径核对](条文补录2701.lean#L90) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L12) · [9](海西蒙古族藏族自治州移风易俗促进条例.lean#L11) · [10](海西蒙古族藏族自治州移风易俗促进条例.lean#L26) · [第 11 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [12](海西蒙古族藏族自治州移风易俗促进条例.lean#L44) · [第 13 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L77) · [17](海西蒙古族藏族自治州移风易俗促进条例.lean#L62) · [18](海西蒙古族藏族自治州移风易俗促进条例.lean#L76) · [第 19 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 20 条 · 可选行为记录](条文补录9901.lean#L12) · [第 21 条 · 何时开始施行](条文补录001.lean#L93) |
| [海西蒙古族藏族自治州餐厨垃圾管理条例](原文/海西蒙古族藏族自治州餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14035.lean#L26) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14036.lean#L266) · [第 5 条 · 机构身份与应办事项记录](条文补录14027.lean#L136) · [第 6 条 · 机构身份与应办事项记录](条文补录14027.lean#L154) · [第 7 条 · 职责分工事项](条文补录14023.lean#L11) · [第 8 条 · 同一义务下的连续要求记录](条文补录14001.lean#L317) · [第 9 条 · 机构身份与应办事项记录](条文补录14027.lean#L172) · [10](海西蒙古族藏族自治州餐厨垃圾管理条例.lean#L11) · [第 11 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 12 条 · 机构身份与应办事项记录](条文补录14027.lean#L190) · [第 13 条 · 逐项履行和适用性核对](条文补录14026.lean#L30) · [第 14 条 · 逐项要求的履行记录](条文补录14013.lean#L97) · [第 15 条 · 机构身份与应办事项记录](条文补录14027.lean#L208) · [第 16 条 · 完整前件与应办分支](条文补录14008.lean#L45) · [第 17 条 · 同句分段核对义务与禁止](条文补录14029.lean#L48) · [18](海西蒙古族藏族自治州餐厨垃圾管理条例.lean#L33) · [第 19 条 · 机构身份与应办事项记录](条文补录14027.lean#L226) · [第 20 条 · 机构身份与应办事项记录](条文补录14027.lean#L244) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 22 条 · 责令事项核对](条文补录14034.lean#L12) · [第 23 条 · 责令事项及前提核对](条文补录14009.lean#L173) · [第 24 条 · 责令事项及前提核对](条文补录14009.lean#L191) · [第 25 条 · 责令事项核对](条文补录14034.lean#L26) · [第 26 条 · 责令事项及前提核对](条文补录14009.lean#L209) · [第 27 条 · 列举行为择一核对](条文补录14002.lean#L11) · [第 28 条 · 处理依据转引核对](条文补录14009.lean#L227) · [第 29 条 · 何时开始施行](条文补录14201.lean#L84) |
