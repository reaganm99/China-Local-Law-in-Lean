# 六安市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **447 条**，0 件条数待核。已开始 14 件，含 399 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [六安市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598)

索引公布日 2024-12-03，施行日 2024-12-03。

> 第二十八条　建立营商环境投诉维权机制，任何单位和个人可以通过“12345”市长热线、创优营商环境为企服务平台、涉企服务窗口等，对营商环境方面的问题进行投诉举报。
> 接到投诉举报后，实行按责交办、限时办结、闭环管理，保障市场主体合理、合法诉求得到及时响应和处置。

[第 28 条 · 收到营商环境投诉举报后的办理 · 查看 Lean 形式化](六安市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收到营商环境投诉举报后的办理。接到营商环境投诉举报后按责交办、限时办结并闭环管理 -/
inductive ComplaintStep where
  | assignByResponsibility | resolveWithinTimeLimit | manageThroughClosure
  deriving DecidableEq

def businessComplaintSteps (received concernsBusinessEnvironment : Bool) : List ComplaintStep :=
  if received && concernsBusinessEnvironment then
    [.assignByResponsibility, .resolveWithinTimeLimit, .manageThroughClosure]
  else []

theorem receivedBusinessComplaintTriggersHandling (received businessIssue : Bool)
    (receivedProof : received = true) (businessProof : businessIssue = true) :
    businessComplaintSteps received businessIssue =
      [.assignByResponsibility, .resolveWithinTimeLimit, .manageThroughClosure] := by
  simp [businessComplaintSteps, receivedProof, businessProof]

example : businessComplaintSteps true true =
    [.assignByResponsibility, .resolveWithinTimeLimit, .manageThroughClosure] := rfl
example : businessComplaintSteps true false = [] := rfl
```

</details>

> 第三十条　有关单位和个人在优化营商环境工作中推进改革、探索试验，但未能实现预期目标或者出现偏差失误，其工作未违反法律、法规中的禁止性规定，符合国家和省、市确定的改革方向，决策程序符合规定，未谋取私利的，可以免除或者减轻责任。

[第 30 条 · 改革试验的免除或减轻责任资格 · 查看 Lean 形式化](六安市优化营商环境条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改革试验的免除或减轻责任资格。改革试验未达预期或出现失误，且符合守法、方向、程序与无私利四项条件时，可以免责或减责 -/
def mayExemptOrReduce (businessReform missedGoal deviation noProhibition
    alignsWithReform properProcedure privateGain : Bool) : Bool :=
  businessReform && (missedGoal || deviation) && noProhibition &&
    alignsWithReform && properProcedure && !privateGain

theorem privateGainBarsReformRelief (reform missed deviation lawful aligned procedure gain : Bool)
    (soughtPrivateGain : gain = true) :
    mayExemptOrReduce reform missed deviation lawful aligned procedure gain = false := by
  simp [mayExemptOrReduce, soughtPrivateGain]

example : mayExemptOrReduce true false true true true true false = true := rfl
example : mayExemptOrReduce true true false true true false false = false := rfl
```

</details>

### [六安市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899)

国家库镜像公布日 2021-12-02，施行日 2022-03-01。

> 第十四条　禁止携带禁养犬进入重点管理区。
> 携带未在本市登记的犬只进入重点管理区的，应当持动物诊疗机构出具的免疫证明，遵守重点管理区的养犬管理规定；犬只连续逗留三个月以上的，应当按照本条例规定办理养犬登记。

[第 14 条 · 第二款 · 查看 Lean 形式化](六安市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 逗留时长以连续届满的月数输入，仅判断第二款的登记义务。
def registrationRequired (locallyRegistered inKeyArea : Bool) (completedMonths : Nat) : Prop :=
  locallyRegistered = false ∧ inKeyArea = true ∧ 3 ≤ completedMonths

theorem registrationThreshold {completedMonths : Nat} :
    registrationRequired false true completedMonths ↔ 3 ≤ completedMonths := by
  simp [registrationRequired]

example : registrationRequired false true 3 := by unfold registrationRequired; decide
example : ¬ registrationRequired false true 2 := by unfold registrationRequired; decide
example : ¬ registrationRequired true true 3 := by unfold registrationRequired; decide
example : ¬ registrationRequired false false 3 := by unfold registrationRequired; decide
```

</details>

### [六安市城市管理行政执法条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b)

索引公布日 2020-11-30，施行日 2021-01-01。

> 第二十八条　乡镇人民政府、街道办事处、居（村）民委员会应当在调查取证、文书送达、行政强制等方面，配合城市管理行政执法部门开展执法工作。

[第 28 条 · 明示主体与配合事项 · 查看 Lean 形式化](六安市城市管理行政执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明示主体与配合事项。属地三类组织在明示事项上配合城管行政执法部门 -/
inductive LocalBody where
  | township | subdistrict | neighborhoodOrVillage | other
inductive EnforcementMatter where
  | evidence | service | administrativeCompulsion | other

def listedCooperationRequired (body : LocalBody) (matter : EnforcementMatter)
    (forCityEnforcement : Bool) : Bool :=
  forCityEnforcement &&
    (match body with
    | .township | .subdistrict | .neighborhoodOrVillage => true
    | .other => false) &&
    (match matter with
    | .evidence | .service | .administrativeCompulsion => true
    | .other => false)

theorem localCooperationRequired (body : LocalBody) (matter : EnforcementMatter)
    (listed : body = .township ∨ body = .subdistrict ∨ body = .neighborhoodOrVillage)
    (covered : matter = .evidence ∨ matter = .service ∨ matter = .administrativeCompulsion) :
    listedCooperationRequired body matter true = true := by
  rcases listed with rfl | rfl | rfl <;> rcases covered with rfl | rfl | rfl <;> rfl

example : listedCooperationRequired .township .service true = true := rfl
example : listedCooperationRequired .other .evidence true = false := rfl
```

</details>

> 第二十九条　城市管理行政执法部门作出的行政处罚决定书依法通过有关信息平台公开，并可以根据国家有关规定将当事人违法信息录入信用信息系统，进行失信惩戒。

[第 29 条 · 行政处罚决定的公开与录入 · 查看 Lean 形式化](六安市城市管理行政执法条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚决定的公开与录入。城管行政处罚决定书依法经平台公开，信用录入另依国家规定 -/
def publicationAndCreditEntry (cityPenaltyDecision lawfulPublication nationalRulesPermit :
    Bool) : Bool × Bool :=
  (cityPenaltyDecision && lawfulPublication, cityPenaltyDecision && nationalRulesPermit)

theorem publicationIndependentOfCreditEntry (cityPenaltyDecision lawfulPublication : Bool)
    (issued : cityPenaltyDecision = true) (lawful : lawfulPublication = true) :
    publicationAndCreditEntry cityPenaltyDecision lawfulPublication false = (true, false) := by
  subst cityPenaltyDecision
  subst lawfulPublication
  rfl

example : publicationAndCreditEntry true true true = (true, true) := rfl
example : publicationAndCreditEntry false true true = (false, false) := rfl
```

</details>

### [六安市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad)

索引公布日 2020-10-26，施行日 2020-11-01。

> 第二十五条　禁止在医疗服务场所、教育教学活动场所、公共交通工具、公共电梯间和其他禁止吸烟的场所吸烟。
> 禁止吸烟场所的经营管理单位，应当设置醒目的禁止吸烟标志，对吸烟行为予以劝阻。

[第 25 条 · 禁烟场所经营管理单位的标志设置和劝阻义务 · 查看 Lean 形式化](六安市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁烟场所经营管理单位的标志设置和劝阻义务。场所属于法定禁烟场所且主体为经营管理单位时，应设置醒目的禁烟标志，并在发生吸烟行为时予以劝阻。 -/
def smokingManagementCompliant
    (prohibitedSite isOperator smokingIncident visibleSign deterred : Bool) : Prop :=
  (prohibitedSite = true ∧ isOperator = true) →
    visibleSign = true ∧ (smokingIncident = true → deterred = true)

theorem smokingIncident_requires_sign_and_deterrence
    {prohibitedSite isOperator smokingIncident visibleSign deterred : Bool}
    (h : smokingManagementCompliant prohibitedSite isOperator smokingIncident visibleSign deterred)
    (hs : prohibitedSite = true) (ho : isOperator = true) (hi : smokingIncident = true) :
    visibleSign = true ∧ deterred = true :=
  ⟨(h ⟨hs, ho⟩).1, (h ⟨hs, ho⟩).2 hi⟩

example : smokingManagementCompliant true true false true false := by
  unfold smokingManagementCompliant
  decide

example : ¬ smokingManagementCompliant true true true true false := by
  unfold smokingManagementCompliant
  decide
```

</details>

### [六安市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b)

索引公布日 2026-08-03，施行日 2026-08-03。

> 第二十四条　建设、设计、施工、工程监理等单位违反本条例第十四条至第十八条规定，依据《中华人民共和国建筑法》《建设工程质量管理条例》等相关法律法规予以处罚。

[第 24 条 · 第十四至十八条相关单位违法的处罚依据 · 查看 Lean 形式化](六安市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四至十八条相关单位违法的处罚依据。建设、设计、施工、监理等相关单位违反指定区间条款时适用相关法律法规处罚 -/
def referToConstructionPenaltyLaw (coveredUnit violation : Bool) (article : Nat) : Bool :=
  coveredUnit && violation && (decide (14 ≤ article) && decide (article ≤ 18))

theorem outsideArticleRangeDoesNotTriggerReferral (article : Nat) (coveredUnit violation : Bool)
    (outside : article < 14 ∨ 18 < article) :
    referToConstructionPenaltyLaw coveredUnit violation article = false := by
  rcases outside with below | above
  · simp [referToConstructionPenaltyLaw, Nat.not_le_of_gt below]
  · simp [referToConstructionPenaltyLaw, Nat.not_le_of_gt above]

example : referToConstructionPenaltyLaw true true 18 = true := rfl
example : referToConstructionPenaltyLaw true true 19 = false := rfl
```

</details>

> 第二十五条　违反本条例第二十三条第一款第一项、第三项规定，由城市管理部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不采取补救措施或者造成严重后果的，按照下列规定处罚，并依法赔偿损失。
> （一）危害市政道路和园林绿地中的海绵城市设施的，依据《城市道路管理条例》《六安市城市绿化条例》予以处罚；
> （二）危害市政排水设施中的海绵城市设施的，依据《城镇排水与污水处理条例》予以处罚。

[第 25 条 · 违反第二十三条第一款第一项或第三项时的补救和处罚条件 · 查看 Lean 形式化](六安市海绵城市建设管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第二十三条第一款第一项或第三项时的补救和处罚条件。适用项下责令停止并限期补救；逾期未采取补救措施或造成严重后果时进入分项处罚并依法赔偿 -/
def spongeFacilityResponse (breachItemOne breachItemThree overdueWithoutRemedy
    seriousConsequences : Bool) : Bool × Bool :=
  let covered := breachItemOne || breachItemThree
  (covered, covered && (overdueWithoutRemedy || seriousConsequences))

theorem seriousConsequencesTriggerPenaltyAndCompensation
    (breachItemOne breachItemThree overdue serious : Bool)
    (covered : breachItemOne = true ∨ breachItemThree = true)
    (seriousProof : serious = true) :
    spongeFacilityResponse breachItemOne breachItemThree overdue serious = (true, true) := by
  rcases covered with first | third
  · simp [spongeFacilityResponse, first, seriousProof]
  · simp [spongeFacilityResponse, third, seriousProof]

example : spongeFacilityResponse false true false true = (true, true) := rfl
example : spongeFacilityResponse true false false false = (true, false) := rfl
```

</details>

### [六安市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8)

索引公布日 2022-12-02，施行日 2022-12-02。

> 第三十六条　物业服务企业利用业主共用部位、共用设施设备从事广告等经营性活动以及利用业主共有的道路或者其他场地停放车辆的，公共经营收益、车辆停放费应当单独列账，前述收益扣除合理成本后，属于业主共有。
> 建立物业管理区域公共经营收益财务账目审计和公示制度。

[第 36 条 · 物业企业利用业主共有资源所得的分别记账及收益归属 · 查看 Lean 形式化](六安市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业企业利用业主共有资源所得的分别记账及收益归属。利用共用部位或设施设备经营，或利用共有道路及场地供车辆停放，适用分别记账及扣除合理成本后归业主共有的规则。 -/
def commonRevenueCompliant
    (isPropertyCompany commonSpaceBusiness commonSpaceParking separateAccount netOwnedInCommon : Bool) : Prop :=
  (isPropertyCompany = true ∧ (commonSpaceBusiness = true ∨ commonSpaceParking = true)) →
    separateAccount = true ∧ netOwnedInCommon = true

theorem sharedParking_requires_accounts_and_common_ownership
    {isPropertyCompany business parking separateAccount netOwnedInCommon : Bool}
    (h : commonRevenueCompliant isPropertyCompany business parking separateAccount netOwnedInCommon)
    (hc : isPropertyCompany = true) (hp : parking = true) :
    separateAccount = true ∧ netOwnedInCommon = true :=
  h ⟨hc, Or.inr hp⟩

example : commonRevenueCompliant true true false true true := by
  unfold commonRevenueCompliant
  decide

example : ¬ commonRevenueCompliant true false true true false := by
  unfold commonRevenueCompliant
  decide
```

</details>

> 第四十四条　物业保修期内，在保修范围内的物业共用部位、共用设施设备需要维修养护的，由物业服务企业告知建设单位；在保修范围内的业主自用部位和自用设备需要维修养护的，由业主告知建设单位，物业服务企业应当予以协助。物业服务合同另有约定的，依据合同约定。

[第 44 条 · 无物业服务合同特别约定时的保修通知与协助 · 查看 Lean 形式化](六安市物业管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无物业服务合同特别约定时的保修通知与协助。在保修期内、保修范围内且需要维修养护时，共用部分由物业服务企业告知建设单位，自用部分由业主告知且物业服务企业协助。合同另有约定时依约定。 -/
def defaultWarrantyCompliant
    (inPeriod inCoverage needsRepair contractOverrides commonPart
      companyNotified ownerNotified companyAssisted : Bool) : Prop :=
  (inPeriod = true ∧ inCoverage = true ∧ needsRepair = true ∧ contractOverrides = false) →
    (if commonPart then companyNotified = true
     else ownerNotified = true ∧ companyAssisted = true)

theorem privateRepair_requires_owner_notice_and_company_assistance
    {inPeriod inCoverage needsRepair contractOverrides companyNotified ownerNotified companyAssisted : Bool}
    (h : defaultWarrantyCompliant inPeriod inCoverage needsRepair contractOverrides false
      companyNotified ownerNotified companyAssisted)
    (hp : inPeriod = true) (hc : inCoverage = true) (hr : needsRepair = true)
    (ho : contractOverrides = false) :
    ownerNotified = true ∧ companyAssisted = true :=
  h ⟨hp, hc, hr, ho⟩

example : defaultWarrantyCompliant true true true true false false false false := by
  unfold defaultWarrantyCompliant
  decide

example : ¬ defaultWarrantyCompliant true true true false false false true false := by
  unfold defaultWarrantyCompliant
  decide
```

</details>

### [六安市革命遗址遗迹保护条例](https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15)

索引公布日 2022-08-12，施行日 2023-01-01。

> 第十六条　在不属于文物保护单位或者烈士纪念设施的革命遗址遗迹保护范围内进行工程建设的，工程设计方案应当经相应的文化和旅游部门同意后，依法报相关部门批准。

[第 16 条 · 特定革命遗址遗迹保护范围内建设工程的审批顺序 · 查看 Lean 形式化](六安市革命遗址遗迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定革命遗址遗迹保护范围内建设工程的审批顺序。工程设计方案先经相应文旅部门同意，再依法报相关部门批准 -/
def designSubmissionBlocked (inProtectedArea construction culturalRelicUnit
    martyrsFacility cultureApproval : Bool) : Bool :=
  inProtectedArea && construction && !culturalRelicUnit && !martyrsFacility && !cultureApproval

theorem cultureApprovalPrecedesSubmission (inArea construction approval : Bool)
    (areaProtected : inArea = true) (project : construction = true)
    (pending : approval = false) :
    designSubmissionBlocked inArea construction false false approval = true := by
  simp [designSubmissionBlocked, areaProtected, project, pending]

example : designSubmissionBlocked true true false false false = true := rfl
example : designSubmissionBlocked true true false true false = false := rfl
```

</details>

> 第十九条　不属于文物保护单位或者烈士纪念设施的革命遗址遗迹，因特殊情况进行建设活动，无法实施原址保护需要迁移的，由建设单位会同文化和旅游部门制定异地迁移保护方案，报同级人民政府批准。

[第 19 条 · 特殊建设活动所需的异地迁移保护方案 · 查看 Lean 形式化](六安市革命遗址遗迹保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊建设活动所需的异地迁移保护方案。特定革命遗址遗迹因特殊情况建设而无法原址保护并需迁移时，建设单位会同文旅部门拟定异地方案，报同级政府批准 -/
inductive RelocationStep where
  | preparePlanWithCultureAndTourism | submitForSameLevelGovernmentApproval
  deriving DecidableEq

def relicRelocationSteps (culturalRelicUnit martyrsFacility exceptionalConstruction
    originalSiteProtectionPossible relocationNeeded : Bool) : List RelocationStep :=
  if !culturalRelicUnit && !martyrsFacility && exceptionalConstruction &&
      !originalSiteProtectionPossible && relocationNeeded then
    [.preparePlanWithCultureAndTourism, .submitForSameLevelGovernmentApproval]
  else []

theorem protectedDesignationsExcludeRelocationProcedure (culturalRelicUnit martyrsFacility
    exceptionalConstruction originalSiteProtectionPossible relocationNeeded : Bool)
    (excluded : culturalRelicUnit = true ∨ martyrsFacility = true) :
    relicRelocationSteps culturalRelicUnit martyrsFacility exceptionalConstruction
      originalSiteProtectionPossible relocationNeeded = [] := by
  rcases excluded with relic | martyrs
  · simp [relicRelocationSteps, relic]
  · simp [relicRelocationSteps, martyrs]

example : relicRelocationSteps false false true false true =
    [.preparePlanWithCultureAndTourism, .submitForSameLevelGovernmentApproval] := rfl
example : relicRelocationSteps false false true true true = [] := rfl
```

</details>

### [六安市饮用水水源环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6)

索引公布日 2026-08-03，施行日 2026-08-03。

> 第二十四条　建立饮用水水源环境保护巡查制度。
> 县级以上人民政府环境保护、水行政、住房和城乡建设、城市综合管理、交通运输（海事）、农业（畜牧、渔业）、公安等部门或者淠史杭灌区、大型水库管理机构应当按照各自职责对饮用水水源保护区进行巡查，发现影响饮用水水源安全的行为和现象，应当依法处理。

[第 24 条 · 饮用水水源保护区内按职责巡查和依法处理义务 · 查看 Lean 形式化](六安市饮用水水源环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源保护区内按职责巡查和依法处理义务。列明的部门或管理机构在各自职责范围内应当对饮用水水源保护区巡查；发现影响水源安全的行为和现象，应依法处理。 -/
def sourceProtectionPatrolCompliant
    (coveredActor withinDuties inProtectionZone discoveredIssue patrolled handledLawfully : Bool) : Prop :=
  (coveredActor = true ∧ withinDuties = true ∧ inProtectionZone = true) →
    patrolled = true ∧ (discoveredIssue = true → handledLawfully = true)

theorem detected_issue_requires_patrol_and_handling
    {coveredActor withinDuties inProtectionZone discoveredIssue patrolled handledLawfully : Bool}
    (h : sourceProtectionPatrolCompliant coveredActor withinDuties inProtectionZone
      discoveredIssue patrolled handledLawfully)
    (ha : coveredActor = true) (hd : withinDuties = true) (hz : inProtectionZone = true)
    (hi : discoveredIssue = true) :
    patrolled = true ∧ handledLawfully = true :=
  ⟨(h ⟨ha, hd, hz⟩).1, (h ⟨ha, hd, hz⟩).2 hi⟩

example : sourceProtectionPatrolCompliant true true true false true false := by
  unfold sourceProtectionPatrolCompliant
  decide

example : ¬ sourceProtectionPatrolCompliant true true true true true false := by
  unfold sourceProtectionPatrolCompliant
  decide
```

</details>

### [六安市矛盾纠纷预防化解条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18)

索引公布日 2026-01-08。

> 第二十三条　本条例自2026年5月1日起施行。

[第 23 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [六安市优化营商环境条例](原文/六安市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 义务](行为规范001.lean#L35) · [第 3 条 · 并列四项任务](条文补录1101.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L39) · [第 5 条 · 工作日数余量](条文补录001.lean#L28) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 11 条 · 义务](行为规范001.lean#L43) · [第 12 条 · 层级履行核对](条文补录4701.lean#L13) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 说明与告知内容核对](条文补录3001.lean#L25) · [第 16 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 19 条 · 办理程度核对](条文补录2501.lean#L13) · [第 20 条 · 义务](行为规范001.lean#L47) · [第 21 条 · 并列行为核对](条文补录2301.lean#L12) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 23 条 · 层级履行核对](条文补录4701.lean#L28) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 25 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L51) · [第 27 条 · 期限余量](数值规则.lean#L24) · [28](六安市优化营商环境条例.lean#L11) · [第 29 条 · 任一情形](条文补录001.lean#L45) · [30](六安市优化营商环境条例.lean#L36) · [第 31 条 · 施行日](条文补录14202.lean#L14) |
| [六安市养犬管理条例](原文/六安市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 清单义务适用](条文补录2001.lean#L13) · [第 7 条 · 并列三项任务](条文补录1101.lean#L26) · [第 8 条 · 日数余量](条文补录001.lean#L62) · [第 9 条 · 日数余量](条文补录001.lean#L77) · [第 10 条 · 日数余量](条文补录001.lean#L91) · [第 11 条 · 工作日数余量](条文补录001.lean#L104) · [第 12 条 · 条件义务](条文补录401.lean#L41) · [第 13 条 · 日数余量](条文补录001.lean#L126) · [14](六安市养犬管理条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L58) · [第 16 条 · 禁止行为](条文补录001.lean#L140) · [第 17 条 · 分项义务](条文补录301.lean#L14) · [第 18 条 · 条件义务](条文补录401.lean#L54) · [第 19 条 · 及时办理](条文补录1201.lean#L13) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L62) · [第 23 条 · 条件义务](条文补录401.lean#L67) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 26 条 · 条件义务](条文补录401.lean#L80) · [第 27 条 · 罚款区间](条文补录001.lean#L160) · [第 28 条 · 罚款区间](条文补录001.lean#L173) · [第 29 条 · 罚款区间](条文补录001.lean#L186) · [第 30 条 · 罚款区间](条文补录001.lean#L199) · [第 31 条 · 罚款区间](条文补录001.lean#L212) · [第 32 条 · 罚款区间](条文补录001.lean#L225) · [第 33 条 · 罚款区间](条文补录001.lean#L238) · [第 34 条 · 罚款区间](条文补录001.lean#L253) · [第 36 条 · 施行日](条文补录14202.lean#L28) |
| [六安市城市管理行政执法条例](原文/六安市城市管理行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b) | 37 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L37) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 6 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 分句条件义务](条文补录601.lean#L40) · [第 8 条 · 分句条件义务](条文补录601.lean#L53) · [第 9 条 · 义务](行为规范001.lean#L69) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L73) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L77) · [第 14 条 · 分句条件义务](条文补录601.lean#L66) · [第 15 条 · 期限余量](数值规则.lean#L37) · [第 16 条 · 日数余量](条文补录001.lean#L266) · [第 17 条 · 分句条件义务](条文补录601.lean#L79) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 书面方式](条文补录1201.lean#L39) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 22 条 · 主体许可行为](条文补录901.lean#L12) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 25 条 · 义务](行为规范001.lean#L81) · [第 26 条 · 及时办理](条文补录1201.lean#L52) · [第 27 条 · 工作日数余量](条文补录001.lean#L287) · [28](六安市城市管理行政执法条例.lean#L11) · [29](六安市城市管理行政执法条例.lean#L40) · [第 30 条 · 义务](行为规范001.lean#L85) · [第 31 条 · 并列三项任务](条文补录1101.lean#L39) · [第 32 条 · 条件权利行使](条文补录901.lean#L25) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 34 条 · 任一情形](条文补录001.lean#L305) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 37 条 · 施行日](条文补录14202.lean#L42) |
| [六安市文明行为促进条例](原文/六安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L53) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 7 条 · 并列两项任务](条文补录1101.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L111) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 20 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 21 条 · 禁止行为](条文补录001.lean#L414) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 23 条 · 禁止行为](条文补录001.lean#L436) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [25](六安市文明行为促进条例.lean#L11) · [第 26 条 · 禁止行为](条文补录001.lean#L453) · [第 27 条 · 组织开展职责核对](条文补录2801.lean#L13) · [第 28 条 · 义务](行为规范001.lean#L115) · [第 29 条 · 义务](行为规范001.lean#L119) · [第 30 条 · 义务](行为规范001.lean#L123) · [第 31 条 · 义务](行为规范001.lean#L127) · [第 32 条 · 鼓励事项](条文补录1501.lean#L26) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 34 条 · 鼓励事项](条文补录1501.lean#L40) · [第 35 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 36 条 · 罚款区间](数值规则.lean#L68) · [第 37 条 · 罚款区间](条文补录001.lean#L470) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 39 条 · 法律法规转致](条文补录1001.lean#L26) · [第 40 条 · 施行日](条文补录001.lean#L485) |
| [六安市海绵城市建设管理条例](原文/六安市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 并列两项任务](条文补录1101.lean#L65) · [第 7 条 · 并列两项任务](条文补录1101.lean#L78) · [第 8 条 · 组织活动](条文补录1701.lean#L25) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 明确事项核对](条文补录3001.lean#L51) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 义务](行为规范001.lean#L20) · [第 16 条 · 义务与禁止](条文补录601.lean#L118) · [第 17 条 · 义务](行为规范001.lean#L24) · [第 18 条 · 并列行为核对](条文补录2301.lean#L26) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 20 条 · 义务](行为规范001.lean#L28) · [第 21 条 · 条件义务](条文补录401.lean#L132) · [第 22 条 · 分项义务](条文补录301.lean#L86) · [第 23 条 · 分项禁止](条文补录301.lean#L106) · [24](六安市海绵城市建设管理条例.lean#L11) · [25](六安市海绵城市建设管理条例.lean#L29) · [第 26 条 · 处罚条件及认定核对](条文补录14201.lean#L11) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 28 条 · 法律法规转致](条文补录1001.lean#L39) · [第 29 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 30 条 · 施行日](条文补录14202.lean#L56) |
| [六安市物业管理条例](原文/六安市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L161) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L134) · [第 5 条 · 分项义务](条文补录301.lean#L177) · [第 6 条 · 分项义务](条文补录301.lean#L199) · [第 8 条 · 分项义务](条文补录301.lean#L220) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 10 条 · 义务](行为规范001.lean#L138) · [第 11 条 · 义务](行为规范001.lean#L142) · [第 12 条 · 日数余量](条文补录001.lean#L544) · [第 13 条 · 期限余量](数值规则.lean#L94) · [第 14 条 · 办理管理主体](条文补录2201.lean#L51) · [第 15 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 16 条 · 并列义务](条文补录401.lean#L145) · [第 17 条 · 符合要求核对](条文补录3801.lean#L26) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 19 条 · 分句条件义务](条文补录601.lean#L131) · [第 20 条 · 日数余量](条文补录001.lean#L558) · [第 21 条 · 分句条件义务](条文补录601.lean#L144) · [第 22 条 · 阶段义务](条文补录501.lean#L41) · [第 23 条 · 分句条件禁止](条文补录601.lean#L157) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 25 条 · 清单义务适用](条文补录2001.lean#L27) · [第 26 条 · 日数余量](条文补录001.lean#L579) · [第 27 条 · 禁止行为](条文补录001.lean#L593) · [第 28 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 31 条 · 义务](行为规范001.lean#L146) · [第 32 条 · 数量上限](条文补录101.lean#L56) · [第 33 条 · 义务](行为规范001.lean#L150) · [第 34 条 · 禁止](行为规范001.lean#L154) · [第 35 条 · 比例下限](条文补录101.lean#L67) · [36](六安市物业管理条例.lean#L11) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 38 条 · 条件义务](条文补录401.lean#L158) · [第 39 条 · 条件禁令分支核对](条文补录3701.lean#L40) · [第 40 条 · 数量上限](条文补录101.lean#L81) · [第 41 条 · 条件义务](条文补录401.lean#L171) · [第 42 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L65) · [44](六安市物业管理条例.lean#L37) · [第 45 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 46 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 47 条 · 可选办理方式](条文补录3101.lean#L40) · [第 48 条 · 义务](行为规范001.lean#L158) · [第 49 条 · 罚款区间](条文补录001.lean#L616) · [第 50 条 · 罚款区间](条文补录001.lean#L629) · [第 51 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 54 条 · 施行日](条文补录14202.lean#L70) |
| [六安市革命遗址遗迹保护条例](原文/六安市革命遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L403) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 并列两项任务](条文补录1101.lean#L104) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 11 条 · 并列三项任务](条文补录1101.lean#L117) · [第 12 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 13 条 · 普遍禁止](条文补录701.lean#L79) · [第 14 条 · 条件义务](条文补录401.lean#L223) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L10) · [16](六安市革命遗址遗迹保护条例.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L104) · [19](六安市革命遗址遗迹保护条例.lean#L29) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 21 条 · 义务](行为规范001.lean#L198) · [第 22 条 · 条件义务](条文补录401.lean#L236) · [第 23 条 · 组织职责核对](条文补录2801.lean#L39) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 25 条 · 条件义务](条文补录401.lean#L249) · [第 26 条 · 阶段义务](条文补录501.lean#L54) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L202) · [第 29 条 · 罚款上限](条文补录101.lean#L130) · [第 30 条 · 罚款上限](条文补录101.lean#L141) · [第 31 条 · 罚款区间](数值规则.lean#L133) · [第 32 条 · 任一情形](条文补录001.lean#L765) · [第 33 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 34 条 · 施行日](条文补录14202.lean#L84) |
| [六安市饮用水水源环境保护条例](原文/六安市饮用水水源环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L426) · [第 3 条 · 阶段义务](条文补录501.lean#L67) · [第 4 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 义务](行为规范001.lean#L209) · [第 7 条 · 义务](行为规范001.lean#L213) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 11 条 · 分项禁止](条文补录301.lean#L444) · [第 12 条 · 分项禁止](条文补录301.lean#L470) · [第 13 条 · 义务](行为规范001.lean#L217) · [第 14 条 · 义务](行为规范001.lean#L221) · [第 15 条 · 义务](行为规范001.lean#L225) · [第 17 条 · 明列依据与可选行为核对](条文补录7401.lean#L26) · [第 18 条 · 县级以上职责](条文补录701.lean#L105) · [第 19 条 · 县级以上职责](条文补录701.lean#L118) · [第 20 条 · 清单义务适用](条文补录2001.lean#L41) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 22 条 · 县级以上职责](条文补录701.lean#L131) · [第 23 条 · 并列三项任务](条文补录1101.lean#L130) · [24](六安市饮用水水源环境保护条例.lean#L11) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 27 条 · 罚款区间](条文补录001.lean#L781) · [第 28 条 · 罚款区间](条文补录001.lean#L797) · [第 29 条 · 罚款区间](数值规则.lean#L148) · [第 30 条 · 任一情形](条文补录001.lean#L813) · [第 31 条 · 施行日](条文补录14202.lean#L98) |
| [六安市人民代表大会及其常务委员会立法程序规定](原文/六安市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 8 条 · 明确事项核对](条文补录3001.lean#L12) · [第 9 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 11 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 12 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 14 条 · 过半数](条文补录101.lean#L13) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 过半数](条文补录101.lean#L26) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 19 条 · 分句条件义务](条文补录601.lean#L14) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 21 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 22 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 23 条 · 期限余量](数值规则.lean#L11) · [第 24 条 · 日数余量](条文补录001.lean#L14) · [第 25 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 26 条 · 决定审批主体](条文补录2201.lean#L25) · [第 27 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 28 条 · 过半数](条文补录101.lean#L42) · [第 30 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) |
| [六安市城市绿化条例](原文/六安市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 主体许可行为](条文补录901.lean#L38) · [第 7 条 · 并列义务](条文补录401.lean#L93) · [第 8 条 · 普遍禁止](条文补录701.lean#L27) · [第 9 条 · 条件义务](条文补录401.lean#L106) · [第 10 条 · 义务](行为规范001.lean#L92) · [第 11 条 · 规定要求核对](条文补录1401.lean#L13) · [第 12 条 · 制定文件](条文补录1601.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L96) · [第 14 条 · 工作日数余量](条文补录001.lean#L324) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 鼓励事项](条文补录1501.lean#L12) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 19 条 · 办理管理主体](条文补录2201.lean#L38) · [第 21 条 · 禁止](行为规范001.lean#L100) · [第 22 条 · 任一情形](条文补录001.lean#L337) · [第 23 条 · 禁止](行为规范001.lean#L104) · [第 24 条 · 分句条件义务](条文补录601.lean#L92) · [第 25 条 · 禁止行为](条文补录001.lean#L353) · [第 26 条 · 罚款区间](条文补录001.lean#L374) · [第 27 条 · 罚款区间](数值规则.lean#L55) · [第 28 条 · 罚款区间](条文补录001.lean#L387) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 30 条 · 法律法规转致](条文补录1001.lean#L13) · [第 31 条 · 施行日](条文补录001.lean#L401) |
| [六安市燃放烟花爆竹管理条例](原文/六安市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537) | 21 | [第 2 条 · 地域和事项](条文补录301.lean#L126) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 10 条 · 分项义务](条文补录301.lean#L142) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 15 条 · 罚款区间](数值规则.lean#L81) · [第 16 条 · 罚款区间](条文补录001.lean#L498) · [第 17 条 · 罚款区间](条文补录001.lean#L511) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 19 条 · 任一情形](条文补录001.lean#L525) |
| [六安市生活垃圾分类管理条例](原文/六安市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L244) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 并列三项任务](条文补录1101.lean#L91) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L165) · [第 10 条 · 条件禁止](条文补录401.lean#L184) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 15 条 · 条件许可行为](条文补录901.lean#L51) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 17 条 · 分项义务](条文补录301.lean#L260) · [第 18 条 · 分项义务](条文补录301.lean#L284) · [第 19 条 · 条件许可行为](条文补录901.lean#L64) · [第 20 条 · 义务](行为规范001.lean#L169) · [第 21 条 · 义务](行为规范001.lean#L173) · [第 22 条 · 罚款区间](数值规则.lean#L107) · [第 23 条 · 罚款区间](条文补录001.lean#L646) · [第 24 条 · 罚款区间](条文补录001.lean#L662) · [第 25 条 · 法律法规转致](条文补录1001.lean#L52) |
| [六安市电梯使用安全条例](原文/六安市电梯使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L305) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 分项义务](条文补录301.lean#L321) · [第 6 条 · 组织实施主体](条文补录2201.lean#L64) · [第 7 条 · 条件禁止](条文补录401.lean#L197) · [第 8 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 9 条 · 分项禁止](条文补录301.lean#L343) · [第 10 条 · 日数余量](条文补录001.lean#L677) · [第 11 条 · 数量下限](条文补录101.lean#L97) · [第 12 条 · 任一情形](条文补录001.lean#L692) · [第 13 条 · 任一情形](条文补录001.lean#L709) · [第 14 条 · 列举情形之一](条文补录301.lean#L367) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 16 条 · 义务](行为规范001.lean#L180) · [第 17 条 · 罚款区间](数值规则.lean#L120) · [第 18 条 · 罚款区间](条文补录001.lean#L725) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 20 条 · 罚款区间](条文补录001.lean#L739) · [第 21 条 · 法律法规转致](条文补录1001.lean#L78) · [第 22 条 · 施行日](条文补录001.lean#L752) |
| [六安市矛盾纠纷预防化解条例](原文/六安市矛盾纠纷预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18) | 23 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L387) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 6 条 · 并列行为核对](条文补录2301.lean#L40) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 9 条 · 会同职责核对](条文补录2801.lean#L26) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 11 条 · 条件义务](条文补录401.lean#L210) · [第 12 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 17 条 · 义务](行为规范001.lean#L187) · [第 18 条 · 数量下限](条文补录101.lean#L118) · [第 19 条 · 义务](行为规范001.lean#L191) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 21 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 22 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [23](施行日期.lean#L1) |
