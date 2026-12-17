# 齐齐哈尔市地方性法规

[返回黑龙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 26 件**　共归档 26 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 805 / 805 个可计条号，其中 781 条涉及具体规则，另有 24 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [齐齐哈尔市中小学校用地保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969)

国家库快照版本 4028abcc6127779301612818aabe5969。

> 第六条　县级以上人民政府在开发新区时，应当按照下列国家规定标准配套规划和建设与新区人口相适应的中小学校：
> （一）每2万人口区域内设立36个班级规模的中学一所；每1万人口区域内设立24个班级规模的小学一所。
> （二）小学生均用地高于17平方米；中学生均用地高于22平方米。
> 上述标准可以按照国家的有关规定和情况的变化，由市人民政府适时做出调整。

[第 6 条 · 新区配套学校的条文基准 · 查看 Lean 形式化](齐齐哈尔市中小学校用地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新区配套学校的条文基准。条文列出中学和小学配套学校的人口与班级规模，并规定小学生均用地高于17平方米，中学生均用地高于22平方米。 -/
inductive SchoolStage where
  | primary | middle

def schoolProvisionBaseline : SchoolStage → Nat × Nat
  | .primary => (10000, 24)
  | .middle => (20000, 36)

def exceedsLandAreaBaseline (stage : SchoolStage) (squareMetresPerStudent : Rat) : Bool :=
  match stage with
  | .primary => decide (17 < squareMetresPerStudent)
  | .middle => decide (22 < squareMetresPerStudent)

theorem middleSchoolBaseline :
    schoolProvisionBaseline .middle = (20000, 36) ∧ exceedsLandAreaBaseline .middle 22 = false := by decide

example : exceedsLandAreaBaseline .primary 18 = true := by decide
example : exceedsLandAreaBaseline .primary 17 = false := by decide
```

</details>

### [齐齐哈尔市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第十条　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省的地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。

[第 10 条 · 普通地方立法事项的权限条件 · 查看 Lean 形式化](齐齐哈尔市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通地方立法事项的权限条件。选取法律对设区的市立法事项无另行规定的分支，结合本市具体情况与需要，对规定范围内的事项可制定地方性法规，前提是不抵触列明的上位法。 -/
def ordinaryLegislativeAuthority
    (localCircumstances actualNeed coveredSubject conflictsWithHigherLaw specialStatutoryRule : Bool) : Bool :=
  !specialStatutoryRule && localCircumstances && actualNeed && coveredSubject && !conflictsWithHigherLaw

theorem conflictDefeatsOrdinaryLegislativeAuthority (localCircumstances actualNeed coveredSubject : Bool) :
    ordinaryLegislativeAuthority localCircumstances actualNeed coveredSubject true false = false := by
  cases localCircumstances <;> cases actualNeed <;> cases coveredSubject <;> decide

example : ordinaryLegislativeAuthority true true true false false = true := by decide
example : ordinaryLegislativeAuthority true true true true false = false := by decide
```

</details>

> 第十一条　在市人民代表大会闭会期间，市人民代表大会常务委员会（以下简称常务委员会）可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。

[第 11 条 · 市人大闭会期间的部分补充和修改 · 查看 Lean 形式化](齐齐哈尔市人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大闭会期间的部分补充和修改。市人大常委会在闭会期间对市人大制定的地方性法规进行部分补充和修改时，不得抵触法规基本原则。 -/
def recessAmendmentAuthorized
    (duringRecess enactedByMunicipalCongress partialChange conflictsWithBasicPrinciples : Bool) : Bool :=
  duringRecess && enactedByMunicipalCongress && partialChange && !conflictsWithBasicPrinciples

theorem conflictWithPrinciplesDefeatsAmendmentAuthority (partialChange : Bool) :
    recessAmendmentAuthorized true true partialChange true = false := by
  cases partialChange <;> decide

example : recessAmendmentAuthorized true true true false = true := by decide
example : recessAmendmentAuthorized true true true true = false := by decide
```

</details>

> 第十五条　立法规划、年度立法计划项目草案需征求省人民代表大会常务委员会法制工作机构意见，向市委报告，由常务委员会主任会议（以下简称主任会议）通过后向社会公布。
> 常务委员会的年度立法计划，应当于每年1月31日前报送省人民代表大会常务委员会法制工作机构。

[第 15 条 · 立法规划和年度立法计划项目草案的公布 · 查看 Lean 形式化](齐齐哈尔市人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法规划和年度立法计划项目草案的公布。选取草案公布前的程序，征求省人大常委会法制工作机构意见、向市委报告，并由常委会主任会议通过。 -/
def legislativeDraftReadyForPublication
    (provincialOpinionSought municipalPartyCommitteeInformed directorsMeetingApproved : Bool) : Bool :=
  provincialOpinionSought && municipalPartyCommitteeInformed && directorsMeetingApproved

theorem publicationRequiresDirectorsMeetingApproval (directorsMeetingApproved : Bool) :
    legislativeDraftReadyForPublication true true directorsMeetingApproved = directorsMeetingApproved := by
  cases directorsMeetingApproved <;> decide

example : legislativeDraftReadyForPublication true true true = true := by decide
example : legislativeDraftReadyForPublication true true false = false := by decide
```

</details>

### [齐齐哈尔市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259)

索引公布日 2022-12-27，施行日 2023-01-01。

> 第四条　常务委员会审议议案、报告和决定事项，实行民主集中制原则，充分发扬民主，集体行使职权**。

[第 4 条 · 常务委员会审议议案、报告和决定事项 · 查看 Lean 形式化](齐齐哈尔市人民代表大会常务委员会议事规则.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会审议议案、报告和决定事项。实行民主集中制，充分发扬民主，集体行使职权。 -/
def deliberationPrinciples (democraticCentralism fullDemocracy collectiveAuthority : Bool) : Bool :=
  democraticCentralism && fullDemocracy && collectiveAuthority

theorem deliberationPrinciplesTogether (democraticCentralism fullDemocracy collectiveAuthority : Bool) :
    deliberationPrinciples democraticCentralism fullDemocracy collectiveAuthority = true ↔ democraticCentralism = true ∧ fullDemocracy = true ∧ collectiveAuthority = true := by
  simp [deliberationPrinciples, Bool.and_eq_true, and_assoc]

example : deliberationPrinciples true true true = true := by decide
example : deliberationPrinciples true true false = false := by decide
```

</details>

> 第十七条　法规案应当在常务委员会会议召开四十五日前，其他议案应当在会议召开十日前，送交有关专门委员会或者常务委员会工作机构。临时召集的常务委员会会议除外。
> 向常务委员会提出议案，应当同时提出议案文本和说明。

[第 17 条 · 议案提前送交和随案材料 · 查看 Lean 形式化](齐齐哈尔市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案提前送交和随案材料。非临时会议的法规案与其他议案分别适用四十五日、十日期限；临时会议仍需同时提出文本和说明。 -/
def proposalCompliant (temporary legislative sentToProperBody submittedTextAndExplanationTogether : Bool)
    (daysBeforeMeeting : Nat) : Prop :=
  (temporary = true ∨ sentToProperBody = true ∧
    (if legislative then 45 else 10) ≤ daysBeforeMeeting) ∧
    submittedTextAndExplanationTogether = true

theorem temporaryMeetingStillRequiresProposalMaterials
    (legislative properBody materials : Bool) (days : Nat) :
    proposalCompliant true legislative properBody materials days ↔ materials = true := by
  simp [proposalCompliant]

example : proposalCompliant false true true true 45 := by
  unfold proposalCompliant
  decide

example : ¬ proposalCompliant false true true true 44 := by
  unfold proposalCompliant
  decide

example : ¬ proposalCompliant true false false false 0 := by
  unfold proposalCompliant
  decide
```

</details>

> 第二十二条　有关机关应当在常务委员会会议召开二十日前，将报告送交相关专门委员会或者常务委员会工作机构征求意见，对报告修改后，在会议召开十日前送交常务委员会。临时召集的常务委员会会议除外。

[第 22 条 · 报告送交征求意见和修改后再送交的程序 · 查看 Lean 形式化](齐齐哈尔市人民代表大会常务委员会议事规则.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告送交征求意见和修改后再送交的程序。非临时会议的报告应至少提前二十日送交相关机构征求意见，修改后至少提前十日送交常委会。临时会议除外。 -/
def meetingReportCompliant (temporary consultedProperBody revisedBeforeDelivery deliveredToStandingCommittee : Bool)
    (consultationLeadDays deliveryLeadDays : Nat) : Prop :=
  temporary = true ∨
    consultedProperBody = true ∧ 20 ≤ consultationLeadDays ∧
    revisedBeforeDelivery = true ∧ deliveredToStandingCommittee = true ∧ 10 ≤ deliveryLeadDays

theorem regularMeetingReportRequiresRevision (consulted delivered : Bool)
    (consultationDays deliveryDays : Nat) :
    ¬ meetingReportCompliant false consulted false delivered consultationDays deliveryDays := by
  simp [meetingReportCompliant]

example : meetingReportCompliant false true true true 20 10 := by
  unfold meetingReportCompliant
  decide

example : ¬ meetingReportCompliant false true true true 19 10 := by
  unfold meetingReportCompliant
  decide

example : meetingReportCompliant true false false false 0 0 := by
  unfold meetingReportCompliant
  decide
```

</details>

### [齐齐哈尔市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e)

索引公布日 2024-07-01，施行日 2024-08-01。

> 第五条　物业管理实行联席会议制度。物业管理联席会议应当由市、县（市）区物业行政主管部门、街道办事处、乡镇人民政府负责召集，社区（村）党组织、居（村）民委员会、公安派出所、物业服务人、业主委员会或者物业管理委员会、有关行政主管部门、专业经营单位等参加。
> 物业管理联席会议主要协调下列事项：
> （一）业主委员会或者物业管理委员会、有关部门不依法履行职责的情况；
> （二）物业服务人减少服务内容、降低服务质量，或者在履行退出程序时出现的问题；
> （三）物业管理区域内的突发事件；
> （四）物业管理与社区管理的衔接和配合；
> （五）需要协调的其他物业管理事项。
> 物业服务人包括物业服务企业和其他管理人。

[第 5 条 · 物业管理联席会议的召集主体 · 查看 Lean 形式化](齐齐哈尔市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理联席会议的召集主体。市、县（市）区物业行政主管部门、街道办事处和乡镇政府负责召集物业管理联席会议。 -/
inductive MeetingParticipant where
  | municipalPropertyAuthority | countyPropertyAuthority | streetOffice
  | townshipGovernment | ownersCommittee | propertyServiceProvider

def convenesJointMeeting : MeetingParticipant → Bool
  | .municipalPropertyAuthority | .countyPropertyAuthority
  | .streetOffice | .townshipGovernment => true
  | _ => false

theorem streetOfficeConvenesJointMeeting : convenesJointMeeting .streetOffice = true := by decide

example : convenesJointMeeting .townshipGovernment = true := by decide
example : convenesJointMeeting .ownersCommittee = false := by decide
```

</details>

> 第二十三条　业主或者物业使用人长期空置物业的，应当告知物业服务人，与其就专有部分的维修、养护、管理等事项进行协商约定，并在出行前与回归后，通知燃气经营单位入户安全检查。

[第 23 条 · 长期空置时告知物业服务人及协商 · 查看 Lean 形式化](齐齐哈尔市住宅物业管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 长期空置时告知物业服务人及协商。业主或使用人长期空置物业时须告知物业服务人，并就专有部分的维修、养护、管理等事项协商约定。 -/
def vacancyPropertyManagementRequirementsMet
    (longVacant providerNotified privateAreaAgreement : Bool) : Bool :=
  !longVacant || (providerNotified && privateAreaAgreement)

theorem noticeAloneInsufficientForLongVacancy :
    vacancyPropertyManagementRequirementsMet true true false = false := by decide

example : vacancyPropertyManagementRequirementsMet true true true = true := by decide
example : vacancyPropertyManagementRequirementsMet true false true = false := by decide
```

</details>

> 第三十三条　本条例自2024年8月1日起施行。2018年11月27日齐齐哈尔市第十六届人民代表大会常务委员会第十八次会议通过的《齐齐哈尔市物业管理条例》同时废止。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](齐齐哈尔市住宅物业管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。本条例自2024年8月1日起施行，2018年11月27日通过的旧条例同时废止。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def commencementReached (dateCode : Nat) : Bool := 20240801 ≤ dateCode

def previousOrdinanceRepealReached (dateCode : Nat) : Bool := 20240801 ≤ dateCode

theorem commencementAndRepealShareBoundary :
    commencementReached 20240801 = true ∧ previousOrdinanceRepealReached 20240801 = true := by decide

example : commencementReached 20240731 = false := by decide
example : previousOrdinanceRepealReached 20240731 = false := by decide
```

</details>

### [齐齐哈尔市再生资源回收利用管理条例](https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02)

索引公布日 2022-05-17，施行日 2022-05-17。

> 第八条　设立再生资源回收经营场地应当符合本市行业发展、回收体系建设规划和环保要求，不得在城市主干道、排洪道、河道两侧以及水源保护区内建设或者设置再生资源回收集散市场；不得在城市主要道路两侧，学校、医院、铁路、矿区、码头、军事禁区、大型工矿企业等附近设立再生资源经营网点。

[第 8 条 · 再生资源回收集散市场选址 · 查看 Lean 形式化](齐齐哈尔市再生资源回收利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再生资源回收集散市场选址。选取集散市场的选址要求，经营场地须符合规划和环保要求，且不得选在条文所列限制地段。 -/
def collectionMarketSiteComplies
    (industryPlanning collectionNetworkPlanning environmentalRequirements restrictedLocation : Bool) : Bool :=
  industryPlanning && collectionNetworkPlanning && environmentalRequirements && !restrictedLocation

theorem restrictedLocationDefeatsMarketCompliance
    (industryPlanning collectionNetworkPlanning environmentalRequirements : Bool) :
    collectionMarketSiteComplies industryPlanning collectionNetworkPlanning environmentalRequirements true = false := by
  cases industryPlanning <;> cases collectionNetworkPlanning <;> cases environmentalRequirements <;> decide

example : collectionMarketSiteComplies true true true false = true := by decide
example : collectionMarketSiteComplies true true true true = false := by decide
```

</details>

> 第十四条　再生资源回收经营者及流动收购人员不得回收下列物品：
> （一）铁路、石油、电力、电信通讯、矿山、水利、测量、军用、消防和城市公用设施等专用器材；
> （二）枪支、弹药、危险化学品，危险废物、战争遗留物，有放射性危害（含化学器皿等）的危险品；
> （三）列入国家管控目录的各种危险品；
> （四）国家规定的文物；
> （五）公安机关通报寻查的赃物以及有赃物嫌疑的物品；
> （六）标有密级的文件、资料、书刊和图纸；
> （七）法律、法规禁止回收的其他物品。

[第 14 条 · 禁止回收的部分法定品类 · 查看 Lean 形式化](齐齐哈尔市再生资源回收利用管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止回收的部分法定品类。再生资源经营者或流动收购人员不得回收国家规定文物、通报寻查或涉嫌赃物及标密材料 -/
def prohibitedRecyclingAcquisition (resourceCollector itinerantBuyer protectedCulturalRelic policeSearchedStolenGoods suspectedStolenGoods classifiedMaterials : Bool) : Bool :=
  (resourceCollector || itinerantBuyer) && (protectedCulturalRelic || policeSearchedStolenGoods || suspectedStolenGoods || classifiedMaterials)

theorem prohibitedRecyclingAcquisitionBoundary :
    prohibitedRecyclingAcquisition true true true true true true = true ∧ prohibitedRecyclingAcquisition false false true true true true = false := by decide

example : prohibitedRecyclingAcquisition true true true true true true = true := by decide
example : prohibitedRecyclingAcquisition false false true true true true = false := by decide
```

</details>

> 第十七条　再生资源回收经营者在再生资源的回收、储存、运输、处理过程中，应当依据国家有关污染防治标准和技术规范，采取覆盖、围挡、保洁以及防扩散、防渗漏等相应措施，防止回收的再生资源发生溅落、溢漏、恶臭扩散、爆炸等污染环境和危害人身、财产安全情况的发生。

[第 17 条 · 各环节的污染防治合规义务 · 查看 Lean 形式化](齐齐哈尔市再生资源回收利用管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各环节的污染防治合规义务。再生资源经营者在回收储存运输处理过程中须依据国家标准规范防治污染 -/
def recyclingOperatorPollutionDuty (recyclingOperator collection storage transport processing nationalPollutionRulesApply : Bool) : Bool :=
  recyclingOperator && (collection || storage || transport || processing) && nationalPollutionRulesApply

theorem recyclingOperatorPollutionDutyBoundary :
    recyclingOperatorPollutionDuty true true true true true true = true ∧ recyclingOperatorPollutionDuty true true true true true false = false := by decide

example : recyclingOperatorPollutionDuty true true true true true true = true := by decide
example : recyclingOperatorPollutionDuty true true true true true false = false := by decide
```

</details>

> 第十八条　鼓励乡、镇建立废旧农膜回收站（点）和乡村田间垃圾收集设施，所回收的农村废旧农膜、塑料制品以及包装袋等应当定点堆放，定期处理。

[第 18 条 · 回收的农村废旧塑料制品等 · 查看 Lean 形式化](齐齐哈尔市再生资源回收利用管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 回收的农村废旧塑料制品等。选取农村废旧农膜、塑料制品及包装袋等回收后的管理要求，定点堆放并定期处理。 -/
def ruralRecoveredMaterialComplies
    (coveredRecoveredMaterial designatedStorage regularProcessing : Bool) : Bool :=
  !coveredRecoveredMaterial || (designatedStorage && regularProcessing)

theorem designatedStorageRequiresRegularProcessing (regularProcessing : Bool) :
    ruralRecoveredMaterialComplies true true regularProcessing = regularProcessing := by
  cases regularProcessing <;> decide

example : ruralRecoveredMaterialComplies true true true = true := by decide
example : ruralRecoveredMaterialComplies true true false = false := by decide
```

</details>

### [齐齐哈尔市农业技术推广条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9)

施行日 2012-12-01。

> 第九条　农业技术推广，实行农业技术推广机构与农业科研单位、有关学校、农民专业合作社、涉农企业、群众性科技组织（以下简称其他农业技术推广服务组织）和农民技术人员等相结合的推广体系。

[第 9 条 · 农业技术推广协同体系 · 查看 Lean 形式化](齐齐哈尔市农业技术推广条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业技术推广协同体系。农业技术推广机构与列明科研学校合作社及其他服务组织、农民技术人员组成协同实施体系 -/
def agriculturalExtensionParticipants (extensionAgency eligibleServiceOrganization farmerTechnician : Bool) : Bool :=
  extensionAgency && (eligibleServiceOrganization || farmerTechnician)

theorem agriculturalExtensionParticipantsBoundary :
    agriculturalExtensionParticipants true true true = true ∧ agriculturalExtensionParticipants false true true = false := by decide

example : agriculturalExtensionParticipants true true true = true := by decide
example : agriculturalExtensionParticipants false true true = false := by decide
```

</details>

> 第十五条　根据发展现代农业的原则以及县域农业特色、森林资源、草原资源、水系和水利设施、农机装备分布等情况，设置县（市）区、乡镇或者区域农业技术推广机构。

[第 15 条 · 区域推广机构设置依据 · 查看 Lean 形式化](齐齐哈尔市农业技术推广条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域推广机构设置依据。县区乡镇及区域推广机构设置应综合农业发展及地方产业资源分布 -/
def agriculturalExtensionPlacement (coveredCountyTownshipOrRegion modernAgriculturePrinciples considersLocalResourceDistribution : Bool) : Bool :=
  coveredCountyTownshipOrRegion && modernAgriculturePrinciples && considersLocalResourceDistribution

theorem agriculturalExtensionPlacementBoundary :
    agriculturalExtensionPlacement true true true = true ∧ agriculturalExtensionPlacement true true false = false := by decide

example : agriculturalExtensionPlacement true true true = true := by decide
example : agriculturalExtensionPlacement true true false = false := by decide
```

</details>

> 第二十二条　县（市）区、乡镇、村从事农业技术推广工作的专业技术人员的职称评定，应当以考核其农业技术推广工作的业务技术水平和实绩为主。
> 科研单位和有关学校科技人员从事农业技术推广工作，在评定职称时，应当将农业技术推广工作的实绩作为考核的重要内容。
> 4.  推广应用

[第 22 条 · 从事农业技术推广人员的职称评定考核维度 · 查看 Lean 形式化](齐齐哈尔市农业技术推广条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从事农业技术推广人员的职称评定考核维度。县（市）区、乡镇、村从事推广的专业技术人员，以业务技术水平和实绩为主要考核内容；科研单位和有关学校科技人员从事推广的，实绩为重要考核内容。 -/
inductive ExtensionPersonnel where
  | localProfessional | researchOrSchool

def titleReviewCriteriaMet (personnel : ExtensionPersonnel)
    (technicalLevelPrimary performancePrimary performanceImportant : Bool) : Bool :=
  match personnel with
  | .localProfessional => technicalLevelPrimary && performancePrimary
  | .researchOrSchool => performanceImportant

theorem localPerformanceMustBePrimary :
    titleReviewCriteriaMet .localProfessional true false true = false := rfl

example : titleReviewCriteriaMet .localProfessional true true true = true := by decide
example : titleReviewCriteriaMet .researchOrSchool false false true = true := by decide
example : titleReviewCriteriaMet .researchOrSchool true false false = false := by decide
```

</details>

> 第三十五条　用于农业技术推广的资金，必须专款专用，财政、[审计](http://www.chinaacc.com/zhucekuaijishi/)部门应当实施监督，任何单位或者个人不得截留或者挪用。

[第 35 条 · 农业技术推广经费的财务管理 · 查看 Lean 形式化](齐齐哈尔市农业技术推广条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业技术推广经费的财务管理。推广资金应专款专用，财政和审计部门均应监督，单位或者个人不得截留或者挪用。 -/
def extensionFundManagementMet
    (dedicatedUse financeOversight auditOversight withheld diverted : Bool) : Bool :=
  dedicatedUse && financeOversight && auditOversight && !withheld && !diverted

theorem withholdingViolatesFundRules (diverted : Bool) :
    extensionFundManagementMet true true true true diverted = false := rfl

example : extensionFundManagementMet true true true false false = true := by decide
example : extensionFundManagementMet true true false false false = false := by decide
```

</details>

### [齐齐哈尔市历史街区历史建筑保护条例](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60)

索引公布日 2022-05-17，施行日 2022-05-17。

> 第二十二条　本市历史街区保护范围采取"核心保护范围"和"建设控制地带"二级保护的措施。
> "核心保护范围"和"建设控制地带"在所编制的《历史街区保护规划》中划定。

[第 22 条 · 历史街区两级保护规划 · 查看 Lean 形式化](齐齐哈尔市历史街区历史建筑保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史街区两级保护规划。核心保护范围及建设控制地带在历史街区保护规划中划定 -/
def historicalDistrictProtectionPlanning (historicalDistrictPlan coreProtectedAreaDelineated constructionControlZoneDelineated : Bool) : Bool :=
  historicalDistrictPlan && coreProtectedAreaDelineated && constructionControlZoneDelineated

theorem historicalDistrictProtectionPlanningBoundary :
    historicalDistrictProtectionPlanning true true true = true ∧ historicalDistrictProtectionPlanning true true false = false := by decide

example : historicalDistrictProtectionPlanning true true true = true := by decide
example : historicalDistrictProtectionPlanning true true false = false := by decide
```

</details>

> 第三十一条　历史建筑位于城市改造范围内的，城乡规划行政主管部门不得将其列在建设用地之外，产权人或者使用人享受该地段改造的同等政策，由政府按照国家、省、市相关政策予以征收安置，历史建筑予以保留。

[第 31 条 · 城市改造中的历史建筑 · 查看 Lean 形式化](齐齐哈尔市历史街区历史建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市改造中的历史建筑。对位于城市改造范围内的历史建筑，规划部门不得将其列在建设用地之外，历史建筑应予保留。 -/
def renewalPreservationComplies (inRenewalArea excludedFromConstructionLand retained : Bool) : Bool :=
  !inRenewalArea || (!excludedFromConstructionLand && retained)

theorem historicalBuildingCannotBeExcluded (retained : Bool) :
    renewalPreservationComplies true true retained = false := by
  cases retained <;> decide

example : renewalPreservationComplies true false true = true := by decide
example : renewalPreservationComplies true false false = false := by decide
```

</details>

> 第三十三条　住建部门已接收，但尚未移交有关单位使用的历史建筑，由住建部门暂行管理。

[第 33 条 · 住建部门暂行管理条件 · 查看 Lean 形式化](齐齐哈尔市历史街区历史建筑保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住建部门暂行管理条件。住建部门已接收但尚未移交使用的历史建筑由其暂管 -/
def historicBuildingInterimCustody (historicBuilding receivedByHousingAuthority handedOverForUse : Bool) : Bool :=
  historicBuilding && receivedByHousingAuthority && !handedOverForUse

theorem historicBuildingInterimCustodyBoundary :
    historicBuildingInterimCustody true true false = true ∧ historicBuildingInterimCustody true true true = false := by decide

example : historicBuildingInterimCustody true true false = true := by decide
example : historicBuildingInterimCustody true true true = false := by decide
```

</details>

> 第四十五条　历史建筑的所有权人和使用人应当按照历史建筑原有使用性质进行使用，确需改变使用性质的，应当经市住建部门批准并到相关部门办理手续。

[第 45 条 · 历史建筑使用性质变更 · 查看 Lean 形式化](齐齐哈尔市历史街区历史建筑保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑使用性质变更。确需改变历史建筑使用性质时，应经市住建部门批准并办理相关手续。 -/
def historicalBuildingUseComplies
    (originalUse changeNecessary housingAuthorityApproval proceduresCompleted : Bool) : Bool :=
  originalUse || (changeNecessary && housingAuthorityApproval && proceduresCompleted)

theorem approvalDoesNotReplaceProcedures (proceduresCompleted : Bool) :
    historicalBuildingUseComplies false true true proceduresCompleted = proceduresCompleted := by
  cases proceduresCompleted <;> decide

example : historicalBuildingUseComplies false true true true = true := by decide
example : historicalBuildingUseComplies false true true false = false := by decide
```

</details>

> 第五十一条　本条例实施前公布的保护建筑纳入历史建筑保护范围，但已列入文物保护单位的除外。

[第 51 条 · 既有保护建筑纳入及例外 · 查看 Lean 形式化](齐齐哈尔市历史街区历史建筑保护条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有保护建筑纳入及例外。施行前公布的保护建筑纳入历史建筑保护，但已列为文物保护单位者除外 -/
def existingProtectedBuildingInclusion (publishedAsProtectedBeforeCommencement listedCulturalRelicProtectionUnit : Bool) : Bool :=
  publishedAsProtectedBeforeCommencement && !listedCulturalRelicProtectionUnit

theorem existingProtectedBuildingInclusionBoundary :
    existingProtectedBuildingInclusion true false = true ∧ existingProtectedBuildingInclusion true true = false := by decide

example : existingProtectedBuildingInclusion true false = true := by decide
example : existingProtectedBuildingInclusion true true = false := by decide
```

</details>

> 第五十二条　本条例所称"以上""以下"均含本数、本级在内。

[第 52 条 · 以上以下均含本数本级 · 查看 Lean 形式化](齐齐哈尔市历史街区历史建筑保护条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以上以下均含本数本级。条文所称以上以下，包括本数或本级 -/
def closedBoundaryTerminology (termAbove termBelow sameNumber sameLevel : Bool) : Bool :=
  (termAbove || termBelow) && (sameNumber || sameLevel)

theorem closedBoundaryTerminologyBoundary :
    closedBoundaryTerminology true true true true = true ∧ closedBoundaryTerminology true true false false = false := by decide

example : closedBoundaryTerminology true true true true = true := by decide
example : closedBoundaryTerminology true true false false = false := by decide
```

</details>

### [齐齐哈尔市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d)

索引公布日 2022-05-17，施行日 2022-05-17。

> 第三十八条　在乡、村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设以及农村村民住宅建设的，建设单位或者个人应当向乡、镇人民政府提出申请，由乡、镇人民政府报市、县（市）城乡规划行政主管部门核发乡村建设规划许可证。

[第 38 条 · 乡、村庄规划区内列举建设项目的乡村建设规划许可申请 · 查看 Lean 形式化](齐齐哈尔市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡、村庄规划区内列举建设项目的乡村建设规划许可申请。乡镇企业、乡村公共设施、公益事业及农村村民住宅的建设单位或者个人向乡、镇人民政府申请，由乡、镇人民政府报市、县（市）城乡规划行政主管部门核发。 -/
inductive Construction where
  | townshipEnterprise | publicFacility | publicWelfare | villagerResidence | other

inductive Office where
  | townshipGovernment | cityOrCountyPlanningAuthority

def permitRoute (inTownshipOrVillagePlanningArea : Bool) (project : Construction) :
    Option (Office × Office) :=
  match inTownshipOrVillagePlanningArea, project with
  | true, .townshipEnterprise | true, .publicFacility
  | true, .publicWelfare | true, .villagerResidence =>
      some (.townshipGovernment, .cityOrCountyPlanningAuthority)
  | _, _ => none
theorem villageResidenceRoute :
    permitRoute true .villagerResidence =
      some (.townshipGovernment, .cityOrCountyPlanningAuthority) := rfl
example : permitRoute true .publicFacility =
    some (.townshipGovernment, .cityOrCountyPlanningAuthority) := rfl
example : permitRoute false .publicFacility = none := rfl
example : permitRoute true .other = none := rfl
```

</details>

### [齐齐哈尔市城市供水用水管理条例](https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45)

索引公布日 2020-12-30，施行日 2021-02-01。

> 第二十四条　新装、改装、迁移用水计量器具以及改变用户信息和用水性质的，应当到城市供水企业办理相关手续。
> 5.  城市供水用水

[第 24 条 · 计量器具及用户事项的办理 · 查看 Lean 形式化](齐齐哈尔市城市供水用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计量器具及用户事项的办理。五类变动之一发生时，应到城市供水企业办理相关手续。 -/
def waterProcedureCompliant (installed modified relocated userChanged useChanged handledBySupplier : Bool) : Prop :=
  (installed || modified || relocated || userChanged || useChanged) = true →
    handledBySupplier = true

theorem meterRelocationRequiresWaterSupplierProcedure
    (installed modified userChanged useChanged handledBySupplier : Bool)
    (h : waterProcedureCompliant installed modified true userChanged useChanged handledBySupplier) :
    handledBySupplier = true := by
  apply h
  simp

example : waterProcedureCompliant false false false false true true := by
  unfold waterProcedureCompliant
  decide

example : ¬ waterProcedureCompliant false false true false false false := by
  unfold waterProcedureCompliant
  decide
```

</details>

### [齐齐哈尔市城市供热管理规定](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c)

索引公布日 2017-08-30，施行日 2017-08-30。

> 第三条　城市供热应当遵循"统一规划、属地管理、安全运营、规范服务、保证质量、节能环保"的原则。

[第 3 条 · 城市供热原则中非安全操作部分 · 查看 Lean 形式化](齐齐哈尔市城市供热管理规定.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市供热原则中非安全操作部分。城市供热遵循统一规划、属地管理、规范服务、保证质量及节能环保原则。 -/
def heatingPrinciples (unifiedPlanning localManagement standardService qualityAssurance energySaving environmentalProtection : Bool) : Bool :=
  unifiedPlanning && localManagement && standardService && qualityAssurance && energySaving && environmentalProtection

theorem heatingPrinciplesTogether (unifiedPlanning localManagement standardService qualityAssurance energySaving environmentalProtection : Bool) :
    heatingPrinciples unifiedPlanning localManagement standardService qualityAssurance energySaving environmentalProtection = true ↔ unifiedPlanning = true ∧ localManagement = true ∧ standardService = true ∧ qualityAssurance = true ∧ energySaving = true ∧ environmentalProtection = true := by
  simp [heatingPrinciples, Bool.and_eq_true, and_assoc]

example : heatingPrinciples true true true true true true = true := by decide
example : heatingPrinciples true true true true true false = false := by decide
```

</details>

> 第十一条　本市供热的起止时间为当年10月15日至次年4月15日。

[第 11 条 · 本市跨年度供热起止日期 · 查看 Lean 形式化](齐齐哈尔市城市供热管理规定.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市跨年度供热起止日期。按月日排序，10月15日开始，次年4月15日结束。 -/
def heatingDate (seasonYear year month day : Nat) : Bool :=
  let monthDay := month * 100 + day
  decide ((year = seasonYear ∧ 1015 ≤ monthDay) ∨
    (year = seasonYear + 1 ∧ monthDay ≤ 415))

theorem heatingEndpointsIncluded (seasonYear : Nat) :
    heatingDate seasonYear seasonYear 10 15 = true ∧
      heatingDate seasonYear (seasonYear + 1) 4 15 = true := by
  simp [heatingDate]

example : heatingDate 2020 2021 4 15 = true := by decide
example : heatingDate 2020 2020 10 14 = false := by decide
example : heatingDate 2020 2021 4 16 = false := by decide
```

</details>

> 第十二条　热用户办理供热合同更名的，原热用户应当在办理更名手续前，与供热单位结清热费。

[第 12 条 · 供热合同更名时原用户的结费义务 · 查看 Lean 形式化](齐齐哈尔市城市供热管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热合同更名时原用户的结费义务。更名前应由原热用户向供热单位结清热费。 -/
def heatRenameCompliant (isRename settledByFormerUserWithSupplier : Bool)
    (settlementDay renameDay : Nat) : Prop :=
  isRename = true → settledByFormerUserWithSupplier = true ∧ settlementDay < renameDay

theorem settlementMustPrecedeRename (paid : Bool) (settled renamed : Nat)
    (late : renamed ≤ settled) : ¬ heatRenameCompliant true paid settled renamed := by
  intro compliant
  exact (Nat.not_lt_of_ge late) (compliant rfl).2

example : heatRenameCompliant true true 3 4 := by
  unfold heatRenameCompliant
  decide

example : ¬ heatRenameCompliant true true 4 4 := by
  unfold heatRenameCompliant
  decide
```

</details>

> 第十八条　未实行热计量收费的房屋，层高超过3.2米的，每超过0.1米，加收基本热价的3%。文化、教育、体育以及保护建筑等公共事业性建筑加收至100%为上限。

[第 18 条 · 未实行热计量收费且层高在整分米刻度的房屋 · 查看 Lean 形式化](齐齐哈尔市城市供热管理规定.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未实行热计量收费且层高在整分米刻度的房屋。以32分米为基准，每多1分米加收基本热价的3%；公共事业性建筑加收上限为100%。 -/
def heatingSurchargePercent (metered publicBuilding : Bool) (heightDm : Nat) : Nat :=
  if metered then 0
  else
    let percent := (heightDm - 32) * 3
    if publicBuilding then min percent 100 else percent

theorem publicBuildingSurchargeCapped (heightDm : Nat) :
    heatingSurchargePercent false true heightDm ≤ 100 := by
  exact Nat.min_le_right _ _

example : heatingSurchargePercent false false 33 = 3 := by decide
example : heatingSurchargePercent false false 32 = 0 := by decide
example : heatingSurchargePercent true false 33 = 0 := by decide
example : heatingSurchargePercent false true 66 = 100 := by decide
example : heatingSurchargePercent false false 66 = 102 := by decide
```

</details>

> 第十九条　有供热设施的阁楼、地下室，顶板下表面与地面的净高在1.2米（不含1.2米）以下的，不计算建筑面积；净高在1.2米（含1.2米）以上，2.1米（不含2.1米）以下的，按照建筑面积的二分之一计算；净高在2.1米（含2.1米）以上的，全部计入建筑面积。

[第 19 条 · 有供热设施的阁楼、地下室的面积折算 · 查看 Lean 形式化](齐齐哈尔市城市供热管理规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有供热设施的阁楼、地下室的面积折算。用毫米表示净高，以半单位计表示折算比例，三个区间分别取 0、1、2。 -/
def heatedSpaceAreaHalfUnits (clearanceMm : Nat) : Nat :=
  if clearanceMm < 1200 then 0 else if clearanceMm < 2100 then 1 else 2

theorem intermediateClearanceCountsHalf (clearanceMm : Nat)
    (lower : 1200 ≤ clearanceMm) (upper : clearanceMm < 2100) :
    heatedSpaceAreaHalfUnits clearanceMm = 1 := by
  simp [heatedSpaceAreaHalfUnits, Nat.not_lt_of_ge lower, upper]

example : heatedSpaceAreaHalfUnits 1200 = 1 := by decide
example : heatedSpaceAreaHalfUnits 1199 ≠ 1 := by decide
example : heatedSpaceAreaHalfUnits 2100 = 2 := by decide
```

</details>

### [齐齐哈尔市城市道路管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca)

国家库快照版本 4028abcc61277793016128123bef52ca。

> 第二十五条　城市公交和公安交通管理部门在城市道路设置限制行驶车辆的标志、信号，涉及到占用、挖掘道路或者设置停车站点的，应当征得规划、建设行政主管部门的同意。

[第 25 条 · 城市道路限行设施设置的部门同意程序 · 查看 Lean 形式化](齐齐哈尔市城市道路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路限行设施设置的部门同意程序。涉及道路占用、挖掘或者设置停车站点时，须同时取得规划和建设主管部门同意。 -/
def restrictionConsentSatisfied
    (occupies excavates setsStop planningConsent constructionConsent : Bool) : Bool :=
  !(occupies || excavates || setsStop) || (planningConsent && constructionConsent)

theorem stopSiteNeedsPlanningConsent (occupies excavates constructionConsent : Bool) :
    restrictionConsentSatisfied occupies excavates true false constructionConsent = false := by
  cases occupies <;> cases excavates <;> cases constructionConsent <;> rfl

example : restrictionConsentSatisfied false false true true true = true := by decide
example : restrictionConsentSatisfied false true false true false = false := by decide
```

</details>

> 第二十七条　占用城市道路设置停车场，应当经建设行政主管部门和公安交通管理部门批准，按照规定向市政部门缴纳城市道路占用费。

[第 27 条 · 占用城市道路设置停车场 · 查看 Lean 形式化](齐齐哈尔市城市道路管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占用城市道路设置停车场。须经建设行政主管部门和公安交通管理部门批准，并按规定缴纳占用费。 -/
def roadParkingRequirementsMet (constructionApproval trafficApproval feePaidAsRequired : Bool) : Bool :=
  constructionApproval && trafficApproval && feePaidAsRequired

theorem bothApprovalsWithoutFeeInsufficient :
    roadParkingRequirementsMet true true false = false := rfl

example : roadParkingRequirementsMet true true true = true := by decide
example : roadParkingRequirementsMet true false true = false := by decide
```

</details>

### [齐齐哈尔市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9)

索引公布日 2022-08-30，施行日 2022-10-01。

> 第三条　本市市容和环境卫生工作，实行统一领导、分级负责、公众参与、社会监督、绿色安全的原则。

[第 3 条 · 市容和环境卫生工作原则 · 查看 Lean 形式化](齐齐哈尔市市容和环境卫生管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容和环境卫生工作原则。实行统一领导、分级负责、公众参与、社会监督、绿色安全。 -/
def sanitationPrinciples (unifiedLeadership tieredResponsibility publicParticipation socialOversight greenSafety : Bool) : Bool :=
  unifiedLeadership && tieredResponsibility && publicParticipation && socialOversight && greenSafety

theorem sanitationPrinciplesTogether (unifiedLeadership tieredResponsibility publicParticipation socialOversight greenSafety : Bool) :
    sanitationPrinciples unifiedLeadership tieredResponsibility publicParticipation socialOversight greenSafety = true ↔ unifiedLeadership = true ∧ tieredResponsibility = true ∧ publicParticipation = true ∧ socialOversight = true ∧ greenSafety = true := by
  simp [sanitationPrinciples, Bool.and_eq_true, and_assoc]

example : sanitationPrinciples true true true true true = true := by decide
example : sanitationPrinciples true true true true false = false := by decide
```

</details>

> 第二十三条　道路维修与养护，供水、排水、供电、供热、供气、通信等管线工程建设、维护、清疏，以及更换各类公共设施等可能产生废弃物的，施工单位应当在施工前向市容环境卫生行政主管部门备案，施工后应当及时清理，恢复场地原貌，不得乱堆乱放。

[第 23 条 · 可能产生废弃物的本条所列市政施工 · 查看 Lean 形式化](齐齐哈尔市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可能产生废弃物的本条所列市政施工。施工单位在施工前向指定主管部门备案，并在施工后及时清理、恢复原貌，不得乱堆乱放。 -/
def municipalWorksCompliant
    (coveredWork mayProduceWaste filedWithAuthorityBeforeWork promptlyClearedAfterWork
     restoredSite noRandomDumping : Bool) : Prop :=
  coveredWork = true → mayProduceWaste = true →
    filedWithAuthorityBeforeWork = true ∧ promptlyClearedAfterWork = true ∧
      restoredSite = true ∧ noRandomDumping = true

theorem coveredWorksMustRestoreSite (filed cleared noDumping : Bool) :
    ¬ municipalWorksCompliant true true filed cleared false noDumping := by
  intro compliant
  exact Bool.noConfusion (compliant rfl rfl).2.2.1

example : municipalWorksCompliant true true true true true true := by
  unfold municipalWorksCompliant
  decide

example : ¬ municipalWorksCompliant true true false true true true := by
  unfold municipalWorksCompliant
  decide
```

</details>

### [齐齐哈尔市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a)

索引公布日 2024-04-26，施行日 2024-06-01。

> 第十三条　市、县（市）区人民政府及有关部门应当科学规划，合理布局，建设完善与文明行为促进有关的设施。
> 公共交通工具和车站、机场、客运码头、医疗机构、大型商场、旅游景区、公园等公共场所应当设置便民设施、无障碍设施。
> 鼓励有条件的单位设立公益服务点，向社会免费开放厕所等设施，为有需要的人员提供便利服务。

[第 13 条 · 公共交通工具与公共场所的设施 · 查看 Lean 形式化](齐齐哈尔市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通工具与公共场所的设施。选取本条所列公共交通工具与公共场所的设施要求，应当设置便民设施和无障碍设施。 -/
def publicFacilitiesComply (coveredVenue convenienceFacilities accessibilityFacilities : Bool) : Bool :=
  !coveredVenue || (convenienceFacilities && accessibilityFacilities)

theorem convenienceFacilitiesDoNotReplaceAccessibility (accessibilityFacilities : Bool) :
    publicFacilitiesComply true true accessibilityFacilities = accessibilityFacilities := by
  cases accessibilityFacilities <;> decide

example : publicFacilitiesComply true true true = true := by decide
example : publicFacilitiesComply true true false = false := by decide
```

</details>

### [齐齐哈尔市旅游条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1)

索引公布日 2018-10-30，施行日 2018-10-30。

> 第四条　本市发展旅游业，应当突出鹤文化、北疆历史文化、湿地文化、冰雪文化，以及装备工业基地、绿色食品之都、生态旅游之乡、民族风情等地方特色。

[第 4 条 · 旅游发展突出的地方特色 · 查看 Lean 形式化](齐齐哈尔市旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游发展突出的地方特色。条文列明鹤文化、北疆历史文化、湿地文化、冰雪文化及装备工业基地、绿色食品之都、生态旅游之乡和民族风情等特色。 -/
inductive TourismTheme where
  | craneCulture | northernHistory | wetlandCulture | iceAndSnow
  | equipmentIndustry | greenFood | ecologicalTourism | ethnicCustoms | other

def explicitlyListedTheme : TourismTheme → Bool
  | .other => false
  | _ => true

theorem wetlandCultureIsListed : explicitlyListedTheme .wetlandCulture = true := by decide

example : explicitlyListedTheme .greenFood = true := by decide
example : explicitlyListedTheme .other = false := by decide
```

</details>

> 第十一条　建设旅游度假区、旅游扶贫试验区、生态旅游示范区、农业旅游示范区，设立装备工业、军事工业的旅游项目，改建、扩建旅游区（点）项目和旅游设施，应当符合旅游发展规划，有关部门在审批上述建设项目时，应当事先以书面形式征求旅游管理部门意见，依照国家和省、市的有关规定审批。

[第 11 条 · 列举建设项目的一般审批程序 · 查看 Lean 形式化](齐齐哈尔市旅游条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举建设项目的一般审批程序。属于条文列举范围的项目须符合旅游发展规划，审批前须书面征求旅游管理部门意见，并依有关规定审批。 -/
def tourismApprovalPrerequisites
    (conformsToPlan writtenConsultation beforeApproval applicableApprovalRulesMet : Bool) : Bool :=
  conformsToPlan && writtenConsultation && beforeApproval && applicableApprovalRulesMet

theorem priorWrittenConsultationRequired (beforeApproval rulesMet : Bool) :
    tourismApprovalPrerequisites true false beforeApproval rulesMet = false := by
  decide +revert

example : tourismApprovalPrerequisites true true true true = true := by decide
example : tourismApprovalPrerequisites true true false true = false := by decide
```

</details>

### [齐齐哈尔市梅里斯达斡尔族区条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5)

施行日 1998-08-18。

> 第一条　根据《中华人民共和国宪法》和《黑龙江省城市民族工作条例》，结合梅里斯达斡尔族区政治、经济、文化等情况和特点，制定本条例。

[第 1 条 · 制定依据及地方情况 · 查看 Lean 形式化](齐齐哈尔市梅里斯达斡尔族区条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据及地方情况。同时体现宪法、省条例依据及本区政治、经济、文化等情况和特点。 -/
def enactmentFactors (constitution provincialRule districtCharacteristics : Bool) : Bool :=
  constitution && provincialRule && districtCharacteristics

theorem enactmentFactorsTogether (constitution provincialRule districtCharacteristics : Bool) :
    enactmentFactors constitution provincialRule districtCharacteristics = true ↔ constitution = true ∧ provincialRule = true ∧ districtCharacteristics = true := by
  simp [enactmentFactors, Bool.and_eq_true, and_assoc]

example : enactmentFactors true true true = true := by decide
example : enactmentFactors true true false = false := by decide
```

</details>

> 第二条　梅里斯达斡尔族区是经国务院批准恢复的民族区，是由齐齐哈尔市管辖的市辖区。

[第 2 条 · 梅里斯达斡尔族区的法定地位 · 查看 Lean 形式化](齐齐哈尔市梅里斯达斡尔族区条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 梅里斯达斡尔族区的法定地位。经国务院批准恢复的民族区，由齐齐哈尔市管辖。 -/
def districtStatus (restoredAsEthnicDistrict : Bool) (approver municipality : String) : Bool :=
  restoredAsEthnicDistrict && approver == "国务院" && municipality == "齐齐哈尔市"

theorem districtStatusEstablished : districtStatus true "国务院" "齐齐哈尔市" = true := by decide

example : districtStatus true "国务院" "齐齐哈尔市" = true := by decide
example : districtStatus true "省人民政府" "齐齐哈尔市" = false := by decide
example : districtStatus true "国务院" "哈尔滨市" = false := by decide
```

</details>

> 第四条　梅里斯达斡尔族区国家机关保证宪法和法律在本地执行，积极完成市人民政府交给的各项任务。

[第 4 条 · 梅里斯达斡尔族区国家机关 · 查看 Lean 形式化](齐齐哈尔市梅里斯达斡尔族区条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 梅里斯达斡尔族区国家机关。保证宪法和法律在当地执行，积极完成市人民政府交给的各项任务。 -/
def districtDuties (enforceConstitution enforceLaws activelyCompleteCityTasks : Bool) : Bool :=
  enforceConstitution && enforceLaws && activelyCompleteCityTasks

theorem districtDutiesTogether (enforceConstitution enforceLaws activelyCompleteCityTasks : Bool) :
    districtDuties enforceConstitution enforceLaws activelyCompleteCityTasks = true ↔ enforceConstitution = true ∧ enforceLaws = true ∧ activelyCompleteCityTasks = true := by
  simp [districtDuties, Bool.and_eq_true, and_assoc]

example : districtDuties true true true = true := by decide
example : districtDuties true true false = false := by decide
```

</details>

> 第六条　梅里斯达斡尔族区各民族都有使用和发展本民族语言文字的自由，都有保持或者改革自己风俗习惯的自由。

[第 6 条 · 本区各民族 · 查看 Lean 形式化](齐齐哈尔市梅里斯达斡尔族区条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本区各民族。保障各民族使用和发展自己语言文字、保持或改革自己风俗习惯的自由。 -/
inductive CulturalAction where
  | useLanguage | developLanguage | retainCustom | reformCustom | other
  deriving DecidableEq

def culturalFreedom (action : CulturalAction) (actorGroup subjectGroup : Nat) : Bool :=
  (actorGroup == subjectGroup) && decide (action ≠ .other)

theorem ownLanguageDevelopmentProtected (group : Nat) :
    culturalFreedom .developLanguage group group = true := by
  simp [culturalFreedom]

example : culturalFreedom .reformCustom 2 2 = true := by decide
example : culturalFreedom .retainCustom 2 3 = false := by decide
```

</details>

> 第九条　梅里斯达斡尔族区人民代表大会代表中，各民族都应当有适当的名额，其中达斡尔族代表应占百分之二十以上。

[第 9 条 · 区人大代表民族名额 · 查看 Lean 形式化](齐齐哈尔市梅里斯达斡尔族区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区人大代表民族名额。代表总数须为正，达斡尔族代表占比至少为五分之一，且各民族名额适当。各民族名额是否适当作为输入。 -/
def congressComposition (total daur : Nat) (appropriateSeats : Bool) : Prop :=
  0 < total ∧ daur ≤ total ∧ total ≤ 5 * daur ∧ appropriateSeats = true

theorem congressDaurMinimum {total daur : Nat} {seats : Bool}
    (h : congressComposition total daur seats) : total ≤ 5 * daur :=
  h.2.2.1

example : congressComposition 20 4 true := by
  unfold congressComposition
  decide

example : ¬ congressComposition 21 4 true := by
  unfold congressComposition
  decide
```

</details>

> 第十条　梅里斯达斡尔族区人民代表大会常务委员会组成人员中，达斡尔族公民应当占百分之二十以上，其他少数民族也应有适当名额。区人大常务委员会中应当有达斡尔族公民担任主任或副主任。

[第 10 条 · 区人大常委会组成人员及领导职务 · 查看 Lean 形式化](齐齐哈尔市梅里斯达斡尔族区条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区人大常委会组成人员及领导职务。达斡尔族组成人员须占至少五分之一，其他少数民族名额须适当，且主任与副主任至少有一个职务由达斡尔族公民担任。副主任输入表示是否至少有一位达斡尔族公民。 -/
def standingCommitteeComposition (total daur : Nat)
    (otherSeatsAppropriate chairDaur anyDeputyDaur : Bool) : Prop :=
  0 < total ∧ daur ≤ total ∧ total ≤ 5 * daur ∧
    otherSeatsAppropriate = true ∧ (chairDaur = true ∨ anyDeputyDaur = true)

theorem deputyRequiredIfChairNonDaur {total daur : Nat}
    {seats deputy : Bool} (h : standingCommitteeComposition total daur seats false deputy) :
    deputy = true := by
  rcases h.2.2.2.2 with hChair | hDeputy
  · cases hChair
  · exact hDeputy

example : standingCommitteeComposition 15 3 true false true := by
  unfold standingCommitteeComposition
  decide

example : ¬ standingCommitteeComposition 15 3 true false false := by
  unfold standingCommitteeComposition
  decide
```

</details>

> 第十一条　梅里斯达斡尔族区人民政府区长由达斡尔族公民担任，副区长中至少有一名达斡尔族公民。政府组成人员应配备一定比例的达斡尔族和其他少数民族干部。

[第 11 条 · 区人民政府领导职务及组成人员 · 查看 Lean 形式化](齐齐哈尔市梅里斯达斡尔族区条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区人民政府领导职务及组成人员。区长须为达斡尔族，且至少有一名达斡尔族副区长。达斡尔族干部及其他少数民族干部所占比例是否符合规定分别作为输入。 -/
def governmentComposition (headDaur : Bool) (daurDeputyCount : Nat)
    (daurRatioMet otherMinorityRatioMet : Bool) : Prop :=
  headDaur = true ∧ 1 ≤ daurDeputyCount ∧
    daurRatioMet = true ∧ otherMinorityRatioMet = true

theorem noDaurDistrictDeputyFails : ¬ governmentComposition true 0 true true := by
  unfold governmentComposition
  decide

example : governmentComposition true 1 true true := by
  unfold governmentComposition
  decide

example : ¬ governmentComposition true 1 true false := by
  unfold governmentComposition
  decide
```

</details>

> 第十八条　梅里斯达斡尔族区的农业、牧业、渔业及其他重要产业所需生产资料的供应应列入计划，并给予优先安排，适当照顾。

[第 18 条 · 本区农业、牧业、渔业及其他重要产业所需生产资料 · 查看 Lean 形式化](齐齐哈尔市梅里斯达斡尔族区条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本区农业、牧业、渔业及其他重要产业所需生产资料。该类生产资料的供应须列入计划，并优先安排和适当照顾。 -/
inductive DistrictIndustry where
  | agriculture | animalHusbandry | fisheries | otherImportant | other

def supplyRuleApplies (industry : DistrictIndustry) (needed : Bool) : Bool :=
  match industry with
  | .other => false
  | _ => needed

def supplyArrangements (planned prioritized accommodated : Bool) : Bool :=
  planned && prioritized && accommodated

theorem importantIndustrySuppliesCovered :
    supplyRuleApplies .otherImportant true = true ∧
      supplyArrangements true true false = false := by decide

example : supplyRuleApplies .fisheries true = true ∧
    supplyArrangements true true true = true := by decide
example : supplyRuleApplies .other true = false := by decide
example : supplyRuleApplies .agriculture false = false := by decide
```

</details>

> 第二十三条　梅里斯达斡尔族区国家机关和事业单位的人员经费标准应高于其他市辖区。

[第 23 条 · 本区国家机关和事业单位人员经费标准 · 查看 Lean 形式化](齐齐哈尔市梅里斯达斡尔族区条例.lean#L176)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本区国家机关和事业单位人员经费标准。标准须严格高于其他市辖区的标准。 -/
def fundingStandardHigher (districtStandard otherDistrictStandard : Nat) : Bool :=
  decide (otherDistrictStandard < districtStandard)

theorem equalFundingFails (standard : Nat) :
    fundingStandardHigher standard standard = false := by
  simp [fundingStandardHigher]

example : fundingStandardHigher 101 100 = true := by decide
example : fundingStandardHigher 100 100 = false := by decide
```

</details>

### [齐齐哈尔市残疾人保障条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9)

索引公布日 2019-12-21，施行日 2020-03-01。

> 第二十六条　国家机关、事业单位、国有以及国有控股企业应当带头安置残疾人就业，对具备正常履职身体条件的残疾人，在同等条件下优先录用。
> 文化生活

[第 26 条 · 条文所列单位的残疾人优先录用 · 查看 Lean 形式化](齐齐哈尔市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列单位的残疾人优先录用。国家机关、事业单位、国有企业和国有控股企业对具备正常履职身体条件的残疾人，在同等条件下优先录用。 -/
inductive HiringEntity where
  | stateAgency | publicInstitution | stateOwned | stateControlled | other

def hiringPreference (entity : HiringEntity)
    (disabled canPerformDuties equalConditions : Bool) : Bool :=
  match entity with
  | .other => false
  | _ => disabled && canPerformDuties && equalConditions

theorem unequalConditionsDoNotTriggerPreference (entity : HiringEntity) :
    hiringPreference entity true true false = false := by
  cases entity <;> rfl

example : hiringPreference .stateControlled true true true = true := by decide
example : hiringPreference .publicInstitution true false true = false := by decide
```

</details>

> 第三十一条　残疾人可以免费进入政府举办的博物馆、图书馆、纪念馆、科技馆、美术馆、展览馆、体育场（馆）、文化馆（室、中心）、科技活动中心、公园、动物园、植物园、旅游风景区等场所，盲人、重度肢体残疾人，给予其一名陪护人员门票半价优惠。
> 残疾人乘坐政府举办的旅游风景区交通工具享受半价优惠。
> 鼓励非政府举办的旅游风景区和公共活动场所为残疾人减免相关费用。
> 社会保障

[第 31 条 · 政府举办的所列场所的陪护门票优惠 · 查看 Lean 形式化](齐齐哈尔市残疾人保障条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府举办的所列场所的陪护门票优惠。陪护门票半价优惠适用于盲人或者重度肢体残疾人的一名陪护人员。 -/
def companionHalfPrice (governmentListedVenue blind severePhysicalDisability : Bool)
    (companionNumber : Nat) : Bool :=
  governmentListedVenue && (blind || severePhysicalDisability) && decide (companionNumber = 1)

theorem secondCompanionOutsideHalfPriceAllowance (blind severePhysicalDisability : Bool) :
    companionHalfPrice true blind severePhysicalDisability 2 = false := by
  cases blind <;> cases severePhysicalDisability <;> rfl

example : companionHalfPrice true false true 1 = true := by decide
example : companionHalfPrice false true false 1 = false := by decide
```

</details>

### [齐齐哈尔市殡葬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e)

国家库快照版本 4028abcc6127779301612879308a368e。

> 第七条　无人认领的遗体，由公安机关确认身份或者办理相关手续后，通知当地民政部门运送。
> 患传染病死亡者和高度腐烂的遗体，按照有关规定处理后，应当及时火化。

[第 7 条 · 第一款，无人认领遗体的通知程序 · 查看 Lean 形式化](齐齐哈尔市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，无人认领遗体的通知程序。无人认领且公安机关已经确认身份或办理相关手续时，由公安机关通知当地民政部门运送。 -/
def notifyLocalCivilAffairs (unclaimed identityConfirmed proceduresHandled : Bool) : Bool :=
  unclaimed && (identityConfirmed || proceduresHandled)
theorem notifyAfterProcedures (identityConfirmed : Bool) :
    notifyLocalCivilAffairs true identityConfirmed true = true := by
  cases identityConfirmed <;> rfl
example : notifyLocalCivilAffairs true true false = true := rfl
example : notifyLocalCivilAffairs true false false = false := rfl
example : notifyLocalCivilAffairs false true false = false := rfl
```

</details>

### [齐齐哈尔市违法建设治理条例](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc)

索引公布日 2023-12-27，施行日 2024-02-01。

> 第三条　本条例所称违法建设，包括违反城乡规划管理法律、法规的下列情形：
> （一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；
> （二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；
> （三）未经批准进行临时建设，未按照批准内容进行临时建设或者临时建设超过批准期限不拆除的；
> （四）城乡规划管理法律、法规规定的其他情形。
> 已建成的建筑物、构筑物、设施等，是否属于违法建设，依照建设当时施行的法律、法规和规划予以认定。

[第 3 条 · 前三项许可和临时建设情形 · 查看 Lean 形式化](齐齐哈尔市违法建设治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前三项许可和临时建设情形。建设工程或乡村建设缺少相应许可或不按许可建设，临时建设未经批准、违反批准内容或逾期未拆除，均落入列举情形。 -/
def listedIllegalConstruction (urban rural temporary approved conforms overdueUndemolished : Bool) : Bool :=
  ((urban || rural) && (!approved || !conforms)) ||
    (temporary && (!approved || !conforms || overdueUndemolished))

theorem expiredTemporaryConstructionQualifies :
    listedIllegalConstruction false false true true true true = true := by decide

example : listedIllegalConstruction true false false false false false = true := by decide
example : listedIllegalConstruction false true false true true false = false := by decide
```

</details>

> 第六条　市人民政府负责领导、组织全市违法建设的治理工作，并组织实施本条例。
> 县（市）区人民政府是所辖行政区域违法建设治理工作的责任主体，负责制定违法建设治理规划，组织、协调有关部门开展违法建设治理工作。
> 城市管理行政主管部门、城乡规划行政主管部门和乡镇人民政府（以下统称违法建设治理机关）负责所辖行政区域违法建设治理工作。街道办事处依法承接违法建设治理相关事权的，按照有关规定执行。
> 住房和城乡建设、市场监督管理、应急管理、公安、卫生健康等有关部门，按照各自职责做好违法建设治理相关工作。

[第 6 条 · 市政府与县级政府的职责分工 · 查看 Lean 形式化](齐齐哈尔市违法建设治理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府与县级政府的职责分工。市政府领导和组织全市治理并组织实施条例，县（市）区政府制定辖区治理规划并组织协调有关部门。 -/
inductive GovernmentLevel where
  | city | county

inductive GovernanceDuty where
  | leadCitywide | implementOrdinance | planLocal | coordinateLocal

def hasGovernanceDuty : GovernmentLevel → GovernanceDuty → Bool
  | .city, .leadCitywide | .city, .implementOrdinance => true
  | .county, .planLocal | .county, .coordinateLocal => true
  | _, _ => false

theorem countyGovernmentPlansLocalGovernance :
    hasGovernanceDuty .county .planLocal = true := by decide

example : hasGovernanceDuty .city .implementOrdinance = true := by decide
example : hasGovernanceDuty .county .leadCitywide = false := by decide
```

</details>

> 第十四条　对于正在进行的违法建设，城市管理行政主管部门、城乡规划行政主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地县（市）区人民政府可以责成有关部门履行法定程序后采取查封施工现场、强制拆除等措施。

[第 14 条 · 所在地县级政府责成采取措施的程序前提 · 查看 Lean 形式化](齐齐哈尔市违法建设治理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所在地县级政府责成采取措施的程序前提。正在进行的违法建设须有主管部门的责令停止或限期拆除决定，且当事人继续建设或逾期未拆除；有关部门采取措施前须履行法定程序。 -/
def enforcementPrerequisites
    (ongoing illegal stopOrder stillBuilding removalOrder overdue procedureComplete : Bool) : Bool :=
  ongoing && illegal && ((stopOrder && stillBuilding) || (removalOrder && overdue)) &&
    procedureComplete

theorem statutoryProcedureRequired (ongoing illegal stopOrder stillBuilding removalOrder overdue : Bool) :
    enforcementPrerequisites ongoing illegal stopOrder stillBuilding removalOrder overdue false = false := by
  simp [enforcementPrerequisites]

example : enforcementPrerequisites true true true true false false true = true := by decide
example : enforcementPrerequisites true true true false true false true = false := by decide
```

</details>

### [齐齐哈尔市限制养犬规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08)

施行日 1996-06-01。

> 第八条　无论重点限养区和一般限养区，居住楼房的公民只准饲养小型观赏犬，禁止饲养其它犬。居住平房的公民，除可饲养小型观赏犬外，经批准允许饲养其它犬。
> 公民养犬，应持所在地居民委员会证明，到住地公安派出所申请，报县（市）、区限制养犬工作办公室审核批准。
> 外国人申请养犬，由市限制养犬工作办公室审核批准。

[第 8 条 · 限养区内公民普通养犬的申请路径，另列外国人审批权限 · 查看 Lean 形式化](齐齐哈尔市限制养犬规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限养区内公民普通养犬的申请路径，另列外国人审批权限。公民持所在地居民委员会证明向住地公安派出所申请，由县（市）、区限养办审核批准。外国人的申请由市限养办审核批准。 -/
inductive DogApprovalOffice where
  | countyOrDistrict | municipal

def dogApplicationRouteMet (foreign residentCommitteeProof localStationApplication approved : Bool)
    (office : DogApprovalOffice) : Bool :=
  match foreign, office with
  | true, .municipal => approved
  | false, .countyOrDistrict => residentCommitteeProof && localStationApplication && approved
  | _, _ => false

theorem foreignApplicationNeedsMunicipalOffice (proofFiled localApplication approved : Bool) :
    dogApplicationRouteMet true proofFiled localApplication approved .countyOrDistrict = false := rfl

example : dogApplicationRouteMet false true true true .countyOrDistrict = true := by decide
example : dogApplicationRouteMet false false true true .countyOrDistrict = false := by decide
example : dogApplicationRouteMet true false false true .municipal = true := by decide
```

</details>

> 第十条　经批准养犬的单位和公民，必须携犬及批准养犬手续到当地畜牧兽医站进行犬的防疫检查，注射犬用疫苗，领取畜牧兽医部门核发的犬类免疫证，并到市、县（市）、区限制养犬工作办公室登记注册，领取养犬许可证和犬牌。
> 养犬许可证每年注册一次。

[第 10 条 · 经批准养犬者登记事项 · 查看 Lean 形式化](齐齐哈尔市限制养犬规定.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准养犬者登记事项。经批准者向市县区限养犬办公室办理登记领取许可证犬牌，许可证每年注册一次 -/
def dogOwnershipAnnualRegistration (approvedKeeper annualRegistration registeredWithResponsibleOffice : Bool) : Bool :=
  approvedKeeper && annualRegistration && registeredWithResponsibleOffice

theorem dogOwnershipAnnualRegistrationBoundary :
    dogOwnershipAnnualRegistration true true true = true ∧ dogOwnershipAnnualRegistration true true false = false := by decide

example : dogOwnershipAnnualRegistration true true true = true := by decide
example : dogOwnershipAnnualRegistration true true false = false := by decide
```

</details>

> 第二十三条　限制养犬工作办公室收取的登记注册费一律上交市、县财政部门，作为限制养犬管理工作的费用。

[第 23 条 · 登记注册费用的上交及用途 · 查看 Lean 形式化](齐齐哈尔市限制养犬规定.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记注册费用的上交及用途。限养犬办公室收取的登记注册费须上交市县财政且用于限养犬管理 -/
def dogRegistrationFeeAllocation (registrationFee transferredToMunicipalOrCountyFinance restrictedManagementUse : Bool) : Bool :=
  registrationFee && transferredToMunicipalOrCountyFinance && restrictedManagementUse

theorem dogRegistrationFeeAllocationBoundary :
    dogRegistrationFeeAllocation true true true = true ∧ dogRegistrationFeeAllocation true true false = false := by decide

example : dogRegistrationFeeAllocation true true true = true := by decide
example : dogRegistrationFeeAllocation true true false = false := by decide
```

</details>

> 第二十五条　本规定限养的犬类不包括军犬、警犬。

[第 25 条 · 军警犬的限养范围排除 · 查看 Lean 形式化](齐齐哈尔市限制养犬规定.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军警犬的限养范围排除。军犬警犬不纳入本规定限养的犬类 -/
def workingDogExceptions (dog militaryWorkingDog policeWorkingDog : Bool) : Bool :=
  dog && (militaryWorkingDog || policeWorkingDog)

theorem workingDogExceptionsBoundary :
    workingDogExceptions true true true = true ∧ workingDogExceptions false true true = false := by decide

example : workingDogExceptions true true true = true := by decide
example : workingDogExceptions false true true = false := by decide
```

</details>

### [齐齐哈尔市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470)

索引公布日 2026-05-15。

> 第二十五条　本条例自2026年7月1日起施行。

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [齐齐哈尔市中小学校用地保护条例](原文/齐齐哈尔市中小学校用地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [6](齐齐哈尔市中小学校用地保护条例.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 10 条 · 禁止](行为规范001.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L28) · [第 12 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 14 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 15 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 16 条 · 限期指令核对](条文补录2601.lean#L12) · [第 17 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 18 条 · 何时开始施行](条文补录14202.lean#L14) |
| [齐齐哈尔市人民代表大会及其常务委员会立法条例](原文/齐齐哈尔市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [10](齐齐哈尔市人民代表大会及其常务委员会立法条例.lean#L11) · [11](齐齐哈尔市人民代表大会及其常务委员会立法条例.lean#L27) · [第 12 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 14 条 · 主体许可行为](条文补录901.lean#L12) · [15](齐齐哈尔市人民代表大会及其常务委员会立法条例.lean#L43) · [第 16 条 · 直接负责事项](条文补录801.lean#L26) · [第 17 条 · 可选承办与办理环节](条文补录6501.lean#L10) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L13) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 28 条 · 主体许可行为](条文补录901.lean#L25) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 34 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L41) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 37 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 38 条 · 数量下限](条文补录101.lean#L26) · [第 39 条 · 阶段义务](条文补录501.lean#L15) · [第 40 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 41 条 · 可选决策程序](条文补录3101.lean#L26) · [第 42 条 · 过半数](条文补录101.lean#L38) · [第 43 条 · 条件义务](条文补录401.lean#L54) · [第 44 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 46 条 · 阶段义务](条文补录501.lean#L28) · [第 47 条 · 期限余量](数值规则.lean#L11) · [第 48 条 · 报告报送要求](条文补录2401.lean#L11) · [第 49 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 50 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 51 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 52 条 · 何时开始施行](条文补录14202.lean#L28) |
| [齐齐哈尔市人民代表大会常务委员会议事规则](原文/齐齐哈尔市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [4](齐齐哈尔市人民代表大会常务委员会议事规则.lean#L78) · [第 5 条 · 办理程度核对](条文补录2501.lean#L13) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 7 条 · 过半数](条文补录101.lean#L53) · [第 8 条 · 决定审批主体](条文补录2201.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L26) · [第 10 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 11 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 12 条 · 及时办理](条文补录1201.lean#L13) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 14 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 15 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [17](齐齐哈尔市人民代表大会常务委员会议事规则.lean#L11) · [第 18 条 · 可选办理方式](条文补录3101.lean#L68) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 20 条 · 附件内容核对](条文补录3001.lean#L12) · [第 21 条 · 按项核对审议与决定事项](条文补录9301.lean#L12) · [22](齐齐哈尔市人民代表大会常务委员会议事规则.lean#L40) · [第 23 条 · 可选委托记录](条文补录9901.lean#L12) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 25 条 · 期限余量](数值规则.lean#L26) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 27 条 · 义务](行为规范001.lean#L30) · [第 28 条 · 及时办理](条文补录1201.lean#L26) · [第 29 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 30 条 · 报告报送要求](条文补录2401.lean#L24) · [第 31 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 32 条 · 可选行为记录](条文补录9901.lean#L31) · [第 33 条 · 过半数](条文补录101.lean#L66) · [第 34 条 · 及时办理](条文补录1201.lean#L39) · [第 35 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 37 条 · 何时开始施行](条文补录14202.lean#L42) |
| [齐齐哈尔市住宅物业管理条例](原文/齐齐哈尔市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [5](齐齐哈尔市住宅物业管理条例.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L37) · [第 8 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 9 条 · 鼓励事项](条文补录1501.lean#L26) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 11 条 · 日数余量](条文补录001.lean#L14) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 13 条 · 期限余量](数值规则.lean#L40) · [第 14 条 · 日数余量](条文补录001.lean#L28) · [第 15 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 16 条 · 分句条件义务](条文补录601.lean#L14) · [第 17 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 18 条 · 日数余量](条文补录001.lean#L42) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 22 条 · 及时办理](条文补录1201.lean#L65) · [23](齐齐哈尔市住宅物业管理条例.lean#L37) · [第 24 条 · 义务](行为规范001.lean#L41) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 26 条 · 并列原则核对](条文补录1401.lean#L13) · [第 27 条 · 分句条件义务](条文补录601.lean#L27) · [第 28 条 · 罚款区间](条文补录001.lean#L57) · [第 29 条 · 罚款区间](条文补录001.lean#L70) · [第 30 条 · 罚款区间](条文补录001.lean#L83) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [33](齐齐哈尔市住宅物业管理条例.lean#L52) |
| [齐齐哈尔市再生资源回收利用管理条例](原文/齐齐哈尔市再生资源回收利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L48) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L52) · [8](齐齐哈尔市再生资源回收利用管理条例.lean#L11) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 10 条 · 规划方案核对](条文补录1401.lean#L26) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 12 条 · 期限余量](数值规则.lean#L54) · [第 13 条 · 分项义务](条文补录301.lean#L30) · [14](齐齐哈尔市再生资源回收利用管理条例.lean#L54) · [第 15 条 · 规定要求核对](条文补录1401.lean#L39) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [17](齐齐哈尔市再生资源回收利用管理条例.lean#L75) · [18](齐齐哈尔市再生资源回收利用管理条例.lean#L28) · [第 19 条 · 义务](行为规范001.lean#L56) · [第 20 条 · 分项义务](条文补录301.lean#L52) · [第 21 条 · 鼓励事项](条文补录1501.lean#L40) · [第 22 条 · 日数余量](条文补录001.lean#L96) · [第 23 条 · 规定要求核对](条文补录1401.lean#L52) · [第 24 条 · 分句条件义务](条文补录601.lean#L40) · [第 25 条 · 义务](行为规范001.lean#L60) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 27 条 · 义务](行为规范001.lean#L64) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 29 条 · 罚款区间](条文补录001.lean#L109) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 31 条 · 并列行为核对](条文补录2301.lean#L12) · [第 32 条 · 条件许可行为](条文补录901.lean#L38) · [第 33 条 · 处分对象及认定核对](条文补录14802.lean#L11) · [第 34 条 · 何时开始施行](条文补录14202.lean#L56) |
| [齐齐哈尔市农业技术推广条例](原文/齐齐哈尔市农业技术推广条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 分项义务](条文补录301.lean#L74) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 7 条 · 义务](行为规范001.lean#L71) · [第 8 条 · 列举条件择一核对](条文补录4201.lean#L11) · [9](齐齐哈尔市农业技术推广条例.lean#L59) · [第 10 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 11 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 12 条 · 加强工作](条文补录1701.lean#L12) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [15](齐齐哈尔市农业技术推广条例.lean#L73) · [第 16 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 17 条 · 义务](行为规范001.lean#L75) · [第 18 条 · 义务](行为规范001.lean#L79) · [第 19 条 · 数量下限](条文补录101.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L83) · [第 21 条 · 鼓励事项](条文补录1501.lean#L68) · [22](齐齐哈尔市农业技术推广条例.lean#L11) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 24 条 · 许可条件与方式](条文补录2101.lean#L77) · [第 25 条 · 组织活动](条文补录1701.lean#L25) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 27 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L87) · [第 29 条 · 机构身份与应办事项记录](条文补录15001.lean#L10) · [第 30 条 · 义务](行为规范001.lean#L91) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L27) · [35](齐齐哈尔市农业技术推广条例.lean#L34) · [第 36 条 · 办理程度核对](条文补录2501.lean#L26) · [第 37 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 38 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 39 条 · 何时开始施行](条文补录001.lean#L124) |
| [齐齐哈尔市历史街区历史建筑保护条例](原文/齐齐哈尔市历史街区历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 鼓励事项](条文补录1501.lean#L82) · [第 9 条 · 周期办理](条文补录1201.lean#L78) · [第 10 条 · 义务](行为规范001.lean#L98) · [第 11 条 · 办理管理主体](条文补录2201.lean#L25) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 14 条 · 可选行为记录](条文补录9901.lean#L50) · [第 15 条 · 列举条件择一核对](条文补录4201.lean#L25) · [第 16 条 · 分句条件义务](条文补录601.lean#L53) · [第 17 条 · 义务](行为规范001.lean#L102) · [第 18 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 19 条 · 办理程度核对](条文补录2501.lean#L39) · [第 20 条 · 层级履行核对](条文补录4701.lean#L28) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [22](齐齐哈尔市历史街区历史建筑保护条例.lean#L52) · [第 23 条 · 条件义务](条文补录401.lean#L80) · [第 24 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 26 条 · 阶段义务](条文补录501.lean#L54) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 28 条 · 制定编制主体](条文补录2201.lean#L38) · [第 29 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 30 条 · 工作日数余量](条文补录001.lean#L137) · [31](齐齐哈尔市历史街区历史建筑保护条例.lean#L11) · [第 32 条 · 及时办理](条文补录1201.lean#L91) · [33](齐齐哈尔市历史街区历史建筑保护条例.lean#L67) · [第 34 条 · 决定审批主体](条文补录2201.lean#L51) · [第 35 条 · 日数余量](条文补录001.lean#L151) · [第 36 条 · 分项义务](条文补录301.lean#L95) · [第 37 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 39 条 · 清单义务适用](条文补录2001.lean#L13) · [第 40 条 · 期限余量](数值规则.lean#L67) · [第 41 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 42 条 · 分项禁止](条文补录301.lean#L114) · [第 43 条 · 分句条件义务](条文补录601.lean#L66) · [第 44 条 · 普遍禁止](条文补录701.lean#L14) · [45](齐齐哈尔市历史街区历史建筑保护条例.lean#L26) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 47 条 · 罚款区间](条文补录001.lean#L164) · [第 48 条 · 罚款区间](条文补录001.lean#L182) · [第 49 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 50 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [51](齐齐哈尔市历史街区历史建筑保护条例.lean#L81) · [52](齐齐哈尔市历史街区历史建筑保护条例.lean#L95) · [第 53 条 · 何时开始施行](条文补录14202.lean#L70) |
| [齐齐哈尔市城乡规划条例](原文/齐齐哈尔市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 制定编制主体](条文补录2201.lean#L64) · [第 6 条 · 义务](行为规范001.lean#L109) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 决定审批主体](条文补录2201.lean#L77) · [第 9 条 · 必经手续要求](条文补录3501.lean#L27) · [第 10 条 · 决定审批主体](条文补录2201.lean#L90) · [第 11 条 · 规定要求核对](条文补录1401.lean#L78) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 14 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 15 条 · 征求职责核对](条文补录2801.lean#L65) · [第 16 条 · 阶段义务](条文补录501.lean#L67) · [第 17 条 · 数量下限](条文补录101.lean#L91) · [第 18 条 · 期限余量](数值规则.lean#L80) · [第 19 条 · 规定要求核对](条文补录1401.lean#L91) · [第 20 条 · 周期办理](条文补录1201.lean#L104) · [第 21 条 · 条件义务](条文补录401.lean#L93) · [第 22 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 23 条 · 列举情形之一](条文补录301.lean#L134) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 25 条 · 办理程度核对](条文补录2501.lean#L52) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 27 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 28 条 · 规划方案核对](条文补录1401.lean#L104) · [第 29 条 · 分句条件义务](条文补录601.lean#L79) · [第 30 条 · 义务](行为规范001.lean#L113) · [第 31 条 · 规划方案核对](条文补录1401.lean#L117) · [第 32 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 33 条 · 清单义务适用](条文补录2001.lean#L27) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 35 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 36 条 · 制定编制主体](条文补录2201.lean#L103) · [第 37 条 · 条件义务](条文补录401.lean#L106) · [38](齐齐哈尔市城乡规划条例.lean#L11) · [第 39 条 · 可选行为记录](条文补录9901.lean#L69) · [第 40 条 · 数量上限](条文补录101.lean#L104) · [第 41 条 · 条件禁止](条文补录401.lean#L119) · [第 42 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 43 条 · 数量上限](条文补录101.lean#L116) · [第 44 条 · 阶段义务](条文补录501.lean#L80) · [第 45 条 · 义务](行为规范001.lean#L117) · [第 46 条 · 义务](行为规范001.lean#L121) · [第 47 条 · 逐项可选行为核对](条文补录7901.lean#L12) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 49 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 50 条 · 及时办理](条文补录1201.lean#L117) · [第 51 条 · 任一情形](条文补录001.lean#L198) · [第 52 条 · 限期指令核对](条文补录2601.lean#L26) · [第 53 条 · 限期指令核对](条文补录2601.lean#L40) · [第 54 条 · 限期指令核对](条文补录2601.lean#L54) · [第 55 条 · 责令事项核对](条文补录2601.lean#L68) · [第 56 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 57 条 · 罚款区间](条文补录001.lean#L218) · [第 58 条 · 罚款区间](条文补录001.lean#L232) · [第 59 条 · 数量下限](条文补录101.lean#L127) · [第 60 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 61 条 · 何时开始施行](条文补录14202.lean#L84) |
| [齐齐哈尔市城市供水用水管理条例](原文/齐齐哈尔市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L128) · [第 6 条 · 相邻行为分别核对权利与权利](条文补录17701.lean#L12) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 9 条 · 普遍禁止](条文补录701.lean#L27) · [第 10 条 · 并列两项任务](条文补录1101.lean#L13) · [第 11 条 · 鼓励事项](条文补录1501.lean#L96) · [第 12 条 · 条件义务](条文补录401.lean#L132) · [第 13 条 · 分句条件义务](条文补录601.lean#L92) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L132) · [第 16 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [第 18 条 · 及时办理](条文补录1201.lean#L130) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 22 条 · 条件许可行为](条文补录901.lean#L51) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L130) · [24](齐齐哈尔市城市供水用水管理条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L136) · [第 26 条 · 义务](行为规范001.lean#L140) · [第 27 条 · 义务](行为规范001.lean#L144) · [第 28 条 · 义务](行为规范001.lean#L148) · [第 29 条 · 提前量](条文补录101.lean#L140) · [第 30 条 · 按时办理](条文补录1201.lean#L143) · [第 31 条 · 义务](行为规范001.lean#L152) · [第 32 条 · 禁止行为](条文补录001.lean#L247) · [第 33 条 · 数量下限](条文补录101.lean#L153) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 35 条 · 义务](行为规范001.lean#L156) · [第 36 条 · 罚款区间](数值规则.lean#L94) · [第 37 条 · 罚款区间](条文补录001.lean#L268) · [第 38 条 · 罚款区间](条文补录001.lean#L281) · [第 39 条 · 罚款区间](条文补录001.lean#L294) · [第 40 条 · 罚款区间](条文补录001.lean#L307) · [第 41 条 · 责令事项及前提核对](条文补录14802.lean#L29) · [第 42 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 43 条 · 何时开始施行](条文补录14202.lean#L98) |
| [齐齐哈尔市城市供热管理规定](原文/齐齐哈尔市城市供热管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [3](齐齐哈尔市城市供热管理规定.lean#L60) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 标准规范核对](条文补录1401.lean#L130) · [第 6 条 · 指定主体实际经办的核对](条文补录14204.lean#L10) · [第 7 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 10 条 · 办理管理主体](条文补录2201.lean#L116) · [11](齐齐哈尔市城市供热管理规定.lean#L75) · [12](齐齐哈尔市城市供热管理规定.lean#L11) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 14 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 15 条 · 任一情形](条文补录001.lean#L320) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [18](齐齐哈尔市城市供热管理规定.lean#L94) · [19](齐齐哈尔市城市供热管理规定.lean#L33) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 21 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 22 条 · 罚款区间](数值规则.lean#L107) · [第 23 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 24 条 · 何时开始施行](条文补录14202.lean#L112) |
| [齐齐哈尔市城市道路管理条例](原文/齐齐哈尔市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L146) · [第 5 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L182) · [第 7 条 · 正向行为及其限定核对](条文补录14806.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L186) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 10 条 · 条件义务](条文补录401.lean#L158) · [第 11 条 · 协调关系核对](条文补录2701.lean#L38) · [第 12 条 · 可选行为记录](条文补录9901.lean#L88) · [第 13 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [第 14 条 · 义务](行为规范001.lean#L190) · [第 15 条 · 办理管理主体](条文补录2201.lean#L142) · [第 16 条 · 及时办理](条文补录1201.lean#L156) · [第 17 条 · 条件许可行为](条文补录901.lean#L64) · [第 18 条 · 主语或事项与履行记录](条文补录14803.lean#L12) · [第 19 条 · 禁止](行为规范001.lean#L194) · [第 20 条 · 分句条件义务](条文补录601.lean#L144) · [第 21 条 · 任一情形](条文补录001.lean#L382) · [第 22 条 · 数量上限](条文补录101.lean#L206) · [第 23 条 · 分句条件义务](条文补录601.lean#L157) · [第 24 条 · 分句条件义务](条文补录601.lean#L170) · [25](齐齐哈尔市城市道路管理条例.lean#L11) · [第 26 条 · 分句条件义务](条文补录601.lean#L183) · [27](齐齐哈尔市城市道路管理条例.lean#L27) · [第 28 条 · 禁止行为](条文补录001.lean#L405) · [第 29 条 · 普遍禁止](条文补录701.lean#L40) · [第 30 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 33 条 · 数量上限](条文补录101.lean#L217) · [第 34 条 · 条件义务](条文补录401.lean#L171) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 36 条 · 义务](行为规范001.lean#L198) · [第 37 条 · 明示并列义务同案核对](条文补录14804.lean#L11) · [第 38 条 · 罚款区间](数值规则.lean#L123) · [第 39 条 · 罚款区间](条文补录001.lean#L423) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 41 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 42 条 · 何时开始施行](条文补录14202.lean#L129) |
| [齐齐哈尔市市容和环境卫生管理条例](原文/齐齐哈尔市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L186) · [3](齐齐哈尔市市容和环境卫生管理条例.lean#L46) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L228) · [第 7 条 · 义务](行为规范001.lean#L232) · [第 8 条 · 标准规范核对](条文补录1401.lean#L169) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 11 条 · 制定编制主体](条文补录2201.lean#L155) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 13 条 · 普遍禁止](条文补录701.lean#L66) · [第 14 条 · 普遍禁止](条文补录701.lean#L79) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 16 条 · 及时办理](条文补录1201.lean#L182) · [第 17 条 · 禁止](行为规范001.lean#L236) · [第 18 条 · 义务与禁止](条文补录601.lean#L235) · [第 19 条 · 两项禁止](条文补录601.lean#L248) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 21 条 · 义务](行为规范001.lean#L240) · [第 22 条 · 义务](行为规范001.lean#L244) · [23](齐齐哈尔市市容和环境卫生管理条例.lean#L11) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 25 条 · 义务](行为规范001.lean#L248) · [第 26 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 28 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 30 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 31 条 · 条件许可行为](条文补录901.lean#L77) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 35 条 · 罚款区间](数值规则.lean#L152) · [第 36 条 · 罚款区间](条文补录001.lean#L486) · [第 37 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 38 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 39 条 · 可选参照与事项核对](条文补录8501.lean#L109) · [第 40 条 · 何时开始施行](条文补录14202.lean#L143) |
| [齐齐哈尔市文明行为促进条例](原文/齐齐哈尔市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a) | 21 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L202) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 11 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 12 条 · 清单义务适用](条文补录2001.lean#L41) · [13](齐齐哈尔市文明行为促进条例.lean#L11) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [第 17 条 · 办理程度核对](条文补录2501.lean#L65) · [第 18 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 19 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 20 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 21 条 · 何时开始施行](条文补录001.lean#L499) |
| [齐齐哈尔市旅游条例](原文/齐齐哈尔市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 3 条 · 各级职责](条文补录701.lean#L105) · [4](齐齐哈尔市旅游条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L255) · [第 6 条 · 规划方案核对](条文补录1401.lean#L182) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [第 8 条 · 义务](行为规范001.lean#L259) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 普遍禁止](条文补录701.lean#L118) · [11](齐齐哈尔市旅游条例.lean#L29) · [第 12 条 · 义务](行为规范001.lean#L263) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L106) · [第 14 条 · 义务](行为规范001.lean#L267) · [第 15 条 · 义务](行为规范001.lean#L271) · [第 16 条 · 义务](行为规范001.lean#L275) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 19 条 · 任一情形](条文补录001.lean#L512) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 21 条 · 任一情形](条文补录001.lean#L530) · [第 22 条 · 分句条件义务](条文补录601.lean#L261) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 24 条 · 罚款区间](数值规则.lean#L165) · [第 25 条 · 何时开始施行](条文补录14202.lean#L157) |
| [齐齐哈尔市梅里斯达斡尔族区条例](原文/齐齐哈尔市梅里斯达斡尔族区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5) | 35 | [1](齐齐哈尔市梅里斯达斡尔族区条例.lean#L88) · [2](齐齐哈尔市梅里斯达斡尔族区条例.lean#L103) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [4](齐齐哈尔市梅里斯达斡尔族区条例.lean#L117) · [第 5 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [6](齐齐哈尔市梅里斯达斡尔族区条例.lean#L132) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L27) · [9](齐齐哈尔市梅里斯达斡尔族区条例.lean#L11) · [10](齐齐哈尔市梅里斯达斡尔族区条例.lean#L31) · [11](齐齐哈尔市梅里斯达斡尔族区条例.lean#L56) · [第 12 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 14 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 15 条 · 为字限定与同案行为核对](条文补录8101.lean#L26) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L42) · [18](齐齐哈尔市梅里斯达斡尔族区条例.lean#L151) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 22 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [23](齐齐哈尔市梅里斯达斡尔族区条例.lean#L176) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 25 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 27 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 29 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 31 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 32 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 33 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 35 条 · 何时开始施行](条文补录18101.lean#L14) |
| [齐齐哈尔市残疾人保障条例](原文/齐齐哈尔市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L255) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 4 条 · 义务](行为规范001.lean#L289) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 鼓励事项](条文补录1501.lean#L138) · [第 7 条 · 适用语境与履行义务](条文补录14807.lean#L11) · [第 8 条 · 结合特定情况办理](条文补录1801.lean#L51) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 11 条 · 义务](行为规范001.lean#L293) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 13 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L30) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 15 条 · 义务](行为规范001.lean#L297) · [第 16 条 · 转引依据与办理记录](条文补录14805.lean#L10) · [第 17 条 · 义务](行为规范001.lean#L301) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 19 条 · 条件义务](条文补录401.lean#L210) · [第 20 条 · 逐年办理](条文补录1201.lean#L221) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 22 条 · 义务](行为规范001.lean#L305) · [第 23 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L48) · [第 24 条 · 义务](行为规范001.lean#L309) · [第 25 条 · 义务](行为规范001.lean#L313) · [26](齐齐哈尔市残疾人保障条例.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L317) · [第 28 条 · 周期办理](条文补录1201.lean#L234) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L221) · [31](齐齐哈尔市残疾人保障条例.lean#L33) · [第 32 条 · 义务](行为规范001.lean#L321) · [第 33 条 · 义务](行为规范001.lean#L325) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 35 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 36 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L43) · [第 37 条 · 适用语境与履行义务](条文补录14807.lean#L28) · [第 38 条 · 义务](行为规范001.lean#L329) · [第 39 条 · 并列行为核对](条文补录2301.lean#L68) · [第 40 条 · 并列行为核对](条文补录2301.lean#L82) · [第 41 条 · 并列义务](条文补录401.lean#L223) · [第 42 条 · 对字限定与同案行为核对](条文补录14801.lean#L11) · [第 43 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 44 条 · 何时开始施行](条文补录001.lean#L561) |
| [齐齐哈尔市殡葬管理条例](原文/齐齐哈尔市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L271) · [第 3 条 · 直接负责事项](条文补录801.lean#L221) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 5 条 · 同句分段核对义务与禁止](条文补录13001.lean#L30) · [第 6 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [7](齐齐哈尔市殡葬管理条例.lean#L11) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 9 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 10 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 11 条 · 条件义务](条文补录401.lean#L236) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 14 条 · 并列行为核对](条文补录2301.lean#L96) · [第 15 条 · 分项义务](条文补录301.lean#L287) · [第 16 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 17 条 · 制定编制主体](条文补录2201.lean#L168) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L119) · [第 19 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 22 条 · 罚款区间](数值规则.lean#L178) · [第 23 条 · 罚款区间](条文补录001.lean#L574) · [第 24 条 · 罚款上限](条文补录101.lean#L229) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 26 条 · 任一情形](条文补录001.lean#L588) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 28 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 29 条 · 何时开始施行](条文补录14401.lean#L28) |
| [齐齐哈尔市违法建设治理条例](原文/齐齐哈尔市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc) | 21 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](齐齐哈尔市违法建设治理条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L208) · [第 5 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [6](齐齐哈尔市违法建设治理条例.lean#L31) · [第 7 条 · 组织开展职责核对](条文补录2801.lean#L91) · [第 8 条 · 工作日数余量](条文补录001.lean#L696) · [第 9 条 · 并列三项任务](条文补录1101.lean#L91) · [第 10 条 · 义务](行为规范001.lean#L355) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 12 条 · 期限余量](数值规则.lean#L209) · [第 13 条 · 数量下限](条文补录101.lean#L240) · [14](齐齐哈尔市违法建设治理条例.lean#L56) · [第 15 条 · 限期指令核对](条文补录2601.lean#L82) · [第 16 条 · 完整前件与可选分支](条文补录13201.lean#L11) · [第 17 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [第 18 条 · 阶段义务](条文补录501.lean#L145) · [第 19 条 · 层级履行核对](条文补录4701.lean#L58) · [第 20 条 · 已有规定转致核对](条文补录3301.lean#L152) · [第 21 条 · 何时开始施行](条文补录001.lean#L709) |
| [齐齐哈尔市限制养犬规定](原文/齐齐哈尔市限制养犬规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 5 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 6 条 · 批准或同意等前提](条文补录501.lean#L158) · [第 7 条 · 经指定机关办理的程序前提](条文补录29201.lean#L26) · [8](齐齐哈尔市限制养犬规定.lean#L11) · [第 9 条 · 年满周岁](条文补录101.lean#L251) · [10](齐齐哈尔市限制养犬规定.lean#L45) · [第 11 条 · 条件义务](条文补录401.lean#L288) · [第 12 条 · 分项义务](条文补录301.lean#L320) · [第 13 条 · 立即办理](条文补录1201.lean#L247) · [第 14 条 · 并列依据核对](条文补录2301.lean#L110) · [第 15 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 16 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 17 条 · 罚款区间](条文补录001.lean#L722) · [第 18 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 19 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 20 条 · 罚款区间](数值规则.lean#L227) · [第 21 条 · 罚款区间](条文补录001.lean#L735) · [第 22 条 · 罚款区间](条文补录001.lean#L748) · [23](齐齐哈尔市限制养犬规定.lean#L60) · [第 24 条 · 明列经办方与办理记录](条文补录14201.lean#L12) · [25](齐齐哈尔市限制养犬规定.lean#L74) · [第 26 条 · 办理管理主体](条文补录2201.lean#L181) · [第 27 条 · 何时开始施行](条文补录18101.lean#L28) |
| [齐齐哈尔市城市绿化条例](原文/齐齐哈尔市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 并列行为核对](条文补录2301.lean#L40) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 9 条 · 义务](行为规范001.lean#L163) · [第 10 条 · 办理管理主体](条文补录2201.lean#L129) · [第 11 条 · 义务](行为规范001.lean#L167) · [第 12 条 · 条件义务](条文补录401.lean#L145) · [第 13 条 · 事前履责分支核对](条文补录3701.lean#L40) · [第 14 条 · 禁止](行为规范001.lean#L171) · [第 15 条 · 按项核对明列禁止](条文补录9301.lean#L80) · [第 16 条 · 禁止](行为规范001.lean#L175) · [第 17 条 · 日数余量](条文补录001.lean#L339) · [第 18 条 · 会同分工核对](条文补录4401.lean#L12) · [第 19 条 · 倍数罚款](条文补录101.lean#L164) · [第 20 条 · 罚款区间](条文补录001.lean#L352) · [第 21 条 · 倍数罚款](条文补录101.lean#L178) · [第 22 条 · 罚款区间](条文补录001.lean#L365) · [第 23 条 · 倍数罚款](条文补录101.lean#L192) · [第 24 条 · 已有规定转致核对](条文补录3301.lean#L68) · [25](施行日期.lean#L1) |
| [齐齐哈尔市城镇排水与污水处理条例](原文/齐齐哈尔市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L154) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 原则适用核对](条文补录3801.lean#L138) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 8 条 · 加强工作](条文补录1701.lean#L64) · [第 9 条 · 依规办理核对](条文补录3801.lean#L152) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 11 条 · 标准规范核对](条文补录1401.lean#L143) · [第 12 条 · 普遍禁止](条文补录701.lean#L53) · [第 13 条 · 义务](行为规范001.lean#L19) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 18 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 21 条 · 何时开始施行](条文补录14401.lean#L14) |
| [齐齐哈尔市城镇燃气管理条例](原文/齐齐哈尔市城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L170) · [第 3 条 · 直接负责事项](条文补录801.lean#L176) · [第 4 条 · 规划方案核对](条文补录1401.lean#L156) · [第 5 条 · 日数余量](条文补录001.lean#L445) · [第 6 条 · 明确事项核对](条文补录3001.lean#L25) · [第 7 条 · 并列行为核对](条文补录2301.lean#L54) · [第 8 条 · 义务](行为规范001.lean#L205) · [第 9 条 · 义务](行为规范001.lean#L209) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 11 条 · 义务](行为规范001.lean#L213) · [第 12 条 · 阶段义务](条文补录501.lean#L93) · [第 13 条 · 义务](行为规范001.lean#L217) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 15 条 · 并列义务](条文补录401.lean#L184) · [第 16 条 · 两项禁止](条文补录601.lean#L222) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 18 条 · 立即办理](条文补录1201.lean#L169) · [第 19 条 · 义务](行为规范001.lean#L221) · [第 20 条 · 并列三项任务](条文补录1101.lean#L26) · [第 21 条 · 罚款区间](条文补录001.lean#L460) · [第 22 条 · 罚款区间](数值规则.lean#L139) · [第 23 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 24 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 25 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 26 条 · 何时开始施行](条文补录001.lean#L473) |
| [齐齐哈尔市档案条例](原文/齐齐哈尔市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L219) · [第 3 条 · 并列两项任务](条文补录1101.lean#L52) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 并列三项任务](条文补录1101.lean#L65) · [第 6 条 · 分项义务](条文补录301.lean#L236) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 8 条 · 并列义务](条文补录401.lean#L197) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 11 条 · 义务](行为规范001.lean#L282) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 13 条 · 办理程度核对](条文补录2501.lean#L91) · [第 14 条 · 加强工作](条文补录1701.lean#L77) · [第 15 条 · 两项禁止](条文补录601.lean#L274) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 17 条 · 并列三项任务](条文补录1101.lean#L78) · [第 18 条 · 另有规定转致核对](条文补录3301.lean#L138) · [第 19 条 · 何时开始施行](条文补录001.lean#L548) |
| [齐齐哈尔市水资源管理条例](原文/齐齐哈尔市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 地域和事项](条文补录301.lean#L304) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 并列工作原则逐项记录](条文补录11101.lean#L29) · [第 7 条 · 规划方案核对](条文补录1401.lean#L195) · [第 8 条 · 条件义务](条文补录401.lean#L249) · [第 9 条 · 阶段义务](条文补录501.lean#L132) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 11 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 12 条 · 禁止行为与对象同案核对](条文补录14806.lean#L28) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 16 条 · 日数余量](条文补录001.lean#L605) · [第 17 条 · 分句条件义务](条文补录601.lean#L287) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L336) · [第 20 条 · 义务](行为规范001.lean#L340) · [第 21 条 · 义务](行为规范001.lean#L344) · [第 22 条 · 条件义务](条文补录401.lean#L262) · [第 23 条 · 日数余量](条文补录001.lean#L618) · [第 24 条 · 日数余量](条文补录001.lean#L632) · [第 25 条 · 义务](行为规范001.lean#L348) · [第 26 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 27 条 · 条件义务](条文补录401.lean#L275) · [第 28 条 · 日数余量](条文补录001.lean#L645) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 30 条 · 前件合读与行使权利](条文补录15301.lean#L119) · [第 31 条 · 禁止行为](条文补录001.lean#L659) · [第 32 条 · 任一情形](条文补录001.lean#L678) · [第 33 条 · 罚款区间](数值规则.lean#L191) · [第 34 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L27) · [第 35 条 · 条件许可行为](条文补录901.lean#L90) · [第 36 条 · 何时开始施行](条文补录14202.lean#L171) |
| [齐齐哈尔市城市房屋安全管理条例](原文/齐齐哈尔市城市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123f2952ce) | 待核 | [原文第 27 行](原文/齐齐哈尔市城市房屋安全管理条例.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L8) |
| [齐齐哈尔市防震减灾条例](原文/齐齐哈尔市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818e3ac59a9) | 待核 | [原文第 29 行](原文/齐齐哈尔市防震减灾条例.md?plain=1#L29) · [节选 · 适用范围](条文节选.lean#L28) |
