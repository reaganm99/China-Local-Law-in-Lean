# 漳州市地方性法规

[返回福建省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 520 / 520 个可计条号，其中 503 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [“漳州110”发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197a060495179f4)

索引公布日 2025-06-04，施行日 2025-08-01。

> 第一条　为了发挥“漳州110”在基层社会治理中的辐射带动作用，创新社会治理方式，提高市域社会治理现代化能力，根据有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](“漳州110”发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。发挥基层治理带动作用、创新治理方式并提升市域治理现代化能力 -/
def article1 (drivesLocalGovernance innovatesMethods improvesModernization : Bool) : Bool :=
  drivesLocalGovernance && innovatesMethods && improvesModernization

theorem purposesIncludeGovernanceInnovation (drivesLocalGovernance innovatesMethods improvesModernization : Bool)
    (h : article1 drivesLocalGovernance innovatesMethods improvesModernization = true) : innovatesMethods = true := by
  cases innovatesMethods <;> simp_all [article1, Bool.and_eq_true]

example : article1 true true true = true := by decide
example : article1 true false true = false := by decide
```

</details>

> 第三条　本条例所称“漳州110”，是指漳州市公安局设立的负责接警处警、巡逻应急的警察队伍，引领全国建立的110报警服务台和快速反应机制。

[第 3 条 · 组织设立关系 · 查看 Lean 形式化](“漳州110”发展促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织设立关系。“漳州110”所指队伍由漳州市公安局设立 -/
inductive Article3Founder where
  | municipalPublicSecurity
  | districtPublicSecurity
  | otherDepartment
  deriving DecidableEq

def article3FounderMatches (founder : Article3Founder) : Bool :=
  decide (founder = .municipalPublicSecurity)

theorem founderMustBeMunicipalPublicSecurity (founder : Article3Founder)
    (h : article3FounderMatches founder = true) :
    founder = .municipalPublicSecurity := by
  simpa [article3FounderMatches] using h

example : article3FounderMatches .municipalPublicSecurity = true := by decide
example : article3FounderMatches .districtPublicSecurity = false := by decide
```

</details>

> 第四条　“漳州110”发展促进工作应当守正创新、与时俱进，坚持以人民为中心，将忠诚为民、快速反应融入警务机制建设、对接联动协作和基层社会治理等领域，提升基层社会治理水平，构建共建共治共享的社会治理格局。

[第 4 条 · 工作原则 · 查看 Lean 形式化](“漳州110”发展促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。发展促进工作应守正创新、与时俱进、坚持以人民为中心 -/
def article4 (upholdsAndInnovates peopleCentered keepsPace : Bool) : Bool :=
  upholdsAndInnovates && peopleCentered && keepsPace

theorem principlesRequirePeopleCenteredWork (upholdsAndInnovates peopleCentered keepsPace : Bool)
    (h : article4 upholdsAndInnovates peopleCentered keepsPace = true) : peopleCentered = true := by
  cases peopleCentered <;> simp_all [article4, Bool.and_eq_true]

example : article4 true true true = true := by decide
example : article4 true false true = false := by decide
```

</details>

> 第六条　市、县（区）公安机关负责指导、协调本行政区域内“漳州110”发展促进工作。
> 发展改革、教育、民政、司法行政、财政、人力资源和社会保障、生态环境、住房和城乡建设、交通运输、文化旅游、卫生健康、应急管理、市场监督管理、信访、城市管理等部门，在各自职责范围内协同开展“漳州110”发展促进工作。

[第 6 条 · 本行政区域职责 · 查看 Lean 形式化](“漳州110”发展促进条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本行政区域职责。市县区公安机关在本行政区域承担指导和协调职责 -/
def article6 (providesGuidance coordinates withinJurisdiction : Bool) : Bool :=
  providesGuidance && coordinates && withinJurisdiction

theorem guidanceDoesNotReplaceCoordination (providesGuidance coordinates withinJurisdiction : Bool)
    (h : article6 providesGuidance coordinates withinJurisdiction = true) : coordinates = true := by
  cases coordinates <;> simp_all [article6, Bool.and_eq_true]

example : article6 true true true = true := by decide
example : article6 true false true = false := by decide
```

</details>

> 第十条　以下安全防范责任主体负责组建社会治安防控最小应急单元，参与巡控值守，对突发事件进行先期处置和应急自救：
> （一）机场、火车站、轨道交通站、汽车站、港口、码头等重点部位；
> （二）学校、医院、公园、金融机构、大型商业中心、大型体育场馆、影剧院、重点文物保护单位等重点场所；
> （三）其他需要建立最小应急单元的重点部位和重点场所，由市、县（区）人民政府明确并公布。
> 市、县（区）公安机关监督和指导本行政区域内重点部位和重点场所的社会治安防控最小应急单元建设，健全完善接警处警与最小应急单元联动的指挥调度机制，提高社会治安防控能力和应急处置水平。

[第 10 条 · 第三项行政公布程序 · 查看 Lean 形式化](“漳州110”发展促进条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项行政公布程序。其他重点部位和场所由相应人民政府明确并公布 -/
def article10 (governmentDesignated publiclyAnnounced : Bool) : Bool :=
  governmentDesignated && publiclyAnnounced

theorem designationRequiresPublication (governmentDesignated publiclyAnnounced : Bool)
    (h : article10 governmentDesignated publiclyAnnounced = true) : publiclyAnnounced = true := by
  cases publiclyAnnounced <;> simp_all [article10]

example : article10 true true  = true := by decide
example : article10 true false  = false := by decide
```

</details>

> 第十二条　鼓励和支持城乡社区建立网格员、民警（辅警、警务助理）、专门工作队伍共同参与的基层社会治理模式，健全快速反应机制，提升应急响应能力。
> 市、县（区）公安机关应当支持城乡社区建设以治保会、护村队、志愿者等为主体的巡防队伍，开展社区巡逻、治安防范、纠纷调处等工作。

[第 12 条 · 第一款社区治理参与构成 · 查看 Lean 形式化](“漳州110”发展促进条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款社区治理参与构成。鼓励网格员、民警等及专门工作队伍共同参与社区治理模式 -/
def article12 (gridWorkers policeParticipants dedicatedTeams : Bool) : Bool :=
  gridWorkers && policeParticipants && dedicatedTeams

theorem communityModelIncludesPoliceParticipants (gridWorkers policeParticipants dedicatedTeams : Bool)
    (h : article12 gridWorkers policeParticipants dedicatedTeams = true) : policeParticipants = true := by
  cases policeParticipants <;> simp_all [article12, Bool.and_eq_true]

example : article12 true true true = true := by decide
example : article12 true false true = false := by decide
```

</details>

> 第十四条　鼓励加强“漳州110”相关展览馆、品牌工作室、功能中心等文化阵地建设，强化阵地管理和活化利用。

[第 14 条 · 文化阵地建设 · 查看 Lean 形式化](“漳州110”发展促进条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化阵地建设。鼓励建设文化阵地并强化管理和活化利用 -/
def article14 (developsSites promotesActiveUse improvesManagement : Bool) : Bool :=
  developsSites && promotesActiveUse && improvesManagement

theorem culturalSiteProgramIncludesActiveUse (developsSites promotesActiveUse improvesManagement : Bool)
    (h : article14 developsSites promotesActiveUse improvesManagement = true) : promotesActiveUse = true := by
  cases promotesActiveUse <;> simp_all [article14, Bool.and_eq_true]

example : article14 true true true = true := by decide
example : article14 true false true = false := by decide
```

</details>

> 第十五条　鼓励中小学校结合课堂教学、主题班会、国旗下讲话等形式，组织开展学习“漳州110”相关活动。
> 支持高等院校、科研机构梳理和挖掘“漳州110”历史价值和时代内涵，开展理论研究，加快优秀研究成果转化运用。

[第 15 条 · 第一款中小学学习活动 · 查看 Lean 形式化](“漳州110”发展促进条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款中小学学习活动。鼓励中小学校组织相关学习活动 -/
def article15 (primaryOrSecondarySchool relevantLearning : Bool) : Bool :=
  primaryOrSecondarySchool && relevantLearning

theorem schoolProgramRequiresRelevantLearning (primaryOrSecondarySchool relevantLearning : Bool)
    (h : article15 primaryOrSecondarySchool relevantLearning = true) : relevantLearning = true := by
  cases relevantLearning <;> simp_all [article15]

example : article15 true true  = true := by decide
example : article15 true false  = false := by decide
```

</details>

> 第十六条　鼓励报刊、广播、电视、互联网等媒体通过新闻报道、专题专栏等方式，宣传推广“漳州110”发展促进工作。

[第 16 条 · 媒体宣传推广 · 查看 Lean 形式化](“漳州110”发展促进条例.lean#L145)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体宣传推广。鼓励媒体通过新闻报道、专题专栏等方式宣传推广发展促进工作 -/
def article16 (mediaOutlet promotesDevelopmentWork : Bool) : Bool :=
  mediaOutlet && promotesDevelopmentWork

theorem mediaProgramConcernsPromotionWork (mediaOutlet promotesDevelopmentWork : Bool)
    (h : article16 mediaOutlet promotesDevelopmentWork = true) : promotesDevelopmentWork = true := by
  cases promotesDevelopmentWork <;> simp_all [article16]

example : article16 true true  = true := by decide
example : article16 true false  = false := by decide
```

</details>

> 第十七条　本条例关于县（区）人民政府职责的规定，适用于市属开发区（投资区）管理委员会。

[第 17 条 · 开发区和投资区 · 查看 Lean 形式化](“漳州110”发展促进条例.lean#L160)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区和投资区。有关县区人民政府职责的规定适用于市属开发区或投资区管委会 -/
def article17 (municipalZoneCommittee countyGovernmentDuty : Bool) : Bool :=
  municipalZoneCommittee && countyGovernmentDuty

theorem extensionConcernsCountyGovernmentDuties (municipalZoneCommittee countyGovernmentDuty : Bool)
    (h : article17 municipalZoneCommittee countyGovernmentDuty = true) : countyGovernmentDuty = true := by
  cases countyGovernmentDuty <;> simp_all [article17]

example : article17 true true  = true := by decide
example : article17 true false  = false := by decide
```

</details>

### [漳州古城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十六条　漳州古城核心保护范围内倡导步行为主的慢行交通，对机动车、非机动车通行进行必要管控，适度禁行或者限行。

[第 16 条 · 古城核心保护范围内慢行交通 · 查看 Lean 形式化](漳州古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城核心保护范围内慢行交通。核心区倡导步行，对机动车和非机动车实行必要管控，适度采取禁行或限行 -/
inductive TravelMode where
  | pedestrian | motorVehicle | nonMotorVehicle

def walkingEncouraged (inCoreArea : Bool) (mode : TravelMode) : Bool :=
  match mode with
  | .pedestrian => inCoreArea
  | _ => false

def subjectToPassageControl (inCoreArea : Bool) (mode : TravelMode) : Bool :=
  match mode with
  | .motorVehicle | .nonMotorVehicle => inCoreArea
  | .pedestrian => false

inductive PassageMeasure where
  | prohibition | restriction

def measureWithinArticle (inCoreArea necessary proportionate : Bool)
    (mode : TravelMode) (measure : PassageMeasure) : Bool :=
  match measure with
  | .prohibition | .restriction =>
    subjectToPassageControl inCoreArea mode && necessary && proportionate

theorem bothVehicleModesSubjectToControl :
    subjectToPassageControl true .motorVehicle = true ∧
    subjectToPassageControl true .nonMotorVehicle = true := by decide

example : walkingEncouraged true .pedestrian = true := by decide
example : measureWithinArticle true true true .motorVehicle .restriction = true := by decide
example : measureWithinArticle true true false .nonMotorVehicle .prohibition = false := by decide
```

</details>

### [漳州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a)

按索引 2025-04-01 公布版本，2025-04-01 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当将法规草案在漳州人大网或者本市的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](漳州市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [漳州市农用地土壤污染防治办法](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第六条　发挥供销合作社农用物资流通主渠道作用，引导农民通过供销合作社购买农用物资。

[第 6 条 · 供销合作社流通 · 查看 Lean 形式化](漳州市农用地土壤污染防治办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供销合作社流通。发挥供销合作社流通主渠道作用并引导农民通过该渠道购买 -/
def article6 (usesCooperativeAsMainChannel guidesFarmersToBuyThroughCooperatives : Bool) : Bool :=
  usesCooperativeAsMainChannel && guidesFarmersToBuyThroughCooperatives

theorem circulationProgramIncludesPurchasingGuidance (usesCooperativeAsMainChannel guidesFarmersToBuyThroughCooperatives : Bool)
    (h : article6 usesCooperativeAsMainChannel guidesFarmersToBuyThroughCooperatives = true) : guidesFarmersToBuyThroughCooperatives = true := by
  cases guidesFarmersToBuyThroughCooperatives <;> simp_all [article6]

example : article6 true true  = true := by decide
example : article6 true false  = false := by decide
```

</details>

> 第十五条　禁止向农用地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等。

[第 15 条 · 超标污水污泥禁排 · 查看 Lean 形式化](漳州市农用地土壤污染防治办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超标污水污泥禁排。禁止向农用地排放污染物含量超标的污水污泥 -/
def article15 (toAgriculturalLand pollutantsExceedLimit isWastewaterOrSludge : Bool) : Bool :=
  toAgriculturalLand && pollutantsExceedLimit && isWastewaterOrSludge

theorem dischargeBanRequiresExcessPollutants (toAgriculturalLand pollutantsExceedLimit isWastewaterOrSludge : Bool)
    (h : article15 toAgriculturalLand pollutantsExceedLimit isWastewaterOrSludge = true) : pollutantsExceedLimit = true := by
  cases pollutantsExceedLimit <;> simp_all [article15, Bool.and_eq_true]

example : article15 true true true = true := by decide
example : article15 true false true = false := by decide
```

</details>

> 第二十条　农用地土壤修复活动应当优先采取不影响农业生产、不降低土壤生产功能的生物修复措施，阻断或者减少污染物在生态环境中的迁移转化和进入农作物食用部分，防止生态环境和农产品污染。

[第 20 条 · 修复措施优先条件 · 查看 Lean 形式化](漳州市农用地土壤污染防治办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修复措施优先条件。优先措施须不影响农业生产且不降低土壤生产功能 -/
def article20 (agriculturalProductionUnaffected soilProductiveFunctionPreserved : Bool) : Bool :=
  agriculturalProductionUnaffected && soilProductiveFunctionPreserved

theorem priorityProductionCriteriaRequireSoilFunction (agriculturalProductionUnaffected soilProductiveFunctionPreserved : Bool)
    (h : article20 agriculturalProductionUnaffected soilProductiveFunctionPreserved = true) : soilProductiveFunctionPreserved = true := by
  cases soilProductiveFunctionPreserved <;> simp_all [article20]

example : article20 true true  = true := by decide
example : article20 true false  = false := by decide
```

</details>

> 第二十七条　本办法关于县（区）人民政府职责的规定，适用于市属开发区（投资区）管理委员会。

[第 27 条 · 开发区和投资区 · 查看 Lean 形式化](漳州市农用地土壤污染防治办法.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区和投资区。有关县区人民政府职责的规定适用于市属开发区或投资区管委会 -/
def article27 (municipalZoneCommittee countyGovernmentDuty : Bool) : Bool :=
  municipalZoneCommittee && countyGovernmentDuty

theorem extensionConcernsCountyGovernmentDuties (municipalZoneCommittee countyGovernmentDuty : Bool)
    (h : article27 municipalZoneCommittee countyGovernmentDuty = true) : countyGovernmentDuty = true := by
  cases countyGovernmentDuty <;> simp_all [article27]

example : article27 true true  = true := by decide
example : article27 true false  = false := by decide
```

</details>

> 第二十八条　本办法自2023年10月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](漳州市农用地土壤污染防治办法.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以原文规定的施行日为起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article28Started (dateCode : Nat) : Bool :=
  decide (20231001 ≤ dateCode)

theorem originalCommencementBoundary :
    article28Started 20231001 = true ∧ article28Started 20230930 = false := by decide

example : article28Started 20231001 = true := by decide
example : article28Started 20230930 = false := by decide
```

</details>

### [漳州市城市公共停车管理规定](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第六条　市、县（市）城乡规划主管部门应当会同同级公安机关交通管理、发展和改革、住房和城乡建设、交通运输等部门，根据城市总体规划、城市综合交通规划，结合城市建设发展和道路交通安全管理的需要，编制城市公共停车设施专项规划，经同级人民政府批准后实施。

[第 6 条 · 专项规划的编制和实施条件 · 查看 Lean 形式化](漳州市城市公共停车管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划的编制和实施条件。城乡规划主管部门会同所列同级部门编制专项规划，依据总体规划和综合交通规划并结合城市发展与道路交通安全需要，经同级政府批准后实施。 -/
def parkingPlanReady (jointlyPrepared basedOnPlans addressedNeeds approvedByPeerGovernment : Bool) :
    Prop :=
  jointlyPrepared = true ∧ basedOnPlans = true ∧ addressedNeeds = true ∧
    approvedByPeerGovernment = true

theorem approvalNeededForImplementation (j b n a : Bool)
    (ready : parkingPlanReady j b n a) : a = true := ready.2.2.2

example : parkingPlanReady true true true true := by unfold parkingPlanReady; decide
example : ¬ parkingPlanReady true true true false := by unfold parkingPlanReady; decide
```

</details>

> 第十三条　停车设施经营管理者应当遵守下列规定：
> （一）在停车设施出入口公示机动车停放规则、收费依据、收费标准和监督电话；
> （二）维护停车设施内机动车停放秩序和行驶秩序，保持停车设施环境整洁，秩序良好；
> （三）按照国家标准和设计规范设置消防、监控等相关设备，并确保其完整和正常运行；
> （四）定期清理场内机动车，发现长期停放的或者可疑的机动车，应当及时向公安机关报告，并配合公安机关调查处理;
> （五）法律法规规定的其他职责。

[第 13 条 · 第一项出入口公示义务 · 查看 Lean 形式化](漳州市城市公共停车管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项出入口公示义务。停车设施经营管理者在出入口公示停放规则、收费依据、收费标准和监督电话。 -/
def parkingEntranceDisclosure (atEntrances rules feeBasis feeRates oversightPhone : Bool) : Prop :=
  atEntrances = true ∧ rules = true ∧ feeBasis = true ∧ feeRates = true ∧ oversightPhone = true

theorem missingFeeBasisFails (e r b f p : Bool) (missing : b = false) :
    ¬ parkingEntranceDisclosure e r b f p := by
  intro compliant
  have posted := compliant.2.2.1
  rw [missing] at posted
  cases posted

example : parkingEntranceDisclosure true true true true true := by
  unfold parkingEntranceDisclosure
  decide
example : ¬ parkingEntranceDisclosure true true false true true := by
  unfold parkingEntranceDisclosure
  decide
```

</details>

### [漳州市城市文明养犬若干规定](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2)

索引公布日 2025-06-04，施行日 2025-10-01。

> 第三条　市、县（区）人民政府应当加强对城市养犬管理工作的领导，建立养犬管理工作协调机制，并将养犬管理工作经费纳入财政预算。
> 城市管理部门是养犬管理工作的主管部门，负责养犬登记和收容遗弃犬、无主犬，查处养犬相关违法行为。
> 公安机关负责查处犬吠扰民、犬只伤人等侵犯他人权益和影响社会治安的行为。
> 农业农村部门负责犬只免疫、检疫、诊疗以及死亡犬只无害化处理等防疫活动的监督管理。
> 财政、卫生健康、市场监督管理等其他有关部门按照各自职责做好养犬管理相关工作。

[第 3 条 · 第一款政府统筹 · 查看 Lean 形式化](漳州市城市文明养犬若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款政府统筹。市县区政府应建立协调机制并将管理经费纳入财政预算 -/
def article3 (hasCoordinationMechanism budgetIncludesCosts : Bool) : Bool :=
  hasCoordinationMechanism && budgetIncludesCosts

theorem coordinationRequiresBudgetProvision (hasCoordinationMechanism budgetIncludesCosts : Bool)
    (h : article3 hasCoordinationMechanism budgetIncludesCosts = true) : budgetIncludesCosts = true := by
  cases budgetIncludesCosts <;> simp_all [article3]

example : article3 true true  = true := by decide
example : article3 true false  = false := by decide
```

</details>

> 第四条　城市管理部门会同公安、农业农村等部门，建立养犬管理服务信息系统，实行免疫、登记、无害化处理和监管信息共享，接受处理群众投诉、举报。

[第 4 条 · 管理服务与投诉举报 · 查看 Lean 形式化](漳州市城市文明养犬若干规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理服务与投诉举报。建立养犬管理服务信息系统并接受处理投诉举报 -/
def article4 (serviceSystemEstablished handlesComplaintsAndReports : Bool) : Bool :=
  serviceSystemEstablished && handlesComplaintsAndReports

theorem serviceIncludesComplaintHandling (serviceSystemEstablished handlesComplaintsAndReports : Bool)
    (h : article4 serviceSystemEstablished handlesComplaintsAndReports = true) : handlesComplaintsAndReports = true := by
  cases handlesComplaintsAndReports <;> simp_all [article4]

example : article4 true true  = true := by decide
example : article4 true false  = false := by decide
```

</details>

> 第十条　禁止携带犬只出入国家机关、中小学校、幼儿园、托儿所、儿童活动场所、公共交通工具、候车（船、机）厅、医疗机构、博物馆、图书馆、文化馆、科技馆、体育馆、展览馆等公共场所，残疾人携带的导盲犬、导听犬、辅助犬除外。
> 除前款规定禁止携带犬只出入的场所外，其他单位、组织可以自行确定允许、限制或者禁止携带犬只进入本单位、组织经营管理的场所，并在显著位置明示。

[第 10 条 · 第二款其他经营管理场所 · 查看 Lean 形式化](漳州市城市文明养犬若干规定.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款其他经营管理场所。其他场所由经营管理单位或组织自行确定规则，并在显著位置明示 -/
def article10 (outsideStatutoryBan conspicuouslyPosted operatorDetermined : Bool) : Bool :=
  outsideStatutoryBan && conspicuouslyPosted && operatorDetermined

theorem venuePolicyRequiresVisibleNotice (outsideStatutoryBan conspicuouslyPosted operatorDetermined : Bool)
    (h : article10 outsideStatutoryBan conspicuouslyPosted operatorDetermined = true) : conspicuouslyPosted = true := by
  cases conspicuouslyPosted <;> simp_all [article10, Bool.and_eq_true]

example : article10 true true true = true := by decide
example : article10 true false true = false := by decide
```

</details>

> 第十四条　市属各开发区（投资区）可根据本地实际情况，参照适用本规定。

[第 14 条 · 开发区和投资区 · 查看 Lean 形式化](漳州市城市文明养犬若干规定.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区和投资区。市属开发区或投资区可根据本地实际参照适用 -/
def article14 (municipalZone takesLocalConditionsIntoAccount : Bool) : Bool :=
  municipalZone && takesLocalConditionsIntoAccount

theorem referenceApplicationConsidersLocalConditions (municipalZone takesLocalConditionsIntoAccount : Bool)
    (h : article14 municipalZone takesLocalConditionsIntoAccount = true) : takesLocalConditionsIntoAccount = true := by
  cases takesLocalConditionsIntoAccount <;> simp_all [article14]

example : article14 true true  = true := by decide
example : article14 true false  = false := by decide
```

</details>

> 第十五条　本规定自2025年10月1日起施行。

[第 15 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [漳州市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三十九条　本条例关于县（区）人民政府职责的规定，依法适用于漳州招商局经济技术开发区管理委员会、漳州市常山华侨经济开发区管理委员会、福建漳州古雷港经济开发区管理委员会、漳州台商投资区管理委员会、漳州高新技术产业开发区管理委员会。

[第 39 条 · 本条例关于县（区）人民政府职责的规定 · 查看 Lean 形式化](漳州市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条例关于县（区）人民政府职责的规定。五个列名管理委员会依法适用本条例关于县（区）人民政府职责的规定 -/
inductive ManagementCommittee where
  | chinaMerchantsEconomicTechnologicalDevelopmentZone
  | changshanOverseasChineseEconomicDevelopmentZone
  | guleiPortEconomicDevelopmentZone
  | taiwaneseInvestmentZone
  | highTechIndustrialDevelopmentZone
  | other

def countyDutyProvisionApplies (committee : ManagementCommittee)
    (isCountyOrDistrictGovernmentDuty lawfulApplicability : Bool) : Bool :=
  match committee with
  | .other => false
  | .chinaMerchantsEconomicTechnologicalDevelopmentZone
  | .changshanOverseasChineseEconomicDevelopmentZone
  | .guleiPortEconomicDevelopmentZone
  | .taiwaneseInvestmentZone
  | .highTechIndustrialDevelopmentZone =>
    isCountyOrDistrictGovernmentDuty && lawfulApplicability

theorem listedCommitteesReceiveCountyDuties (committee : ManagementCommittee)
    (listed : committee ≠ .other) :
    countyDutyProvisionApplies committee true true = true := by
  cases committee
  all_goals first | rfl | exact False.elim (listed rfl)

example : countyDutyProvisionApplies .taiwaneseInvestmentZone true true = true := by decide
example : countyDutyProvisionApplies .other true true = false := by decide
example : countyDutyProvisionApplies .highTechIndustrialDevelopmentZone false true = false := by decide
example : countyDutyProvisionApplies .guleiPortEconomicDevelopmentZone true false = false := by decide
```

</details>

### [漳州市市区内河管理规定](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第九条　市区内河管理实行河（湖）长制，落实市区内河管理保护地方主体责任，建立健全部门联动综合治理长效机制。

[第 9 条 · 市区内河管理机制 · 查看 Lean 形式化](漳州市市区内河管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区内河管理机制。实行河（湖）长制，落实地方主体责任并建立健全部门联动综合治理长效机制 -/
def urbanRiverManagement (riverOrLakeChiefSystem localPrimaryResponsibility
    permanentJointGovernance : Bool) : Bool :=
  riverOrLakeChiefSystem && localPrimaryResponsibility && permanentJointGovernance

theorem coordinationMechanismRequired :
    urbanRiverManagement true true false = false := by decide

example : urbanRiverManagement true true true = true := by decide
example : urbanRiverManagement true false true = false := by decide
```

</details>

### [漳州市市容和环境卫生“门前三包”责任区管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十五条　县（区）人民政府确定的城市管理主管部门应当加强对责任人落实市容和环境卫生“门前三包”责任区管理情况的监督检查，及时处置违反市容和环境卫生“门前三包”责任区管理规定的行为。
> 县（区）人民政府确定的城市管理主管部门应当每季度会同街道办事处、镇人民政府，对责任人落实市容和环境卫生“门前三包”责任区管理情况进行监督检查。

[第 15 条 · 第二款季度会同检查 · 查看 Lean 形式化](漳州市市容和环境卫生“门前三包”责任区管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款季度会同检查。县（区）政府确定的城市管理主管部门每季度会同街道办事处、镇人民政府检查责任落实情况。 -/
def quarterlyInspection (withSubdistrict withTown checkedThisQuarter : Bool) : Prop :=
  withSubdistrict = true ∧ withTown = true ∧ checkedThisQuarter = true

theorem jointQuarterlyInspection (s t c : Bool)
    (hs : s = true) (ht : t = true) (hc : c = true) :
    quarterlyInspection s t c := ⟨hs, ht, hc⟩

example : quarterlyInspection true true true := by unfold quarterlyInspection; decide
example : ¬ quarterlyInspection true false true := by unfold quarterlyInspection; decide
```

</details>

> 第十六条　市、县（区）人民政府应当建立市容和环境卫生“门前三包”责任区管理实施情况考评制度，考评结果纳入绩效考核内容，对落实市容和环境卫生“门前三包”责任成绩突出的单位和个人给予奖励。

[第 16 条 · 成绩突出者的奖励 · 查看 Lean 形式化](漳州市市容和环境卫生“门前三包”责任区管理若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成绩突出者的奖励。市、县（区）人民政府对责任落实成绩突出的单位和个人给予奖励。 -/
def rewardRequirement (outstanding rewarded : Bool) : Prop :=
  outstanding = true → rewarded = true

theorem outstandingUnrewarded (outstanding rewarded : Bool)
    (ho : outstanding = true) (hr : rewarded = false) :
    ¬ rewardRequirement outstanding rewarded := by
  intro compliant
  have awarded := compliant ho
  rw [hr] at awarded
  cases awarded

example : rewardRequirement true true := by unfold rewardRequirement; decide
example : ¬ rewardRequirement true false := by unfold rewardRequirement; decide
```

</details>

### [漳州市建筑垃圾管理办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十四条　不需要办理施工许可证的工程产生建筑垃圾，可不申请建筑垃圾处置核准，但应当按照有关规定隔离作业和投放建筑垃圾，并在施工结束后二十四小时内清理完毕，防止建筑垃圾扩散污染周围环境。

[第 14 条 · 免施工许可证工程的处置核准例外 · 查看 Lean 形式化](漳州市建筑垃圾管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免施工许可证工程的处置核准例外。无需办理施工许可证的工程可以免申请处置核准，仍须按规定隔离作业和投放并在完工后二十四小时内清理完毕，防止扩散污染。 -/
def permitFreeDisposal (requiresConstructionPermit : Bool) : Prop :=
  requiresConstructionPermit = false

def permitFreeWorkRequirements (isolated depositedLawfully preventedPollution : Bool)
    (cleanupHours : Nat) : Prop :=
  isolated = true ∧ depositedLawfully = true ∧ preventedPollution = true ∧ cleanupHours ≤ 24

theorem lateCleanupFails (i d p : Bool) (hours : Nat) (late : 24 < hours) :
    ¬ permitFreeWorkRequirements i d p hours :=
  fun compliant => Nat.not_lt_of_ge compliant.2.2.2 late

example : permitFreeDisposal false ∧ permitFreeWorkRequirements true true true 24 := by
  unfold permitFreeDisposal permitFreeWorkRequirements
  decide
example : ¬ permitFreeWorkRequirements true true true 25 := by
  unfold permitFreeWorkRequirements
  decide
```

</details>

> 第十五条　因抢险、救灾等紧急情况需要投放建筑垃圾的，可不申请建筑垃圾处置核准，但建设单位或者施工单位应当在险情、灾情消除后及时将建筑垃圾清理完毕并报市人民政府城市管理主管部门备案。

[第 15 条 · 紧急投放的核准例外及事后义务 · 查看 Lean 形式化](漳州市建筑垃圾管理办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急投放的核准例外及事后义务。因抢险救灾等紧急情况需要投放时可免申请处置核准。险情或灾情消除后，建设单位或施工单位须及时清理完毕并向市城市管理主管部门备案。 -/
def emergencyApprovalExemption (necessaryEmergencyDeposit : Bool) : Prop :=
  necessaryEmergencyDeposit = true

def emergencyAftercare (emergencyEnded clearedPromptly filedWithCityDepartment : Bool) : Prop :=
  emergencyEnded = true → clearedPromptly = true ∧ filedWithCityDepartment = true

theorem cleanupStillRequiresFiling (ended cleared filed : Bool)
    (hend : ended = true) (compliant : emergencyAftercare ended cleared filed) :
    filed = true := (compliant hend).2

example : emergencyApprovalExemption true ∧ emergencyAftercare true true true := by
  unfold emergencyApprovalExemption emergencyAftercare
  decide
example : ¬ emergencyAftercare true true false := by unfold emergencyAftercare; decide
```

</details>

### [漳州市户外广告和招牌设置管理办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三十五条　本办法规定的依法强制拆除的费用按照成本合理确定，由设置人承担。

[第 35 条 · 本办法规定的依法强制拆除费用 · 查看 Lean 形式化](漳州市户外广告和招牌设置管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本办法规定的依法强制拆除费用。费用按成本合理确定并由设置人承担 -/
def removalFeeAllowed (coveredByMeasure lawfulCompulsoryRemoval
    setReasonablyBasedOnCost borneByInstaller : Bool) : Bool :=
  coveredByMeasure && lawfulCompulsoryRemoval &&
    setReasonablyBasedOnCost && borneByInstaller

theorem coveredRemovalFeeRule (costBased installerPays : Bool) :
    removalFeeAllowed true true costBased installerPays =
      (costBased && installerPays) := by
  rfl

example : removalFeeAllowed true true true true = true := by decide
example : removalFeeAllowed true true false true = false := by decide
example : removalFeeAllowed true true true false = false := by decide
example : removalFeeAllowed true false true true = false := by decide
example : removalFeeAllowed false true true true = false := by decide
```

</details>

### [漳州市政务服务条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a)

索引公布日 2022-11-29，施行日 2023-01-01。

> 第十五条　探索推进一业一证审批模式改革，除法律、法规另有规定外，将一个行业准入涉及的多张许可证整合为一张行业综合许可证，并由市、县（区）人民政府确定一个部门发放。

[第 15 条 · 一业一证审批模式改革中涉及多张许可证的行业准入 · 查看 Lean 形式化](漳州市政务服务条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一业一证审批模式改革中涉及多张许可证的行业准入。无另行法律或法规规定时，探索将多张许可证整合为一张行业综合许可证，并由市或县（区）人民政府确定一个发放部门。 -/
inductive DesignatingGovernment where
  | city
  | countyOrDistrict
  deriving DecidableEq

def integratedIssuancePlan (entryLicenses : Nat) (otherLaw otherRegulation : Bool)
    (government : DesignatingGovernment) : Option (Nat × Nat × DesignatingGovernment) :=
  if 1 < entryLicenses && !otherLaw && !otherRegulation then
    some (1, 1, government)
  else
    none

theorem reform_eligible_without_other_provisions (entryLicenses : Nat)
    (government : DesignatingGovernment) (h : 1 < entryLicenses) :
    integratedIssuancePlan entryLicenses false false government = some (1, 1, government) := by
  simp [integratedIssuancePlan, h]

example : integratedIssuancePlan 2 false false .city = some (1, 1, .city) := by decide
example : integratedIssuancePlan 4 false false .countyOrDistrict =
    some (1, 1, .countyOrDistrict) := by decide
example : integratedIssuancePlan 1 false false .city = none := by decide
example : integratedIssuancePlan 2 true false .city = none := by decide
example : integratedIssuancePlan 2 false true .countyOrDistrict = none := by decide
```

</details>

> 第十六条　乡（镇、街道）便民服务中心提供就近集中办理劳动就业、社会救助、计划生育、社会福利、医疗保障、养老服务、涉农补贴、户籍管理、市场管理、农村村民住宅建设等与群众生产生活密切相关的政务服务事项，具备条件的可以由村（居）便民服务站代办。

[第 16 条 · 第十六条代办规则 · 查看 Lean 形式化](漳州市政务服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条代办规则。代办限于与群众生产生活密切相关且具备代办条件的政务服务事项 -/
def article16_stationMayHandle (closelyRelatedService handlingConditionsMet : Bool) : Bool :=
  closelyRelatedService && handlingConditionsMet

theorem article16_noHandlingWithoutConditions (closelyRelatedService : Bool) :
    article16_stationMayHandle closelyRelatedService false = false := by
  simp [article16_stationMayHandle]

example : article16_stationMayHandle true true = true := by decide
example : article16_stationMayHandle true false = false := by decide
example : article16_stationMayHandle false true = false := by decide
```

</details>

> 第十七条　政务服务中心应当结合实际，为申请人提供以下便利服务：
> （一）为军人、老弱病残孕等群体优先提供绿色通道服务；
> （二）对确实行动不便的群众，提供上门服务；
> （三）合理提供错时、延时、预约和节假日等服务。

[第 17 条 · 第十七条第一、二项 · 查看 Lean 形式化](漳州市政务服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条第一、二项。政务服务中心结合实际对相关群体优先提供绿色通道，对确实行动不便的申请人提供上门服务 -/
def article17_convenienceServices
    (applicant priorityGroup genuinelyMobilityImpaired : Bool) : Bool × Bool :=
  (applicant && priorityGroup, applicant && genuinelyMobilityImpaired)

theorem article17_bothServices (priorityGroup genuinelyMobilityImpaired : Bool)
    (hPriority : priorityGroup = true) (hMobility : genuinelyMobilityImpaired = true) :
    article17_convenienceServices true priorityGroup genuinelyMobilityImpaired = (true, true) := by
  simp [article17_convenienceServices, hPriority, hMobility]

example : article17_convenienceServices true true true = (true, true) := by decide
example : article17_convenienceServices true true false = (true, false) := by decide
example : article17_convenienceServices false true true = (false, false) := by decide
```

</details>

### [漳州市海域养殖污染防治办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十六条　本办法关于县级人民政府职责的规定，适用于市属开发区（投资区）管理委员会。

[第 26 条 · 县级人民政府职责的适用范围 · 查看 Lean 形式化](漳州市海域养殖污染防治办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级人民政府职责的适用范围。县级人民政府职责规定适用于市属开发区或投资区管理委员会 -/
inductive ZoneType where
  | development | investment | other

def countyDutyExtension (underMunicipality managementCommittee : Bool) (zone : ZoneType) : Bool :=
  match zone with
  | .development | .investment => underMunicipality && managementCommittee
  | .other => false

theorem municipalInvestmentZoneCommitteeCovered :
    countyDutyExtension true true .investment = true := by decide

example : countyDutyExtension true true .development = true := by decide
example : countyDutyExtension false true .development = false := by decide
```

</details>

### [漳州市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754)

索引公布日 2024-09-29，施行日 2025-01-01。

> 第二十条　禁止实施下列危害行为：
> （一）向海绵城市设施倾倒生活垃圾、建筑垃圾等易堵塞物；
> （二）向海绵城市设施排放、倾倒有毒有害、易燃易爆、腐蚀性废液和废渣；
> （三）损毁、穿凿或者擅自拆卸、移动、占压海绵城市设施；
> （四）将污水排入雨水管道、城区河道、明沟、暗渠等海绵城市设施；
> （五）破坏或者擅自移动海绵城市设施警示标识；
> （六）其他危害海绵城市设施的行为。

[第 20 条 · 第二十条第三、五项所列设施及标识行为 · 查看 Lean 形式化](漳州市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条第三、五项所列设施及标识行为。禁止损毁、穿凿设施及破坏警示标识，拆卸、移动、占压设施或移动标识则涉及是否擅自实施 -/
inductive Article20FacilityAct where
  | damage
  | pierce
  | dismantle
  | moveFacility
  | occupyFacility
  | damageWarningSign
  | moveWarningSign

def article20_prohibitedFacilityAct (act : Article20FacilityAct) (authorized : Bool) : Bool :=
  match act with
  | .damage | .pierce | .damageWarningSign => true
  | .dismantle | .moveFacility | .occupyFacility | .moveWarningSign => !authorized

theorem article20_damageProhibitedRegardlessOfAuthorization (authorized : Bool) :
    article20_prohibitedFacilityAct .damage authorized = true ∧
    article20_prohibitedFacilityAct .damageWarningSign authorized = true :=
  ⟨rfl, rfl⟩

example : article20_prohibitedFacilityAct .moveWarningSign false = true := by decide
example : article20_prohibitedFacilityAct .moveWarningSign true = false := by decide
example : article20_prohibitedFacilityAct .damage true = true := by decide
```

</details>

> 第二十九条　本条例关于县（区）人民政府的职责，适用于各市属开发区（投资区）管理委员会。

[第 29 条 · 海绵城市建设管理条例所规定的县（区）人民政府职责 · 查看 Lean 形式化](漳州市海绵城市建设管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市建设管理条例所规定的县（区）人民政府职责。将上述职责适用于各市属开发区和投资区管理委员会。 -/
inductive Body where
  | countyOrDistrictGovernment
  | developmentZoneCommittee (municipal : Bool)
  | investmentZoneCommittee (municipal : Bool)
  | other

def countyDutyApplies (isDutyUnderThisOrdinance : Bool) (body : Body) : Bool :=
  isDutyUnderThisOrdinance &&
    match body with
    | .countyOrDistrictGovernment => true
    | .developmentZoneCommittee municipal => municipal
    | .investmentZoneCommittee municipal => municipal
    | .other => false

theorem city_zone_committees_share_county_duties (isDutyUnderThisOrdinance : Bool) :
    countyDutyApplies isDutyUnderThisOrdinance (.developmentZoneCommittee true) =
      countyDutyApplies isDutyUnderThisOrdinance .countyOrDistrictGovernment ∧
    countyDutyApplies isDutyUnderThisOrdinance (.investmentZoneCommittee true) =
      countyDutyApplies isDutyUnderThisOrdinance .countyOrDistrictGovernment := by
  exact ⟨rfl, rfl⟩

example : countyDutyApplies true (.developmentZoneCommittee true) = true := by decide
example : countyDutyApplies true (.investmentZoneCommittee true) = true := by decide
example : countyDutyApplies true (.developmentZoneCommittee false) = false := by decide
example : countyDutyApplies false (.investmentZoneCommittee true) = false := by decide
```

</details>

### [漳州市生活垃圾管理办法](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三条　本市生活垃圾管理工作遵循政府主导、全民参与、城乡统筹、属地管理、源头减量、分类处置的原则，适时实行总量控制，逐步提高生活垃圾减量化、资源化、无害化水平。

[第 3 条 · 管理原则 · 查看 Lean 形式化](漳州市生活垃圾管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。管理遵循六项列举原则 -/
def article3 (governmentLed sourceReduction publicParticipation urbanRuralCoordination territorialManagement classifiedDisposal : Bool) : Bool :=
  governmentLed && sourceReduction && publicParticipation && urbanRuralCoordination && territorialManagement && classifiedDisposal

theorem managementIncludesSourceReduction (governmentLed sourceReduction publicParticipation urbanRuralCoordination territorialManagement classifiedDisposal : Bool)
    (h : article3 governmentLed sourceReduction publicParticipation urbanRuralCoordination territorialManagement classifiedDisposal = true) : sourceReduction = true := by
  cases sourceReduction <;> simp_all [article3, Bool.and_eq_true]

example : article3 true true true true true true = true := by decide
example : article3 true false true true true true = false := by decide
```

</details>

> 第十五条　全面实行生活垃圾分类制度。本市生活垃圾分为以下四类：
> （一）可回收物，指适宜回收和可循环再利用的生活废弃物，主要包括废纸、废塑料、废金属、废玻璃、废织物、废弃家具、废弃电器电子产品等。
> （二）厨余垃圾，指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾。
> （三）有害垃圾，指对人体健康、自然环境造成直接或者潜在危害的生活废弃物，主要包括废电池、灯管，废药品、温度计、血压计，废油漆、杀虫剂、消毒剂及其包装物等。
> （四）其他垃圾，指除可回收物、厨余垃圾和有害垃圾之外的其他生活废弃物。
> 危险废物、医疗废物、建筑垃圾等废弃物按照国家相关法律、法规和本市其他有关规定进行管理，不得混入生活垃圾投放。
> 农村生活垃圾无法按照第一款规定分类投放的，可以先分为厨余垃圾与其他类型生活垃圾两类进行投放。

[第 15 条 · 末款农村投放例外 · 查看 Lean 形式化](漳州市生活垃圾管理办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末款农村投放例外。农村生活垃圾无法按四类投放时可先按厨余和其他两类投放 -/
def article15 (isRural fourWaySortingUnavailable : Bool) : Bool :=
  isRural && fourWaySortingUnavailable

theorem ruralExceptionRequiresFourWaySortingUnavailable (isRural fourWaySortingUnavailable : Bool)
    (h : article15 isRural fourWaySortingUnavailable = true) : fourWaySortingUnavailable = true := by
  cases fourWaySortingUnavailable <;> simp_all [article15]

example : article15 true true  = true := by decide
example : article15 true false  = false := by decide
```

</details>

> 第三十八条　本办法自2020年7月1日起施行。

[第 38 条 · 何时开始施行 · 查看 Lean 形式化](漳州市生活垃圾管理办法.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以原文规定的施行日为起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article38Started (dateCode : Nat) : Bool :=
  decide (20200701 ≤ dateCode)

theorem originalCommencementBoundary :
    article38Started 20200701 = true ∧ article38Started 20200630 = false := by decide

example : article38Started 20200701 = true := by decide
example : article38Started 20200630 = false := by decide
```

</details>

### [漳州水仙花保护管理办法](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef)

索引公布日 2021-12-21，施行日 2022-03-01。

> 第八条　漳州水仙花传统种植区以龙海区九湖镇为主要区域，实行分级保护，分为一级传统种植区和二级传统种植区。
> 一级传统种植区和二级传统种植区具体范围以漳州水仙花保护专项规划确定的范围为准。

[第 8 条 · 传统种植区分级和范围 · 查看 Lean 形式化](漳州水仙花保护管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统种植区分级和范围。以龙海区九湖镇为主要区域，具体边界依据专项规划划定的一、二级范围 -/
def mainTraditionalPlantingArea : String := "龙海区九湖镇"

def traditionalPlantingArea (inGradeOne inGradeTwo : Bool) : Bool :=
  inGradeOne || inGradeTwo

theorem outsideBothPlanGradesExcluded :
    traditionalPlantingArea false false = false := by decide

example : traditionalPlantingArea false true = true := by decide
example : traditionalPlantingArea false false = false := by decide
```

</details>

> 第十七条　发挥漳州水仙花龙头企业和专业合作社示范带头作用，鼓励支持开展涉及漳州水仙花保护发展相关项目的策划、融资、建设、运营，引导龙头企业、专业合作社和种植户联合经营，提高漳州水仙花生产经营水平，带动漳州水仙花产业发展。

[第 17 条 · 产业保护发展项目及联合经营 · 查看 Lean 形式化](漳州水仙花保护管理办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业保护发展项目及联合经营。鼓励支持相关项目的策划、融资、建设和运营，并引导龙头企业、专业合作社和种植户联合经营 -/
inductive ProjectStage where
  | planning | financing | construction | operation | unrelated

def supportedProjectActivity (conservationOrDevelopmentProject : Bool)
    (stage : ProjectStage) : Bool :=
  match stage with
  | .planning | .financing | .construction | .operation => conservationOrDevelopmentProject
  | .unrelated => false

def guidedJointOperation (leadingEnterprise cooperative grower : Bool) : Bool :=
  leadingEnterprise && cooperative && grower

theorem relevantFinancingSupported : supportedProjectActivity true .financing = true := by decide

example : guidedJointOperation true true true = true := by decide
example : supportedProjectActivity false .financing = false := by decide
```

</details>

> 第十八条　市市场监督管理部门应当支持引导漳州水仙花生产经营者申请使用"漳州水仙花"地理标志证明商标和地理标志专用标志。
> 市农业农村部门应当积极引导符合条件的漳州水仙花生产经营者申请"漳州水仙花"农产品地理标志。

[第 18 条 · 地理标志申请的部门职责 · 查看 Lean 形式化](漳州水仙花保护管理办法.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地理标志申请的部门职责。市市场监管部门支持引导生产经营者申请证明商标和专用标志，市农业农村部门引导符合条件的生产经营者申请农产品地理标志 -/
inductive MunicipalDepartment where
  | marketRegulation | agricultureAndRuralAffairs

inductive MarkApplication where
  | certificationTrademark | dedicatedSign | agriculturalGI

def applicationGuidance (department : MunicipalDepartment) (application : MarkApplication)
    (producerOrOperator eligible : Bool) : Bool :=
  match department, application with
  | .marketRegulation, .certificationTrademark
  | .marketRegulation, .dedicatedSign => producerOrOperator
  | .agricultureAndRuralAffairs, .agriculturalGI => producerOrOperator && eligible
  | _, _ => false

theorem agriculturalGuidanceRequiresEligibleOperator (operator : Bool) :
    applicationGuidance .agricultureAndRuralAffairs .agriculturalGI operator false = false := by
  cases operator <;> decide

example : applicationGuidance .marketRegulation .dedicatedSign true false = true := by decide
example : applicationGuidance .marketRegulation .agriculturalGI true true = false := by decide
```

</details>

> 第十九条　"漳州水仙花"地理标志证明商标注册人应当向社会公布使用"漳州水仙花"地理标志证明商标的许可条件和要求，履行地理标志证明商标许可管理职责，并按照规定向国家知识产权局报备许可信息。
> "漳州水仙花"地理标志证明商标和地理标志专用标志的使用人，应当按照有关标准种植漳州水仙花，确保产品质量符合标准要求。

[第 19 条 · 证明商标注册人和标志使用人 · 查看 Lean 形式化](漳州水仙花保护管理办法.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证明商标注册人和标志使用人。注册人公布许可条件和要求、履行许可管理职责并依法报备，使用人按照有关标准种植并保证产品达标 -/
def registrantDutiesMet (publicTerms managesLicenses filedWithCNIPA : Bool) : Bool :=
  publicTerms && managesLicenses && filedWithCNIPA

def markUserDutiesMet (cultivationMeetsStandards productMeetsStandards : Bool) : Bool :=
  cultivationMeetsStandards && productMeetsStandards

theorem missingFilingFailsRegistrantDuties :
    registrantDutiesMet true true false = false := by decide

example : registrantDutiesMet true true true = true := by decide
example : markUserDutiesMet true false = false := by decide
```

</details>

> 第二十条　禁止任何单位和个人擅自使用或者伪造"漳州水仙花"地理标志证明商标和地理标志专用标志，或者使用与地理标志证明商标和地理标志专用标志相近、易产生误解的名称或者标识以及可能误导消费者的文字或者图案标志。

[第 20 条 · 单位和个人使用地理标志的禁令 · 查看 Lean 形式化](漳州水仙花保护管理办法.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人使用地理标志的禁令。禁止擅用或伪造标志，使用相近且易误解的名称或标识，以及可能误导消费者的文字或图案标志 -/
def prohibitedMarkConduct (unauthorizedUse counterfeit similarNameOrSign
    liableToConfuse misleadingTextOrGraphic : Bool) : Bool :=
  unauthorizedUse || counterfeit || (similarNameOrSign && liableToConfuse) ||
    misleadingTextOrGraphic

theorem similarityAloneDoesNotTriggerProhibition :
    prohibitedMarkConduct false false true false false = false := by decide

example : prohibitedMarkConduct false false true true false = true := by decide
example : prohibitedMarkConduct false false false true false = false := by decide
```

</details>

> 第二十三条　本办法关于县（区）人民政府职责的规定，依法适用于漳州招商局经济技术开发区管理委员会、漳州市常山华侨经济开发区管理委员会、福建漳州古雷港经济开发区管理委员会、漳州台商投资区管理委员会、漳州高新技术产业开发区管理委员会。

[第 23 条 · 县（区）人民政府职责的适用范围 · 查看 Lean 形式化](漳州水仙花保护管理办法.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（区）人民政府职责的适用范围。县（区）人民政府职责规定依法适用于条文列举的五个管理委员会 -/
inductive AdministrativeBody where
  | merchantsDevelopmentZone | changshanOverseasChineseZone | guleiPortZone
  | taiwaneseInvestmentZone | highTechZone | other

def countyDutyExtension (body : AdministrativeBody) : Bool :=
  match body with
  | .merchantsDevelopmentZone | .changshanOverseasChineseZone | .guleiPortZone
  | .taiwaneseInvestmentZone | .highTechZone => true
  | .other => false

theorem taiwaneseInvestmentZoneCovered :
    countyDutyExtension .taiwaneseInvestmentZone = true := by decide

example : countyDutyExtension .guleiPortZone = true := by decide
example : countyDutyExtension .other = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [“漳州110”发展促进条例](原文/“漳州110”发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197a060495179f4) | 18 | [1](“漳州110”发展促进条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](“漳州110”发展促进条例.lean#L26) · [4](“漳州110”发展促进条例.lean#L48) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [6](“漳州110”发展促进条例.lean#L63) · [第 7 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 8 条 · 单独分句中的履行义务](条文补录16701.lean#L11) · [第 9 条 · 并列三项任务](条文补录1101.lean#L13) · [10](“漳州110”发展促进条例.lean#L79) · [第 11 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [12](“漳州110”发展促进条例.lean#L98) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L14) · [14](“漳州110”发展促进条例.lean#L114) · [15](“漳州110”发展促进条例.lean#L129) · [16](“漳州110”发展促进条例.lean#L145) · [17](“漳州110”发展促进条例.lean#L160) · [第 18 条 · 何时开始施行](条文补录001.lean#L14) |
| [漳州古城保护条例](原文/漳州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 主体权利行使](条文补录901.lean#L12) · [第 8 条 · 直接负责事项](条文补录801.lean#L11) · [第 9 条 · 听取职责核对](条文补录2801.lean#L13) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 13 条 · 周期办理](条文补录1201.lean#L13) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 15 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [16](漳州古城保护条例.lean#L11) · [第 17 条 · 规划方案核对](条文补录1401.lean#L13) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 20 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 22 条 · 禁止行为](条文补录001.lean#L27) · [第 23 条 · 禁止行为](条文补录001.lean#L47) · [第 24 条 · 分句条件义务](条文补录601.lean#L14) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 27 条 · 制定文件](条文补录1601.lean#L25) · [第 28 条 · 罚款区间](条文补录001.lean#L65) · [第 29 条 · 罚款区间](数值规则.lean#L11) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 33 条 · 何时开始施行](条文补录14401.lean#L14) |
| [漳州市人民代表大会及其常务委员会立法条例](原文/漳州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 主体许可行为](条文补录901.lean#L25) · [第 9 条 · 报告报送要求](条文补录2401.lean#L11) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 11 条 · 义务](行为规范001.lean#L20) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 13 条 · 条件义务](条文补录401.lean#L15) · [第 14 条 · 条件义务](条文补录401.lean#L28) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 并列行为核对](条文补录2301.lean#L12) · [第 22 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L26) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 30 条 · 条件许可行为](条文补录901.lean#L38) · [第 31 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 33 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 35 条 · 分句条件义务](条文补录601.lean#L27) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 37 条 · 报告报送要求](条文补录2401.lean#L24) · [38](漳州市人民代表大会及其常务委员会立法条例.lean#L13) · [第 39 条 · 并列行为核对](条文补录2301.lean#L26) · [第 40 条 · 条件义务](条文补录401.lean#L54) · [第 41 条 · 报告报送要求](条文补录2401.lean#L37) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 43 条 · 过半数](条文补录101.lean#L26) · [第 44 条 · 可选决策程序](条文补录3101.lean#L54) · [第 45 条 · 可选决策程序](条文补录3101.lean#L68) · [第 46 条 · 可选办理方式](条文补录3101.lean#L82) · [第 47 条 · 首项明确行为的选择办理](条文补录18401.lean#L28) · [第 48 条 · 日数余量](条文补录001.lean#L78) · [第 49 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 50 条 · 及时办理](条文补录1201.lean#L26) · [第 51 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 53 条 · 日数余量](条文补录001.lean#L91) · [第 54 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 55 条 · 义务](行为规范001.lean#L24) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 57 条 · 日数余量](条文补录001.lean#L106) · [第 58 条 · 直接负责事项](条文补录801.lean#L26) · [第 59 条 · 任一情形](条文补录001.lean#L120) · [第 60 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 61 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 62 条 · 日数余量](条文补录001.lean#L137) · [第 63 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 64 条 · 日数余量](条文补录001.lean#L152) · [第 65 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 66 条 · 公告发布主体](条文补录2201.lean#L12) · [第 67 条 · 义务](行为规范001.lean#L28) · [第 68 条 · 条件义务](条文补录401.lean#L67) · [第 69 条 · 加强工作](条文补录1701.lean#L12) · [第 70 条 · 日数余量](条文补录001.lean#L166) · [第 71 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 72 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 73 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 74 条 · 何时开始施行](条文补录14201.lean#L14) |
| [漳州市农用地土壤污染防治办法](原文/漳州市农用地土壤污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [6](漳州市农用地土壤污染防治办法.lean#L11) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 8 条 · 及时办理](条文补录1201.lean#L39) · [第 9 条 · 制定编制主体](条文补录2201.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L35) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [15](漳州市农用地土壤污染防治办法.lean#L26) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 19 条 · 会同办理](条文补录1201.lean#L65) · [20](漳州市农用地土壤污染防治办法.lean#L41) · [第 21 条 · 罚款区间](条文补录001.lean#L180) · [第 22 条 · 罚款区间](数值规则.lean#L24) · [第 23 条 · 罚款区间](条文补录001.lean#L194) · [第 24 条 · 法律法规转致](条文补录1001.lean#L26) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 26 条 · 可选申请及提议](条文补录3101.lean#L96) · [27](漳州市农用地土壤污染防治办法.lean#L56) · [28](漳州市农用地土壤污染防治办法.lean#L71) |
| [漳州市城市公共停车管理规定](原文/漳州市城市公共停车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 决定审批主体](条文补录2201.lean#L38) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [6](漳州市城市公共停车管理规定.lean#L11) · [第 7 条 · 条件许可行为](条文补录901.lean#L51) · [第 8 条 · 鼓励事项](条文补录1501.lean#L26) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 11 条 · 分句条件义务](条文补录601.lean#L40) · [第 12 条 · 适用语境与选择办理](条文补录13801.lean#L45) · [13](漳州市城市公共停车管理规定.lean#L27) · [第 14 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 16 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 19 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 20 条 · 何时开始施行](条文补录001.lean#L209) |
| [漳州市城市文明养犬若干规定](原文/漳州市城市文明养犬若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [3](漳州市城市文明养犬若干规定.lean#L11) · [4](漳州市城市文明养犬若干规定.lean#L30) · [第 5 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 7 条 · 日数余量](条文补录001.lean#L222) · [第 8 条 · 日数余量](条文补录001.lean#L238) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [10](漳州市城市文明养犬若干规定.lean#L45) · [第 11 条 · 任一情形](条文补录001.lean#L253) · [第 12 条 · 任一情形](条文补录001.lean#L271) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [14](漳州市城市文明养犬若干规定.lean#L61) · [15](施行日期.lean#L1) |
| [漳州市大气污染防治条例](原文/漳州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L46) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 规定要求核对](条文补录1401.lean#L39) · [第 6 条 · 加强工作](条文补录1701.lean#L25) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 8 条 · 层级履行核对](条文补录4701.lean#L13) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 10 条 · 义务](行为规范001.lean#L42) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 层级履行核对](条文补录4701.lean#L43) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 18 条 · 义务](行为规范001.lean#L46) · [第 19 条 · 鼓励事项](条文补录1501.lean#L40) · [第 20 条 · 周期办理](条文补录1201.lean#L78) · [第 21 条 · 层级权限核对](条文补录4701.lean#L58) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 24 条 · 制定文件](条文补录1601.lean#L77) · [第 25 条 · 数量下限](条文补录101.lean#L39) · [第 26 条 · 推进职责核对](条文补录2801.lean#L52) · [第 27 条 · 义务](行为规范001.lean#L50) · [第 28 条 · 分句条件义务](条文补录601.lean#L53) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 30 条 · 各级职责](条文补录701.lean#L40) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 32 条 · 罚款区间](条文补录001.lean#L287) · [第 33 条 · 罚款区间](条文补录001.lean#L300) · [第 34 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 35 条 · 罚款区间](条文补录001.lean#L313) · [第 36 条 · 罚款区间](数值规则.lean#L38) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 38 条 · 已有规定转致核对](条文补录3301.lean#L12) · [39](漳州市大气污染防治条例.lean#L11) · [第 40 条 · 何时开始施行](条文补录14201.lean#L31) |
| [漳州市市区内河管理规定](原文/漳州市市区内河管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 明确事项核对](条文补录3001.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L57) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 7 条 · 直接负责事项](条文补录801.lean#L86) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L64) · [9](漳州市市区内河管理规定.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L61) · [第 11 条 · 义务](行为规范001.lean#L65) · [第 12 条 · 并列三项任务](条文补录1101.lean#L26) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 规划方案核对](条文补录1401.lean#L52) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 16 条 · 数量上限](条文补录101.lean#L52) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L69) · [第 20 条 · 禁止行为](条文补录001.lean#L326) · [第 21 条 · 罚款区间](数值规则.lean#L51) · [第 22 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 24 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 25 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 26 条 · 何时开始施行](条文补录14201.lean#L45) |
| [漳州市市容和环境卫生“门前三包”责任区管理若干规定](原文/漳州市市容和环境卫生“门前三包”责任区管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 决定审批主体](条文补录2201.lean#L51) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14202.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L76) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 组织实施主体](条文补录2201.lean#L64) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 8 条 · 条件许可行为](条文补录901.lean#L64) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L49) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L65) · [第 12 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 14 条 · 义务](行为规范001.lean#L80) · [15](漳州市市容和环境卫生“门前三包”责任区管理若干规定.lean#L11) · [16](漳州市市容和环境卫生“门前三包”责任区管理若干规定.lean#L27) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 18 条 · 罚款区间](数值规则.lean#L66) · [第 19 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 20 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 23 条 · 义务](行为规范001.lean#L84) · [第 24 条 · 何时开始施行](条文补录14201.lean#L59) |
| [漳州市建筑垃圾管理办法](原文/漳州市建筑垃圾管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 并列四项任务](条文补录1101.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 工作措施与目标分列核对](条文补录14801.lean#L12) · [第 7 条 · 分句条件义务](条文补录601.lean#L79) · [第 8 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 9 条 · 日数余量](条文补录001.lean#L345) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 13 条 · 明示途径核对](条文补录2701.lean#L12) · [14](漳州市建筑垃圾管理办法.lean#L11) · [15](漳州市建筑垃圾管理办法.lean#L34) · [第 16 条 · 义务](行为规范001.lean#L91) · [第 17 条 · 两项禁止](条文补录601.lean#L92) · [第 18 条 · 禁止](行为规范001.lean#L95) · [第 19 条 · 分项义务](条文补录301.lean#L62) · [第 20 条 · 义务](行为规范001.lean#L99) · [第 21 条 · 普遍禁止](条文补录701.lean#L53) · [第 22 条 · 分项义务](条文补录301.lean#L81) · [第 23 条 · 分句条件义务](条文补录601.lean#L105) · [第 24 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 25 条 · 鼓励事项](条文补录1501.lean#L54) · [第 26 条 · 指定主体共同办理的核对](条文补录13901.lean#L95) · [第 27 条 · 罚款区间](条文补录001.lean#L360) · [第 28 条 · 罚款区间](条文补录001.lean#L373) · [第 29 条 · 罚款区间](数值规则.lean#L85) · [第 30 条 · 罚款区间](条文补录001.lean#L386) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 32 条 · 罚款区间](条文补录001.lean#L401) · [第 33 条 · 罚款区间](条文补录001.lean#L414) · [第 34 条 · 责任转致核对](条文补录3301.lean#L26) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 36 条 · 文内指定范围与参照适用](条文补录21301.lean#L11) · [第 37 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 38 条 · 何时开始施行](条文补录14201.lean#L73) |
| [漳州市户外广告和招牌设置管理办法](原文/漳州市户外广告和招牌设置管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 数量下限](条文补录101.lean#L64) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 8 条 · 标准规范核对](条文补录1401.lean#L91) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 任一情形](条文补录001.lean#L427) · [第 11 条 · 分项义务](条文补录301.lean#L101) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 工作日数余量](条文补录001.lean#L449) · [第 15 条 · 工作日数余量](条文补录001.lean#L465) · [第 16 条 · 数量上限](条文补录101.lean#L76) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 条件义务](条文补录401.lean#L119) · [第 19 条 · 并列行为核对](条文补录2301.lean#L40) · [第 20 条 · 立即办理](条文补录1201.lean#L91) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 22 条 · 及时办理](条文补录1201.lean#L104) · [第 23 条 · 义务](行为规范001.lean#L106) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 25 条 · 义务](行为规范001.lean#L110) · [第 26 条 · 罚款区间](条文补录001.lean#L483) · [第 27 条 · 罚款区间](条文补录001.lean#L496) · [第 28 条 · 罚款区间](条文补录001.lean#L509) · [第 29 条 · 罚款区间](条文补录001.lean#L522) · [第 30 条 · 罚款区间](条文补录001.lean#L535) · [第 31 条 · 罚款区间](数值规则.lean#L98) · [第 32 条 · 罚款区间](条文补录001.lean#L548) · [第 33 条 · 罚款区间](条文补录001.lean#L561) · [第 34 条 · 罚款区间](条文补录001.lean#L574) · [35](漳州市户外广告和招牌设置管理办法.lean#L11) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 37 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 38 条 · 何时开始施行](条文补录14201.lean#L87) |
| [漳州市政务服务条例](原文/漳州市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 分项义务](条文补录301.lean#L120) · [第 6 条 · 义务](行为规范001.lean#L117) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 9 条 · 条件禁止](条文补录401.lean#L132) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 11 条 · 义务](行为规范001.lean#L121) · [第 12 条 · 义务](行为规范001.lean#L125) · [第 13 条 · 并列行为核对](条文补录2301.lean#L54) · [第 14 条 · 编制文件](条文补录1601.lean#L90) · [15](漳州市政务服务条例.lean#L58) · [16](漳州市政务服务条例.lean#L11) · [17](漳州市政务服务条例.lean#L27) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 20 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 21 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 22 条 · 何时开始施行](条文补录001.lean#L587) |
| [漳州市海域养殖污染防治办法](原文/漳州市海域养殖污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 并列三项任务](条文补录1101.lean#L52) · [第 7 条 · 义务](行为规范001.lean#L132) · [第 8 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 10 条 · 义务](行为规范001.lean#L136) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L140) · [第 13 条 · 办理程度核对](条文补录2501.lean#L26) · [第 14 条 · 条件义务](条文补录401.lean#L145) · [第 15 条 · 分项义务](条文补录301.lean#L142) · [第 16 条 · 义务](行为规范001.lean#L144) · [第 17 条 · 义务](行为规范001.lean#L148) · [第 18 条 · 义务](行为规范001.lean#L152) · [第 19 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 20 条 · 标准规范核对](条文补录1401.lean#L104) · [第 21 条 · 分句条件义务](条文补录601.lean#L131) · [第 22 条 · 义务](行为规范001.lean#L156) · [第 23 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 24 条 · 罚款区间](数值规则.lean#L111) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L143) · [26](漳州市海域养殖污染防治办法.lean#L11) · [第 27 条 · 何时开始施行](条文补录14201.lean#L101) |
| [漳州市海绵城市建设管理条例](原文/漳州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 文内指定范围与直接适用](条文补录21301.lean#L25) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 层级职责核对](条文补录4701.lean#L88) · [第 6 条 · 职责分工事项](条文补录801.lean#L146) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 10 条 · 并列行为核对](条文补录2301.lean#L68) · [第 11 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 12 条 · 会同办理](条文补录1201.lean#L117) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 14 条 · 义务](行为规范001.lean#L163) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L167) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 18 条 · 分项义务](条文补录301.lean#L166) · [第 19 条 · 并列三项任务](条文补录1101.lean#L78) · [20](漳州市海绵城市建设管理条例.lean#L11) · [第 21 条 · 并列行为核对](条文补录2301.lean#L82) · [第 22 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 23 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 24 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 25 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 26 条 · 责任转致核对](条文补录3301.lean#L40) · [第 27 条 · 罚款区间](数值规则.lean#L124) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L156) · [29](漳州市海绵城市建设管理条例.lean#L55) · [第 30 条 · 何时开始施行](条文补录001.lean#L600) |
| [漳州市生活垃圾管理办法](原文/漳州市生活垃圾管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 决定审批主体](条文补录2201.lean#L77) · [3](漳州市生活垃圾管理办法.lean#L11) · [第 4 条 · 并列五项任务](条文补录1101.lean#L91) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L104) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 8 条 · 普遍禁止](条文补录701.lean#L66) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 10 条 · 禁令和义务分句分别核对](条文补录10301.lean#L28) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 12 条 · 鼓励事项](条文补录1501.lean#L68) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [15](漳州市生活垃圾管理办法.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L174) · [第 17 条 · 清单义务适用](条文补录2001.lean#L41) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 19 条 · 决定审批主体](条文补录2201.lean#L90) · [第 20 条 · 分句条件义务](条文补录601.lean#L144) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 22 条 · 数量上限](条文补录101.lean#L88) · [第 23 条 · 普遍禁止](条文补录701.lean#L79) · [第 24 条 · 分项义务](条文补录301.lean#L187) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 26 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 27 条 · 鼓励事项](条文补录1501.lean#L82) · [第 28 条 · 并列义务](条文补录401.lean#L158) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 30 条 · 罚款区间](条文补录001.lean#L613) · [第 31 条 · 罚款区间](条文补录001.lean#L628) · [第 32 条 · 罚款区间](数值规则.lean#L137) · [第 33 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 36 条 · 责任转致核对](条文补录3301.lean#L54) · [第 37 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [38](漳州市生活垃圾管理办法.lean#L47) |
| [漳州水仙花保护管理办法](原文/漳州水仙花保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 义务](行为规范001.lean#L181) · [第 3 条 · 直接负责事项](条文补录801.lean#L176) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 义务](行为规范001.lean#L185) · [第 6 条 · 义务](行为规范001.lean#L189) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [8](漳州水仙花保护管理办法.lean#L11) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 义务](行为规范001.lean#L193) · [第 11 条 · 义务](行为规范001.lean#L197) · [第 12 条 · 义务](行为规范001.lean#L201) · [第 13 条 · 鼓励事项](条文补录1501.lean#L110) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 15 条 · 义务](行为规范001.lean#L205) · [第 16 条 · 分句条件义务](条文补录601.lean#L170) · [17](漳州水仙花保护管理办法.lean#L28) · [18](漳州水仙花保护管理办法.lean#L50) · [19](漳州水仙花保护管理办法.lean#L77) · [20](漳州水仙花保护管理办法.lean#L95) · [第 21 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 22 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [23](漳州水仙花保护管理办法.lean#L111) · [第 24 条 · 何时开始施行](条文补录001.lean#L710) |
| [漳州市饮用水水源保护办法](原文/漳州市饮用水水源保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 公示公开要求](条文补录2401.lean#L50) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 5 条 · 村居委员会职责](条文补录701.lean#L92) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 两项禁止](条文补录601.lean#L157) · [第 8 条 · 分项禁止](条文补录301.lean#L209) · [第 9 条 · 分项禁止](条文补录301.lean#L232) · [第 10 条 · 分项禁止](条文补录301.lean#L259) · [第 11 条 · 分项禁止](条文补录301.lean#L279) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 15 条 · 组织活动](条文补录1701.lean#L64) · [第 16 条 · 罚款区间](条文补录001.lean#L641) · [第 17 条 · 罚款区间](条文补录001.lean#L654) · [第 18 条 · 罚款区间](条文补录001.lean#L667) · [第 19 条 · 罚款上限](条文补录101.lean#L108) · [第 20 条 · 罚款区间](条文补录001.lean#L680) · [第 21 条 · 罚款区间](数值规则.lean#L150) · [第 22 条 · 责任转致核对](条文补录3301.lean#L68) · [第 23 条 · 任一情形](条文补录001.lean#L693) · [第 24 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 25 条 · 何时开始施行](条文补录14201.lean#L115) |
