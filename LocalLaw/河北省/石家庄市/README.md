# 石家庄市地方性法规

[返回河北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 42 件**　共归档 42 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,939 / 1,939 个可计条号，其中 1,897 条涉及具体规则，另有 42 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [石家庄市人才发展促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb)

索引公布日 2018-09-20，施行日 2018-11-01。

> 第八条　每年11月6日为"石家庄人才日"。

[第 8 条 · 人才日日期 · 查看 Lean 形式化](石家庄市人才发展促进条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才日日期。每年十一月六日为石家庄人才日 -/
def shijiazhuangTalentDay (monthNovember daySix : Bool) : Bool :=
  monthNovember && daySix

theorem shijiazhuangTalentDayBoundary :
    shijiazhuangTalentDay true true = true ∧ shijiazhuangTalentDay true false = false := by decide

example : shijiazhuangTalentDay true true = true := by decide
example : shijiazhuangTalentDay true false = false := by decide
```

</details>

> 第十四条　市、县级人民政府应当鼓励高等院校、科研院所和企业自主或者以产学研用合作方式，建设各类研发机构。对认定为市级以上的重点实验室、技术创新中心和企业技术中心等研发机构，按照规定给予奖励；新建的院士工作站、博士后科研工作站和博士后科研流动站，经认定后按照规定给予资助。
> 科技、工信等相关部门应当建立研发机构与企业对接交流机制，促进科研成果及时转化。

[第 14 条 · 研发机构奖励和科研工作站资助 · 查看 Lean 形式化](石家庄市人才发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 研发机构奖励和科研工作站资助。市级以上认定的研发机构依规定获奖励，指定类型工作站或流动站须新建且经认定方依规定获资助 -/
def researchIncentives (researchBody municipalOrHigherRecognition eligibleStation
    newlyEstablished stationRecognized : Bool) : Bool × Bool :=
  (researchBody && municipalOrHigherRecognition,
    eligibleStation && newlyEstablished && stationRecognized)

theorem stationFundingNeedsNewAndRecognized
    (researchBody municipalOrHigherRecognition eligibleStation newlyEstablished stationRecognized : Bool)
    (h : (researchIncentives researchBody municipalOrHigherRecognition eligibleStation
      newlyEstablished stationRecognized).2 = true) :
    newlyEstablished = true ∧ stationRecognized = true := by
  cases newlyEstablished <;> cases stationRecognized <;> simp_all [researchIncentives]

example : researchIncentives false false true true true = (false, true) := by decide
example : researchIncentives true true true false true = (true, false) := by decide
example : researchIncentives true false true true false = (false, false) := by decide
```

</details>

> 第十八条　人才或者团队以挂职兼职、技术咨询、项目合作、"周末工程师"等方式来本市工作或者创新创业的，按照规定享受本市相关人才政策待遇。

[第 18 条 · 来市工作的团队和人才待遇 · 查看 Lean 形式化](石家庄市人才发展促进条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 来市工作的团队和人才待遇。按列明方式来市工作或创新创业的人才团队按规定享受政策待遇 -/
def talentPolicyTreatment (talentOrTeam listedCooperationChannel workOrInnovationInCity meetsPolicy : Bool) : Bool :=
  talentOrTeam && listedCooperationChannel && workOrInnovationInCity && meetsPolicy

theorem talentPolicyTreatmentBoundary :
    talentPolicyTreatment true true true true = true ∧ talentPolicyTreatment true true true false = false := by decide

example : talentPolicyTreatment true true true true = true := by decide
example : talentPolicyTreatment true true true false = false := by decide
```

</details>

> 第二十一条　实施高层次人才培养计划，支持高层次人才参加海内外高端培训和学术交流等活动，加强各行业领军人才、核心技术研发人才培养和创新团队建设，提升人才自主创新能力。

[第 21 条 · 高层次人才培养事项 · 查看 Lean 形式化](石家庄市人才发展促进条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高层次人才培养事项。支持高层次人才参与高端培训和学术交流 -/
def talentDevelopmentProgram (highLevelTalent advancedTraining academicExchange : Bool) : Bool :=
  highLevelTalent && (advancedTraining || academicExchange)

theorem talentDevelopmentProgramBoundary :
    talentDevelopmentProgram true true true = true ∧ talentDevelopmentProgram false true true = false := by decide

example : talentDevelopmentProgram true true true = true := by decide
example : talentDevelopmentProgram false true true = false := by decide
```

</details>

> 第二十七条　依托京津等地高等院校、科研院所以及重点企业等优质资源，通过合作办班、学术论坛、挂职交流等多种形式，培养符合本市经济社会发展需要的人才。

[第 27 条 · 利用外地优质资源的人才培养 · 查看 Lean 形式化](石家庄市人才发展促进条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用外地优质资源的人才培养。依托京津等优质资源，采用条列合作培养形式以适应本市发展需求 -/
def regionalTalentTraining (usesEligibleExternalResources jointClasses academicForum exchangePlacement alignsWithCityNeeds : Bool) : Bool :=
  usesEligibleExternalResources && (jointClasses || academicForum || exchangePlacement) && alignsWithCityNeeds

theorem regionalTalentTrainingBoundary :
    regionalTalentTraining true true true true true = true ∧ regionalTalentTraining true true true true false = false := by decide

example : regionalTalentTraining true true true true true = true := by decide
example : regionalTalentTraining true true true true false = false := by decide
```

</details>

> 第三十九条　市、县级住房和城乡建设部门在筹建保障房时应当考虑人才住房需求，为人才安居提供便利；鼓励各县（市、区）采取新建、购买、租赁和商品房配建、支持用人单位筹建等方式建设人才公寓。
> 引进的人才在本市就业创业的，按照规定给予购房补贴或者租房补助。对引进的高层次人才和产业急需特殊人才，按照规定给予安家费补助。

[第 39 条 · 引进人才住房补助和安家费 · 查看 Lean 形式化](石家庄市人才发展促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 引进人才住房补助和安家费。引进人才在本市就业或创业的，依规定享有购房或租房补助。引进的高层次人才或产业急需特殊人才依规定享有安家费补助 -/
def talentHousingSupport (recruited locallyEmployed locallyStartingBusiness
    highLevel urgentlyNeeded : Bool) : Bool × Bool :=
  (recruited && (locallyEmployed || locallyStartingBusiness),
    recruited && (highLevel || urgentlyNeeded))

theorem settlingAllowanceNeedsRecruitmentAndCategory
    (recruited locallyEmployed locallyStartingBusiness highLevel urgentlyNeeded : Bool)
    (h : (talentHousingSupport recruited locallyEmployed locallyStartingBusiness
      highLevel urgentlyNeeded).2 = true) :
    recruited = true ∧ (highLevel = true ∨ urgentlyNeeded = true) := by
  simpa [talentHousingSupport] using h

example : talentHousingSupport true false true false false = (true, false) := by decide
example : talentHousingSupport true true false false true = (true, true) := by decide
example : talentHousingSupport false true true true true = (false, false) := by decide
```

</details>

### [石家庄市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112)

索引公布日 2023-04-04，施行日 2023-05-01。

> 第十二条　市场主体公示的年度报告涉及政府有关部门已有的信息，相关部门之间应当共享，不得要求市场主体重复提交。
> 推进市场主体年度报告涉及税务、市场监管、社保、审批、海关等事项的“多报合一”。

[第 12 条 · 年度报告已有信息 · 查看 Lean 形式化](石家庄市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度报告已有信息。年度报告涉及政府部门已有信息时，要求部门共享并禁止要求市场主体重复提交 -/
def annualReportInformationRules (includedInAnnualReport alreadyHeld : Bool) :
    Bool × Bool :=
  let covered := includedInAnnualReport && alreadyHeld
  (covered, covered) -- （部门间共享义务，禁止要求重复提交）

theorem existingAnnualReportInformationTriggersBothRules :
    annualReportInformationRules true true = (true, true) := by decide

example : annualReportInformationRules true false = (false, false) := by decide
example : annualReportInformationRules false true = (false, false) := by decide
```

</details>

> 第六十二条　健全民声倾听和回应机制，畅通12345政务服务便民热线、部门电话、政府网站、政务新媒体等渠道，及时受理有关营商环境的咨询、建议和投诉举报。对受理的诉求，政府相关职能部门及公用企事业单位应当限期办理并予以答复。有关部门应当为投诉人、举报人保密。

[第 62 条 · 营商环境诉求办理与保密 · 查看 Lean 形式化](石家庄市优化营商环境条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营商环境诉求办理与保密。受理营商环境诉求后应限期办理并答复；有关部门另须为投诉人和举报人保密 -/
inductive BusinessRequest where
  | inquiry | suggestion | complaint | report
  deriving DecidableEq

def businessRequestDuties (request : BusinessRequest) (accepted : Bool) :
    Bool × Bool × Bool :=
  -- （限期办理，答复，为投诉人或举报人保密）
  (accepted, accepted, request == .complaint || request == .report)

theorem acceptedComplaintTriggersHandlingReplyAndConfidentiality :
    businessRequestDuties .complaint true = (true, true, true) := by decide

example : businessRequestDuties .inquiry true = (true, true, false) := by decide
example : businessRequestDuties .report false = (false, false, true) := by decide
```

</details>

### [石家庄市供热用热条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7)

2022年8月24日修订，2022年9月28日河北省人大常委会批准。

> 第四十条　因供热单位原因导致热用户室内温度不达标或者停止供热超过二十四小时的，供热单位应当按照规定或者合同约定退还不达标天数的热费到热用户指定账户。
> 具体退费办法由市人民政府制定。

[第 40 条 · 第一款 · 查看 Lean 形式化](石家庄市供热用热条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def refundRequired (providerCaused belowStandard : Bool) (outageMinutes : Nat) : Prop :=
  providerCaused = true ∧ (belowStandard = true ∨ 1440 < outageMinutes)

theorem refund_at_24_iff (belowStandard : Bool) :
    refundRequired true belowStandard 1440 ↔ belowStandard = true := by
  simp [refundRequired]

example : ¬ refundRequired true false 1440 := by
  unfold refundRequired
  decide

example : refundRequired true false 1441 := by
  unfold refundRequired
  decide

example : ¬ refundRequired false true 1441 := by
  unfold refundRequired
  decide
```

</details>

### [石家庄市停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209)

索引公布日 2025-04-01，施行日 2025-05-01。

> 第十五条　在城市公共交通枢纽以及其他可以实现个人车辆与公共交通换乘的地段，应当规划建设停车设施，方便公众停车和换乘。

[第 15 条 · 第十五条规划建设 · 查看 Lean 形式化](石家庄市停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条规划建设。城市公共交通枢纽和其他可以实现个人车辆与公共交通换乘的地段均须规划建设停车设施 -/
def satisfiesParkingPlanning (urbanTransitHub canTransfer hasPlannedConstruction : Bool) : Prop :=
  (urbanTransitHub = true ∨ canTransfer = true) → hasPlannedConstruction = true

theorem missingParkingExcludesTransferSites {hub transfer : Bool}
    (h : satisfiesParkingPlanning hub transfer false) :
    hub = false ∧ transfer = false := by
  constructor
  · cases hub with
    | false => rfl
    | true => exact (h (Or.inl rfl)).symm
  · cases transfer with
    | false => rfl
    | true => exact (h (Or.inr rfl)).symm

example : satisfiesParkingPlanning false true true := by
  unfold satisfiesParkingPlanning
  decide

example : ¬ satisfiesParkingPlanning true false false := by
  unfold satisfiesParkingPlanning
  decide
```

</details>

> 第二十八条　提供经营服务的停车设施应当给予车辆不少于二十分钟的免费停放时间；医院等医疗机构配建、内设或者增建的停车设施应当给予车辆不少于六十分钟的免费停放时间。
> 军车和正在执行公务的警车、消防车、救护车、工程抢险车等实行免费停放。

[第 28 条 · 第二十八条首款免费时限 · 查看 Lean 形式化](石家庄市停车管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十八条首款免费时限。经营服务停车设施至少免费二十分钟，医疗机构配建、内设或增建设施至少免费六十分钟 -/
def satisfiesFreeParkingTime (operated medicalFacilityParking : Bool) (minutes : Nat) : Prop :=
  (operated = true → 20 ≤ minutes) ∧ (medicalFacilityParking = true → 60 ≤ minutes)

theorem twentyMinutesExcludesMedicalFacility {operated medical : Bool}
    (h : satisfiesFreeParkingTime operated medical 20) : medical = false := by
  cases medical with
  | false => rfl
  | true => exact False.elim ((by decide : ¬ 60 ≤ 20) (h.2 rfl))

example : satisfiesFreeParkingTime true false 20 := by
  unfold satisfiesFreeParkingTime
  decide

example : ¬ satisfiesFreeParkingTime true true 59 := by
  unfold satisfiesFreeParkingTime
  decide
```

</details>

### [石家庄市全民健身条例](https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31)

索引公布日 2022-04-03，施行日 2022-05-01。

> 第十四条　开发建设单位出资建设的城市居住社区非经营性公共体育设施，经验收合格后，按照有关规定和合同约定移交市、县（市、区）人民政府或其指定的管理部门。

[第 14 条 · 城市居住社区公共体育设施移交条件 · 查看 Lean 形式化](石家庄市全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市居住社区公共体育设施移交条件。开发建设单位出资建设的城市居住社区非经营性公共体育设施经验收合格后，按有关规定和合同约定移交 -/
def handoverDutyTriggered (developerFunded urbanCommunity publicFacility commercial accepted : Bool) : Bool :=
  developerFunded && urbanCommunity && publicFacility && !commercial && accepted

theorem handoverRequiresAcceptance (developerFunded urbanCommunity publicFacility commercial : Bool) :
    handoverDutyTriggered developerFunded urbanCommunity publicFacility commercial false = false := by
  simp [handoverDutyTriggered]

example : handoverDutyTriggered true true true false true = true := by decide
example : handoverDutyTriggered true true true true true = false := by decide
```

</details>

> 第三十六条　市、县（市、区）人民政府对免费或者低收费向公众开放的公共体育设施、学校体育设施和社会体育设施，可以通过政府购买服务、补贴等形式给予支持。全民健身场所的水、电、气、热价格不得高于一般工业标准，属于特种行业取用水的除外。

[第 36 条 · 全民健身场所水电气热价格上限 · 查看 Lean 形式化](石家庄市全民健身条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全民健身场所水电气热价格上限。价格不得高于一般工业标准，特种行业取用水除外 -/
inductive FitnessUtility where
  | water | electricity | gas | heat
  deriving DecidableEq

def fitnessUtilityPriceAllowed (utility : FitnessUtility) (specialWaterUse : Bool)
    (price industrialStandard : Nat) : Bool :=
  (decide (utility = .water) && specialWaterUse) || decide (price ≤ industrialStandard)

theorem electricityRemainsCapped (specialWaterUse : Bool) (price industrialStandard : Nat) :
    fitnessUtilityPriceAllowed .electricity specialWaterUse price industrialStandard =
      decide (price ≤ industrialStandard) := by
  simp [fitnessUtilityPriceAllowed]

example : fitnessUtilityPriceAllowed .water true 11 10 = true := by decide
example : fitnessUtilityPriceAllowed .water false 11 10 = false := by decide
example : fitnessUtilityPriceAllowed .heat true 10 10 = true := by decide
```

</details>

### [石家庄市公共场所禁止吸烟的规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801)

国家库快照版本 4028abcc612777930161287c2e313801。

> 第七条　进入禁止吸烟的公共场所的公民享有下列权利：
> （一）要求吸烟者停止吸烟；
> （二）要求公共场所的所在单位履行禁烟的职责；
> （三）向各级爱国卫生运动委员会办公室举报违反本规定的行为。

[第 7 条 · 禁烟场所举报权 · 查看 Lean 形式化](石家庄市公共场所禁止吸烟的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁烟场所举报权。抽取进入禁烟公共场所的公民对违反本规定行为的举报权。 -/
def articleSevenReporting (citizen enteredNoSmokingPublicPlace violation : Bool)
    (_priorStopRequest : Bool) : Bool :=
  citizen && enteredNoSmokingPublicPlace && violation

theorem priorStopRequestDoesNotConditionReporting :
    articleSevenReporting true true true false = true ∧
      articleSevenReporting true true true true = true := by decide

example : articleSevenReporting true true true false = true := by decide
example : articleSevenReporting true false true true = false := by decide
```

</details>

> 第九条　市、县（市）区爱国卫生运动委员会对在公共场所禁止吸烟工作中做出显著成绩的单位和个人，应当给予表彰和奖励。

[第 9 条 · 禁烟工作表彰奖励 · 查看 Lean 形式化](石家庄市公共场所禁止吸烟的规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁烟工作表彰奖励。抽取单位或个人在公共场所禁烟工作中取得显著成绩的条件。 -/
def recognitionRequired (isUnit isIndividual significantContribution : Bool) : Bool :=
  (isUnit || isIndividual) && significantContribution

theorem qualifyingUnitsAndIndividualsBothReceiveRecognition :
    recognitionRequired true false true = true ∧
      recognitionRequired false true true = true := by decide

example : recognitionRequired true false true = true := by decide
example : recognitionRequired false true false = false := by decide
```

</details>

### [石家庄市公共文明行为条例](https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034)

索引公布日 2018-05-31，施行日 2018-07-01。

> 第十条　本市禁止下列不文明行为：
> （一）在公共禁烟场所吸烟；
> （二）随地吐痰、便溺，乱扔塑料袋、烟蒂、纸屑、饮料罐、口香糖、果皮等废弃物；
> （三）在公共场所非法张贴、涂写、刻画及挂置宣传物品，随意发放小广告；
> （四）在公共场所任意堆放杂物，私搭乱建，私占、损坏绿地和公共设施；
> （五）违规占道经营、沿街摆放；
> （六）携带犬只（导盲犬、警用犬等特殊用途的除外）进入公园、广场、商场和乘坐公共交通工具等公共场所，携犬出户不束犬链，不及时清除在公共场所产生的排泄物；
> （七）在公共场所大声喧哗；公园、广场等公共场所音响器材音量超标，干扰周围环境；沿街商铺、车辆行驶中高声播放乐曲、广告，损害公共环境；
> （八）擅自在公共道路及道路两侧设置停车泊位、车位锁、隔离桩、栏杆及其他影响通行的障碍物；
> （九）驾驶机动车拨打接听手持电话、向车外抛掷物品，违反规定使用远光灯、鸣喇叭、变更车道、超速行驶、追逐竞驶;违反规定停放车辆和占用非机动车道、人行道；
> （十）驾驶电动自行车逆向行驶、超速行驶，违反规定停放车辆；
> （十一）占用消防通道停放车辆；
> （十二）行人违反道路通行规定在机动车道上行走或者闯红灯、跨越交通护栏；
> （十三）在互联网等媒体上编造、发布和传播虚假、低俗淫秽信息以及损害他人合法权益等违背法律法规、公序良俗的信息；
> （十四）酗酒滋事、聚众赌博；
> （十五）法律、法规禁止的其他不文明行为。

[第 10 条 · 第六项携犬进入公共场所 · 查看 Lean 形式化](石家庄市公共文明行为条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项携犬进入公共场所。禁止携带犬只进入该项所列公共场所，导盲犬等特殊用途犬除外。 -/
def dogEntryProhibited (coveredPublicPlace specialPurposeDog : Bool) : Bool :=
  coveredPublicPlace && !specialPurposeDog

theorem specialPurposeDogExemptFromEntryBan (coveredPublicPlace : Bool) :
    dogEntryProhibited coveredPublicPlace true = false := by
  simp [dogEntryProhibited]

example : dogEntryProhibited true false = true := by decide
example : dogEntryProhibited true true = false := by decide
example : dogEntryProhibited false false = false := by decide
```

</details>

> 第十九条　县级以上人民政府应当向本级人大常委会报告公共文明行为推进工作情况,县级以上人民代表大会常务委员会应当依法监督本级人民政府公共文明行为推进工作,要充分发挥乡镇、街道、村居等基层组织在公共文明行为推进工作中的作用。

[第 19 条 · 政府向同级人大常委会报告 · 查看 Lean 形式化](石家庄市公共文明行为条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府向同级人大常委会报告。县级以上人民政府应向本级人大常委会报告公共文明行为推进工作情况。 -/
def progressReportingCompliant (governmentAtOrAboveCounty reportedToSameLevel : Bool) : Bool :=
  !governmentAtOrAboveCounty || reportedToSameLevel

theorem reportToOtherLevelDoesNotSatisfyDuty (reportedToOtherLevel : Bool) :
    (reportedToOtherLevel && progressReportingCompliant true false) = false := by
  simp [progressReportingCompliant]

example : progressReportingCompliant true true = true := by decide
example : progressReportingCompliant true false = false := by decide
example : progressReportingCompliant false false = true := by decide
```

</details>

### [石家庄市公园管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35)

索引公布日 2024-11-30，施行日 2024-12-31。

> 第三十四条　公园内举办展览、宣传、咨询、演出等公益性活动的，应当符合有关管理规定，在指定范围和时间内进行，不得破坏公园设施和景观，并负责现场的安全保障。
> 除依法开展的配套服务经营活动外，严格控制在公园内举办商业性活动。

[第 34 条 · 第一款公益性活动举办的指定范围和时间 · 查看 Lean 形式化](石家庄市公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款公益性活动举办的指定范围和时间。将指定范围和指定时间作为须同时满足的两个条件。 -/
def withinActivityLimits (withinArea withinHours : Bool) : Bool :=
  withinArea && withinHours

theorem activityFailsIfEitherLimitMissed (withinArea withinHours : Bool)
    (outside : withinArea = false ∨ withinHours = false) :
    withinActivityLimits withinArea withinHours = false := by
  rcases outside with h | h
  · simp [withinActivityLimits, h]
  · simp [withinActivityLimits, h]

example : withinActivityLimits true true = true := by decide
example : withinActivityLimits true false = false := by decide
```

</details>

> 第四十五条　本条例中下列用语的含义是：
> 综合公园是指内容丰富，适合开展各类户外活动，具有完善的游憩和配套管理服务设施的场所，面积一般大于十万平方米。
> 社区公园是指用地独立，具有基本的游憩和服务设施，主要为一定社区范围内居民就近开展日常休闲活动服务的场所，面积一般在一万平方米以上十万平方米以下。
> 专类公园是指具有特定内容或者形式，有相应的游憩和服务设施的场所，如动物园、植物园、历史名园、遗址公园、游乐公园、其他专类公园等。
> 游园是指除以上公园绿地外，用地独立，规模较小或者形状多样，方便居民就近进入，具有一定游憩功能的场所，带状游园的宽度宜大于十二米，绿化占地比例应大于或者等于百分之六十五。
> 口袋公园是指面向公众开放、规模较小、形式多样、具有一定游憩功能的公园绿化活动场地，面积一般在四百至一万平方米之间，具有选址灵活、简洁实用、环境友好等特点。
> 广场是指以游憩、纪念、集会和避险等功能为主的城市公共活动场地，绿化占地比例宜大于或者等于百分之三十五。
> 风景游憩绿地是指位于城市建设用地之外，自然环境良好，向公众开放，以休闲游憩、旅游观光、娱乐健身、科学考察等为主要功能，具备游憩和服务设施的绿地，如森林公园、湿地公园、郊野公园等。

[第 45 条 · 带状游园宽度建议与游园绿化比例 · 查看 Lean 形式化](石家庄市公园管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 带状游园宽度建议与游园绿化比例。宽度宜大于十二米，按厘米表示。绿化占地比例应达到百分之六十五，以同一面积单位交叉相乘，并限定总占地为正。 -/
def followsLinearGardenWidth (widthCm : Nat) : Prop :=
  1200 < widthCm

def meetsGardenGreenShare (total green : Nat) : Prop :=
  0 < total ∧ 65 * total ≤ 100 * green

theorem widthAndGreenBoundary (blocks : Nat) (positive : 0 < blocks) :
    ¬ followsLinearGardenWidth 1200 ∧ meetsGardenGreenShare (100 * blocks) (65 * blocks) := by
  unfold followsLinearGardenWidth meetsGardenGreenShare
  omega

example : followsLinearGardenWidth 1201 ∧ meetsGardenGreenShare 100 65 := by
  unfold followsLinearGardenWidth meetsGardenGreenShare
  decide
example : ¬ meetsGardenGreenShare 100 64 := by unfold meetsGardenGreenShare; decide
```

</details>

### [石家庄市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee)

索引公布日 2022-04-03，施行日 2022-06-15。

> 第四条　对养犬行为按照重点管理区、一般管理区实施管理。市、县(市、区)人民政府所在地的城区以及实行城市化管理的区域为重点管理区，其他区域为一般管理区。
> 重点管理区的具体范围，由市、县(市、区）人民政府向社会公布。

[第 4 条 · 管理区域划分与公布 · 查看 Lean 形式化](石家庄市养犬管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理区域划分与公布。政府所在地城区或实行城市化管理的区域实行重点管理，其他区域实行一般管理，重点范围由相应市、县级政府公布 -/
inductive AreaDuty where
  | keyAreaPublication | generalManagement
  deriving DecidableEq

def areaDuty (seatUrban urbanized : Bool) : AreaDuty :=
  if seatUrban || urbanized then .keyAreaPublication else .generalManagement

theorem urbanized_area_requires_publication (seatUrban : Bool) :
    areaDuty seatUrban true = .keyAreaPublication := by
  cases seatUrban <;> decide

example : areaDuty true false = .keyAreaPublication := by decide
example : areaDuty false false = .generalManagement := by decide
```

</details>

> 第七条　任何单位和个人有权对违反本条例的行为进行劝阻、举报和投诉。
> 相关部门应当公布举报、投诉方式，及时登记和处理举报、投诉信息，并为举报人、投诉人保密。

[第 7 条 · 举报和投诉的登记处理与保密 · 查看 Lean 形式化](石家庄市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报和投诉的登记处理与保密。相关部门应及时登记处理违反条例的举报和投诉并为举报人和投诉人保密 -/
inductive PublicAction where
  | dissuasion
  | report
  | complaint

def requiredFollowup : PublicAction → Bool × Bool × Bool
  | .dissuasion => (false, false, false)
  | .report | .complaint => (true, true, true)

theorem report_and_complaint_require_followup (action : PublicAction)
    (submitted : action = .report ∨ action = .complaint) :
    requiredFollowup action = (true, true, true) := by
  rcases submitted with h | h
  · simp [h, requiredFollowup]
  · simp [h, requiredFollowup]

example : requiredFollowup .complaint = (true, true, true) := by decide
example : requiredFollowup .dissuasion = (false, false, false) := by decide
```

</details>

> 第十一条　城市管理综合行政执法部门在养犬管理工作中，负责指导和监督公园、广场等公共场所设置犬只禁入标识，查处破坏城市市容和环境卫生的违法养犬行为，协助公安机关查处无证养犬、违法携犬外出等违法行为。

[第 11 条 · 城市管理综合行政执法职责 · 查看 Lean 形式化](石家庄市养犬管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理综合行政执法职责。指导监督公共场所设置犬只禁入标识，查处破坏市容环境卫生的违法养犬，协助公安机关查处无证养犬及违法携犬外出 -/
inductive DogMatter where
  | publicSign | sanitationViolation | unlicensedDog | unlawfulOuting
inductive CityDogDuty where
  | guideAndSuperviseSigns | investigateAndHandle | assistPolice
  deriving DecidableEq

def cityDogDuty : DogMatter → CityDogDuty
  | .publicSign => .guideAndSuperviseSigns
  | .sanitationViolation => .investigateAndHandle
  | .unlicensedDog | .unlawfulOuting => .assistPolice

theorem unlicensed_dog_and_unlawful_outing_are_assisted :
    cityDogDuty .unlicensedDog = .assistPolice ∧
    cityDogDuty .unlawfulOuting = .assistPolice := by decide

example : cityDogDuty .publicSign = .guideAndSuperviseSigns := by decide
example : cityDogDuty .sanitationViolation ≠ .assistPolice := by decide
```

</details>

> 第十二条　卫生健康部门负责对医疗机构人用狂犬病疫苗接种以及被犬只咬伤人员救治等工作进行监督管理；做好人患狂犬病疫情的监测、报告和调查处理工作，预防和控制狂犬病在人群中的传播流行。

[第 12 条 · 卫生健康部门行政职责 · 查看 Lean 形式化](石家庄市养犬管理条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生健康部门行政职责。卫生健康部门负责相关医疗机构监督管理及公共卫生事件行政管理 -/
inductive DogHealthTask where
  | medicalInstitutionOversight | publicHealthAdministration | signage

def healthDepartmentResponsible : DogHealthTask → Bool
  | .medicalInstitutionOversight | .publicHealthAdministration => true
  | .signage => false

theorem health_department_administrative_duties :
    healthDepartmentResponsible .medicalInstitutionOversight = true ∧
    healthDepartmentResponsible .publicHealthAdministration = true := by decide

example : healthDepartmentResponsible .publicHealthAdministration = true := by decide
example : healthDepartmentResponsible .signage = false := by decide
```

</details>

> 第三十三条　养犬人、诊疗机构和其他人员发现犬只感染或者疑似感染狂犬病的，应当立即向农业农村部门或者公安机关报告，由农业农村部门会同公安机关、卫生防疫等部门依照国家有关规定处理。

[第 33 条 · 立即报告义务与受理机关 · 查看 Lean 形式化](石家庄市养犬管理条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立即报告义务与受理机关。养犬人、诊疗机构或其他人员发现本条规定情形时须立即向农业农村部门或者公安机关报告 -/
inductive DogReportRecipient where
  | agricultureAndRuralAffairs | publicSecurity | other

def compliantDogReport (immediate : Bool) : DogReportRecipient → Bool
  | .agricultureAndRuralAffairs | .publicSecurity => immediate
  | .other => false

theorem immediate_report_to_either_authority :
    compliantDogReport true .agricultureAndRuralAffairs = true ∧
    compliantDogReport true .publicSecurity = true := by decide

example : compliantDogReport false .publicSecurity = false := by decide
example : compliantDogReport true .other = false := by decide
```

</details>

> 第五十条　盲人、肢体重残人士携带的导盲犬、扶助犬，不受本条例关于禁养犬、禁止携带犬只进入有关场所和乘坐公共交通工具的限制。

[第 50 条 · 导盲犬和扶助犬的例外 · 查看 Lean 形式化](石家庄市养犬管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 导盲犬和扶助犬的例外。盲人携带导盲犬或肢体重残人士携带扶助犬时免受禁养犬、场所进入及公共交通三类限制 -/
inductive DogRestriction where
  | prohibitedDog
  | premises
  | publicTransport

def assistanceDogExempt (blind guideDog severePhysicalDisability assistanceDog : Bool)
    (_restriction : DogRestriction) : Bool :=
  (blind && guideDog) || (severePhysicalDisability && assistanceDog)

theorem qualified_pair_exempt_from_all_three
    (blind guideDog severePhysicalDisability assistanceDog : Bool)
    (paired : (blind = true ∧ guideDog = true) ∨
      (severePhysicalDisability = true ∧ assistanceDog = true))
    (restriction : DogRestriction) :
    assistanceDogExempt blind guideDog severePhysicalDisability assistanceDog restriction = true := by
  rcases paired with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
  · simp [assistanceDogExempt, h₁, h₂]
  · simp [assistanceDogExempt, h₁, h₂]

example : assistanceDogExempt false false true true .publicTransport = true := by decide
example : assistanceDogExempt true false false true .premises = false := by decide
```

</details>

### [石家庄市再生资源回收利用管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29)

索引公布日 2025-06-03，施行日 2025-06-28。

> 第二条　本条例所称再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物。
> 再生资源包括废旧金属、报废电子产品、报废机电设备及其零部件、废造纸原料、废轻化工材料、废玻璃等。

[第 2 条 · 再生资源定义 · 查看 Lean 形式化](石家庄市再生资源回收利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再生资源定义。废弃物须产生于社会生产或生活消费，已丧失全部或部分原有使用价值，并能经回收加工恢复使用价值 -/
def isRenewableResource
    (discarded fromProduction fromConsumption lostUse recoverableUse : Bool) : Bool :=
  discarded && (fromProduction || fromConsumption) && lostUse && recoverableUse

theorem unrecoverableWasteIsExcluded
    (discarded fromProduction fromConsumption lostUse : Bool) :
    isRenewableResource discarded fromProduction fromConsumption lostUse false = false := by
  simp [isRenewableResource]

example : isRenewableResource true false true true true = true := rfl
example : isRenewableResource true true false false true = false := rfl
```

</details>

> 第十四条　再生资源的拆解、剪切、破碎、清洗等专业化和规模化初加工活动应当在分拣中心进行。

[第 14 条 · 分拣中心场所要求 · 查看 Lean 形式化](石家庄市再生资源回收利用管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分拣中心场所要求。再生资源的专业化且规模化初加工应在分拣中心进行 -/
def meetsSortingCenterRule
    (resourcePreprocessing professional largeScale atSortingCenter : Bool) : Bool :=
  !(resourcePreprocessing && professional && largeScale) || atSortingCenter

theorem coveredProcessingOutsideFails :
    meetsSortingCenterRule true true true false = false := rfl

example : meetsSortingCenterRule true true true true = true := rfl
example : meetsSortingCenterRule true true false false = true := rfl
```

</details>

### [石家庄市出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a)

索引公布日 2025-04-07，施行日 2025-04-07。

> 第四十三条　乘客与出租汽车驾驶员对租车收费有争议的，可到道路运输管理机构接受调解。

[第 43 条 · 收费争议调解 · 查看 Lean 形式化](石家庄市出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费争议调解。乘客与出租汽车驾驶员就租车收费发生争议时，可以到道路运输管理机构接受调解。 -/
def MaySeekFareMediation (passengerDriverParties rentalFareDispute : Bool) : Prop :=
  passengerDriverParties = true ∧ rentalFareDispute = true

theorem fareDisputeMayBeMediated {passengerDriverParties rentalFareDispute : Bool}
    (parties : passengerDriverParties = true)
    (dispute : rentalFareDispute = true) :
    MaySeekFareMediation passengerDriverParties rentalFareDispute :=
  ⟨parties, dispute⟩

example : MaySeekFareMediation true true := by
  unfold MaySeekFareMediation
  decide

example : ¬ MaySeekFareMediation true false := by
  unfold MaySeekFareMediation
  decide
```

</details>

> 第四十八条　道路运输管理机构执法人员查处违法行为时，对违法情节较为严重的，可暂扣其道路运输证件或从业资格证件，在违法行为处理完结后，其暂扣证件应及时予以归还；在证据可能灭失或者以后难以取得的情况下，经执法机构负责人批准，可对违法车辆登记保存。
> 登记保存的车辆应在指定地点停放，妥善保管，不得使用。

[第 48 条 · 暂扣证件的归还 · 查看 Lean 形式化](石家庄市出租汽车管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂扣证件的归还。违法行为处理完结后，暂扣的道路运输证件或从业资格证件应及时归还。 -/
def CredentialReturnDue (caseCompleted credentialHeld : Bool) : Prop :=
  caseCompleted = true ∧ credentialHeld = true

theorem completedCaseRequiresReturnOfEachHeldCredential
    {caseCompleted roadPermitHeld qualificationHeld : Bool}
    (completed : caseCompleted = true)
    (roadHeld : roadPermitHeld = true)
    (qualification : qualificationHeld = true) :
    CredentialReturnDue caseCompleted roadPermitHeld ∧
      CredentialReturnDue caseCompleted qualificationHeld :=
  ⟨⟨completed, roadHeld⟩, ⟨completed, qualification⟩⟩

example : CredentialReturnDue true true := by
  unfold CredentialReturnDue
  decide

example : ¬ CredentialReturnDue false true := by
  unfold CredentialReturnDue
  decide
```

</details>

### [石家庄市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5)

索引公布日 2024-09-30，施行日 2024-09-30。

> 第二十二条　法规案与本市其他有效法规相关规定不一致的，应当予以说明并提出处理意见，必要时应当同时提出修改或者废止其他法规相关规定的议案。

[第 22 条 · 法规案与现行法规不一致的处理 · 查看 Lean 形式化](石家庄市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规案与现行法规不一致的处理。与本市其他有效法规相关规定不一致时，须说明并提出处理意见，必要时同时提出修改或废止议案。 -/
def conflictHandlingDuties (inconsistent amendmentOrRepealNecessary : Bool) :
    Bool × Bool × Bool :=
  (inconsistent, inconsistent, inconsistent && amendmentOrRepealNecessary)

theorem necessaryConflictHandlingRequiresAllThree :
    conflictHandlingDuties true true = (true, true, true) := by rfl

example : conflictHandlingDuties true false = (true, true, false) := by decide
example : conflictHandlingDuties false true = (false, false, false) := by decide
```

</details>

> 第五十九条　常务委员会公告及其颁布的地方性法规，应当自颁布之日起十五日之内，在石家庄市人民代表大会常务委员会公报和石家庄市人大网站以及《石家庄日报》上全文刊载，并视需要召开新闻发布会，介绍地方性法规的出台背景、立法过程和内容特点等情况。
> 石家庄市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。

[第 59 条 · 地方性法规全文刊载 · 查看 Lean 形式化](石家庄市制定地方性法规条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规全文刊载。公告及法规全文须在颁布后十五日内分别刊载于常委会公报、市人大网站和石家庄日报，未刊载用 none 表示。 -/
def timelyFullPublication (daysAfterPromulgation : Option Nat) : Bool :=
  match daysAfterPromulgation with
  | some days => decide (days ≤ 15)
  | none => false

def allRequiredChannelsTimely (bulletin website newspaper : Option Nat) : Bool :=
  timelyFullPublication bulletin && timelyFullPublication website &&
    timelyFullPublication newspaper

theorem timelyPublicationRequiresAllChannels (bulletin website newspaper : Option Nat)
    (timely : allRequiredChannelsTimely bulletin website newspaper = true) :
    bulletin.isSome = true ∧ website.isSome = true ∧ newspaper.isSome = true := by
  cases bulletin <;> cases website <;> cases newspaper <;>
    simp_all [allRequiredChannelsTimely, timelyFullPublication]

example : allRequiredChannelsTimely (some 15) (some 12) (some 9) = true := by decide
example : allRequiredChannelsTimely (some 15) (some 16) (some 9) = false := by decide
example : allRequiredChannelsTimely (some 15) (some 15) none = false := by decide
```

</details>

### [石家庄市医疗卫生设施规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293)

索引公布日 2025-04-03，施行日 2025-05-01。

> 第五条　任何单位和个人有权举报违反医疗卫生设施规划、建设和管理的行为，相关部门应当及时受理并组织查处。

[第 5 条 · 举报受理与查处 · 查看 Lean 形式化](石家庄市医疗卫生设施规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报受理与查处。对违反医疗卫生设施规划、建设和管理行为的举报，相关部门应及时受理并组织查处 -/
def reportResponseComplete (timelyAcceptance investigationOrganized : Bool) : Bool :=
  timelyAcceptance && investigationOrganized

theorem timelyAcceptanceAloneInsufficient :
    reportResponseComplete true false = false := by decide

example : reportResponseComplete true true = true := by decide
example : reportResponseComplete false true = false := by decide
```

</details>

> 第八条　编制医疗卫生设施规划，应当充分调查研究，综合考虑规划行政区域内的城乡发展、人口居住状况、医疗需求等因素，合理规划医疗卫生资源的分配和布局。

[第 8 条 · 规划编制中的调查与列举因素 · 查看 Lean 形式化](石家庄市医疗卫生设施规划建设管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划编制中的调查与列举因素。编制规划应充分调查研究，并综合考虑城乡发展、人口居住状况、医疗需求等因素 -/
def planningResearchAndFactors
    (research development residentialConditions demand : Bool) : Bool :=
  research && development && residentialConditions && demand

theorem planningRequiresDemandConsideration
    (research development residentialConditions : Bool) :
    planningResearchAndFactors research development residentialConditions false = false := by
  cases research <;> cases development <;> cases residentialConditions <;> decide

example : planningResearchAndFactors true true true true = true := by decide
example : planningResearchAndFactors false true true true = false := by decide
```

</details>

> 第十八条　建设医疗卫生设施应当远离下列场所和设施：
> （一）易燃易爆、剧毒、腐蚀性等危险化学品生产、储存、使用、经营场所或者设施；
> （二）饲养、屠宰畜禽等场所或者设施；
> （三）废弃物收集、储存、处理场所或者设施；
> （四）高污染、高噪音的生产、加工、经营场所或者设施；
> （五）其他可能危害医疗卫生设施安全或环境的场所或者设施。

[第 18 条 · 医疗卫生项目的避让义务 · 查看 Lean 形式化](石家庄市医疗卫生设施规划建设管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗卫生项目的避让义务。医疗卫生设施建设应远离条列存在安全卫生或环境影响的场所 -/
def healthFacilitySitingSeparation (healthFacilityProject hazardousChemicalSite livestockSite wasteFacility highPollutionOrNoise otherEligibleHazard : Bool) : Bool :=
  healthFacilityProject && (hazardousChemicalSite || livestockSite || wasteFacility || highPollutionOrNoise || otherEligibleHazard)

theorem healthFacilitySitingSeparationBoundary :
    healthFacilitySitingSeparation true true true true true true = true ∧ healthFacilitySitingSeparation false true true true true true = false := by decide

example : healthFacilitySitingSeparation true true true true true true = true := by decide
example : healthFacilitySitingSeparation false true true true true true = false := by decide
```

</details>

### [石家庄市各级人民代表大会常务委员会规范性文件备案审查条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b)

索引公布日 2017-12-01，施行日 2018-01-01。

> 第六条　县级以上人民政府、县（市、区）人大常委会制定的内部工作制度、人事任免决定以及对具体事项作出的处理决定或者向上级机关的请示和报告等不属于规范性文件备案审查范围。

[第 6 条 · 排除备案审查的文书范围 · 查看 Lean 形式化](石家庄市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排除备案审查的文书范围。县级以上政府和县市区人大常委会的列明非规范性文件不属备案审查范围 -/
def excludedFromFilingReview (coveredGovernmentOrStandingCommittee internalRules personnelDecision caseSpecificDecision superiorRequestOrReport : Bool) : Bool :=
  coveredGovernmentOrStandingCommittee && (internalRules || personnelDecision || caseSpecificDecision || superiorRequestOrReport)

theorem excludedFromFilingReviewBoundary :
    excludedFromFilingReview true true true true true = true ∧ excludedFromFilingReview false true true true true = false := by decide

example : excludedFromFilingReview true true true true true = true := by decide
example : excludedFromFilingReview false true true true true = false := by decide
```

</details>

> 第十三条　制定机关收到书面审查意见后，应当在六十日内依照法定程序自行修改或者撤销规范性文件，并重新公布、备案。\
> 制定机关认为规范性文件无需修改或者撤销的，应当自收到书面审查意见之日起三十日内书面说明理由。\

[第 13 条 · 收到书面审查意见后的两种处理路径 · 查看 Lean 形式化](石家庄市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收到书面审查意见后的两种处理路径。依法自行修改或撤销并重新公布备案的期限为六十日，认为无需修改或撤销的，应在三十日内书面说明理由。 -/
def timelyCorrection (days : Nat)
    (correctedByLegalProcedure republished filedAgain : Bool) : Prop :=
  days ≤ 60 ∧ correctedByLegalProcedure = true ∧ republished = true ∧ filedAgain = true

def timelyWrittenReasons (days : Nat)
    (deemsCorrectionUnnecessary reasonsInWriting : Bool) : Prop :=
  days ≤ 30 ∧ deemsCorrectionUnnecessary = true ∧ reasonsInWriting = true

theorem differentReviewResponseDeadlines (days : Nat)
    (afterReasonsDeadline : 30 < days) (withinCorrectionDeadline : days ≤ 60) :
    timelyCorrection days true true true ∧ ¬ timelyWrittenReasons days true true := by
  exact ⟨⟨withinCorrectionDeadline, rfl, rfl, rfl⟩, fun reasons =>
    (Nat.not_le_of_gt afterReasonsDeadline) reasons.1⟩

example : timelyWrittenReasons 30 true true := by unfold timelyWrittenReasons; decide
example : ¬ timelyCorrection 60 true true false := by unfold timelyCorrection; decide
```

</details>

> 第十六条　审查要求和审查建议，应当以书面形式提出，写明要求或者建议审查的规范性文件名称、事项和理由。

[第 16 条 · 审查要求和审查建议的书面要件 · 查看 Lean 形式化](石家庄市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审查要求和审查建议的书面要件。审查要求与审查建议须以书面提出，并写明文件名称、审查事项和理由。 -/
def meetsReviewSubmissionForm
    (inWriting namesDocument specifiesMatter statesReasons : Bool) : Bool :=
  inWriting && namesDocument && specifiesMatter && statesReasons

theorem missingReasonsFailsForm (inWriting namesDocument specifiesMatter : Bool) :
    meetsReviewSubmissionForm inWriting namesDocument specifiesMatter false = false := by
  simp [meetsReviewSubmissionForm]

example : meetsReviewSubmissionForm true true true true = true := rfl
example : meetsReviewSubmissionForm false true true true = false := rfl
```

</details>

### [石家庄市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e)

国家库快照版本 4028abcc612777930161281b19ad5c2e。

> 第四十三条　涉及重要国家机关、涉密单位、军事禁区等周边环境安全的建设项目，除满足规划条件和城乡规划管理有关规定外，还应当符合国家和省关于限制距离的特殊规定。

[第 43 条 · 特定建设项目的附加合规要求 · 查看 Lean 形式化](石家庄市城乡规划条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定建设项目的附加合规要求。条列单位周边环境安全相关项目须满足城乡规划及国家省特殊规定 -/
def specialPlanningCompliance (coveredProject planningConditionsMet mandatoryNationalAndProvincialRestrictionsMet : Bool) : Bool :=
  coveredProject && planningConditionsMet && mandatoryNationalAndProvincialRestrictionsMet

theorem specialPlanningComplianceBoundary :
    specialPlanningCompliance true true true = true ∧ specialPlanningCompliance true true false = false := by decide

example : specialPlanningCompliance true true true = true := by decide
example : specialPlanningCompliance true true false = false := by decide
```

</details>

> 第四十六条　建筑规模在一千平米以下的建设项目和工业园区内的产业建设项目，不妨碍他人权益、不违背城乡规划强制性内容的，可以不再单独批复建设工程设计方案，直接办理建设工程规划许可证；建筑物外立面装修，项目内部综合管网建设，可以只批复建设工程设计方案，不再核发建设工程规划许可证。

[第 46 条 · 直接办理建设工程规划许可证 · 查看 Lean 形式化](石家庄市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接办理建设工程规划许可证。符合条文面积条件的建设项目或工业园区内的产业建设项目，在不妨碍他人权益且不违背城乡规划强制性内容时，可以省略单独批复建设工程设计方案。 -/
def directPermitAllowed
    (meetsAreaThreshold industrialProjectInPark interferesWithRights
      violatesMandatoryPlanning : Bool) : Bool :=
  (meetsAreaThreshold || industrialProjectInPark) &&
    !interferesWithRights && !violatesMandatoryPlanning

theorem interference_precludes_direct_permit
    (meetsAreaThreshold industrialProjectInPark violatesMandatoryPlanning : Bool) :
    directPermitAllowed meetsAreaThreshold industrialProjectInPark true
      violatesMandatoryPlanning = false := by
  simp [directPermitAllowed]

example : directPermitAllowed false true false false = true := by decide
example : directPermitAllowed true false true false = false := by decide
```

</details>

> 第四十七条　建设单位或者个人应当在建设周期内，按规划要求同步完成相关配套设施建设。分期建设的，应当分期申请建设工程规划许可证，配套设施先期建设比例不得低于整体项目中配套设施建设比例。

[第 47 条 · 分期建设项目配套设施先期建设比例 · 查看 Lean 形式化](石家庄市城乡规划条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分期建设项目配套设施先期建设比例。分期建设时，配套设施先期建设比例不得低于整体项目中配套设施建设比例。以两组正分母及交叉相乘比较比例。 -/
def earlyFacilitiesShareMeetsMinimum
    (earlyFacilities earlyTotal overallFacilities overallTotal : Nat) : Prop :=
  0 < earlyTotal ∧ 0 < overallTotal ∧
    overallFacilities * earlyTotal ≤ earlyFacilities * overallTotal

theorem one_fifth_minimum_for_early_facilities
    (earlyFacilities earlyTotal : Nat) (positive : 0 < earlyTotal)
    (enough : earlyTotal ≤ earlyFacilities * 5) :
    earlyFacilitiesShareMeetsMinimum earlyFacilities earlyTotal 1 5 := by
  exact ⟨positive, by decide, by simpa using enough⟩

example : earlyFacilitiesShareMeetsMinimum 2 10 3 15 := by
  unfold earlyFacilitiesShareMeetsMinimum
  decide

example : ¬ earlyFacilitiesShareMeetsMinimum 1 10 3 15 := by
  unfold earlyFacilitiesShareMeetsMinimum
  decide
```

</details>

> 第七十二条　井陉矿区的城乡规划管理适用本条例对市辖县的规定。

[第 72 条 · 城乡规划的市辖县规则适用 · 查看 Lean 形式化](石家庄市城乡规划条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡规划的市辖县规则适用。井陉矿区城乡规划管理适用市辖县规定 -/
def jingxingCountyPlanningReference (jingxingMiningDistrict urbanRuralPlanningAdministration : Bool) : Bool :=
  jingxingMiningDistrict && urbanRuralPlanningAdministration

theorem jingxingCountyPlanningReferenceBoundary :
    jingxingCountyPlanningReference true true = true ∧ jingxingCountyPlanningReference true false = false := by decide

example : jingxingCountyPlanningReference true true = true := by decide
example : jingxingCountyPlanningReference true false = false := by decide
```

</details>

### [石家庄市城市供水用水管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511)

索引公布日 2017-12-01，施行日 2018-02-01。

> 第十一条　城市公共供水设施建设、更新改造应当以政府投入为主，城市公共供水设施建设和改造项目应当纳入城市建设投资计划和年度财政预算。

[第 11 条 · 公共供水项目资金和计划 · 查看 Lean 形式化](石家庄市城市供水用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共供水项目资金和计划。城市公共供水设施建设、更新改造以政府投入为主，相关项目纳入城市建设投资计划和年度财政预算 -/
def article11Fulfilled (publicSupply construction renovation primarilyGovernmentFunded
    inInvestmentPlan inAnnualBudget : Bool) : Bool :=
  !(publicSupply && (construction || renovation)) ||
    (primarilyGovernmentFunded && inInvestmentPlan && inAnnualBudget)

theorem article11_annual_budget_required (construction renovation : Bool)
    (covered : (construction || renovation) = true) :
    article11Fulfilled true construction renovation true true false = false := by
  simp [article11Fulfilled, covered]

example : article11Fulfilled true false true true true true = true := by decide
example : article11Fulfilled true true false true true false = false := by decide
```

</details>

> 第二十八条　城市供水依法实行政府定价，按照用水性质分类定价。城市供水价格应当遵循"补偿成本、合理收益、节约用水、公平负担"的原则制定。居民生活用水保本微利、其它用水合理计价。
> 县级以上人民政府价格行政主管部门制定或者调整城市公共供水价格时，应当实行供水单位成本公开和定价成本监审公开制度，依法组织听证，向社会公布。

[第 28 条 · 公共供水定价程序 · 查看 Lean 形式化](石家庄市城市供水用水管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共供水定价程序。县级以上价格行政主管部门制定或调整城市公共供水价格时，须公开供水单位成本和定价成本监审，依法组织听证并向社会公布 -/
def article28ProcedureFulfilled (competentPriceAuthority publicSupplyPrice setting adjusting
    supplierCostsPublic pricingCostReviewPublic lawfulHearing announced : Bool) : Bool :=
  !(competentPriceAuthority && publicSupplyPrice && (setting || adjusting)) ||
    (supplierCostsPublic && pricingCostReviewPublic && lawfulHearing && announced)

theorem article28_hearing_required (setting adjusting : Bool)
    (covered : (setting || adjusting) = true) :
    article28ProcedureFulfilled true true setting adjusting true true false true = false := by
  simp [article28ProcedureFulfilled, covered]

example : article28ProcedureFulfilled true true true false true true true true = true := by decide
example : article28ProcedureFulfilled true true false true true true false true = false := by decide
```

</details>

> 第四十七条　新建、改建、扩建的城市供水管道，在投入使用或者与城市公共供水管网系统连接前，应当进行清洗消毒，并经具有相应资质的水质检测机构检测合格后，方可投入使用。

[第 47 条 · 城市供水管投用前合规条件 · 查看 Lean 形式化](石家庄市城市供水用水管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市供水管投用前合规条件。新改扩建管道完成投用前法定准备且有资质机构水质检测合格才投用 -/
def newWaterPipeActivationGate (newChangedOrExpandedWaterPipe requiredPreparations qualifiedTestingInstitution passedWaterQualityTest : Bool) : Bool :=
  newChangedOrExpandedWaterPipe && requiredPreparations && qualifiedTestingInstitution && passedWaterQualityTest

theorem newWaterPipeActivationGateBoundary :
    newWaterPipeActivationGate true true true true = true ∧ newWaterPipeActivationGate true true true false = false := by decide

example : newWaterPipeActivationGate true true true true = true := by decide
example : newWaterPipeActivationGate true true true false = false := by decide
```

</details>

### [石家庄市城市园林绿化管理条例](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298)

索引公布日 2025-07-31，施行日 2025-07-31。

> 第四十五条　砍伐树木应当向园林部门提出申请，并提交下列材料：
> （一）载明拟砍伐树木的品种、数量、规格、位置等内容的申请书；
> （二）权属人意见；
> （三）树木补植计划或者补救措施。

[第 45 条 · 砍伐申请材料 · 查看 Lean 形式化](石家庄市城市园林绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 砍伐申请材料。园林部门申请材料包括载明品种、数量、规格和位置的申请书、权属人意见，以及补植计划或补救措施 -/
def fellingMaterialsComplete (species quantity dimensions location ownerOpinion replantingPlan remedy : Bool) : Bool :=
  species && quantity && dimensions && location && ownerOpinion && (replantingPlan || remedy)

theorem one_remedial_document_suffices (plan remedy : Bool) (h : plan || remedy) :
    fellingMaterialsComplete true true true true true plan remedy = true := by
  simpa [fellingMaterialsComplete] using h

example : fellingMaterialsComplete true true true true true false true = true := by decide
example : fellingMaterialsComplete true true true true false true true = false := by decide
```

</details>

> 第六十三条　井陉矿区的园林绿化管理适用本条例对县（市）的规定。

[第 63 条 · 井陉矿区适用县市园林规则 · 查看 Lean 形式化](石家庄市城市园林绿化管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 井陉矿区适用县市园林规则。井陉矿区园林绿化管理适用条例对县市的规定 -/
def jingxingLandscapingCountyRules (jingxingMiningDistrict urbanLandscapingAdministration : Bool) : Bool :=
  jingxingMiningDistrict && urbanLandscapingAdministration

theorem jingxingLandscapingCountyRulesBoundary :
    jingxingLandscapingCountyRules true true = true ∧ jingxingLandscapingCountyRules true false = false := by decide

example : jingxingLandscapingCountyRules true true = true := by decide
example : jingxingLandscapingCountyRules true false = false := by decide
```

</details>

> 第六十五条　古树是指树龄在百年以上的树木，不包括人工培育、以生产木材为主要目的的商品林中的树木。名木是指具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木。
> 本条例中古树后备资源是指树龄在五十年以上不足一百年的树木或者胸径五十公分以上的树木。

[第 65 条 · 古树后备资源年龄和胸径 · 查看 Lean 形式化](石家庄市城市园林绿化管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树后备资源年龄和胸径。后备资源满足树龄五十年以上不足一百年，或者胸径五十公分以上，模型输入为整数年及整数公分 -/
def ancientTreeReserve (ageYears diameterCm : Nat) : Prop :=
  (50 ≤ ageYears ∧ ageYears < 100) ∨ 50 ≤ diameterCm

theorem centenarian_reserve_requires_diameter (diameterCm : Nat) :
    ancientTreeReserve 100 diameterCm ↔ 50 ≤ diameterCm := by
  simp [ancientTreeReserve]

example : ancientTreeReserve 50 49 := by unfold ancientTreeReserve; decide
example : ¬ ancientTreeReserve 100 49 := by unfold ancientTreeReserve; decide
example : ancientTreeReserve 100 50 := by unfold ancientTreeReserve; decide
```

</details>

### [石家庄市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8)

索引公布日 2021-04-07，施行日 2021-05-01。

> 第十二条　城市市容和环境卫生责任区的责任要求:
> 保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为;
> 保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无渣土，按照规定扫雪铲冰;
> 保持环境卫生设施的整洁、完好；
> 建筑物退让道路红线范围内的路面无坑洼、破损。

[第 12 条 · 责任区的市容卫生要求 · 查看 Lean 形式化](石家庄市城市市容和环境卫生管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任区的市容卫生要求。责任区应保持市容环境整洁、设施整洁完好并确保建筑退让红线内路面完好 -/
def municipalSanitationZoneDuties (designatedResponsibilityArea orderlyAppearance cleanEnvironment maintainedSanitationFacilities soundSetbackPavement : Bool) : Bool :=
  designatedResponsibilityArea && orderlyAppearance && cleanEnvironment && maintainedSanitationFacilities && soundSetbackPavement

theorem municipalSanitationZoneDutiesBoundary :
    municipalSanitationZoneDuties true true true true true = true ∧ municipalSanitationZoneDuties true true true true false = false := by decide

example : municipalSanitationZoneDuties true true true true true = true := by decide
example : municipalSanitationZoneDuties true true true true false = false := by decide
```

</details>

> 第五十三条　市、县（市、区）城市管理部门应当加强执法监督，对本辖区内违反城市市容和环境卫生管理的行为，有权责成下级有关部门依法查处；也可以根据工作需要，对违法行为直接予以查处。
> 对同一时间、地点的违法行为，不得给予两次以上的罚款。

[第 53 条 · 同一时间地点同一违法行为的罚款次数 · 查看 Lean 形式化](石家庄市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一时间地点同一违法行为的罚款次数。同一违法行为在同一时间、同一地点最多受到一次罚款 -/
def sameViolationFineCount (count : Nat) : Prop :=
  count < 2

theorem sameViolationFineCount_iff_zero_or_one (count : Nat) :
    sameViolationFineCount count ↔ count = 0 ∨ count = 1 := by
  unfold sameViolationFineCount
  omega

example : sameViolationFineCount 1 := by
  unfold sameViolationFineCount
  decide
example : ¬ sameViolationFineCount 2 := by
  unfold sameViolationFineCount
  decide
```

</details>

> 第六十条　本条例规定的行政处罚，除明确规定由其他部门实施外，均由所在地县级以上人民政府城市管理部门实施。
> 本条例所规定的行政处罚权可以依法由乡镇、街道办事处行使。

[第 60 条 · 行政处罚实施部门及基层依法行使 · 查看 Lean 形式化](石家庄市城市市容和环境卫生管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚实施部门及基层依法行使。未明确指定其他部门时由所在地县级以上人民政府城市管理部门实施。乡镇和街道办事处可以依法行使处罚权 -/
inductive PenaltyActor where
  | territorialUrbanManagementAtCountyOrAbove
  | expresslyDesignatedOtherDepartment
  | townshipOrSubdistrict
  deriving DecidableEq

def penaltyAuthority (otherDepartmentDesignated lawfulGrassrootsExercise : Bool)
    (actor : PenaltyActor) : Prop :=
  match actor with
  | .territorialUrbanManagementAtCountyOrAbove => otherDepartmentDesignated = false
  | .expresslyDesignatedOtherDepartment => otherDepartmentDesignated = true
  | .townshipOrSubdistrict => lawfulGrassrootsExercise = true

theorem localPenaltyAuthority_iff_prescribedActors (lawfulGrassrootsExercise : Bool)
    (actor : PenaltyActor) :
    penaltyAuthority false lawfulGrassrootsExercise actor ↔
      actor = .territorialUrbanManagementAtCountyOrAbove ∨
        (actor = .townshipOrSubdistrict ∧ lawfulGrassrootsExercise = true) := by
  cases actor <;> simp [penaltyAuthority]

example : penaltyAuthority true false .expresslyDesignatedOtherDepartment := by
  unfold penaltyAuthority
  decide
example : ¬ penaltyAuthority true false .territorialUrbanManagementAtCountyOrAbove := by
  unfold penaltyAuthority
  decide
example : ¬ penaltyAuthority false false .townshipOrSubdistrict := by
  unfold penaltyAuthority
  decide
```

</details>

### [石家庄市城市市政工程设施管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb)

索引公布日 2025-04-02，施行日 2025-05-01。

> 第五条　市政工程设施建设应当纳入国土空间规划。以市政工程设施为载体建设的各类管线、建筑物、构筑物，应当与市政工程设施统一规划、同步建设。

[第 5 条 · 以市政工程设施为载体的管线、建筑物及构筑物建设 · 查看 Lean 形式化](石家庄市城市市政工程设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以市政工程设施为载体的管线、建筑物及构筑物建设。市政工程设施纳入国土空间规划，依附项目须统一规划且同步建设。 -/
def associatedProjectConforms (inSpatialPlan plannedTogether builtTogether : Bool) : Bool :=
  inSpatialPlan && plannedTogether && builtTogether

theorem synchronizedConstructionRequired (builtTogether : Bool) :
    associatedProjectConforms true true builtTogether = builtTogether := by
  rfl

example : associatedProjectConforms true true true = true := by decide
example : associatedProjectConforms true false true = false := by decide
```

</details>

> 第八条　新建、改建、扩建市政工程设施，应当严格执行技术标准，注重工程经济性，未经验收或者验收不合格的，不得交付使用，并实行保修制度。

[第 8 条 · 新建、改建或扩建市政工程设施的交付验收 · 查看 Lean 形式化](石家庄市城市市政工程设施管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建或扩建市政工程设施的交付验收。未经验收或验收不合格均不得交付使用。 -/
def meetsDeliveryInspection (inspectionCompleted inspectionPassed : Bool) : Bool :=
  inspectionCompleted && inspectionPassed

theorem deliveryRequiresCompletedAndPassingInspection (completed passed : Bool)
    (h : meetsDeliveryInspection completed passed = true) :
    completed = true ∧ passed = true := by
  exact Bool.and_eq_true_iff.mp h

example : meetsDeliveryInspection true true = true := by decide
example : meetsDeliveryInspection false false = false := by decide
example : meetsDeliveryInspection true false = false := by decide
```

</details>

> 第四十三条　本条例中桥下空间指城市桥梁下方垂直投影范围内的可使用空间。不包括河道、铁路、轨道、道路等特殊地形或者功能区域。

[第 43 条 · 城市桥梁桥下空间术语及排除 · 查看 Lean 形式化](石家庄市城市市政工程设施管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市桥梁桥下空间术语及排除。桥梁垂直投影内可使用空间属桥下空间，河道铁路轨道道路等特殊区除外 -/
def usableSpaceUnderUrbanBridge (withinUrbanBridgeVerticalProjection usableSpace listedSpecialArea : Bool) : Bool :=
  withinUrbanBridgeVerticalProjection && usableSpace && !listedSpecialArea

theorem usableSpaceUnderUrbanBridgeBoundary :
    usableSpaceUnderUrbanBridge true true false = true ∧ usableSpaceUnderUrbanBridge true true true = false := by decide

example : usableSpaceUnderUrbanBridge true true false = true := by decide
example : usableSpaceUnderUrbanBridge true true true = false := by decide
```

</details>

### [石家庄市城市排水管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32)

国家库快照版本 4028abcc612777930161281b1d425c32。

> 第二条　本条例适用于本市建成区和县（市、矿区）人民政府所在地城区以及市级以上开发区范围内排水的规划、建设、维护和监督管理。
> 前款规定以外的建制镇的城区，经上一级人民政府决定，可以参照本条例执行。

[第 2 条 · 适用区域与参照执行 · 查看 Lean 形式化](石家庄市城市排水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用区域与参照执行。三个列明区域直接适用，其他建制镇城区须经上一级人民政府决定方可参照执行 -/
def directApplication (builtUpArea countySeatUrbanArea qualifiedDevelopmentZone : Bool) : Bool :=
  builtUpArea || countySeatUrbanArea || qualifiedDevelopmentZone

def referenceApplication (directlyCovered townUrbanArea higherGovernmentDecision : Bool) : Bool :=
  !directlyCovered && townUrbanArea && higherGovernmentDecision

theorem referenceRequiresTownUrbanArea (covered decision : Bool) :
    referenceApplication covered false decision = false := by
  cases covered <;> rfl

example : referenceApplication (directApplication false false false) true true = true := by decide
example : referenceApplication (directApplication false false true) true true = false := by decide
```

</details>

> 第二十七条　排水户应当按照许可的排水种类、总量、时限、排放口位置和数量、排放的污染物种类和浓度等排放污水。

[第 27 条 · 排水许可事项的遵守 · 查看 Lean 形式化](石家庄市城市排水管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排水许可事项的遵守。排放须符合许可载明的排水种类、总量、时限、排放口位置和数量及污染物种类和浓度 -/
def followsDischargePermit (kind volume duration outletLocation outletCount pollutantKind concentration : Bool) : Bool :=
  kind && volume && duration && outletLocation && outletCount && pollutantKind && concentration

theorem excessVolumeFailsPermitCompliance (kind duration location count pollutant concentration : Bool) :
    followsDischargePermit kind false duration location count pollutant concentration = false := by
  cases kind <;> rfl

example : followsDischargePermit true true true true true true true = true := by decide
example : followsDischargePermit true true true true false true true = false := by decide
```

</details>

> 第三十七条　在防护范围内，有关单位从事爆破、钻探、打桩、顶进、挖掘、取土、运输等可能影响城市公共排水设施安全活动的，应当与养护维修责任单位共同制定设施保护方案，并采取相应的安全防护措施。

[第 37 条 · 防护范围内作业的保护方案义务 · 查看 Lean 形式化](石家庄市城市排水管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防护范围内作业的保护方案义务。单位在防护范围内从事可能影响设施安全的活动，应同养护维修责任单位制定保护方案 -/
def drainageProtectionPlanCoordination (withinStatutoryProtectionArea activityMayAffectDrainageSafety protectionPlanAgreedWithMaintenanceParty : Bool) : Bool :=
  withinStatutoryProtectionArea && activityMayAffectDrainageSafety && protectionPlanAgreedWithMaintenanceParty

theorem drainageProtectionPlanCoordinationBoundary :
    drainageProtectionPlanCoordination true true true = true ∧ drainageProtectionPlanCoordination true true false = false := by decide

example : drainageProtectionPlanCoordination true true true = true := by decide
example : drainageProtectionPlanCoordination true true false = false := by decide
```

</details>

### [石家庄市城市更新条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c)

索引公布日 2023-12-02，施行日 2023-12-31。

> 第十二条　市、县（市）城市更新部门或者工作机构会同有关部门编制更新单元策划方案，经城市更新专家委员会论证后，报本级人民政府批准。
> 更新单元策划方案以城市更新规划为指引，综合考虑未来发展定位、存量更新资源、公共要素配置、空间布局等因素，确定更新总量控制、规划调整建议、更新项目划定等相关内容。
> 更新单元作为具备城市更新价值相对成片的区域，可以包含一个或者多个更新项目。

[第 12 条 · 第一款策划方案报批 · 查看 Lean 形式化](石家庄市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款策划方案报批。市、县（市）城市更新部门或者工作机构会同有关部门编制，并经城市更新专家委员会论证后，报本级人民政府批准 -/
def readyForPlanSubmission (jointlyPrepared expertCommitteeReviewed : Bool) : Bool :=
  jointlyPrepared && expertCommitteeReviewed

theorem noSubmissionBeforeExpertReview (jointlyPrepared : Bool) :
    readyForPlanSubmission jointlyPrepared false = false := by
  simp [readyForPlanSubmission]

example : readyForPlanSubmission true true = true := by decide
example : readyForPlanSubmission false true = false := by decide
```

</details>

> 第二十条　更新项目实施主体应当在项目建设完成后组织竣工验收。对于需要无偿移交的基础设施和公共服务设施等，更新项目实施主体应当做好移交工作。

[第 20 条 · 项目实施主体验收及移交义务 · 查看 Lean 形式化](石家庄市城市更新条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目实施主体验收及移交义务。项目建设完成触发组织竣工验收义务；对需要无偿移交的基础设施和公共服务设施等，应做好移交工作 -/
def projectDuties (constructionCompleted facilityRequiresFreeTransfer : Bool) : Bool × Bool :=
  (constructionCompleted, facilityRequiresFreeTransfer)

theorem completedProjectWithFreeTransfer_requiresBoth :
    projectDuties true true = (true, true) := by decide

example : projectDuties true false = (true, false) := by decide
example : projectDuties false false = (false, false) := by decide
```

</details>

> 第四十四条　石家庄高新技术产业开发区、石家庄经济技术开发区、井陉矿区的城市更新工作，参照本条例对县（市）的相关规定执行。

[第 44 条 · 列举地区参照县市规定 · 查看 Lean 形式化](石家庄市城市更新条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举地区参照县市规定。高新区经开区及井陉矿区城市更新参照县市规定 -/
def urbanRenewalComparableCountyRules (highTechZone economicDevelopmentZone jingxingMiningDistrict urbanRenewalWork : Bool) : Bool :=
  (highTechZone || economicDevelopmentZone || jingxingMiningDistrict) && urbanRenewalWork

theorem urbanRenewalComparableCountyRulesBoundary :
    urbanRenewalComparableCountyRules true true true true = true ∧ urbanRenewalComparableCountyRules true true true false = false := by decide

example : urbanRenewalComparableCountyRules true true true true = true := by decide
example : urbanRenewalComparableCountyRules true true true false = false := by decide
```

</details>

### [石家庄市城市管理综合执法条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2)

索引公布日 2019-05-30，施行日 2019-07-01。

> 第二十六条　城市管理综合行政执法部门对先行登记保存的工具或者有关物品应当填写登记表，并由执法人员、违法行为人或者见证人签字。违法行为人拒绝签字的，由执法人员注明。登记表一式三份，当场交付违法行为人一份。

[第 26 条 · 登记表份数及交付 · 查看 Lean 形式化](石家庄市城市管理综合执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记表份数及交付。登记表一式三份，须向违法行为人当场交付一份 -/
def satisfiesRegistrationCopyRule (total deliveredOnSiteToActor : Nat) : Bool :=
  decide (total = 3 ∧ deliveredOnSiteToActor = 1)

theorem threeCopiesAndImmediateDeliverySuffice :
    satisfiesRegistrationCopyRule 3 1 = true := by decide

example : satisfiesRegistrationCopyRule 3 1 = true := by decide
example : satisfiesRegistrationCopyRule 2 1 = false := by decide
example : satisfiesRegistrationCopyRule 3 0 = false := by decide
```

</details>

> 第四十六条　本条例中十五日以内期限的规定是指工作日，不含法定节假日。

[第 46 条 · 条例规定的日数期限 · 查看 Lean 形式化](石家庄市城市管理综合执法条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例规定的日数期限。十五日以内的规定期限按工作日计且不含法定节假日 -/
def usesWorkingDayRule (statedDays : Nat) : Bool :=
  decide (statedDays ≤ 15)

def countsUnderShortDeadlineRule (statedDays : Nat) (workingDay legalHoliday : Bool) :
    Bool :=
  usesWorkingDayRule statedDays && workingDay && !legalHoliday

theorem holidayExcludedAtFifteenDays (workingDay : Bool) :
    countsUnderShortDeadlineRule 15 workingDay true = false := by
  cases workingDay <;> decide

example : countsUnderShortDeadlineRule 15 true false = true := by decide
example : countsUnderShortDeadlineRule 15 true true = false := by decide
example : usesWorkingDayRule 16 = false := by decide
```

</details>

### [石家庄市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6)

索引公布日 2016-12-05，施行日 2017-01-01。

> 第十五条　企业事业单位和其他生产经营者向大气排放污染物的，浓度不得超过国家和省、市规定的排放标准，重点大气污染物排放总量不得超过总量控制指标。

[第 15 条 · 大气排放限值 · 查看 Lean 形式化](石家庄市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大气排放限值。排放浓度不得超过适用标准，重点大气污染物排放总量还不得超过控制指标。 -/
def emissionLimitsMet (isKey : Bool) (concentration limit total cap : Nat) : Bool :=
  decide (concentration ≤ limit) && (!isKey || decide (total ≤ cap))

theorem keyPollutantRequiresTotalLimit (concentration limit total cap : Nat)
    (h : cap < total) :
    emissionLimitsMet true concentration limit total cap = false := by
  have bounds : ¬ total ≤ cap := Nat.not_le_of_gt h
  simp [emissionLimitsMet, bounds]

example : emissionLimitsMet true 2 2 5 5 = true := by decide
example : emissionLimitsMet true 2 2 6 5 = false := by decide
example : emissionLimitsMet false 3 2 1 5 = false := by decide
```

</details>

> 第四十条　裸露地面应当由下列单位或个人采取绿化、硬化或者透水铺装等方法防治扬尘污染：
> （一）国有土地由使用人或管理人负责；
> （二）没有使用人或管理人的国有土地，由市、县级人民政府确定的部门负责；
> （三）城市建成区和市、县级人民政府划定区域内的集体土地，由所有人、使用人负责。

[第 40 条 · 裸露地面扬尘防治责任主体 · 查看 Lean 形式化](石家庄市大气污染防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 裸露地面扬尘防治责任主体。国有土地由使用人或管理人负责，无使用人或管理人时由市县政府确定的部门负责；规定区域内的集体土地由所有人、使用人负责。 -/
inductive DustResponsibility where
  | userOrManager
  | designatedDepartment
  | collectiveOwnerAndUser
  deriving BEq, DecidableEq

def bareLandResponsibility (stateOwned hasUser hasManager inDesignatedArea : Bool) :
    Option DustResponsibility :=
  if stateOwned then
    if hasUser || hasManager then some .userOrManager else some .designatedDepartment
  else if inDesignatedArea then some .collectiveOwnerAndUser else none

theorem unusedStateLandAssignedToDepartment (inDesignatedArea : Bool) :
    bareLandResponsibility true false false inDesignatedArea = some .designatedDepartment := by
  rfl

example : bareLandResponsibility true false true false = some .userOrManager := by decide
example : bareLandResponsibility false true false true = some .collectiveOwnerAndUser := by decide
example : bareLandResponsibility false true false false = none := by decide
```

</details>

### [石家庄市实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560)

索引公布日 2024-09-30，施行日 2024-09-30。

> 第五条　工会各级组织以宪法为根本活动准则，按照《中华人民共和国工会法》和《中国工会章程》独立自主地开展工作，依法行使权利和履行义务。

[第 5 条 · 工会活动准则与依法独立开展工作 · 查看 Lean 形式化](石家庄市实施《中华人民共和国工会法》办法.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会活动准则与依法独立开展工作。各级工会以宪法为根本活动准则，依工会法及中国工会章程独立开展工作，依法行权履责 -/
def unionActivityStandards (constitution unionLaw charter : Bool) : Bool :=
  constitution && unionLaw && charter

theorem charter_is_required_for_union_activity (constitution unionLaw : Bool) :
    unionActivityStandards constitution unionLaw false = false := by
  cases constitution <;> cases unionLaw <;> decide

example : unionActivityStandards true true true = true := by decide
example : unionActivityStandards true true false = false := by decide
```

</details>

> 第十一条　市、县（市、区）总工会、产业工会具有社会团体法人资格。基层工会组织具备《中华人民共和国民法典》规定的法人条件的，按照属地原则，根据工会组织、经费收缴关系，由基层工会提出申请，经县级以上总工会核准登记后，即具有社会团体法人资格。

[第 11 条 · 基层工会登记取得法人资格 · 查看 Lean 形式化](石家庄市实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层工会登记取得法人资格。基层工会具备民法典规定的法人条件，按属地原则和组织、经费收缴关系提出申请，经县级以上总工会核准登记后取得社会团体法人资格 -/
def grassrootsAcquiresLegalPersonhood
    (civilCodeConditions properTerritorialAndUnionRelationship
      appliedByGrassrootsUnion registeredByFederationAtOrAboveCounty : Bool) : Bool :=
  civilCodeConditions && properTerritorialAndUnionRelationship &&
    appliedByGrassrootsUnion && registeredByFederationAtOrAboveCounty

theorem applicationAloneDoesNotConferLegalPersonhood :
    grassrootsAcquiresLegalPersonhood true true true false = false := by decide

example : grassrootsAcquiresLegalPersonhood true true true true = true := by decide
example : grassrootsAcquiresLegalPersonhood false true true true = false := by decide
```

</details>

> 第十三条　工会设女职工委员会。女会员不足十人的基层工会设女职工委员。

[第 13 条 · 女职工委员会和委员设置 · 查看 Lean 形式化](石家庄市实施《中华人民共和国工会法》办法.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 女职工委员会和委员设置。工会设女职工委员会，女会员不足十人的基层工会设女职工委员 -/
inductive WomensRepresentation where
  | committee | individualMember
  deriving DecidableEq

def womensRepresentation (grassroots : Bool) (womenMembers : Nat) : WomensRepresentation :=
  if grassroots && decide (womenMembers < 10) then .individualMember else .committee

theorem grassroots_member_threshold (womenMembers : Nat) :
    womensRepresentation true womenMembers = .individualMember ↔ womenMembers < 10 := by
  by_cases h : womenMembers < 10 <;> simp [womensRepresentation, h]

example : womensRepresentation true 9 = .individualMember := by decide
example : womensRepresentation true 10 = .committee := by decide
```

</details>

> 第十九条　县级以上人民政府与同级工会，每年至少召开一次联席会议，通报政府的重要工作部署和实施措施，研究工会反映的职工群众的意见和要求。

[第 19 条 · 县级以上人民政府和同级工会联席会议频次 · 查看 Lean 形式化](石家庄市实施《中华人民共和国工会法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府和同级工会联席会议频次。该层级的政府和同级工会每年须召开至少一次联席会议 -/
def annualMeetingFrequencyFallsShort
    (countyOrAbove sameLevelUnion : Bool) (jointMeetings : Nat) : Prop :=
  countyOrAbove = true ∧ sameLevelUnion = true ∧ jointMeetings < 1

theorem applicableFrequencyFallsShortIffZero (jointMeetings : Nat) :
    annualMeetingFrequencyFallsShort true true jointMeetings ↔ jointMeetings = 0 := by
  cases jointMeetings <;> simp [annualMeetingFrequencyFallsShort]

example : annualMeetingFrequencyFallsShort true true 0 := by
  unfold annualMeetingFrequencyFallsShort
  decide
example : ¬ annualMeetingFrequencyFallsShort true true 1 := by
  unfold annualMeetingFrequencyFallsShort
  decide
```

</details>

> 第二十六条　根据政府委托，工会与有关部门共同做好劳动模范和先进生产（工作）者的评选、表彰、培养和管理工作。

[第 26 条 · 政府委托下共同履行劳模和先进工作者管理职责 · 查看 Lean 形式化](石家庄市实施《中华人民共和国工会法》办法.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府委托下共同履行劳模和先进工作者管理职责。受政府委托时工会与有关部门共同评选、表彰、培养和管理劳动模范与先进生产工作者 -/
inductive Honoree where
  | modelWorker | advancedProducerOrWorker | other

def jointHonoreeDuty (governmentEntrusted : Bool) : Honoree → Bool
  | .modelWorker | .advancedProducerOrWorker => governmentEntrusted
  | .other => false

theorem entrustment_covers_both_honoree_categories (entrusted : Bool)
    (h : entrusted = true) :
    jointHonoreeDuty entrusted .modelWorker = true ∧
    jointHonoreeDuty entrusted .advancedProducerOrWorker = true := by
  subst entrusted
  decide

example : jointHonoreeDuty true .advancedProducerOrWorker = true := by decide
example : jointHonoreeDuty false .modelWorker = false := by decide
```

</details>

> 第三十八条　市、县（市、区）工会离休、退休人员的待遇，与国家机关工作人员同等对待。

[第 38 条 · 市县级工会离休退休人员待遇 · 查看 Lean 形式化](石家庄市实施《中华人民共和国工会法》办法.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县级工会离休退休人员待遇。市级与县级工会离休、退休人员按国家机关工作人员同等待遇 -/
inductive UnionLevel where
  | municipal | countyLevel | other
inductive UnionStatus where
  | retiredCadre | retiredStaff | active
inductive TreatmentStandard where
  | governmentStaff
  deriving DecidableEq

def unionTreatment : UnionLevel → UnionStatus → Option TreatmentStandard
  | .municipal, .retiredCadre | .municipal, .retiredStaff
  | .countyLevel, .retiredCadre | .countyLevel, .retiredStaff => some .governmentStaff
  | _, _ => none

theorem covered_union_retirees_receive_equal_treatment :
    unionTreatment .municipal .retiredStaff = some .governmentStaff ∧
    unionTreatment .countyLevel .retiredCadre = some .governmentStaff := by decide

example : unionTreatment .countyLevel .retiredStaff = some .governmentStaff := by decide
example : unionTreatment .municipal .active = none := by decide
```

</details>

### [石家庄市岗南黄壁庄水库饮用水水源污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24)

索引公布日 2023-09-25，施行日 2023-09-25。

> 第四条　市人民政府及有关县、区人民政府应当帮助因保护两库饮用水水源水质而关闭、停产（业）的企业，网箱养鱼户做好转产和人员的安置工作。

[第 4 条 · 地方政府协助转产和人员安置 · 查看 Lean 形式化](石家庄市岗南黄壁庄水库饮用水水源污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府协助转产和人员安置。因保护两库饮用水水源水质而关闭或停产停业的企业及网箱养鱼户，适用转产及人员安置的政府协助。 -/
inductive AssistanceRecipient where
  | enterprise (closed suspended : Bool)
  | cageFishFarmer
  | other

def transitionAssistanceRequired (recipient : AssistanceRecipient)
    (affectedByWaterProtection : Bool) : Bool :=
  affectedByWaterProtection &&
    (match recipient with
    | .enterprise closed suspended => closed || suspended
    | .cageFishFarmer => true
    | .other => false)

theorem qualifying_enterprise_needs_water_protection_cause
    (closed suspended protectionCause : Bool)
    (eligible : transitionAssistanceRequired (.enterprise closed suspended) protectionCause = true) :
    protectionCause = true ∧ (closed || suspended) = true := by
  cases protectionCause <;> simp_all [transitionAssistanceRequired]

example : transitionAssistanceRequired (.enterprise false true) true = true := by decide
example : transitionAssistanceRequired (.enterprise false false) true = false := by decide
example : transitionAssistanceRequired .cageFishFarmer true = true := by decide
```

</details>

> 第十条　在两库饮用水水源二级保护区以外以地表分水岭为界，本市行政区域内黄壁庄水库上游滹沱河水系范围为准保护区。

[第 10 条 · 准保护区地理边界 · 查看 Lean 形式化](石家庄市岗南黄壁庄水库饮用水水源污染防治条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 准保护区地理边界。二级保护区以外、地表分水岭内且市域内的黄壁庄水库上游滹沱河水系属准保护区 -/
def waterSourceQuasiProtectionArea (outsideSecondaryZone withinWatershed withinCity upstreamHutuoSystem : Bool) : Bool :=
  outsideSecondaryZone && withinWatershed && withinCity && upstreamHutuoSystem

theorem waterSourceQuasiProtectionAreaBoundary :
    waterSourceQuasiProtectionArea true true true true = true ∧ waterSourceQuasiProtectionArea true true true false = false := by decide

example : waterSourceQuasiProtectionArea true true true true = true := by decide
example : waterSourceQuasiProtectionArea true true true false = false := by decide
```

</details>

> 第十一条　两库内的水源水质标准按国家地表水环境质量标准中的二类标准执行。

[第 11 条 · 两库水质标准 · 查看 Lean 形式化](石家庄市岗南黄壁庄水库饮用水水源污染防治条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两库水质标准。两库内的水源执行国家地表水环境质量二类标准 -/
def waterQualityClassTwoApplies (insideEitherReservoir drinkingWaterSource : Bool) : Bool :=
  insideEitherReservoir && drinkingWaterSource

theorem waterQualityClassTwoAppliesBoundary :
    waterQualityClassTwoApplies true true = true ∧ waterQualityClassTwoApplies true false = false := by decide

example : waterQualityClassTwoApplies true true = true := by decide
example : waterQualityClassTwoApplies true false = false := by decide
```

</details>

> 第二十五条　生态环境主管部门查处违法行为时，发现涉嫌犯罪的，应当向公安机关或检察机关移送。公安机关或检察机关应当对生态环境主管部门移送的案件进行审查，作出立案或不予立案决定。

[第 25 条 · 生态环境主管部门查处时发现涉嫌犯罪的移送义务 · 查看 Lean 形式化](石家庄市岗南黄壁庄水库饮用水水源污染防治条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境主管部门查处时发现涉嫌犯罪的移送义务。生态环境主管部门在查处违法行为时发现涉嫌犯罪，应当移送公安机关或检察机关。 -/
def caseReferralRequired (environmentalAuthority investigatingViolation suspectedCrime : Bool) : Bool :=
  environmentalAuthority && investigatingViolation && suspectedCrime

theorem referral_requires_admin_enforcement_and_suspicion
    (environmentalAuthority investigatingViolation suspectedCrime : Bool)
    (required : caseReferralRequired environmentalAuthority investigatingViolation suspectedCrime = true) :
    investigatingViolation = true ∧ suspectedCrime = true := by
  cases environmentalAuthority <;> cases investigatingViolation <;> cases suspectedCrime <;>
    simp_all [caseReferralRequired]

example : caseReferralRequired true true true = true := by decide
example : caseReferralRequired true true false = false := by decide
example : caseReferralRequired false true true = false := by decide
```

</details>

### [石家庄市市花管理规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211)

索引公布日 2026-07-28，施行日 2026-09-01。

> 第三条　本规定适用于本市市、县中心城区及乡镇政府驻地内市花的规划、建设、保护、管理、推广等相关活动。

[第 3 条 · 第三条市花相关活动的地域和事项范围 · 查看 Lean 形式化](石家庄市市花管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条市花相关活动的地域和事项范围。市、县中心城区及乡镇政府驻地内的市花相关活动适用本规定 -/
inductive FlowerArea where
  | municipalCenter | countyCenter | townshipSeat | outside

inductive FlowerActivity where
  | planning | construction | protection | management | promotion
  | otherFlowerRelated | unrelated

def flowerRuleApplies (area : FlowerArea) (activity : FlowerActivity) : Bool :=
  match area, activity with
  | .outside, _ | _, .unrelated => false
  | _, _ => true

theorem outsideScopeForListedActivities (activity : FlowerActivity) :
    flowerRuleApplies .outside activity = false := by
  cases activity <;> rfl

example : flowerRuleApplies .townshipSeat .promotion = true := by decide
example : flowerRuleApplies .outside .protection = false := by decide
example : flowerRuleApplies .countyCenter .unrelated = false := by decide
```

</details>

> 第十二条　市、县级人民政府应当支持市花科研项目试验研究，做好科技成果推广工作。
> 鼓励科研院所、高等学校等企业事业单位开展市花优良品种选育、栽培技术创新、病虫害绿色防控等研究，支持相关技术成果转化应用。

[第 12 条 · 第十二条第一款政府支持与推广义务 · 查看 Lean 形式化](石家庄市市花管理规定.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第一款政府支持与推广义务。市级、县级人民政府均应支持市花科研项目试验研究并做好科技成果推广 -/
inductive FlowerGovernmentLevel where
  | municipal | county | township

def flowerGovernmentDutiesSatisfied (level : FlowerGovernmentLevel)
    (researchSupport promotesResults : Bool) : Bool :=
  match level with
  | .municipal | .county => researchSupport && promotesResults
  | .township => true

theorem governmentStillOwesPromotion
    (level : FlowerGovernmentLevel)
    (covered : level = .municipal ∨ level = .county)
    (promotesResults : Bool) :
    flowerGovernmentDutiesSatisfied level true promotesResults = promotesResults := by
  rcases covered with h | h <;> rw [h] <;> rfl

example : flowerGovernmentDutiesSatisfied .county true true = true := by decide
example : flowerGovernmentDutiesSatisfied .municipal true false = false := by decide
```

</details>

### [石家庄市教育设施规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a)

索引公布日 2024-11-30，施行日 2024-12-31。

> 第十四条　城市新建中小学、幼儿园设置规模和占地面积，应当符合下列规定：
> （一）每十万人设置不少于一所普通高级中学，生均占地面积不低于三十一平方米，总用地面积不少于一百亩。
> （二）每千人按照三十名初中生计算建设相应规模初级中学。每二万四千人至六万四千人设置不少于一所十八班至四十八班初级中学，生均占地面积不低于三十一平方米。
> （三）每千人按照六十名小学生计算建设相应规模小学。每一万二千人至二万四千人设置不少于一所十八班至三十六班小学，生均占地面积不低于二十六平方米。
> （四）每千人按照三十名学龄前儿童计算建设相应规模幼儿园。每六千人至一万二千人设置不少于一所六班至十二班幼儿园，生均占地面积不低于二十三平方米。
> 寄宿制学校应当根据需要适当增加占地面积。九年一贯制学校规划占地面积不小于相应小学和初级中学分别占地面积之和。因用地形状不规则而无法满足总平面布局要求的学校，应当适当增加占地面积。

[第 14 条 · 城市新建普通高级中学的划定服务单元 · 查看 Lean 形式化](石家庄市教育设施规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市新建普通高级中学的划定服务单元。每十万人至少设置一所普通高中，生均用地面积至少三十一平方米，总用地面积至少一百亩 -/
def article14HighSchoolCompliant (schools perStudentSquareMeters totalMu : Nat) : Prop :=
  1 ≤ schools ∧ 31 ≤ perStudentSquareMeters ∧ 100 ≤ totalMu

theorem highSchoolMinimumInPopulationUnit (schools perStudentSquareMeters totalMu : Nat)
    (perStudent : 31 ≤ perStudentSquareMeters) (total : 100 ≤ totalMu) :
    article14HighSchoolCompliant schools perStudentSquareMeters totalMu ↔ 1 ≤ schools := by
  constructor
  · intro compliant
    exact compliant.1
  · intro minimum
    exact ⟨minimum, perStudent, total⟩

example : article14HighSchoolCompliant 1 31 100 := by
  unfold article14HighSchoolCompliant
  decide

example : ¬ article14HighSchoolCompliant 1 31 99 := by
  unfold article14HighSchoolCompliant
  decide
```

</details>

> 第二十条　对有权属争议的教育用地，在争议解决前，任何单位和个人不得改变土地利用现状。

[第 20 条 · 教育用地现状保护 · 查看 Lean 形式化](石家庄市教育设施规划建设管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育用地现状保护。教育用地权属争议未解决时禁止改变土地利用现状 -/
def article20ProhibitsChange (educationalLand ownershipDispute resolved : Bool) : Bool :=
  educationalLand && ownershipDispute && !resolved

theorem pendingOwnershipDisputeBarsLandUseChange (resolved : Bool) :
    article20ProhibitsChange true true resolved = !resolved := by
  rfl

example : article20ProhibitsChange true true false = true := by decide
example : article20ProhibitsChange true true true = false := by decide
example : article20ProhibitsChange false true false = false := by decide
```

</details>

> 第三十六条　井陉矿区的教育设施规划管理适用本条例对县域教育设施规划的规定。

[第 36 条 · 教育设施县域规则的适用 · 查看 Lean 形式化](石家庄市教育设施规划建设管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育设施县域规则的适用。井陉矿区教育设施规划管理适用县域教育设施规划规定 -/
def jingxingEducationPlanningReference (jingxingMiningDistrict educationFacilityPlanningAdministration : Bool) : Bool :=
  jingxingMiningDistrict && educationFacilityPlanningAdministration

theorem jingxingEducationPlanningReferenceBoundary :
    jingxingEducationPlanningReference true true = true ∧ jingxingEducationPlanningReference true false = false := by decide

example : jingxingEducationPlanningReference true true = true := by decide
example : jingxingEducationPlanningReference true false = false := by decide
```

</details>

### [石家庄市数字经济促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32)

索引公布日 2023-12-04，施行日 2023-12-31。

> 第十二条　除法律、法规另有规定外，数字基础设施建设可以采取政府投资、政企合作、特许经营等多种方式；符合条件的各类市场主体和社会资本，有权平等参与数字基础设施投资、建设和运营。

[第 12 条 · 数字基础设施平等参与 · 查看 Lean 形式化](石家庄市数字经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字基础设施平等参与。法律、法规无特别规定且主体符合条件时，适用本条的平等参与保障 -/
def generalEqualParticipationApplies (qualified specialRule : Bool) : Bool :=
  qualified && !specialRule

theorem specialRuleLimitsEqualParticipation (qualified : Bool) :
    generalEqualParticipationApplies qualified true = false := by
  cases qualified <;> decide

example : generalEqualParticipationApplies true false = true := by decide
example : generalEqualParticipationApplies false false = false := by decide
```

</details>

> 第五十九条　市、县（市、区）人民政府及其有关部门应当对数字经济领域的新技术、新产业、新业态、新模式在法律法规允许的范围内实行包容审慎监管。
> 促进数字经济发展工作中出现失误或者偏差，但同时符合下列条件的，对有关单位和个人不作负面评价：
> （一）符合国家、省、市确定的改革方向；
> （二）未违反法律、法规禁止性、义务性规定；
> （三）决策程序符合法律、法规规定；
> （四）勤勉尽责、未牟取私利；
> （五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。

[第 59 条 · 失误或偏差的评价保护 · 查看 Lean 形式化](石家庄市数字经济促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 失误或偏差的评价保护。五项条件须同时符合，第五项可通过主动挽回损失、消除不良影响或者有效阻止危害结果发生满足 -/
def negativeEvaluationProtection
    (mistakeOrDeviation reformAligned obeysProhibitionsAndDuties lawfulDecision
      diligent privateGain lossRecovered adverseEffectsRemoved harmPrevented : Bool) : Bool :=
  mistakeOrDeviation && reformAligned && obeysProhibitionsAndDuties && lawfulDecision &&
    diligent && !privateGain && (lossRecovered || adverseEffectsRemoved || harmPrevented)

theorem privateGainBlocksEvaluationProtection (recovered removed prevented : Bool) :
    negativeEvaluationProtection true true true true true true recovered removed prevented =
      false := by
  simp [negativeEvaluationProtection]

example : negativeEvaluationProtection true true true true true false false true false =
    true := by decide
example : negativeEvaluationProtection true true true true true false false false false =
    false := by decide
```

</details>

### [石家庄市正定古城保护条例](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5)

索引公布日 2019-09-28，施行日 2019-10-01。

> 第二十条　史料有记载且影响较大、已经消失的历史景观，在不影响古城历史风貌并依法履行审批程序的前提下，可以按照历史记载进行景观恢复。

[第 20 条 · 历史景观恢复 · 查看 Lean 形式化](石家庄市正定古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史景观恢复。史料记载、影响较大且已经消失的历史景观，在不影响古城历史风貌并依法履行审批程序时，可以依历史记载恢复。 -/
def recordedRestorationPermitted
    (documented significant disappeared harmsHistoricCharacter approved : Bool) : Bool :=
  documented && significant && disappeared && !harmsHistoricCharacter && approved

theorem approvalRequiredForRecordedRestoration
    (documented significant disappeared harmsHistoricCharacter : Bool) :
    recordedRestorationPermitted documented significant disappeared harmsHistoricCharacter false =
      false := by
  simp [recordedRestorationPermitted]

example : recordedRestorationPermitted true true true false true = true := by decide
example : recordedRestorationPermitted true true true true true = false := by decide
```

</details>

> 第四十三条　违反本条例第十六条规定，破坏历史街区风貌的新建、扩建活动，由正定县人民政府负责行使城乡规划处罚权的部门责令停止施工，限期恢复原状，处建设工程造价百分之五以上百分之十以下的罚款;无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。

[第 43 条 · 破坏历史街区风貌的新建或扩建项目的恢复原状处罚 · 查看 Lean 形式化](石家庄市正定古城保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 破坏历史街区风貌的新建或扩建项目的恢复原状处罚。对违反第十六条且破坏历史街区风貌的新建或扩建工程，按限期恢复原状分支处罚时，罚款为工程造价的百分之五至百分之十。 -/
def restorationFineWithinArticle
    (violatesArticle16 damagesDistrict newOrExpanded : Bool) (percent : Nat) : Bool :=
  violatesArticle16 && damagesDistrict && newOrExpanded && decide (5 ≤ percent ∧ percent ≤ 10)

theorem restorationFineIncludesBothEndpoints :
    restorationFineWithinArticle true true true 5 = true ∧
      restorationFineWithinArticle true true true 10 = true := by
  decide

example : restorationFineWithinArticle true true true 8 = true := by decide
example : restorationFineWithinArticle true true true 11 = false := by decide
```

</details>

> 第四十九条　在正定县行政辖区范围内与正定历史文化相关遗址、遗存的保护，参照本条例。

[第 49 条 · 正定县内历史遗址遗存保护 · 查看 Lean 形式化](石家庄市正定古城保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 正定县内历史遗址遗存保护。正定县内与本地历史文化相关遗址遗存的保护参照条例 -/
def zhengdingHeritageProtectionReference (withinZhengdingCounty historicallyRelatedSiteOrRelic protectionActivity : Bool) : Bool :=
  withinZhengdingCounty && historicallyRelatedSiteOrRelic && protectionActivity

theorem zhengdingHeritageProtectionReferenceBoundary :
    zhengdingHeritageProtectionReference true true true = true ∧ zhengdingHeritageProtectionReference true true false = false := by decide

example : zhengdingHeritageProtectionReference true true true = true := by decide
example : zhengdingHeritageProtectionReference true true false = false := by decide
```

</details>

### [石家庄市殡葬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805)

国家库快照版本 4028abcc612777930161287c36393805。

> 第六条　不能通行汽车或者距殡仪馆50公里以外的偏僻深山区，为暂时实行土葬的区域，其它区域为火葬区域。

[第 6 条 · 暂时土葬区划定的距离边界 · 查看 Lean 形式化](石家庄市殡葬管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂时土葬区划定的距离边界。不能通行汽车的区域或者距殡仪馆超过五十公里的偏僻深山区为暂时土葬区 -/
def temporaryBurialArea (carInaccessible remoteMountain : Bool) (kilometers : Nat) : Bool :=
  carInaccessible || (remoteMountain && decide (50 < kilometers))

theorem burialDistanceBoundary :
    temporaryBurialArea false true 50 = false ∧ temporaryBurialArea false true 51 = true := by decide

example : temporaryBurialArea true false 5 = true := by decide
example : temporaryBurialArea false false 51 = false := by decide
```

</details>

> 第八条　实行火葬区域内的公民死亡后，除国家规定可以实行土葬的少数民族外，必须实行火葬。

[第 8 条 · 火葬义务及例外 · 查看 Lean 形式化](石家庄市殡葬管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 火葬义务及例外。火葬区域内死亡者须火葬，国家规定可土葬的少数民族除外 -/
def cremationRequired (cremationArea citizenDied nationallyRecognizedBurialException : Bool) : Bool :=
  cremationArea && citizenDied && !nationallyRecognizedBurialException

theorem cremationException (inside died : Bool) :
    cremationRequired inside died true = false := by simp [cremationRequired]

example : cremationRequired true true false = true := by decide
example : cremationRequired false true false = false := by decide
```

</details>

> 第十九条　县级以上人民政府应按规划建设殡仪馆和公墓、骨灰堂等殡葬设施，并将殡葬设施的迁建、扩建、改建和殡葬服务设施的更新改造所需资金列入财政预算。

[第 19 条 · 第十九条财政预算义务 · 查看 Lean 形式化](石家庄市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条财政预算义务。县级以上政府将设施迁建、扩建、改建和服务设施更新改造所需资金列入财政预算。 -/
inductive Project where
  | relocation | expansion | reconstruction | serviceRenovation | other
  deriving DecidableEq

def requiresBudget (countyOrAbove : Bool) (project : Project) : Bool :=
  countyOrAbove && project != .other

theorem expansion_requires_budget :
    requiresBudget true .expansion = true := by decide

example : requiresBudget true .serviceRenovation = true := by decide
example : requiresBudget false .expansion = false := by decide
```

</details>

> 第三十三条　当事人对行政处罚不服的，可以依照法律、法规的规定，申请行政复议或者提起行政诉讼。当事人既不申请行政复议或不提起行政诉讼，又不履行行政处罚决定的，由作出行政处罚决定的行政机关依法强制执行或申请人民法院强制执行。

[第 33 条 · 第三十三条行政救济 · 查看 Lean 形式化](石家庄市殡葬管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十三条行政救济。对行政处罚不服的当事人可依法申请行政复议或者提起行政诉讼。 -/
inductive ChallengeRoute where
  | reconsideration | litigation

def challengeAvailable (disputesPenalty reconsiderationQualifies litigationQualifies : Bool)
    (route : ChallengeRoute) : Bool :=
  disputesPenalty && match route with
    | .reconsideration => reconsiderationQualifies
    | .litigation => litigationQualifies

theorem challenge_route_available (litigationQualifies : Bool) :
    challengeAvailable true true litigationQualifies .reconsideration = true := rfl

example : challengeAvailable true false true .litigation = true := by decide
example : challengeAvailable true false true .reconsideration = false := by decide
```

</details>

### [石家庄市水资源管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf)

索引公布日 2025-04-04，施行日 2025-05-01。

> 第二十三条　县级以上人民政府生态环境主管部门按照职责权限会同有关部门，拟定本行政区域内河流、水库的水功能区划，报同级人民政府批准，并报上一级生态环境主管部门备案。

[第 23 条 · 河流和水库水功能区划的报批备案 · 查看 Lean 形式化](石家庄市水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河流和水库水功能区划的报批备案。生态环境主管部门会同有关部门拟定区划，报同级政府批准，并报上一级生态环境主管部门备案 -/
def waterFunctionZoningProcedureComplete
    (jointlyPrepared approvedBySameLevelGovernment filedWithHigherEnvironmentalDepartment : Bool) :
    Bool :=
  jointlyPrepared && approvedBySameLevelGovernment && filedWithHigherEnvironmentalDepartment

theorem approvalDoesNotReplaceFiling (jointlyPrepared : Bool) :
    waterFunctionZoningProcedureComplete jointlyPrepared true false = false := by
  simp [waterFunctionZoningProcedureComplete]

example : waterFunctionZoningProcedureComplete true true true = true := by decide
example : waterFunctionZoningProcedureComplete true true false = false := by decide
example : waterFunctionZoningProcedureComplete true false true = false := by decide
```

</details>

> 第三十八条　城市公共供水管网已经覆盖、水质水量能够满足需求的区域内，禁止取用地下水。法律、法规另有规定的情形除外。
> 城市公共供水管网尚未覆盖的区域，应当创造条件延伸公共供水管网，逐步停止取用地下水，并封停取水设施设备。

[第 38 条 · 城市供水管网覆盖区的地下水取用 · 查看 Lean 形式化](石家庄市水资源管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市供水管网覆盖区的地下水取用。覆盖且水质水量均能满足需求时禁止取用，法律法规另有规定的除外 -/
def undergroundWithdrawalProhibited
    (networkCovered qualitySufficient quantitySufficient statutoryException : Bool) : Bool :=
  networkCovered && qualitySufficient && quantitySufficient && !statutoryException

theorem coveredAreaProhibitionSubjectToException (statutoryException : Bool) :
    undergroundWithdrawalProhibited true true true statutoryException = !statutoryException := rfl

example : undergroundWithdrawalProhibited true true true false = true := by decide
example : undergroundWithdrawalProhibited true true true true = false := by decide
example : undergroundWithdrawalProhibited true true false false = false := by decide
```

</details>

### [石家庄市河道管理条例](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874)

索引公布日 2020-03-31，施行日 2020-05-01。

> 第十四条　河道治理包括河道清理、清淤疏浚、堤岸建设与防护、截污导污、湿地修复、生态补水、水系连通、环境整治等。

[第 14 条 · 河道治理法定活动范围 · 查看 Lean 形式化](石家庄市河道管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道治理法定活动范围。河道治理包括清理疏浚、岸线建设防护、截污导污、水系连通和生态环境治理 -/
def riverGovernanceActivityScope (riverManagement cleaningOrDredging bankProtection pollutionDiversion ecologicalRestoration connectivityImprovement : Bool) : Bool :=
  riverManagement && (cleaningOrDredging || bankProtection || pollutionDiversion || ecologicalRestoration || connectivityImprovement)

theorem riverGovernanceActivityScopeBoundary :
    riverGovernanceActivityScope true true true true true true = true ∧ riverGovernanceActivityScope false true true true true true = false := by decide

example : riverGovernanceActivityScope true true true true true true = true := by decide
example : riverGovernanceActivityScope false true true true true true = false := by decide
```

</details>

> 第二十条　河道清淤和加固堤防取土以及按照防洪规划进行河道治理需要占用的土地，由当地人民政府依照相关法律、法规调剂解决。因修建水库、治理河道所增加的可利用土地，属于国家所有，可以由市、县级人民政府用于移民安置和河道整治工程。

[第 20 条 · 新增可利用土地的用途 · 查看 Lean 形式化](石家庄市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增可利用土地的用途。修建水库或治理河道增加的可利用土地，可以由市、县级人民政府用于移民安置和河道整治工程。 -/
inductive AddedLandOrigin where
  | reservoirConstruction
  | riverManagement
  | other

inductive LandUsePurpose where
  | resettlement
  | riverImprovementWorks
  | other

def allowedAddedLandUse (origin : AddedLandOrigin) (newUsableLand cityOrCountyGov : Bool)
    (purpose : LandUsePurpose) : Bool :=
  let qualifyingOrigin := match origin with
    | .reservoirConstruction | .riverManagement => true
    | .other => false
  let qualifyingPurpose := match purpose with
    | .resettlement | .riverImprovementWorks => true
    | .other => false
  qualifyingOrigin && newUsableLand && cityOrCountyGov && qualifyingPurpose

theorem countyMayUseRiverWorksLandForResettlement :
    allowedAddedLandUse .riverManagement true true .resettlement = true := by decide

example : allowedAddedLandUse .reservoirConstruction true true .riverImprovementWorks = true := by
  decide

example : allowedAddedLandUse .reservoirConstruction true true .other = false := by decide

example : allowedAddedLandUse .riverManagement true false .resettlement = false := by decide
```

</details>

> 第二十七条　在河道管理范围内新建、扩建、改建跨河、穿河、穿堤、临河的桥梁（栈道）、码头（亲水平台）、道路、渡口、管道、缆线、取水、排水等建筑物及设施（以下简称涉河建设项目），建设单位应当在涉河建设项目开工前，将工程建设相关文件报经相关审批部门批准，未经批准的，项目不得开工建设。

[第 27 条 · 涉河建设开工审批 · 查看 Lean 形式化](石家庄市河道管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉河建设开工审批。在河道管理范围内新建、扩建、改建条款所列涉河设施，工程建设相关文件未经相关审批部门批准的，不得开工。 -/
inductive RiverProjectChange where
  | newBuild
  | expansion
  | alteration
  | other

def riverProjectStartBarred (inManagedArea coveredRiverFacility : Bool)
    (change : RiverProjectChange) (approvedByRelevantDepartment : Bool) : Bool :=
  let qualifyingChange := match change with
    | .newBuild | .expansion | .alteration => true
    | .other => false
  inManagedArea && coveredRiverFacility && qualifyingChange && !approvedByRelevantDepartment

theorem unapprovedRiverFacilityAlterationCannotStart :
    riverProjectStartBarred true true .alteration false = true := by decide

example : riverProjectStartBarred true true .newBuild false = true := by decide

example : riverProjectStartBarred true true .expansion true = false := by decide

example : riverProjectStartBarred false true .newBuild false = false := by decide
```

</details>

> 第四十一条　河长制年度考核内容纳入年度绩效考核评价体系，考核结果作为领导班子和领导干部综合考核评价的重要依据。

[第 41 条 · 年度考核及领导评价用途 · 查看 Lean 形式化](石家庄市河道管理条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度考核及领导评价用途。河长制年度考核纳入绩效体系并作为班子干部综合考核重要依据 -/
def riverChiefPerformanceAssessment (annualRiverChiefAssessment includedInPerformanceSystem informsLeadershipEvaluation : Bool) : Bool :=
  annualRiverChiefAssessment && includedInPerformanceSystem && informsLeadershipEvaluation

theorem riverChiefPerformanceAssessmentBoundary :
    riverChiefPerformanceAssessment true true true = true ∧ riverChiefPerformanceAssessment true true false = false := by decide

example : riverChiefPerformanceAssessment true true true = true := by decide
example : riverChiefPerformanceAssessment true true false = false := by decide
```

</details>

### [石家庄市滹沱河保护条例](https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee)

索引公布日 2022-10-04，施行日 2022-11-01。

> 第十条　任何组织和个人都有义务保护滹沱河，有权对破坏河道及其设施、损害或者污染滹沱河生态环境的行为进行举报和投诉。
> 水行政等主管部门接到投诉举报后，应当依法处理，并将处理结果及时反馈投诉举报人。
> 2.  水体保护

[第 10 条 · 第二款投诉举报处理和反馈 · 查看 Lean 形式化](石家庄市滹沱河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款投诉举报处理和反馈。主管部门接到属于第一款范围的投诉举报后，须依法处理并及时向投诉举报人反馈结果 -/
def complaintDutiesMet (receivedInScope handledLawfully promptlyFedBack : Bool) : Bool :=
  !receivedInScope || (handledLawfully && promptlyFedBack)

theorem complaintWithoutFeedbackFails (handledLawfully : Bool) :
    complaintDutiesMet true handledLawfully false = false := by
  cases handledLawfully <;> rfl

example : complaintDutiesMet true true true = true := by decide
example : complaintDutiesMet true true false = false := by decide
example : complaintDutiesMet false false false = true := by decide
```

</details>

> 第二十四条　除执行紧急任务的警车、消防救援车、急救医疗车、防汛抢险车、工程抢险车和河务管理巡护等车辆外，禁止其他机动车在滨水慢行路（绿道）通行。

[第 24 条 · 滨水绿道机动车禁行与例外 · 查看 Lean 形式化](石家庄市滹沱河保护条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 滨水绿道机动车禁行与例外。机动车原则上禁行绿道，本条所列紧急任务车辆及河务管理巡护等车辆除外 -/
def riverGreenwayMotorVehicleBan (motorVehicle riverGreenway listedEmergencyVehicle activeEmergencyTask riverPatrolVehicle : Bool) : Bool :=
  motorVehicle && riverGreenway && !(listedEmergencyVehicle && activeEmergencyTask) && !riverPatrolVehicle

theorem riverGreenwayMotorVehicleBanBoundary :
    riverGreenwayMotorVehicleBan true true true false false = true ∧ riverGreenwayMotorVehicleBan true true true true false = false := by decide

example : riverGreenwayMotorVehicleBan true true true false false = true := by decide
example : riverGreenwayMotorVehicleBan true true true true false = false := by decide
```

</details>

> 第三十五条　加强公共服务设施的建设与管理，按照相关规定设置文化娱乐、体育健身、休憩、停车、照明、垃圾箱、卫生间等公共服务设施，以及消防、医疗急救、无障碍设施和应急避难场所等。

[第 35 条 · 公共服务设施建设和管理职责 · 查看 Lean 形式化](石家庄市滹沱河保护条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务设施建设和管理职责。依法加强沿河文化娱乐健身休憩等公共服务设施及公共保障设施建设管理 -/
def hutuoPublicServiceFacilities (withinRegulatedRiverArea listedPublicFacility statutoryConstructionAndManagement : Bool) : Bool :=
  withinRegulatedRiverArea && listedPublicFacility && statutoryConstructionAndManagement

theorem hutuoPublicServiceFacilitiesBoundary :
    hutuoPublicServiceFacilities true true true = true ∧ hutuoPublicServiceFacilities true true false = false := by decide

example : hutuoPublicServiceFacilities true true true = true := by decide
example : hutuoPublicServiceFacilities true true false = false := by decide
```

</details>

> 第三十七条　严格审批穿、跨、临滹沱河建筑物和设施建设，确需建设的重大项目和民生工程，应当符合国土空间规划和滹沱河水域岸线分区管理要求并科学论证，严格执行工程建设方案审查、环境影响评价等制度。

[第 37 条 · 确需建设的穿、跨、临河重大项目和民生工程 · 查看 Lean 形式化](石家庄市滹沱河保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需建设的穿、跨、临河重大项目和民生工程。核对规划与岸线分区要求、科学论证、工程建设方案审查和环境影响评价五项要求 -/
def riverProjectRequirementsMet
    (spatialPlan zoning reasoning engineeringReview environmentalAssessment : Bool) : Bool :=
  spatialPlan && zoning && reasoning && engineeringReview && environmentalAssessment

theorem riverProjectWithoutAssessmentFails
    (spatialPlan zoning reasoning engineeringReview : Bool) :
    riverProjectRequirementsMet spatialPlan zoning reasoning engineeringReview false = false := by
  simp [riverProjectRequirementsMet]

example : riverProjectRequirementsMet true true true true true = true := by decide
example : riverProjectRequirementsMet true true true true false = false := by decide
example : riverProjectRequirementsMet true false true true true = false := by decide
```

</details>

### [石家庄市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf)

索引公布日 2022-04-02，施行日 2022-05-01。

> 第四条　市、县(市、区)人民政府应当加强对爱国卫生工作的领导,将爱国卫生工作纳入国民经济和社会发展规划,建立爱国卫生工作考核评价制度,健全与城乡发展水平和规模相适应的爱国卫生工作机构、人员和经费保障机制,经费列入本级财政预算。

[第 4 条 · 市、县（市、区）政府的爱国卫生保障 · 查看 Lean 形式化](石家庄市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）政府的爱国卫生保障。将爱国卫生纳入发展规划，建立考评制度，并将保障经费列入本级财政预算 -/
def planningDutiesMet (inDevelopmentPlan evaluationSystem budgetedAtOwnLevel : Bool) : Bool :=
  inDevelopmentPlan && evaluationSystem && budgetedAtOwnLevel

theorem budgetOmissionFailsPlanningDuties :
    planningDutiesMet true true false = false := by decide

example : planningDutiesMet true true true = true := by decide
example : planningDutiesMet true false true = false := by decide
```

</details>

> 第七条　公民有享受良好公共环境卫生、免于健康危害的权利,有接受爱国卫生教育、参加爱国卫生活动、自觉维护公共环境卫生的义务。
> 任何单位和个人对违反爱国卫生工作的行为,有权予以制止或者举报。有关行政主管部门应当公开举报、投诉受理方式,及时受理并处理举报、投诉事宜。

[第 7 条 · 有关行政主管部门对举报、投诉的义务 · 查看 Lean 形式化](石家庄市爱国卫生条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关行政主管部门对举报、投诉的义务。公开受理方式，并及时受理和处理举报、投诉 -/
def complaintDutiesMet (channelsPublished timelyAcceptance timelyHandling : Bool) : Bool :=
  channelsPublished && timelyAcceptance && timelyHandling

theorem complaintDutiesRequireAllSteps (channelsPublished timelyAcceptance timelyHandling : Bool) :
    complaintDutiesMet channelsPublished timelyAcceptance timelyHandling = true ↔
      channelsPublished = true ∧ timelyAcceptance = true ∧ timelyHandling = true := by
  cases channelsPublished <;> cases timelyAcceptance <;> cases timelyHandling <;> decide

example : complaintDutiesMet true true true = true := by decide
example : complaintDutiesMet true true false = false := by decide
```

</details>

> 第四十条　本条例所称病媒生物,是指能直接或者间接传播人类疾病,危害、威胁人类健康的生物,包括鼠、蚊、蝇、蟑螂等有害生物。

[第 40 条 · 病媒生物术语的范围 · 查看 Lean 形式化](石家庄市爱国卫生条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 病媒生物术语的范围。直接间接传播人类疾病并危害威胁健康的生物属本条术语 -/
def vectorDefinition (organism directHumanDiseaseTransmission indirectHumanDiseaseTransmission harmsOrThreatensHumanHealth : Bool) : Bool :=
  organism && (directHumanDiseaseTransmission || indirectHumanDiseaseTransmission) && harmsOrThreatensHumanHealth

theorem vectorDefinitionBoundary :
    vectorDefinition true true true true = true ∧ vectorDefinition true true true false = false := by decide

example : vectorDefinition true true true true = true := by decide
example : vectorDefinition true true true false = false := by decide
```

</details>

### [石家庄市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66)

索引公布日 2021-04-07，施行日 2021-05-01。

> 第二十九条　生活垃圾应当分类收集、分类运输。
> 可回收物和有害垃圾应当按照相关规定和要求定期收集。厨余垃圾和其他垃圾应当在分类投放后及时收集转运，日产日清。
> 鼓励采用“互联网+回收”、智能回收等方式，增强可回收垃圾投放、交售的便捷性。

[第 29 条 · 第一、二款中的厨余垃圾和其他垃圾 · 查看 Lean 形式化](石家庄市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款中的厨余垃圾和其他垃圾。分类收集、分类运输，分类投放后及时收集转运，日产日清 -/
def foodOrOtherWasteHandlingComplies
    (sortedCollection sortedTransport promptAfterSortedDisposal dailyClearance : Bool) : Bool :=
  sortedCollection && sortedTransport && promptAfterSortedDisposal && dailyClearance

theorem foodOrOtherWasteWithoutDailyClearanceFails
    (sortedCollection sortedTransport promptAfterSortedDisposal : Bool) :
    foodOrOtherWasteHandlingComplies sortedCollection sortedTransport promptAfterSortedDisposal false =
      false := by
  simp [foodOrOtherWasteHandlingComplies]

example : foodOrOtherWasteHandlingComplies true true true true = true := rfl
example : foodOrOtherWasteHandlingComplies true true true false = false := rfl
```

</details>

> 第三十条　从事生活垃圾经营性收集、运输、处置的企业，应当依法取得生活垃圾经营性收集、运输、处置许可。

[第 30 条 · 经营性收集、运输、处置许可 · 查看 Lean 形式化](石家庄市生活垃圾分类管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性收集、运输、处置许可。从事所列生活垃圾经营活动的企业须依法取得经营许可 -/
def commercialWastePermitComplies
    (commercialCollection commercialTransport commercialDisposal hasPermit : Bool) : Bool :=
  !(commercialCollection || commercialTransport || commercialDisposal) || hasPermit

theorem commercialTransportWithoutPermitFails
    (commercialCollection commercialDisposal : Bool) :
    commercialWastePermitComplies commercialCollection true commercialDisposal false = false := by
  simp [commercialWastePermitComplies]

example : commercialWastePermitComplies false true false true = true := rfl
example : commercialWastePermitComplies false true false false = false := rfl
```

</details>

> 第五十九条　危险废物、医疗废物、工业废物、建筑垃圾、绿化作业垃圾、农业生产废物的收集、运输和处置按照相关规定执行。

[第 59 条 · 专门废物适用规定的环节 · 查看 Lean 形式化](石家庄市生活垃圾分类管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门废物适用规定的环节。危险、医疗、工业、建筑、园林农业等列明废物收集运输处置从其专门规定 -/
def specialWasteRegulatoryReferral (listedSpecialWaste collection transport disposal : Bool) : Bool :=
  listedSpecialWaste && (collection || transport || disposal)

theorem specialWasteRegulatoryReferralBoundary :
    specialWasteRegulatoryReferral true true true true = true ∧ specialWasteRegulatoryReferral false true true true = false := by decide

example : specialWasteRegulatoryReferral true true true true = true := by decide
example : specialWasteRegulatoryReferral false true true true = false := by decide
```

</details>

### [石家庄市知识产权保护与促进条例](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140)

索引公布日 2025-08-01，施行日 2025-09-01。

> 第三十一条　市、县级人民政府及其有关部门应当引导企业、高等学校、科研机构等建立健全商业秘密保护制度，通过约定保密义务、签订竞业限制协议、加强秘密载体管控、使用商业秘密保护软件或者商业秘密存证等方式，保护商业秘密。
> 市场监督管理部门应当完善商业秘密保护执法规范，对侵犯商业秘密的行为依法进行查处；法律、行政法规规定由其他部门查处的，依照其规定。

[第 31 条 · 第二款查处部门 · 查看 Lean 形式化](石家庄市知识产权保护与促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款查处部门。侵犯商业秘密的行为默认由市场监督管理部门查处，法律或行政法规另有规定时从其规定 -/
inductive TradeSecretHandling where
  | outsideClause | marketSupervision | otherDepartment
  deriving DecidableEq

def tradeSecretHandling (infringement statutoryOtherDepartment : Bool) : TradeSecretHandling :=
  if !infringement then .outsideClause
  else if statutoryOtherDepartment then .otherDepartment
  else .marketSupervision

theorem tradeSecretExceptionApplies :
    tradeSecretHandling true true = .otherDepartment := rfl

example : tradeSecretHandling true false = .marketSupervision := rfl
example : tradeSecretHandling false true ≠ .otherDepartment := by decide
```

</details>

> 第三十四条　市、县级人民政府发展改革、工业和信息化、科技等部门应当会同市场监督管理部门，在重大产业规划、重大政府投资和重大科技项目立项前，对项目涉及的知识产权状况进行分析评估，防范知识产权风险。

[第 34 条 · 知识产权评估时点 · 查看 Lean 形式化](石家庄市知识产权保护与促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权评估时点。重大产业规划、重大政府投资及重大科技项目须在立项前会同市场监督管理部门分析评估项目涉及的知识产权状况 -/
def projectIpReviewMet
    (majorIndustryPlan majorPublicInvestment majorScienceProject
     reviewedBeforeApproval withMarketSupervision : Bool) : Bool :=
  !(majorIndustryPlan || majorPublicInvestment || majorScienceProject) ||
    (reviewedBeforeApproval && withMarketSupervision)

theorem coveredProjectNeedsJointPriorReview
    (industry investment science beforeApproval joint : Bool)
    (covered : (industry || investment || science) = true) :
    projectIpReviewMet industry investment science beforeApproval joint =
      (beforeApproval && joint) := by
  simp [projectIpReviewMet, covered]

example : projectIpReviewMet false true false true true = true := rfl
example : projectIpReviewMet false false true true false = false := rfl
example : projectIpReviewMet true false false false true = false := rfl
```

</details>

### [石家庄市窨井盖安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59)

索引公布日 2026-07-28，施行日 2026-09-01。

> 第四条　窨井盖维护管理责任主体按照下列规定确定：
> （一）窨井盖所有权人或者管理人是维护管理责任主体；
> （二）存在多个所有权人或者管理人的，应当协商约定一个所有权人或者管理人为维护管理责任主体，其他所有权人或者管理人共同承担维护管理责任。
> 属于前款第二项情形未能确定维护管理责任主体，或者窨井盖权属不明的，由窨井盖所在地的城市管理综合行政执法主管部门或者镇人民政府、街道办事处组织协调，确定维护管理职责分工。
> 窨井盖所有权人或者管理人可以委托第三方专业机构履行具体维护管理职责，但不能免除依法应当由其承担的责任。
> 新建、改建、扩建项目未办理移交管理手续的，由建设单位承担窨井盖维护管理责任。

[第 4 条 · 第二款的职责分工协调 · 查看 Lean 形式化](石家庄市窨井盖安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的职责分工协调。多主体协商未能确定责任主体或窨井盖权属不明时，由属地所列机关组织协调 -/
def coordinationRequired (multipleOwnersOrManagers responsiblePartyDetermined ownershipUnclear : Bool) : Bool :=
  (multipleOwnersOrManagers && !responsiblePartyDetermined) || ownershipUnclear

theorem coordination_when_ownership_unclear (multiple determined : Bool) :
    coordinationRequired multiple determined true = true := by
  simp [coordinationRequired]

example : coordinationRequired true false false = true := by decide
example : coordinationRequired true true false = false := by decide
```

</details>

> 第十五条　任何单位和个人可以通过12345政务服务热线等途径举报盗窃、损毁、侵占窨井盖的行为，相关部门和单位应当及时受理举报并调查处理。

[第 15 条 · 窨井盖违法行为的举报处理 · 查看 Lean 形式化](石家庄市窨井盖安全管理规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 窨井盖违法行为的举报处理。相关部门和单位应及时受理举报并调查处理 -/
def reportHandlingComplete (acceptedTimely investigatedAndHandled : Bool) : Bool :=
  acceptedTimely && investigatedAndHandled

theorem timely_acceptance_alone_insufficient :
    reportHandlingComplete true false = false := by decide

example : reportHandlingComplete true true = true := by decide
example : reportHandlingComplete false true = false := by decide
```

</details>

> 第十九条　本规定自2026年9月1日起施行。

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [石家庄市绿色建筑发展条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf)

索引公布日 2026-04-03，施行日 2026-05-01。

> 第二十条　绿色建筑交付使用时，建设单位应当依法向建筑所有权人或者受托管理人提供绿色建筑相关资料。

[第 20 条 · 绿色建筑交付资料 · 查看 Lean 形式化](石家庄市绿色建筑发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿色建筑交付资料。仅建模交付时建设单位向合格接收方依法提供相关资料的要求 -/
def handoverDocumentsProvided (delivered owner entrusted lawfullyProvided : Bool) : Bool :=
  !delivered || ((owner || entrusted) && lawfullyProvided)

theorem handoverDocumentsRequirements (owner entrusted lawfullyProvided : Bool) :
    handoverDocumentsProvided true owner entrusted lawfullyProvided = true ↔
      (owner = true ∨ entrusted = true) ∧ lawfullyProvided = true := by
  cases owner <;> cases entrusted <;> cases lawfullyProvided <;> decide

example : handoverDocumentsProvided true false true true = true := by decide
example : handoverDocumentsProvided true false false true = false := by decide
example : handoverDocumentsProvided true true false false = false := by decide
```

</details>

> 第二十九条　市、县级人民政府应当根据绿色建筑专项规划，安排资金重点支持下列活动：
> （一）纳入政府采购绿色建材示范工程项目的建设；
> （二）星级绿色建筑、装配式建筑、超低能耗建筑、被动式超低能耗建筑、近零能耗建筑、零碳建筑项目的评审、评价；
> （三）国家、河北省规定的其他应当支持的绿色建筑发展活动。

[第 29 条 · 政府资金重点支持活动 · 查看 Lean 形式化](石家庄市绿色建筑发展条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府资金重点支持活动。建模专项规划下三类重点支持活动，示范工程以纳入政府采购绿色建材示范工程项目为条件 -/
def priorityFundingActivity
    (includedDemonstrationConstruction listedProjectAssessment nationalOther provincialOther : Bool) :
    Bool :=
  includedDemonstrationConstruction || listedProjectAssessment || nationalOther || provincialOther

theorem excludedWhenNoFundingActivityApplies :
    priorityFundingActivity false false false false = false := by decide

example : priorityFundingActivity false true false false = true := by decide
example : priorityFundingActivity false false false true = true := by decide
example : priorityFundingActivity false false false false ≠ true := by decide
```

</details>

### [石家庄市肉品管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f)

索引公布日 2025-04-07，施行日 2025-04-07。

> 第四条　猪、牛、羊、鸡实行定点屠宰、集中检疫，其肉品实行定点批发、城区内定位销售。

[第 4 条 · 列举畜禽及肉品的定点管理 · 查看 Lean 形式化](石家庄市肉品管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举畜禽及肉品的定点管理。猪、牛、羊、鸡实行定点屠宰、集中检疫，肉品定点批发且城区内定位销售 -/
inductive MeatSpecies where
  | pig | cattle | sheep | chicken | other
  deriving DecidableEq

def designatedMeatManagement : MeatSpecies → Bool
  | .pig | .cattle | .sheep | .chicken => true
  | .other => false

def locatedRetail (species : MeatSpecies) (inUrbanArea : Bool) : Bool :=
  designatedMeatManagement species && inUrbanArea

theorem listed_products_require_located_urban_sale (species : MeatSpecies)
    (listed : species ≠ .other) : locatedRetail species true = true := by
  cases species
  all_goals first | rfl | exact False.elim (listed rfl)

example : locatedRetail .chicken true = true := by decide
example : locatedRetail .pig false = false := by decide
```

</details>

> 第八条　动物卫生监督机构负责畜禽及其肉品的检疫。

[第 8 条 · 检疫行政职责归属 · 查看 Lean 形式化](石家庄市肉品管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫行政职责归属。动物卫生监督机构负责畜禽及其肉品的检疫 -/
inductive InspectionSubject where
  | livestockAndPoultry | meatProducts | unrelated
inductive InspectionAuthority where
  | animalHealthSupervision
  deriving DecidableEq

def inspectionAuthority : InspectionSubject → Option InspectionAuthority
  | .livestockAndPoultry | .meatProducts => some .animalHealthSupervision
  | .unrelated => none

theorem livestock_and_meat_share_quarantine_authority :
    inspectionAuthority .livestockAndPoultry = some .animalHealthSupervision ∧
    inspectionAuthority .meatProducts = some .animalHealthSupervision := by decide

example : inspectionAuthority .meatProducts = some .animalHealthSupervision := by decide
example : inspectionAuthority .unrelated ≠ some .animalHealthSupervision := by decide
```

</details>

> 第十条　县级动物卫生监督机构依法向定点屠宰厂（点）派驻（出）官方兽医，按有关法律、法规规定实施检疫。
> 对屠宰检疫合格的肉品，由官方兽医出具检疫证明，并监督屠宰厂、点在畜禽肉品或者规定的肉品包装物上加施检疫标志；对检疫不合格的肉品，监督屠宰企业按国家有关规定进行无害化处理或销毁。

[第 10 条 · 派驻及检疫结果对应的行政职责 · 查看 Lean 形式化](石家庄市肉品管理条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 派驻及检疫结果对应的行政职责。县级动物卫生监督机构向定点场所派驻或派出官方兽医，官方兽医对合格品出具证明并监督加施标志，对不合格品监督依法处理或销毁 -/
inductive InspectionFollowup where
  | issueCertificateAndSuperviseMark | superviseLawfulDisposition
  deriving DecidableEq

def inspectionFollowup (passed : Bool) : InspectionFollowup :=
  if passed then .issueCertificateAndSuperviseMark else .superviseLawfulDisposition

theorem passing_inspection_requires_certificate_and_mark (passed : Bool) :
    inspectionFollowup passed = .issueCertificateAndSuperviseMark ↔ passed = true := by
  cases passed <;> decide

example : inspectionFollowup true = .issueCertificateAndSuperviseMark := by decide
example : inspectionFollowup false = .superviseLawfulDisposition := by decide
```

</details>

> 第十三条　畜禽定点屠宰厂（点）由市人民政府组织农业农村、生态环境等有关部门依照本条例规定的条件审查，经征求省人民政府畜牧主管部门的意见确定，颁发畜禽定点屠宰证书和畜禽定点屠宰标志牌。

[第 13 条 · 定点屠宰厂（点）的审查与确定程序 · 查看 Lean 形式化](石家庄市肉品管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定点屠宰厂（点）的审查与确定程序。由市人民政府组织相关部门按条例条件审查，经征求省人民政府畜牧主管部门意见后确定，颁发证书和标志牌 -/
def designationStepsComplete (reviewed consulted designated certificate sign : Bool) : Prop :=
  reviewed = true ∧ consulted = true ∧ designated = true ∧
    certificate = true ∧ sign = true

theorem designation_requires_consultation_and_sign
    {reviewed consulted designated certificate sign : Bool}
    (h : designationStepsComplete reviewed consulted designated certificate sign) :
    consulted = true ∧ sign = true :=
  ⟨h.2.1, h.2.2.2.2⟩

example : designationStepsComplete true true true true true := by
  unfold designationStepsComplete
  decide

example : ¬ designationStepsComplete true false true true true := by
  unfold designationStepsComplete
  decide

example : ¬ designationStepsComplete true true true true false := by
  unfold designationStepsComplete
  decide
```

</details>

> 第三十条　肉品经营应当建立索证索票制度。
> 批发肉品应当如实记载供应方、采购方的名称、地址、联系方式和肉品基本信息。
> 采购肉品应当保存供货方的基本信息和详细记载肉品名称、进货时间、产地来源、规格、保质期限、数量等内容的票证。
> 销售肉品应当附有动物检疫、检验标志。禁止转让、伪造、变造肉品的检疫、检验证明和检疫、检验标志。
> 肉品检疫、检验标志使用管理办法由市畜牧主管部门制定。

[第 30 条 · 批发记录和采购留存的义务 · 查看 Lean 形式化](石家庄市肉品管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批发记录和采购留存的义务。批发环节如实记载供采双方资料及肉品基本信息，采购环节保存供货方基本信息和载明法定内容的票证 -/
def recordkeepingMet (wholesale purchase supplierRecorded buyerRecorded meatRecorded
    supplierInfoKept detailedVoucherKept : Bool) : Prop :=
  (wholesale = true →
    supplierRecorded = true ∧ buyerRecorded = true ∧ meatRecorded = true) ∧
  (purchase = true → supplierInfoKept = true ∧ detailedVoucherKept = true)

theorem wholesaler_purchase_requires_voucher
    {supplierRecorded buyerRecorded meatRecorded supplierInfoKept detailedVoucherKept : Bool}
    (h : recordkeepingMet true true supplierRecorded buyerRecorded meatRecorded
      supplierInfoKept detailedVoucherKept) :
    buyerRecorded = true ∧ detailedVoucherKept = true :=
  ⟨(h.1 rfl).2.1, (h.2 rfl).2⟩

example : recordkeepingMet true true true true true true true := by
  unfold recordkeepingMet
  decide

example : ¬ recordkeepingMet true true true true true true false := by
  unfold recordkeepingMet
  decide

example : recordkeepingMet true false true true true false false := by
  unfold recordkeepingMet
  decide
```

</details>

### [石家庄市西柏坡红色旅游区保护与管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0)

索引公布日 2021-04-07，施行日 2021-08-01。

> 第十八条　根据西柏坡红色旅游区核心区停车泊位数量，对进入核心区的机动车辆采取限量通行措施。

[第 18 条 · 西柏坡核心区的机动车通行限量 · 查看 Lean 形式化](石家庄市西柏坡红色旅游区保护与管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 西柏坡核心区的机动车通行限量。依核心区停车泊位数量对进入核心区的机动车限量通行 -/
def xibaipoVehicleQuota (motorVehicle enteringXibaipoCore designatedCapacityBasedQuota : Bool) : Bool :=
  motorVehicle && enteringXibaipoCore && designatedCapacityBasedQuota

theorem xibaipoVehicleQuotaBoundary :
    xibaipoVehicleQuota true true true = true ∧ xibaipoVehicleQuota true true false = false := by decide

example : xibaipoVehicleQuota true true true = true := by decide
example : xibaipoVehicleQuota true true false = false := by decide
```

</details>

> 第二十条　平山县人民政府和西柏坡纪念馆应当分别加强一般控制区和核心区内环境卫生的监督管理，按照本市生活垃圾分类的有关规定，统一配置环境卫生设施，保持红色旅游区的卫生整洁。
> 西柏坡红色旅游区内的单位以及从事经营活动的个人，应当负责占用范围内的绿化美化和环境卫生。

[第 20 条 · 第二款占用范围内的管护 · 查看 Lean 形式化](石家庄市西柏坡红色旅游区保护与管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款占用范围内的管护。旅游区内的单位和经营个人负有占用范围内的绿化美化及环境卫生责任 -/
def siteMaintenance (inside occupied unit operator : Bool) : Bool :=
  inside && occupied && (unit || operator)

theorem operatorMaintainsOccupiedArea :
    siteMaintenance true true false true = true := by decide

example : siteMaintenance true true true false = true := by decide
example : siteMaintenance true false true false = false := by decide
example : siteMaintenance true true false false = false := by decide
```

</details>

> 第二十三条　西柏坡红色旅游区内从事导游活动的人员，应当持有文化旅游部门依法颁发的导游证。
> 核心区内从事讲解服务的人员，应当经过专业培训，按照有关规定佩戴标识上岗服务，具体管理办法由平山县人民政府和西柏坡纪念馆共同制定。

[第 23 条 · 核心区讲解服务和旅游区导游活动 · 查看 Lean 形式化](石家庄市西柏坡红色旅游区保护与管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心区讲解服务和旅游区导游活动。导游活动须持法定证件，核心区讲解服务另须经专业培训并按规定佩戴标识 -/
def tourStaffCompliant
    (guidingInArea interpretingInCore licensed professionallyTrained marked : Bool) : Bool :=
  (!guidingInArea || licensed) &&
    (!interpretingInCore || (professionallyTrained && marked))

theorem guideAndInterpreterNeedBadge (marked : Bool) :
    tourStaffCompliant true true true true marked = marked := by cases marked <;> decide

example : tourStaffCompliant true false true false false = true := by decide
example : tourStaffCompliant false true false false true = false := by decide
```

</details>

### [石家庄市轨道交通管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185)

索引公布日 2025-11-29，施行日 2026-01-01。

> 第十五条　轨道交通沿线及设施周边用地已经出让或者划拨的，建设项目因与轨道交通的出入口、地下空间、通风亭、冷却塔等设施整体设计造成建筑面积增加，可以不计入土地出让合同约定或者规划条件规定的容积率计算范围。

[第 15 条 · 沿线及设施周边用地的新增面积 · 查看 Lean 形式化](石家庄市轨道交通管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿线及设施周边用地的新增面积。已出让或者划拨的用地因设施整体设计增加建筑面积时，可以排除该新增面积 -/
def mayExcludeAddedArea (granted allocated integratedDesignIncrease : Bool) : Bool :=
  (granted || allocated) && integratedDesignIncrease

theorem allocated_site_requires_integrated_design_increase (granted increase : Bool) :
    mayExcludeAddedArea granted true increase = increase := by
  simp [mayExcludeAddedArea]

example : mayExcludeAddedArea false true true = true := by decide
example : mayExcludeAddedArea true false false = false := by decide
```

</details>

> 第二十二条　轨道交通建设需要迁移市政基础设施的，产权单位应当配合，所需费用由轨道交通经营单位承担，另有约定的除外。因产权单位或者规划要求提高现行标准或者增加相关管线容量、数量的，增加的费用由产权单位承担。
> 与轨道交通相配套的市政工程，应当列入市城建计划，与轨道交通设施同步设计、同步建设。

[第 22 条 · 第一款所涉基础设施迁移费用 · 查看 Lean 形式化](石家庄市轨道交通管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所涉基础设施迁移费用。迁移费用的经营单位承担默认规则受另有约定限制，提高标准或增加容量、数量的新增费用由产权单位承担 -/
def operatorBearsMigrationCost (relocation separateAgreement : Bool) : Bool :=
  relocation && !separateAgreement

def ownerBearsIncrementalCost
    (relocation ownerRequests planningRequires qualifyingUpgrade : Bool) : Bool :=
  relocation && (ownerRequests || planningRequires) && qualifyingUpgrade

theorem qualifying_upgrade_preserves_default_migration_cost
    (ownerRequests planningRequires : Bool)
    (h : (ownerRequests || planningRequires) = true) :
    operatorBearsMigrationCost true false = true ∧
      ownerBearsIncrementalCost true ownerRequests planningRequires true = true := by
  simp [operatorBearsMigrationCost, ownerBearsIncrementalCost, h]

example : ownerBearsIncrementalCost true false true true = true := by decide
example : operatorBearsMigrationCost true true = false := by decide
example : ownerBearsIncrementalCost true false false true = false := by decide
```

</details>

### [石家庄高新技术产业开发区管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc)

索引公布日 2026-04-07，施行日 2026-05-01。

> 第五条　高新区重点发展人工智能、新一代通信、生物技术、化工新材料等产业，培育壮大新技术、新产品、新业态、新模式，推动数字产业化发展，推动物联网、大数据、人工智能、虚拟现实等技术应用，促进产业向智能化、高端化、绿色化发展。

[第 5 条 · 数字产业化及明确列举的数字技术应用 · 查看 Lean 形式化](石家庄高新技术产业开发区管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字产业化及明确列举的数字技术应用。推动数字产业化发展，推动物联网、大数据、人工智能、虚拟现实等技术应用 -/
inductive DigitalTechnology where
  | ai | nextGenerationCommunications | internetOfThings | bigData | virtualReality | other

def listedDigitalIndustryPriority : DigitalTechnology → Bool
  | .ai | .nextGenerationCommunications => true
  | _ => false

def listedDigitalApplication : DigitalTechnology → Bool
  | .internetOfThings | .bigData | .ai | .virtualReality => true
  | _ => false

theorem ai_is_both_industry_priority_and_application :
    listedDigitalIndustryPriority .ai = true ∧ listedDigitalApplication .ai = true := by decide

example : listedDigitalApplication .virtualReality = true := by decide
example : listedDigitalIndustryPriority .virtualReality = false := by decide
```

</details>

> 第七条　管委会在其管理区域内行使市人民政府赋予的相关市级管理权限，并履行市人民政府明确的相当于县级的行政管理职能。
> （一）贯彻执行国家、省、市有关法律、法规，依法制定和实施高新区的行政管理规定；
> （二）依照市人民政府统一规划，制定并组织实施高新区科技、经济和社会发展等规划；
> （三）依据有关法律、法规和政策，对高新区内的企事业单位进行指导、协调、监督和服务；
> （四）负责高新区内基础设施、公用设施建设工程的规划建设与管理；
> （五）负责高新区内行政事务和社会事业的管理工作；
> （六）根据高质量发展需要，在权限范围内自行制定切实可行的区内政策；
> （七）市人民政府授予的其他职权。

[第 7 条 · 首款市级权限与县级职能 · 查看 Lean 形式化](石家庄高新技术产业开发区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款市级权限与县级职能。限于管委会管理区域，分别以市政府赋予权限和明确职能为依据 -/
def municipalPowerRoute (inRegion cityGranted : Bool) : Bool :=
  inRegion && cityGranted

def countyLevelFunctionRoute (inRegion citySpecified : Bool) : Bool :=
  inRegion && citySpecified

theorem outsideRegionBarsBothManagementRoutes (cityGranted citySpecified : Bool) :
    municipalPowerRoute false cityGranted = false ∧
    countyLevelFunctionRoute false citySpecified = false := by
  exact ⟨rfl, rfl⟩
example : municipalPowerRoute true true = true ∧
    countyLevelFunctionRoute true false = false := by decide
example : municipalPowerRoute false true = false ∧
    countyLevelFunctionRoute true true = true := by decide
```

</details>

> 第十三条　高新区财政实行独立核算，按照一级财政管理，独立编制预决算，并编入市本级政府预决算，报市人民代表大会审查批准，接受市人民代表大会及其常务委员会监督。

[第 13 条 · 高新区财政预算和决算报审 · 查看 Lean 形式化](石家庄高新技术产业开发区管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新区财政预算和决算报审。独立编制的预决算还须编入市本级政府预决算，并报市人民代表大会审查批准 -/
def budgetReviewStepsMet (separatelyPrepared includedInCityBudget approvedByCityCongress : Bool) : Bool :=
  separatelyPrepared && includedInCityBudget && approvedByCityCongress

theorem separatePreparationAndApprovalDoNotReplaceCityInclusion :
    budgetReviewStepsMet true false true = false := by decide

example : budgetReviewStepsMet true true true = true := by decide
example : budgetReviewStepsMet true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [石家庄市人才发展促进条例](原文/石家庄市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 编制文件](条文补录1601.lean#L12) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L31) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [8](石家庄市人才发展促进条例.lean#L65) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 10 条 · 明示办理主体与职责范围](条文补录27201.lean#L9) · [第 11 条 · 义务](行为规范001.lean#L35) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [14](石家庄市人才发展促进条例.lean#L11) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [18](石家庄市人才发展促进条例.lean#L79) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L12) · [21](石家庄市人才发展促进条例.lean#L93) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 23 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L39) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [27](石家庄市人才发展促进条例.lean#L107) · [第 28 条 · 义务](行为规范001.lean#L43) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 31 条 · 义务](行为规范001.lean#L47) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 34 条 · 义务](行为规范001.lean#L51) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 38 条 · 并列两项任务](条文补录1101.lean#L13) · [39](石家庄市人才发展促进条例.lean#L33) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 42 条 · 并列两项任务](条文补录1101.lean#L26) · [第 43 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 44 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 45 条 · 并列行为核对](条文补录2301.lean#L12) · [第 46 条 · 并列两项任务](条文补录1101.lean#L39) · [第 47 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 48 条 · 义务](行为规范001.lean#L55) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 51 条 · 何时开始施行](条文补录001.lean#L14) |
| [石家庄市优化营商环境条例](原文/石家庄市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L62) · [第 5 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L66) · [第 11 条 · 期限余量](数值规则.lean#L11) · [12](石家庄市优化营商环境条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L70) · [第 14 条 · 义务](行为规范001.lean#L74) · [第 15 条 · 及时办理](条文补录1201.lean#L13) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 并列两项任务](条文补录1101.lean#L52) · [第 18 条 · 层级履行核对](条文补录4701.lean#L13) · [第 19 条 · 鼓励事项](条文补录1501.lean#L12) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 21 条 · 组织活动](条文补录1701.lean#L25) · [第 22 条 · 义务](行为规范001.lean#L78) · [第 23 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 24 条 · 并列两项任务](条文补录1101.lean#L65) · [第 25 条 · 义务](行为规范001.lean#L82) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 27 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 28 条 · 并列两项任务](条文补录1101.lean#L78) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 30 条 · 并列时效核对](条文补录2301.lean#L26) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 33 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 35 条 · 条件禁止](条文补录401.lean#L15) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 37 条 · 单位和所属人员的关联身份](条文补录31801.lean#L8) · [第 38 条 · 分句条件义务](条文补录601.lean#L14) · [第 39 条 · 各级职责](条文补录701.lean#L14) · [第 40 条 · 加强工作](条文补录1701.lean#L38) · [第 41 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 42 条 · 义务](行为规范001.lean#L86) · [第 43 条 · 支持职责核对](条文补录2801.lean#L13) · [第 44 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 46 条 · 义务](行为规范001.lean#L90) · [第 47 条 · 义务](行为规范001.lean#L94) · [第 48 条 · 条件禁止](条文补录401.lean#L28) · [第 49 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 50 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 51 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 52 条 · 义务](行为规范001.lean#L98) · [第 53 条 · 分句条件义务](条文补录601.lean#L27) · [第 54 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 55 条 · 并列两项任务](条文补录1101.lean#L91) · [第 56 条 · 加强工作](条文补录1701.lean#L51) · [第 57 条 · 层级履行核对](条文补录4701.lean#L28) · [第 58 条 · 明示途径核对](条文补录2701.lean#L38) · [第 59 条 · 并列两项任务](条文补录1101.lean#L104) · [第 60 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 61 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [62](石家庄市优化营商环境条例.lean#L28) · [第 63 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 64 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 65 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 66 条 · 何时开始施行](条文补录001.lean#L27) |
| [石家庄市供热用热条例](原文/石家庄市供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7) | 63 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 6 条 · 义务](行为规范001.lean#L105) · [第 7 条 · 义务](行为规范001.lean#L109) · [第 8 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 工作日数余量](条文补录001.lean#L40) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [第 12 条 · 标准规范核对](条文补录1401.lean#L39) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 阶段义务](条文补录501.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L113) · [第 17 条 · 义务](行为规范001.lean#L117) · [第 18 条 · 明示途径核对](条文补录2701.lean#L51) · [第 19 条 · 义务](行为规范001.lean#L121) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 22 条 · 条件义务](条文补录401.lean#L54) · [第 23 条 · 提前量](条文补录101.lean#L13) · [第 24 条 · 分项禁止](条文补录301.lean#L46) · [第 25 条 · 工作日数余量](条文补录001.lean#L57) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L125) · [第 28 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 29 条 · 另有约定例外核对](条文补录8001.lean#L11) · [第 30 条 · 公示公开要求](条文补录2401.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L129) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 34 条 · 分项禁止](条文补录301.lean#L67) · [第 35 条 · 逐年办理](条文补录1201.lean#L26) · [第 36 条 · 制定编制主体](条文补录2201.lean#L12) · [第 37 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 39 条 · 条件义务](条文补录401.lean#L67) · [40](石家庄市供热用热条例.lean#L15) · [第 41 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 42 条 · 条件义务](条文补录401.lean#L80) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 44 条 · 公示公开要求](条文补录2401.lean#L24) · [第 45 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 46 条 · 义务](行为规范001.lean#L133) · [第 47 条 · 义务](行为规范001.lean#L137) · [第 48 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 49 条 · 立即办理](条文补录1201.lean#L39) · [第 50 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 51 条 · 并列义务](条文补录401.lean#L93) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 53 条 · 罚款区间](条文补录001.lean#L71) · [第 54 条 · 罚款区间](条文补录001.lean#L84) · [第 55 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L10) · [第 56 条 · 罚款区间](条文补录001.lean#L97) · [第 57 条 · 罚款区间](条文补录001.lean#L110) · [第 58 条 · 罚款上限](条文补录101.lean#L31) · [第 59 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 60 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 61 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 62 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 63 条 · 何时开始施行](条文补录001.lean#L123) |
| [石家庄市停车管理条例](原文/石家庄市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L144) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 8 条 · 义务](行为规范001.lean#L148) · [第 9 条 · 主体权利行使](条文补录901.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L152) · [第 11 条 · 义务](行为规范001.lean#L156) · [第 12 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L10) · [15](石家庄市停车管理条例.lean#L11) · [第 16 条 · 标准规范核对](条文补录1401.lean#L52) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 18 条 · 条件义务](条文补录401.lean#L106) · [第 19 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 20 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 21 条 · 限定方式与履行义务](条文补录14807.lean#L11) · [第 22 条 · 条件许可行为](条文补录901.lean#L25) · [第 23 条 · 义务](行为规范001.lean#L160) · [第 24 条 · 条件义务](条文补录401.lean#L119) · [第 25 条 · 分项义务](条文补录301.lean#L88) · [第 26 条 · 普遍禁止](条文补录701.lean#L27) · [第 27 条 · 鼓励事项](条文补录1501.lean#L26) · [28](石家庄市停车管理条例.lean#L38) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 30 条 · 鼓励事项](条文补录1501.lean#L40) · [第 31 条 · 期限余量](数值规则.lean#L27) · [第 32 条 · 分项义务](条文补录301.lean#L107) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 34 条 · 分项义务](条文补录301.lean#L130) · [第 35 条 · 办理场合下的禁令记录](条文补录14802.lean#L13) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 37 条 · 条件许可行为](条文补录901.lean#L38) · [第 38 条 · 法律法规转致](条文补录1001.lean#L39) · [第 39 条 · 罚款区间](条文补录001.lean#L136) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 41 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 42 条 · 何时开始施行](条文补录001.lean#L149) |
| [石家庄市全民健身条例](原文/石家庄市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L152) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 7 条 · 鼓励事项](条文补录1501.lean#L54) · [第 8 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 9 条 · 会同办理](条文补录1201.lean#L52) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 11 条 · 办理程度核对](条文补录2501.lean#L39) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 13 条 · 禁止](行为规范001.lean#L167) · [14](石家庄市全民健身条例.lean#L11) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 16 条 · 义务](行为规范001.lean#L171) · [第 17 条 · 会同办理](条文补录1201.lean#L65) · [第 18 条 · 规定要求核对](条文补录1401.lean#L65) · [第 19 条 · 周期办理](条文补录1201.lean#L78) · [第 20 条 · 层级履行核对](条文补录4701.lean#L43) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 22 条 · 数量下限](条文补录101.lean#L42) · [第 23 条 · 组织开展活动](条文补录1701.lean#L64) · [第 24 条 · 结合特定情况办理](条文补录1801.lean#L64) · [第 25 条 · 并列两项任务](条文补录1101.lean#L117) · [第 26 条 · 普遍禁止](条文补录701.lean#L40) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 30 条 · 并列三项任务](条文补录1101.lean#L130) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 32 条 · 并列两项任务](条文补录1101.lean#L143) · [第 33 条 · 并列两项任务](条文补录1101.lean#L156) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 35 条 · 并列义务](条文补录401.lean#L132) · [36](石家庄市全民健身条例.lean#L26) · [第 37 条 · 鼓励事项](条文补录1501.lean#L68) · [第 38 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 39 条 · 办理程度核对](条文补录2501.lean#L52) · [第 40 条 · 鼓励事项](条文补录1501.lean#L82) · [第 41 条 · 义务](行为规范001.lean#L175) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 44 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L104) · [第 47 条 · 何时开始施行](条文补录001.lean#L162) |
| [石家庄市公共场所禁止吸烟的规定](原文/石家庄市公共场所禁止吸烟的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 鼓励事项](条文补录1501.lean#L96) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 6 条 · 分项义务](条文补录301.lean#L168) · [7](石家庄市公共场所禁止吸烟的规定.lean#L11) · [第 8 条 · 罚款区间](数值规则.lean#L43) · [9](石家庄市公共场所禁止吸烟的规定.lean#L30) · [第 10 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 11 条 · 条件许可行为](条文补录901.lean#L51) · [第 12 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 13 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 14 条 · 何时开始施行](条文补录14202.lean#L14) |
| [石家庄市公共文明行为条例](原文/石家庄市公共文明行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L186) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 办理程度核对](条文补录2501.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L182) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [10](石家庄市公共文明行为条例.lean#L11) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 12 条 · 并列两项任务](条文补录1101.lean#L169) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 16 条 · 义务](行为规范001.lean#L186) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 18 条 · 县级以上职责](条文补录701.lean#L53) · [19](石家庄市公共文明行为条例.lean#L42) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 21 条 · 罚款区间](条文补录001.lean#L175) · [第 22 条 · 罚款区间](数值规则.lean#L56) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 25 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 29 条 · 义务](行为规范001.lean#L190) · [第 30 条 · 何时开始施行](条文补录001.lean#L193) |
| [石家庄市公园管理条例](原文/石家庄市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 5 条 · 义务](行为规范001.lean#L197) · [第 6 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 7 条 · 分项义务](条文补录301.lean#L202) · [第 8 条 · 组织实施主体](条文补录2201.lean#L25) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 14 条 · 规定要求核对](条文补录1401.lean#L78) · [第 15 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 16 条 · 规定要求核对](条文补录1401.lean#L91) · [第 17 条 · 条件义务](条文补录401.lean#L145) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 19 条 · 义务](行为规范001.lean#L201) · [第 20 条 · 义务](行为规范001.lean#L205) · [第 21 条 · 义务](行为规范001.lean#L209) · [第 22 条 · 分项义务](条文补录301.lean#L224) · [第 23 条 · 及时办理](条文补录1201.lean#L104) · [第 24 条 · 义务](行为规范001.lean#L213) · [第 25 条 · 义务](行为规范001.lean#L217) · [第 26 条 · 义务](行为规范001.lean#L221) · [第 27 条 · 义务](行为规范001.lean#L225) · [第 28 条 · 义务](行为规范001.lean#L229) · [第 29 条 · 规定要求核对](条文补录1401.lean#L104) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 31 条 · 义务](行为规范001.lean#L233) · [第 32 条 · 决定审批主体](条文补录2201.lean#L38) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L117) · [34](石家庄市公园管理条例.lean#L11) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 36 条 · 分句条件义务](条文补录601.lean#L66) · [第 37 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L31) · [第 38 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 39 条 · 鼓励事项](条文补录1501.lean#L110) · [第 40 条 · 禁止行为](条文补录001.lean#L206) · [第 41 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 43 条 · 罚款区间](数值规则.lean#L71) · [第 44 条 · 法律法规转致](条文补录1001.lean#L156) · [45](石家庄市公园管理条例.lean#L30) · [第 46 条 · 何时开始施行](条文补录14202.lean#L28) |
| [石家庄市养犬管理条例](原文/石家庄市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee) | 51 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [4](石家庄市养犬管理条例.lean#L73) · [第 5 条 · 层级履行核对](条文补录4701.lean#L58) · [第 6 条 · 义务](行为规范001.lean#L240) · [7](石家庄市养犬管理条例.lean#L11) · [第 8 条 · 加强工作](条文补录1701.lean#L77) · [第 9 条 · 分项义务](条文补录301.lean#L244) · [第 10 条 · 分项义务](条文补录301.lean#L265) · [11](石家庄市养犬管理条例.lean#L93) · [12](石家庄市养犬管理条例.lean#L116) · [第 13 条 · 明示办理主体与职责范围](条文补录27201.lean#L30) · [第 14 条 · 职责分工事项](条文补录801.lean#L71) · [第 15 条 · 协助职责核对](条文补录2801.lean#L52) · [第 16 条 · 条件义务](条文补录401.lean#L158) · [第 17 条 · 期限余量](数值规则.lean#L86) · [第 18 条 · 全部条件](条文补录001.lean#L226) · [第 19 条 · 鼓励事项](条文补录1501.lean#L124) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 21 条 · 工作日数余量](条文补录001.lean#L244) · [第 22 条 · 日数余量](条文补录001.lean#L264) · [第 23 条 · 日数余量](条文补录001.lean#L277) · [第 24 条 · 制度运行与推行核对](条文补录14804.lean#L11) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 26 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 27 条 · 条件义务](条文补录401.lean#L171) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 29 条 · 分项义务](条文补录301.lean#L285) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 31 条 · 同一记录可选事项核对](条文补录6701.lean#L75) · [第 32 条 · 立即办理](条文补录1201.lean#L130) · [33](石家庄市养犬管理条例.lean#L135) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 35 条 · 义务](行为规范001.lean#L244) · [第 36 条 · 分句条件义务](条文补录601.lean#L79) · [第 37 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 39 条 · 分项义务](条文补录301.lean#L314) · [第 40 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 41 条 · 罚款区间](条文补录001.lean#L296) · [第 42 条 · 罚款区间](条文补录001.lean#L309) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 44 条 · 罚款区间](条文补录001.lean#L339) · [第 45 条 · 罚款区间](条文补录001.lean#L352) · [第 46 条 · 罚款区间](条文补录001.lean#L365) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 48 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 49 条 · 日数余量](条文补录001.lean#L379) · [50](石家庄市养犬管理条例.lean#L36) · [第 51 条 · 何时开始施行](条文补录001.lean#L392) |
| [石家庄市再生资源回收利用管理条例](原文/石家庄市再生资源回收利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](石家庄市再生资源回收利用管理条例.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 义务](行为规范001.lean#L251) · [第 9 条 · 义务](行为规范001.lean#L255) · [第 10 条 · 义务](行为规范001.lean#L259) · [第 11 条 · 条件许可行为](条文补录901.lean#L64) · [第 12 条 · 全部条件](条文补录001.lean#L405) · [第 13 条 · 分项义务](条文补录301.lean#L335) · [14](石家庄市再生资源回收利用管理条例.lean#L29) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 16 条 · 日数余量](条文补录001.lean#L422) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 19 条 · 数量下限](条文补录101.lean#L57) · [第 20 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 21 条 · 阶段义务](条文补录501.lean#L54) · [第 22 条 · 分项义务](条文补录301.lean#L357) · [第 23 条 · 义务](行为规范001.lean#L263) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 25 条 · 可选办理方式](条文补录3101.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L267) · [第 27 条 · 法律法规转致](条文补录1001.lean#L169) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 29 条 · 罚款区间](条文补录001.lean#L435) · [第 30 条 · 罚款区间](条文补录001.lean#L448) · [第 31 条 · 罚款区间](数值规则.lean#L102) · [第 32 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 33 条 · 何时开始施行](条文补录001.lean#L461) |
| [石家庄市出租汽车管理条例](原文/石家庄市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L274) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L31) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L49) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 14 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 15 条 · 工作日数余量](条文补录001.lean#L474) · [第 16 条 · 提前量](条文补录101.lean#L68) · [第 17 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 18 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 19 条 · 分句条件义务](条文补录601.lean#L92) · [第 20 条 · 日数余量](条文补录001.lean#L488) · [第 21 条 · 全部条件](条文补录001.lean#L501) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 24 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 25 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L12) · [第 26 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 27 条 · 主体许可行为](条文补录901.lean#L77) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 30 条 · 条件许可行为](条文补录901.lean#L90) · [第 31 条 · 禁止行为](条文补录001.lean#L518) · [第 32 条 · 逐项履行和适用性核对](条文补录7901.lean#L67) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 34 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 35 条 · 普遍禁止](条文补录701.lean#L66) · [第 36 条 · 签署事项核对](条文补录3001.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L278) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 39 条 · 任一情形](条文补录001.lean#L538) · [第 40 条 · 任一情形](条文补录001.lean#L556) · [第 41 条 · 任一情形](条文补录001.lean#L574) · [第 42 条 · 义务](行为规范001.lean#L282) · [43](石家庄市出租汽车管理条例.lean#L11) · [第 44 条 · 期限余量](数值规则.lean#L115) · [第 45 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 46 条 · 分句条件禁止](条文补录601.lean#L105) · [第 47 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L26) · [48](石家庄市出租汽车管理条例.lean#L33) · [第 49 条 · 罚款区间](条文补录001.lean#L590) · [第 50 条 · 罚款区间](条文补录001.lean#L603) · [第 51 条 · 任一情形](条文补录001.lean#L622) · [第 52 条 · 罚款区间](条文补录001.lean#L638) · [第 53 条 · 任一情形](条文补录001.lean#L651) · [第 54 条 · 任一情形](条文补录001.lean#L669) · [第 55 条 · 任一情形](条文补录001.lean#L687) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 58 条 · 法律法规转致](条文补录1001.lean#L221) · [第 59 条 · 何时开始施行](条文补录14202.lean#L42) |
| [石家庄市制定地方性法规条例](原文/石家庄市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 4 条 · 义务](行为规范001.lean#L289) · [第 5 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 6 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 7 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 8 条 · 义务](行为规范001.lean#L293) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 10 条 · 可选事项正反记录核对](条文补录9701.lean#L112) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 12 条 · 条件义务](条文补录401.lean#L184) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 14 条 · 条件义务](条文补录401.lean#L197) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 办理管理主体](条文补录2201.lean#L51) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 19 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [22](石家庄市制定地方性法规条例.lean#L11) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 24 条 · 明确事项核对](条文补录3001.lean#L25) · [第 25 条 · 报告报送要求](条文补录2401.lean#L37) · [第 26 条 · 日数余量](条文补录001.lean#L706) · [第 27 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 28 条 · 条件义务](条文补录401.lean#L210) · [第 29 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 30 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 31 条 · 派员职责核对](条文补录2801.lean#L65) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 34 条 · 并列行为核对](条文补录2301.lean#L40) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 36 条 · 过半数](条文补录101.lean#L80) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 39 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 40 条 · 制定编制主体](条文补录2201.lean#L64) · [第 41 条 · 办理场合与履行记录](条文补录10701.lean#L84) · [第 42 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 43 条 · 阶段义务](条文补录501.lean#L80) · [第 44 条 · 数量下限](条文补录101.lean#L93) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 46 条 · 明示途径核对](条文补录2701.lean#L103) · [第 47 条 · 并列义务](条文补录401.lean#L223) · [第 48 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 50 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 51 条 · 可选决策程序](条文补录3101.lean#L68) · [第 52 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 53 条 · 过半数](条文补录101.lean#L108) · [第 54 条 · 可选办理方式](条文补录3101.lean#L82) · [第 55 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 56 条 · 办理管理主体](条文补录2201.lean#L77) · [第 57 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L43) · [第 58 条 · 明示记载内容核对](条文补录3001.lean#L38) · [59](石家庄市制定地方性法规条例.lean#L26) · [第 60 条 · 及时办理](条文补录1201.lean#L169) · [第 61 条 · 日数余量](条文补录001.lean#L721) · [第 62 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 63 条 · 可选事项正反记录核对](条文补录9701.lean#L132) · [第 64 条 · 过半数](条文补录101.lean#L122) · [第 65 条 · 日数余量](条文补录001.lean#L734) · [第 66 条 · 可选行为逐份记录核对](条文补录9101.lean#L84) · [第 67 条 · 日数余量](条文补录001.lean#L748) · [第 68 条 · 期限余量](数值规则.lean#L130) · [第 69 条 · 列举情形之一](条文补录301.lean#L376) · [第 70 条 · 任一情形](条文补录001.lean#L762) · [第 71 条 · 并列行为核对](条文补录2301.lean#L54) · [第 72 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 73 条 · 直接负责事项](条文补录801.lean#L101) · [第 74 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 75 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 76 条 · 何时开始施行](条文补录14202.lean#L56) |
| [石家庄市医疗卫生设施规划建设管理条例](原文/石家庄市医疗卫生设施规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293) | 23 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 并列原则核对](条文补录1401.lean#L117) · [第 3 条 · 义务](行为规范001.lean#L300) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [5](石家庄市医疗卫生设施规划建设管理条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L304) · [第 7 条 · 明确事项核对](条文补录3001.lean#L51) · [8](石家庄市医疗卫生设施规划建设管理条例.lean#L25) · [第 9 条 · 分句条件义务](条文补录601.lean#L118) · [第 10 条 · 义务](行为规范001.lean#L308) · [第 11 条 · 义务](行为规范001.lean#L312) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 13 条 · 义务](行为规范001.lean#L316) · [第 14 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 16 条 · 标准规范核对](条文补录1401.lean#L130) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L156) · [18](石家庄市医疗卫生设施规划建设管理条例.lean#L52) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 20 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 22 条 · 法律法规转致](条文补录1001.lean#L247) · [第 23 条 · 何时开始施行](条文补录001.lean#L780) |
| [石家庄市各级人民代表大会常务委员会规范性文件备案审查条例](原文/石家庄市各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L80) · [6](石家庄市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L60) · [第 7 条 · 日数余量](条文补录001.lean#L793) · [第 8 条 · 义务](行为规范001.lean#L323) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 10 条 · 期限余量](数值规则.lean#L143) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 12 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [13](石家庄市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [第 14 条 · 义务和选项分句分别核对](条文补录14808.lean#L12) · [第 15 条 · 适用语境与选择办理](条文补录14807.lean#L28) · [16](石家庄市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L34) · [第 17 条 · 日数余量](条文补录001.lean#L809) · [第 18 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L11) · [第 19 条 · 阶段义务](条文补录501.lean#L93) · [第 20 条 · 义务](行为规范001.lean#L327) · [第 21 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L30) · [第 22 条 · 并列四项任务](条文补录1101.lean#L182) · [第 23 条 · 义务](行为规范001.lean#L331) · [第 24 条 · 何时开始施行](条文补录27401.lean#L14) |
| [石家庄市城乡规划条例](原文/石家庄市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e) | 74 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 7 条 · 县级以上职责](条文补录701.lean#L79) · [第 8 条 · 实际情况和需要核对](条文补录14201.lean#L11) · [第 9 条 · 组织实施主体](条文补录2201.lean#L90) · [第 10 条 · 分句条件义务](条文补录601.lean#L131) · [第 11 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 15 条 · 主体许可行为](条文补录901.lean#L103) · [第 16 条 · 规定要求核对](条文补录1401.lean#L143) · [第 17 条 · 数量下限](条文补录101.lean#L135) · [第 18 条 · 日数余量](条文补录001.lean#L824) · [第 19 条 · 组织职责核对](条文补录2801.lean#L91) · [第 20 条 · 规定要求核对](条文补录1401.lean#L156) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 22 条 · 制定文件](条文补录1601.lean#L155) · [第 23 条 · 分句条件义务](条文补录601.lean#L144) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 25 条 · 条件下的两项禁止](条文补录601.lean#L157) · [第 26 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 28 条 · 协调关系核对](条文补录2701.lean#L116) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 31 条 · 数量上限](条文补录101.lean#L147) · [第 32 条 · 期限余量](数值规则.lean#L158) · [第 33 条 · 工作日数余量](条文补录001.lean#L837) · [第 34 条 · 适用语境与选择办理](条文补录13801.lean#L79) · [第 35 条 · 事后授权分支核对](条文补录3701.lean#L82) · [第 36 条 · 义务](行为规范001.lean#L338) · [第 37 条 · 条件禁止](条文补录401.lean#L236) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 39 条 · 工作日数余量](条文补录001.lean#L857) · [第 40 条 · 工作日数余量](条文补录001.lean#L876) · [第 41 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L66) · [第 42 条 · 工作日数余量](条文补录001.lean#L895) · [43](石家庄市城乡规划条例.lean#L65) · [第 44 条 · 工作日数余量](条文补录001.lean#L910) · [第 45 条 · 工作日数余量](条文补录001.lean#L930) · [46](石家庄市城乡规划条例.lean#L11) · [47](石家庄市城乡规划条例.lean#L31) · [第 48 条 · 数量下限](条文补录101.lean#L159) · [第 49 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 50 条 · 工作日数余量](条文补录001.lean#L951) · [第 51 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 52 条 · 条件禁止](条文补录401.lean#L249) · [第 53 条 · 义务](行为规范001.lean#L342) · [第 54 条 · 工作日数余量](条文补录001.lean#L971) · [第 55 条 · 报告报送要求](条文补录2401.lean#L50) · [第 56 条 · 义务](行为规范001.lean#L346) · [第 57 条 · 及时办理](条文补录1201.lean#L182) · [第 58 条 · 并列三项任务](条文补录1101.lean#L195) · [第 59 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 60 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 61 条 · 数量下限](条文补录101.lean#L175) · [第 62 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 63 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L28) · [第 64 条 · 及时办理](条文补录1201.lean#L195) · [第 65 条 · 责令事项核对](条文补录2601.lean#L12) · [第 66 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 67 条 · 罚款区间](条文补录001.lean#L990) · [第 68 条 · 罚款区间](条文补录001.lean#L1003) · [第 69 条 · 罚款区间](条文补录001.lean#L1016) · [第 70 条 · 罚款区间](条文补录001.lean#L1029) · [第 71 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [72](石家庄市城乡规划条例.lean#L79) · [第 73 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 74 条 · 何时开始施行](条文补录14202.lean#L70) |
| [石家庄市城市供水用水管理条例](原文/石家庄市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L397) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L34) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 鼓励事项](条文补录1501.lean#L152) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 7 条 · 义务](行为规范001.lean#L353) · [第 8 条 · 鼓励事项](条文补录1501.lean#L166) · [第 9 条 · 鼓励职责核对](条文补录2801.lean#L104) · [第 10 条 · 义务](行为规范001.lean#L357) · [11](石家庄市城市供水用水管理条例.lean#L11) · [第 12 条 · 标准规范核对](条文补录1401.lean#L169) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 14 条 · 县级以上职责](条文补录701.lean#L92) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 16 条 · 办理管理主体](条文补录2201.lean#L103) · [第 17 条 · 禁止行为](条文补录001.lean#L1045) · [第 18 条 · 条件义务](条文补录401.lean#L262) · [第 19 条 · 期限余量](数值规则.lean#L172) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 21 条 · 义务](行为规范001.lean#L361) · [第 22 条 · 立即办理](条文补录1201.lean#L208) · [第 23 条 · 义务](行为规范001.lean#L365) · [第 24 条 · 并列义务](条文补录401.lean#L275) · [第 25 条 · 工作日数余量](条文补录001.lean#L1064) · [第 26 条 · 并列义务](条文补录401.lean#L288) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L96) · [28](石家庄市城市供水用水管理条例.lean#L29) · [第 29 条 · 义务](行为规范001.lean#L369) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 31 条 · 阶段义务](条文补录501.lean#L106) · [第 32 条 · 标准规范核对](条文补录1401.lean#L182) · [第 33 条 · 义务](行为规范001.lean#L373) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 35 条 · 按项核对明列禁止](条文补录9301.lean#L97) · [第 36 条 · 条件义务](条文补录401.lean#L301) · [第 37 条 · 阶段义务](条文补录501.lean#L119) · [第 38 条 · 直接负责事项](条文补录801.lean#L161) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 40 条 · 义务](行为规范001.lean#L377) · [第 41 条 · 标准规范核对](条文补录1401.lean#L195) · [第 42 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 43 条 · 义务](行为规范001.lean#L381) · [第 44 条 · 义务](行为规范001.lean#L385) · [第 45 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 46 条 · 义务](行为规范001.lean#L389) · [47](石家庄市城市供水用水管理条例.lean#L58) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 49 条 · 数量下限](条文补录101.lean#L189) · [第 50 条 · 义务](行为规范001.lean#L393) · [第 51 条 · 义务](行为规范001.lean#L397) · [第 52 条 · 义务](行为规范001.lean#L401) · [第 53 条 · 阶段义务](条文补录501.lean#L132) · [第 54 条 · 阶段义务](条文补录501.lean#L145) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 56 条 · 罚款区间](条文补录001.lean#L1082) · [第 57 条 · 罚款区间](条文补录001.lean#L1095) · [第 58 条 · 罚款区间](条文补录001.lean#L1108) · [第 59 条 · 罚款区间](条文补录001.lean#L1123) · [第 60 条 · 任一情形](条文补录001.lean#L1142) · [第 61 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L65) · [第 62 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 63 条 · 何时开始施行](条文补录14202.lean#L84) |
| [石家庄市城市园林绿化管理条例](原文/石家庄市城市园林绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L88) · [第 7 条 · 主体许可行为](条文补录901.lean#L116) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 制定编制主体](条文补录2201.lean#L116) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 12 条 · 分句条件义务](条文补录601.lean#L196) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L195) · [第 15 条 · 数量下限](条文补录101.lean#L200) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 17 条 · 直接负责事项](条文补录801.lean#L191) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 20 条 · 分项义务](条文补录301.lean#L413) · [第 21 条 · 阶段义务](条文补录501.lean#L158) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 25 条 · 条件许可行为](条文补录901.lean#L129) · [第 26 条 · 数量下限](条文补录101.lean#L217) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 28 条 · 义务](行为规范001.lean#L408) · [第 29 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L412) · [第 31 条 · 义务](行为规范001.lean#L416) · [第 32 条 · 条件义务](条文补录401.lean#L314) · [第 33 条 · 组织活动](条文补录1701.lean#L90) · [第 34 条 · 鼓励事项](条文补录1501.lean#L180) · [第 35 条 · 义务](行为规范001.lean#L420) · [第 36 条 · 普遍禁止](条文补录701.lean#L105) · [第 37 条 · 义务](行为规范001.lean#L424) · [第 38 条 · 义务](行为规范001.lean#L428) · [第 39 条 · 禁止行为明示修饰语核对](条文补录14204.lean#L12) · [第 40 条 · 必经手续要求](条文补录3501.lean#L41) · [第 41 条 · 逐项要求的履行记录](条文补录12801.lean#L29) · [第 42 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 43 条 · 禁止行为](条文补录001.lean#L1159) · [第 44 条 · 禁止](行为规范001.lean#L432) · [45](石家庄市城市园林绿化管理条例.lean#L11) · [第 46 条 · 数量上限](条文补录101.lean#L230) · [第 47 条 · 办理管理主体](条文补录2201.lean#L129) · [第 48 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 49 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 50 条 · 条件义务](条文补录401.lean#L327) · [第 51 条 · 义务](行为规范001.lean#L436) · [第 52 条 · 义务](行为规范001.lean#L440) · [第 53 条 · 义务](行为规范001.lean#L444) · [第 54 条 · 义务与禁止](条文补录601.lean#L222) · [第 55 条 · 工作日数余量](条文补录001.lean#L1183) · [第 56 条 · 直接负责事项](条文补录801.lean#L206) · [第 57 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 59 条 · 罚款区间](数值规则.lean#L187) · [第 60 条 · 罚款区间](条文补录001.lean#L1196) · [第 61 条 · 倍数罚款](条文补录101.lean#L244) · [第 62 条 · 法律法规转致](条文补录1001.lean#L286) · [63](石家庄市城市园林绿化管理条例.lean#L56) · [第 64 条 · 条内完整释义与用语一致性](条文补录19401.lean#L52) · [65](石家庄市城市园林绿化管理条例.lean#L29) · [第 66 条 · 何时开始施行](条文补录14202.lean#L98) |
| [石家庄市城市市容和环境卫生管理条例](原文/石家庄市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L433) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 义务](行为规范001.lean#L451) · [第 9 条 · 可选办理方式](条文补录3101.lean#L96) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 11 条 · 办理管理主体](条文补录2201.lean#L142) · [12](石家庄市城市市容和环境卫生管理条例.lean#L78) · [第 13 条 · 罚款区间](条文补录001.lean#L1215) · [第 14 条 · 标准规范核对](条文补录1401.lean#L208) · [第 15 条 · 罚款区间](条文补录001.lean#L1230) · [第 16 条 · 罚款区间](条文补录001.lean#L1245) · [第 17 条 · 罚款区间](条文补录001.lean#L1259) · [第 18 条 · 罚款区间](条文补录001.lean#L1273) · [第 19 条 · 罚款区间](条文补录001.lean#L1287) · [第 20 条 · 罚款区间](数值规则.lean#L204) · [第 21 条 · 义务与禁止](条文补录601.lean#L235) · [第 22 条 · 罚款区间](条文补录001.lean#L1302) · [第 23 条 · 罚款区间](条文补录001.lean#L1317) · [第 24 条 · 罚款区间](条文补录001.lean#L1331) · [第 25 条 · 罚款区间](条文补录001.lean#L1346) · [第 26 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 28 条 · 罚款区间](条文补录001.lean#L1360) · [第 29 条 · 制定编制主体](条文补录2201.lean#L155) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 31 条 · 罚款区间](条文补录001.lean#L1375) · [第 32 条 · 督促职责核对](条文补录2801.lean#L130) · [第 33 条 · 罚款区间](条文补录001.lean#L1395) · [第 34 条 · 罚款区间](条文补录001.lean#L1419) · [第 35 条 · 罚款区间](条文补录001.lean#L1438) · [第 36 条 · 义务](行为规范001.lean#L455) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 38 条 · 罚款区间](条文补录001.lean#L1452) · [第 39 条 · 罚款区间](条文补录001.lean#L1467) · [第 40 条 · 罚款区间](条文补录001.lean#L1481) · [第 41 条 · 罚款区间](条文补录001.lean#L1495) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 43 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 44 条 · 罚款区间](条文补录001.lean#L1509) · [第 45 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L1522) · [第 47 条 · 规定要求核对](条文补录1401.lean#L221) · [第 48 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 50 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 51 条 · 罚款区间](条文补录001.lean#L1538) · [第 52 条 · 前件和对应事项之同时办理](条文补录19501.lean#L80) · [53](石家庄市城市市容和环境卫生管理条例.lean#L11) · [第 54 条 · 义务](行为规范001.lean#L459) · [第 55 条 · 义务](行为规范001.lean#L463) · [第 56 条 · 分句条件禁止](条文补录601.lean#L248) · [第 57 条 · 条件许可行为](条文补录901.lean#L142) · [第 58 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 59 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [60](石家庄市城市市容和环境卫生管理条例.lean#L32) · [第 61 条 · 列明范围的单向归入](条文补录19401.lean#L70) · [第 62 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 63 条 · 何时开始施行](条文补录001.lean#L1552) |
| [石家庄市城市市政工程设施管理条例](原文/石家庄市城市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L236) · [5](石家庄市城市市政工程设施管理条例.lean#L11) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [8](石家庄市城市市政工程设施管理条例.lean#L26) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 10 条 · 鼓励事项](条文补录1501.lean#L194) · [第 11 条 · 健全或完善事项](条文补录1601.lean#L220) · [第 12 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L470) · [第 14 条 · 分句条件禁止](条文补录601.lean#L261) · [第 15 条 · 条件义务](条文补录401.lean#L340) · [第 16 条 · 并列行为核对](条文补录14803.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L353) · [第 18 条 · 分项义务](条文补录301.lean#L449) · [第 19 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L9) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 21 条 · 义务](行为规范001.lean#L474) · [第 22 条 · 义务](行为规范001.lean#L478) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 24 条 · 义务](行为规范001.lean#L482) · [第 25 条 · 义务](行为规范001.lean#L486) · [第 26 条 · 普遍禁止](条文补录701.lean#L118) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 28 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 30 条 · 义务](行为规范001.lean#L490) · [第 31 条 · 义务](行为规范001.lean#L494) · [第 32 条 · 标准规范核对](条文补录1401.lean#L234) · [第 33 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 35 条 · 罚款上限](条文补录101.lean#L258) · [第 36 条 · 罚款区间](数值规则.lean#L218) · [第 37 条 · 罚款上限](条文补录101.lean#L276) · [第 38 条 · 限期指令核对](条文补录2601.lean#L26) · [第 39 条 · 罚款区间](条文补录001.lean#L1565) · [第 40 条 · 罚款区间](条文补录001.lean#L1578) · [第 41 条 · 罚款区间](条文补录001.lean#L1592) · [第 42 条 · 法律法规转致](条文补录1001.lean#L299) · [43](石家庄市城市市政工程设施管理条例.lean#L53) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 45 条 · 何时开始施行](条文补录001.lean#L1605) |
| [石家庄市城市排水管理条例](原文/石家庄市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [2](石家庄市城市排水管理条例.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 职责分工事项](条文补录801.lean#L251) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 8 条 · 义务](行为规范001.lean#L501) · [第 9 条 · 标准规范核对](条文补录1401.lean#L247) · [第 10 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 11 条 · 义务](行为规范001.lean#L505) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 13 条 · 分句条件禁止](条文补录601.lean#L287) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 15 条 · 义务](行为规范001.lean#L509) · [第 16 条 · 期限余量](数值规则.lean#L231) · [第 17 条 · 办理管理主体](条文补录2201.lean#L168) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 19 条 · 条件义务](条文补录401.lean#L366) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 21 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 22 条 · 分项义务](条文补录301.lean#L470) · [第 23 条 · 工作日数余量](条文补录001.lean#L1618) · [第 24 条 · 条件义务](条文补录401.lean#L379) · [第 25 条 · 数量上限](条文补录101.lean#L291) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L152) · [27](石家庄市城市排水管理条例.lean#L30) · [第 28 条 · 义务](行为规范001.lean#L513) · [第 29 条 · 禁止行为](条文补录001.lean#L1636) · [第 30 条 · 义务](行为规范001.lean#L517) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 32 条 · 义务](行为规范001.lean#L521) · [第 33 条 · 分句条件义务](条文补录601.lean#L300) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L166) · [第 35 条 · 阶段义务](条文补录501.lean#L171) · [第 36 条 · 标准规范核对](条文补录1401.lean#L260) · [37](石家庄市城市排水管理条例.lean#L55) · [第 38 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 39 条 · 禁止行为](条文补录001.lean#L1653) · [第 40 条 · 义务](行为规范001.lean#L525) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 42 条 · 罚款区间](条文补录001.lean#L1672) · [第 43 条 · 罚款区间](条文补录001.lean#L1686) · [第 44 条 · 罚款区间](条文补录001.lean#L1700) · [第 45 条 · 罚款区间](条文补录001.lean#L1713) · [第 46 条 · 罚款区间](条文补录001.lean#L1726) · [第 47 条 · 罚款区间](条文补录001.lean#L1739) · [第 48 条 · 同版术语与属类核对](条文补录10801.lean#L46) · [第 49 条 · 何时开始施行](条文补录14202.lean#L112) |
| [石家庄市城市更新条例](原文/石家庄市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L490) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 并列两项任务](条文补录1101.lean#L208) · [第 7 条 · 直接负责事项](条文补录801.lean#L281) · [第 8 条 · 层级履行核对](条文补录4701.lean#L88) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 10 条 · 会同办理](条文补录1201.lean#L221) · [第 11 条 · 阶段义务](条文补录501.lean#L184) · [12](石家庄市城市更新条例.lean#L11) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 14 条 · 明确事项核对](条文补录3001.lean#L64) · [第 15 条 · 条件许可行为](条文补录901.lean#L155) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 17 条 · 事项发生阶段核对](条文补录7001.lean#L56) · [第 18 条 · 条件许可行为](条文补录901.lean#L168) · [第 19 条 · 比例下限](条文补录101.lean#L302) · [20](石家庄市城市更新条例.lean#L28) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 24 条 · 条件义务](条文补录401.lean#L392) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 28 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 30 条 · 并列原则核对](条文补录1401.lean#L273) · [第 31 条 · 并列两项任务](条文补录1101.lean#L221) · [第 32 条 · 鼓励事项](条文补录1501.lean#L208) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 34 条 · 可选办理方式](条文补录3101.lean#L110) · [第 35 条 · 可选行为记录](条文补录9901.lean#L12) · [第 36 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 37 条 · 条件许可行为](条文补录901.lean#L181) · [第 38 条 · 层级履行核对](条文补录4701.lean#L103) · [第 39 条 · 加强工作](条文补录1701.lean#L116) · [第 40 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 42 条 · 责任转致核对](条文补录3301.lean#L68) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [44](石家庄市城市更新条例.lean#L52) · [第 45 条 · 何时开始施行](条文补录001.lean#L1752) |
| [石家庄市城市管理综合执法条例](原文/石家庄市城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2) | 48 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L513) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 6 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 8 条 · 办理程度核对](条文补录2501.lean#L143) · [第 9 条 · 正向行为及其限定核对](条文补录14204.lean#L28) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L142) · [第 11 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L45) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 13 条 · 决定审批主体](条文补录2201.lean#L181) · [第 14 条 · 组织实施主体](条文补录2201.lean#L194) · [第 15 条 · 义务](行为规范001.lean#L532) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 17 条 · 并列行为核对](条文补录2301.lean#L68) · [第 18 条 · 期限余量](数值规则.lean#L245) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 20 条 · 义务](行为规范001.lean#L536) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L209) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 24 条 · 数量下限](条文补录101.lean#L316) · [第 25 条 · 鼓励事项](条文补录1501.lean#L222) · [26](石家庄市城市管理综合执法条例.lean#L11) · [第 27 条 · 日数余量](条文补录001.lean#L1765) · [第 28 条 · 日数余量](条文补录001.lean#L1779) · [第 29 条 · 条件许可行为](条文补录901.lean#L194) · [第 30 条 · 分句条件义务](条文补录601.lean#L313) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 32 条 · 义务](行为规范001.lean#L540) · [第 33 条 · 义务](行为规范001.lean#L544) · [第 34 条 · 义务](行为规范001.lean#L548) · [第 35 条 · 义务](行为规范001.lean#L552) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 37 条 · 日数余量](条文补录001.lean#L1792) · [第 38 条 · 义务](行为规范001.lean#L556) · [第 39 条 · 义务](行为规范001.lean#L560) · [第 40 条 · 条件权利行使](条文补录901.lean#L207) · [第 41 条 · 条件许可行为](条文补录901.lean#L220) · [第 42 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 45 条 · 义务](行为规范001.lean#L564) · [46](石家庄市城市管理综合执法条例.lean#L26) · [第 47 条 · 参照依据与可比性记录](条文补录13501.lean#L42) · [第 48 条 · 何时开始施行](条文补录27401.lean#L28) |
| [石家庄市大气污染防治条例](原文/石家庄市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6) | 87 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L529) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 层级履行核对](条文补录4701.lean#L118) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 8 条 · 层级履行核对](条文补录4701.lean#L133) · [第 9 条 · 层级履行核对](条文补录4701.lean#L148) · [第 10 条 · 义务](行为规范001.lean#L571) · [第 11 条 · 义务](行为规范001.lean#L575) · [第 12 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L234) · [15](石家庄市大气污染防治条例.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L579) · [第 17 条 · 两项禁止](条文补录601.lean#L326) · [第 18 条 · 义务](行为规范001.lean#L583) · [第 19 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 20 条 · 如实提供](条文补录1201.lean#L247) · [第 21 条 · 义务](行为规范001.lean#L587) · [第 22 条 · 义务](行为规范001.lean#L591) · [第 23 条 · 层级履行核对](条文补录4701.lean#L163) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 26 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 30 条 · 并列两项任务](条文补录1101.lean#L234) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 33 条 · 明示选择分句的行使与保留](条文补录30201.lean#L9) · [第 34 条 · 义务](行为规范001.lean#L595) · [第 35 条 · 义务](行为规范001.lean#L599) · [第 36 条 · 标准规范核对](条文补录1401.lean#L286) · [第 37 条 · 并列四项任务](条文补录1101.lean#L247) · [第 38 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 39 条 · 明示途径核对](条文补录2701.lean#L155) · [40](石家庄市大气污染防治条例.lean#L29) · [第 41 条 · 条件下的义务与禁止](条文补录601.lean#L339) · [第 42 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 43 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 44 条 · 义务](行为规范001.lean#L603) · [第 45 条 · 层级履行核对](条文补录4701.lean#L178) · [第 46 条 · 依指定依据办理](条文补录1201.lean#L273) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 48 条 · 分句条件义务](条文补录601.lean#L352) · [第 49 条 · 登记备案要求](条文补录2401.lean#L63) · [第 50 条 · 并列行为核对](条文补录2301.lean#L82) · [第 51 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 53 条 · 条件义务](条文补录401.lean#L405) · [第 54 条 · 条件义务](条文补录401.lean#L418) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 56 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 57 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 58 条 · 两项措施逐项核对](条文补录14806.lean#L12) · [第 59 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 60 条 · 会同办理](条文补录1201.lean#L286) · [第 61 条 · 阶段义务](条文补录501.lean#L197) · [第 62 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 63 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 64 条 · 罚款区间](条文补录001.lean#L1807) · [第 65 条 · 罚款区间](条文补录001.lean#L1822) · [第 66 条 · 罚款区间](条文补录001.lean#L1840) · [第 67 条 · 任一情形](条文补录001.lean#L1853) · [第 68 条 · 罚款区间](条文补录001.lean#L1868) · [第 69 条 · 罚款区间](条文补录001.lean#L1881) · [第 70 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 71 条 · 罚款区间](条文补录001.lean#L1894) · [第 72 条 · 罚款区间](条文补录001.lean#L1907) · [第 73 条 · 罚款区间](条文补录001.lean#L1921) · [第 74 条 · 罚款区间](条文补录001.lean#L1936) · [第 75 条 · 罚款区间](条文补录001.lean#L1949) · [第 76 条 · 罚款区间](条文补录001.lean#L1962) · [第 77 条 · 罚款区间](条文补录001.lean#L1979) · [第 78 条 · 罚款区间](条文补录001.lean#L1992) · [第 79 条 · 罚款区间](数值规则.lean#L260) · [第 80 条 · 罚款区间](条文补录001.lean#L2005) · [第 81 条 · 罚款区间](条文补录001.lean#L2018) · [第 82 条 · 罚款区间](条文补录001.lean#L2031) · [第 83 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 84 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 85 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 86 条 · 条内完整释义与用语一致性](条文补录19401.lean#L92) · [第 87 条 · 何时开始施行](条文补录14202.lean#L126) |
| [石家庄市实施《中华人民共和国工会法》办法](原文/石家庄市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560) | 41 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L545) · [第 3 条 · 禁止事项正反记录核对](条文补录9701.lean#L252) · [第 4 条 · 普遍禁止](条文补录701.lean#L131) · [5](石家庄市实施《中华人民共和国工会法》办法.lean#L58) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 7 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 8 条 · 义务](行为规范001.lean#L610) · [第 9 条 · 义务](行为规范001.lean#L614) · [第 10 条 · 主体许可行为](条文补录901.lean#L233) · [11](石家庄市实施《中华人民共和国工会法》办法.lean#L11) · [第 12 条 · 禁止](行为规范001.lean#L618) · [13](石家庄市实施《中华人民共和国工会法》办法.lean#L73) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 15 条 · 阶段义务](条文补录501.lean#L210) · [第 16 条 · 会同机构与办理环节](条文补录14203.lean#L11) · [第 17 条 · 及时办理](条文补录1201.lean#L299) · [第 18 条 · 听取职责核对](条文补录2801.lean#L169) · [19](石家庄市实施《中华人民共和国工会法》办法.lean#L28) · [第 20 条 · 参加职责核对](条文补录2801.lean#L182) · [第 21 条 · 办理场合与履行记录](条文补录10701.lean#L246) · [第 22 条 · 主体许可行为](条文补录901.lean#L246) · [第 23 条 · 期限余量](数值规则.lean#L273) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L259) · [26](石家庄市实施《中华人民共和国工会法》办法.lean#L92) · [第 27 条 · 义务](行为规范001.lean#L622) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 30 条 · 协助职责核对](条文补录2801.lean#L195) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 34 条 · 各级职责](条文补录701.lean#L144) · [第 35 条 · 义务](行为规范001.lean#L626) · [第 36 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L299) · [38](石家庄市实施《中华人民共和国工会法》办法.lean#L114) · [第 39 条 · 法律法规转致](条文补录1001.lean#L338) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 41 条 · 何时开始施行](条文补录14202.lean#L140) |
| [石家庄市岗南黄壁庄水库饮用水水源污染防治条例](原文/石家庄市岗南黄壁庄水库饮用水水源污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 义务](行为规范001.lean#L633) · [4](石家庄市岗南黄壁庄水库饮用水水源污染防治条例.lean#L11) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L637) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L312) · [第 9 条 · 义务](行为规范001.lean#L641) · [10](石家庄市岗南黄壁庄水库饮用水水源污染防治条例.lean#L68) · [11](石家庄市岗南黄壁庄水库饮用水水源污染防治条例.lean#L82) · [第 12 条 · 禁止行为](条文补录001.lean#L2044) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 18 条 · 责令改正主体](条文补录2201.lean#L207) · [第 19 条 · 普遍禁止](条文补录701.lean#L157) · [第 20 条 · 义务](行为规范001.lean#L645) · [第 21 条 · 罚款区间](条文补录001.lean#L2068) · [第 22 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 23 条 · 罚款区间](条文补录001.lean#L2081) · [第 24 条 · 罚款区间](条文补录001.lean#L2094) · [25](石家庄市岗南黄壁庄水库饮用水水源污染防治条例.lean#L39) · [第 26 条 · 罚款区间](数值规则.lean#L288) · [第 27 条 · 条件许可行为](条文补录901.lean#L259) · [第 28 条 · 司法机关追究分支](条文补录1001.lean#L364) · [第 29 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 30 条 · 何时开始施行](条文补录14202.lean#L157) |
| [石家庄市市花管理规定](原文/石家庄市市花管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211) | 16 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [3](石家庄市市花管理规定.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 标准规范核对](条文补录1401.lean#L299) · [第 9 条 · 义务](行为规范001.lean#L652) · [第 10 条 · 义务](行为规范001.lean#L656) · [第 11 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [12](石家庄市市花管理规定.lean#L36) · [第 13 条 · 加强工作](条文补录1701.lean#L129) · [第 14 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 15 条 · 法律法规转致](条文补录1001.lean#L377) · [第 16 条 · 何时开始施行](条文补录001.lean#L2107) |
| [石家庄市教育设施规划建设管理条例](原文/石家庄市教育设施规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 并列原则核对](条文补录1401.lean#L312) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 5 条 · 职责分工事项](条文补录801.lean#L311) · [第 6 条 · 列明范围的单向归入](条文补录19401.lean#L110) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 8 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 10 条 · 事前履责分支核对](条文补录3701.lean#L236) · [第 11 条 · 义务](行为规范001.lean#L663) · [第 12 条 · 义务](行为规范001.lean#L667) · [第 13 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [14](石家庄市教育设施规划建设管理条例.lean#L11) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 16 条 · 义务](行为规范001.lean#L671) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 18 条 · 义务](行为规范001.lean#L675) · [第 19 条 · 禁止](行为规范001.lean#L679) · [20](石家庄市教育设施规划建设管理条例.lean#L41) · [第 21 条 · 条件义务](条文补录401.lean#L431) · [第 22 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 23 条 · 义务](行为规范001.lean#L683) · [第 24 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 25 条 · 当时履责分支核对](条文补录3701.lean#L264) · [第 26 条 · 分句条件义务](条文补录601.lean#L378) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 28 条 · 规定要求核对](条文补录1401.lean#L325) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 30 条 · 并列行为核对](条文补录2301.lean#L96) · [第 31 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 33 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 34 条 · 法律法规转致](条文补录1001.lean#L403) · [第 35 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [36](石家庄市教育设施规划建设管理条例.lean#L67) · [第 37 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 38 条 · 何时开始施行](条文补录001.lean#L2120) |
| [石家庄市数字经济促进条例](原文/石家庄市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L561) · [第 3 条 · 并列原则核对](条文补录1401.lean#L338) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 6 条 · 义务](行为规范001.lean#L690) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 8 条 · 义务](行为规范001.lean#L694) · [第 9 条 · 并列三项任务](条文补录1101.lean#L260) · [第 10 条 · 统筹推进职责核对](条文补录2801.lean#L208) · [第 11 条 · 义务](行为规范001.lean#L698) · [12](石家庄市数字经济促进条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L702) · [第 14 条 · 并列三项任务](条文补录1101.lean#L273) · [第 15 条 · 并列三项任务](条文补录1101.lean#L286) · [第 16 条 · 并列两项任务](条文补录1101.lean#L299) · [第 17 条 · 并列两项任务](条文补录1101.lean#L312) · [第 18 条 · 推动职责核对](条文补录2801.lean#L221) · [第 19 条 · 并列两项任务](条文补录1101.lean#L325) · [第 20 条 · 并列四项任务](条文补录1101.lean#L338) · [第 21 条 · 结合情形核对](条文补录2701.lean#L168) · [第 22 条 · 鼓励事项](条文补录1501.lean#L250) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 24 条 · 推动职责核对](条文补录2801.lean#L234) · [第 25 条 · 并列五项任务](条文补录1101.lean#L351) · [第 26 条 · 并列两项任务](条文补录1101.lean#L364) · [第 27 条 · 义务](行为规范001.lean#L706) · [第 28 条 · 并列五项任务](条文补录1101.lean#L377) · [第 29 条 · 并列四项任务](条文补录1101.lean#L390) · [第 30 条 · 推动职责核对](条文补录2801.lean#L247) · [第 31 条 · 并列三项任务](条文补录1101.lean#L403) · [第 32 条 · 并列两项任务](条文补录1101.lean#L416) · [第 33 条 · 并列三项任务](条文补录1101.lean#L429) · [第 34 条 · 推动职责核对](条文补录2801.lean#L260) · [第 35 条 · 并列两项任务](条文补录1101.lean#L442) · [第 36 条 · 义务](行为规范001.lean#L710) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 38 条 · 加强工作](条文补录1701.lean#L155) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 41 条 · 会同职责核对](条文补录2801.lean#L273) · [第 42 条 · 并列四项任务](条文补录1101.lean#L455) · [第 43 条 · 义务](行为规范001.lean#L714) · [第 44 条 · 义务](行为规范001.lean#L718) · [第 45 条 · 义务](行为规范001.lean#L722) · [第 46 条 · 义务](行为规范001.lean#L726) · [第 47 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 48 条 · 并列四项任务](条文补录1101.lean#L468) · [第 49 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 50 条 · 两项禁止](条文补录601.lean#L391) · [第 51 条 · 加强工作力度核对](条文补录2801.lean#L286) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 53 条 · 健全或完善事项](条文补录1601.lean#L285) · [第 54 条 · 并列两项任务](条文补录1101.lean#L481) · [第 55 条 · 并列三项任务](条文补录1101.lean#L494) · [第 56 条 · 并列两项任务](条文补录1101.lean#L507) · [第 57 条 · 支持事项](条文补录1501.lean#L264) · [第 58 条 · 并列两项任务](条文补录1101.lean#L520) · [59](石家庄市数字经济促进条例.lean#L26) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 61 条 · 何时开始施行](条文补录001.lean#L2133) |
| [石家庄市正定古城保护条例](原文/石家庄市正定古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 5 条 · 义务](行为规范001.lean#L733) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 8 条 · 及时办理](条文补录1201.lean#L338) · [第 9 条 · 逐年活动日期核对](条文补录11301.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L737) · [第 11 条 · 分句条件义务](条文补录601.lean#L404) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 13 条 · 义务](行为规范001.lean#L741) · [第 14 条 · 义务](行为规范001.lean#L745) · [第 15 条 · 义务](行为规范001.lean#L749) · [第 16 条 · 义务](行为规范001.lean#L753) · [第 17 条 · 加强工作](条文补录1701.lean#L168) · [第 18 条 · 协调关系核对](条文补录2701.lean#L181) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [20](石家庄市正定古城保护条例.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L757) · [第 22 条 · 义务](行为规范001.lean#L761) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 25 条 · 义务](行为规范001.lean#L765) · [第 26 条 · 义务](行为规范001.lean#L769) · [第 27 条 · 义务](行为规范001.lean#L773) · [第 28 条 · 协调关系核对](条文补录2701.lean#L194) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 30 条 · 并列两项任务](条文补录1101.lean#L533) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L299) · [第 37 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 39 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 40 条 · 逐项可选行为核对](条文补录7901.lean#L88) · [第 41 条 · 法律法规转致](条文补录1001.lean#L429) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L442) · [43](石家庄市正定古城保护条例.lean#L29) · [第 44 条 · 罚款区间](条文补录001.lean#L2146) · [第 45 条 · 倍数罚款](条文补录101.lean#L332) · [第 46 条 · 罚款区间](数值规则.lean#L301) · [第 47 条 · 罚款上限](条文补录101.lean#L346) · [第 48 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [49](石家庄市正定古城保护条例.lean#L56) · [第 50 条 · 何时开始施行](条文补录001.lean#L2159) |
| [石家庄市殡葬管理条例](原文/石家庄市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L577) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 4 条 · 可选委托记录](条文补录14805.lean#L12) · [第 5 条 · 村居委员会职责](条文补录701.lean#L170) · [6](石家庄市殡葬管理条例.lean#L59) · [第 7 条 · 并列义务](条文补录401.lean#L444) · [8](石家庄市殡葬管理条例.lean#L73) · [第 9 条 · 期限余量](数值规则.lean#L314) · [第 10 条 · 日数余量](条文补录001.lean#L2172) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 12 条 · 条件义务](条文补录401.lean#L457) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 14 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L102) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 16 条 · 普遍禁止](条文补录701.lean#L183) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 18 条 · 单独分句中的禁止行为](条文补录16401.lean#L101) · [19](石家庄市殡葬管理条例.lean#L11) · [第 20 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 22 条 · 办理管理主体](条文补录2201.lean#L220) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 25 条 · 禁止行为](条文补录001.lean#L2187) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 27 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 28 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 29 条 · 倍数罚款](条文补录101.lean#L357) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 31 条 · 倍数罚款](条文补录101.lean#L371) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L455) · [33](石家庄市殡葬管理条例.lean#L29) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 36 条 · 何时开始施行](条文补录14202.lean#L171) |
| [石家庄市水资源管理条例](原文/石家庄市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L593) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 4 条 · 义务](行为规范001.lean#L780) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 6 条 · 义务](行为规范001.lean#L784) · [第 7 条 · 义务](行为规范001.lean#L788) · [第 8 条 · 义务](行为规范001.lean#L792) · [第 9 条 · 义务](行为规范001.lean#L796) · [第 10 条 · 会同分工核对](条文补录4401.lean#L12) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 13 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 15 条 · 义务](行为规范001.lean#L800) · [第 16 条 · 义务](行为规范001.lean#L804) · [第 17 条 · 行动优先性核对](条文补录2501.lean#L169) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L371) · [第 20 条 · 并列原则核对](条文补录1401.lean#L351) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [23](石家庄市水资源管理条例.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L808) · [第 25 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 26 条 · 义务](行为规范001.lean#L812) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 30 条 · 义务](行为规范001.lean#L816) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 32 条 · 分句条件禁止](条文补录601.lean#L417) · [第 33 条 · 期限余量](数值规则.lean#L329) · [第 34 条 · 条件义务](条文补录401.lean#L470) · [第 35 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 37 条 · 分句条件义务](条文补录601.lean#L430) · [38](石家庄市水资源管理条例.lean#L29) · [第 39 条 · 条件义务](条文补录401.lean#L483) · [第 40 条 · 两项禁止](条文补录601.lean#L443) · [第 41 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 42 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 43 条 · 县级以上职责](条文补录701.lean#L196) · [第 44 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 46 条 · 法律法规转致](条文补录1001.lean#L481) · [第 47 条 · 何时开始施行](条文补录001.lean#L2203) |
| [石家庄市河道管理条例](原文/石家庄市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L610) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 6 条 · 组织实施主体](条文补录2201.lean#L233) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 10 条 · 明确事项核对](条文补录3001.lean#L77) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L220) · [第 13 条 · 标准规范核对](条文补录1401.lean#L364) · [14](石家庄市河道管理条例.lean#L83) · [第 15 条 · 周期办理](条文补录1201.lean#L364) · [第 16 条 · 加强工作](条文补录1701.lean#L181) · [第 17 条 · 义务](行为规范001.lean#L823) · [第 18 条 · 义务](行为规范001.lean#L827) · [第 19 条 · 及时办理](条文补录1201.lean#L377) · [20](石家庄市河道管理条例.lean#L11) · [第 21 条 · 权利行使正反记录核对](条文补录9701.lean#L332) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 23 条 · 义务](行为规范001.lean#L831) · [第 24 条 · 前件和对应事项之事后办理](条文补录19501.lean#L116) · [第 25 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 26 条 · 首项核对明列禁止](条文补录17501.lean#L54) · [27](石家庄市河道管理条例.lean#L46) · [第 28 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 29 条 · 阶段义务](条文补录501.lean#L223) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 31 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 32 条 · 批准或同意等前提](条文补录501.lean#L236) · [第 33 条 · 义务](行为规范001.lean#L835) · [第 34 条 · 加强工作](条文补录1701.lean#L194) · [第 35 条 · 会同办理](条文补录1201.lean#L390) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 37 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 38 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 40 条 · 行动与明示依据核对](条文补录2501.lean#L182) · [41](石家庄市河道管理条例.lean#L97) · [第 42 条 · 义务](行为规范001.lean#L839) · [第 43 条 · 罚款区间](数值规则.lean#L342) · [第 44 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 45 条 · 罚款区间](条文补录001.lean#L2216) · [第 46 条 · 责令限期改正事项核对](条文补录8901.lean#L41) · [第 47 条 · 罚款区间](条文补录001.lean#L2233) · [第 48 条 · 倍数罚款](条文补录101.lean#L385) · [第 49 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L29) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 51 条 · 何时开始施行](条文补录14202.lean#L185) |
| [石家庄市滹沱河保护条例](原文/石家庄市滹沱河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee) | 52 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 4 条 · 办理程度核对](条文补录2501.lean#L195) · [第 5 条 · 义务](行为规范001.lean#L846) · [第 6 条 · 直接负责事项](条文补录801.lean#L326) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [10](石家庄市滹沱河保护条例.lean#L11) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 12 条 · 标准规范核对](条文补录1401.lean#L377) · [第 13 条 · 义务](行为规范001.lean#L850) · [第 14 条 · 禁止](行为规范001.lean#L854) · [第 15 条 · 办理程度核对](条文补录2501.lean#L208) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 18 条 · 并列两项任务](条文补录1101.lean#L546) · [第 19 条 · 禁止行为](条文补录001.lean#L2246) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 21 条 · 义务](行为规范001.lean#L858) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [24](石家庄市滹沱河保护条例.lean#L57) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 28 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 29 条 · 条件义务](条文补录401.lean#L496) · [第 30 条 · 义务](行为规范001.lean#L862) · [第 31 条 · 分项义务](条文补录301.lean#L626) · [第 32 条 · 并列三项任务](条文补录1101.lean#L559) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [35](石家庄市滹沱河保护条例.lean#L71) · [第 36 条 · 及时办理](条文补录1201.lean#L416) · [37](石家庄市滹沱河保护条例.lean#L29) · [第 38 条 · 加强工作](条文补录1701.lean#L207) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 40 条 · 加强工作](条文补录1701.lean#L220) · [第 41 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L350) · [第 43 条 · 任一情形](条文补录001.lean#L2264) · [第 44 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 46 条 · 罚款区间](条文补录001.lean#L2283) · [第 47 条 · 任一情形](条文补录001.lean#L2298) · [第 48 条 · 罚款区间](数值规则.lean#L355) · [第 49 条 · 处理依据转引核对](条文补录14801.lean#L11) · [第 50 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 51 条 · 参照执行与事项核对](条文补录8501.lean#L151) · [第 52 条 · 何时开始施行](条文补录001.lean#L2316) |
| [石家庄市爱国卫生条例](原文/石家庄市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf) | 41 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录15002.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [4](石家庄市爱国卫生条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 6 条 · 两项政策用词核对](条文补录6401.lean#L48) · [7](石家庄市爱国卫生条例.lean#L25) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 9 条 · 按项核对明列职责](条文补录9301.lean#L148) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 11 条 · 直接负责事项](条文补录801.lean#L341) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 14 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L55) · [第 15 条 · 义务](行为规范001.lean#L869) · [第 16 条 · 义务](行为规范001.lean#L873) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 18 条 · 义务](行为规范001.lean#L877) · [第 19 条 · 办理要求中的列举方式核对](条文补录9001.lean#L26) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 26 条 · 义务](行为规范001.lean#L881) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 29 条 · 加强工作](条文补录1701.lean#L233) · [第 30 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 32 条 · 标准规范核对](条文补录1401.lean#L390) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 34 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 36 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 37 条 · 罚款区间](数值规则.lean#L368) · [第 38 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 39 条 · 另有规定援引核对](条文补录8001.lean#L41) · [40](石家庄市爱国卫生条例.lean#L52) · [第 41 条 · 何时开始施行](条文补录001.lean#L2329) |
| [石家庄市生活垃圾分类管理条例](原文/石家庄市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 决定审批主体](条文补录2201.lean#L246) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 转引依据与办理记录](条文补录15001.lean#L10) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 6 条 · 义务](行为规范001.lean#L888) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 8 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L325) · [第 10 条 · 义务](行为规范001.lean#L892) · [第 11 条 · 可选办理方式](条文补录3101.lean#L138) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 13 条 · 结合特定情况办理](条文补录1801.lean#L233) · [第 14 条 · 义务](行为规范001.lean#L896) · [第 15 条 · 条件义务](条文补录401.lean#L509) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 17 条 · 义务](行为规范001.lean#L900) · [第 18 条 · 并列原则分项复核](条文补录5901.lean#L191) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 20 条 · 义务](行为规范001.lean#L904) · [第 21 条 · 规定要求核对](条文补录1401.lean#L403) · [第 22 条 · 两项禁止](条文补录601.lean#L469) · [第 23 条 · 县级以上职责](条文补录701.lean#L209) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L908) · [第 26 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 27 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 28 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L80) · [29](石家庄市生活垃圾分类管理条例.lean#L11) · [30](石家庄市生活垃圾分类管理条例.lean#L31) · [第 31 条 · 条件义务](条文补录401.lean#L522) · [第 32 条 · 分项义务](条文补录301.lean#L645) · [第 33 条 · 将字限定与同案行为核对](条文补录8101.lean#L71) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 36 条 · 县级以上职责](条文补录701.lean#L235) · [第 37 条 · 县级以上职责](条文补录701.lean#L248) · [第 38 条 · 义务](行为规范001.lean#L912) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 40 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 41 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 43 条 · 义务](行为规范001.lean#L916) · [第 44 条 · 义务](行为规范001.lean#L920) · [第 45 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L97) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 47 条 · 义务](行为规范001.lean#L924) · [第 48 条 · 主体权利行使](条文补录901.lean#L272) · [第 49 条 · 义务](行为规范001.lean#L928) · [第 50 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 51 条 · 罚款区间](数值规则.lean#L381) · [第 52 条 · 罚款区间](条文补录001.lean#L2342) · [第 53 条 · 罚款区间](条文补录001.lean#L2356) · [第 54 条 · 责令事项及前提核对](条文补录13701.lean#L83) · [第 55 条 · 责令事项核对](条文补录2601.lean#L40) · [第 56 条 · 法律行政法规转致](条文补录1001.lean#L520) · [第 57 条 · 列明范围的单向归入](条文补录19401.lean#L132) · [第 58 条 · 参照依据与可比性记录](条文补录13501.lean#L74) · [59](石家庄市生活垃圾分类管理条例.lean#L58) · [第 60 条 · 何时开始施行](条文补录001.lean#L2371) |
| [石家庄市知识产权保护与促进条例](原文/石家庄市知识产权保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L667) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 4 条 · 加强工作](条文补录1701.lean#L246) · [第 5 条 · 职责分工事项](条文补录801.lean#L356) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L306) · [第 7 条 · 并列两项任务](条文补录1101.lean#L572) · [第 8 条 · 明示途径核对](条文补录2701.lean#L207) · [第 9 条 · 并列五项任务](条文补录1101.lean#L585) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 11 条 · 并列三项任务](条文补录1101.lean#L598) · [第 12 条 · 并列三项任务](条文补录1101.lean#L611) · [第 13 条 · 明示途径核对](条文补录2701.lean#L220) · [第 14 条 · 并列四项任务](条文补录1101.lean#L624) · [第 15 条 · 并列三项任务](条文补录1101.lean#L637) · [第 16 条 · 明示主体的整句履行义务](条文补录15003.lean#L11) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 18 条 · 并列三项任务](条文补录1101.lean#L650) · [第 19 条 · 并列两项任务](条文补录1101.lean#L663) · [第 20 条 · 制度建立和完善分项核对](条文补录7201.lean#L161) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L376) · [第 22 条 · 义务](行为规范001.lean#L935) · [第 23 条 · 义务](行为规范001.lean#L939) · [第 24 条 · 支持事项](条文补录1501.lean#L320) · [第 25 条 · 并列三项任务](条文补录1101.lean#L676) · [第 26 条 · 义务](行为规范001.lean#L943) · [第 27 条 · 制度建立和完善分项核对](条文补录7201.lean#L176) · [第 28 条 · 义务](行为规范001.lean#L947) · [第 29 条 · 并列两项任务](条文补录1101.lean#L689) · [第 30 条 · 鼓励事项](条文补录1501.lean#L334) · [31](石家庄市知识产权保护与促进条例.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L951) · [第 33 条 · 义务](行为规范001.lean#L955) · [34](石家庄市知识产权保护与促进条例.lean#L32) · [第 35 条 · 义务](行为规范001.lean#L959) · [第 36 条 · 义务](行为规范001.lean#L963) · [第 37 条 · 义务](行为规范001.lean#L967) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 39 条 · 并列两项任务](条文补录1101.lean#L702) · [第 40 条 · 义务](行为规范001.lean#L971) · [第 41 条 · 何时开始施行](条文补录001.lean#L2384) |
| [石家庄市窨井盖安全管理规定](原文/石家庄市窨井盖安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 直接负责事项](条文补录801.lean#L371) · [4](石家庄市窨井盖安全管理规定.lean#L11) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L338) · [第 6 条 · 当时履责分支核对](条文补录3701.lean#L292) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 8 条 · 条件下的义务与禁止](条文补录601.lean#L482) · [第 9 条 · 阶段义务](条文补录501.lean#L249) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 11 条 · 日数余量](条文补录001.lean#L2397) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 13 条 · 并列行为核对](条文补录2301.lean#L110) · [第 14 条 · 禁止行为](条文补录001.lean#L2413) · [15](石家庄市窨井盖安全管理规定.lean#L31) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 17 条 · 法律法规转致](条文补录1001.lean#L546) · [第 18 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [19](施行日期.lean#L1) |
| [石家庄市绿色建筑发展条例](原文/石家庄市绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L683) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 4 条 · 主体许可行为](条文补录901.lean#L285) · [第 5 条 · 加强工作](条文补录1701.lean#L259) · [第 6 条 · 直接负责事项](条文补录801.lean#L386) · [第 7 条 · 规划方案核对](条文补录1401.lean#L416) · [第 8 条 · 鼓励事项](条文补录1501.lean#L348) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L260) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 11 条 · 义务](行为规范001.lean#L978) · [第 12 条 · 阶段义务](条文补录501.lean#L262) · [第 13 条 · 条件义务](条文补录401.lean#L535) · [第 14 条 · 义务](行为规范001.lean#L982) · [第 15 条 · 义务](行为规范001.lean#L986) · [第 16 条 · 义务](行为规范001.lean#L990) · [第 17 条 · 当时履责分支核对](条文补录3701.lean#L320) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 19 条 · 义务](行为规范001.lean#L994) · [20](石家庄市绿色建筑发展条例.lean#L11) · [第 21 条 · 依规办理核对](条文补录3801.lean#L26) · [第 22 条 · 适用语境与禁止行为](条文补录13801.lean#L147) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 24 条 · 层级履行核对](条文补录4701.lean#L193) · [第 25 条 · 并列行为核对](条文补录2301.lean#L124) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 28 条 · 义务](行为规范001.lean#L998) · [29](石家庄市绿色建筑发展条例.lean#L28) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 32 条 · 罚款区间](数值规则.lean#L394) · [第 33 条 · 法律法规转致](条文补录1001.lean#L559) · [第 34 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L179) · [第 36 条 · 何时开始施行](条文补录001.lean#L2432) |
| [石家庄市肉品管理条例](原文/石家庄市肉品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L154) · [4](石家庄市肉品管理条例.lean#L82) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L116) · [第 7 条 · 职责分工事项](条文补录801.lean#L401) · [8](石家庄市肉品管理条例.lean#L106) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [10](石家庄市肉品管理条例.lean#L128) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L75) · [13](石家庄市肉品管理条例.lean#L11) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L351) · [第 15 条 · 首项核对办理规定](条文补录17501.lean#L96) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 17 条 · 数量下限](条文补录101.lean#L399) · [第 18 条 · 普遍禁止](条文补录701.lean#L261) · [第 19 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 20 条 · 加强工作](条文补录1701.lean#L272) · [第 21 条 · 义务](行为规范001.lean#L20) · [第 22 条 · 符合要求核对](条文补录3801.lean#L40) · [第 23 条 · 首项核对明列禁止](条文补录17501.lean#L138) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 26 条 · 分句条件禁止](条文补录601.lean#L495) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 28 条 · 禁止事项正反记录核对](条文补录9701.lean#L432) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L428) · [30](石家庄市肉品管理条例.lean#L38) · [第 31 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 32 条 · 义务](行为规范001.lean#L24) · [第 33 条 · 登记备案要求](条文补录2401.lean#L76) · [第 34 条 · 法律法规转致](条文补录1001.lean#L572) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 36 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 37 条 · 何时开始施行](条文补录14202.lean#L199) |
| [石家庄市西柏坡红色旅游区保护与管理条例](原文/石家庄市西柏坡红色旅游区保护与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L63) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 7 条 · 义务](行为规范001.lean#L1005) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 9 条 · 并列行为核对](条文补录2301.lean#L138) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L364) · [第 11 条 · 义务](行为规范001.lean#L1009) · [第 12 条 · 义务](行为规范001.lean#L1013) · [第 13 条 · 义务](行为规范001.lean#L1017) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 16 条 · 义务](行为规范001.lean#L1021) · [第 17 条 · 义务](行为规范001.lean#L1025) · [18](石家庄市西柏坡红色旅游区保护与管理条例.lean#L54) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [20](石家庄市西柏坡红色旅游区保护与管理条例.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L1029) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L273) · [23](石家庄市西柏坡红色旅游区保护与管理条例.lean#L27) · [第 24 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 25 条 · 禁止行为](条文补录001.lean#L2445) · [第 26 条 · 禁止行为](条文补录001.lean#L2462) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 28 条 · 明示途径核对](条文补录2701.lean#L233) · [第 29 条 · 鼓励事项](条文补录1501.lean#L362) · [第 30 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 31 条 · 罚款区间](数值规则.lean#L407) · [第 32 条 · 同版引条前件](条文补录10201.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L2481) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 36 条 · 明示前提的承办核对](条文补录10601.lean#L80) · [第 37 条 · 参照执行与事项核对](条文补录8501.lean#L193) · [第 38 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 39 条 · 何时开始施行](条文补录001.lean#L2498) |
| [石家庄市轨道交通管理条例](原文/石家庄市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L699) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 5 条 · 义务](行为规范001.lean#L1036) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 8 条 · 鼓励事项](条文补录1501.lean#L376) · [第 9 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L246) · [第 11 条 · 会同分工核对](条文补录4401.lean#L28) · [第 12 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 13 条 · 擅自行为禁止核对](条文补录6901.lean#L40) · [第 14 条 · 正向行为及其限定核对](条文补录14204.lean#L44) · [15](石家庄市轨道交通管理条例.lean#L11) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L191) · [第 17 条 · 可选办理方式](条文补录3101.lean#L152) · [第 18 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 19 条 · 规定要求核对](条文补录1401.lean#L429) · [第 20 条 · 义务](行为规范001.lean#L1040) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L429) · [22](石家庄市轨道交通管理条例.lean#L26) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 24 条 · 阶段义务](条文补录501.lean#L275) · [第 25 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 28 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 29 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 30 条 · 条件义务](条文补录401.lean#L548) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 32 条 · 义务](行为规范001.lean#L1044) · [第 33 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 34 条 · 义务](行为规范001.lean#L1048) · [第 35 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 36 条 · 前件合读与禁止行为](条文补录15301.lean#L587) · [第 37 条 · 义务](行为规范001.lean#L1052) · [第 38 条 · 期限余量](数值规则.lean#L423) · [第 39 条 · 分句条件义务](条文补录601.lean#L534) · [第 40 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [第 41 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L181) · [第 42 条 · 分项禁止](条文补录301.lean#L715) · [第 43 条 · 加强工作](条文补录1701.lean#L285) · [第 44 条 · 义务](行为规范001.lean#L1056) · [第 45 条 · 义务](行为规范001.lean#L1060) · [第 46 条 · 职责分工事项](条文补录801.lean#L416) · [第 47 条 · 可选决策程序](条文补录3101.lean#L166) · [第 48 条 · 条件义务](条文补录401.lean#L561) · [第 49 条 · 义务](行为规范001.lean#L1064) · [第 50 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 51 条 · 罚款区间](条文补录001.lean#L2511) · [第 52 条 · 罚款区间](条文补录001.lean#L2524) · [第 53 条 · 罚款上限](条文补录101.lean#L410) · [第 54 条 · 罚款区间](条文补录001.lean#L2540) · [第 55 条 · 同版引款前件](条文补录10201.lean#L30) · [第 56 条 · 罚款上限](条文补录101.lean#L423) · [第 57 条 · 法律法规转致](条文补录1001.lean#L585) · [第 58 条 · 参照执行与事项核对](条文补录8501.lean#L207) · [第 59 条 · 何时开始施行](条文补录001.lean#L2553) |
| [石家庄高新技术产业开发区管理条例](原文/石家庄高新技术产业开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 4 条 · 推动职责核对](条文补录2801.lean#L377) · [5](石家庄高新技术产业开发区管理条例.lean#L62) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [7](石家庄高新技术产业开发区管理条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L1071) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 11 条 · 条件义务](条文补录401.lean#L574) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L206) · [13](石家庄高新技术产业开发区管理条例.lean#L38) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 19 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 20 条 · 何时开始施行](条文补录001.lean#L2566) |
