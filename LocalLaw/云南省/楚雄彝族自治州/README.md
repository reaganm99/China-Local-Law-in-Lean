# 楚雄彝族自治州地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **8 件**。其中 8 件合计 **308 条**，0 件条数待核。已开始 8 件，含 68 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [楚雄彝族自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4)

索引公布日 2020-10-16，施行日 2021-01-01。

> 第十一条　村（居）民委员会、村（居）民小组通过村规民约（居民公约）、"一事一议"约定和收取保洁费、生活垃圾处理费，确定违反乡村清洁约定的处理措施，报乡（镇）人民政府备案。
> 保洁费、生活垃圾处理费应当专门用于乡村清洁工作，每年定期公布收支情况，接受群众监督。

[第 11 条 · 乡村清洁收费管理 · 查看 Lean 形式化](楚雄彝族自治州乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村清洁收费管理。两类清洁收费须专用于乡村清洁，每年定期公开收支，并接受群众监督。 -/
def feeManagementMeetsRequirements (dedicatedToRuralCleaning annualRegularDisclosure
    publicOversight : Bool) : Bool :=
  dedicatedToRuralCleaning && annualRegularDisclosure && publicOversight

theorem missingDisclosureFailsFeeRequirements (dedicated oversight : Bool) :
    feeManagementMeetsRequirements dedicated false oversight = false := by
  simp [feeManagementMeetsRequirements]

example : feeManagementMeetsRequirements true true true = true := by decide
example : feeManagementMeetsRequirements false true true = false := by decide
```

</details>

> 第十三条　县（市）、乡（镇）人民政府应当积极推行生活垃圾源头减量、分类投放、分类收集、集中转运处置，实现无害化、减量化处理和资源化利用。
> 不具备集中收集、转运条件的，应当在当地环境容量范围内，合理选择经济、适用、环保、安全的工艺和技术进行处理。
> 收集、贮存、运输、利用、处置垃圾的单位和个人，应当采取防扬散、防流失和防渗漏措施。

[第 13 条 · 生活垃圾分散处理 · 查看 Lean 形式化](楚雄彝族自治州乡村清洁条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分散处理。不具备集中收集、转运条件时，当地环境容量和处理工艺的四项要求同时适用。 -/
def localDisposalMeetsRequirements (withinEnvironmentalCapacity economical suitable
    environmentallySound safeProcess : Bool) : Bool :=
  withinEnvironmentalCapacity && economical && suitable && environmentallySound && safeProcess

theorem nonEnvironmentalProcessFailsRequirements (capacity economical suitable safeProcess : Bool) :
    localDisposalMeetsRequirements capacity economical suitable false safeProcess = false := by
  simp [localDisposalMeetsRequirements]

example : localDisposalMeetsRequirements true true true true true = true := by decide
example : localDisposalMeetsRequirements false true true true true = false := by decide
```

</details>

### [楚雄彝族自治州元谋人遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107)

索引公布日 2026-08-10，施行日 2026-09-01。

> 第十三条　在元谋人遗址保护范围和建设控制地带内进行建设工程，依照法律、法规和国家有关规定执行。
> 在元谋人遗址建设控制地带外，考古遗址公园规划范围内进行建设工程等活动的，应当符合考古遗址公园总体规划要求。

[第 13 条 · 建设控制地带外的公园规划范围内建设活动 · 查看 Lean 形式化](楚雄彝族自治州元谋人遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带外的公园规划范围内建设活动。在建设控制地带外、考古遗址公园规划范围内进行建设工程等活动，应当符合公园总体规划。 -/
def parkPlanningRequirement (insideControlZone insideParkPlan conformsToMasterPlan : Bool) :
    Bool :=
  insideControlZone || !insideParkPlan || conformsToMasterPlan

theorem park_requirements_outside_control_zone (conformsToMasterPlan : Bool) :
    parkPlanningRequirement false true conformsToMasterPlan = conformsToMasterPlan := by
  rfl

example : parkPlanningRequirement false true true = true := by decide
example : parkPlanningRequirement false true false = false := by decide
```

</details>

> 第二十条　因违反本条例规定造成元谋人遗址严重损害或者存在严重损害风险，致使社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。

[第 20 条 · 检察机关依法提起公益诉讼的本条条件 · 查看 Lean 形式化](楚雄彝族自治州元谋人遗址保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检察机关依法提起公益诉讼的本条条件。违反条例造成遗址严重损害或严重损害风险，并致使社会公共利益受侵害时，人民检察院可以依法提起公益诉讼。 -/
def publicInterestSuitGround (ordinanceViolation seriousDamage seriousDamageRisk
    publicInterestHarmed : Bool) : Bool :=
  ordinanceViolation && (seriousDamage || seriousDamageRisk) && publicInterestHarmed

theorem serious_risk_can_satisfy_site_harm_condition
    (ordinanceViolation publicInterestHarmed : Bool) :
    publicInterestSuitGround ordinanceViolation false true publicInterestHarmed =
      (ordinanceViolation && publicInterestHarmed) := by
  simp [publicInterestSuitGround]

example : publicInterestSuitGround true false true true = true := by decide
example : publicInterestSuitGround true true false false = false := by decide
```

</details>

> 第二十一条　本条例自2026年9月1日起施行。

[第 21 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [楚雄彝族自治州元谋土林保护管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26)

索引公布日 2017-12-04，施行日 2018-01-01。

> 第二十一条　元谋土林经营单位应当收集整理元谋土林的影像资料和相关数据，并向土林管理机构书面报告。
> 元谋土林经营单位、元谋土林所在地的村民委员会、村民小组，应当自发现元谋土林遭受破坏、毁损的24小时内向土林管理机构报告。土林管理机构接到报告后，应当及时到达现场进行处置。

[第 21 条 · 发现元谋土林遭受破坏、毁损后的报告 · 查看 Lean 形式化](楚雄彝族自治州元谋土林保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现元谋土林遭受破坏、毁损后的报告。经营单位和所在地村民委员会、村民小组应于发现后24小时内向土林管理机构报告。 -/
inductive DamageReporter where
  | operator
  | localVillageCommittee
  | localVillagerGroup
  | other

def damageReportDuty (reporter : DamageReporter) (discoveredDamage : Bool) : Bool :=
  match reporter with
  | .operator | .localVillageCommittee | .localVillagerGroup => discoveredDamage
  | .other => false

def followsDamageReportRule (reporter : DamageReporter) (discoveredDamage reportedToAgency :
    Bool) (elapsedHours : Nat) : Bool :=
  !damageReportDuty reporter discoveredDamage ||
    (reportedToAgency && decide (elapsedHours ≤ 24))

theorem report_at_twenty_four_hours (reporter : DamageReporter) :
    followsDamageReportRule reporter true true 24 = true := by
  cases reporter <;> decide

example : followsDamageReportRule .localVillageCommittee true true 23 = true := by decide
example : followsDamageReportRule .operator true true 25 = false := by decide
example : followsDamageReportRule .localVillagerGroup true false 10 = false := by decide
```

</details>

> 第二十五条　在元谋土林保护范围内新建、改建、扩建建筑物、构筑物、设施，建设道路、通信、电网、水网等基础设施应当符合元谋土林保护总体规划和开发利用规划。
> 元谋土林保护范围内建筑物、构筑物及其他设施的形式、布局、高度、体量、造型和色彩等，应当与周围景观和环境相协调。

[第 25 条 · 保护范围内建设的规划和景观要求 · 查看 Lean 形式化](楚雄彝族自治州元谋土林保护管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内建设的规划和景观要求。新建、改建、扩建及条文所列基础设施建设须符合两类规划；保护范围内设施还须与周围景观及环境协调。 -/
def followsTulinConstructionRule (inProtectedArea coveredConstruction facility
    followsProtectionPlan followsDevelopmentPlan fitsSurroundings : Bool) : Bool :=
  (!inProtectedArea || !coveredConstruction ||
    (followsProtectionPlan && followsDevelopmentPlan)) &&
  (!inProtectedArea || !facility || fitsSurroundings)

theorem covered_construction_requires_protection_plan (facility fitsSurroundings : Bool) :
    followsTulinConstructionRule true true facility false true fitsSurroundings = false := by
  rfl

example : followsTulinConstructionRule true true true true true true = true := by decide
example : followsTulinConstructionRule true true true true false true = false := by decide
example : followsTulinConstructionRule true false true true true false = false := by decide
```

</details>

### [楚雄彝族自治州城乡特色风貌建设条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9)

索引公布日 2019-06-04，施行日 2019-07-01。

> 第十条　编制城乡特色风貌专项规划或者设置特色风貌规划专篇应当按照法定程序进行。
> 报送审批前，编制单位应当将规划草案依法予以公告，公开征求专家和公众意见；报送审批时，应当报送意见采纳情况及理由。

[第 10 条 · 特色风貌规划草案报批的意见征集和说明 · 查看 Lean 形式化](楚雄彝族自治州城乡特色风貌建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特色风貌规划草案报批的意见征集和说明。报批前须依法公告草案并公开征求专家和公众意见，报批时须提交意见采纳情况及理由。 -/
def planSubmissionMeetsConsultationRule
    (draftAnnounced expertsConsulted publicConsulted treatmentReported reasonsReported : Bool) : Bool :=
  draftAnnounced && expertsConsulted && publicConsulted && treatmentReported && reasonsReported

theorem planSubmissionNeedsReasons (announced experts publicConsulted treatment : Bool) :
    planSubmissionMeetsConsultationRule announced experts publicConsulted treatment false = false := by
  simp [planSubmissionMeetsConsultationRule]

example : planSubmissionMeetsConsultationRule true true true true true = true := by decide
example : planSubmissionMeetsConsultationRule true true true true false = false := by decide
```

</details>

> 第十九条　用地面积5000平方米以上的广场和公园，机场、火车（高铁）站、汽车客运站等客运场站应当配置与城乡特色风貌协调的公共环境艺术品。

[第 19 条 · 公共环境艺术品配置范围 · 查看 Lean 形式化](楚雄彝族自治州城乡特色风貌建设条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共环境艺术品配置范围。用地达到五千平方米的广场和公园，以及客运场站，应配置与城乡特色风貌协调的公共环境艺术品。 -/
inductive ArtSite where
  | square
  | park
  | passengerTerminal

def needsCoordinatedArt (site : ArtSite) (areaSqM : Nat) : Bool :=
  match site with
  | .square | .park => decide (5000 ≤ areaSqM)
  | .passengerTerminal => true

theorem coordinatedArtRequiredAtBoundary (terminalArea : Nat) :
    needsCoordinatedArt .square 5000 = true ∧
    needsCoordinatedArt .park 5000 = true ∧
    needsCoordinatedArt .passengerTerminal terminalArea = true := by
  exact ⟨by decide, by decide, rfl⟩

example : needsCoordinatedArt .park 4999 = false := by decide
example : needsCoordinatedArt .passengerTerminal 4999 = true := by decide
```

</details>

### [楚雄彝族自治州城乡规划建设管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da)

国家库快照版本 4028abcc61277793016127d9f36318da。

> 第二十八条　城市、县城各类绿地面积占建设用地总面积比率应当符合国家城市绿化规划建设指标的规定，并在规划条件中予以明确。
> 园林绿化项目建设应当因地制宜，乔、灌、花、草相结合，采用地方特色树种的比例应当占70%以上。

[第 28 条 · 园林绿化项目建设 · 查看 Lean 形式化](楚雄彝族自治州城乡规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园林绿化项目建设。地方特色树种比例应当达到70%以上 -/
def localTreeShareMeetsMinimum (localCount totalCount : Nat) : Prop :=
  0 < totalCount ∧ localCount ≤ totalCount ∧ 70 * totalCount ≤ 100 * localCount

theorem localTreeShareAtThreshold (localCount totalCount : Nat)
    (positive : 0 < totalCount)
    (exactShare : 100 * localCount = 70 * totalCount) :
    localTreeShareMeetsMinimum localCount totalCount := by
  unfold localTreeShareMeetsMinimum
  omega

example : localTreeShareMeetsMinimum 7 10 := by
  unfold localTreeShareMeetsMinimum
  decide

example : ¬ localTreeShareMeetsMinimum 69 100 := by
  unfold localTreeShareMeetsMinimum
  decide
```

</details>

> 第三十七条　高考等国家考试和举办民族传统节日、重大活动期间，县（市）人民政府或者乡（镇）人民政府可以对特定区域内可能产生环境噪声污染的建筑施工、商业经营、交通运输等活动采取临时限制措施，并提前3日向社会公告。

[第 37 条 · 临时限制噪声活动 · 查看 Lean 形式化](楚雄彝族自治州城乡规划建设管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时限制噪声活动。特定区域内可能产生环境噪声污染的活动，在国家考试、民族传统节日或者重大活动期间，可由规定政府临时限制，并提前三日公告 -/
def temporaryNoiseRestrictionMeetsConditions
    (eligiblePeriod designatedArea potentiallyNoisy eligibleGovernment : Bool)
    (advanceDays : Nat) : Prop :=
  eligiblePeriod = true ∧ designatedArea = true ∧ potentiallyNoisy = true ∧
    eligibleGovernment = true ∧ 3 ≤ advanceDays

theorem shortNoticeFailsNoiseRestrictionCondition
    (eligiblePeriod designatedArea potentiallyNoisy eligibleGovernment : Bool)
    (advanceDays : Nat) (short : advanceDays < 3) :
    ¬ temporaryNoiseRestrictionMeetsConditions eligiblePeriod designatedArea
      potentiallyNoisy eligibleGovernment advanceDays := by
  intro conditions
  exact Nat.not_lt_of_ge conditions.2.2.2.2 short

example : temporaryNoiseRestrictionMeetsConditions true true true true 3 := by
  unfold temporaryNoiseRestrictionMeetsConditions
  decide

example : ¬ temporaryNoiseRestrictionMeetsConditions true true true true 2 := by
  unfold temporaryNoiseRestrictionMeetsConditions
  decide
```

</details>

### [楚雄彝族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e)

索引公布日 2024-06-26，施行日 2024-07-01。

> 第二十一条　禁止下列不文明行为：
> （一）大声喧哗，争吵谩骂，酗酒滋事；
> （二）在城市的建（构）筑物、公共设施、路面和树木上刻画、喷涂、张贴影响市容的图文，侵占、损毁公共设施；
> （三）驾驶机动车强行超车、随意变道、加塞抢行，机动车驾乘人员向车外抛撒物品；
> （四）出租车（含网约车）驾驶员拒载、乱收费、中途甩客、故意绕道行驶，未经乘客同意招徕其他乘客同乘；
> （五）驾驶非机动车在人行道、盲道、广场、步行街区等路段行驶；
> （六）携带除工作犬和导盲犬之外的宠物乘坐公共交通工具，进入国家机关、学校、医院、体育馆、博物馆、图书馆、展览馆、影剧院、会场以及设有宠物禁入标识的其他公共场所；
> （七）在建（构）筑物内的共用通道、电梯间、楼梯间、安全出口等公共区域停放车辆，在非指定区域对电动车进行充电；
> （八）从建（构）筑物内向外抛掷物品；
> （九）在法律、法规规定禁止吸烟的场所吸烟；
> （十）在法律、法规规定禁止燃放烟花爆竹的区域和时间内燃放烟花爆竹。

[第 21 条 · 第六项携带宠物 · 查看 Lean 形式化](楚雄彝族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项携带宠物。携带宠物乘坐公共交通工具或进入条文所列场所受禁止，工作犬和导盲犬除外 -/
def prohibitsPetAccess (coveredPlace carriesPet workingDog guideDog : Bool) : Bool :=
  coveredPlace && carriesPet && !workingDog && !guideDog

theorem petRestrictionApplies (coveredPlace carriesPet workingDog guideDog : Bool) :
    prohibitsPetAccess coveredPlace carriesPet workingDog guideDog = true ↔
      coveredPlace = true ∧ carriesPet = true ∧ workingDog = false ∧ guideDog = false := by
  cases coveredPlace <;> cases carriesPet <;> cases workingDog <;> cases guideDog <;> decide

example : prohibitsPetAccess true true false false = true := by decide
example : prohibitsPetAccess true true false true = false := by decide
```

</details>

> 第二十九条　鼓励用人单位在同等条件下优先录用道德模范、优秀志愿者、见义勇为等先进人物。

[第 29 条 · 同等条件优先录用 · 查看 Lean 形式化](楚雄彝族自治州文明行为促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等条件优先录用。鼓励用人单位在同等条件下优先录用道德模范、优秀志愿者、见义勇为等先进人物 -/
def encouragesHiringPreference (equalQualifications recognizedPerson : Bool) : Bool :=
  equalQualifications && recognizedPerson

theorem hiringPreferenceEncouraged (equalQualifications recognizedPerson : Bool) :
    encouragesHiringPreference equalQualifications recognizedPerson = true ↔
      equalQualifications = true ∧ recognizedPerson = true := by
  cases equalQualifications <;> cases recognizedPerson <;> decide

example : encouragesHiringPreference true true = true := by decide
example : encouragesHiringPreference false true = false := by decide
```

</details>

### [楚雄彝族自治州河湖岸线保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f)

索引公布日 2022-12-06，施行日 2023-01-01。

> 第二条　楚雄州行政区域内径流面积50平方千米以上的河流、总库容10万立方米以上的湖泊（水库）、水面面积2万平方米以上的城镇公共景观水体的河湖岸线保护管理，适用本条例。
> 金沙江楚雄段等长江流域的河流、湖泊（水库）岸线的保护管理，按照《中华人民共和国长江保护法》等法律、法规和国家、省的有关规定执行。
> 本条例所称河湖岸线是指河流两侧，湖泊（水库）、城镇公共景观水体周边一定范围内水陆相交的带状区域。
> 本条例所称城镇公共景观水体是指城镇规划区内天然形成或者人工建造的，具备改善生态、美化城市、游览观赏、休憩娱乐功能并向公众开放的水体，包括公园水体和其他景观水体。

[第 2 条 · 岸线保护管理范围 · 查看 Lean 形式化](楚雄彝族自治州河湖岸线保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岸线保护管理范围。按州内水体类型判定第一款的数量门槛，分别使用径流面积、总库容和水面面积，单位依次为平方千米、立方米、平方米。 -/
inductive ShorelineWaterBody where
  | river (drainageSquareKilometers : Nat)
  | lakeOrReservoir (capacityCubicMeters : Nat)
  | urbanPublicLandscapeWater (areaSquareMeters : Nat)

def meetsShorelineScopeThreshold (inPrefecture : Bool) (waterBody : ShorelineWaterBody) : Bool :=
  inPrefecture && match waterBody with
    | .river drainage => decide (50 ≤ drainage)
    | .lakeOrReservoir capacity => decide (100000 ≤ capacity)
    | .urbanPublicLandscapeWater area => decide (20000 ≤ area)

theorem localRiverMeetsSizeThreshold (drainage : Nat) :
    meetsShorelineScopeThreshold true (.river drainage) = true ↔ 50 ≤ drainage := by
  simp [meetsShorelineScopeThreshold]

example : meetsShorelineScopeThreshold true (.lakeOrReservoir 100000) = true := by decide
example : meetsShorelineScopeThreshold true (.urbanPublicLandscapeWater 19999) = false := by decide
```

</details>

> 第十条　径流面积1千平方千米以上的河流和州管湖泊（水库）岸线保护规划由州水行政主管部门组织编制；城镇公共景观水体岸线保护规划由县（市）住房城乡建设行政主管部门组织编制。其余河湖岸线保护规划由县（市）水行政主管部门组织编制。

[第 10 条 · 岸线保护规划组织编制 · 查看 Lean 形式化](楚雄彝族自治州河湖岸线保护管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岸线保护规划组织编制。按水体类别、河流径流面积以及湖库是否州管确定组织编制部门。 -/
inductive ShorelinePlanCategory where
  | river (drainageSquareKilometers : Nat)
  | lakeOrReservoir (managedByPrefecture : Bool)
  | urbanPublicLandscapeWater

inductive ShorelinePlanAuthority where
  | prefectureWater
  | countyWater
  | countyHousingAndUrbanRuralDevelopment
  deriving DecidableEq

def shorelinePlanAuthority (category : ShorelinePlanCategory) : ShorelinePlanAuthority :=
  match category with
  | .river drainage => if 1000 ≤ drainage then .prefectureWater else .countyWater
  | .lakeOrReservoir managedByPrefecture =>
    if managedByPrefecture then .prefectureWater else .countyWater
  | .urbanPublicLandscapeWater => .countyHousingAndUrbanRuralDevelopment

theorem largeRiverPlanningAuthority (drainage : Nat) (h : 1000 ≤ drainage) :
    shorelinePlanAuthority (.river drainage) = .prefectureWater := by
  simp [shorelinePlanAuthority, h]

example : shorelinePlanAuthority (.river 1000) = .prefectureWater := by decide
example : shorelinePlanAuthority (.river 999) ≠ .prefectureWater := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [楚雄彝族自治州乡村清洁条例](原文/楚雄彝族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4) | 25 | [11](楚雄彝族自治州乡村清洁条例.lean#L11) · [13](楚雄彝族自治州乡村清洁条例.lean#L28) |
| [楚雄彝族自治州元谋人遗址保护条例](原文/楚雄彝族自治州元谋人遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107) | 21 | [13](楚雄彝族自治州元谋人遗址保护条例.lean#L11) · [20](楚雄彝族自治州元谋人遗址保护条例.lean#L28) · [21](施行日期.lean#L1) |
| [楚雄彝族自治州元谋土林保护管理条例](原文/楚雄彝族自治州元谋土林保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26) | 35 | [21](楚雄彝族自治州元谋土林保护管理条例.lean#L11) · [25](楚雄彝族自治州元谋土林保护管理条例.lean#L41) |
| [楚雄彝族自治州城乡特色风貌建设条例](原文/楚雄彝族自治州城乡特色风貌建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9) | 32 | [10](楚雄彝族自治州城乡特色风貌建设条例.lean#L11) · [19](楚雄彝族自治州城乡特色风貌建设条例.lean#L28) |
| [楚雄彝族自治州城乡规划建设管理条例](原文/楚雄彝族自治州城乡规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da) | 61 | [28](楚雄彝族自治州城乡规划建设管理条例.lean#L11) · [37](楚雄彝族自治州城乡规划建设管理条例.lean#L35) |
| [楚雄彝族自治州文明行为促进条例](原文/楚雄彝族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e) | 35 | [21](楚雄彝族自治州文明行为促进条例.lean#L11) · [29](楚雄彝族自治州文明行为促进条例.lean#L37) |
| [楚雄彝族自治州河湖岸线保护管理条例](原文/楚雄彝族自治州河湖岸线保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f) | 37 | [2](楚雄彝族自治州河湖岸线保护管理条例.lean#L11) · [10](楚雄彝族自治州河湖岸线保护管理条例.lean#L37) |
| [楚雄彝族自治州人民代表大会及其常务委员会立法条例](原文/楚雄彝族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 6 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 条件义务](条文补录401.lean#L15) · [第 13 条 · 主体许可行为](条文补录901.lean#L12) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 15 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 19 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 20 条 · 派员职责核对](条文补录2801.lean#L13) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 23 条 · 过半数](条文补录101.lean#L13) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 25 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 26 条 · 报告报送要求](条文补录2401.lean#L11) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 29 条 · 分句条件义务](条文补录601.lean#L14) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 31 条 · 可选决策程序](条文补录3101.lean#L40) · [第 32 条 · 可选办理方式](条文补录3101.lean#L54) · [第 33 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 34 条 · 派员职责核对](条文补录2801.lean#L26) · [第 35 条 · 阶段义务](条文补录501.lean#L28) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 数量下限](条文补录101.lean#L26) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 39 条 · 报告报送要求](条文补录2401.lean#L24) · [第 40 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 44 条 · 过半数](条文补录101.lean#L38) · [第 45 条 · 期限余量](数值规则.lean#L11) · [第 47 条 · 日数余量](条文补录001.lean#L14) · [第 48 条 · 日数余量](条文补录001.lean#L28) · [第 49 条 · 义务](行为规范001.lean#L20) · [第 50 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 51 条 · 登记备案要求](条文补录2401.lean#L37) · [第 52 条 · 分句条件义务](条文补录601.lean#L27) · [第 53 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 54 条 · 主体许可行为](条文补录901.lean#L25) · [第 56 条 · 阶段义务](条文补录501.lean#L41) · [第 58 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 59 条 · 义务](行为规范001.lean#L24) · [第 60 条 · 义务](行为规范001.lean#L28) · [第 61 条 · 义务](行为规范001.lean#L32) |
