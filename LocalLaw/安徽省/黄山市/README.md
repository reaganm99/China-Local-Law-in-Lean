# 黄山市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 16 件合计 **493 条**，1 件条数待核。已开始 16 件，含 427 条规则和 15 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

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

### [黄山市屯溪老街历史文化街区保护条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68)

索引公布日 2025-05-28。

> 第二十八条　本条例自2025年9月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [歙县徽州古城保护条例](原文/歙县徽州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L39) · [第 6 条 · 义务](行为规范001.lean#L43) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L47) · [第 10 条 · 普遍禁止](条文补录701.lean#L14) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 13 条 · 规定要求核对](条文补录1401.lean#L13) · [第 14 条 · 编制文件](条文补录1601.lean#L12) · [第 15 条 · 编制文件](条文补录1601.lean#L25) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 18 条 · 条件许可行为](条文补录901.lean#L12) · [19](歙县徽州古城保护条例.lean#L11) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 23 条 · 鼓励事项](条文补录1501.lean#L12) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [26](歙县徽州古城保护条例.lean#L27) · [第 27 条 · 禁止行为](条文补录001.lean#L14) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 29 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 32 条 · 义务](行为规范001.lean#L51) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 35 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 37 条 · 罚款区间](条文补录001.lean#L31) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 罚款区间](条文补录001.lean#L44) · [第 40 条 · 罚款区间](条文补录001.lean#L57) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 42 条 · 施行日](条文补录001.lean#L70) |
| [黄山市优化营商环境条例](原文/黄山市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 适用语境与履行义务](条文补录14204.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 并列公开核对](条文补录2301.lean#L26) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 11 条 · 义务与禁止](条文补录601.lean#L14) · [第 12 条 · 工作日数余量](条文补录001.lean#L97) · [第 13 条 · 期限余量](数值规则.lean#L37) · [第 14 条 · 义务](行为规范001.lean#L65) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 16 条 · 义务](行为规范001.lean#L69) · [第 17 条 · 并列四项任务](条文补录1101.lean#L13) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 22 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L73) · [第 25 条 · 分句条件义务](条文补录601.lean#L40) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [27](黄山市优化营商环境条例.lean#L11) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 31 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 32 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 33 条 · 追责前提及认定核对](条文补录14201.lean#L11) · [34](黄山市优化营商环境条例.lean#L33) · [第 35 条 · 法律法规转致](条文补录1001.lean#L26) · [第 36 条 · 施行日](条文补录001.lean#L112) |
| [黄山市传统名茶保护条例](原文/黄山市传统名茶保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 并列四项任务](条文补录1101.lean#L39) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 8 条 · 并列两项任务](条文补录1101.lean#L52) · [第 9 条 · 登记备案要求](条文补录2401.lean#L24) · [第 10 条 · 加强工作](条文补录1701.lean#L25) · [第 11 条 · 鼓励事项](条文补录1501.lean#L26) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 13 条 · 支持事项](条文补录1501.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L80) · [第 15 条 · 并列两项任务](条文补录1101.lean#L65) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [19](黄山市传统名茶保护条例.lean#L11) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 21 条 · 罚款区间](条文补录001.lean#L125) · [第 22 条 · 罚款区间](条文补录001.lean#L138) · [第 23 条 · 罚款区间](条文补录001.lean#L151) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 25 条 · 法律法规转致](条文补录1001.lean#L39) · [第 26 条 · 施行日](条文补录001.lean#L164) |
| [黄山市养犬管理条例](原文/黄山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [3](黄山市养犬管理条例.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [5](黄山市养犬管理条例.lean#L31) · [第 6 条 · 主体权利行使](条文补录901.lean#L38) · [第 8 条 · 社会公开](条文补录1201.lean#L13) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 10 条 · 全部条件](条文补录001.lean#L177) · [第 11 条 · 工作日数余量](条文补录001.lean#L194) · [第 12 条 · 日数余量](条文补录001.lean#L207) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 14 条 · 日数余量](条文补录001.lean#L223) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 18 条 · 分项义务](条文补录301.lean#L30) · [第 19 条 · 立即办理](条文补录1201.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L41) · [第 21 条 · 立即办理](条文补录1201.lean#L39) · [第 23 条 · 义务](行为规范001.lean#L87) · [第 24 条 · 工作日数余量](条文补录001.lean#L238) · [第 25 条 · 期限余量](数值规则.lean#L51) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 批准或同意等前提](条文补录501.lean#L28) · [第 30 条 · 罚款区间](条文补录001.lean#L252) · [第 31 条 · 罚款上限](条文补录101.lean#L55) · [第 32 条 · 倍数罚款](条文补录101.lean#L66) · [第 33 条 · 罚款区间](条文补录001.lean#L266) · [34](黄山市养犬管理条例.lean#L48) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 36 条 · 法律法规转致](条文补录1001.lean#L52) · [第 37 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 38 条 · 施行日](条文补录14202.lean#L28) |
| [黄山市太平湖风景名胜区条例](原文/黄山市太平湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 6 条 · 征求职责核对](条文补录2801.lean#L26) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [8](黄山市太平湖风景名胜区条例.lean#L11) · [9](黄山市太平湖风景名胜区条例.lean#L31) · [第 10 条 · 及时办理](条文补录1201.lean#L78) · [11](黄山市太平湖风景名胜区条例.lean#L53) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L67) · [第 16 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 18 条 · 并列行为核对](条文补录2301.lean#L40) · [第 19 条 · 条件义务](条文补录401.lean#L80) · [第 20 条 · 规定要求核对](条文补录1401.lean#L39) · [第 21 条 · 罚款区间](数值规则.lean#L77) · [第 22 条 · 罚款区间](条文补录001.lean#L331) · [第 23 条 · 罚款区间](条文补录001.lean#L344) · [第 24 条 · 罚款区间](条文补录001.lean#L357) · [第 25 条 · 罚款区间](条文补录001.lean#L377) · [第 26 条 · 条件许可行为](条文补录901.lean#L51) · [第 27 条 · 罚款区间](条文补录001.lean#L390) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 30 条 · 施行日](条文补录14202.lean#L56) |
| [黄山市文明行为促进条例](原文/黄山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L141) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 12 条 · 禁止行为](条文补录001.lean#L507) · [13](黄山市文明行为促进条例.lean#L11) · [第 14 条 · 禁止行为](条文补录001.lean#L523) · [第 15 条 · 分项禁止](条文补录301.lean#L157) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 19 条 · 阶段义务](条文补录501.lean#L54) · [第 21 条 · 层级履行核对](条文补录4701.lean#L88) · [第 22 条 · 义务](行为规范001.lean#L119) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 24 条 · 职责分工事项](条文补录801.lean#L116) · [25](黄山市文明行为促进条例.lean#L35) · [第 26 条 · 同句分段核对权利与可选行为](条文补录14801.lean#L12) · [第 27 条 · 办理程度核对](条文补录2501.lean#L52) · [第 28 条 · 法律法规转致](条文补录1001.lean#L156) · [第 29 条 · 罚款区间](条文补录001.lean#L542) · [第 30 条 · 罚款区间](数值规则.lean#L130) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 33 条 · 施行日](条文补录14202.lean#L70) |
| [黄山市人民代表大会及其常务委员会立法程序规定](原文/黄山市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18) | 34 | [第 3 条 · 主体许可行为](条文补录901.lean#L25) · [第 4 条 · 义务](行为规范001.lean#L58) · [第 5 条 · 报告报送要求](条文补录2401.lean#L11) · [第 6 条 · 组织实施主体](条文补录2201.lean#L12) · [第 7 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 9 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L15) · [第 11 条 · 明确事项核对](条文补录3001.lean#L12) · [第 12 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 14 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 15 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 17 条 · 过半数](条文补录101.lean#L13) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 过半数](条文补录101.lean#L26) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 23 条 · 阶段义务](条文补录501.lean#L15) · [第 24 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 25 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 26 条 · 期限余量](数值规则.lean#L24) · [第 27 条 · 日数余量](条文补录001.lean#L83) · [第 28 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 29 条 · 决定审批主体](条文补录2201.lean#L25) · [第 30 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 31 条 · 过半数](条文补录101.lean#L42) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 33 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 34 条 · 施行日](条文补录14202.lean#L14) |
| [黄山市农药安全管理条例](原文/黄山市农药安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L94) · [第 12 条 · 规定要求核对](条文补录1401.lean#L26) · [第 14 条 · 并列两项任务](条文补录1101.lean#L78) · [第 15 条 · 义务](行为规范001.lean#L98) · [第 19 条 · 及时办理](条文补录1201.lean#L52) · [第 20 条 · 制定文件](条文补录1601.lean#L77) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 22 条 · 罚款区间](数值规则.lean#L64) · [第 23 条 · 罚款区间](条文补录001.lean#L279) · [第 24 条 · 罚款区间](条文补录001.lean#L292) · [第 25 条 · 罚款区间](条文补录001.lean#L305) · [第 26 条 · 罚款区间](条文补录001.lean#L318) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L65) |
| [黄山市制止餐饮浪费行为条例](原文/黄山市制止餐饮浪费行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 4 条 · 并列四项任务](条文补录1101.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 加强工作](条文补录1701.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 义务](行为规范001.lean#L24) · [第 11 条 · 义务](行为规范001.lean#L28) · [第 12 条 · 两项禁止](条文补录601.lean#L66) · [第 13 条 · 义务](行为规范001.lean#L32) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 19 条 · 并列三项任务](条文补录1101.lean#L104) · [第 20 条 · 并列义务](条文补录401.lean#L54) · [第 21 条 · 及时办理](条文补录1201.lean#L65) · [第 22 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 23 条 · 责令事项核对](条文补录2601.lean#L12) · [第 24 条 · 倍数罚款](条文补录101.lean#L80) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 26 条 · 施行日](条文补录14202.lean#L42) |
| [黄山市实施《中华人民共和国非物质文化遗产法》办法](原文/黄山市实施《中华人民共和国非物质文化遗产法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d) | 29 | [第 3 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 7 条 · 逐年活动指定周核对](条文补录11301.lean#L26) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 层级履行核对](条文补录4701.lean#L43) · [第 11 条 · 期限余量](数值规则.lean#L90) · [第 12 条 · 制定文件](条文补录1601.lean#L103) · [第 13 条 · 决定审批主体](条文补录2201.lean#L38) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 16 条 · 制定文件](条文补录1601.lean#L129) · [第 17 条 · 会同办理](条文补录1201.lean#L91) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 19 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 20 条 · 加强工作](条文补录1701.lean#L64) · [第 21 条 · 义务](行为规范001.lean#L105) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 23 条 · 会同职责核对](条文补录2801.lean#L39) · [第 24 条 · 组织职责核对](条文补录2801.lean#L52) · [第 25 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 27 条 · 任一情形](条文补录001.lean#L403) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 29 条 · 施行日](条文补录001.lean#L421) |
| [黄山市屯溪老街历史文化街区保护条例](原文/黄山市屯溪老街历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L112) · [第 10 条 · 层级履行核对](条文补录4701.lean#L58) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 12 条 · 分项禁止](条文补录301.lean#L86) · [第 13 条 · 普遍禁止](条文补录701.lean#L40) · [第 16 条 · 并列两项任务](条文补录1101.lean#L117) · [第 17 条 · 制定编制主体](条文补录2201.lean#L51) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 19 条 · 阶段义务](条文补录501.lean#L41) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 21 条 · 层级履行核对](条文补录4701.lean#L73) · [第 22 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 23 条 · 周期办理](条文补录1201.lean#L104) · [第 24 条 · 罚款区间](条文补录001.lean#L434) · [第 25 条 · 罚款区间](条文补录001.lean#L447) · [第 26 条 · 法律法规转致](条文补录1001.lean#L117) · [第 27 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [28](施行日期.lean#L1) |
| [黄山市徽州古建筑保护条例](原文/黄山市徽州古建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 组织职责核对](条文补录2801.lean#L65) · [第 7 条 · 编制文件](条文补录1601.lean#L155) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 10 条 · 分项义务](条文补录301.lean#L106) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 12 条 · 立即办理](条文补录1201.lean#L117) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 条件许可行为](条文补录901.lean#L64) · [第 15 条 · 并列四项任务](条文补录1101.lean#L130) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 18 条 · 禁止行为](条文补录001.lean#L460) · [第 19 条 · 制定文件](条文补录1601.lean#L168) · [第 21 条 · 可选办理方式](条文补录3101.lean#L40) · [第 22 条 · 罚款区间](数值规则.lean#L104) · [第 23 条 · 限期指令核对](条文补录2601.lean#L26) · [第 24 条 · 罚款区间](条文补录001.lean#L481) · [第 25 条 · 罚款区间](条文补录001.lean#L494) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 27 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 28 条 · 施行日](条文补录14401.lean#L14) |
| [黄山市徽州文书档案保护条例](原文/黄山市徽州文书档案保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 9 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 13 条 · 公示公开要求](条文补录2401.lean#L37) · [第 14 条 · 加强工作](条文补录1701.lean#L90) · [第 15 条 · 并列两项任务](条文补录1101.lean#L143) · [第 16 条 · 并列两项任务](条文补录1101.lean#L156) · [第 17 条 · 逐年活动所在周核对](条文补录11301.lean#L41) · [第 18 条 · 加强工作](条文补录1701.lean#L103) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 20 条 · 直接禁止行为](条文补录14802.lean#L13) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 可选办理方式](条文补录3101.lean#L54) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 24 条 · 并列三项任务](条文补录1101.lean#L169) · [第 25 条 · 并列三项任务](条文补录1101.lean#L182) · [第 26 条 · 罚款区间](数值规则.lean#L117) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 29 条 · 规定要求核对](条文补录1401.lean#L65) · [第 30 条 · 施行日](条文补录14401.lean#L28) |
| [黄山市松材线虫病防治条例](原文/黄山市松材线虫病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91) | 24 | [第 2 条 · 地域和事项](条文补录301.lean#L178) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 8 条 · 义务](行为规范001.lean#L126) · [第 9 条 · 村居委员会职责](条文补录701.lean#L79) · [第 11 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L130) · [第 16 条 · 义务](行为规范001.lean#L134) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 18 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 20 条 · 罚款区间](数值规则.lean#L143) · [第 21 条 · 罚款区间](条文补录001.lean#L555) · [第 22 条 · 罚款区间](条文补录001.lean#L568) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 24 条 · 施行日](条文补录14202.lean#L84) |
| [黄山市民宿促进和管理条例](原文/黄山市民宿促进和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L194) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 9 条 · 并列两项任务](条文补录1101.lean#L195) · [第 10 条 · 鼓励事项](条文补录1501.lean#L68) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 12 条 · 主体许可行为](条文补录901.lean#L77) · [第 13 条 · 并列四项任务](条文补录1101.lean#L208) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 15 条 · 主体许可行为](条文补录901.lean#L90) · [第 17 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 18 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 19 条 · 规定要求核对](条文补录1401.lean#L78) · [第 20 条 · 标准规范核对](条文补录1401.lean#L91) · [第 21 条 · 数量下限](条文补录101.lean#L94) · [第 22 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 23 条 · 义务](行为规范001.lean#L141) · [第 24 条 · 义务](行为规范001.lean#L145) · [第 25 条 · 义务](行为规范001.lean#L149) · [第 26 条 · 分句条件义务](条文补录601.lean#L105) · [第 27 条 · 义务](行为规范001.lean#L153) · [第 28 条 · 义务](行为规范001.lean#L157) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 31 条 · 任一情形](条文补录001.lean#L581) · [第 32 条 · 施行日](条文补录001.lean#L599) |
| [齐云山风景名胜区保护管理条例](原文/齐云山风景名胜区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 职责分工事项](条文补录801.lean#L146) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 8 条 · 报请批准或通过与结果记录](条文补录15001.lean#L13) · [第 9 条 · 规定要求核对](条文补录1401.lean#L117) · [第 10 条 · 组织职责核对](条文补录2801.lean#L78) · [第 11 条 · 符合要求核对](条文补录3801.lean#L40) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 14 条 · 规定要求核对](条文补录1401.lean#L130) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 禁止行为](条文补录001.lean#L612) · [第 19 条 · 禁止行为](条文补录001.lean#L634) · [第 20 条 · 罚款区间](条文补录001.lean#L651) · [第 21 条 · 罚款区间](条文补录001.lean#L664) · [第 22 条 · 罚款区间](条文补录001.lean#L678) · [第 23 条 · 罚款区间](数值规则.lean#L156) · [第 24 条 · 罚款区间](条文补录001.lean#L691) · [第 25 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 27 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 28 条 · 施行日](条文补录14401.lean#L42) |
| [黄山市住宅小区物业管理条例](原文/黄山市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe9a7667529) | 待核 | — |
