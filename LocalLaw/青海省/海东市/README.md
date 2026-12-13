# 海东市地方性法规

[返回青海省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 650 / 650 个可计条号，其中 636 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [海东市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583)

索引公布日 2024-04-07，施行日 2024-04-07。

> 第二条　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规及其相关立法活动，适用本条例。

[第 2 条 · 制定地方性法规的适用范围 · 查看 Lean 形式化](海东市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定地方性法规的适用范围。市人民代表大会或其常务委员会制定地方性法规时适用本条例。 -/
def appliesToEnactment (enactsLocalRegulation isCityCongressOrStandingCommittee : Bool) : Bool :=
  enactsLocalRegulation && isCityCongressOrStandingCommittee

theorem enactmentRequiresCoveredBody (enactsLocalRegulation : Bool) : appliesToEnactment enactsLocalRegulation false = false := by
  cases enactsLocalRegulation <;> rfl

example : appliesToEnactment true true = true := rfl
example : appliesToEnactment true false = false := rfl
```

</details>

> 第十九条　法制委员会根据各代表团和有关专门委员会审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。

[第 19 条 · 修改稿印发会议的程序 · 查看 Lean 形式化](海东市人民代表大会及其常务委员会立法条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修改稿印发会议的程序。法制委员会提出修改稿，主席团会议审议通过后印发会议。 -/
def canDistributeRevisedDraft (revisedDraftSubmitted presidiumApproved : Bool) : Bool :=
  revisedDraftSubmitted && presidiumApproved

theorem distributionRequiresPresidiumApproval (revisedDraftSubmitted : Bool) : canDistributeRevisedDraft revisedDraftSubmitted false = false := by
  cases revisedDraftSubmitted <;> rfl

example : canDistributeRevisedDraft true true = true := rfl
example : canDistributeRevisedDraft true false = false := rfl
```

</details>

> 第五十四条　市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得与该地方性法规的基本原则相抵触。

[第 54 条 · 闭会期间部分修改权限 · 查看 Lean 形式化](海东市人民代表大会及其常务委员会立法条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间部分修改权限。闭会期间常务委员会可部分修改市人大制定的地方性法规，且不得抵触其基本原则。 -/
def partialAmendmentPermitted (congressInRecess consistentWithBasicPrinciples : Bool) : Bool :=
  congressInRecess && consistentWithBasicPrinciples

theorem amendmentRequiresConsistency (congressInRecess : Bool) : partialAmendmentPermitted congressInRecess false = false := by
  cases congressInRecess <;> rfl

example : partialAmendmentPermitted true true = true := rfl
example : partialAmendmentPermitted true false = false := rfl
```

</details>

> 第五十七条　市人民代表大会及其常务委员会加强市人大专门委员会和常务委员会工作机构立法人才专业化能力建设；注重发挥立法智库专家的专业优势，为地方立法提供智力支持；依托地方立法研究评估与咨询服务基地、科研单位等资源，适时开展地方立法评估工作。

[第 57 条 · 地方立法评估的启动安排 · 查看 Lean 形式化](海东市人民代表大会及其常务委员会立法条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方立法评估的启动安排。市人大及其常委会依托研究评估与咨询服务基地等资源，适时开展地方立法评估。 -/
def readyForLegislativeEvaluation (supportResourcesAvailable timingAppropriate : Bool) : Bool :=
  supportResourcesAvailable && timingAppropriate

theorem evaluationRequiresAppropriateTiming (supportResourcesAvailable : Bool) : readyForLegislativeEvaluation supportResourcesAvailable false = false := by
  cases supportResourcesAvailable <;> rfl

example : readyForLegislativeEvaluation true true = true := rfl
example : readyForLegislativeEvaluation true false = false := rfl
```

</details>

### [海东市全民义务植树条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db)

索引公布日 2019-12-11，施行日 2020-01-01。

> 第三条　本条例所称全民义务植树，是指机关、团体、企事业单位、驻地单位及部队、其他组织（以下简称单位）和适龄公民按照有关规划、标准、技术等要求，无报酬地从事一定劳动量的栽植、整地、抚育、管护及其他履行植树义务的活动。

[第 3 条 · 适龄公民的栽植活动 · 查看 Lean 形式化](海东市全民义务植树条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适龄公民的栽植活动。适龄公民按规划、标准、技术要求无报酬从事规定劳动量的栽植，属于全民义务植树活动。 -/
def qualifiesAsCitizenPlanting (meetsAgeAndPlantingRequirements unpaid : Bool) : Bool :=
  meetsAgeAndPlantingRequirements && unpaid

theorem citizenPlantingRequiresUnpaidWork (meetsAgeAndPlantingRequirements : Bool) : qualifiesAsCitizenPlanting meetsAgeAndPlantingRequirements false = false := by
  cases meetsAgeAndPlantingRequirements <;> rfl

example : qualifiesAsCitizenPlanting true true = true := rfl
example : qualifiesAsCitizenPlanting true false = false := rfl
```

</details>

> 第八条　市、县（区）林草行政主管部门应当按照科学、经济、适宜、绿化效益好的原则，进行义务植树苗木的检疫，确定苗木的来源和种类。

[第 8 条 · 苗木来源与种类的行政确定 · 查看 Lean 形式化](海东市全民义务植树条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 苗木来源与种类的行政确定。林草行政主管部门应确定义务植树苗木的来源和种类。 -/
def seedlingDeterminationsComplete (sourceDetermined typeDetermined : Bool) : Bool :=
  sourceDetermined && typeDetermined

theorem determinationRequiresSeedlingType (sourceDetermined : Bool) : seedlingDeterminationsComplete sourceDetermined false = false := by
  cases sourceDetermined <;> rfl

example : seedlingDeterminationsComplete true true = true := rfl
example : seedlingDeterminationsComplete true false = false := rfl
```

</details>

> 第十三条　市、县（区）人民政府鼓励有条件的单位和个人在权属明确、城市规划区范围以外的宜林地块或地段，建立面积不少于三十亩的义务植树基地。

[第 13 条 · 符合其他条件的义务植树基地面积 · 查看 Lean 形式化](海东市全民义务植树条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合其他条件的义务植树基地面积。鼓励建立的基地面积不少于三十亩。 -/
def meetsBaseAreaMinimum (areaMu : Nat) : Bool :=
  decide (30 ≤ areaMu)

theorem thirtyMuMeetsMinimum : meetsBaseAreaMinimum 30 = true := by decide

example : meetsBaseAreaMinimum 31 = true := by decide
example : meetsBaseAreaMinimum 29 = false := by decide
```

</details>

> 第十五条　履行植树义务可以采取下列方式：
> （一）直接参加乔、灌木种植或者培育、整地、挖穴等与植树相关的活动；
> （二）对乔、灌植被进行除草、除杂、浇水、松土施肥、整枝修剪等抚育管护活动；
> （三）参加保护生物多样性、野生动物栖息地活动，修复退化、受损土地自然生态功能的劳动；
> （四）以投工投劳或者捐资代劳的形式，在指定地点种植乔、灌木，或者对指定乔、灌木进行冠名或者非冠名养护；
> （五）修建营林道路、防火带、灌溉渠道等；
> （六）参加义务植树公益宣传活动，或者提供相关的科普宣教志愿服务；
> （七）自愿捐赠资金、物资用于全民义务植树活动；
> （八）其他与义务植树相关的尽责方式。

[第 15 条 · 资金自愿捐赠方式 · 查看 Lean 形式化](海东市全民义务植树条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资金自愿捐赠方式。自愿捐赠资金用于全民义务植树活动，属于履责方式。 -/
def countsAsVoluntaryDonation (voluntaryDonation usedForObligatoryTreePlanting : Bool) : Bool :=
  voluntaryDonation && usedForObligatoryTreePlanting

theorem donationRequiresTreePlantingPurpose (voluntaryDonation : Bool) : countsAsVoluntaryDonation voluntaryDonation false = false := by
  cases voluntaryDonation <;> rfl

example : countsAsVoluntaryDonation true true = true := rfl
example : countsAsVoluntaryDonation true false = false := rfl
```

</details>

> 第二十一条　义务植树营造的林木，其所有者或者管护者不履行管护义务造成损失的，由市、县（区）林草行政主管部门责令限期整改;逾期未整改的，由林草行政主管部门责令赔偿所造成的损失，可以并处所造成损失二倍以下的罚款。

[第 21 条 · 逾期未整改时可并处罚款的金额上限 · 查看 Lean 形式化](海东市全民义务植树条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未整改时可并处罚款的金额上限。在已符合并罚前提时，罚款金额不得超过所造成损失的二倍。 -/
def withinFineLimit (loss fine : Nat) : Bool :=
  decide (fine ≤ 2 * loss)

theorem doubleLossIsWithinFineLimit (loss : Nat) :
    withinFineLimit loss (2 * loss) = true := by
  simp [withinFineLimit]

example : withinFineLimit 100 199 = true := by decide
example : withinFineLimit 100 201 = false := by decide
```

</details>

### [海东市城市地下综合管廊管理条例](https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738)

索引公布日 2022-10-27，施行日 2022-11-01。

> 第三条　本条例所称城市地下综合管廊（以下简称管廊），是指建于城市地下空间用于容纳两类及以上城市工程管线的构筑物及其附属设施，属于城市公共基础设施。
> 本条例所称城市工程管线（以下简称管线），是指城市公共空间范围内为满足生活、生产需要的给水、排水、燃气、热力、电力、通信、有线广播电视等市政公用设施管线。
> 本条例所称附属设施，包括用于维护管廊正常运行的消防、排水、通风、照明、供电、通信、监控与报警系统等设施。

[第 3 条 · 城市地下构筑物容纳的工程管线类别 · 查看 Lean 形式化](海东市城市地下综合管廊管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市地下构筑物容纳的工程管线类别。符合其余定义条件时，管廊容纳的城市工程管线应有两类及以上。 -/
def meetsPipelineClassMinimum (classes : Nat) : Bool :=
  decide (2 ≤ classes)

theorem twoClassesMeetMinimum : meetsPipelineClassMinimum 2 = true := by decide

example : meetsPipelineClassMinimum 3 = true := by decide
example : meetsPipelineClassMinimum 1 = false := by decide
```

</details>

> 第十条　管廊专项规划应当与地下空间开发利用、道路交通、城市排水防涝、文物保护、人民防空等专项规划相衔接，合理确定管廊建设布局、管线种类、断面形式、平面位置、竖向控制以及建设规模和时序，综合考虑城市发展和安全。

[第 10 条 · 专项规划与道路交通、文物保护规划的衔接 · 查看 Lean 形式化](海东市城市地下综合管廊管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划与道路交通、文物保护规划的衔接。管廊专项规划应与道路交通和文物保护等相关专项规划衔接。 -/
def coordinatesWithRoadAndHeritagePlans (roadPlanAligned heritagePlanAligned : Bool) : Bool :=
  roadPlanAligned && heritagePlanAligned

theorem coordinationRequiresHeritagePlanAlignment (roadPlanAligned : Bool) : coordinatesWithRoadAndHeritagePlans roadPlanAligned false = false := by
  cases roadPlanAligned <;> rfl

example : coordinatesWithRoadAndHeritagePlans true true = true := rfl
example : coordinatesWithRoadAndHeritagePlans true false = false := rfl
```

</details>

> 第十三条　管廊建设单位应当按照建设程序办理管廊建设工程手续，涉及人民防空、河道及堤防设施或者消防安全、文物保护、林木保护、军事用地等情况的，应当依法办理相关手续。
> 管廊建设应当符合国家相关标准、规范要求和管廊工程设计方案，并采取污染防治和生态保护措施。

[第 13 条 · 工程一般手续与文物保护手续 · 查看 Lean 形式化](海东市城市地下综合管廊管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程一般手续与文物保护手续。建设单位应按建设程序办理工程手续，涉及文物保护时依法办理相关手续。 -/
def compliesWithHeritageProjectProcedures (constructionProceduresCompleted heritageProceduresCompleted : Bool) : Bool :=
  constructionProceduresCompleted && heritageProceduresCompleted

theorem heritageProjectRequiresHeritageProcedures (constructionProceduresCompleted : Bool) : compliesWithHeritageProjectProcedures constructionProceduresCompleted false = false := by
  cases constructionProceduresCompleted <;> rfl

example : compliesWithHeritageProjectProcedures true true = true := rfl
example : compliesWithHeritageProjectProcedures true false = false := rfl
```

</details>

> 第二十条　管廊运营单位负责管廊及附属设施的维护管理，履行以下职责：
> （一）保持管廊整洁、照明和通风良好，养护和维修管廊共用设施设备与附属设施，建立养护和维修档案，保障设施设备正常运转；
> （二）建立健全值班制度，与管线单位共享安全监控管理数据，对管廊运行情况进行实时监控，配合管线单位进行巡查、养护和维修，排查、排除可能影响管线安全和威胁公众生命财产安全的隐患；
> （三）建立健全安全生产的规章制度和操作规程，配备相应的专业技术人员，并进行安全生产教育和培训；
> （四）制定应急预案，配备相应的应急救援人员和设备物资，定期组织应急演练，及时、妥善处置影响管廊安全的危险情形；
> （五）建立管线安全监测预警机制，重点监控可能产生危险情形的管线，及时处置安全隐患，制止影响管廊安全的施工行为；
> （六）加强管廊安全保护宣传，在管廊及其周边区域的有关设施、设备上设置明显的安全警示标识；
> （七）保障管廊安全运行应当履行的其他职责。

[第 20 条 · 养护与维修档案职责 · 查看 Lean 形式化](海东市城市地下综合管廊管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养护与维修档案职责。运营单位应建立养护和维修档案。 -/
def maintenanceRecordsComplete (upkeepRecordsEstablished repairRecordsEstablished : Bool) : Bool :=
  upkeepRecordsEstablished && repairRecordsEstablished

theorem recordkeepingRequiresRepairRecords (upkeepRecordsEstablished : Bool) : maintenanceRecordsComplete upkeepRecordsEstablished false = false := by
  cases upkeepRecordsEstablished <;> rfl

example : maintenanceRecordsComplete true true = true := rfl
example : maintenanceRecordsComplete true false = false := rfl
```

</details>

> 第二十九条　在管廊安全保护区内从事下列活动，施工单位应当事先向市住房和城乡建设行政主管部门报告，并提供管廊运营单位认可的施工安全保护方案。
> （一）新建、改建、扩建或者拆除建筑物和构筑物；
> （二）敷设管线、地面堆载、基坑开挖、爆破、桩基础施工、灌浆、钻探；
> （三）挖掘城市道路、河道水渠；
> （四）可能危害管廊安全的其他行为。
> 管廊紧急抢修需要挖掘城市道路的，管廊运营单位应当及时报告相关主管部门，并按照规定补办道路挖掘手续。
> 管廊运营单位在挖掘城市道路施工或者其他破土施工完成后，应按规定进行修复并通过相关主管部门的验收。

[第 29 条 · 运营单位挖掘城市道路施工后的修复和验收 · 查看 Lean 形式化](海东市城市地下综合管廊管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运营单位挖掘城市道路施工后的修复和验收。施工完成后应按规定修复并通过相关主管部门验收。 -/
def postExcavationDutiesFulfilled (restoredAsRequired passedAcceptanceInspection : Bool) : Bool :=
  restoredAsRequired && passedAcceptanceInspection

theorem postExcavationRequiresAcceptance (restoredAsRequired : Bool) : postExcavationDutiesFulfilled restoredAsRequired false = false := by
  cases restoredAsRequired <;> rfl

example : postExcavationDutiesFulfilled true true = true := rfl
example : postExcavationDutiesFulfilled true false = false := rfl
```

</details>

### [海东市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa)

索引公布日 2025-12-10，施行日 2026-01-01。

> 第五十一条　城市管理执法人员调查取证时，应当全面、客观、公正，符合法定程序，不得以利诱、欺诈、胁迫、暴力等非法手段收集证据，不得伪造、隐匿证据。
> 通过非法手段获取的证据不能作为认定违法事实的依据。

[第 51 条 · 第五十一条调查取证要求和非法证据排除 · 查看 Lean 形式化](海东市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五十一条调查取证要求和非法证据排除。取证应全面、客观、公正且符合法定程序，禁止非法手段以及伪造、隐匿证据。通过非法手段取得的证据不能作为认定违法事实的依据。 -/
def investigationComplies
    (comprehensive objective impartial followsLegalProcedure
      usesUnlawfulMeans fabricatesEvidence concealsEvidence : Bool) : Bool :=
  comprehensive && objective && impartial && followsLegalProcedure &&
    !usesUnlawfulMeans && !fabricatesEvidence && !concealsEvidence

def barredAsBasisUnderArticle51 (obtainedByUnlawfulMeans : Bool) : Bool :=
  obtainedByUnlawfulMeans

theorem unlawfulMeansDefeatInvestigationCompliance :
    investigationComplies true true true true true false false = false := rfl

theorem unlawfullyObtainedEvidenceExcluded :
    barredAsBasisUnderArticle51 true = true := rfl

example : investigationComplies true true true true false false false = true := rfl
example : investigationComplies true true true true false true false = false := rfl
example : investigationComplies true true true true false false true = false := rfl
example : barredAsBasisUnderArticle51 false = false := rfl
```

</details>

### [海东市基层社会治理促进条例](https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36)

索引公布日 2023-01-16，施行日 2023-02-01。

> 第三条　基层社会治理坚持党委领导、政府负责、社会协同、公众参与的原则，推动政治引领、法治保障、德治教化、自治强基、智治支撑相融合，促进政府治理、社会参与与居民自治的良性互动。

[第 3 条 · 基层社会治理原则中的政府责任与公众参与 · 查看 Lean 形式化](海东市基层社会治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层社会治理原则中的政府责任与公众参与。基层社会治理坚持政府负责、公众参与等原则。 -/
def reflectsGovernmentAndPublicPrinciples (governmentResponsible publicParticipates : Bool) : Bool :=
  governmentResponsible && publicParticipates

theorem selectedPrinciplesRequirePublicParticipation (governmentResponsible : Bool) : reflectsGovernmentAndPublicPrinciples governmentResponsible false = false := by
  cases governmentResponsible <;> rfl

example : reflectsGovernmentAndPublicPrinciples true true = true := rfl
example : reflectsGovernmentAndPublicPrinciples true false = false := rfl
```

</details>

> 第十一条　加强市域基层社会治理组织相互之间及其与辖区外的合作交流，促进基层社会治理平台互通、生态环境保护共治、社会公共服务互惠共享、跨区域重大公共突发事件联控等基层社会治理区域协同。

[第 11 条 · 基层治理区域协同的两类事项 · 查看 Lean 形式化](海东市基层社会治理促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层治理区域协同的两类事项。合作交流促进基层社会治理平台互通、社会公共服务互惠共享等区域协同。 -/
def achievesPlatformAndServiceCooperation (platformsInterconnected publicServicesMutuallyShared : Bool) : Bool :=
  platformsInterconnected && publicServicesMutuallyShared

theorem selectedCooperationRequiresSharedServices (platformsInterconnected : Bool) : achievesPlatformAndServiceCooperation platformsInterconnected false = false := by
  cases platformsInterconnected <;> rfl

example : achievesPlatformAndServiceCooperation true true = true := rfl
example : achievesPlatformAndServiceCooperation true false = false := rfl
```

</details>

> 第十七条　县（区）、乡镇人民政府、街道办事处建立健全基层社会治安防控体系，加强辖区内社会风险排查、分析和研判，落实基层社会治安防控措施，为基层社会平安建设提供保障。
> 县（区）人民政府推动建立由乡镇、街道办事处政法委员、社区专职巡防人员、机关企事业单位内部安保人员、村警、志愿者队伍等组成的联防联控、群防群治体系；支持社区群防群治队伍建设，并结合实际开展业务指导与培训。
> 县（区）人民法院、人民检察院、公安机关、司法行政等有关部门，以及村（居）法律顾问，应当在司法、执法、普法活动过程中，宣传基层社会治理和平安建设的相关法律知识。

[第 17 条 · 村居法律顾问在普法中的宣传 · 查看 Lean 形式化](海东市基层社会治理促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居法律顾问在普法中的宣传。村居法律顾问应当在普法活动中宣传基层社会治理和平安建设的相关法律知识。 -/
def fulfillsVillageAdviserEducationDuty (duringLegalEducation coversGovernanceAndPeacebuildingLaw : Bool) : Bool :=
  duringLegalEducation && coversGovernanceAndPeacebuildingLaw

theorem educationDutyRequiresRelevantLegalContent (duringLegalEducation : Bool) : fulfillsVillageAdviserEducationDuty duringLegalEducation false = false := by
  cases duringLegalEducation <;> rfl

example : fulfillsVillageAdviserEducationDuty true true = true := rfl
example : fulfillsVillageAdviserEducationDuty true false = false := rfl
```

</details>

> 第五十条　违反本条例规定，不依法履行基层社会治理责任的单位以及相关责任人，由有权部门依法给予处分。
> 违反本条例规定，县（区）、乡镇人民政府、街道办事处擅自将职责事项清单范围内的事项转交给村（居）民委员会、社区承担,或者直接给村（居）民委员会、社区安排工作任务,或者将依法由村（居）民委员会、社区协助的工作事项转交村（居）民委员会、社区，但未提供必要工作条件的，由相关部门予以纠正、通报批评；情节较重的，由有权机关对直接负责的主管人员和其他直接责任人员，依法予以处理。

[第 50 条 · 将协助事项转交后由相关部门纠正的情形 · 查看 Lean 形式化](海东市基层社会治理促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 将协助事项转交后由相关部门纠正的情形。县区、乡镇人民政府或街道办事处将依法由村居委会或社区协助的事项转交其承担且未提供必要工作条件的，由相关部门予以纠正、通报批评。 -/
def requiresCorrectionForTransferredAssistance (assistanceTaskTransferred necessaryWorkingConditionsMissing : Bool) : Bool :=
  assistanceTaskTransferred && necessaryWorkingConditionsMissing

theorem correctionRequiresMissingWorkingConditions (assistanceTaskTransferred : Bool) : requiresCorrectionForTransferredAssistance assistanceTaskTransferred false = false := by
  cases assistanceTaskTransferred <;> rfl

example : requiresCorrectionForTransferredAssistance true true = true := rfl
example : requiresCorrectionForTransferredAssistance true false = false := rfl
```

</details>

### [海东市平安建设条例](https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586)

索引公布日 2024-08-16，施行日 2024-10-01。

> 第十一条　市、县（区）平安建设组织协调机构对存在社会风险隐患的重点区域和突出问题实行专项治理，并限期整改。

[第 11 条 · 专项治理的启动条件 · 查看 Lean 形式化](海东市平安建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项治理的启动条件。市、县区平安建设组织协调机构针对存在社会风险隐患的重点区域或突出问题实行专项治理并限期整改。 -/
def specialGovernanceDuty (coordinatingBody socialRisk keyArea prominentProblem : Bool) : Bool :=
  coordinatingBody && socialRisk && (keyArea || prominentProblem)

theorem key_area_is_sufficient_category (prominent : Bool) : specialGovernanceDuty true true true prominent = true := by
  rfl

example : specialGovernanceDuty true true false true = true := by decide
example : specialGovernanceDuty true true false false = false := by decide
```

</details>

> 第十五条　本市行政区域内国家机关加强维护国家安全教育和能力建设，防范和依法惩治各种渗透颠覆破坏、暴力恐怖、民族分裂等活动以及其他危害国家安全的违法犯罪行为。

[第 15 条 · 国家机关教育和能力建设职责 · 查看 Lean 形式化](海东市平安建设条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家机关教育和能力建设职责。本市行政区域内国家机关加强国家安全教育与能力建设 -/
def nationalSecurityEducationDuty (withinHaidong stateOrgan nationalSecurityEducation capacityBuilding : Bool) : Bool :=
  withinHaidong && stateOrgan && nationalSecurityEducation && capacityBuilding

theorem nationalSecurityEducationDutyBoundary :
    nationalSecurityEducationDuty true true true true = true ∧ nationalSecurityEducationDuty true true true false = false := by decide

example : nationalSecurityEducationDuty true true true true = true := by decide
example : nationalSecurityEducationDuty true true true false = false := by decide
```

</details>

> 第二十八条　人民法院、人民检察院、公安、司法行政、教育行政、卫生健康等部门应当畅通、完善侵害未成年人案件强制报告的渠道，加强对教育机构、医疗机构、儿童福利机构、旅馆等单位及其从业者履行强制报告义务情况的宣传引导和监督管理，依法追究责任，保障未成年人合法权益。

[第 28 条 · 强制报告渠道管理 · 查看 Lean 形式化](海东市平安建设条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 强制报告渠道管理。对条文所列部门落实侵害未成年人案件强制报告渠道的畅通和完善义务。 -/
def reportingChannelDuty (listedDepartment caseOfHarmToMinor : Bool) : Bool :=
  listedDepartment && caseOfHarmToMinor

theorem listed_department_has_channel_duty (coveredCase : Bool) : reportingChannelDuty true coveredCase = coveredCase := by
  rfl

example : reportingChannelDuty true true = true := by decide
example : reportingChannelDuty false true = false := by decide
```

</details>

> 第三十二条　公安、司法行政、卫生健康等部门按照职责分工，加强对吸毒人员的管理，依法开展强制隔离戒毒，并对社区戒毒、社区康复工作提供指导和支持。
> 乡镇人民政府、街道办事处依法开展社区戒毒和社区康复工作。

[第 32 条 · 社区工作的行政分工 · 查看 Lean 形式化](海东市平安建设条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区工作的行政分工。抽取乡镇人民政府、街道办事处依法开展社区戒毒和社区康复的主体分工。 -/
def communityWorkDuty (townshipGovernment subdistrictOffice communityDetox communityRehabilitation : Bool) : Bool :=
  (townshipGovernment || subdistrictOffice) && (communityDetox || communityRehabilitation)

theorem subdistrict_rehabilitation_duty (township detox : Bool) : communityWorkDuty township true detox true = true := by
  cases township <;> cases detox <;> rfl

example : communityWorkDuty false true false true = true := by decide
example : communityWorkDuty false false false true = false := by decide
```

</details>

### [海东市河湟文化保护条例](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d)

索引公布日 2021-08-18，施行日 2021-09-01。

> 第三条　河湟文化是以黄河上游河谷地带和湟水河、大通河流域三河间为中心区域的各民族共同拥有的多元一体的文化形态。
> 河湟文化是黄河文化的重要组成部分，海东地区是河湟文化的主要发祥地、核心区和承载区。

[第 3 条 · 定义要素 · 查看 Lean 形式化](海东市河湟文化保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义要素。把三河间中心区域、各民族共同拥有、多元一体作为定义中的组合要素。 -/
def hewangDefinition (centeredInThreeRiverArea jointlyHeld diverseAndIntegrated : Bool) : Bool :=
  centeredInThreeRiverArea && jointlyHeld && diverseAndIntegrated

theorem definition_requires_joint_holding (centered integrated : Bool) : hewangDefinition centered false integrated = false := by
  cases centered <;> rfl

example : hewangDefinition true true true = true := by decide
example : hewangDefinition true false true = false := by decide
```

</details>

> 第二十二条　个人、集体所有的河湟文化资料、实物等受法律保护；鼓励所有权人向文化旅游主管部门指定的单位、研究机构捐赠，也可以委托相关专业机构保管。

[第 22 条 · 资料和实物的委托保管 · 查看 Lean 形式化](海东市河湟文化保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资料和实物的委托保管。对个人或集体所有的河湟文化资料、实物，抽取所有权人委托相关专业机构的保管路径。 -/
def entrustedCustodyEligible (privatelyOrCollectivelyOwned culturalMaterial ownerInitiates relevantProfessionalBody : Bool) : Bool :=
  privatelyOrCollectivelyOwned && culturalMaterial && ownerInitiates && relevantProfessionalBody

theorem custody_requires_professional_body (owned material owner : Bool) : entrustedCustodyEligible owned material owner false = false := by
  cases owned <;> cases material <;> cases owner <;> rfl

example : entrustedCustodyEligible true true true true = true := by decide
example : entrustedCustodyEligible true true true false = false := by decide
```

</details>

> 第五十七条　市、县（区）人民政府及有关部门，违反本条例规定，有下列行为之一的，由有管理权限的机关责令限期改正，对直接负责人和其他责任人依照有关规定处理；构成犯罪的，依法追究刑事责任：
> （一）侵占、挪用河湟文化保护、保存经费和服务资金的；
> （二）违法占有、损毁河湟文化实物、场所、资料或擅自拆除、侵占、挪用公共文化设施的；
> （三）在河湟文化事项项目申报、荣誉评审等活动中弄虚作假的；
> （四）进行河湟文化事项的调查研究、宣传展示时不尊重调查对象的风俗习惯，损害其合法权益，造成严重后果的；
> （五）对在河湟文化生态保护区内擅自进行爆破、挖掘等行为未依法采取措施制止的；
> （六）对应当保存的河湟文化实物、馆藏文物及其他有形文化实物，未合理保存致使实物、文物遗失或者损毁的；
> （七）其他滥用职权、玩忽职守、徇私舞弊的行为。

[第 57 条 · 限期改正程序 · 查看 Lean 形式化](海东市河湟文化保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期改正程序。适格市、县区政府及有关部门实施本条列举违规行为之一，由有管理权限的机关责令限期改正。 -/
def timedCorrectionOrder (coveredPublicBody listedViolation competentAuthority : Bool) : Bool :=
  coveredPublicBody && listedViolation && competentAuthority

theorem order_requires_competent_authority (body violation : Bool) : timedCorrectionOrder body violation false = false := by
  cases body <;> cases violation <;> rfl

example : timedCorrectionOrder true true true = true := by decide
example : timedCorrectionOrder true true false = false := by decide
```

</details>

### [海东市爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed)

国家库镜像公布日 2023-10-30，施行日 2024-01-01。

> 第十五条　本市行政区域内的机关、团体、驻军部队、学校、企事业单位和其他组织每月至少开展一次周末卫生活动。

[第 15 条 · 周末卫生活动 · 查看 Lean 形式化](海东市爱国卫生工作条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一个自然月为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

### [海东市移风易俗促进条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1)

索引公布日 2020-06-19，施行日 2020-07-01。

> 第三十六条　对拒不执行移风易俗促进工作有关规定的，或者以暴力抗拒监督、检查的，或者打击报复监督人、举报人的，依照村规民约、居民公约或者相关法律规定处理。

[第 36 条 · 第三十六条规定的处理触发情形 · 查看 Lean 形式化](海东市移风易俗促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十六条规定的处理触发情形。拒不执行相关规定、以暴力抗拒监督检查、打击报复监督人或举报人，任一成立即转入依村规民约、居民公约或相关法律规定处理。 -/
def handlingTriggered
    (refusesToComply violentlyResists retaliatesAgainstSupervisor
      retaliatesAgainstReporter : Bool) : Bool :=
  refusesToComply || violentlyResists || retaliatesAgainstSupervisor ||
    retaliatesAgainstReporter

theorem retaliationAgainstReporterTriggersHandling :
    handlingTriggered false false false true = true := rfl

example : handlingTriggered true false false false = true := rfl
example : handlingTriggered false true false false = true := rfl
example : handlingTriggered false false true false = true := rfl
example : handlingTriggered false false false false = false := rfl
```

</details>

### [海东市绿色宜居城市建设促进条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609)

索引公布日 2019-12-11，施行日 2020-01-01。

> 第二十八条　除法律法规规定的情形外，中心城区内不得饲养家禽家畜。居民饲养宠物不得影响环境卫生和居民日常生活。
> 市、区人民政府应当建立健全犬只登记、检疫、免疫、收容、处理等制度，规范犬只管理。

[第 28 条 · 中心城区饲养限制 · 查看 Lean 形式化](海东市绿色宜居城市建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中心城区饲养限制。原则上禁止在中心城区饲养家禽、家畜，但法律法规规定的情形除外。 -/
def livestockKeepingProhibited (centralUrbanArea poultry livestock legalException : Bool) : Bool :=
  centralUrbanArea && (poultry || livestock) && !legalException

theorem statutory_exception_excludes_this_prohibition (central poultry livestock : Bool) : livestockKeepingProhibited central poultry livestock true = false := by
  cases central <;> cases poultry <;> cases livestock <;> rfl

example : livestockKeepingProhibited true true false false = true := by decide
example : livestockKeepingProhibited true true true true = false := by decide
```

</details>

> 第四十五条　违反本条例第三十一条规定，在城市规划区湿地范围内从事房地产、休闲度假等不符合环境保护的行为，可以由城市管理主管部门查封施工现场或者强制拆除；强制拆除依照相关法定程序进行。

[第 45 条 · 湿地违法建设的强制拆除程序 · 查看 Lean 形式化](海东市绿色宜居城市建设促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地违法建设的强制拆除程序。对违反第三十一条且位于城市规划区湿地范围的不符合环境保护行为，城市管理主管部门可采取强制拆除，须依相关法定程序。 -/
def demolitionEligible (urbanPlanningWetland article31Violation environmentallyIncompatible urbanManagementAuthority lawfulProcedure : Bool) : Bool :=
  urbanPlanningWetland && article31Violation && environmentallyIncompatible && urbanManagementAuthority && lawfulProcedure

theorem demolition_requires_lawful_procedure (wetland violation incompatible authority : Bool) : demolitionEligible wetland violation incompatible authority false = false := by
  cases wetland <;> cases violation <;> cases incompatible <;> cases authority <;> rfl

example : demolitionEligible true true true true true = true := by decide
example : demolitionEligible true true true true false = false := by decide
```

</details>

> 第五十条　本市中心城区规划区是指乐都区北至引胜河上李家村，南至瞿昙河沈家庄，西至乐都平安交界地区，东至老鸦峡；平安区南起南山，北到机场北和红崖子沟，东至平安与乐都交界处，西到河湟新区（原海东工业园区）西侧三十里堡一带，面积约二百二十四平方公里。

[第 50 条 · 中心城区规划区的分区 · 查看 Lean 形式化](海东市绿色宜居城市建设促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中心城区规划区的分区。按乐都区、平安区分别采用条文列明的边界，模型以位于各自边界内的事实为输入。 -/
def inCentralPlanningArea (inLedu inPingan withinLeduLimits withinPinganLimits : Bool) : Bool :=
  (inLedu && withinLeduLimits) || (inPingan && withinPinganLimits)

theorem pingan_uses_its_own_boundaries (withinLedu withinPingan : Bool) : inCentralPlanningArea false true withinLedu withinPingan = withinPingan := by
  rfl

example : inCentralPlanningArea false true false true = true := by decide
example : inCentralPlanningArea false true true false = false := by decide
```

</details>

### [海东市美丽乡村建设条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9)

索引公布日 2020-12-15，施行日 2021-01-01。

> 第二十一条　村民委员会配合乡（镇）人民政府及时整治、清理存在安全隐患的破损、废弃建筑物，美化村庄的外墙、屋顶、窗户、栏杆等，规范太阳能热水器、管线设备等相关设施的安装。

[第 21 条 · 村民委员会协助清理 · 查看 Lean 形式化](海东市美丽乡村建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会协助清理。村民委员会配合乡镇人民政府及时整治、清理存在安全隐患的破损或废弃建筑。 -/
def villageCleanupDuty (villageCommittee damaged abandoned safetyHazard : Bool) : Bool :=
  villageCommittee && (damaged || abandoned) && safetyHazard

theorem cleanup_requires_safety_hazard (committee damaged abandoned : Bool) : villageCleanupDuty committee damaged abandoned false = false := by
  cases committee <;> cases damaged <;> cases abandoned <;> rfl

example : villageCleanupDuty true false true true = true := by decide
example : villageCleanupDuty true true false false = false := by decide
```

</details>

> 第五十六条　违反本条例规定，应受罚款处罚的违法行为人自愿参加美丽乡村建设相关社会服务的，相关主管部门可以按照规定安排其参加相应的社会服务；违法行为人参加并完成相应社会服务的，相关主管部门可以对其从轻、减轻或者免予处罚。

[第 56 条 · 社会服务及处罚裁量 · 查看 Lean 形式化](海东市美丽乡村建设条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会服务及处罚裁量。依法应受罚款且自愿参加相应社会服务时，主管部门可安排服务；实际参加并完成后才进入本条的处罚裁量。 -/
def serviceMitigationEligible (competentDepartment fineApplicable volunteered participated completed : Bool) : Bool :=
  competentDepartment && fineApplicable && volunteered && participated && completed

theorem mitigation_requires_completion (agency fine willing participated : Bool) : serviceMitigationEligible agency fine willing participated false = false := by
  cases agency <;> cases fine <;> cases willing <;> cases participated <;> rfl

example : serviceMitigationEligible true true true true true = true := by decide
example : serviceMitigationEligible true true true true false = false := by decide
```

</details>

### [海东市高原特色农作物种质资源保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383)

索引公布日 2025-10-10，施行日 2025-11-01。

> 第三条　本条例所保护的农作物种质资源，是指本行政区域内具有高原特色的选育农作物新品种的基础材料，包括农作物的栽培种、野生种、濒危稀有种和民间古老地方农作物的繁殖材料，其形态主要有果实、籽粒、苗、根、茎、叶、芽、花以及基因等有生命的物质材料。
> 用于选育、繁殖和推广农作物种质资源的土壤、园圃、水电设施、道路以及相应的自然生态和原生环境，依照本条例有关规定给予保护。

[第 3 条 · 种质资源及相关场地环境的保护范围 · 查看 Lean 形式化](海东市高原特色农作物种质资源保护条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 种质资源及相关场地环境的保护范围。本市具有高原特色的新品种选育基础材料及用于其选育繁殖推广的相关场地环境依条例保护 -/
def plateauCropResourceProtectionScope (withinCity plateauCrop basicMaterialForBreeding associatedSiteOrHabitatForListedUse : Bool) : Bool :=
  withinCity && ((plateauCrop && basicMaterialForBreeding) || associatedSiteOrHabitatForListedUse)

theorem plateauCropResourceProtectionScopeBoundary :
    plateauCropResourceProtectionScope true true true true = true ∧ plateauCropResourceProtectionScope false true true true = false := by decide

example : plateauCropResourceProtectionScope true true true true = true := by decide
example : plateauCropResourceProtectionScope false true true true = false := by decide
```

</details>

> 第四条　农作物种质资源保护坚持政府主导、多元参与、高效利用、科技支撑和法治保障的原则，坚持农作物种质资源的基础性、长效性、公益性定位，构建多层次收集保护、多元化开发利用和多渠道政策支持的运行体系。

[第 4 条 · 种质资源治理原则 · 查看 Lean 形式化](海东市高原特色农作物种质资源保护条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 种质资源治理原则。坚持政府主导多元参与高效利用科技支撑法治保障，定位基础长期公益 -/
def cropResourceProtectionGovernance (governmentLed multipleParticipants efficientUse researchSupport legalSafeguards publicInterest : Bool) : Bool :=
  governmentLed && multipleParticipants && efficientUse && researchSupport && legalSafeguards && publicInterest

theorem cropResourceProtectionGovernanceBoundary :
    cropResourceProtectionGovernance true true true true true true = true ∧ cropResourceProtectionGovernance true true true true true false = false := by decide

example : cropResourceProtectionGovernance true true true true true true = true := by decide
example : cropResourceProtectionGovernance true true true true true false = false := by decide
```

</details>

> 第五条　市、县（区）人民政府农业农村主管部门负责农作物种质资源的申报、保护和利用工作。
> 农作物种质资源保护和利用属于公益性事业，市、县（区）人民政府有关部门应当采取措施予以支持。发展和改革部门应当将种质资源工作纳入国民经济和社会发展计划和规划；财政部门应当将农作物种质资源保护经费列入财政预算；科技部门应当设立农作物种质资源保护科学研究项目；自然资源和规划部门在编制国土规划时应当合理安排农作物种质资源用地；生态环境部门做好环境监测和保护的相关工作；交通运输、水务、电力部门负责相应的道路、水利、供电等基础设施建设和保障。

[第 5 条 · 财政预算和发展规划职责 · 查看 Lean 形式化](海东市高原特色农作物种质资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算和发展规划职责。市、县（区）发展改革部门将相关工作纳入国民经济和社会发展计划和规划，财政部门将保护经费列入财政预算 -/
def planningAndBudgetDutiesMet
    (inDevelopmentPlan inDevelopmentPlanning protectionFundingBudgeted : Bool) : Prop :=
  inDevelopmentPlan = true ∧ inDevelopmentPlanning = true ∧ protectionFundingBudgeted = true

theorem planning_required_alongside_budget (inPlan : Bool) :
    ¬ planningAndBudgetDutiesMet inPlan false true := by
  intro h
  cases h.2.1

example : planningAndBudgetDutiesMet true true true := by
  unfold planningAndBudgetDutiesMet
  decide
example : ¬ planningAndBudgetDutiesMet true true false := by
  unfold planningAndBudgetDutiesMet
  decide
```

</details>

> 第六条　市、县（区）人民政府对在农作物种质资源保护和利用工作中成绩显著的单位和个人，按照有关规定给予表彰和奖励。

[第 6 条 · 政府表彰和奖励 · 查看 Lean 形式化](海东市高原特色农作物种质资源保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府表彰和奖励。市、县（区）人民政府根据有关规定对在保护和利用工作中成绩显著的单位和个人给予表彰和奖励 -/
inductive AwardRecipient where
  | unit | individual | other
  deriving DecidableEq

def recognitionAndRewardRequired (recipient : AwardRecipient)
    (notableAchievement applicableRulesSatisfied : Bool) : Prop :=
  (recipient = .unit ∨ recipient = .individual) ∧
    notableAchievement = true ∧ applicableRulesSatisfied = true

theorem award_requires_applicable_rules (recipient : AwardRecipient) :
    ¬ recognitionAndRewardRequired recipient true false := by
  intro h
  cases h.2.2

example : recognitionAndRewardRequired .individual true true := by
  unfold recognitionAndRewardRequired
  decide
example : ¬ recognitionAndRewardRequired .unit false true := by
  unfold recognitionAndRewardRequired
  decide
```

</details>

> 第十条　市、县（区）人民政府农业农村主管部门收集的农作物种质资源及其原始档案，按照规定程序送交国家种质库登记保存。社会各界和个人持有的国家尚未登记保存的种质资源，按照规定程序送交国家种质库登记保存。

[第 10 条 · 向国家种质库登记保存的义务 · 查看 Lean 形式化](海东市高原特色农作物种质资源保护条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向国家种质库登记保存的义务。市县区农业农村主管部门所收集资源及原档案、社会持有尚未国家登记保存的资源，按规定送交国家种质库 -/
def nationalCropBankSubmission (governmentCollectionWithArchives heldByPublic alreadyNationallyRegistered statutorySubmissionToNationalBank : Bool) : Bool :=
  (governmentCollectionWithArchives || (heldByPublic && !alreadyNationallyRegistered)) && statutorySubmissionToNationalBank

theorem nationalCropBankSubmissionBoundary :
    nationalCropBankSubmission true true true true = true ∧ nationalCropBankSubmission true true true false = false := by decide

example : nationalCropBankSubmission true true true true = true := by decide
example : nationalCropBankSubmission true true true false = false := by decide
```

</details>

> 第十二条　对于种质资源目录中种植历史较长、推广价值较大，具有海东地方特色和优势的小麦、马铃薯等农作物品种和紫皮大蒜、长辣椒、线辣椒等农作物优异种质资源给予重点保护。

[第 12 条 · 目录内种质重点保护条件 · 查看 Lean 形式化](海东市高原特色农作物种质资源保护条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目录内种质重点保护条件。种植历史较长、推广价值较大且具有海东地方特色和优势的目录对象给予重点保护 -/
def priorityLocalCropProtection (listedResource longstandingCultivation substantialPromotionValue haidongDistinctiveness : Bool) : Bool :=
  listedResource && longstandingCultivation && substantialPromotionValue && haidongDistinctiveness

theorem priorityLocalCropProtectionBoundary :
    priorityLocalCropProtection true true true true = true ∧ priorityLocalCropProtection true true true false = false := by decide

example : priorityLocalCropProtection true true true true = true := by decide
example : priorityLocalCropProtection true true true false = false := by decide
```

</details>

> 第十九条　市、县（区）人民政府农业农村主管部门利用区域内富硒等产业发展优势区、湟水河谷地和黄河沿岸特殊的土壤和气候条件，繁育、推广适宜的农作物种子，提升特色农作物品质。

[第 19 条 · 地方农业部门的特色种子推广职责 · 查看 Lean 形式化](海东市高原特色农作物种质资源保护条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方农业部门的特色种子推广职责。市县区政府农业农村主管部门利用条示地方条件推广适宜种子 -/
def localAgriculturalDevelopmentResponsibility (municipalCountyOrDistrictAgriculturalAuthority considersLocalAdvantages promotesSuitableSeeds : Bool) : Bool :=
  municipalCountyOrDistrictAgriculturalAuthority && considersLocalAdvantages && promotesSuitableSeeds

theorem localAgriculturalDevelopmentResponsibilityBoundary :
    localAgriculturalDevelopmentResponsibility true true true = true ∧ localAgriculturalDevelopmentResponsibility true true false = false := by decide

example : localAgriculturalDevelopmentResponsibility true true true = true := by decide
example : localAgriculturalDevelopmentResponsibility true true false = false := by decide
```

</details>

### [海东市乡村旅游条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458)

索引公布日 2026-06-15。

> 第三十七条　本条例自2026年7月1日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [海东市人民代表大会及其常务委员会立法条例](原文/海东市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](海东市人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 可选行为记录](条文补录9901.lean#L12) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 办理程度核对](条文补录2501.lean#L26) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 12 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L26) · [19](海东市人民代表大会及其常务委员会立法条例.lean#L25) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 23 条 · 过半数](条文补录101.lean#L13) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 27 条 · 阶段义务](条文补录501.lean#L15) · [第 28 条 · 阶段义务](条文补录501.lean#L28) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 31 条 · 条件义务](条文补录401.lean#L15) · [第 32 条 · 报告报送要求](条文补录2401.lean#L11) · [第 33 条 · 数量下限](条文补录101.lean#L26) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 35 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 37 条 · 过半数](条文补录101.lean#L38) · [第 38 条 · 可选决策程序](条文补录3101.lean#L68) · [第 39 条 · 可选办理方式](条文补录3101.lean#L82) · [第 40 条 · 日数余量](条文补录001.lean#L14) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 43 条 · 期限余量](数值规则.lean#L11) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 45 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 46 条 · 决定审批主体](条文补录2201.lean#L12) · [第 47 条 · 过半数](条文补录101.lean#L53) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 49 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 50 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 51 条 · 明确事项核对](条文补录3001.lean#L12) · [第 52 条 · 条件义务](条文补录401.lean#L28) · [第 53 条 · 明示记载内容核对](条文补录3001.lean#L25) · [54](海东市人民代表大会及其常务委员会立法条例.lean#L39) · [第 55 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 56 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [57](海东市人民代表大会及其常务委员会立法条例.lean#L53) · [第 58 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 59 条 · 条件义务](条文补录401.lean#L41) · [第 60 条 · 何时开始施行](条文补录14201.lean#L14) |
| [海东市全民义务植树条例](原文/海东市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [3](海东市全民义务植树条例.lean#L11) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 义务](行为规范001.lean#L30) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [8](海东市全民义务植树条例.lean#L25) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 10 条 · 明示途径核对](条文补录2701.lean#L38) · [第 11 条 · 鼓励事项](条文补录1501.lean#L54) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [13](海东市全民义务植树条例.lean#L39) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L64) · [15](海东市全民义务植树条例.lean#L52) · [第 16 条 · 义务](行为规范001.lean#L34) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 18 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 19 条 · 可选行为及其限定核对](条文补录7601.lean#L44) · [第 20 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [21](海东市全民义务植树条例.lean#L74) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 24 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 25 条 · 何时开始施行](条文补录001.lean#L27) |
| [海东市城市地下综合管廊管理条例](原文/海东市城市地下综合管廊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](海东市城市地下综合管廊管理条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 鼓励事项](条文补录1501.lean#L68) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 8 条 · 主体权利行使](条文补录901.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L56) · [10](海东市城市地下综合管廊管理条例.lean#L26) · [第 11 条 · 标准规范核对](条文补录1401.lean#L13) · [第 12 条 · 协调关系核对](条文补录2701.lean#L51) · [13](海东市城市地下综合管廊管理条例.lean#L40) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 15 条 · 期限余量](数值规则.lean#L41) · [第 16 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 17 条 · 规定要求核对](条文补录1401.lean#L26) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L60) · [20](海东市城市地下综合管廊管理条例.lean#L55) · [第 21 条 · 清单职责适用](条文补录2001.lean#L13) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 条件许可行为](条文补录901.lean#L25) · [第 24 条 · 鼓励事项](条文补录1501.lean#L82) · [第 25 条 · 义务](行为规范001.lean#L64) · [第 26 条 · 禁止行为](条文补录001.lean#L70) · [第 27 条 · 办理管理主体](条文补录2201.lean#L25) · [第 28 条 · 义务](行为规范001.lean#L68) · [29](海东市城市地下综合管廊管理条例.lean#L76) · [第 30 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L72) · [第 32 条 · 直接负责事项](条文补录801.lean#L56) · [第 33 条 · 责令事项核对](条文补录2601.lean#L12) · [第 34 条 · 限期指令核对](条文补录2601.lean#L26) · [第 35 条 · 罚款区间](条文补录001.lean#L90) · [第 36 条 · 罚款区间](条文补录001.lean#L103) · [第 37 条 · 罚款区间](条文补录001.lean#L122) · [第 38 条 · 罚款区间](条文补录001.lean#L136) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 40 条 · 责任转致核对](条文补录3301.lean#L40) · [第 41 条 · 何时开始施行](条文补录001.lean#L149) |
| [海东市城市管理条例](原文/海东市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa) | 79 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 决定审批主体](条文补录2201.lean#L38) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [第 7 条 · 并列三项任务](条文补录1101.lean#L117) · [第 8 条 · 义务](行为规范001.lean#L79) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 11 条 · 决定审批主体](条文补录2201.lean#L51) · [第 12 条 · 主体许可行为](条文补录901.lean#L38) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 14 条 · 制定文件](条文补录1601.lean#L90) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 17 条 · 普遍义务](条文补录701.lean#L14) · [第 18 条 · 条件义务](条文补录401.lean#L119) · [第 19 条 · 标准规范核对](条文补录1401.lean#L39) · [第 20 条 · 周期办理](条文补录1201.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L83) · [第 22 条 · 及时办理](条文补录1201.lean#L26) · [第 23 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 24 条 · 条件义务](条文补录401.lean#L132) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 26 条 · 两项禁止](条文补录601.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L87) · [第 28 条 · 并列义务](条文补录401.lean#L145) · [第 29 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 30 条 · 义务](行为规范001.lean#L91) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 33 条 · 禁止行为](条文补录001.lean#L162) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 36 条 · 条件义务](条文补录401.lean#L158) · [第 37 条 · 禁止行为](条文补录001.lean#L182) · [第 38 条 · 禁止行为](条文补录001.lean#L201) · [第 39 条 · 并列行为核对](条文补录2301.lean#L12) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 41 条 · 义务](行为规范001.lean#L95) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 43 条 · 分项义务](条文补录301.lean#L14) · [第 44 条 · 分句条件义务](条文补录601.lean#L66) · [第 45 条 · 公示公开要求](条文补录2401.lean#L37) · [第 46 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 49 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 50 条 · 数量下限](条文补录101.lean#L67) · [51](海东市城市管理条例.lean#L11) · [第 52 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 53 条 · 期限余量](数值规则.lean#L55) · [第 54 条 · 并列两项任务](条文补录1101.lean#L130) · [第 55 条 · 责任转致核对](条文补录3301.lean#L54) · [第 56 条 · 罚款区间](条文补录001.lean#L217) · [第 57 条 · 罚款区间](条文补录001.lean#L234) · [第 58 条 · 罚款上限](条文补录101.lean#L85) · [第 59 条 · 罚款区间](条文补录001.lean#L248) · [第 60 条 · 罚款上限](条文补录101.lean#L96) · [第 61 条 · 罚款区间](条文补录001.lean#L261) · [第 62 条 · 罚款区间](条文补录001.lean#L278) · [第 63 条 · 罚款区间](条文补录001.lean#L291) · [第 64 条 · 罚款区间](条文补录001.lean#L304) · [第 65 条 · 罚款区间](条文补录001.lean#L317) · [第 66 条 · 罚款区间](条文补录001.lean#L332) · [第 67 条 · 罚款区间](条文补录001.lean#L345) · [第 68 条 · 罚款区间](条文补录001.lean#L362) · [第 69 条 · 罚款上限](条文补录101.lean#L107) · [第 70 条 · 罚款区间](条文补录001.lean#L376) · [第 71 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 72 条 · 罚款区间](条文补录001.lean#L389) · [第 73 条 · 罚款区间](条文补录001.lean#L402) · [第 74 条 · 罚款区间](条文补录001.lean#L415) · [第 75 条 · 罚款区间](条文补录001.lean#L428) · [第 76 条 · 罚款区间](条文补录001.lean#L441) · [第 77 条 · 同版引款前件](条文补录10201.lean#L12) · [第 78 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 79 条 · 何时开始施行](条文补录001.lean#L454) |
| [海东市基层社会治理促进条例](原文/海东市基层社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L32) · [3](海东市基层社会治理促进条例.lean#L11) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 清单职责适用](条文补录2001.lean#L27) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 8 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [11](海东市基层社会治理促进条例.lean#L25) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 15 条 · 条件许可行为](条文补录901.lean#L51) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [17](海东市基层社会治理促进条例.lean#L39) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 19 条 · 层级履行核对](条文补录4701.lean#L28) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 23 条 · 义务](行为规范001.lean#L102) · [第 24 条 · 并列四项任务](条文补录1101.lean#L143) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 26 条 · 制度建立和完善分项核对](条文补录7201.lean#L11) · [第 27 条 · 组织职责核对](条文补录2801.lean#L52) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 29 条 · 工作措施与目标分列核对](条文补录14801.lean#L12) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 31 条 · 鼓励事项](条文补录1501.lean#L138) · [第 32 条 · 义务](行为规范001.lean#L106) · [第 33 条 · 阶段义务](条文补录501.lean#L67) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 35 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 38 条 · 义务](行为规范001.lean#L110) · [第 39 条 · 并列两项任务](条文补录1101.lean#L156) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 41 条 · 义务](行为规范001.lean#L114) · [第 42 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 43 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 44 条 · 义务](行为规范001.lean#L118) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 46 条 · 义务](行为规范001.lean#L122) · [第 47 条 · 加强工作](条文补录1701.lean#L51) · [第 48 条 · 义务](行为规范001.lean#L126) · [第 49 条 · 责任转致核对](条文补录3301.lean#L68) · [50](海东市基层社会治理促进条例.lean#L55) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 52 条 · 何时开始施行](条文补录001.lean#L467) |
| [海东市平安建设条例](原文/海东市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L49) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 分项义务](条文补录301.lean#L65) · [第 7 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 8 条 · 并列两项任务](条文补录1101.lean#L169) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L207) · [11](海东市平安建设条例.lean#L11) · [第 12 条 · 并列三项任务](条文补录1101.lean#L182) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 14 条 · 义务](行为规范001.lean#L133) · [15](海东市平安建设条例.lean#L64) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 17 条 · 明示主体的整句履行义务](条文补录15002.lean#L11) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 19 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 20 条 · 正向行为及其限定核对](条文补录15001.lean#L12) · [第 21 条 · 分句条件义务](条文补录601.lean#L79) · [第 22 条 · 并列两项任务](条文补录1101.lean#L195) · [第 23 条 · 加强工作](条文补录1701.lean#L64) · [第 24 条 · 义务](行为规范001.lean#L137) · [第 25 条 · 加强工作](条文补录1701.lean#L77) · [第 26 条 · 义务](行为规范001.lean#L141) · [第 27 条 · 义务](行为规范001.lean#L145) · [28](海东市平安建设条例.lean#L25) · [第 29 条 · 条件义务](条文补录401.lean#L171) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L149) · [32](海东市平安建设条例.lean#L39) · [第 33 条 · 并列两项任务](条文补录1101.lean#L208) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 37 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 40 条 · 并列三项任务](条文补录1101.lean#L221) · [第 41 条 · 并列三项任务](条文补录1101.lean#L234) · [第 42 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 43 条 · 主体许可行为](条文补录901.lean#L64) · [第 44 条 · 村居委员会职责](条文补录701.lean#L53) · [第 45 条 · 并列两项任务](条文补录1101.lean#L247) · [第 46 条 · 任一情形](条文补录001.lean#L480) · [第 47 条 · 义务](行为规范001.lean#L153) · [第 48 条 · 主体权利行使](条文补录901.lean#L77) · [第 49 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 51 条 · 何时开始施行](条文补录001.lean#L500) |
| [海东市河湟文化保护条例](原文/海东市河湟文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L87) · [3](海东市河湟文化保护条例.lean#L11) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 6 条 · 配合职责核对](条文补录2801.lean#L78) · [第 7 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 8 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 9 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 10 条 · 并列义务](条文补录401.lean#L184) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 13 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 15 条 · 及时办理](条文补录1201.lean#L65) · [第 16 条 · 鼓励事项](条文补录1501.lean#L194) · [第 17 条 · 及时办理](条文补录1201.lean#L78) · [第 18 条 · 条件义务](条文补录401.lean#L197) · [第 19 条 · 协调关系核对](条文补录2701.lean#L103) · [第 20 条 · 分句条件义务](条文补录601.lean#L92) · [第 21 条 · 层级履行核对](条文补录4701.lean#L43) · [22](海东市河湟文化保护条例.lean#L26) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 24 条 · 义务](行为规范001.lean#L160) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 28 条 · 须事先取得批准](条文补录1301.lean#L39) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 30 条 · 并列两项任务](条文补录1101.lean#L260) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 32 条 · 并列行为核对](条文补录2301.lean#L26) · [第 33 条 · 义务](行为规范001.lean#L164) · [第 34 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 35 条 · 并列两项任务](条文补录1101.lean#L273) · [第 36 条 · 并列两项任务](条文补录1101.lean#L286) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 38 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 39 条 · 层级履行核对](条文补录4701.lean#L58) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 41 条 · 并列三项任务](条文补录1101.lean#L299) · [第 42 条 · 结合特定情况办理](条文补录1801.lean#L77) · [第 43 条 · 层级履行核对](条文补录4701.lean#L73) · [第 44 条 · 义务](行为规范001.lean#L168) · [第 45 条 · 条件义务](条文补录401.lean#L210) · [第 46 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 47 条 · 可选办理方式](条文补录3101.lean#L96) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 49 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 50 条 · 并列两项任务](条文补录1101.lean#L312) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 52 条 · 层级履行核对](条文补录4701.lean#L88) · [第 53 条 · 层级履行核对](条文补录4701.lean#L103) · [第 54 条 · 责任转致核对](条文补录3301.lean#L82) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L25) · [57](海东市河湟文化保护条例.lean#L40) · [第 58 条 · 何时开始施行](条文补录001.lean#L513) |
| [海东市爱国卫生工作条例](原文/海东市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L103) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 5 条 · 分项义务](条文补录301.lean#L120) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 鼓励事项](条文补录1501.lean#L222) · [第 8 条 · 逐年活动月份核对](条文补录11301.lean#L26) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 11 条 · 分项义务](条文补录301.lean#L144) · [第 12 条 · 分项义务](条文补录301.lean#L169) · [第 13 条 · 分项义务](条文补录301.lean#L193) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L78) · [15](海东市爱国卫生工作条例.lean#L12) · [第 16 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 17 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 18 条 · 并列四项任务](条文补录1101.lean#L325) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L259) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 22 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 23 条 · 组织开展职责核对](条文补录2801.lean#L91) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 25 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 26 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 27 条 · 义务](行为规范001.lean#L175) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 30 条 · 完整前件与行权分支](条文补录13201.lean#L11) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 34 条 · 责任转致核对](条文补录3301.lean#L96) · [第 35 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 36 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 38 条 · 何时开始施行](条文补录001.lean#L526) |
| [海东市移风易俗促进条例](原文/海东市移风易俗促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L215) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 5 条 · 并列义务](条文补录401.lean#L223) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 明示途径核对](条文补录2701.lean#L116) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 9 条 · 各级职责](条文补录701.lean#L66) · [第 10 条 · 明示途径核对](条文补录2701.lean#L129) · [第 11 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 12 条 · 义务](行为规范001.lean#L182) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 14 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 17 条 · 加强工作](条文补录1701.lean#L90) · [第 18 条 · 义务](行为规范001.lean#L186) · [第 19 条 · 规定要求核对](条文补录1401.lean#L52) · [第 20 条 · 规定要求核对](条文补录1401.lean#L65) · [第 21 条 · 并列两项任务](条文补录1101.lean#L338) · [第 22 条 · 鼓励事项](条文补录1501.lean#L236) · [第 23 条 · 各级职责](条文补录701.lean#L79) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 25 条 · 职责清单中适用项目的记录](条文补录12801.lean#L29) · [第 26 条 · 期限余量](数值规则.lean#L69) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 28 条 · 义务](行为规范001.lean#L190) · [第 29 条 · 义务](行为规范001.lean#L194) · [第 30 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 31 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 32 条 · 条件许可行为](条文补录901.lean#L90) · [第 33 条 · 义务](行为规范001.lean#L198) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 35 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [36](海东市移风易俗促进条例.lean#L11) · [第 37 条 · 责令事项核对](条文补录2601.lean#L40) · [第 38 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 39 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 40 条 · 何时开始施行](条文补录001.lean#L539) |
| [海东市绿色宜居城市建设促进条例](原文/海东市绿色宜居城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L82) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 组织开展活动](条文补录1701.lean#L103) · [第 7 条 · 并列两项任务](条文补录1101.lean#L351) · [第 8 条 · 主体权利行使](条文补录901.lean#L103) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 10 条 · 规划方案核对](条文补录1401.lean#L78) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 13 条 · 并列三项任务](条文补录1101.lean#L364) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 15 条 · 鼓励事项](条文补录1501.lean#L250) · [第 16 条 · 鼓励事项](条文补录1501.lean#L264) · [第 17 条 · 加强工作](条文补录1701.lean#L116) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 19 条 · 层级履行核对](条文补录4701.lean#L118) · [第 20 条 · 并列行为核对](条文补录2301.lean#L40) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 23 条 · 层级履行核对](条文补录4701.lean#L133) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 25 条 · 周期办理](条文补录1201.lean#L91) · [第 26 条 · 并列义务](条文补录401.lean#L236) · [第 27 条 · 当时履责分支核对](条文补录3701.lean#L68) · [28](海东市绿色宜居城市建设促进条例.lean#L11) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 30 条 · 制定文件](条文补录1601.lean#L272) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 33 条 · 加强工作](条文补录1701.lean#L129) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 36 条 · 加强工作](条文补录1701.lean#L142) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 38 条 · 开展活动](条文补录1701.lean#L155) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 40 条 · 层级履行核对](条文补录4701.lean#L148) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 43 条 · 并列公开核对](条文补录2301.lean#L54) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [45](海东市绿色宜居城市建设促进条例.lean#L26) · [第 46 条 · 同版引条前件](条文补录10201.lean#L30) · [第 47 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 49 条 · 处罚转致核对](条文补录3301.lean#L124) · [50](海东市绿色宜居城市建设促进条例.lean#L40) · [第 51 条 · 何时开始施行](条文补录001.lean#L552) |
| [海东市美丽乡村建设条例](原文/海东市美丽乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9) | 57 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L231) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 7 条 · 组织开展活动](条文补录1701.lean#L168) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 9 条 · 规划方案核对](条文补录1401.lean#L91) · [第 10 条 · 规划方案核对](条文补录1401.lean#L104) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 12 条 · 并列两项任务](条文补录1101.lean#L377) · [第 13 条 · 标准规范核对](条文补录1401.lean#L117) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 16 条 · 标准规范核对](条文补录1401.lean#L130) · [第 17 条 · 并列两项任务](条文补录1101.lean#L390) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 19 条 · 规定要求核对](条文补录1401.lean#L143) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [21](海东市美丽乡村建设条例.lean#L11) · [第 22 条 · 规划方案核对](条文补录1401.lean#L156) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 24 条 · 明示途径核对](条文补录2701.lean#L181) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 29 条 · 许可条件与方式](条文补录2101.lean#L77) · [第 30 条 · 主体许可行为](条文补录901.lean#L116) · [第 31 条 · 义务](行为规范001.lean#L205) · [第 32 条 · 并列两项任务](条文补录1101.lean#L403) · [第 33 条 · 并列两项任务](条文补录1101.lean#L416) · [第 34 条 · 并列两项任务](条文补录1101.lean#L429) · [第 35 条 · 并列两项任务](条文补录1101.lean#L442) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 37 条 · 引导职责核对](条文补录2801.lean#L117) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 39 条 · 开展活动](条文补录1701.lean#L181) · [第 40 条 · 办理程度核对](条文补录2501.lean#L104) · [第 41 条 · 加强工作](条文补录1701.lean#L194) · [第 42 条 · 义务](行为规范001.lean#L209) · [第 43 条 · 义务](行为规范001.lean#L213) · [第 44 条 · 义务](行为规范001.lean#L217) · [第 45 条 · 禁止行为](条文补录001.lean#L565) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 47 条 · 并列两项任务](条文补录1101.lean#L455) · [第 48 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 49 条 · 并列三项任务](条文补录1101.lean#L468) · [第 50 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 52 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 53 条 · 法律法规转致](条文补录1001.lean#L169) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 55 条 · 罚款区间](数值规则.lean#L88) · [56](海东市美丽乡村建设条例.lean#L25) · [第 57 条 · 何时开始施行](条文补录001.lean#L584) |
| [海东市高原特色农作物种质资源保护条例](原文/海东市高原特色农作物种质资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [3](海东市高原特色农作物种质资源保护条例.lean#L69) · [4](海东市高原特色农作物种质资源保护条例.lean#L84) · [5](海东市高原特色农作物种质资源保护条例.lean#L11) · [6](海东市高原特色农作物种质资源保护条例.lean#L33) · [第 7 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L41) · [第 8 条 · 明示途径核对](条文补录2701.lean#L194) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L130) · [10](海东市高原特色农作物种质资源保护条例.lean#L98) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [12](海东市高原特色农作物种质资源保护条例.lean#L112) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 16 条 · 周期办理](条文补录1201.lean#L104) · [第 17 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 18 条 · 明示主体的整句选择办理](条文补录14901.lean#L45) · [19](海东市高原特色农作物种质资源保护条例.lean#L126) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 21 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 22 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 24 条 · 公示公开要求](条文补录2401.lean#L50) · [第 25 条 · 并列两项任务](条文补录1101.lean#L481) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 27 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 28 条 · 责任转致核对](条文补录3301.lean#L138) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 31 条 · 何时开始施行](条文补录23801.lean#L14) |
| [海东市乡村旅游条例](原文/海东市乡村旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 编制文件](条文补录1601.lean#L25) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 12 条 · 并列两项任务](条文补录1101.lean#L26) · [第 13 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 15 条 · 并列三项任务](条文补录1101.lean#L39) · [第 16 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 17 条 · 推动职责核对](条文补录2801.lean#L13) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 19 条 · 鼓励事项](条文补录1501.lean#L12) · [第 20 条 · 鼓励事项](条文补录1501.lean#L26) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 23 条 · 符合要求核对](条文补录3801.lean#L12) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 27 条 · 义务](行为规范001.lean#L12) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 30 条 · 并列三项任务](条文补录1101.lean#L52) · [第 31 条 · 并列三项任务](条文补录1101.lean#L65) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 33 条 · 义务](行为规范001.lean#L16) · [第 34 条 · 法律法规转致](条文补录1001.lean#L13) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [37](施行日期.lean#L1) |
| [海东市地质灾害预防和治理条例](原文/海东市地质灾害预防和治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4) | 30 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L41) · [第 7 条 · 并列四项任务](条文补录1101.lean#L78) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 9 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 10 条 · 条件义务](条文补录401.lean#L54) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 14 条 · 登记备案要求](条文补录2401.lean#L24) · [第 15 条 · 阶段禁止](条文补录501.lean#L41) · [第 16 条 · 阶段义务](条文补录501.lean#L54) · [第 17 条 · 履行双限定核对](条文补录6201.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [第 19 条 · 条件义务](条文补录401.lean#L93) · [第 20 条 · 期限余量](数值规则.lean#L24) · [第 21 条 · 并列两项任务](条文补录1101.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L45) · [第 23 条 · 义务](行为规范001.lean#L49) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 25 条 · 并列四项任务](条文补录1101.lean#L104) · [第 26 条 · 任一情形](条文补录001.lean#L40) · [第 27 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 30 条 · 何时开始施行](条文补录001.lean#L57) |
