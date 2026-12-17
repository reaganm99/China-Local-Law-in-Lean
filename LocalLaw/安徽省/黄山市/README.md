# 黄山市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 493 / 493 个可计条号，其中 477 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [歙县徽州古城保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb)

施行日 2016-11-21。

> 第十九条　徽州古城保护范围内，不符合保护规划以及修建性详细规划的建筑和设施，应当按照规划的要求逐步改造或者拆除。

[第 19 条 · 保护范围内建筑和设施的逐步改造或拆除 · 查看 Lean 形式化](歙县徽州古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内建筑和设施的逐步改造或拆除。对不符合保护规划以及修建性详细规划的建筑和设施，按规划要求逐步改造或拆除。 -/
def gradualAlterationOrRemoval (inProtectionArea failsPlanningRequirements : Bool) : Bool :=
  inProtectionArea && failsPlanningRequirements

theorem requiresGradualAlterationOrRemoval (inProtectionArea failsPlanningRequirements : Bool)
    (area : inProtectionArea = true) (noncompliant : failsPlanningRequirements = true) :
    gradualAlterationOrRemoval inProtectionArea failsPlanningRequirements = true := by
  simp [gradualAlterationOrRemoval, area, noncompliant]

example : gradualAlterationOrRemoval true true = true := by decide
example : gradualAlterationOrRemoval false true = false := by decide
```

</details>

> 第二十四条　徽州古城保护范围内的山体，应当做好植树造林、封山育林、森林防火、森林病虫害防治、地质灾害防治和殡葬整治等工作。

[第 24 条 · 第二十四条植树造林、封山育林、森林防火、地质灾害防治和殡葬整治部分 · 查看 Lean 形式化](歙县徽州古城保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条植树造林、封山育林、森林防火、地质灾害防治和殡葬整治部分。徽州古城保护范围内的山体应做好所列工作 -/
def mountainWorkApplies (inProtectionArea isMountain : Bool) : Prop :=
  (inProtectionArea && isMountain) = true

structure MountainWork where
  afforestation : Prop
  forestRegenerationThroughClosure : Prop
  forestFirePrevention : Prop
  geologicDisasterPrevention : Prop
  funeralAndBurialRectification : Prop

def coveredMountainWorkDone (work : MountainWork) : Prop :=
  work.afforestation ∧ work.forestRegenerationThroughClosure ∧
  work.forestFirePrevention ∧ work.geologicDisasterPrevention ∧
  work.funeralAndBurialRectification

theorem mountainWorkIncludesForestRegeneration (work : MountainWork)
    (done : coveredMountainWorkDone work) :
    work.forestRegenerationThroughClosure := done.2.1

example : mountainWorkApplies true true := by unfold mountainWorkApplies; decide
example : ¬ mountainWorkApplies false true := by unfold mountainWorkApplies; decide
example : coveredMountainWorkDone ⟨True, True, True, True, True⟩ :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩
example : ¬ coveredMountainWorkDone ⟨True, False, True, True, True⟩ :=
  fun h => h.2.1
```

</details>

> 第二十六条　徽州古城核心保护区内的中和街、斗山街、大北街、小北街、打箍井街、渔梁街为机动车禁行区域，公安、消防、救护、抢险等特殊车辆除外，其他机动车未经批准不得通行。电动车、自行车、人力三轮车等非机动车在限定时间不得骑行。
> 经批准的机动车应当按限定的路线、时间、载荷通行。

[第 26 条 · 六条街的普通机动车通行 · 查看 Lean 形式化](歙县徽州古城保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 六条街的普通机动车通行。六条指定街道内，特殊车辆除外，未经批准的机动车不得通行。 -/
def motorVehiclePassageProhibited (onListedStreet specialVehicle approved : Bool) : Bool :=
  onListedStreet && !specialVehicle && !approved

theorem unapprovedOrdinaryMotorVehicleProhibited (onListedStreet specialVehicle approved : Bool)
    (street : onListedStreet = true) (ordinary : specialVehicle = false)
    (unapproved : approved = false) :
    motorVehiclePassageProhibited onListedStreet specialVehicle approved = true := by
  simp [motorVehiclePassageProhibited, street, ordinary, unapproved]

example : motorVehiclePassageProhibited true false false = true := by decide
example : motorVehiclePassageProhibited true true false = false := by decide
example : motorVehiclePassageProhibited true false true = false := by decide
```

</details>

> 第三十四条　鼓励和支持公民、法人以及其他组织依法取得历史建筑的所有权或者使用权，在符合保护规划的前提下，开展以旅游业、文化产业和传统手工业为主的经营活动。
> 鼓励历史建筑的所有权人或者使用权人将历史建筑对公众开放。

[第 34 条 · 第三十四条两款 · 查看 Lean 形式化](歙县徽州古城保护条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十四条两款。鼓励支持公民、法人及其他组织依法取得历史建筑所有权或使用权，在符合保护规划前提下开展以旅游业、文化产业和传统手工业为主的经营；鼓励权利人向公众开放历史建筑 -/
inductive HistoricBuildingOperator where
  | citizen
  | legalPerson
  | otherOrganization

structure HistoricBusiness where
  operator : HistoricBuildingOperator
  lawfullyObtainedOwnership : Bool
  lawfullyObtainedUseRight : Bool
  compliesWithProtectionPlan : Bool
  focusesOnListedIndustries : Bool

def businessEncouragedAndSupported (b : HistoricBusiness) : Prop :=
  (b.lawfullyObtainedOwnership || b.lawfullyObtainedUseRight) = true ∧
  b.compliesWithProtectionPlan = true ∧ b.focusesOnListedIndustries = true

def publicOpeningEncouraged (holdsOwnership holdsUseRight : Bool) : Prop :=
  (holdsOwnership || holdsUseRight) = true

theorem encouragedBusinessRequiresPlanCompliance (b : HistoricBusiness)
    (h : businessEncouragedAndSupported b) : b.compliesWithProtectionPlan = true :=
  h.2.1

example : businessEncouragedAndSupported ⟨.otherOrganization, false, true, true, true⟩ :=
  by unfold businessEncouragedAndSupported; decide
example : ¬ businessEncouragedAndSupported ⟨.legalPerson, true, false, false, true⟩ :=
  by unfold businessEncouragedAndSupported; decide
example : publicOpeningEncouraged false true := by unfold publicOpeningEncouraged; decide
example : ¬ publicOpeningEncouraged false false := by unfold publicOpeningEncouraged; decide
```

</details>

### [黄山市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18)

索引公布日 2017-04-10，施行日 2017-05-01。

> 第一条　根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本规定。

[第 1 条 · 制定依据 · 查看 Lean 形式化](黄山市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。同时纳入立法法、地方组织法与本市实际。 -/
def procedureBasesCheck (legislation organization localConditions : Bool) : Bool := legislation && organization && localConditions

theorem procedureBases : procedureBasesCheck true true true = true := rfl

example : procedureBasesCheck true true true = true := rfl
example : procedureBasesCheck true false true = false := rfl
```

</details>

> 第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动。

[第 2 条 · 适用主体与活动 · 查看 Lean 形式化](黄山市人民代表大会及其常务委员会立法程序规定.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用主体与活动。范围涵盖市人大及其常委会制定、修改、解释或废止地方性法规。 -/
def procedureScopeCheck (council standing enact amend interpret repeal : Bool) : Bool := (council || standing) && (enact || amend || interpret || repeal)

theorem procedureScope : procedureScopeCheck false true false false true false = true := rfl

example : procedureScopeCheck false true false false true false = true := rfl
example : procedureScopeCheck false false false false true false = false := rfl
```

</details>

### [黄山市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182)

索引公布日 2023-09-27，施行日 2023-11-01。

> 第二十七条　对市场主体违法行为轻微并及时改正，没有造成危害后果的，不予行政处罚。初次违法且危害后果轻微并及时改正的，可以不予行政处罚。

[第 27 条 · 市场主体不予行政处罚的两类条件 · 查看 Lean 形式化](黄山市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场主体不予行政处罚的两类条件。轻微违法及时改正且无危害后果的，应不予处罚。初次违法、危害后果轻微且及时改正的，可以不予处罚。 -/
def mandatoryNonPenalty (minorViolation correctedPromptly noHarm : Bool) : Bool :=
  minorViolation && correctedPromptly && noHarm

def discretionaryNonPenalty (firstViolation minorHarm correctedPromptly : Bool) : Bool :=
  firstViolation && minorHarm && correctedPromptly

theorem minorCorrectedViolationRequiresNoPenalty (minorViolation correctedPromptly noHarm : Bool)
    (minor : minorViolation = true) (corrected : correctedPromptly = true)
    (harmless : noHarm = true) :
    mandatoryNonPenalty minorViolation correctedPromptly noHarm = true := by
  simp [mandatoryNonPenalty, minor, corrected, harmless]

example : mandatoryNonPenalty true true true = true := by decide
example : mandatoryNonPenalty true true false = false := by decide
example : discretionaryNonPenalty true true true = true := by decide
example : discretionaryNonPenalty false true true = false := by decide
```

</details>

> 第三十四条　有关单位和个人在法治框架内探索营商环境改革创新中出现失误或者偏差，具备下列情形的，可以按照规定免除或者减轻责任：
> （一）符合国家和省确定的改革方向和政策取向，有利于改革创新和高质量发展；
> （二）决策及其执行程序符合法律、法规规定；
> （三）相关人员履行了勤勉尽责义务且未谋取非法利益；
> （四）未恶意串通损害公共利益和他人合法权益；
> （五）未造成严重后果，并主动挽回损失、消除不良影响。

[第 34 条 · 营商环境改革创新失误或偏差的责任免除或减轻 · 查看 Lean 形式化](黄山市优化营商环境条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营商环境改革创新失误或偏差的责任免除或减轻。在法治框架内探索改革创新出现失误或者偏差，并满足列举的五项条件时，可以依规定免除或减轻责任。 -/
def responsibilityReliefAvailable
    (reformErrorWithinLegalFramework policyAlignedAndBeneficial lawfulProcedure
     diligentWithoutIllegalGain noMaliciousCollusion noSeriousImpactAndRemedied : Bool) : Bool :=
  reformErrorWithinLegalFramework && policyAlignedAndBeneficial && lawfulProcedure &&
    diligentWithoutIllegalGain && noMaliciousCollusion && noSeriousImpactAndRemedied

theorem unlawfulProcedureBlocksArticleRelief
    (reformErrorWithinLegalFramework policyAlignedAndBeneficial diligentWithoutIllegalGain
     noMaliciousCollusion noSeriousImpactAndRemedied : Bool) :
    responsibilityReliefAvailable reformErrorWithinLegalFramework policyAlignedAndBeneficial false
      diligentWithoutIllegalGain noMaliciousCollusion noSeriousImpactAndRemedied = false := by
  simp [responsibilityReliefAvailable]

example : responsibilityReliefAvailable true true true true true true = true := by decide
example : responsibilityReliefAvailable true true false true true true = false := by decide
```

</details>

### [黄山市传统名茶保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f)

国家库镜像公布日 2024-10-14，施行日 2025-01-01。

> 第十九条　市农业农村管理部门应当会同相关部门，建设黄山传统名茶数字化管理平台，包括茶园管理、产量核定、专用标识申领和转换、产地溯源等功能，实现黄山传统名茶种植、采摘、加工、包装、销售等全流程数字化、可追溯管理。
> 黄山传统名茶专用标识实行统一标识、分类编码、数量管控，实现使用主体、年份、产地、茶树品种和鲜叶采摘、加工等过程可追溯管理。黄山传统名茶专用标识的印制、申领、发放、使用、保管以及监督检查等具体管理办法由市农业农村管理部门另行制定。
> 黄山传统名茶包装销售的，应当在包装显著位置加贴黄山传统名茶专用标识，禁止转让、赠与、借用、冒用黄山传统名茶专用标识，禁止伪造、擅自制造黄山传统名茶专用标识或者销售伪造、擅自制造的黄山传统名茶专用标识。

[第 19 条 · 第三款（包装标识义务） · 查看 Lean 形式化](黄山市传统名茶保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 输入已确认属于条例保护的黄山传统名茶，仅判断包装显著位置的标识义务。
def markingCompliant (packagedForSale specialMarkOnPackaging conspicuous : Bool) : Prop :=
  packagedForSale = true → specialMarkOnPackaging = true ∧ conspicuous = true

theorem visibleMarkRequired {specialMarkOnPackaging conspicuous : Bool} :
    markingCompliant true specialMarkOnPackaging conspicuous ↔
      (specialMarkOnPackaging = true ∧ conspicuous = true) := by
  simp [markingCompliant]

example : markingCompliant true true true := by unfold markingCompliant; decide
example : ¬ markingCompliant true true false := by unfold markingCompliant; decide
example : ¬ markingCompliant true false true := by unfold markingCompliant; decide
example : markingCompliant false false false := by unfold markingCompliant; decide
```

</details>

### [黄山市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1)

索引公布日 2022-10-17，施行日 2022-10-17。

> 第三条　市、县（区）人民政府应当建立由城市管理、公安、农业农村、卫生防疫、市场监管、财政等部门参加的养犬管理工作协调机制，协调解决养犬管理工作中的重大问题。
> 养犬管理工作所需经费纳入财政预算。

[第 3 条 · 市、县（区）人民政府的协调机制 · 查看 Lean 形式化](黄山市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府的协调机制。六类部门均应参加养犬管理工作协调机制，允许其他部门参加。 -/
def requiredCoordinationParticipation
    (urbanManagement police agriculture health marketRegulation finance : Bool) : Bool :=
  urbanManagement && police && agriculture && health && marketRegulation && finance

theorem missingFinancePreventsRequiredParticipation
    (urbanManagement police agriculture health marketRegulation finance : Bool)
    (missingFinance : finance = false) :
    requiredCoordinationParticipation
      urbanManagement police agriculture health marketRegulation finance = false := by
  simp [requiredCoordinationParticipation, missingFinance]

example : requiredCoordinationParticipation true true true true true true = true := by decide
example : requiredCoordinationParticipation true true true true true false = false := by decide
```

</details>

> 第五条　业主委员会、物业服务企业应当收集管理服务区域内养犬相关信息，协助做好养犬管理工作，可以组织制定并监督实施文明养犬规约，依法调解因养犬引起的纠纷。
> 业主委员会、物业服务企业应当对管理服务区域内的违法养犬行为进行劝阻。对犬吠扰民、犬只伤人等情况予以记录，并及时向公安部门报告。

[第 5 条 · 第二款，业主委员会和物业服务企业对管理服务区域内相关事件的报告 · 查看 Lean 形式化](黄山市养犬管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，业主委员会和物业服务企业对管理服务区域内相关事件的报告。对犬吠扰民、犬只伤人等情况予以记录并及时向公安部门报告。模型覆盖条文明列的两类事件。 -/
def mustRecordAndReportToPolice
    (inServiceArea nuisanceBarking dogInjury : Bool) : Bool :=
  inServiceArea && (nuisanceBarking || dogInjury)

theorem injuryTriggersRecordingAndReporting (nuisanceBarking : Bool) :
    mustRecordAndReportToPolice true nuisanceBarking true = true := by
  simp [mustRecordAndReportToPolice]

example : mustRecordAndReportToPolice true true false = true := by decide
example : mustRecordAndReportToPolice false true true = false := by decide
```

</details>

> 第七条　对饲养的犬只依法实行狂犬病免疫制度。犬只犬龄满三个月或者免疫间隔期满前，应当接受狂犬病免疫接种。
> 农业农村部门应当按照合理布局、方便接种的原则设置狂犬病免疫点，也可以委托符合条件的动物诊疗机构、宠物服务场所开展犬只狂犬病免疫接种工作，并向社会公布。
> 农业农村部门应当对已接种狂犬病疫苗的犬只发放狂犬病免疫证。
> 免疫机构或者场所工作人员应当对接种狂犬病疫苗的犬只健康基本状况进行评估，发现狂犬病疫犬或者疑似狂犬病疫犬的，应当立即报告有关管理部门处理。

[第 7 条 · 第七条第三款 · 查看 Lean 形式化](黄山市养犬管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第三款。农业农村部门应当对已接种狂犬病疫苗的犬只发放狂犬病免疫证 -/
def certificateRequired (vaccinatedAgainstRabies : Bool) : Prop :=
  vaccinatedAgainstRabies = true

theorem certificateRequiredAfterVaccination :
    certificateRequired true := rfl

example : certificateRequired true := certificateRequiredAfterVaccination
example : ¬ certificateRequired false := by unfold certificateRequired; decide
```

</details>

> 第二十二条　对病死或者死因不明的犬尸，养犬人应当按照动物防疫相关规定处理，不得自行掩埋或者丢弃犬尸。

[第 22 条 · 责任主体与禁止行为 · 查看 Lean 形式化](黄山市养犬管理条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任主体与禁止行为。病死或死因不明的犬尸，养犬人依法处理，不得自行掩埋或丢弃。 -/
inductive DogDeath22 where
  | disease | unknown | other

def ownerDisposalDuty22 (isKeeper : Bool) (death : DogDeath22) : Bool :=
  isKeeper && (match death with
    | .disease | .unknown => true
    | .other => false)

def disposalProhibited22 (isKeeper : Bool) (death : DogDeath22)
    (selfBurial discards : Bool) : Bool :=
  ownerDisposalDuty22 isKeeper death && (selfBurial || discards)

theorem unknownDeathBurialProhibited22 : disposalProhibited22 true .unknown true false = true := rfl
example : disposalProhibited22 true .disease false true = true := rfl
example : disposalProhibited22 true .unknown false false = false := rfl
example : disposalProhibited22 false .unknown true false = false := rfl
```

</details>

> 第二十六条　未登记犬只、无主犬只，经农业农村部门检疫合格的，可以由符合本条例规定条件的个人或者单位领养。
> 被领养的犬只应当按照规定接受狂犬病免疫，办理养犬登记并植入电子标识。

[第 26 条 · 第二十六条第一款及第二款登记部分 · 查看 Lean 形式化](黄山市养犬管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十六条第一款及第二款登记部分。未登记或无主犬只经农业农村部门检疫合格后，可由符合法定条件的个人或单位领养；领养后应当办理养犬登记 -/
inductive AdopterKind where
  | individual
  | entity

structure AdoptionCase where
  adopterKind : AdopterKind
  eligibleUnderRegulation : Bool
  unregistered : Bool
  ownerless : Bool
  clearedByAgricultureDepartment : Bool

def mayAdopt (c : AdoptionCase) : Prop :=
  (c.unregistered || c.ownerless) = true ∧
  c.clearedByAgricultureDepartment = true ∧
  c.eligibleUnderRegulation = true

def adoptionRegistrationRequired (hasAdopted : Bool) : Prop :=
  hasAdopted = true

theorem adoptionRequiresClearance (c : AdoptionCase) (h : mayAdopt c) :
    c.clearedByAgricultureDepartment = true :=
  h.2.1

example : mayAdopt ⟨.entity, true, false, true, true⟩ := by unfold mayAdopt; decide
example : mayAdopt ⟨.individual, true, true, false, true⟩ := by unfold mayAdopt; decide
example : ¬ mayAdopt ⟨.individual, true, true, true, false⟩ := by unfold mayAdopt; decide
example : ¬ mayAdopt ⟨.entity, false, true, false, true⟩ := by unfold mayAdopt; decide
example : adoptionRegistrationRequired true := by unfold adoptionRegistrationRequired; decide
example : ¬ adoptionRegistrationRequired false := by unfold adoptionRegistrationRequired; decide
```

</details>

> 第三十四条　违反本条例第十九条第一款规定，养犬人未采取有效措施制止犬吠干扰他人正常生活的，由公安部门处警告；警告后不改正的，处二百元以上五百元以下罚款。
> 违反本条例第十九条第三款规定，养犬人放任犬只恐吓他人的，由公安部门处二百元以上五百元以下罚款。

[第 34 条 · 第一款，公安部门对未有效制止扰民犬吠的罚款 · 查看 Lean 形式化](黄山市养犬管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，公安部门对未有效制止扰民犬吠的罚款。违反第十九条第一款且警告后不改正的，处二百元以上五百元以下罚款。 -/
def admissibleBarkingFine
    (violatedArticle19ParagraphOne warned failedToCorrect : Bool) (amount : Nat) : Prop :=
  violatedArticle19ParagraphOne = true ∧ warned = true ∧ failedToCorrect = true ∧
    200 ≤ amount ∧ amount ≤ 500

theorem barkingFineWithinStatutoryBounds
    (violatedArticle19ParagraphOne warned failedToCorrect : Bool) (amount : Nat)
    (admissible : admissibleBarkingFine
      violatedArticle19ParagraphOne warned failedToCorrect amount) :
    200 ≤ amount ∧ amount ≤ 500 :=
  admissible.2.2.2

example : admissibleBarkingFine true true true 200 := by
  unfold admissibleBarkingFine
  decide
example : admissibleBarkingFine true true true 500 := by
  unfold admissibleBarkingFine
  decide
example : ¬ admissibleBarkingFine true true true 501 := by
  unfold admissibleBarkingFine
  decide
example : ¬ admissibleBarkingFine true false true 200 := by
  unfold admissibleBarkingFine
  decide
```

</details>

### [黄山市农药安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第一条　为了加强农药安全管理，保障农产品质量安全，保护生态环境，根据《中华人民共和国生态环境法典》《农药管理条例》和有关法律、行政法规规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](黄山市农药安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。并列考虑农药安全管理、农产品质量安全和生态环境保护。 -/
def pesticidePurposesCheck (management quality environment : Bool) : Bool := management && quality && environment

theorem pesticidePurposes : pesticidePurposesCheck true true true = true := rfl

example : pesticidePurposesCheck true true true = true := rfl
example : pesticidePurposesCheck true true false = false := rfl
```

</details>

> 第三条　农药安全管理遵循统一管理、分级负责、绿色引领、依法治药的原则，坚持农药安全使用与保护生态环境、保障农产品质量安全并重。

[第 3 条 · 管理原则 · 查看 Lean 形式化](黄山市农药安全管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。同时核对统一管理、分级负责、绿色引领和依法治药。 -/
def managementPrinciplesCheck (unified tiered green lawful : Bool) : Bool := unified && tiered && green && lawful

theorem managementPrinciples : managementPrinciplesCheck true true true true = true := rfl

example : managementPrinciplesCheck true true true true = true := rfl
example : managementPrinciplesCheck true false true true = false := rfl
```

</details>

> 第六条　农药批发、零售依法实行经营许可制度，但经营卫生用农药的除外。
> 申请农药批发经营的，由市人民政府农业行政主管部门审查批准，核发农药经营许可证。
> 申请农药零售经营的，由经营者所在地县（区）人民政府农业行政主管部门审查批准，核发农药经营许可证。

[第 6 条 · 经营许可机关 · 查看 Lean 形式化](黄山市农药安全管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营许可机关。非卫生用农药的批发许可由市级农业主管部门负责，零售许可由所在地县区农业主管部门负责。 -/
def licensingJurisdictionCheck (hygiene wholesale city countyOfOperator : Bool) : Bool := !hygiene && ((wholesale && city) || (!wholesale && countyOfOperator))

theorem licensingJurisdiction : licensingJurisdictionCheck false true true false = true := rfl

example : licensingJurisdictionCheck false true true false = true := rfl
example : licensingJurisdictionCheck false true false true = false := rfl
```

</details>

> 第七条　鼓励农药批发经营者建设区域配送体系，完善农药仓储物流基础设施，建立农药经营网络，发展统一配送、统一价格、统一标识、统一服务的农药网点。
> 鼓励农药零售经营者从本市符合条件的农药批发经营者处购进农药。

[第 7 条 · 本地采购鼓励 · 查看 Lean 形式化](黄山市农药安全管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本地采购鼓励。零售商从本市符合条件的批发商采购属于鼓励活动。 -/
def localPurchaseEncouragedCheck (retailer localWholesaler qualified : Bool) : Bool := retailer && localWholesaler && qualified

theorem localPurchaseEncouraged : localPurchaseEncouragedCheck true true true = true := rfl

example : localPurchaseEncouragedCheck true true true = true := rfl
example : localPurchaseEncouragedCheck true true false = false := rfl
```

</details>

> 第八条　市人民政府农业行政主管部门根据农作物种植结构、病虫草鼠害交替演变规律、主要农产品质量风险监测和农业生产安全需要制定《黄山市农药安全使用指导目录》（以下简称《目录》）。
> 列入《目录》的农药以高效、低风险和生物农药、环境友好剂型为原则，按照农药有效成分、剂型、毒性加以标注。
> 国家明令禁止在茶叶、菊花、中草药材、蔬菜、瓜果等作物上使用的农药品种不得纳入《目录》。

[第 8 条 · 目录发布主体与禁入条件 · 查看 Lean 形式化](黄山市农药安全管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目录发布主体与禁入条件。由市农业主管部门制定目录，国家明令禁用于所列作物的品种不得纳入。 -/
def catalogScreenCheck (municipalAgriculturalAuthority nationallyProhibitedForListedCrops : Bool) : Bool := municipalAgriculturalAuthority && !nationallyProhibitedForListedCrops

theorem catalogScreen : catalogScreenCheck true false = true := rfl

example : catalogScreenCheck true false = true := rfl
example : catalogScreenCheck true true = false := rfl
```

</details>

> 第十条　因防治病虫害和其他特殊紧急需要临时使用《目录》外农药的，市、县（区）人民政府农业行政主管部门应当加强管理和指导，建立健全农药安全、合理使用制度。

[第 10 条 · 临时目录外使用的行政职责 · 查看 Lean 形式化](黄山市农药安全管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时目录外使用的行政职责。防治病虫害或其他特殊紧急需要导致临时目录外使用时，市和县区农业主管部门承担管理指导职责。 -/
def temporaryUseOversightCheck (temporary outsideCatalog pestControl otherEmergency : Bool) : Bool := temporary && outsideCatalog && (pestControl || otherEmergency)

theorem temporaryUseOversight : temporaryUseOversightCheck true true false true = true := rfl

example : temporaryUseOversightCheck true true false true = true := rfl
example : temporaryUseOversightCheck true true false false = false := rfl
```

</details>

> 第十三条　鼓励采用生物防治、物理防治、先进施药器械和专业化防治等措施，逐步减少农药使用量。对使用低毒、安全、高效农药或者采用生物、物理等技术防治病虫害的，市、县（区）人民政府给予奖励。具体奖励办法由市人民政府另行制定。

[第 13 条 · 奖励办法制定 · 查看 Lean 形式化](黄山市农药安全管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 奖励办法制定。奖励具体办法由市人民政府另行制定，给付奖励可由市或县区政府实施。 -/
def rewardResponsibilitiesCheck (municipalRulemaker municipalAwarder countyAwarder : Bool) : Bool := municipalRulemaker && (municipalAwarder || countyAwarder)

theorem rewardResponsibilities : rewardResponsibilitiesCheck true false true = true := rfl

example : rewardResponsibilitiesCheck true false true = true := rfl
example : rewardResponsibilitiesCheck false true false = false := rfl
```

</details>

> 第十六条　农药经营者不得加工、分装农药，不得在农药中添加任何物质，不得采购、销售包装和标签不符合规定，未附具产品质量检验合格证，未取得有关许可证明文件的农药。

[第 16 条 · 采购销售文件与包装条件 · 查看 Lean 形式化](黄山市农药安全管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采购销售文件与包装条件。经营者采购或销售时应具备合规包装和标签、质检合格证以及相关许可证明。 -/
def saleDocumentationCheck (packagingAndLabel inspectionCertificate permits : Bool) : Bool := packagingAndLabel && inspectionCertificate && permits

theorem saleDocumentation : saleDocumentationCheck true true true = true := rfl

example : saleDocumentationCheck true true true = true := rfl
example : saleDocumentationCheck true false true = false := rfl
```

</details>

> 第十七条　农药使用者应当严格按照农药的标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项使用农药，不得扩大使用范围、加大用药剂量或者改变使用方法。
> 村民会议、农民专业合作社等自治组织，为提升农产品品质，可以自主约定在特定作物上限制使用某些农药品种。

[第 17 条 · 自治组织自主约定 · 查看 Lean 形式化](黄山市农药安全管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治组织自主约定。自治组织可以为提升农产品品质约定限制某些农药品种在特定作物上的使用。 -/
def autonomousRestrictionCheck (selfGovernance qualityAim specifiedCrop specifiedVariety : Bool) : Bool := selfGovernance && qualityAim && specifiedCrop && specifiedVariety

theorem autonomousRestriction : autonomousRestrictionCheck true true true true = true := rfl

example : autonomousRestrictionCheck true true true true = true := rfl
example : autonomousRestrictionCheck true true false true = false := rfl
```

</details>

> 第十八条　农药使用者应当保护环境，保护有益生物和珍稀物种，不得在饮用水水源保护区、河道、溪流、湖泊、水库（塘）内丢弃农药、农药包装物或者清洗施药器械。
> 严禁在饮用水水源保护区内使用农药，严禁使用农药毒鱼、虾、鸟、兽等。

[第 18 条 · 水域环境保护 · 查看 Lean 形式化](黄山市农药安全管理条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水域环境保护。所列水域不得丢弃农药、农药包装物或清洗施药器械。 -/
def waterwayProhibitionCheck (listedWater discardedPesticide discardedPackaging washedEquipment : Bool) : Bool := listedWater && (discardedPesticide || discardedPackaging || washedEquipment)

theorem waterwayProhibition : waterwayProhibitionCheck true false true false = true := rfl

example : waterwayProhibitionCheck true false true false = true := rfl
example : waterwayProhibitionCheck false false true false = false := rfl
```

</details>

> 第二十七条　市、县（区）人民政府农业行政主管部门及其工作人员有下列行为之一的，由本级人民政府责令改正；对负有责任的领导人员和直接责任人员，依法给予处分：
> （一）不履行监督管理职责，所辖行政区域的违法农药经营活动造成重大损失或者恶劣社会影响；
> （二）对不符合条件的申请人准予许可或者对符合条件的申请人拒不准予许可；
> （三）参与农药经营活动；
> （四）有其他徇私舞弊、滥用职权、玩忽职守行为。

[第 27 条 · 许可错误纠正 · 查看 Lean 形式化](黄山市农药安全管理条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可错误纠正。对不符合条件者许可或对符合条件者拒绝时，由本级政府责令改正。 -/
def incorrectLicensingCheck (qualified granted sameLevelGovernment : Bool) : Bool := sameLevelGovernment && (qualified != granted)

theorem incorrectLicensing : incorrectLicensingCheck false true true = true := rfl

example : incorrectLicensingCheck false true true = true := rfl
example : incorrectLicensingCheck true true true = false := rfl
```

</details>

> 第二十九条　本条例自2019年7月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](黄山市农药安全管理条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文将施行日期定为2019年7月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def pesticideDateReached (yyyymmdd : Nat) : Bool := decide (20190701 ≤ yyyymmdd)

theorem pesticideCommencementDate : pesticideDateReached 20190701 = true := rfl

example : pesticideDateReached 20190701 = true := rfl
example : pesticideDateReached 20190630 = false := rfl
```

</details>

### [黄山市制止餐饮浪费行为条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第三条　制止餐饮浪费工作坚持政府主导、行业自律、社会共治、公众参与的原则，系统推进制止餐饮浪费综合治理体系建设。

[第 3 条 · 制止餐饮浪费工作的四项治理原则 · 查看 Lean 形式化](黄山市制止餐饮浪费行为条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制止餐饮浪费工作的四项治理原则。工作坚持政府主导、行业自律、社会共治和公众参与，并系统推进综合治理体系建设。 -/
def followsGovernancePrinciples (government industry society participation : Bool) : Bool :=
  government && industry && society && participation

theorem noPublicParticipationFails (government industry society : Bool) :
    followsGovernancePrinciples government industry society false = false := by
  simp [followsGovernancePrinciples]

example : followsGovernancePrinciples true true true true = true := by decide
example : followsGovernancePrinciples true false true true = false := by decide
```

</details>

### [黄山市太平湖风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第八条　禁止违反规划，在太平湖风景区内设立各类开发区和在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物。

[第 8 条 · 违反规划的开发区设立及核心景区列明建设 · 查看 Lean 形式化](黄山市太平湖风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反规划的开发区设立及核心景区列明建设。禁止违反规划在太平湖风景区内设立各类开发区，或在核心景区内进行本条列明的建设。 -/
def prohibitedByArticleEight
    (contraryToPlan inScenicArea establishesDevelopmentZone
      inCoreArea constructsListedBuilding : Bool) : Bool :=
  contraryToPlan &&
    ((inScenicArea && establishesDevelopmentZone) || (inCoreArea && constructsListedBuilding))

theorem contraryListedCoreConstructionProhibited
    (inScenicArea establishesDevelopmentZone : Bool) :
    prohibitedByArticleEight true inScenicArea establishesDevelopmentZone true true = true := by
  simp [prohibitedByArticleEight]

example : prohibitedByArticleEight true true true false false = true := by decide
example : prohibitedByArticleEight false true false true true = false := by decide
example : prohibitedByArticleEight true true false false true = false := by decide
```

</details>

> 第九条　太平湖风景区内建设房屋或者其他工程等，应当经管委会按照规划审核后，依照有关法律、法规的规定办理审批手续。

[第 9 条 · 风景区内房屋或其他工程的审批顺序 · 查看 Lean 形式化](黄山市太平湖风景名胜区条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区内房屋或其他工程的审批顺序。管委会应先按照规划审核，其后依照有关法律、法规办理审批手续。用自然数表示两步骤的时序。 -/
def satisfiesProjectReviewSequence
    (inArea constructionProject : Bool) (review approval : Nat) : Prop :=
  (inArea = true ∧ constructionProject = true) → review < approval

theorem approvalCannotPrecedeOrCoincideWithReview
    (review approval : Nat) (tooEarly : approval ≤ review) :
    ¬ satisfiesProjectReviewSequence true true review approval := by
  intro sequence
  exact Nat.not_lt_of_ge tooEarly (sequence ⟨rfl, rfl⟩)

example : satisfiesProjectReviewSequence true true 2 3 := by
  unfold satisfiesProjectReviewSequence
  decide
example : ¬ satisfiesProjectReviewSequence true true 3 3 := by
  unfold satisfiesProjectReviewSequence
  decide
```

</details>

> 第十一条　确因保护管理及工程需要进行临时建设的，应当经管委会同意，临时建设应当在批准的使用期限内自行拆除。

[第 11 条 · 确因保护管理及工程需要的临时建设 · 查看 Lean 形式化](黄山市太平湖风景名胜区条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确因保护管理及工程需要的临时建设。临时建设应经管委会同意，并在批准的使用期限内自行拆除。以同一起点计量批准期限和自行拆除时间。 -/
def satisfiesTemporaryConstructionRequirements
    (committeeConsent : Bool) (approvedDuration removalTime : Nat) : Prop :=
  committeeConsent = true ∧ removalTime ≤ approvedDuration

theorem lateRemovalFailsDespiteConsent (approvedDuration removalTime : Nat)
    (late : approvedDuration < removalTime) :
    ¬ satisfiesTemporaryConstructionRequirements true approvedDuration removalTime := by
  intro compliant
  exact Nat.not_le_of_lt late compliant.2

example : satisfiesTemporaryConstructionRequirements true 10 10 := by
  unfold satisfiesTemporaryConstructionRequirements
  decide
example : ¬ satisfiesTemporaryConstructionRequirements true 10 11 := by
  unfold satisfiesTemporaryConstructionRequirements
  decide
example : ¬ satisfiesTemporaryConstructionRequirements false 10 9 := by
  unfold satisfiesTemporaryConstructionRequirements
  decide
```

</details>

### [黄山市实施《中华人民共和国非物质文化遗产法》办法](https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d)

索引公布日 2022-12-05，施行日 2023-01-01。

> 第一条　根据《中华人民共和国非物质文化遗产法》，结合本市实际，制定本办法。

[第 1 条 · 制定依据 · 查看 Lean 形式化](黄山市实施《中华人民共和国非物质文化遗产法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。实施办法依据非物质文化遗产法，结合本市实际。 -/
def heritageBasesCheck (heritageLaw localConditions : Bool) : Bool := heritageLaw && localConditions

theorem heritageBases : heritageBasesCheck true true = true := rfl

example : heritageBasesCheck true true = true := rfl
example : heritageBasesCheck true false = false := rfl
```

</details>

> 第二条　非物质文化遗产保护应当以社会主义核心价值观为引领，坚持党委领导、政府负责、部门协同、社会参与的工作格局，贯彻保护为主、抢救第一、合理利用、传承发展的工作方针。

[第 2 条 · 保护工作格局 · 查看 Lean 形式化](黄山市实施《中华人民共和国非物质文化遗产法》办法.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护工作格局。以社会主义核心价值观为引领，工作格局包含党委领导、政府负责、部门协同、社会参与。 -/
def heritageGovernanceCheck (values party government departments publicParticipation : Bool) : Bool := values && party && government && departments && publicParticipation

theorem heritageGovernance : heritageGovernanceCheck true true true true true = true := rfl

example : heritageGovernanceCheck true true true true true = true := rfl
example : heritageGovernanceCheck true true true false true = false := rfl
```

</details>

### [黄山市屯溪老街历史文化街区保护条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68)

索引公布日 2025-05-28，施行日 2025-09-01。

> 第六条　市人民政府成立屯溪老街保护专家咨询组织，为屯溪老街保护、管理和利用相关重大决策事项提供咨询意见。

[第 6 条 · 市人民政府成立的屯溪老街保护专家咨询组织 · 查看 Lean 形式化](黄山市屯溪老街历史文化街区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府成立的屯溪老街保护专家咨询组织。专家咨询组织为屯溪老街保护、管理或利用涉及的重大决策事项提供咨询意见。 -/
def withinConsultation (major protection management utilization : Bool) : Bool :=
  major && (protection || management || utilization)

theorem majorUtilizationWithinConsultation (protection management : Bool) :
    withinConsultation true protection management true = true := by
  simp [withinConsultation]

example : withinConsultation true false true false = true := by decide
example : withinConsultation false true false false = false := by decide
```

</details>

> 第九条　屯溪老街保护范围内禁止实施下列破坏老街传统格局和历史风貌、危害老街安全的行为：
> （一）擅自在建筑物外立面增设、拆改门窗；
> （二）在建筑物、构筑物等设施上涂污、刻划；
> （三）临街搭晾衣物、吊挂以及堆放有碍市容的物品；
> （四）擅自占道经营、出店经营；
> （五）损坏基础设施、绿化设施；
> （六）不按规定停放车辆；
> （七）违反规定在室内、疏散通道等区域内为电动车辆充电；
> （八）私拉乱接线缆；
> （九）违反规定产生噪声、粉尘、油烟、污水等污染环境；
> （十）生产、储存爆炸性、易燃性、毒害性、放射性、腐蚀性危险品；
> （十一）妨碍消防设施设备正常使用；
> （十二）其他危害屯溪老街保护的行为。

[第 9 条 · 屯溪老街保护范围内第（一）至（六）、（九）、（十二）项行为 · 查看 Lean 形式化](黄山市屯溪老街历史文化街区保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 屯溪老街保护范围内第（一）至（六）、（九）、（十二）项行为。仅按所列项目判断是否触发本条禁止，活动须发生在保护范围内。各参数表示已经满足对应项目的原文条件。 -/
def prohibitedStreetConduct (inside exterior graffiti displays vending damage parking
    pollution otherHarm : Bool) : Bool :=
  inside && (exterior || graffiti || displays || vending || damage || parking ||
    pollution || otherHarm)

theorem outsideRangeNoListedProhibition (exterior graffiti displays vending damage parking
    pollution otherHarm : Bool) :
    prohibitedStreetConduct false exterior graffiti displays vending damage parking
      pollution otherHarm = false := by
  simp [prohibitedStreetConduct]

example : prohibitedStreetConduct true false true false false false false false false = true := by decide
example : prohibitedStreetConduct true false false false false false false false false = false := by decide
```

</details>

> 第十五条　积极探索应用物联网、视联网、人工智能、大数据等先进技术，提升屯溪老街消防技防水平。
> 区人民政府应当组建屯溪老街专职消防队伍，开展日常消防宣传、安全检查，定期开展消防演练。
> 屯溪老街保护范围内建筑物、构筑物所有权人、使用权人应当确保建筑物、构筑物内的电气线路和设备符合消防安全标准，配备必要的消防设施，并开展定期检查和维护，保障消防安全。

[第 15 条 · 第十五条第二款组建队伍与日常宣传部分及第三款一般责任 · 查看 Lean 形式化](黄山市屯溪老街历史文化街区保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条第二款组建队伍与日常宣传部分及第三款一般责任。区人民政府应组建专职消防队伍开展日常消防宣传；保护范围内建筑物或构筑物的所有权人、使用权人承担消防设施配置、定期检查维护及电气线路和设备标准方面的责任 -/
structure DistrictFireAdministration where
  hasDedicatedTeam : Prop
  conductsRoutineEducation : Prop

def meetsTeamAndEducationDuties (a : DistrictFireAdministration) : Prop :=
  a.hasDedicatedTeam ∧ a.conductsRoutineEducation

structure ProtectedPremises where
  inProtectionArea : Bool
  buildingOrStructure : Bool
  owner : Bool
  holderOfUseRight : Bool

def fireSafetyDutiesApply (p : ProtectedPremises) : Prop :=
  (p.inProtectionArea && p.buildingOrStructure &&
    (p.owner || p.holderOfUseRight)) = true

structure PremisesFireSafety where
  wiringAndEquipmentMeetStandards : Prop
  necessaryFacilitiesProvided : Prop
  regularInspectionsAndMaintenance : Prop

def fulfillsPremisesDuties (s : PremisesFireSafety) : Prop :=
  s.wiringAndEquipmentMeetStandards ∧ s.necessaryFacilitiesProvided ∧
    s.regularInspectionsAndMaintenance

theorem useRightTriggersDuties : fireSafetyDutiesApply ⟨true, true, false, true⟩ :=
  rfl

example : fireSafetyDutiesApply ⟨true, true, true, false⟩ := by unfold fireSafetyDutiesApply; decide
example : ¬ fireSafetyDutiesApply ⟨false, true, true, true⟩ := by unfold fireSafetyDutiesApply; decide
example : ¬ fireSafetyDutiesApply ⟨true, true, false, false⟩ := by unfold fireSafetyDutiesApply; decide
example : meetsTeamAndEducationDuties ⟨True, True⟩ := ⟨trivial, trivial⟩
example : ¬ meetsTeamAndEducationDuties ⟨True, False⟩ := fun h => h.2
```

</details>

> 第二十八条　本条例自2025年9月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250901 day

theorem boundary : ¬ started 20250831 ∧ started 20250901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [黄山市徽州古建筑保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031)

索引公布日 2017-12-25，施行日 2018-01-18。

> 第十六条　市、县（区）文物主管部门和有关部门应当加强对古建筑的白蚁、粉蠹、黑蜂等有害生物的防治。防治古建筑有害生物应当防止环境污染或危害人体健康。

[第 16 条 · 古建筑有害生物防治的环境和人体健康要求 · 查看 Lean 形式化](黄山市徽州古建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古建筑有害生物防治的环境和人体健康要求。古建筑有害生物防治应防止环境污染和人体健康危害。 -/
def satisfiesProtection (pollution healthHarm : Bool) : Bool :=
  !pollution && !healthHarm

theorem healthHarmFailsProtection (pollution : Bool) :
    satisfiesProtection pollution true = false := by
  simp [satisfiesProtection]

example : satisfiesProtection false false = true := by decide
example : satisfiesProtection true false = false := by decide
```

</details>

> 第二十条　鼓励通过以下方式依法合理利用古建筑：
> （一）开办博物馆、图书馆、美术馆、纪念馆 ；
> （二）开设徽州民间艺术、传统工艺、民俗展示、非遗传习场所；
> （三）开办教育培训、文化创意基地；
> （四）开发旅游景点；
> （五）开办民宿、客栈；
> （六）举办文化体验活动；
> （七）其他有利于古建筑保护的利用方式。

[第 20 条 · 依法合理利用古建筑的鼓励范围 · 查看 Lean 形式化](黄山市徽州古建筑保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法合理利用古建筑的鼓励范围。列举六类利用方式，并包括其他有利于古建筑保护的利用方式。依法和合理为共同条件。 -/
inductive BuildingUse where
  | museumLibraryGalleryMemorial | folkArtCraftCustomHeritage
  | educationOrCreativeBase | tourism | lodging | culturalExperience | other
  deriving DecidableEq

def encouragedBuildingUse (lawful reasonable : Bool) (kind : BuildingUse)
    (helpsProtection : Bool) : Bool :=
  lawful && reasonable && (decide (kind ≠ .other) || helpsProtection)

theorem otherUseWithoutProtectionNotEncouraged (lawful reasonable : Bool) :
    encouragedBuildingUse lawful reasonable .other false = false := by
  simp [encouragedBuildingUse]

example : encouragedBuildingUse true true .lodging false = true := by decide
example : encouragedBuildingUse true false .other true = false := by decide
```

</details>

### [黄山市徽州文书档案保护条例](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c)

索引公布日 2021-10-21，施行日 2022-01-01。

> 第七条　市、县（区）国家综合档案馆负责徽州文书档案收集、保护、利用、管理工作。

[第 7 条 · 市、县（区）国家综合档案馆 · 查看 Lean 形式化](黄山市徽州文书档案保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）国家综合档案馆。上述档案馆负责徽州文书档案的收集、保护、利用和管理。 -/
inductive ArchiveInstitution where
  | cityComprehensive | countyComprehensive | other
  deriving DecidableEq

inductive RecordTask where
  | collection | protection | utilization | management | other
  deriving DecidableEq

def archiveResponsible (institution : ArchiveInstitution) (huizhouRecord : Bool)
    (task : RecordTask) : Bool :=
  huizhouRecord && decide (institution ≠ .other) && decide (task ≠ .other)

theorem countyArchiveManagesHuizhouRecords :
    archiveResponsible .countyComprehensive true .management = true := by decide

example : archiveResponsible .cityComprehensive true .collection = true := by decide
example : archiveResponsible .other true .protection = false := by decide
```

</details>

### [黄山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6)

索引公布日 2020-10-20，施行日 2020-12-01。

> 第十三条　非机动车驾驶人不得有下列行为：
> 不按照交通信号灯、标志标线通行，违反规定逆向行驶；
> （二）行经没有交通信号灯的道路或者人行横道，不主动避让行人；
> （三）违反规定在机动车道内行驶、滞留；
> （四）驾驶电动自行车不佩戴安全头盔；
> （五）驾驶中手持使用通讯工具、牵引动物；
> （六）违反规定载人载物，违反规定加装雨蓬等装置；
> （七）在建筑内的共用走道、楼梯间、安全出口处等公共区域停放电动车或者给电动车充电。

[第 13 条 · 非机动车驾驶人在无信号灯处对行人的避让 · 查看 Lean 形式化](黄山市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非机动车驾驶人在无信号灯处对行人的避让。非机动车驾驶人行经没有交通信号灯的道路或者人行横道，不主动避让行人，属于禁止行为。 -/
def failureToYield (road crossing trafficLights yieldedToPedestrians : Bool) : Bool :=
  (road || crossing) && !trafficLights && !yieldedToPedestrians

theorem failureToYieldProhibited (road trafficLights yieldedToPedestrians : Bool)
    (noLights : trafficLights = false) (noYield : yieldedToPedestrians = false) :
    failureToYield road true trafficLights yieldedToPedestrians = true := by
  simp [failureToYield, noLights, noYield]

example : failureToYield true false false false = true := by decide
example : failureToYield false true false true = false := by decide
example : failureToYield false true true false = false := by decide
```

</details>

> 第二十五条　物业服务企业、业主委员会应当对物业管理区域内禁止的不文明行为，及时予以劝阻、制止，劝阻、制止无效的，应当及时向有关行政主管部门报告并协助取证。

[第 25 条 · 物业管理区域内的报告与协助取证 · 查看 Lean 形式化](黄山市文明行为促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理区域内的报告与协助取证。物业服务企业、业主委员会劝阻、制止禁止的不文明行为无效时，应当及时报告有关行政主管部门，并协助取证。 -/
def reportAndAssist (inManagedArea prohibitedConduct interventionFailed : Bool) : Bool :=
  inManagedArea && prohibitedConduct && interventionFailed

theorem ineffectiveInterventionRequiresReporting (inManagedArea prohibitedConduct interventionFailed : Bool)
    (area : inManagedArea = true) (prohibited : prohibitedConduct = true)
    (failed : interventionFailed = true) :
    reportAndAssist inManagedArea prohibitedConduct interventionFailed = true := by
  simp [reportAndAssist, area, prohibited, failed]

example : reportAndAssist true true true = true := by decide
example : reportAndAssist true true false = false := by decide
```

</details>

### [黄山市松材线虫病防治条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91)

索引公布日 2018-06-26，施行日 2018-08-01。

> 第一条　为了加强松材线虫病防治工作，保护黄山市松林资源，维护自然生态安全，依据《中华人民共和国森林法》、国务院《植物检疫条例》《森林病虫害防治条例》等法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](黄山市松材线虫病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。同时将加强防治、保护黄山市松林资源、维护自然生态安全列为目标。 -/
def pineOrdinancePurposesCheck (prevention pineResources ecology : Bool) : Bool := prevention && pineResources && ecology

theorem pineOrdinancePurposes : pineOrdinancePurposesCheck true true true = true := rfl

example : pineOrdinancePurposesCheck true true true = true := rfl
example : pineOrdinancePurposesCheck true false true = false := rfl
```

</details>

> 第三条　本条例所称松材线虫病，是指因松材线虫侵入感染松树而造成的一种毁灭性松树病害。
> 松材线虫病发生区，是指以县级行政区域为单位，经法定程序确认有松材线虫病疫情，但未经法定程序公布的松材线虫病发生区域。
> 重点预防区，是指县级以上人民政府根据松材线虫病防控需要，划定并公布的重点防控区域。
> 松科植物及其制品，是指可感染松材线虫病或被媒介昆虫寄生的树木及其制品，但不含经高温、高压等工艺处理的纤维板、胶合板、刨花板和木炭等。

[第 3 条 · 重点预防区的行政要件 · 查看 Lean 形式化](黄山市松材线虫病防治条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点预防区的行政要件。重点预防区由县级以上人民政府根据需要划定并公布。 -/
def keyZoneDesignationCheck (countyOrHigher need designated published : Bool) : Bool := countyOrHigher && need && designated && published

theorem keyZoneDesignation : keyZoneDesignationCheck true true true true = true := rfl

example : keyZoneDesignationCheck true true true true = true := rfl
example : keyZoneDesignationCheck true true true false = false := rfl
```

</details>

> 第五条　松材线虫病防治工作实行林长制。在松材线虫病防治工作中，林长应当落实防控责任，协调解决工作中的重大问题。
> 市人民政府负责组织领导全市松材线虫病防治工作，设立松材线虫病防治专项资金，协调跨县级行政区域松材线虫病疫情处置、联防联治，保障松材线虫病防治。
> 专项资金的使用办法由市人民政府制定。

[第 5 条 · 专项资金职责 · 查看 Lean 形式化](黄山市松材线虫病防治条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项资金职责。市政府设立专项资金，并制定专项资金使用办法。 -/
def municipalFundDutiesCheck (municipal established usageRules : Bool) : Bool := municipal && established && usageRules

theorem municipalFundDuties : municipalFundDutiesCheck true true true = true := rfl

example : municipalFundDutiesCheck true true true = true := rfl
example : municipalFundDutiesCheck true true false = false := rfl
```

</details>

> 第六条　县级以上人民政府履行下列松材线虫病防治职责：
> （一）根据松材线虫病防控需要划定并公布重点预防区；
> （二）组织开展疫情监测和春秋专项普查；
> （三）发生松材线虫病疫情时，决定启动应急预案，施行紧急除治措施；
> （四）适时组织松科植物及其制品检疫检查活动；
> （五）将松材线虫病防治所需经费纳入本级财政预算。
> 县级以上人民政府、黄山风景区管委会、黄山经济开发区管委会设立的松材线虫病防治指挥机构承担具体的组织、指挥、协调、督促工作。

[第 6 条 · 财政预算职责 · 查看 Lean 形式化](黄山市松材线虫病防治条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算职责。县级以上人民政府将防治经费纳入本级财政预算。 -/
def preventionBudgetDutyCheck (countyOrHigher inBudget ownLevel : Bool) : Bool := countyOrHigher && inBudget && ownLevel

theorem preventionBudgetDuty : preventionBudgetDutyCheck true true true = true := rfl

example : preventionBudgetDutyCheck true true true = true := rfl
example : preventionBudgetDutyCheck true true false = false := rfl
```

</details>

> 第七条　县级以上林业行政主管部门，黄山风景区管委会、黄山经济开发区管委会园林主管部门负责下列松材线虫病防治工作：
> （一）负责本行政区域内松材线虫病防治工作；
> （二）负责疫情监测和专项普查方案的实施，并向本级人民政府和上一级林业行政主管部门报告监测普查情况；
> （三）制订松材线虫病防治应急预案，报本级人民政府批准，按照应急预案的要求，储备防治物资，组建应急队伍，开展防治技能培训和应急演练；
> （四）建立健全松材线虫病监测预警体系，加强松材线虫病防治基础设施建设；
> （五）根据监测普查结果，编制年度松材线虫病防治方案，并报本级人民政府和上一级防治指挥机构批准后组织实施；
> （六）落实防治指挥机构部署，开展松科植物及其制品检疫检查；
> （七）负责社会化防治组织的监管和业务指导。
> 县级以上林业行政主管部门所属的林业有害生物防治检疫机构（以下简称林检机构）负责松材线虫病疫情监测预警、检验检疫以及相关技术服务、业务培训等工作。

[第 7 条 · 年度方案批准 · 查看 Lean 形式化](黄山市松材线虫病防治条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度方案批准。年度方案须报本级政府和上一级防治指挥机构批准后组织实施。 -/
def annualPlanApprovalCheck (ownGovernment priorCommand priorToImplementation : Bool) : Bool := ownGovernment && priorCommand && priorToImplementation

theorem annualPlanApproval : annualPlanApprovalCheck true true true = true := rfl

example : annualPlanApprovalCheck true true true = true := rfl
example : annualPlanApprovalCheck true false true = false := rfl
```

</details>

> 第十条　鼓励和支持公民、法人以及其他组织参与松材线虫病防治工作。对发现并及时报告疫情或者为松材线虫病防治做出显著贡献的单位和个人，按照国家有关规定给予表彰和奖励。

[第 10 条 · 表彰奖励条件 · 查看 Lean 形式化](黄山市松材线虫病防治条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励条件。发现并及时报告或作出显著贡献的单位和个人按国家有关规定获表彰奖励。 -/
def recognitionCriteriaCheck (eligibleEntity discovered timelyReport significantContribution : Bool) : Bool := eligibleEntity && ((discovered && timelyReport) || significantContribution)

theorem recognitionCriteria : recognitionCriteriaCheck true true true false = true := rfl

example : recognitionCriteriaCheck true true true false = true := rfl
example : recognitionCriteriaCheck true true false false = false := rfl
```

</details>

> 第十三条　松材线虫病疫情信息由国家指定的机关或者单位进行发布，其他任何单位和个人不得伪造或者发布虚假松材线虫病疫情信息。

[第 13 条 · 信息发布主体 · 查看 Lean 形式化](黄山市松材线虫病防治条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息发布主体。疫情信息发布权限归国家指定机关或者单位。 -/
def publicationAuthorityCheck (organOrUnit nationallyDesignated : Bool) : Bool := organOrUnit && nationallyDesignated

theorem publicationAuthority : publicationAuthorityCheck true true = true := rfl

example : publicationAuthorityCheck true true = true := rfl
example : publicationAuthorityCheck true false = false := rfl
```

</details>

> 第十四条　禁止将松材线虫病疫区、发生区的松科植物及其制品调往未发生松材线虫病疫情的区域。
> 禁止将松科植物及其制品调入重点预防区。
> 禁止在每年的4月1日至10月31日期间，将松科植物及其制品运经重点预防区。
> 禁止任何单位和个人在重点预防区内非法加工、经营松科植物及其制品。

[第 14 条 · 重点预防区调入限制 · 查看 Lean 形式化](黄山市松材线虫病防治条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点预防区调入限制。所列松科植物及其制品不得调入重点预防区。 -/
def restrictedZoneInboundCheck (coveredGoods inbound keyZone : Bool) : Bool := coveredGoods && inbound && keyZone

theorem restrictedZoneInbound : restrictedZoneInboundCheck true true true = true := rfl

example : restrictedZoneInboundCheck true true true = true := rfl
example : restrictedZoneInboundCheck true false true = false := rfl
```

</details>

> 第十五条　任何单位和个人需要调入松科植物及其制品的，调入单位或者个人应当向县级以上林检机构申报，经审查后，提出检疫管理意见，向调出地森防检疫机构提出《检疫要求书》。
> 对经复检发现带有松材线虫或者松褐天牛的松科植物及其制品，由县级以上林检机构负责监督除害处理，其损失和费用由调入单位和个人承担。

[第 15 条 · 调入申报程序 · 查看 Lean 形式化](黄山市松材线虫病防治条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调入申报程序。调入单位或个人向县级以上林检机构申报，经审查提出检疫管理意见，再向调出地机构提出检疫要求书。 -/
def inboundFilingProcessCheck (filingCountyOrHigher reviewOpinion requestToOrigin : Bool) : Bool := filingCountyOrHigher && reviewOpinion && requestToOrigin

theorem inboundFilingProcess : inboundFilingProcessCheck true true true = true := rfl

example : inboundFilingProcessCheck true true true = true := rfl
example : inboundFilingProcessCheck true false true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [歙县徽州古城保护条例](原文/歙县徽州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L39) · [第 6 条 · 义务](行为规范001.lean#L43) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L47) · [第 10 条 · 普遍禁止](条文补录701.lean#L14) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 13 条 · 规定要求核对](条文补录1401.lean#L13) · [第 14 条 · 编制文件](条文补录1601.lean#L12) · [第 15 条 · 编制文件](条文补录1601.lean#L25) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 18 条 · 条件许可行为](条文补录901.lean#L12) · [19](歙县徽州古城保护条例.lean#L11) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 23 条 · 鼓励事项](条文补录1501.lean#L12) · [24](歙县徽州古城保护条例.lean#L56) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [26](歙县徽州古城保护条例.lean#L27) · [第 27 条 · 禁止行为](条文补录001.lean#L14) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 29 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 30 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 32 条 · 义务](行为规范001.lean#L51) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L13) · [34](歙县徽州古城保护条例.lean#L87) · [第 35 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 37 条 · 罚款区间](条文补录001.lean#L31) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 罚款区间](条文补录001.lean#L44) · [第 40 条 · 罚款区间](条文补录001.lean#L57) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 42 条 · 何时开始施行](条文补录001.lean#L70) |
| [黄山市人民代表大会及其常务委员会立法程序规定](原文/黄山市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18) | 34 | [1](黄山市人民代表大会及其常务委员会立法程序规定.lean#L11) · [2](黄山市人民代表大会及其常务委员会立法程序规定.lean#L23) · [第 3 条 · 主体许可行为](条文补录901.lean#L25) · [第 4 条 · 义务](行为规范001.lean#L58) · [第 5 条 · 报告报送要求](条文补录2401.lean#L11) · [第 6 条 · 组织实施主体](条文补录2201.lean#L12) · [第 7 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 9 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L15) · [第 11 条 · 明确事项核对](条文补录3001.lean#L12) · [第 12 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 14 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 15 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 17 条 · 过半数](条文补录101.lean#L13) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 过半数](条文补录101.lean#L26) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 23 条 · 阶段义务](条文补录501.lean#L15) · [第 24 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 25 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 26 条 · 期限余量](数值规则.lean#L24) · [第 27 条 · 日数余量](条文补录001.lean#L83) · [第 28 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 29 条 · 决定审批主体](条文补录2201.lean#L25) · [第 30 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 31 条 · 过半数](条文补录101.lean#L42) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 33 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 34 条 · 何时开始施行](条文补录14202.lean#L14) |
| [黄山市优化营商环境条例](原文/黄山市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 适用语境与履行义务](条文补录14204.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 并列公开核对](条文补录2301.lean#L26) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 11 条 · 义务与禁止](条文补录601.lean#L14) · [第 12 条 · 工作日数余量](条文补录001.lean#L97) · [第 13 条 · 期限余量](数值规则.lean#L37) · [第 14 条 · 义务](行为规范001.lean#L65) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 16 条 · 义务](行为规范001.lean#L69) · [第 17 条 · 并列四项任务](条文补录1101.lean#L13) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 22 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L73) · [第 25 条 · 分句条件义务](条文补录601.lean#L40) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [27](黄山市优化营商环境条例.lean#L11) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 31 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 32 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 33 条 · 追责前提及认定核对](条文补录14201.lean#L11) · [34](黄山市优化营商环境条例.lean#L33) · [第 35 条 · 法律法规转致](条文补录1001.lean#L26) · [第 36 条 · 何时开始施行](条文补录001.lean#L112) |
| [黄山市传统名茶保护条例](原文/黄山市传统名茶保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 并列四项任务](条文补录1101.lean#L39) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 8 条 · 并列两项任务](条文补录1101.lean#L52) · [第 9 条 · 登记备案要求](条文补录2401.lean#L24) · [第 10 条 · 加强工作](条文补录1701.lean#L25) · [第 11 条 · 鼓励事项](条文补录1501.lean#L26) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 13 条 · 支持事项](条文补录1501.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L80) · [第 15 条 · 并列两项任务](条文补录1101.lean#L65) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [19](黄山市传统名茶保护条例.lean#L11) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 21 条 · 罚款区间](条文补录001.lean#L125) · [第 22 条 · 罚款区间](条文补录001.lean#L138) · [第 23 条 · 罚款区间](条文补录001.lean#L151) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 25 条 · 法律法规转致](条文补录1001.lean#L39) · [第 26 条 · 何时开始施行](条文补录001.lean#L164) |
| [黄山市养犬管理条例](原文/黄山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [3](黄山市养犬管理条例.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [5](黄山市养犬管理条例.lean#L31) · [第 6 条 · 主体权利行使](条文补录901.lean#L38) · [7](黄山市养犬管理条例.lean#L89) · [第 8 条 · 社会公开](条文补录1201.lean#L13) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 10 条 · 全部条件](条文补录001.lean#L177) · [第 11 条 · 工作日数余量](条文补录001.lean#L194) · [第 12 条 · 日数余量](条文补录001.lean#L207) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 14 条 · 日数余量](条文补录001.lean#L223) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 18 条 · 分项义务](条文补录301.lean#L30) · [第 19 条 · 立即办理](条文补录1201.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L41) · [第 21 条 · 立即办理](条文补录1201.lean#L39) · [22](黄山市养犬管理条例.lean#L152) · [第 23 条 · 义务](行为规范001.lean#L87) · [第 24 条 · 工作日数余量](条文补录001.lean#L238) · [第 25 条 · 期限余量](数值规则.lean#L51) · [26](黄山市养犬管理条例.lean#L106) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 批准或同意等前提](条文补录501.lean#L28) · [第 29 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 30 条 · 罚款区间](条文补录001.lean#L252) · [第 31 条 · 罚款上限](条文补录101.lean#L55) · [第 32 条 · 倍数罚款](条文补录101.lean#L66) · [第 33 条 · 罚款区间](条文补录001.lean#L266) · [34](黄山市养犬管理条例.lean#L48) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 36 条 · 法律法规转致](条文补录1001.lean#L52) · [第 37 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 38 条 · 何时开始施行](条文补录14202.lean#L28) |
| [黄山市农药安全管理条例](原文/黄山市农药安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb) | 29 | [1](黄山市农药安全管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L54) · [3](黄山市农药安全管理条例.lean#L23) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [6](黄山市农药安全管理条例.lean#L35) · [7](黄山市农药安全管理条例.lean#L49) · [8](黄山市农药安全管理条例.lean#L62) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [10](黄山市农药安全管理条例.lean#L76) · [第 11 条 · 义务](行为规范001.lean#L94) · [第 12 条 · 规定要求核对](条文补录1401.lean#L26) · [13](黄山市农药安全管理条例.lean#L88) · [第 14 条 · 并列两项任务](条文补录1101.lean#L78) · [第 15 条 · 义务](行为规范001.lean#L98) · [16](黄山市农药安全管理条例.lean#L100) · [17](黄山市农药安全管理条例.lean#L112) · [18](黄山市农药安全管理条例.lean#L125) · [第 19 条 · 及时办理](条文补录1201.lean#L52) · [第 20 条 · 制定文件](条文补录1601.lean#L77) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 22 条 · 罚款区间](数值规则.lean#L64) · [第 23 条 · 罚款区间](条文补录001.lean#L279) · [第 24 条 · 罚款区间](条文补录001.lean#L292) · [第 25 条 · 罚款区间](条文补录001.lean#L305) · [第 26 条 · 罚款区间](条文补录001.lean#L318) · [27](黄山市农药安全管理条例.lean#L138) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L65) · [29](黄山市农药安全管理条例.lean#L154) |
| [黄山市制止餐饮浪费行为条例](原文/黄山市制止餐饮浪费行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [3](黄山市制止餐饮浪费行为条例.lean#L11) · [第 4 条 · 并列四项任务](条文补录1101.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 加强工作](条文补录1701.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 义务](行为规范001.lean#L24) · [第 11 条 · 义务](行为规范001.lean#L28) · [第 12 条 · 两项禁止](条文补录601.lean#L66) · [第 13 条 · 义务](行为规范001.lean#L32) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 19 条 · 并列三项任务](条文补录1101.lean#L104) · [第 20 条 · 并列义务](条文补录401.lean#L54) · [第 21 条 · 及时办理](条文补录1201.lean#L65) · [第 22 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 23 条 · 责令事项核对](条文补录2601.lean#L12) · [第 24 条 · 倍数罚款](条文补录101.lean#L80) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 26 条 · 何时开始施行](条文补录14202.lean#L42) |
| [黄山市太平湖风景名胜区条例](原文/黄山市太平湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 6 条 · 征求职责核对](条文补录2801.lean#L26) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [8](黄山市太平湖风景名胜区条例.lean#L11) · [9](黄山市太平湖风景名胜区条例.lean#L31) · [第 10 条 · 及时办理](条文补录1201.lean#L78) · [11](黄山市太平湖风景名胜区条例.lean#L53) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 13 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L67) · [第 16 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 18 条 · 并列行为核对](条文补录2301.lean#L40) · [第 19 条 · 条件义务](条文补录401.lean#L80) · [第 20 条 · 规定要求核对](条文补录1401.lean#L39) · [第 21 条 · 罚款区间](数值规则.lean#L77) · [第 22 条 · 罚款区间](条文补录001.lean#L331) · [第 23 条 · 罚款区间](条文补录001.lean#L344) · [第 24 条 · 罚款区间](条文补录001.lean#L357) · [第 25 条 · 罚款区间](条文补录001.lean#L377) · [第 26 条 · 条件许可行为](条文补录901.lean#L51) · [第 27 条 · 罚款区间](条文补录001.lean#L390) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 30 条 · 何时开始施行](条文补录14202.lean#L56) |
| [黄山市实施《中华人民共和国非物质文化遗产法》办法](原文/黄山市实施《中华人民共和国非物质文化遗产法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d) | 29 | [1](黄山市实施《中华人民共和国非物质文化遗产法》办法.lean#L11) · [2](黄山市实施《中华人民共和国非物质文化遗产法》办法.lean#L23) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 7 条 · 逐年活动指定周核对](条文补录11301.lean#L26) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 层级履行核对](条文补录4701.lean#L43) · [第 11 条 · 期限余量](数值规则.lean#L90) · [第 12 条 · 制定文件](条文补录1601.lean#L103) · [第 13 条 · 决定审批主体](条文补录2201.lean#L38) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 16 条 · 制定文件](条文补录1601.lean#L129) · [第 17 条 · 会同办理](条文补录1201.lean#L91) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 19 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 20 条 · 加强工作](条文补录1701.lean#L64) · [第 21 条 · 义务](行为规范001.lean#L105) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 23 条 · 会同职责核对](条文补录2801.lean#L39) · [第 24 条 · 组织职责核对](条文补录2801.lean#L52) · [第 25 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 27 条 · 任一情形](条文补录001.lean#L403) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 29 条 · 何时开始施行](条文补录001.lean#L421) |
| [黄山市屯溪老街历史文化街区保护条例](原文/黄山市屯溪老街历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [6](黄山市屯溪老街历史文化街区保护条例.lean#L11) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L112) · [9](黄山市屯溪老街历史文化街区保护条例.lean#L26) · [第 10 条 · 层级履行核对](条文补录4701.lean#L58) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 12 条 · 分项禁止](条文补录301.lean#L86) · [第 13 条 · 普遍禁止](条文补录701.lean#L40) · [第 14 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [15](黄山市屯溪老街历史文化街区保护条例.lean#L67) · [第 16 条 · 并列两项任务](条文补录1101.lean#L117) · [第 17 条 · 制定编制主体](条文补录2201.lean#L51) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 19 条 · 阶段义务](条文补录501.lean#L41) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 21 条 · 层级履行核对](条文补录4701.lean#L73) · [第 22 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 23 条 · 周期办理](条文补录1201.lean#L104) · [第 24 条 · 罚款区间](条文补录001.lean#L434) · [第 25 条 · 罚款区间](条文补录001.lean#L447) · [第 26 条 · 法律法规转致](条文补录1001.lean#L117) · [第 27 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [28](施行日期.lean#L1) |
| [黄山市徽州古建筑保护条例](原文/黄山市徽州古建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 组织职责核对](条文补录2801.lean#L65) · [第 7 条 · 编制文件](条文补录1601.lean#L155) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 10 条 · 分项义务](条文补录301.lean#L106) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 12 条 · 立即办理](条文补录1201.lean#L117) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 条件许可行为](条文补录901.lean#L64) · [第 15 条 · 并列四项任务](条文补录1101.lean#L130) · [16](黄山市徽州古建筑保护条例.lean#L11) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 18 条 · 禁止行为](条文补录001.lean#L460) · [第 19 条 · 制定文件](条文补录1601.lean#L168) · [20](黄山市徽州古建筑保护条例.lean#L26) · [第 21 条 · 可选办理方式](条文补录3101.lean#L40) · [第 22 条 · 罚款区间](数值规则.lean#L104) · [第 23 条 · 限期指令核对](条文补录2601.lean#L26) · [第 24 条 · 罚款区间](条文补录001.lean#L481) · [第 25 条 · 罚款区间](条文补录001.lean#L494) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 27 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 28 条 · 何时开始施行](条文补录14401.lean#L14) |
| [黄山市徽州文书档案保护条例](原文/黄山市徽州文书档案保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L53) · [7](黄山市徽州文书档案保护条例.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 9 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 13 条 · 公示公开要求](条文补录2401.lean#L37) · [第 14 条 · 加强工作](条文补录1701.lean#L90) · [第 15 条 · 并列两项任务](条文补录1101.lean#L143) · [第 16 条 · 并列两项任务](条文补录1101.lean#L156) · [第 17 条 · 逐年活动所在周核对](条文补录11301.lean#L41) · [第 18 条 · 加强工作](条文补录1701.lean#L103) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 20 条 · 直接禁止行为](条文补录14802.lean#L13) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 可选办理方式](条文补录3101.lean#L54) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 24 条 · 并列三项任务](条文补录1101.lean#L169) · [第 25 条 · 并列三项任务](条文补录1101.lean#L182) · [第 26 条 · 罚款区间](数值规则.lean#L117) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 29 条 · 规定要求核对](条文补录1401.lean#L65) · [第 30 条 · 何时开始施行](条文补录14401.lean#L28) |
| [黄山市文明行为促进条例](原文/黄山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L141) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 11 条 · 首项核对政策支持](条文补录17501.lean#L12) · [第 12 条 · 禁止行为](条文补录001.lean#L507) · [13](黄山市文明行为促进条例.lean#L11) · [第 14 条 · 禁止行为](条文补录001.lean#L523) · [第 15 条 · 分项禁止](条文补录301.lean#L157) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 19 条 · 阶段义务](条文补录501.lean#L54) · [第 20 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 21 条 · 层级履行核对](条文补录4701.lean#L88) · [第 22 条 · 义务](行为规范001.lean#L119) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 24 条 · 职责分工事项](条文补录801.lean#L116) · [25](黄山市文明行为促进条例.lean#L35) · [第 26 条 · 同句分段核对权利与可选行为](条文补录14801.lean#L12) · [第 27 条 · 办理程度核对](条文补录2501.lean#L52) · [第 28 条 · 法律法规转致](条文补录1001.lean#L156) · [第 29 条 · 罚款区间](条文补录001.lean#L542) · [第 30 条 · 罚款区间](数值规则.lean#L130) · [第 31 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 33 条 · 何时开始施行](条文补录14202.lean#L70) |
| [黄山市松材线虫病防治条例](原文/黄山市松材线虫病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91) | 24 | [1](黄山市松材线虫病防治条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L178) · [3](黄山市松材线虫病防治条例.lean#L23) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [5](黄山市松材线虫病防治条例.lean#L38) · [6](黄山市松材线虫病防治条例.lean#L52) · [7](黄山市松材线虫病防治条例.lean#L70) · [第 8 条 · 义务](行为规范001.lean#L126) · [第 9 条 · 村居委员会职责](条文补录701.lean#L79) · [10](黄山市松材线虫病防治条例.lean#L90) · [第 11 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L130) · [13](黄山市松材线虫病防治条例.lean#L102) · [14](黄山市松材线虫病防治条例.lean#L114) · [15](黄山市松材线虫病防治条例.lean#L129) · [第 16 条 · 义务](行为规范001.lean#L134) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 18 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 20 条 · 罚款区间](数值规则.lean#L143) · [第 21 条 · 罚款区间](条文补录001.lean#L555) · [第 22 条 · 罚款区间](条文补录001.lean#L568) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 24 条 · 何时开始施行](条文补录14202.lean#L84) |
| [黄山市民宿促进和管理条例](原文/黄山市民宿促进和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L194) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 9 条 · 并列两项任务](条文补录1101.lean#L195) · [第 10 条 · 鼓励事项](条文补录1501.lean#L68) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 12 条 · 主体许可行为](条文补录901.lean#L77) · [第 13 条 · 并列四项任务](条文补录1101.lean#L208) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 15 条 · 主体许可行为](条文补录901.lean#L90) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 17 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 18 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 19 条 · 规定要求核对](条文补录1401.lean#L78) · [第 20 条 · 标准规范核对](条文补录1401.lean#L91) · [第 21 条 · 数量下限](条文补录101.lean#L94) · [第 22 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 23 条 · 义务](行为规范001.lean#L141) · [第 24 条 · 义务](行为规范001.lean#L145) · [第 25 条 · 义务](行为规范001.lean#L149) · [第 26 条 · 分句条件义务](条文补录601.lean#L105) · [第 27 条 · 义务](行为规范001.lean#L153) · [第 28 条 · 义务](行为规范001.lean#L157) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 31 条 · 任一情形](条文补录001.lean#L581) · [第 32 条 · 何时开始施行](条文补录001.lean#L599) |
| [齐云山风景名胜区保护管理条例](原文/齐云山风景名胜区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 职责分工事项](条文补录801.lean#L146) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 7 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 8 条 · 报请批准或通过与结果记录](条文补录15001.lean#L13) · [第 9 条 · 规定要求核对](条文补录1401.lean#L117) · [第 10 条 · 组织职责核对](条文补录2801.lean#L78) · [第 11 条 · 符合要求核对](条文补录3801.lean#L40) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 14 条 · 规定要求核对](条文补录1401.lean#L130) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 禁止行为](条文补录001.lean#L612) · [第 19 条 · 禁止行为](条文补录001.lean#L634) · [第 20 条 · 罚款区间](条文补录001.lean#L651) · [第 21 条 · 罚款区间](条文补录001.lean#L664) · [第 22 条 · 罚款区间](条文补录001.lean#L678) · [第 23 条 · 罚款区间](数值规则.lean#L156) · [第 24 条 · 罚款区间](条文补录001.lean#L691) · [第 25 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 27 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 28 条 · 何时开始施行](条文补录14401.lean#L42) |
| [黄山市住宅小区物业管理条例](原文/黄山市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe9a7667529) | 待核 | [原文第 31 行](原文/黄山市住宅小区物业管理条例.md?plain=1#L31) · [节选 · 适用范围](条文节选.lean#L8) |
