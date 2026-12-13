# 那曲市地方性法规

[返回西藏自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 6 件**　共归档 6 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 296 / 296 个可计条号，其中 290 条涉及具体规则，另有 6 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [那曲市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3)

索引公布日 2024-06-03，施行日 2024-06-03。

> 第二条　常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作。

[第 2 条 · 常务委员会依法履职 · 查看 Lean 形式化](那曲市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会依法履职。会议和工作同时受法定职权与法定程序约束。 -/
def lawfulProceeding (withinPowers followsProcedure : Bool) : Bool :=
  withinPowers && followsProcedure
theorem procedure_required (p : Bool) : lawfulProceeding p false = false := by
  cases p <;> rfl
example : lawfulProceeding true true = true := by decide
example : lawfulProceeding true false = false := by decide
```

</details>

> 第三条　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。

[第 3 条 · 人民参与 · 查看 Lean 形式化](那曲市人民代表大会常务委员会议事规则.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民参与。密切联系、倾听意见建议、体现意志和保障权益均属于人民参与要求。 -/
def publicParticipation (contact listens reflects protects : Bool) : Bool :=
  contact && listens && reflects && protects
theorem rights_protection_required (a b c : Bool) :
    publicParticipation a b c false = false := by
  simp [publicParticipation]
example : publicParticipation true true true true = true := by decide
example : publicParticipation true true true false = false := by decide
```

</details>

> 第二十条　常务委员会全体会议听取议案说明后，召开分组会议进行审议；必要时，召开联组会议进行审议。

[第 20 条 · 议案审议 · 查看 Lean 形式化](那曲市人民代表大会常务委员会议事规则.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案审议。全体会议听取说明后举行分组审议，必要时增开联组会议。 -/
inductive ReviewMeeting where
  | group | joint
  deriving DecidableEq
def reviewMeetings (heardExplanation necessary : Bool) : List ReviewMeeting :=
  if heardExplanation then
    if necessary then [.group, .joint] else [.group]
  else []
theorem joint_review_follows_group_review :
    reviewMeetings true true = [.group, .joint] := rfl
example : reviewMeetings true false = [.group] := by decide
example : reviewMeetings false true = [] := by decide
```

</details>

> 第三十二条　提出质询案的常务委员会组成人员的过半数对受质询机关的答复不满意时，经主任会议决定，可以提出要求，由受质询机关再作答复。

[第 32 条 · 质询再答复 · 查看 Lean 形式化](那曲市人民代表大会常务委员会议事规则.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询再答复。提案成员中不满意者过半数且主任会议决定时，可以要求受质询机关再答复。 -/
def mayRequestFurtherAnswer (proposers dissatisfied : Nat) (approved : Bool) : Bool :=
  decide (proposers < 2 * dissatisfied) && approved
theorem exactly_half_is_insufficient (n : Nat) :
    mayRequestFurtherAnswer (2 * n) n true = false := by
  simp [mayRequestFurtherAnswer]
example : mayRequestFurtherAnswer 5 3 true = true := by decide
example : mayRequestFurtherAnswer 5 3 false = false := by decide
```

</details>

> 第三十三条　质询案在主任会议作出交受质询机关答复的决定以前，提案人要求撤回的，该议案自行失效。
> 主任会议作出交受质询机关答复的决定以后，提案人要求撤回的，由主任会议决定是否允许撤回。

[第 33 条 · 质询案撤回 · 查看 Lean 形式化](那曲市人民代表大会常务委员会议事规则.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询案撤回。交答决定前请求撤回则质询案自行失效，决定后须由主任会议决定是否允许。 -/
inductive WithdrawalResult where
  | unaffected | lapses | committeeDecision
  deriving DecidableEq
def withdrawalResult (requested referred : Bool) : WithdrawalResult :=
  if requested then
    if referred then .committeeDecision else .lapses
  else .unaffected
theorem later_withdrawal_needs_decision :
    withdrawalResult true true = .committeeDecision := rfl
example : withdrawalResult true false = .lapses := by decide
example : withdrawalResult false false ≠ .lapses := by decide
```

</details>

> 第三十四条　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。

[第 34 条 · 调查委员会 · 查看 Lean 形式化](那曲市人民代表大会常务委员会议事规则.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查委员会。职权内事项需要作出决议或决定且重大事实不清时，可以组织特定问题调查委员会。 -/
def mayOrganizeInquiry (withinPowers decisionNeeded factsUnclear : Bool) : Bool :=
  withinPowers && decisionNeeded && factsUnclear
theorem outside_powers_precludes_inquiry (a b : Bool) :
    mayOrganizeInquiry false a b = false := by
  simp [mayOrganizeInquiry]
example : mayOrganizeInquiry true true true = true := by decide
example : mayOrganizeInquiry true true false = false := by decide
```

</details>

> 第四十条　常务委员会会议表决议案，采用举手表决或者其他方式。

[第 40 条 · 会议表决 · 查看 Lean 形式化](那曲市人民代表大会常务委员会议事规则.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议表决。常务委员会会议对议案表决，可选举手或其他表决方式。 -/
inductive MotionHandling where
  | showOfHands | otherVote | deliberation
  deriving DecidableEq
def motionVotingMethod : MotionHandling → Bool
  | .showOfHands | .otherVote => true
  | .deliberation => false
theorem recognized_voting_methods :
    motionVotingMethod .showOfHands = true ∧ motionVotingMethod .otherVote = true :=
  ⟨rfl, rfl⟩
example : motionVotingMethod .otherVote = true := by decide
example : motionVotingMethod .deliberation = false := by decide
```

</details>

### [那曲市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8)

按索引 2026-06-01 公布版本，2026-06-01 施行。

> 第四十六条　列入市人民代表大会常务委员会会议议程的法规案，应当在市人民代表大会常务委员会会议后，将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 46 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](那曲市制定地方性法规条例.lean#L13)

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

### [那曲市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d)

索引公布日 2024-04-02，施行日 2024-05-01。

> 第三条　本市市容和环境卫生管理工作遵循统一领导、分级管理、公众参与、社会监督的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](那曲市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。统一领导、分级管理、公众参与与社会监督为并列原则。 -/
def administrationPrinciples (leadership levels participation oversight : Bool) : Bool :=
  leadership && levels && participation && oversight
theorem social_oversight_required (a b c : Bool) :
    administrationPrinciples a b c false = false := by
  simp [administrationPrinciples]
example : administrationPrinciples true true true true = true := by decide
example : administrationPrinciples true true true false = false := by decide
```

</details>

> 第十三条　建（构）筑物或者设施、场所的所有权人是市容和环境卫生责任人。所有权人、使用人、管理人之间约定管理责任的，从其约定。
> 市容和环境卫生责任人按照以下规定确定：
> （一）城市街道、桥梁、地下通道、公共广场、公园、绿地等城市公共区域及公共厕所、垃圾中转站等设施，由市容和环境卫生主管部门负责；
> （二）城市范围内的河道、水渠、湖泊由管理单位负责；
> （三）火车站、公共汽车站、加油（气）站、电动车辆充电站（点）和超市商场、集贸市场、停车场、展览展销场所、批发店铺、娱乐场所、宾馆、饭店等，由经营管理者负责；
> （四）开发区（园区）、旅游景区、风景名胜区、赛马场等，由经营管理者负责；
> （五）机关、团体、部队、学校、警务站和企事业单位的周边区域，由本单位负责；
> （六）实行物业管理的住宅区，由物业管理企业负责。未实行物业管理的住宅区，由所在地乡（镇）人民政府、街道办事处负责；
> （七）建设工程的施工场地由施工单位负责；
> （八）政府征用和规划的发展用地，在未明确使用权人时，由市容和环境卫生主管部门负责。待建地块由产权单位负责；
> （九）其他已明确有关单位或者部门负责的除外。

[第 13 条 · 卫生责任分配 · 查看 Lean 形式化](那曲市市容和环境卫生管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生责任分配。优先采用约定或已明确的责任安排，否则按场地种类定责，普通设施归所有权人。 -/
inductive HygieneHolder where
  | owner | sanitationOffice | managingEntity | operator | occupyingEntity
  | propertyManager | townshipOrSubdistrict | builder | titleHoldingEntity
  deriving DecidableEq
inductive HygieneSite where
  | ordinary | publicAreaOrFacility | urbanWater | businessFacility | tourismOrDevelopmentArea
  | institutionPerimeter | residential (managed : Bool) | constructionSite
  | publicDevelopmentLandWithoutUser | plotAwaitingConstruction
def siteHolder (agreement explicitAssignment : Option HygieneHolder) (site : HygieneSite) :
    HygieneHolder :=
  match agreement, explicitAssignment with
  | some holder, _ | none, some holder => holder
  | none, none =>
    match site with
    | .ordinary => .owner
    | .publicAreaOrFacility | .publicDevelopmentLandWithoutUser => .sanitationOffice
    | .urbanWater => .managingEntity
    | .businessFacility | .tourismOrDevelopmentArea => .operator
    | .institutionPerimeter => .occupyingEntity
    | .residential true => .propertyManager
    | .residential false => .townshipOrSubdistrict
    | .constructionSite => .builder
    | .plotAwaitingConstruction => .titleHoldingEntity
theorem residential_management_changes_duty_holder :
    siteHolder none none (.residential true) ≠ siteHolder none none (.residential false) :=
  by decide
example : siteHolder none none .constructionSite = .builder := by decide
example : siteHolder (some .owner) none .constructionSite ≠ .builder := by decide
```

</details>

> 第十七条　城市雕塑和各种街景小品应当规范设置，其造型、风格、色彩应当与周边环境相协调，并定期维护，保持完好、整洁、美观。

[第 17 条 · 城市雕塑与街景小品 · 查看 Lean 形式化](那曲市市容和环境卫生管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市雕塑与街景小品。规范设置、造型风格色彩与环境协调、定期维护及完好整洁美观均为要求。 -/
def streetscapeCompliant (installedProperly formFits styleFits colorFits maintained intact clean attractive : Bool) : Bool :=
  installedProperly && formFits && styleFits && colorFits && maintained &&
    intact && clean && attractive
theorem maintenance_is_independently_required (a b c d e f g : Bool) :
    streetscapeCompliant a b c d false e f g = false := by
  simp [streetscapeCompliant]
example : streetscapeCompliant true true true true true true true true = true := by decide
example : streetscapeCompliant true true true false true true true true = false := by decide
```

</details>

> 第三十条　长期停放在公共停车泊位上的车辆，影响市容和环境卫生的，可以责令车辆所有人或者使用人限期驶离；逾期不驶离或者无法联系车辆所有人、使用人的，由公安机关交通主管部门或者市容和环境卫生主管部门依法拖离。

[第 30 条 · 公共泊位车辆驶离 · 查看 Lean 形式化](那曲市市容和环境卫生管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共泊位车辆驶离。长期占用公共泊位并影响市容卫生时可责令限期驶离。逾期仍未驶离或无法联系所有人、使用人时，由交通主管部门或市容卫生主管部门依法拖离。 -/
def mayOrderParkingDeparture (longTermOnPublicSpace affectsAppearanceOrHygiene : Bool) : Bool :=
  longTermOnPublicSpace && affectsAppearanceOrHygiene
inductive TowingAuthority where
  | traffic | sanitation | other
def mayTowParkingVehicle (longTermOnPublicSpace affectsAppearanceOrHygiene overdueStillParked
    cannotContactOwnerOrUser : Bool) (authority : TowingAuthority) : Bool :=
  mayOrderParkingDeparture longTermOnPublicSpace affectsAppearanceOrHygiene &&
    (overdueStillParked || cannotContactOwnerOrUser) &&
    match authority with
    | .traffic | .sanitation => true
    | .other => false
theorem reachable_before_overdue_bars_towing (a b : Bool) (office : TowingAuthority) :
    mayTowParkingVehicle a b false false office = false := by
  simp [mayTowParkingVehicle]
example : mayTowParkingVehicle true true false true .sanitation = true := by decide
example : mayTowParkingVehicle true true true false .other = false := by decide
```

</details>

> 第五十八条　违反本条例第四十条规定，牲畜入城散游影响市容和环境卫生的，由市容和环境卫生主管部门或者乡（镇）人民政府、街道办事处责令饲养人限期处理，给予警告。

[第 58 条 · 牲畜入城散游的市容处置 · 查看 Lean 形式化](那曲市市容和环境卫生管理条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 牲畜入城散游的市容处置。违反第四十条且入城散游影响市容卫生的，由列明机关对饲养人责令限期处理并警告。 -/
inductive RoamingOffice where
  | sanitation | township | subdistrict | other
inductive KeeperMeasure where
  | rectifyByDeadline | warning
  deriving DecidableEq
def keeperMeasures (violatesArticle40 roamingInCity affectsSanitation : Bool)
    (office : RoamingOffice) : List KeeperMeasure :=
  if violatesArticle40 && roamingInCity && affectsSanitation then
    match office with
    | .sanitation | .township | .subdistrict => [.rectifyByDeadline, .warning]
    | .other => []
  else []
theorem township_applies_both_measures :
    keeperMeasures true true true .township = [.rectifyByDeadline, .warning] := rfl
example : keeperMeasures true true true .subdistrict = [.rectifyByDeadline, .warning] := by decide
example : keeperMeasures true true false .subdistrict = [] := by decide
```

</details>

> 第六十一条　违反本条例规定应当给予处罚的其他行为，按照有关法律、法规的规定执行。

[第 61 条 · 其他应罚行为 · 查看 Lean 形式化](那曲市市容和环境卫生管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他应罚行为。违反条例的其他应受处罚行为适用有关法律、法规。 -/
inductive PenaltyRoute where
  | relevantLawsAndRegulations | noReferral
  deriving DecidableEq
def otherPenaltyRoute (otherConduct violatesRegulation punishable : Bool) : PenaltyRoute :=
  if otherConduct && violatesRegulation && punishable then .relevantLawsAndRegulations
  else .noReferral
theorem referral_requires_penalty_eligibility (a b : Bool) :
    otherPenaltyRoute a b false = .noReferral := by
  simp [otherPenaltyRoute]
example : otherPenaltyRoute true true true = .relevantLawsAndRegulations := by decide
example : otherPenaltyRoute true false true = .noReferral := by decide
```

</details>

### [那曲市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db)

索引公布日 2024-09-30，施行日 2024-09-30。

> 第九条　公民应当遵守下列公共环境卫生文明行为规范：
> （一）积极参加爱国卫生运动，爱护市容环境，维护市容整洁，严格遵守垃圾分类规定，在指定的地点分类投放垃圾，不乱扔垃圾、杂物，不随地吐痰、便溺；
> （二）不放任牦牛等家畜家禽在建成区街道上散游；
> （三）不在禁止吸烟的场所吸烟，在非禁止吸烟场所吸烟时合理避开他人；
> （四）履行传染病防治相关义务，主动配合执行预防、控制以及应急措施，如实提供有关情况；
> （五）不在树木、地面、建（构）筑物和其他公共设施上乱刻画、乱涂写、乱张贴；不在城镇建（构）筑物临街外墙面晾晒、吊挂影响市容市貌的物品；
> （六）不向河流、水库、池塘等水体及其沿岸倾倒、丢弃废弃物、病死畜禽；
> （七）不在禁止区域内露天烧烤、焚烧废纸、垃圾或者其他废弃物；
> （八）按规定燃放烟花爆竹；
> （九）文明如厕，保持公共厕所干净卫生；
> （十）法律法规规定的其他公共环境卫生文明行为规范。

[第 9 条 · 公共环境卫生中的日常行为 · 查看 Lean 形式化](那曲市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共环境卫生中的日常行为。分类并在指定地点投放垃圾，不乱丢杂物、不随地吐痰或便溺、不放任家畜家禽在建成区街道散游，并遵守吸烟、涂写张贴、临街吊挂、向水体与岸边丢弃普通废弃物、禁区露天烧烤焚烧及如厕卫生等规范。 -/
structure PublicHygiene where
  joinsPatrioticHealthCampaign : Bool
  protectsAndMaintainsCityAppearance : Bool
  sortsWasteAsRequired : Bool
  usesDesignatedLocation : Bool
  noLitterSpittingOrPublicExcretion : Bool
  noRoamingLivestockOnBuiltUpStreets : Bool
  noSmokingInProhibitedArea : Bool
  reasonablyAvoidsOthersWhenSmoking : Bool
  noUnauthorizedMarkingOrPosting : Bool
  noStreetFacingHangingDetrimentalToAppearance : Bool
  noOrdinaryWasteDiscardedInWaterOrAlongBanks : Bool
  noOutdoorGrillingOrWasteBurningInProhibitedAreas : Bool
  usesPublicToiletsCivillyAndKeepsThemClean : Bool
  observesOtherApplicableRules : Bool

def ordinaryPublicHygiene (a : PublicHygiene) : Bool :=
  a.joinsPatrioticHealthCampaign && a.protectsAndMaintainsCityAppearance &&
    a.sortsWasteAsRequired && a.usesDesignatedLocation && a.noLitterSpittingOrPublicExcretion &&
    a.noRoamingLivestockOnBuiltUpStreets && a.noSmokingInProhibitedArea &&
    a.reasonablyAvoidsOthersWhenSmoking && a.noUnauthorizedMarkingOrPosting &&
    a.noStreetFacingHangingDetrimentalToAppearance &&
    a.noOrdinaryWasteDiscardedInWaterOrAlongBanks && a.noOutdoorGrillingOrWasteBurningInProhibitedAreas &&
    a.usesPublicToiletsCivillyAndKeepsThemClean && a.observesOtherApplicableRules

theorem sorting_requires_designated_location (a : PublicHygiene)
    (h : a.usesDesignatedLocation = false) : ordinaryPublicHygiene a = false := by
  simp [ordinaryPublicHygiene, h]
example : ordinaryPublicHygiene
    ⟨true, true, true, true, true, true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : ordinaryPublicHygiene
    ⟨true, true, true, false, true, true, true, true, true, true, true, true, true, true⟩ = false := by decide
```

</details>

> 第十条　公民应当遵守下列文明生活行为规范：
> （一）文明用餐，提倡使用公筷公勺、消毒餐具，不劝酒、不拼酒、不酗酒，珍惜粮食，杜绝粮食和食物浪费；
> （二）咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时应当科学佩戴口罩；
> （三）遵守饲养宠物的相关规定，定期为饲养宠物接种狂犬病疫苗及其他免疫疫苗，不虐待、遗弃宠物，携带宠物出户时，应当束链牵领或者采取其他约束措施，主动避让他人，及时清理宠物粪便；
> （四）抵制黄赌毒、封建迷信、邪教等活动；
> （五）低碳生活、绿色出行，节约油、水、电、气等公共资源，优先选择步行或者乘坐公共交通工具出行；
> （六）法律法规规定的其他文明生活行为规范。

[第 10 条 · 文明生活中的日常行为 · 查看 Lean 形式化](那曲市文明行为促进条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明生活中的日常行为。遵守文明用餐、节约粮食、宠物日常管理及节约资源等规范。带宠物出户时可束链牵领或采取其他约束措施，并主动避让他人、及时清理宠物粪便。 -/
def civilDining (civilMeal noPressuringCompetingOrAlcoholAbuse conservesFood : Bool) : Bool :=
  civilMeal && noPressuringCompetingOrAlcoholAbuse && conservesFood
def civilPetOuting (leashed alternativeRestraint yields cleansUp : Bool) : Bool :=
  (leashed || alternativeRestraint) && yields && cleansUp
def lowCarbonLiving (conservesOilWaterPowerGas prioritizesWalkingOrTransit : Bool) : Bool :=
  conservesOilWaterPowerGas && prioritizesWalkingOrTransit
theorem restraint_does_not_replace_yielding (a b c : Bool) :
    civilPetOuting a b false c = false := by
  simp [civilPetOuting]
example : civilPetOuting false true true true = true := by decide
example : civilPetOuting true false true false = false := by decide
```

</details>

> 第十一条　公民应当遵守下列文明出行行为规范：
> （一）驾驶机动车时，应当让行执行紧急任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆，礼让军车、校车；通过人行横道时，礼让行人，行经积水路段时，减速慢行；不随意变道、穿插、超车、停车，不拨打接听手持电话、观看视频，不向车外抛撒物品；
> （二）机动车和非机动车按照规定有序停放，不占用盲道、人行道和消防、医疗急救等通道；
> （三）乘坐公共交通工具时，不干扰驾驶人安全行车，有序上下车，不抢座、霸座，主动为老、弱、病、残、孕、幼等有需要的乘客让座，不食用具有特殊气味或者刺激性气味食物；
> （四）驾驶非机动车在道路上行驶应当遵守有关交通安全的规定。非机动车应当在非机动车道内行驶，在没有非机动车道的道路上，应当靠车行道的右侧行驶；
> （五）机动车驾驶人及乘车人下车时，应当观察车辆侧方和后方通行状况，避免妨碍他人通行，不随意横穿道路、不跨越道路隔离设施；
> （六）行人通过路口或者横过道路，走人行横道或者过街设施，通过有交通信号灯的人行横道按照交通信号灯指示通行；通过没有交通信号灯、人行横道的路口，或者在没有过街设施的路段横过道路，应当在确认安全后通过；不得停留、嬉闹，不随意横穿道路、翻越道路隔离设施，遇车辆礼让时迅速安全通过；
> （七）使用共享交通工具及相关设施时，遵守有关规定，爱护车辆及设施，使用后规范有序停放；
> （八）法律法规规定的其他文明出行行为规范。

[第 11 条 · 文明出行 · 查看 Lean 形式化](那曲市文明行为促进条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明出行。对驾驶机动车、有序停车、乘坐公共交通、驾驶非机动车、下车、步行过街、使用共享交通工具及法律法规规定的其他文明出行行为分别适用其规范。 -/
structure TravelConduct where
  yieldsToEmergencyAndCourtesyVehicles : Bool
  yieldsAtCrossingsAndSlowsAtStandingWater : Bool
  noArbitraryManeuversHandheldCallsVideosOrDiscarding : Bool
  parksInOrderWithoutBlockingReservedRoutes : Bool
  transitBoardingOrderedWithoutDistractingDriver : Bool
  noSeatGrabbingAndYieldsSeatsWhenNeeded : Bool
  avoidsStrongSmellingFoodOnTransit : Bool
  followsOtherCycleSafetyRules : Bool
  cycleLaneExists : Bool
  ridesInCycleLane : Bool
  ridesOnRight : Bool
  checksSideAndRearWhenAlightingAndDoesNotObstruct : Bool
  followsPedestrianCrossingAndSignalRules : Bool
  confirmsSafetyWhenRequiredBeforeCrossing : Bool
  crossesWithoutLoiteringPlayingUnsafeCrossingOrClimbingBarriers : Bool
  crossesPromptlyAndSafelyWhenVehicleYields : Bool
  usesAndParksSharedVehiclesProperly : Bool
  observesOtherApplicableRules : Bool
def cycleRouteCompliant (obeysRules laneExists inLane onRight : Bool) : Bool :=
  obeysRules && (if laneExists then inLane else onRight)
def civilTravel (a : TravelConduct) : Bool :=
  a.yieldsToEmergencyAndCourtesyVehicles && a.yieldsAtCrossingsAndSlowsAtStandingWater &&
    a.noArbitraryManeuversHandheldCallsVideosOrDiscarding && a.parksInOrderWithoutBlockingReservedRoutes &&
    a.transitBoardingOrderedWithoutDistractingDriver && a.noSeatGrabbingAndYieldsSeatsWhenNeeded &&
    a.avoidsStrongSmellingFoodOnTransit &&
    cycleRouteCompliant a.followsOtherCycleSafetyRules a.cycleLaneExists a.ridesInCycleLane a.ridesOnRight &&
    a.checksSideAndRearWhenAlightingAndDoesNotObstruct && a.followsPedestrianCrossingAndSignalRules &&
    a.confirmsSafetyWhenRequiredBeforeCrossing &&
    a.crossesWithoutLoiteringPlayingUnsafeCrossingOrClimbingBarriers &&
    a.crossesPromptlyAndSafelyWhenVehicleYields &&
    a.usesAndParksSharedVehiclesProperly && a.observesOtherApplicableRules
theorem right_side_required_without_cycle_lane (a b : Bool) :
    cycleRouteCompliant a false b false = false := by
  simp [cycleRouteCompliant]
example : cycleRouteCompliant true false false true = true := by decide
example : cycleRouteCompliant true true false true = false := by decide
```

</details>

> 第十六条　公民应当遵守下列网络文明行为规范：
> （一）保护他人隐私，不通过发帖、评论等方式损害他人合法权益；
> （二）遵守网络行为规范，维护网络安全和网络秩序，不编造、散布虚假信息，不浏览、不转发不良信息，自觉抵制境外非法网络群组；
> （三）不拨打骚扰电话，不发送骚扰信息；
> （四）不发表有损英雄、模范人物形象的言论；
> （五）法律法规规定的其他网络文明行为规范。

[第 16 条 · 网络文明 · 查看 Lean 形式化](那曲市文明行为促进条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络文明。遵守保护隐私及合法权益、维护网络秩序、禁止虚假信息及骚扰等规范。 -/
structure OnlineConduct where
  protectsPrivacyAndRights : Bool
  followsOnlineRulesAndMaintainsSecurityAndOrder : Bool
  avoidsFabricatingOrSpreadingFalseInformation : Bool
  avoidsViewingOrSharingImproperInformation : Bool
  resistsOverseasIllegalOnlineGroups : Bool
  noHarassingCalls : Bool
  noHarassingMessages : Bool
  noRemarksHarmingHeroesOrRoleModels : Bool
  observesOtherApplicableRules : Bool
def civilOnlineConduct (a : OnlineConduct) : Bool :=
  a.protectsPrivacyAndRights && a.followsOnlineRulesAndMaintainsSecurityAndOrder &&
    a.avoidsFabricatingOrSpreadingFalseInformation && a.avoidsViewingOrSharingImproperInformation &&
    a.resistsOverseasIllegalOnlineGroups && a.noHarassingCalls && a.noHarassingMessages &&
    a.noRemarksHarmingHeroesOrRoleModels && a.observesOtherApplicableRules
theorem either_harassment_channel_fails (a : OnlineConduct)
    (h : a.noHarassingCalls = false ∨ a.noHarassingMessages = false) :
    civilOnlineConduct a = false := by
  rcases h with h | h <;> simp [civilOnlineConduct, h]
example : civilOnlineConduct ⟨true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : civilOnlineConduct ⟨true, true, true, true, true, true, false, true, true⟩ = false := by decide
```

</details>

> 第十八条　本市鼓励实施以下文明行为：
> （一）采取合法、适当方式，实施与自身能力相符的见义勇为行为；
> （二）开展扶贫、济困、助残、救灾等慈善公益活动；
> （三）自愿捐献造血干细胞、遗体、遗体器官，无偿献血；
> （四）参加各类志愿服务组织，参与多样性志愿服务活动；
> （五）具备救护技能的公民对需要急救的人员实施现场紧急救助；
> （六）其他应当鼓励实施的文明行为。

[第 18 条 · 公益类文明行为的鼓励 · 查看 Lean 形式化](那曲市文明行为促进条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益类文明行为的鼓励。依法适当且量力的见义勇为、慈善公益与志愿服务属于鼓励行为。 -/
inductive PublicServiceActivity where
  | bravery (lawful appropriate withinCapacity : Bool)
  | charity | volunteerService | other (otherwiseEncouraged : Bool)
def encouragedPublicService : PublicServiceActivity → Bool
  | .bravery lawful appropriate withinCapacity => lawful && appropriate && withinCapacity
  | .charity | .volunteerService => true
  | .other otherwiseEncouraged => otherwiseEncouraged
theorem bravery_condition_requires_appropriate_capacity (a b : Bool) :
    encouragedPublicService (.bravery a b false) = false := by
  simp [encouragedPublicService]
example : encouragedPublicService .volunteerService = true := by decide
example : encouragedPublicService (.bravery false true true) = false := by decide
```

</details>

### [那曲市那曲冬虫夏草保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17)

索引公布日 2025-04-01，施行日 2025-05-01。

> 第十三条　市、县（区）人民政府应当依法将天然生长那曲冬虫夏草区域纳入种质资源保护区的保护范围，防范和治理外来物种入侵，保护那曲冬虫夏草种质、基因资源。
> 根据需要依法建立那曲冬虫夏草种质资源库。

[第 13 条 · 天然生长区域纳入保护范围的行政职责 · 查看 Lean 形式化](那曲市那曲冬虫夏草保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 天然生长区域纳入保护范围的行政职责。市、县（区）人民政府应依法将天然生长那曲冬虫夏草的区域纳入种质资源保护区的保护范围。 -/
inductive AreaProtectionAuthority where
  | municipalGovernment
  | countyOrDistrictGovernment
  | other

def mustIncludeProtectedArea : AreaProtectionAuthority → Bool → Bool
  | .municipalGovernment, naturalGrowthArea => naturalGrowthArea
  | .countyOrDistrictGovernment, naturalGrowthArea => naturalGrowthArea
  | .other, _ => false

theorem inclusion_required_for_natural_growth_area :
    mustIncludeProtectedArea .municipalGovernment true = true ∧
    mustIncludeProtectedArea .countyOrDistrictGovernment true = true := by
  decide

example : mustIncludeProtectedArea .countyOrDistrictGovernment true = true := by decide
example : mustIncludeProtectedArea .municipalGovernment false = false := by decide
example : mustIncludeProtectedArea .other true = false := by decide
```

</details>

> 第二十六条　市、县（区）人民政府和有关部门鼓励支持各类机构为那曲冬虫夏草品牌保护引进和提供技术信息、质量标准、实验试验、检验检测等服务，引进专业冬虫夏草检测机构，保障那曲冬虫夏草产业发展与公众消费安全。

[第 26 条 · 品牌保护服务的鼓励支持主体与目的 · 查看 Lean 形式化](那曲市那曲冬虫夏草保护管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 品牌保护服务的鼓励支持主体与目的。市、县（区）人民政府和有关部门鼓励支持各类机构为那曲冬虫夏草品牌保护引进和提供服务。 -/
inductive BrandServiceAuthority where
  | municipalGovernment
  | countyOrDistrictGovernment
  | relevantDepartment
  | other

def supportsBrandProtectionServices : BrandServiceAuthority → Bool → Bool
  | .other, _ => false
  | _, forBrandProtection => forBrandProtection

theorem listed_authorities_support_brand_services :
    supportsBrandProtectionServices .municipalGovernment true = true ∧
    supportsBrandProtectionServices .countyOrDistrictGovernment true = true ∧
    supportsBrandProtectionServices .relevantDepartment true = true := by
  decide

example : supportsBrandProtectionServices .relevantDepartment true = true := by decide
example : supportsBrandProtectionServices .other true = false := by decide
example : supportsBrandProtectionServices .municipalGovernment false = false := by decide
```

</details>

### [那曲市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084)

索引公布日 2026-09-25。

> 第三十五条　本条例自2026年9月25日起施行。

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260925 day

theorem boundary : ¬ started 20260924 ∧ started 20260925 := by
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
| [那曲市人民代表大会常务委员会议事规则](原文/那曲市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](那曲市人民代表大会常务委员会议事规则.lean#L11) · [3](那曲市人民代表大会常务委员会议事规则.lean#L23) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 8 条 · 过半数](条文补录101.lean#L13) · [第 9 条 · 会议公开和议程暂缓条件](条文补录11401.lean#L11) · [第 10 条 · 制定编制主体](条文补录2201.lean#L12) · [第 11 条 · 可选决策程序](条文补录3101.lean#L26) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 16 条 · 及时办理](条文补录1201.lean#L13) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 报告报送要求](条文补录2401.lean#L11) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [20](那曲市人民代表大会常务委员会议事规则.lean#L36) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 24 条 · 可选委托记录](条文补录9901.lean#L12) · [第 25 条 · 按项核对审议与决定事项](条文补录9301.lean#L12) · [第 26 条 · 及时办理](条文补录1201.lean#L39) · [第 27 条 · 条件许可行为](条文补录901.lean#L12) · [第 28 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 29 条 · 条件许可行为](条文补录901.lean#L25) · [第 30 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 31 条 · 条件义务](条文补录401.lean#L28) · [32](那曲市人民代表大会常务委员会议事规则.lean#L53) · [33](那曲市人民代表大会常务委员会议事规则.lean#L66) · [34](那曲市人民代表大会常务委员会议事规则.lean#L84) · [第 35 条 · 义务](行为规范001.lean#L12) · [第 36 条 · 可选决策程序](条文补录3101.lean#L68) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 38 条 · 过半数](条文补录101.lean#L29) · [第 39 条 · 可选行为记录](条文补录9901.lean#L31) · [40](那曲市人民代表大会常务委员会议事规则.lean#L97) · [第 41 条 · 决定审批主体](条文补录2201.lean#L25) · [第 42 条 · 办理管理主体](条文补录2201.lean#L38) · [第 43 条 · 办理管理主体](条文补录2201.lean#L51) · [第 44 条 · 公示公开要求](条文补录2401.lean#L24) · [第 45 条 · 决定审批主体](条文补录2201.lean#L64) · [第 46 条 · 何时开始施行](条文补录14401.lean#L14) |
| [那曲市制定地方性法规条例](原文/那曲市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 9 条 · 并列义务](条文补录401.lean#L41) · [第 10 条 · 办理程度核对](条文补录2501.lean#L13) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 公告发布主体](条文补录2201.lean#L77) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 组织实施事项](条文补录1701.lean#L12) · [第 15 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 16 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 20 条 · 清单义务适用](条文补录2001.lean#L13) · [第 21 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 22 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 条件义务](条文补录401.lean#L54) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 27 条 · 派员职责核对](条文补录2801.lean#L13) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [第 31 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 33 条 · 过半数](条文补录101.lean#L43) · [第 34 条 · 条件许可行为](条文补录901.lean#L38) · [第 35 条 · 条件义务](条文补录401.lean#L67) · [第 36 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 39 条 · 可选决策程序](条文补录3101.lean#L124) · [第 40 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 41 条 · 派员职责核对](条文补录2801.lean#L26) · [第 42 条 · 条件义务](条文补录401.lean#L80) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 44 条 · 阶段义务](条文补录501.lean#L28) · [第 45 条 · 报告报送要求](条文补录2401.lean#L37) · [46](那曲市制定地方性法规条例.lean#L13) · [第 47 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 48 条 · 议程及表决前阶段核对](条文补录5101.lean#L82) · [第 49 条 · 过半数](条文补录101.lean#L57) · [第 50 条 · 可选决策程序](条文补录3101.lean#L152) · [第 51 条 · 可选决策程序](条文补录3101.lean#L166) · [第 52 条 · 可选办理方式](条文补录3101.lean#L180) · [第 53 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 54 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 56 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 57 条 · 公示公开要求](条文补录2401.lean#L50) · [第 58 条 · 及时办理](条文补录1201.lean#L52) · [第 59 条 · 日数余量](条文补录001.lean#L14) · [第 60 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 61 条 · 主体许可行为](条文补录901.lean#L51) · [第 62 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 63 条 · 交付表决与表决记录](条文补录11601.lean#L13) · [第 64 条 · 过半数](条文补录101.lean#L70) · [第 65 条 · 地方解释的效力层级](条文补录18601.lean#L26) · [第 66 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 67 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 68 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 69 条 · 列举情形之一](条文补录301.lean#L31) · [第 70 条 · 登记备案要求](条文补录2401.lean#L63) · [第 71 条 · 条件义务](条文补录401.lean#L93) · [第 72 条 · 条件义务](条文补录401.lean#L106) · [第 73 条 · 日数余量](条文补录001.lean#L27) · [第 74 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 75 条 · 义务](行为规范001.lean#L19) · [第 76 条 · 条件义务](条文补录401.lean#L119) · [第 77 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 78 条 · 何时开始施行](条文补录14201.lean#L14) |
| [那曲市市容和环境卫生管理条例](原文/那曲市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d) | 62 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [3](那曲市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 加强工作](条文补录1701.lean#L25) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 11 条 · 分项义务](条文补录301.lean#L51) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [13](那曲市市容和环境卫生管理条例.lean#L24) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 15 条 · 普遍禁止](条文补录701.lean#L14) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [17](那曲市市容和环境卫生管理条例.lean#L68) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 19 条 · 清单义务适用](条文补录2001.lean#L27) · [第 20 条 · 分项禁止](条文补录301.lean#L71) · [第 21 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 禁止](行为规范001.lean#L26) · [第 23 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L31) · [第 26 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 27 条 · 标准规范核对](条文补录1401.lean#L13) · [第 28 条 · 及时办理](条文补录1201.lean#L65) · [第 29 条 · 鼓励事项](条文补录1501.lean#L12) · [30](那曲市市容和环境卫生管理条例.lean#L82) · [第 31 条 · 层级履行核对](条文补录4701.lean#L28) · [第 32 条 · 层级履行核对](条文补录4701.lean#L43) · [第 33 条 · 义务](行为规范001.lean#L30) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 35 条 · 义务](行为规范001.lean#L34) · [第 36 条 · 分句条件义务](条文补录601.lean#L27) · [第 37 条 · 办理程度核对](条文补录2501.lean#L52) · [第 38 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 39 条 · 禁止行为](条文补录001.lean#L41) · [第 40 条 · 村居委员会职责](条文补录701.lean#L27) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 42 条 · 并列三项任务](条文补录1101.lean#L13) · [第 43 条 · 义务](行为规范001.lean#L38) · [第 44 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 45 条 · 条件义务](条文补录401.lean#L132) · [第 46 条 · 并列两项任务](条文补录1101.lean#L26) · [第 47 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 48 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 49 条 · 工作日数余量](条文补录001.lean#L61) · [第 50 条 · 义务与禁止](条文补录601.lean#L53) · [第 51 条 · 分句条件义务](条文补录601.lean#L66) · [第 52 条 · 罚款上限](条文补录101.lean#L83) · [第 53 条 · 罚款区间](条文补录001.lean#L75) · [第 54 条 · 罚款上限](条文补录101.lean#L102) · [第 55 条 · 罚款上限](条文补录101.lean#L113) · [第 56 条 · 罚款区间](数值规则.lean#L11) · [第 57 条 · 罚款区间](条文补录001.lean#L88) · [58](那曲市市容和环境卫生管理条例.lean#L104) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L26) · [61](那曲市市容和环境卫生管理条例.lean#L126) · [第 62 条 · 何时开始施行](条文补录001.lean#L101) |
| [那曲市文明行为促进条例](原文/那曲市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 8 条 · 清单义务适用](条文补录2001.lean#L41) · [9](那曲市文明行为促进条例.lean#L11) · [10](那曲市文明行为促进条例.lean#L59) · [11](那曲市文明行为促进条例.lean#L82) · [第 12 条 · 清单义务适用](条文补录2001.lean#L55) · [第 13 条 · 清单义务适用](条文补录2001.lean#L69) · [第 14 条 · 清单义务适用](条文补录2001.lean#L83) · [第 15 条 · 清单义务适用](条文补录2001.lean#L97) · [16](那曲市文明行为促进条例.lean#L133) · [第 17 条 · 按项核对政策支持](条文补录9301.lean#L29) · [18](那曲市文明行为促进条例.lean#L165) · [第 19 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 22 条 · 并列四项任务](条文补录1101.lean#L39) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 24 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L194) · [第 26 条 · 社会公开](条文补录1201.lean#L78) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 29 条 · 条件义务](条文补录401.lean#L145) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 32 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 33 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 34 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L158) · [第 36 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 37 条 · 何时开始施行](条文补录14401.lean#L31) |
| [那曲市那曲冬虫夏草保护管理条例](原文/那曲市那曲冬虫夏草保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17) | 38 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L93) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 加强工作](条文补录1701.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L45) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 并列公开核对](条文补录2301.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L49) · [第 12 条 · 义务](行为规范001.lean#L53) · [13](那曲市那曲冬虫夏草保护管理条例.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 义务](行为规范001.lean#L57) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 19 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 20 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 21 条 · 必经手续要求](条文补录3501.lean#L13) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 23 条 · 分句条件义务](条文补录601.lean#L79) · [第 24 条 · 分项禁止](条文补录301.lean#L110) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L65) · [26](那曲市那曲冬虫夏草保护管理条例.lean#L36) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 28 条 · 并列五项任务](条文补录1101.lean#L52) · [第 29 条 · 并列义务](条文补录401.lean#L171) · [第 30 条 · 逐年办理](条文补录1201.lean#L91) · [第 31 条 · 责令事项核对](条文补录2601.lean#L12) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 33 条 · 罚款上限](条文补录101.lean#L128) · [第 34 条 · 罚款区间](数值规则.lean#L24) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 36 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 37 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 38 条 · 何时开始施行](条文补录001.lean#L114) |
| [那曲市饮用水水源地保护条例](原文/那曲市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L129) · [第 3 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 5 条 · 层级履行核对](条文补录4701.lean#L73) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 8 条 · 并列三项任务](条文补录1101.lean#L65) · [第 9 条 · 并列两项任务](条文补录1101.lean#L78) · [第 10 条 · 并列行为核对](条文补录2301.lean#L26) · [第 11 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 13 条 · 结合情形核对](条文补录2701.lean#L25) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 16 条 · 禁止](行为规范001.lean#L64) · [第 17 条 · 组织实施主体](条文补录2201.lean#L90) · [第 18 条 · 禁止行为](条文补录001.lean#L127) · [第 19 条 · 分项禁止](条文补录301.lean#L145) · [第 20 条 · 分项禁止](条文补录301.lean#L169) · [第 21 条 · 并列义务](条文补录401.lean#L184) · [第 22 条 · 分项义务](条文补录301.lean#L188) · [第 23 条 · 分句条件义务](条文补录601.lean#L118) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L208) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 26 条 · 鼓励事项](条文补录1501.lean#L26) · [第 27 条 · 并列两项任务](条文补录1101.lean#L91) · [第 28 条 · 组织活动](条文补录1701.lean#L64) · [第 29 条 · 分句条件义务](条文补录601.lean#L131) · [第 30 条 · 周期办理](条文补录1201.lean#L104) · [第 31 条 · 并列义务](条文补录401.lean#L197) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 33 条 · 罚款区间](条文补录001.lean#L143) · [第 34 条 · 法律法规转致](条文补录1001.lean#L39) · [35](施行日期.lean#L1) |
