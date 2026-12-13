# 六安市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 447 / 447 个可计条号，其中 433 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [六安市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8)

索引公布日 2017-04-18，施行日 2017-05-01。

> 第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、废止和解释法规的活动。

[第 2 条 · 适用范围 · 查看 Lean 形式化](六安市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。市人大及其常委会的法规制定、修改、废止、解释活动适用本规定 -/
def procedureApplies (municipalCongress standingCommittee : Bool) (activity : String) : Bool := (municipalCongress || standingCommittee) && ["制定","修改","废止","解释"].contains activity
theorem procedureAppliesRule : procedureApplies false true "解释" = true ∧ procedureApplies false false "解释" = false := by decide
example : procedureApplies true false "废止" = true := by decide
example : procedureApplies true false "执法" = false := by decide
```

</details>

> 第二十九条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的法规进行部分补充和修改，但是不得同该法规的基本原则相抵触。
> 法规的修改和废止程序，适用本规定的有关规定。
> 法规被修改的，应当公布修改决定和新的法规文本；法规被废止的，除由其他法规规定废止该法规的以外，应当公布废止决定。

[第 29 条 · 闭会期间部分补充和修改 · 查看 Lean 形式化](六安市人民代表大会及其常务委员会立法程序规定.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间部分补充和修改。市人大闭会期间，常委会部分补充修改市人大制定的法规须与其基本原则相容 -/
def committeeMayPartiallyAmend (congressInRecess congressEnacted partialAmendment compatible : Bool) : Bool := congressInRecess && congressEnacted && partialAmendment && compatible
theorem committeeMayPartiallyAmendRule : committeeMayPartiallyAmend true true true false = false ∧ committeeMayPartiallyAmend true true true true = true := by decide
example : committeeMayPartiallyAmend true true true true = true := by decide
example : committeeMayPartiallyAmend false true true true = false := by decide
```

</details>

> 第三十一条　本规定自2017年5月1日起施行。
> PAGE
> — 9 —

[第 31 条 · 何时开始施行 · 查看 Lean 形式化](六安市人民代表大会及其常务委员会立法程序规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按正文规定的日期 20170501 起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def procedureInForce (dateCode : Nat) : Bool := decide (20170501 ≤ dateCode)
theorem procedureInForceBoundary : procedureInForce 20170430 = false ∧ procedureInForce 20170501 = true := by decide
example : procedureInForce 20170501 = true := by decide
example : procedureInForce 20170430 = false := by decide
```

</details>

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

> 第二十条　犬只繁殖致使超过限养数量、养犬人放弃饲养或者不符合条件无法办理养犬登记的犬只，养犬人应当通过送养等方式合理处置。

[第 20 条 · 全条 · 查看 Lean 形式化](六安市养犬管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。繁殖导致超过限养数量、养犬人放弃饲养、或因不符合条件而无法办理登记时，养犬人应当以送养等方式合理处置犬只。 -/
def article20MustArrangeReasonablePlacement
    (breedingExceedsLimit keeperGivesUp cannotRegisterDueToIneligibility : Bool) : Bool :=
  breedingExceedsLimit || keeperGivesUp || cannotRegisterDueToIneligibility

inductive PlacementMethod where
  | rehoming | otherReasonable | unreasonable

def article20ReasonableMethod : PlacementMethod → Bool
  | .rehoming | .otherReasonable => true
  | .unreasonable => false

theorem eachTriggerRequiresReasonablePlacement :
    article20MustArrangeReasonablePlacement true false false = true ∧
    article20MustArrangeReasonablePlacement false true false = true ∧
    article20MustArrangeReasonablePlacement false false true = true :=
  ⟨rfl, rfl, rfl⟩

example : article20MustArrangeReasonablePlacement true true false = true := rfl
example : article20MustArrangeReasonablePlacement false false false = false := rfl
example : article20ReasonableMethod .rehoming = true := rfl
example : article20ReasonableMethod .unreasonable = false := rfl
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

### [六安市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e)

索引公布日 2023-10-07，施行日 2024-01-01。

> 第二十条　城市绿化养护管理责任主体应当按照国家和地方养护标准、技术规范对城市绿化实施养护，做好防火、防治病虫害等工作；遇有大风、暴雨、暴雪等灾害性天气时，对树木等采取安全防护措施。

[第 20 条 · 城市绿化养护管理责任主体 · 查看 Lean 形式化](六安市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿化养护管理责任主体。责任主体应按国家和地方养护标准、技术规范养护，做好防火和病虫害防治等工作。灾害性天气下还应对树木等采取安全防护措施。 -/
def listedMaintenanceRequirements
    (meetsNationalAndLocalStandards meetsTechnicalSpecifications
      firePrevention pestControl hazardousWeather protectiveMeasures : Bool) : Bool :=
  meetsNationalAndLocalStandards && meetsTechnicalSpecifications &&
    firePrevention && pestControl && (!hazardousWeather || protectiveMeasures)

theorem disasterWeatherRequiresProtection (standards specifications fire pests : Bool)
    (complies : listedMaintenanceRequirements standards specifications fire pests true false = true) :
    False := by
  simp [listedMaintenanceRequirements] at complies

example : listedMaintenanceRequirements true true true true true true = true := by decide
example : listedMaintenanceRequirements true true true true false false = true := by decide
example : listedMaintenanceRequirements true false true true false false = false := by decide
example : listedMaintenanceRequirements true true true true true false = false := by decide
```

</details>

### [六安市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad)

索引公布日 2020-10-26，施行日 2020-11-01。

> 第十条　鼓励单位和个人开展爱国主义、革命传统教育和拥军优属等活动，营造爱护红色文化遗存、尊崇革命英雄人物、传承红色基因的社会氛围，弘扬"坚贞忠诚、牺牲奉献、一心为民、永跟党走"的大别山精神。

[第 10 条 · 全条 · 查看 Lean 形式化](六安市文明行为促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。鼓励单位和个人开展列举活动，营造保护红色文化遗存、尊崇革命英雄、传承红色基因的社会氛围，并弘扬大别山精神。 -/
inductive CivicActor where
  | organization | individual | unidentified

inductive CivicActivity where
  | patrioticEducation | revolutionaryTraditionEducation | militaryAndFamilySupport
  | similarActivity | other

def article10Encourages : CivicActor → CivicActivity → Bool
  | .organization, .patrioticEducation | .individual, .patrioticEducation
  | .organization, .revolutionaryTraditionEducation | .individual, .revolutionaryTraditionEducation
  | .organization, .militaryAndFamilySupport | .individual, .militaryAndFamilySupport
  | .organization, .similarActivity | .individual, .similarActivity => true
  | _, _ => false

def article10Aims : List String :=
  ["爱护红色文化遗存", "尊崇革命英雄人物", "传承红色基因",
   "弘扬坚贞忠诚、牺牲奉献、一心为民、永跟党走的大别山精神"]

theorem patrioticEducationAndMilitarySupportEncouraged :
    article10Encourages .organization .patrioticEducation = true ∧
    article10Encourages .individual .militaryAndFamilySupport = true :=
  ⟨rfl, rfl⟩

example : article10Encourages .individual .revolutionaryTraditionEducation = true := rfl
example : article10Encourages .organization .other = false := rfl
```

</details>

> 第十五条　提倡绿色环保生活，节约水、电、气等公共资源，合理点餐、践行"光盘行动"，优先选择步行、骑车或者乘坐公共交通工具出行。

[第 15 条 · 全条 · 查看 Lean 形式化](六安市文明行为促进条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。提倡节约公共资源、合理点餐和践行光盘行动，并优先选择步行、骑车或者乘坐公共交通工具。 -/
inductive TravelMode where
  | walking | cycling | publicTransit | privateCar

def article15PrefersTravel : TravelMode → Bool
  | .walking | .cycling | .publicTransit => true
  | .privateCar => false

def article15GreenPractices : List String :=
  ["节约水、电、气等公共资源", "合理点餐", "践行光盘行动"]

theorem cyclingAndTransitHavePriority :
    article15PrefersTravel .cycling = true ∧ article15PrefersTravel .publicTransit = true :=
  ⟨rfl, rfl⟩

example : article15PrefersTravel .walking = true := rfl
example : article15PrefersTravel .privateCar = false := rfl
```

</details>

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

### [六安市燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537)

索引公布日 2018-12-06，施行日 2019-02-01。

> 第一条　为了加强燃放烟花爆竹管理，保障公共安全和人身、财产安全，改善环境质量，倡导文明的社会风尚，根据国务院《烟花爆竹安全管理条例》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](六安市燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列示条文直接指定的目标，不把立法依据作为目的 -/
def listedFireworkPurpose (purpose : String) : Bool := ["加强管理","公共安全","人身安全","财产安全","改善环境质量","倡导文明社会风尚"].contains purpose
theorem listedFireworkPurposeRule : listedFireworkPurpose "改善环境质量" = true ∧ listedFireworkPurpose "国务院条例" = false := by decide
example : listedFireworkPurpose "人身安全" = true := by decide
example : listedFireworkPurpose "销售许可" = false := by decide
```

</details>

> 第五条　国家机关、社会团体、企事业单位和其他组织是本单位燃放烟花爆竹管理的责任主体，应当做好本单位燃放烟花爆竹管理工作。
> 居（村）民委员会、业主委员会应当协助做好燃放烟花爆竹管理工作，发现和劝阻违法燃放行为，并可以组织管理或者服务区域的居民、村民以及机关单位制定燃放烟花爆竹管理公约。
> 物业服务企业、宾馆、酒店等单位对服务区域或者责任区域内违法燃放烟花爆竹的行为，应当及时予以劝阻，劝阻无效的，向公安机关举报。
> 无民事行为能力人、限制民事行为能力人的监护人应当加强对被监护人燃放烟花爆竹的教育和监管。

[第 5 条 · 第三款举报 · 查看 Lean 形式化](六安市燃放烟花爆竹管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款举报。服务或责任区域内违法燃放且劝阻无效的，列明单位向公安机关举报 -/
def venueReports (inArea illegal failed : Bool) : Bool := inArea && illegal && failed
theorem venueReportsRule : venueReports true true true = true ∧ venueReports true true false = false := by decide
example : venueReports true true true = true := by decide
example : venueReports false true true = false := by decide
```

</details>

> 第六条　市人民政府应当确定并公布市中心城区范围内禁止燃放烟花爆竹的区域。
> 除前款确定的区域外，金安区、裕安区人民政府可以根据实际，确定并公布禁止或者限制燃放烟花爆竹的区域。
> 霍邱县、金寨县、霍山县、舒城县、叶集区人民政府应当根据实际，确定并公布禁止或者限制燃放烟花爆竹的区域。
> 市、县（区）人民政府应当在其公布的禁止或者限制燃放烟花爆竹的区域，设置明显的禁止或者限制燃放警示标识。

[第 6 条 · 第四款警示标识 · 查看 Lean 形式化](六安市燃放烟花爆竹管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款警示标识。市、县（区）政府在其公布的禁限区域设置明显标识 -/
def governmentSigns (published prohibited restricted : Bool) : Bool := published && (prohibited || restricted)
theorem governmentSignsRule : governmentSigns true true false = true ∧ governmentSigns true false true = true := by decide
example : governmentSigns true false true = true := by decide
example : governmentSigns false true true = false := by decide
```

</details>

> 第七条　下列地点禁止燃放烟花爆竹：
> （一）国家机关、社会团体、科研单位等；
> （二）文物保护单位；
> （三）博物馆、档案馆、图书馆、体育馆、影剧院等；
> （四）车站、码头、机场等交通枢纽以及轨道交通、铁路线路安全保护区；
> （五）易燃易爆物品生产、储存、经营单位安全范围内；
> （六）输变电设施安全保护区；
> （七）医疗机构、幼儿园、学校、养老机构、社会救助站点、商场、娱乐场所等人员密集场所；
> （八）重要军事设施安全保护区内；
> （九）山林、公园、绿地、苗圃等重点防火区；
> （十）殡仪馆、经营性墓地、公益性墓地、陵园等场所的非指定燃放区域；
> （十一）县级以上人民政府规定禁止燃放烟花爆竹的其他地点。
> 禁止燃放烟花爆竹的地点，其所有权人、使用权人或者管理单位应当设置禁止燃放警示标识，做好安全提示和防范工作。

[第 7 条 · 第二款警示标识 · 查看 Lean 形式化](六安市燃放烟花爆竹管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款警示标识。禁放地点的所有权人、使用权人或管理单位设置警示标识 -/
def siteSigns (prohibited owner user manager : Bool) : Bool := prohibited && (owner || user || manager)
theorem siteSignsRule : siteSigns true false false true = true ∧ siteSigns false false false true = false := by decide
example : siteSigns true false true false = true := by decide
example : siteSigns true false false false = false := by decide
```

</details>

> 第八条　在禁止燃放烟花爆竹的区域和地点，不得燃放烟花爆竹。
> 在限制燃放烟花爆竹的区域，县（区）人民政府应当确定并公布可以燃放规定等级烟花爆竹的时间。
> 重大节日、庆典活动需要燃放烟花爆竹的，由公布禁止或者限制燃放区域的人民政府依法决定并公告。

[第 8 条 · 第二款公布时间 · 查看 Lean 形式化](六安市燃放烟花爆竹管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款公布时间。县（区）政府确定并公布限放区内规定等级烟花爆竹的可燃放时间 -/
def restrictedScheduleComplete (restricted determined published : Bool) : Bool := !restricted || (determined && published)
theorem restrictedScheduleCompleteRule : restrictedScheduleComplete true true false = false ∧ restrictedScheduleComplete true true true = true := by decide
example : restrictedScheduleComplete true true true = true := by decide
example : restrictedScheduleComplete true false true = false := by decide
```

</details>

> 第九条　重污染天气预警期间，本市行政区域内一律禁止燃放烟花爆竹。
> 市、县（区）人民政府应当通过新闻媒体及时发布重污染天气预警信息，做好禁止燃放烟花爆竹的提示工作。

[第 9 条 · 第二款预警信息发布 · 查看 Lean 形式化](六安市燃放烟花爆竹管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款预警信息发布。市、县（区）政府通过新闻媒体及时发布预警并作禁放提示 -/
def warningCommunicationComplete (throughMedia timely includesNotice : Bool) : Bool := throughMedia && timely && includesNotice
theorem warningCommunicationCompleteRule : warningCommunicationComplete true true false = false ∧ warningCommunicationComplete true true true = true := by decide
example : warningCommunicationComplete true true true = true := by decide
example : warningCommunicationComplete false true true = false := by decide
```

</details>

> 第十一条　在禁止燃放烟花爆竹的区域和地点，不得设置烟花爆竹销售网点。

[第 11 条 · 销售网点选址 · 查看 Lean 形式化](六安市燃放烟花爆竹管理条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售网点选址。禁放区域或禁放地点触发网点设置禁令 -/
def bannedSalesSite (inBannedArea atBannedSite : Bool) : Bool := inBannedArea || atBannedSite
theorem bannedSalesSiteRule : bannedSalesSite true false = true ∧ bannedSalesSite false true = true := by decide
example : bannedSalesSite false true = true := by decide
example : bannedSalesSite false false = false := by decide
```

</details>

> 第十二条　禁止在烟花爆竹经营许可证载明的储存（零售）场所以外储存烟花爆竹。
> 烟花爆竹零售经营者存放的烟花爆竹品种和数量不得超过零售许可证载明的范围和限量。

[第 12 条 · 零售许可证约束 · 查看 Lean 形式化](六安市燃放烟花爆竹管理条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零售许可证约束。按许可证记载的地点、品种与数量判断是否满足本条约束 -/
def retailerWithinLicense (listedSite listedTypes : Bool) (quantity limit : Nat) : Bool := listedSite && listedTypes && decide (quantity ≤ limit)
theorem retailerWithinLicenseRule : retailerWithinLicense true true 3 3 = true ∧ retailerWithinLicense true true 4 3 = false := by decide
example : retailerWithinLicense true true 3 3 = true := by decide
example : retailerWithinLicense false true 3 3 = false := by decide
```

</details>

> 第十三条　各级人民政府和有关部门，居（村）民委员会、社会团体、企事业单位和其他组织等应当开展燃放烟花爆竹管理的宣传教育活动。
> 广播、电视、报刊、网络媒体等应当做好燃放烟花爆竹管理的公益宣传。

[第 13 条 · 宣传教育与公益宣传 · 查看 Lean 形式化](六安市燃放烟花爆竹管理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育与公益宣传。区分组织开展管理宣传教育与媒体公益宣传两项要求 -/
def outreachComplete (education publicServiceMedia : Bool) : Bool := education && publicServiceMedia
theorem outreachCompleteRule : outreachComplete true false = false ∧ outreachComplete true true = true := by decide
example : outreachComplete true true = true := by decide
example : outreachComplete false true = false := by decide
```

</details>

> 第二十条　在禁止燃放烟花爆竹的区域、地点、时间内，施放电子礼炮等烟花爆竹替代物品，造成环境噪声污染的，依照有关法律、法规的规定处罚。

[第 20 条 · 转致适用 · 查看 Lean 形式化](六安市燃放烟花爆竹管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转致适用。在禁放区域、地点或时间施放替代物品并造成环境噪声污染的，按相关法律法规处理 -/
def noiseReferral (bannedArea bannedLocation bannedTime substituteItem pollution : Bool) : Bool := (bannedArea || bannedLocation || bannedTime) && substituteItem && pollution
theorem noiseReferralRule : noiseReferral false false true true true = true ∧ noiseReferral false false true true false = false := by decide
example : noiseReferral false true false true true = true := by decide
example : noiseReferral false false false true true = false := by decide
```

</details>

> 第二十一条　本条例自2019年2月1日起施行。
> PAGE
> — 2 —

[第 21 条 · 何时开始施行 · 查看 Lean 形式化](六安市燃放烟花爆竹管理条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按正文规定的日期 20190201 起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fireworksInForce (dateCode : Nat) : Bool := decide (20190201 ≤ dateCode)
theorem fireworksInForceBoundary : fireworksInForce 20190131 = false ∧ fireworksInForce 20190201 = true := by decide
example : fireworksInForce 20190201 = true := by decide
example : fireworksInForce 20190131 = false := by decide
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

### [六安市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9)

索引公布日 2026-08-03，施行日 2026-08-03。

> 第七条　单位和个人可以通过政务服务便民热线或者向有关部门投诉、举报违反生活垃圾分类管理规定的行为，接到投诉、举报的部门应当按照规定处理。

[第 7 条 · 投诉举报受理 · 查看 Lean 形式化](六安市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报受理。对违反分类管理规定的行为，经热线或向有关部门投诉举报，由接报部门按规定处理 -/
def departmentHandlesWasteReport (classificationViolation viaHotline viaDepartment received : Bool) : Bool := classificationViolation && (viaHotline || viaDepartment) && received
theorem departmentHandlesWasteReportRule : departmentHandlesWasteReport true true false true = true ∧ departmentHandlesWasteReport true true false false = false := by decide
example : departmentHandlesWasteReport true false true true = true := by decide
example : departmentHandlesWasteReport true false false true = false := by decide
```

</details>

> 第十三条　实行生活垃圾分类投放管理责任人制度。生活垃圾分类投放管理责任人按照以下规定确定：
> （一）住宅小区，委托物业服务企业管理的，物业服务企业为责任人；实行自我管理的，业主委员会为责任人；未实行物业管理且未成立业主委员会的，居民委员会或者村民委员会为责任人。
> （二）机关、团体、部队、学校、医院以及其他企事业单位的管理区域，单位为责任人。
> （三）商场、集贸市场、超市、商铺、住宿、餐饮、展览展销等经营场所，经营管理人为责任人。
> （四）车站、码头、停车场、景区景点、文化体育场馆、公园、广场、娱乐场所等公共场所，经营管理单位为责任人。
> （五）城市道路及其行人过街桥、人行地下过街通道等附属设施，管理单位为责任人。
> （六）建设工程的施工现场，施工单位为责任人；尚未开工的建设工程用地，建设单位为责任人。
> （七）公共水域、河湖、水库及其管理范围，管理单位为责任人。
> （八）公路、铁路及其管理范围，管理单位为责任人。
> （九）农村居民点，村民委员会为责任人。
> 不能确定生活垃圾分类投放管理责任人的，由所在地乡镇人民政府、街道办事处作为责任人或者由其指定责任人。

[第 13 条 · 住宅小区责任人 · 查看 Lean 形式化](六安市生活垃圾分类管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区责任人。物业管理由物业服务企业负责，自我管理由业委会负责，无物业管理且无业委会时由居委会或村委会负责 -/
inductive HousingManagement where
  | propertyService | selfManagement | neither
  deriving DecidableEq

inductive WasteManager where
  | propertyEnterprise | homeownersCommittee | residentsOrVillagersCommittee
  deriving DecidableEq

def housingWasteManager : HousingManagement → WasteManager
  | .propertyService => .propertyEnterprise
  | .selfManagement => .homeownersCommittee
  | .neither => .residentsOrVillagersCommittee

theorem housingManagerCases :
    housingWasteManager .propertyService = .propertyEnterprise ∧
      housingWasteManager .neither = .residentsOrVillagersCommittee := by decide
example : housingWasteManager .selfManagement = .homeownersCommittee := by decide
example : housingWasteManager .neither ≠ .propertyEnterprise := by decide
```

</details>

> 第二十六条　本条例自2026年1月1日起施行。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](六安市生活垃圾分类管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按正文规定的日期 20260101 起施行。索引施行日异于正文，边界按第二十六条原文。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def wasteInForce (dateCode : Nat) : Bool := decide (20260101 ≤ dateCode)
theorem wasteInForceBoundary : wasteInForce 20251231 = false ∧ wasteInForce 20260101 = true := by decide
example : wasteInForce 20260101 = true := by decide
example : wasteInForce 20251231 = false := by decide
```

</details>

### [六安市矛盾纠纷预防化解条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18)

索引公布日 2026-01-08，施行日 2026-05-01。

> 第四条　统筹协调社会治安综合治理的部门（以下简称综治统筹协调部门）负责督促矛盾纠纷预防化解工作落实，推动预防化解影响稳定的社会矛盾和风险，协调行政机关、人民法院、人民检察院、仲裁机构、公证机构和调解组织等共同做好矛盾纠纷预防化解工作。

[第 4 条 · 统筹协调部门职责 · 查看 Lean 形式化](六安市矛盾纠纷预防化解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统筹协调部门职责。督促落实、推动预防化解相关矛盾风险、协调有关机构 -/
def coordinationDutiesComplete (supervision riskPrevention institutionalCoordination : Bool) : Bool := supervision && riskPrevention && institutionalCoordination
theorem coordinationDutiesCompleteRule : coordinationDutiesComplete true true false = false ∧ coordinationDutiesComplete true true true = true := by decide
example : coordinationDutiesComplete true true true = true := by decide
example : coordinationDutiesComplete false true true = false := by decide
```

</details>

> 第十三条　公安机关在办理治安、交通事故、轻微刑事等案件中，对符合条件的，可以协调当事人和解、调解。
> 在办理非警务事项的矛盾纠纷时，应当做好释法说理，引导当事人达成和解，对符合“警民联调”情形的，可以组织当事人调解。

[第 13 条 · 非警务事项处理 · 查看 Lean 形式化](六安市矛盾纠纷预防化解条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非警务事项处理。符合警民联调情形时，可以组织当事人调解 -/
def mayArrangeJointMediation (nonPoliceDispute meetsJointCriteria : Bool) : Bool := nonPoliceDispute && meetsJointCriteria
theorem mayArrangeJointMediationRule : mayArrangeJointMediation true true = true ∧ mayArrangeJointMediation true false = false := by decide
example : mayArrangeJointMediation true true = true := by decide
example : mayArrangeJointMediation false true = false := by decide
```

</details>

> 第二十三条　本条例自2026年5月1日起施行。

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

> 第二十五条　供水单位应当在饮用水水源一级保护区内设立监控设施，进行实时监控，并在取水口开展日常巡查，发现异常情况，应当采取有效措施并按照有关规定立即向环境保护、水行政、公安等部门报告。

[第 25 条 · 节选：供水单位发现异常后的处置与报告 · 查看 Lean 形式化](六安市饮用水水源环境保护条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选：供水单位发现异常后的处置与报告。供水单位发现异常情况，应当采取有效措施，并按照有关规定立即向环境保护、水行政、公安等部门报告。 -/
def article25ResponseDuties
    (isWaterSupplier abnormalityDiscovered : Bool) : Bool × Bool :=
  let triggered := isWaterSupplier && abnormalityDiscovered
  (triggered, triggered)

def article25ListedReportRecipients : List String :=
  ["环境保护部门", "水行政部门", "公安部门"]

theorem supplierFindingAbnormalityOwesBothDuties :
    article25ResponseDuties true true = (true, true) := rfl

example : (article25ResponseDuties true true).2 = true := rfl
example : article25ResponseDuties true false = (false, false) := rfl
example : article25ResponseDuties false true = (false, false) := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [六安市人民代表大会及其常务委员会立法程序规定](原文/六安市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](六安市人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 8 条 · 明确事项核对](条文补录3001.lean#L12) · [第 9 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 11 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 12 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 14 条 · 过半数](条文补录101.lean#L13) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 过半数](条文补录101.lean#L26) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 19 条 · 分句条件义务](条文补录601.lean#L14) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 21 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 22 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 23 条 · 期限余量](数值规则.lean#L11) · [第 24 条 · 日数余量](条文补录001.lean#L14) · [第 25 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 26 条 · 决定审批主体](条文补录2201.lean#L25) · [第 27 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 28 条 · 过半数](条文补录101.lean#L42) · [29](六安市人民代表大会及其常务委员会立法程序规定.lean#L21) · [第 30 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [31](六安市人民代表大会及其常务委员会立法程序规定.lean#L33) |
| [六安市优化营商环境条例](原文/六安市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 义务](行为规范001.lean#L35) · [第 3 条 · 并列四项任务](条文补录1101.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L39) · [第 5 条 · 工作日数余量](条文补录001.lean#L28) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 11 条 · 义务](行为规范001.lean#L43) · [第 12 条 · 层级履行核对](条文补录4701.lean#L13) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 说明与告知内容核对](条文补录3001.lean#L25) · [第 16 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 19 条 · 办理程度核对](条文补录2501.lean#L13) · [第 20 条 · 义务](行为规范001.lean#L47) · [第 21 条 · 并列行为核对](条文补录2301.lean#L12) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 23 条 · 层级履行核对](条文补录4701.lean#L28) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 25 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L51) · [第 27 条 · 期限余量](数值规则.lean#L24) · [28](六安市优化营商环境条例.lean#L11) · [第 29 条 · 任一情形](条文补录001.lean#L45) · [30](六安市优化营商环境条例.lean#L36) · [第 31 条 · 何时开始施行](条文补录14202.lean#L14) |
| [六安市养犬管理条例](原文/六安市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 清单义务适用](条文补录2001.lean#L13) · [第 7 条 · 并列三项任务](条文补录1101.lean#L26) · [第 8 条 · 日数余量](条文补录001.lean#L62) · [第 9 条 · 日数余量](条文补录001.lean#L77) · [第 10 条 · 日数余量](条文补录001.lean#L91) · [第 11 条 · 工作日数余量](条文补录001.lean#L104) · [第 12 条 · 条件义务](条文补录401.lean#L41) · [第 13 条 · 日数余量](条文补录001.lean#L126) · [14](六安市养犬管理条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L58) · [第 16 条 · 禁止行为](条文补录001.lean#L140) · [第 17 条 · 分项义务](条文补录301.lean#L14) · [第 18 条 · 条件义务](条文补录401.lean#L54) · [第 19 条 · 及时办理](条文补录1201.lean#L13) · [20](六安市养犬管理条例.lean#L39) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L62) · [第 23 条 · 条件义务](条文补录401.lean#L67) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 26 条 · 条件义务](条文补录401.lean#L80) · [第 27 条 · 罚款区间](条文补录001.lean#L160) · [第 28 条 · 罚款区间](条文补录001.lean#L173) · [第 29 条 · 罚款区间](条文补录001.lean#L186) · [第 30 条 · 罚款区间](条文补录001.lean#L199) · [第 31 条 · 罚款区间](条文补录001.lean#L212) · [第 32 条 · 罚款区间](条文补录001.lean#L225) · [第 33 条 · 罚款区间](条文补录001.lean#L238) · [第 34 条 · 罚款区间](条文补录001.lean#L253) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 36 条 · 何时开始施行](条文补录14202.lean#L28) |
| [六安市城市管理行政执法条例](原文/六安市城市管理行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b) | 37 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L37) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 6 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 分句条件义务](条文补录601.lean#L40) · [第 8 条 · 分句条件义务](条文补录601.lean#L53) · [第 9 条 · 义务](行为规范001.lean#L69) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L73) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L77) · [第 14 条 · 分句条件义务](条文补录601.lean#L66) · [第 15 条 · 期限余量](数值规则.lean#L37) · [第 16 条 · 日数余量](条文补录001.lean#L266) · [第 17 条 · 分句条件义务](条文补录601.lean#L79) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 书面方式](条文补录1201.lean#L39) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 22 条 · 主体许可行为](条文补录901.lean#L12) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 24 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L81) · [第 26 条 · 及时办理](条文补录1201.lean#L52) · [第 27 条 · 工作日数余量](条文补录001.lean#L287) · [28](六安市城市管理行政执法条例.lean#L11) · [29](六安市城市管理行政执法条例.lean#L40) · [第 30 条 · 义务](行为规范001.lean#L85) · [第 31 条 · 并列三项任务](条文补录1101.lean#L39) · [第 32 条 · 条件权利行使](条文补录901.lean#L25) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 34 条 · 任一情形](条文补录001.lean#L305) · [第 35 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 37 条 · 何时开始施行](条文补录14202.lean#L42) |
| [六安市城市绿化条例](原文/六安市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 主体许可行为](条文补录901.lean#L38) · [第 7 条 · 并列义务](条文补录401.lean#L93) · [第 8 条 · 普遍禁止](条文补录701.lean#L27) · [第 9 条 · 条件义务](条文补录401.lean#L106) · [第 10 条 · 义务](行为规范001.lean#L92) · [第 11 条 · 规定要求核对](条文补录1401.lean#L13) · [第 12 条 · 制定文件](条文补录1601.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L96) · [第 14 条 · 工作日数余量](条文补录001.lean#L324) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 鼓励事项](条文补录1501.lean#L12) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 19 条 · 办理管理主体](条文补录2201.lean#L38) · [20](六安市城市绿化条例.lean#L11) · [第 21 条 · 禁止](行为规范001.lean#L100) · [第 22 条 · 任一情形](条文补录001.lean#L337) · [第 23 条 · 禁止](行为规范001.lean#L104) · [第 24 条 · 分句条件义务](条文补录601.lean#L92) · [第 25 条 · 禁止行为](条文补录001.lean#L353) · [第 26 条 · 罚款区间](条文补录001.lean#L374) · [第 27 条 · 罚款区间](数值规则.lean#L55) · [第 28 条 · 罚款区间](条文补录001.lean#L387) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 30 条 · 法律法规转致](条文补录1001.lean#L13) · [第 31 条 · 何时开始施行](条文补录001.lean#L401) |
| [六安市文明行为促进条例](原文/六安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L53) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 7 条 · 并列两项任务](条文补录1101.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L111) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [10](六安市文明行为促进条例.lean#L47) · [第 11 条 · 首项核对政策支持](条文补录17501.lean#L12) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 13 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 14 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [15](六安市文明行为促进条例.lean#L78) · [第 16 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 17 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 18 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 20 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 21 条 · 禁止行为](条文补录001.lean#L414) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 23 条 · 禁止行为](条文补录001.lean#L436) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [25](六安市文明行为促进条例.lean#L11) · [第 26 条 · 禁止行为](条文补录001.lean#L453) · [第 27 条 · 组织开展职责核对](条文补录2801.lean#L13) · [第 28 条 · 义务](行为规范001.lean#L115) · [第 29 条 · 义务](行为规范001.lean#L119) · [第 30 条 · 义务](行为规范001.lean#L123) · [第 31 条 · 义务](行为规范001.lean#L127) · [第 32 条 · 鼓励事项](条文补录1501.lean#L26) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 34 条 · 鼓励事项](条文补录1501.lean#L40) · [第 35 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 36 条 · 罚款区间](数值规则.lean#L68) · [第 37 条 · 罚款区间](条文补录001.lean#L470) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 39 条 · 法律法规转致](条文补录1001.lean#L26) · [第 40 条 · 何时开始施行](条文补录001.lean#L485) |
| [六安市海绵城市建设管理条例](原文/六安市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 并列两项任务](条文补录1101.lean#L65) · [第 7 条 · 并列两项任务](条文补录1101.lean#L78) · [第 8 条 · 组织活动](条文补录1701.lean#L25) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 明确事项核对](条文补录3001.lean#L51) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 义务](行为规范001.lean#L20) · [第 16 条 · 义务与禁止](条文补录601.lean#L118) · [第 17 条 · 义务](行为规范001.lean#L24) · [第 18 条 · 并列行为核对](条文补录2301.lean#L26) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 20 条 · 义务](行为规范001.lean#L28) · [第 21 条 · 条件义务](条文补录401.lean#L132) · [第 22 条 · 分项义务](条文补录301.lean#L86) · [第 23 条 · 分项禁止](条文补录301.lean#L106) · [24](六安市海绵城市建设管理条例.lean#L11) · [25](六安市海绵城市建设管理条例.lean#L29) · [第 26 条 · 处罚条件及认定核对](条文补录14201.lean#L11) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 28 条 · 法律法规转致](条文补录1001.lean#L39) · [第 29 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 30 条 · 何时开始施行](条文补录14202.lean#L56) |
| [六安市燃放烟花爆竹管理条例](原文/六安市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537) | 21 | [1](六安市燃放烟花爆竹管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L126) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [5](六安市燃放烟花爆竹管理条例.lean#L21) · [6](六安市燃放烟花爆竹管理条例.lean#L34) · [7](六安市燃放烟花爆竹管理条例.lean#L47) · [8](六安市燃放烟花爆竹管理条例.lean#L69) · [9](六安市燃放烟花爆竹管理条例.lean#L81) · [第 10 条 · 分项义务](条文补录301.lean#L142) · [11](六安市燃放烟花爆竹管理条例.lean#L92) · [12](六安市燃放烟花爆竹管理条例.lean#L102) · [13](六安市燃放烟花爆竹管理条例.lean#L113) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 15 条 · 罚款区间](数值规则.lean#L81) · [第 16 条 · 罚款区间](条文补录001.lean#L498) · [第 17 条 · 罚款区间](条文补录001.lean#L511) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 19 条 · 任一情形](条文补录001.lean#L525) · [20](六安市燃放烟花爆竹管理条例.lean#L124) · [21](六安市燃放烟花爆竹管理条例.lean#L134) |
| [六安市物业管理条例](原文/六安市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L161) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L134) · [第 5 条 · 分项义务](条文补录301.lean#L177) · [第 6 条 · 分项义务](条文补录301.lean#L199) · [第 7 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 8 条 · 分项义务](条文补录301.lean#L220) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 10 条 · 义务](行为规范001.lean#L138) · [第 11 条 · 义务](行为规范001.lean#L142) · [第 12 条 · 日数余量](条文补录001.lean#L544) · [第 13 条 · 期限余量](数值规则.lean#L94) · [第 14 条 · 办理管理主体](条文补录2201.lean#L51) · [第 15 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 16 条 · 并列义务](条文补录401.lean#L145) · [第 17 条 · 符合要求核对](条文补录3801.lean#L26) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 19 条 · 分句条件义务](条文补录601.lean#L131) · [第 20 条 · 日数余量](条文补录001.lean#L558) · [第 21 条 · 分句条件义务](条文补录601.lean#L144) · [第 22 条 · 阶段义务](条文补录501.lean#L41) · [第 23 条 · 分句条件禁止](条文补录601.lean#L157) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 25 条 · 清单义务适用](条文补录2001.lean#L27) · [第 26 条 · 日数余量](条文补录001.lean#L579) · [第 27 条 · 禁止行为](条文补录001.lean#L593) · [第 28 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 31 条 · 义务](行为规范001.lean#L146) · [第 32 条 · 数量上限](条文补录101.lean#L56) · [第 33 条 · 义务](行为规范001.lean#L150) · [第 34 条 · 禁止](行为规范001.lean#L154) · [第 35 条 · 比例下限](条文补录101.lean#L67) · [36](六安市物业管理条例.lean#L11) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 38 条 · 条件义务](条文补录401.lean#L158) · [第 39 条 · 条件禁令分支核对](条文补录3701.lean#L40) · [第 40 条 · 数量上限](条文补录101.lean#L81) · [第 41 条 · 条件义务](条文补录401.lean#L171) · [第 42 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L65) · [44](六安市物业管理条例.lean#L37) · [第 45 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 46 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 47 条 · 可选办理方式](条文补录3101.lean#L40) · [第 48 条 · 义务](行为规范001.lean#L158) · [第 49 条 · 罚款区间](条文补录001.lean#L616) · [第 50 条 · 罚款区间](条文补录001.lean#L629) · [第 51 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 53 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 54 条 · 何时开始施行](条文补录14202.lean#L70) |
| [六安市生活垃圾分类管理条例](原文/六安市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L244) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 并列三项任务](条文补录1101.lean#L91) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [7](六安市生活垃圾分类管理条例.lean#L11) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L165) · [第 10 条 · 条件禁止](条文补录401.lean#L184) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L78) · [13](六安市生活垃圾分类管理条例.lean#L21) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 15 条 · 条件许可行为](条文补录901.lean#L51) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 17 条 · 分项义务](条文补录301.lean#L260) · [第 18 条 · 分项义务](条文补录301.lean#L284) · [第 19 条 · 条件许可行为](条文补录901.lean#L64) · [第 20 条 · 义务](行为规范001.lean#L169) · [第 21 条 · 义务](行为规范001.lean#L173) · [第 22 条 · 罚款区间](数值规则.lean#L107) · [第 23 条 · 罚款区间](条文补录001.lean#L646) · [第 24 条 · 罚款区间](条文补录001.lean#L662) · [第 25 条 · 法律法规转致](条文补录1001.lean#L52) · [26](六安市生活垃圾分类管理条例.lean#L55) |
| [六安市矛盾纠纷预防化解条例](原文/六安市矛盾纠纷预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18) | 23 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L387) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [4](六安市矛盾纠纷预防化解条例.lean#L11) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 6 条 · 并列行为核对](条文补录2301.lean#L40) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 9 条 · 会同职责核对](条文补录2801.lean#L26) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 11 条 · 条件义务](条文补录401.lean#L210) · [第 12 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [13](六安市矛盾纠纷预防化解条例.lean#L21) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 17 条 · 义务](行为规范001.lean#L187) · [第 18 条 · 数量下限](条文补录101.lean#L118) · [第 19 条 · 义务](行为规范001.lean#L191) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 21 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 22 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [23](施行日期.lean#L1) |
| [六安市革命遗址遗迹保护条例](原文/六安市革命遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L403) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 并列两项任务](条文补录1101.lean#L104) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 11 条 · 并列三项任务](条文补录1101.lean#L117) · [第 12 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 13 条 · 普遍禁止](条文补录701.lean#L79) · [第 14 条 · 条件义务](条文补录401.lean#L223) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L10) · [16](六安市革命遗址遗迹保护条例.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L104) · [19](六安市革命遗址遗迹保护条例.lean#L29) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 21 条 · 义务](行为规范001.lean#L198) · [第 22 条 · 条件义务](条文补录401.lean#L236) · [第 23 条 · 组织职责核对](条文补录2801.lean#L39) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 25 条 · 条件义务](条文补录401.lean#L249) · [第 26 条 · 阶段义务](条文补录501.lean#L54) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L202) · [第 29 条 · 罚款上限](条文补录101.lean#L130) · [第 30 条 · 罚款上限](条文补录101.lean#L141) · [第 31 条 · 罚款区间](数值规则.lean#L133) · [第 32 条 · 任一情形](条文补录001.lean#L765) · [第 33 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 34 条 · 何时开始施行](条文补录14202.lean#L84) |
| [六安市饮用水水源环境保护条例](原文/六安市饮用水水源环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L426) · [第 3 条 · 阶段义务](条文补录501.lean#L67) · [第 4 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 义务](行为规范001.lean#L209) · [第 7 条 · 义务](行为规范001.lean#L213) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 11 条 · 分项禁止](条文补录301.lean#L444) · [第 12 条 · 分项禁止](条文补录301.lean#L470) · [第 13 条 · 义务](行为规范001.lean#L217) · [第 14 条 · 义务](行为规范001.lean#L221) · [第 15 条 · 义务](行为规范001.lean#L225) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 17 条 · 明列依据与可选行为核对](条文补录7401.lean#L26) · [第 18 条 · 县级以上职责](条文补录701.lean#L105) · [第 19 条 · 县级以上职责](条文补录701.lean#L118) · [第 20 条 · 清单义务适用](条文补录2001.lean#L41) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 22 条 · 县级以上职责](条文补录701.lean#L131) · [第 23 条 · 并列三项任务](条文补录1101.lean#L130) · [24](六安市饮用水水源环境保护条例.lean#L11) · [25](六安市饮用水水源环境保护条例.lean#L49) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 27 条 · 罚款区间](条文补录001.lean#L781) · [第 28 条 · 罚款区间](条文补录001.lean#L797) · [第 29 条 · 罚款区间](数值规则.lean#L148) · [第 30 条 · 任一情形](条文补录001.lean#L813) · [第 31 条 · 何时开始施行](条文补录14202.lean#L98) |
| [六安市电梯使用安全条例](原文/六安市电梯使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L305) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 分项义务](条文补录301.lean#L321) · [第 6 条 · 组织实施主体](条文补录2201.lean#L64) · [第 7 条 · 条件禁止](条文补录401.lean#L197) · [第 8 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 9 条 · 分项禁止](条文补录301.lean#L343) · [第 10 条 · 日数余量](条文补录001.lean#L677) · [第 11 条 · 数量下限](条文补录101.lean#L97) · [第 12 条 · 任一情形](条文补录001.lean#L692) · [第 13 条 · 任一情形](条文补录001.lean#L709) · [第 14 条 · 列举情形之一](条文补录301.lean#L367) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 16 条 · 义务](行为规范001.lean#L180) · [第 17 条 · 罚款区间](数值规则.lean#L120) · [第 18 条 · 罚款区间](条文补录001.lean#L725) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 20 条 · 罚款区间](条文补录001.lean#L739) · [第 21 条 · 法律法规转致](条文补录1001.lean#L78) · [第 22 条 · 何时开始施行](条文补录001.lean#L752) |
