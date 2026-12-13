# 张掖市地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 512 / 512 个可计条号，其中 501 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [张掖七彩丹霞保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第四条　七彩丹霞保护管理遵循保护优先、科学规划、公众参与、损害担责的原则。

[第 4 条 · 丹霞保护管理原则 · 查看 Lean 形式化](张掖七彩丹霞保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 丹霞保护管理原则。保护优先、科学规划、公众参与和损害担责并列适用。 -/
def managementPrinciples (protection plan participation liability : Bool) : Bool := protection && plan && participation && liability
theorem managementPrinciples_boundary (p s c : Bool) : managementPrinciples p s c false = false := by simp [managementPrinciples]
example : managementPrinciples true true true true = true := by decide
example : managementPrinciples false true true true = false := by decide
```

</details>

> 第二十二条　违反本条例第十二条规定，由县级以上人民政府林业草原、自然资源、公安、生态环境、水行政、农业农村等有关部门责令改正，依照有关法律法规予以处罚。

[第 22 条 · 责令改正 · 查看 Lean 形式化](张掖七彩丹霞保护条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正。第十二条违反行为由县级以上人民政府有关部门责令改正。 -/
def correctiveOrder (article12Violation countyOrAbove competent : Bool) : Bool := article12Violation && countyOrAbove && competent
theorem correctiveOrder_boundary (v c : Bool) : correctiveOrder v false c = false := by cases v <;> rfl
example : correctiveOrder true true true = true := by decide
example : correctiveOrder true true false = false := by decide
```

</details>

> 第二十四条　违反本条例第十二条第二项规定，造成保护范围内七彩丹霞重大污染或者破坏事故，导致公私财产重大损失或者人身伤亡的严重后果，构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究刑事责任。

[第 24 条 · 刑事责任适用条件 · 查看 Lean 形式化](张掖七彩丹霞保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 刑事责任适用条件。违反第十二条第二项造成重大事故并导致列举严重后果，且构成犯罪，依法追究直接责任人员刑事责任。 -/
def criminalReferral (itemViolation accident propertyLoss casualty crime direct : Bool) : Bool := itemViolation && accident && (propertyLoss || casualty) && crime && direct
theorem criminalReferral_boundary (v a l c d : Bool) : criminalReferral v a l c false d = false := by simp [criminalReferral]
example : criminalReferral true true false true true true = true := by decide
example : criminalReferral true true false false true true = false := by decide
```

</details>

### [张掖市农田防护林建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第三条　农田防护林建设管理遵循政府主导、社会参与、统一规划、保护优先、永续利用的原则。

[第 3 条 · 建设管理原则 · 查看 Lean 形式化](张掖市农田防护林建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设管理原则。建设管理同时遵循政府主导、社会参与、统一规划、保护优先和永续利用。 -/
def principles (government society plan protection sustainable : Bool) : Bool := government && society && plan && protection && sustainable
theorem principles_boundary (g p c s : Bool) : principles g false p c s = false := by cases g <;> rfl
example : principles true true true true true = true := by decide
example : principles true true false true true = false := by decide
```

</details>

> 第十二条　农田防护林建设应当优先使用耐旱、耐盐碱、抗风沙的乡土树种和林木良种，注重优化树种结构和配置模式。不得引进危害生物安全的外来树种，不得使用未经检疫、带有病虫害的林木种苗以及其他不符合质量标准的苗木。

[第 12 条 · 苗木质量标准 · 查看 Lean 形式化](张掖市农田防护林建设管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 苗木质量标准。禁止使用不符合质量标准的苗木。 -/
def qualityBar (acceptedStandard selected : Bool) : Bool := selected && !acceptedStandard
theorem qualityBar_boundary (s : Bool) : qualityBar true s = false := by cases s <;> decide
example : qualityBar false true = true := by decide
example : qualityBar false false = false := by decide
```

</details>

> 第十八条　农田防护林采伐应当遵循自然规律，科学有序进行，优先采用分段或者分行采伐方式；严禁采伐干旱缺水、沙化严重等区域的农田防护林。
> 每年5月1日至10月31日为全市林木禁伐期。禁伐期内除林业有害生物防治、森林防火、应对自然灾害、重大项目建设等情形外，禁止林木采伐。

[第 18 条 · 每年禁伐期 · 查看 Lean 形式化](张掖市农田防护林建设管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 每年禁伐期。以月日编码计算五月一日至十月三十一日的闭区间，输入为有效月日。 -/
def closedSeason (month day : Nat) : Bool := decide (501 ≤ month * 100 + day ∧ month * 100 + day ≤ 1031)
theorem closedSeason_boundary : closedSeason 5 1 = true ∧ closedSeason 10 31 = true := by decide
example : closedSeason 10 1 = true := by decide
example : closedSeason 11 1 = false := by decide
```

</details>

> 第二十一条　禁止擅自占用或者改变农田防护林地用途，确需占用或者征收、征用农田防护林地，应当依法办理相关手续。

[第 21 条 · 用地手续 · 查看 Lean 形式化](张掖市农田防护林建设管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用地手续。确需占用、征收或征用防护林地均须办理手续。 -/
def needsProcedure (occupy expropriate requisition : Bool) : Bool := occupy || expropriate || requisition
theorem needsProcedure_boundary : needsProcedure true false false = true := by decide
example : needsProcedure false false true = true := by decide
example : needsProcedure false false false = false := by decide
```

</details>

> 第二十二条　农田防护林经营单位和个人应当对其经营范围内的林业有害生物进行防治，发生一般性林业有害生物危害时，应当及时向市、县（区）林业和草原主管部门报告，按要求予以除治；发生重大和危险性林业有害生物危害时，应当按照市、县（区）人民政府统一要求，配合控制和防止林业有害生物扩散和蔓延。
> 需要伐除的农田防护林病虫木，经市、县（区）林业和草原主管部门进行林业有害生物防治检疫鉴定后伐除，并按有关规定就地进行除害处理。
> 市、县（区）林业和草原主管部门应当加强农田防护林有害生物调查、监测和预报工作，做好防治技术指导和服务工作。

[第 22 条 · 一般危害报告程序 · 查看 Lean 形式化](张掖市农田防护林建设管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般危害报告程序。经营单位或个人发现经营范围内一般性危害时须及时向主管部门报告。 -/
def mustReport (withinOperation ordinaryHarm : Bool) : Bool := withinOperation && ordinaryHarm
theorem mustReport_boundary (h : Bool) : mustReport false h = false := by rfl
example : mustReport true true = true := by decide
example : mustReport true false = false := by decide
```

</details>

> 第二十八条　违反本条例规定，未按要求完成农田防护林更新造林任务的，由市、县（区）林业和草原主管部门责令限期完成；逾期未完成的，可以处未完成造林任务所需费用二倍以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。

[第 28 条 · 逾期未完成的罚款上限 · 查看 Lean 形式化](张掖市农田防护林建设管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未完成的罚款上限。逾期未完成时可罚，金额不超过所需费用二倍。 -/
def fineWithinCap (overdue : Bool) (cost amount : Nat) : Bool := overdue && decide (amount ≤ 2 * cost)
theorem fineWithinCap_boundary (c : Nat) : fineWithinCap true c (2 * c) = true := by simp [fineWithinCap]
example : fineWithinCap true 100 199 = true := by decide
example : fineWithinCap true 100 201 = false := by decide
```

</details>

### [张掖市和美乡村建设条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十二条　根据乡村的历史文化、发展现状、区位条件、资源禀赋、产业基础，合理确定村庄发展类型，分类推进和美乡村建设。

[第 12 条 · 村庄发展类型的分类建设 · 查看 Lean 形式化](张掖市和美乡村建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄发展类型的分类建设。依历史文化、发展现状、区位、资源及产业基础确定村庄类型并分类推进建设。 -/
def villageClassificationApplied (history development location resources industry classifiedImplementation : Bool) : Bool :=
  history && development && location && resources && industry && classifiedImplementation

theorem villageClassificationAppliedCases : villageClassificationApplied true true true true true true = true ∧ villageClassificationApplied true true true true false true = false := by decide

example : villageClassificationApplied true true true true true true = true := by decide
example : villageClassificationApplied true true true true false true = false := by decide
```

</details>

### [张掖市城市绿化管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478)

索引公布日 2025-12-03，施行日 2026-01-01。

> 第十九条　绿化管理责任人应当履行下列职责，并且在显著位置设置公示牌，向社会公开绿化管理责任及管护内容等信息，接受社会监督：
> （一）按照相关标准和技术规范实施浇灌、施肥、修剪、有害生物防治、绿化设施日常维护，并做好绿化废弃物处置；
> （二）发现损害城市绿化行为的，及时劝阻、制止、报告城市绿化行政主管部门或者其他相关部门和单位；
> （三）植物死亡的，及时予以补植；
> （四）发现树木妨碍交通，危害人身、财产、建筑物、相关设施安全的，及时采取措施消除安全隐患；
> （五）在危险区域设置警示标识，配备救援设备，加强安全监管；
> （六）建立养护管理档案；
> （七）其他法定和约定的职责。

[第 19 条 · 绿化管理责任信息公示 · 查看 Lean 形式化](张掖市城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化管理责任信息公示。在显著位置设置公示牌，向社会公开管护内容及管理责任等信息。 -/
def greenMaintenanceDisclosure (prominentSign responsibilityPublished carePublished : Bool) : Bool :=
  prominentSign && responsibilityPublished && carePublished

theorem greenMaintenanceDisclosureCases : greenMaintenanceDisclosure true true true = true ∧ greenMaintenanceDisclosure true true false = false := by decide

example : greenMaintenanceDisclosure true true true = true := by decide
example : greenMaintenanceDisclosure true true false = false := by decide
```

</details>

> 第二十四条　有下列情形之一且树木无法迁移或者无迁移价值又确需砍伐的，应当事先征得树木产权人或者管理责任人的同意，经城市绿化行政主管部门批准后方可砍伐，并按照国家有关规定补植树木或者采取其他补救措施。
> （一）树木对人身、居住和交通安全或者其他设施构成威胁的；
> （二）树木严重影响居民采光、通风的；
> （三）城市建设需要；
> （四）法律、法规规定的其他情形。

[第 24 条 · 城市绿化树木砍伐审批 · 查看 Lean 形式化](张掖市城市绿化管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿化树木砍伐审批。有列举事由、无法迁移或无迁移价值且确需砍伐时，须先经产权人或责任人同意并获主管部门批准。 -/
def treeFellingAllowed (listedGround movable hasRelocationValue necessary ownerConsent managerConsent approved : Bool) : Bool :=
  listedGround && (!movable || !hasRelocationValue) && necessary && (ownerConsent || managerConsent) && approved

theorem treeFellingAllowedCases : treeFellingAllowed true false true true true false true = true ∧ treeFellingAllowed true false true true true false false = false := by decide

example : treeFellingAllowed true false true true true false true = true := by decide
example : treeFellingAllowed true false true true true false false = false := by decide
```

</details>

> 第二十八条　城市绿化禁止使用未经植物检疫、带有危险性病虫害的林木种苗和其他繁殖材料进行育苗或者种植。
> 城市绿化行政主管部门发现城市绿地发生林业有害生物危害时，及时报告林草主管部门进行有害生物防治。
> 林草主管部门应当加强城市绿地内有害生物调查、监测和预报工作，做好防治技术指导和服务工作。

[第 28 条 · 城市绿地发现危害后的部门报告 · 查看 Lean 形式化](张掖市城市绿化管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿地发现危害后的部门报告。城市绿化行政主管部门发现城市绿地林业有害生物危害时，及时报告林草主管部门。 -/
def forestryReportDue (urbanGreenSpace hazardDiscovered : Bool) : Bool :=
  urbanGreenSpace && hazardDiscovered

theorem forestryReportDueCases : forestryReportDue true true = true ∧ forestryReportDue true false = false := by decide

example : forestryReportDue true true = true := by decide
example : forestryReportDue true false = false := by decide
```

</details>

### [张掖市城市道路交通管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第七条　对严重道路交通违法行为实行有奖举报制度，举报属实的，公安机关依照相关规定给予举报人奖励。

[第 7 条 · 严重道路交通违法举报 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重道路交通违法举报。举报属实方触发公安机关依规奖励。 -/
def rewardDue (serious reportVerified : Bool) : Bool :=
  serious && reportVerified

theorem rewardDueCases : rewardDue true true = true ∧ rewardDue true false = false := by decide

example : rewardDue true true = true := by decide
example : rewardDue true false = false := by decide
```

</details>

> 第二十四条　机动车、非机动车在城市道路上发生仅涉及轻微财产损失的交通事故，未造成人员伤亡和建筑物、公共设施或者其他设施损坏，且基本事实清楚、车辆可以移动的，当事人应当在确保安全的情况下，对现场采取拍照、录像或者标划事故车辆位置等方式固定证据后迅速撤离现场，将车辆移至不妨碍交通的安全地点，自行协商处理或者报警等候处理。

[第 24 条 · 城市道路轻微财产事故现场撤离 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路轻微财产事故现场撤离。当且仅当符合所列事故条件且能够安全地固定证据后，触发此条迅速撤离程序。 -/
def promptRemovalDue (urbanRoad minorPropertyOnly noInjuries noFacilityDamage factsClear movable safe evidenceRecorded : Bool) : Bool :=
  urbanRoad && minorPropertyOnly && noInjuries && noFacilityDamage && factsClear && movable && safe && evidenceRecorded

theorem promptRemovalDueCases : promptRemovalDue true true true true true true true true = true ∧ promptRemovalDue true true true true true false true true = false := by decide

example : promptRemovalDue true true true true true true true true = true := by decide
example : promptRemovalDue true true true true true false true true = false := by decide
```

</details>

> 第三十五条　住房和城乡建设部门会同公安机关交通管理部门建立城市停车引导系统，鼓励社会资本建设智慧停车系统，方便群众在线查询和预约停车。

[第 35 条 · 城市停车引导系统建设机关 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市停车引导系统建设机关。住建部门会同公安机关交通管理部门建立系统。 -/
def parkingGuidanceCoordination (housingDepartment trafficPolice : Bool) : Bool :=
  housingDepartment && trafficPolice

theorem parkingGuidanceCoordinationCases : parkingGuidanceCoordination true true = true ∧ parkingGuidanceCoordination true false = false := by decide

example : parkingGuidanceCoordination true true = true := by decide
example : parkingGuidanceCoordination true false = false := by decide
```

</details>

> 第四十二条　属于非机动车的电动车应当在非机动车道行驶，最高时速不得超过十五公里。属于机动车的电动车应当在机动车道最右侧行驶，最高时速不得超过四十公里。

[第 42 条 · 电动车行驶车道及速度 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动车行驶车道及速度。机动车类限机动车道最右侧且时速至多四十，非机动车类限非机动车道且时速至多十五。 -/
def electricTravelAllowed (motor rightmostMotorLane nonMotorLane : Bool) (speedKmh : Nat) : Bool :=
  if motor then rightmostMotorLane && decide (speedKmh ≤ 40) else nonMotorLane && decide (speedKmh ≤ 15)

theorem electricTravelAllowedCases : electricTravelAllowed true true false 40 = true ∧ electricTravelAllowed true true false 41 = false := by decide

example : electricTravelAllowed true true false 40 = true := by decide
example : electricTravelAllowed true true false 41 = false := by decide
```

</details>

> 第四十四条　二轮电动车参照非机动车停放规定停放，三轮、四轮及以上车轮的电动车参照机动车停放规定停放。

[第 44 条 · 二轮及以上电动车停车参照规则 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二轮及以上电动车停车参照规则。二轮参照非机动车，三轮及以上参照机动车。 -/
def usesMotorParkingRules (wheels : Nat) : Bool :=
  decide (3 ≤ wheels)

theorem usesMotorParkingRulesCases : usesMotorParkingRules 3 = true ∧ usesMotorParkingRules 2 = false := by decide

example : usesMotorParkingRules 3 = true := by decide
example : usesMotorParkingRules 2 = false := by decide
```

</details>

> 第四十八条　警务辅助人员在公安民警的指导和监督下，协助疏导交通，劝阻、纠正交通违法行为，维护交通事故现场秩序，采集交通违法信息，开展交通安全宣传教育及其他辅助性警务活动。
> 城市管理综合执法协管人员在执法人员的指导和监督下，协助做好劝阻、纠正违法建设、占道经营、非机动车乱停乱放及其他影响市容市貌和交通秩序的违法行为，开展城市管理的宣传教育及其他执法辅助事务。

[第 48 条 · 城管综合执法协管人员辅助活动 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城管综合执法协管人员辅助活动。城管协管人员开展辅助活动须受执法人员指导和监督。 -/
def urbanAssistantOversight (guided supervised : Bool) : Bool :=
  guided && supervised

theorem urbanAssistantOversightCases : urbanAssistantOversight true true = true ∧ urbanAssistantOversight true false = false := by decide

example : urbanAssistantOversight true true = true := by decide
example : urbanAssistantOversight true false = false := by decide
```

</details>

> 第五十二条　违反本条例第十三条第二款规定的，由公安机关交通管理部门责令停止违法行为，恢复原状，拒不改正的，可以按照设置、撤除、影响使用泊位的数量，处每个泊位一千元罚款。

[第 52 条 · 第十三条第二款按泊位数量计罚 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条第二款按泊位数量计罚。违反所引条款且拒不改正的，公安交管部门可以按每泊位一千元罚款，零表示未触发本项罚款。 -/
def parkingSpacePermittedFine (violation refusalToCorrect : Bool) (spaces : Nat) : Nat :=
  if violation && refusalToCorrect then 1000 * spaces else 0

theorem parkingSpacePermittedFineCases : parkingSpacePermittedFine true true 3 = 3000 ∧ parkingSpacePermittedFine true false 3 = 0 := by decide

example : parkingSpacePermittedFine true true 3 = 3000 := by decide
example : parkingSpacePermittedFine true false 3 = 0 := by decide
```

</details>

> 第五十三条　违反本条例第十六条第二款规定的，由公安机关交通管理部门责令限期改正，拒不执行的，处一千元罚款。

[第 53 条 · 第十六条第二款拒不执行限期改正 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条第二款拒不执行限期改正。违反所引条款并拒不执行限期改正命令，处一千元罚款。 -/
def deadlineRefusalFine (violation refusalToComply : Bool) : Nat :=
  if violation && refusalToComply then 1000 else 0

theorem deadlineRefusalFineCases : deadlineRefusalFine true true = 1000 ∧ deadlineRefusalFine true false = 0 := by decide

example : deadlineRefusalFine true true = 1000 := by decide
example : deadlineRefusalFine true false = 0 := by decide
```

</details>

> 第五十四条　违反本条例第十八条第二款规定的，由公安机关交通管理部门对机动车驾驶人给予口头警告，对拒绝改正或驾驶人不在现场的，处一百元罚款。

[第 54 条 · 第十八条第二款罚款条件 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十八条第二款罚款条件。违反所引条款时，拒绝改正或驾驶人不在现场的罚款一百元。 -/
def driverCorrectionFine (violation refused driverPresent : Bool) : Nat :=
  if violation && (refused || !driverPresent) then 100 else 0

theorem driverCorrectionFineCases : driverCorrectionFine true false false = 100 ∧ driverCorrectionFine true false true = 0 := by decide

example : driverCorrectionFine true false false = 100 := by decide
example : driverCorrectionFine true false true = 0 := by decide
```

</details>

> 第五十七条　违反本条例第二十二条第（一）、（二）项规定的，由公安机关交通管理部门对机动车驾驶人处二百元罚款；
> 违反本条例第二十二条第（三）项规定，在禁止鸣喇叭区域或者路段鸣喇叭的，由公安机关交通管理部门对机动车驾驶人依法给予处罚；
> 违反本条例第二十二条第（四）项规定的，由公安机关交通管理部门对机动车驾驶人处一百元罚款。

[第 57 条 · 第二十二条第一、二、四项定额罚款 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条第一、二、四项定额罚款。第一项和第二项处二百元，第四项处一百元。其他项用零表示未规定定额。 -/
def article22FixedFine (clause : Nat) : Nat :=
  if clause == 1 || clause == 2 then 200 else if clause == 4 then 100 else 0

theorem article22FixedFineCases : article22FixedFine 1 = 200 ∧ article22FixedFine 3 = 0 := by decide

example : article22FixedFine 1 = 200 := by decide
example : article22FixedFine 3 = 0 := by decide
```

</details>

> 第五十九条　违反本条例第二十四条规定，执法人员到达现场后，对应当自行撤离而未撤离的，记录事故情况后责令当事人撤离现场；对拒不撤离的，依法强制撤离；造成交通堵塞的，对驾驶人处二百元罚款。

[第 59 条 · 应撤未撤事故中的责令撤离 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应撤未撤事故中的责令撤离。执法人员到场后，对应自行撤离而未撤离的，记录事故情况后责令撤离。 -/
def removalOrderDue (officerArrived removalRequired alreadyRemoved accidentRecorded : Bool) : Bool :=
  officerArrived && removalRequired && !alreadyRemoved && accidentRecorded

theorem removalOrderDueCases : removalOrderDue true true false true = true ∧ removalOrderDue true true false false = false := by decide

example : removalOrderDue true true false true = true := by decide
example : removalOrderDue true true false false = false := by decide
```

</details>

> 第六十三条　违反本条例第四十三条第（一）、（二）、（三）项规定的，由公安机关交通管理部门对属于非机动车的电动车驾驶人处五十元罚款，对属于机动车的电动车驾驶人处二百元罚款。

[第 63 条 · 第四十三条前三项电动车驾驶人罚款 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十三条前三项电动车驾驶人罚款。违反第四十三条第一至第三项时，非机动车类五十元，机动车类二百元。 -/
def electricDriverFine (violation motor : Bool) : Nat :=
  if violation then (if motor then 200 else 50) else 0

theorem electricDriverFineCases : electricDriverFine true false = 50 ∧ electricDriverFine false false = 0 := by decide

example : electricDriverFine true false = 50 := by decide
example : electricDriverFine false false = 0 := by decide
```

</details>

> 第六十四条　车辆驾驶人因违反本条例相关规定被依法扣留车辆的，应当场出具扣留凭证，并告知当事人在法定期限内到公安机关交通管理部门接受处理。
> 公安机关交通管理部门对扣留车辆及随车物品应当妥善保管，不得使用。

[第 64 条 · 依法扣留车辆时的现场手续 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L170)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法扣留车辆时的现场手续。扣留时应当场出具凭证并告知法定期限内向公安交管部门接受处理。 -/
def detentionProcedureMet (onsiteReceipt noticeWithDeadlineAndAgency : Bool) : Bool :=
  onsiteReceipt && noticeWithDeadlineAndAgency

theorem detentionProcedureMetCases : detentionProcedureMet true true = true ∧ detentionProcedureMet true false = false := by decide

example : detentionProcedureMet true true = true := by decide
example : detentionProcedureMet true false = false := by decide
```

</details>

> 第六十五条　本条例所涉行政执法部门及其工作人员违法行使职权，侵犯公民、法人和非法人组织合法权益的，由所在单位或上级主管部门对直接负责的主管人员和其他责任人员给予纪律处分，构成犯罪的，依法追究刑事责任。

[第 65 条 · 行政执法违法行使职权的纪律处分 · 查看 Lean 形式化](张掖市城市道路交通管理条例.lean#L184)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法违法行使职权的纪律处分。违法行使职权且侵犯合法权益时，对直接负责的主管人员和其他责任人员给予纪律处分。 -/
def disciplineTriggered (unlawfulExercise lawfulInterestsViolated : Bool) : Bool :=
  unlawfulExercise && lawfulInterestsViolated

theorem disciplineTriggeredCases : disciplineTriggered true true = true ∧ disciplineTriggered true false = false := by decide

example : disciplineTriggered true true = true := by decide
example : disciplineTriggered true false = false := by decide
```

</details>

### [张掖市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第四十一条　禁止生产、销售和燃放不符合质量标准的烟花爆竹。
> 城市人民政府应当加强对销售、运输、储存和燃放烟花爆竹的管理。
> 任何单位和个人不得在城市人民政府规定的禁止燃放时段和区域内燃放烟花爆竹。

[第 41 条 · 烟花爆竹的质量限制、城市人民政府管理职责及禁燃规定 · 查看 Lean 形式化](张掖市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟花爆竹的质量限制、城市人民政府管理职责及禁燃规定。不符合质量标准的烟花爆竹禁止生产、销售和燃放。城市人民政府应加强销售、运输、储存和燃放管理。任何单位和个人在城市人民政府规定的禁止燃放时段及区域内不得燃放 -/
inductive FireworksActivity where
  | produce | sell | transport | store | discharge

def cityMustStrengthenFireworksManagement : FireworksActivity → Prop
  | .produce => False
  | .sell | .transport | .store | .discharge => True

def fireworksActivityProhibited (activity : FireworksActivity)
    (meetsQualityStandard inRestrictedPeriod inRestrictedArea : Bool) : Prop :=
  (meetsQualityStandard = false ∧
    (activity = .produce ∨ activity = .sell ∨ activity = .discharge)) ∨
  (activity = .discharge ∧ inRestrictedPeriod = true ∧ inRestrictedArea = true)

theorem dischargeProhibitedInRestrictedPeriodAndArea :
    fireworksActivityProhibited .discharge true true true := by
  exact Or.inr ⟨rfl, rfl, rfl⟩

example : fireworksActivityProhibited .sell false false false := by
  exact Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩

example : ¬ fireworksActivityProhibited .discharge true false true := by
  intro prohibited
  rcases prohibited with ⟨quality, _⟩ | ⟨_, period, _⟩
  · cases quality
  · cases period

example : cityMustStrengthenFireworksManagement .transport := by
  trivial
```

</details>

### [张掖市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第六条　单位和个人应当保护生态环境，自觉遵守下列规定：
> （一）严格执行祁连山国家级自然保护区有关法律法规，不得擅自进入划定的保护区域，不得投喂、逗引、诱捕野生动物，不得食用野生动物及其制品，革除滥食野生动物陋习；
> （二）严格执行黑河湿地国家级自然保护区有关法律法规，不得在湿地区域内露营、野炊、洗车、捕捞、游泳、捡拾鸟蛋、破坏鸟巢等；
> （三）严格执行《张掖七彩丹霞保护条例》及有关法律法规，保护独特稀有的张掖丹霞地貌、地质遗迹；
> （四）严格执行《张掖市大气污染防治条例》及有关法律法规，不得在禁止的时段和区域内燃放烟花爆竹、露天烧烤；禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；采取洒水、覆盖等措施防治土方作业扬尘，密闭运输易产生扬尘的物料；
> （五）爱护园林景观，不得擅自砍伐树木，不得攀折花草、采摘果实、践踏草坪等；
> （六）开展野外徒步、宿营、垂钓和观看演出等活动，自行清理废弃物；
> （七）其他保护生态环境的文明行为规范。

[第 6 条 · 第六项废弃物清理 · 查看 Lean 形式化](张掖市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项废弃物清理。开展列举活动时应当自行清理废弃物。 -/
def cleanupDuty (coveredActivity wastePresent : Bool) : Bool := coveredActivity && wastePresent
theorem cleanupDuty_boundary (w : Bool) : cleanupDuty false w = false := by rfl
example : cleanupDuty true true = true := by decide
example : cleanupDuty true false = false := by decide
```

</details>

> 第七条　单位和个人应当维护公共场所秩序，自觉遵守下列规定：
> （一）文明使用公共设施，不得侵占、损毁或者以不恰当的方式使用公共设施；
> （二）开展娱乐健身、商业宣传、网络直播等活动时应当合理使用场地、音响器材等设施设备，不得影响他人正常生活、工作和学习；
> （三）在公共场所或者乘坐公共交通工具时，用语文明，举止得体，不得大声喧哗，控制手机、电脑等电子产品的外放音量，避免影响他人；
> （四）进行施工作业时，应当采取控制作业时间、加强现场管理、设置隔离防护设施等措施，防止噪声扰民；
> （五）参加集会，观看文艺演出、体育比赛、各类展览等，服从管理，遵守秩序；
> （六）不得从建筑物、构筑物或者其他高空设施抛掷物品，防止搁置物、悬挂物脱落、坠落；
> （七）遵守就医秩序和医疗场所有关规章制度，服从医护人员的引导和管理，通过合法途径处理医患矛盾、医疗纠纷，不得侮辱、谩骂、威胁、殴打医务人员，不得在医疗场所聚众闹事；
> （八）文明有序信访，合理表达诉求，不得非法聚集扰乱公共秩序；
> （九）遇到突发事件，服从现场指挥，不得盲目聚集、围观、起哄，积极配合各项应急处置措施；
> （十）其他维护公共场所秩序的文明行为规范。

[第 7 条 · 第三项公共秩序 · 查看 Lean 形式化](张掖市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项公共秩序。公共场所或公共交通工具上的行为适用该项秩序要求。 -/
def publicConduct (publicPlace transit : Bool) : Bool := publicPlace || transit
theorem publicConduct_boundary (p : Bool) : publicConduct p true = true := by cases p <;> decide
example : publicConduct true false = true := by decide
example : publicConduct false false = false := by decide
```

</details>

> 第八条　公民应当爱护公共卫生，自觉遵守下列规定：
> （一）维护公共场所及公共设施干净整洁；
> （二）依法履行生活垃圾源头减量和分类投放义务；
> （三）不得乱扔烟头、果皮、果核、纸屑、塑料袋、口香糖、包装物等废弃物，不得随地吐痰、便溺，不得在街道路面、下水道口倾倒泔水等餐厨垃圾，妥善处置废弃口罩；
> （四）保持公共厕所卫生，文明如厕，不得占用无障碍卫生间、母婴室；
> （五）不得随意在建筑物、构筑物等公共设施和地面、树木上涂写、刻画、喷涂、粘贴；
> （六）公共场所咳嗽、打喷嚏时应当遮掩口鼻；出现发热、干咳等症状、可能患有呼吸道传染性疾病时，应当采取佩戴口罩等有效措施防止传染他人；患有传染性疾病，应当遵守有关公共卫生防疫规定，依法配合相关部门的检验、隔离、治疗等措施，如实提供有关情况，接受监督管理；
> （七）遵守控制吸烟有关规定，不得在禁止吸烟场所或者区域内吸烟，在非禁止吸烟场所或者区域内吸烟时，注意避开他人，爱护烟雾净化器等设施；
> （八）其他爱护公共卫生的文明行为规范。

[第 8 条 · 第二项生活垃圾义务 · 查看 Lean 形式化](张掖市文明行为促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项生活垃圾义务。生活垃圾源头减量、分类投放两项义务并列。 -/
def wasteDuties (reduced sorted : Bool) : Bool := reduced && sorted
theorem wasteDuties_boundary (r : Bool) : wasteDuties r false = false := by cases r <;> decide
example : wasteDuties true true = true := by decide
example : wasteDuties false true = false := by decide
```

</details>

> 第九条　公民应当文明出行，自觉遵守下列规定：
> （一）行人通过交通路口和斑马线时遵守交通信号指示或者交警指挥，不得逗留、嬉闹、看手机等，遇机动车礼让时在保证安全的前提下快速通过；
> （二）乘坐公共交通工具依次排队，有序上下，主动为老、幼、病、残、孕乘客让座或者让行；
> （三）驾驶机动车应当礼让行人，规范使用灯光和喇叭，低速通过扬尘、积水路段，不得违规变道、穿插和超车，不得以手持方式使用电话；
> （四）驾驶人或者乘车人不得实施影响安全驾驶的行为，不得向车外抛洒物品，下车时注意观察车辆侧后方通行状况；
> （五）文明规范使用、停放共享单车等交通工具，不得损坏、抛弃、私自占用；
> （六）非机动车应当按照交通信号指示行驶，不得违规在机动车道内行驶，不得逆行或者乱穿马路；
> （七）机动车和非机动车按规定停放，不得妨碍其他车辆和行人正常通行，不得占用人行道、盲道、消防通道、应急车道、疏散通道；
> （八）公交车、出租车、网约车等驾驶人要规范服务、文明待客，保持车辆干净整洁，上下客时有序停靠，不得甩站、甩客、欺客和拒载；
> （九）摩托车、电动车驾驶人和乘坐人应当按规定佩戴安全头盔；
> （十）其他文明出行的行为规范。

[第 9 条 · 第五项共享交通工具 · 查看 Lean 形式化](张掖市文明行为促进条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项共享交通工具。使用、停放应规范，同时禁止损坏、抛弃及私占。 -/
def sharedTransport (properUse properParking damaged abandoned occupied : Bool) : Bool := properUse && properParking && !damaged && !abandoned && !occupied
theorem sharedTransport_boundary (u p d a : Bool) : sharedTransport u p d a true = false := by simp [sharedTransport]
example : sharedTransport true true false false false = true := by decide
example : sharedTransport true false false false false = false := by decide
```

</details>

> 第十二条　公民应当文明养犬、饲养宠物，自觉遵守下列规定：
> （一）不得在公共楼道、楼顶、绿地、地下室等公共区域饲养犬只；
> （二）携犬出户时由成年人用束犬链牵领，主动避让他人，及时清理犬只粪便，不得进入禁犬区域；
> （三）管理好所养犬只，不得放任犬只危害他人，不得遗弃、虐待犬只；
> （四）做好狂犬病免疫接种等防疫工作；
> （五）携带犬只乘坐电梯、上下楼梯，采取怀抱或者为犬只佩戴嘴套等措施，避免伤害他人；
> （六）饲养其他宠物，应当遵守相关法律法规，管理好宠物，保持环境卫生，避免干扰他人生活；
> （七）其他文明养犬、饲养宠物的行为规范。

[第 12 条 · 第二项携犬出户 · 查看 Lean 形式化](张掖市文明行为促进条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项携犬出户。携犬出户应由成年人用束犬链牵领、避让他人、及时清理粪便且不进入禁犬区域。 -/
def dogOuting (adultLeash yields clean prohibitedArea : Bool) : Bool := adultLeash && yields && clean && !prohibitedArea
theorem dogOuting_boundary (l y c : Bool) : dogOuting l y c true = false := by simp [dogOuting]
example : dogOuting true true true false = true := by decide
example : dogOuting false true true false = false := by decide
```

</details>

> 第十四条　单位和个人应当共同构筑诚信体系，自觉遵守下列规定：
> （一）传承中华民族重信守诺的传统美德，弘扬新时代社会主义诚信理念、诚信文化、契约精神，推动各行业各领域制定并践行诚信公约；
> （二）加快个人诚信、政务诚信、商务诚信、社会诚信和司法公信建设，构建覆盖全社会的征信体系，健全守信联合激励和失信联合惩戒机制，提高全社会诚信水平；
> （三）在民事活动、经济往来中重信守诺，遵守约定，建立单位、个人良好信誉；广泛开展诚信建设实践活动，宣传推介诚信先进集体及个人，营造全社会讲诚实、守信用的氛围；
> （四）其他诚信建设的文明行为规范。

[第 14 条 · 第三项守诺 · 查看 Lean 形式化](张掖市文明行为促进条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项守诺。民事活动或经济往来中的约定均属于所建模守约义务的范围。 -/
def agreementInScope (civil economic hasAgreement : Bool) : Bool := (civil || economic) && hasAgreement
theorem agreementInScope_boundary (c : Bool) : agreementInScope c true true = true := by cases c <;> decide
example : agreementInScope true false true = true := by decide
example : agreementInScope true false false = false := by decide
```

</details>

> 第十五条　公民应当培养绿色健康生活方式，自觉遵守下列规定：
> （一）勤洗手，常通风，科学佩戴口罩，遵守“一米线”文明引导标识，养成健康生活习惯；
> （二）文明用餐，推行分餐制，使用公筷公勺；节约用餐，践行光盘行动；理性消费，拒绝铺张浪费；
> （三）不过度饮酒、不强行劝酒；
> （四）节约水、电、气、暖等资源，减少使用塑料购物袋、一次性生活用品；
> （五）绿色低碳出行，优先选择步行、骑行等出行方式，提倡乘坐、使用公共交通工具；
> （六）转变祭扫方式，文明、绿色祭扫；
> （七）其他绿色健康生活方式的文明行为规范。

[第 15 条 · 第四项节约资源 · 查看 Lean 形式化](张掖市文明行为促进条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项节约资源。节约水电气暖并减少使用塑料购物袋和一次性生活用品。 -/
def resourceConduct (conserve reduceBags reduceDisposable : Bool) : Bool := conserve && reduceBags && reduceDisposable
theorem resourceConduct_boundary (c b : Bool) : resourceConduct c b false = false := by simp [resourceConduct]
example : resourceConduct true true true = true := by decide
example : resourceConduct true false true = false := by decide
```

</details>

> 第二十二条　倡导鼓励符合条件的个人依法无偿献血、自愿捐献造血干细胞、人体组织和器官。

[第 22 条 · 倡导适用对象 · 查看 Lean 形式化](张掖市文明行为促进条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 倡导适用对象。仅抽象建模人员符合条件、依法及无偿自愿的倡导边界。 -/
def encouragement (eligible lawful freeOrVoluntary : Bool) : Bool := eligible && lawful && freeOrVoluntary
theorem encouragement_boundary (l v : Bool) : encouragement false l v = false := by rfl
example : encouragement true true true = true := by decide
example : encouragement true false true = false := by decide
```

</details>

### [张掖市社会信用体系建设促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第三十五条　任何组织和个人不得实施以下行为：
> （一）越权查询社会信用信息；
> （二）窃取、篡改、虚构、隐匿、违规删除社会信用信息；
> （三）泄露未经授权公开的社会信用信息；
> （四）泄露涉及国家秘密、商业秘密、个人隐私的社会信用信息；
> （五）违反国家规定获取或者出售社会信用信息；
> （六）法律、法规和国家规定禁止的其他行为。

[第 35 条 · 信用信息披露禁止情形 · 查看 Lean 形式化](张掖市社会信用体系建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用信息披露禁止情形。禁止泄露未经授权公开的信息及涉及国家秘密、商业秘密或个人隐私的信用信息。 -/
def creditDisclosureProhibited (unauthorized nationalSecret tradeSecret personalPrivacy : Bool) : Bool :=
  unauthorized || nationalSecret || tradeSecret || personalPrivacy

theorem creditDisclosureProhibitedCases : creditDisclosureProhibited false false false true = true ∧ creditDisclosureProhibited false false false false = false := by decide

example : creditDisclosureProhibited false false false true = true := by decide
example : creditDisclosureProhibited false false false false = false := by decide
```

</details>

> 第五十三条　公共信用信息管理部门、信用服务机构以及其他企业事业单位等在社会信用信息采集、归集、披露、使用等过程中侵犯信用主体合法权益的，依法承担民事责任。

[第 53 条 · 社会信用信息处理中侵权的民事责任 · 查看 Lean 形式化](张掖市社会信用体系建设促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会信用信息处理中侵权的民事责任。所列主体在社会信用信息处理过程中侵犯信用主体合法权益的，依法承担民事责任。 -/
def creditCivilLiability (coveredActor creditProcessing rightsViolated : Bool) : Bool :=
  coveredActor && creditProcessing && rightsViolated

theorem creditCivilLiabilityCases : creditCivilLiability true true true = true ∧ creditCivilLiability true true false = false := by decide

example : creditCivilLiability true true true = true := by decide
example : creditCivilLiability true true false = false := by decide
```

</details>

### [张掖市立法条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725)

索引公布日 2024-06-12，施行日 2024-06-12。

> 第二条　市人民代表大会及其常务委员会制定、修改、解释和废止地方性法规以及市人民政府规章的备案审查等相关立法活动，适用本条例。

[第 2 条 · 市级立法活动 · 查看 Lean 形式化](张掖市立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级立法活动。市政府规章备案审查属于条例适用范围。 -/
def applies (localLegislation filingReview : Bool) : Bool := localLegislation || filingReview
theorem applies_boundary (l : Bool) : applies l true = true := by cases l <;> decide
example : applies false true = true := by decide
example : applies false false = false := by decide
```

</details>

> 第七条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。

[第 7 条 · 区域协同立法机制 · 查看 Lean 形式化](张掖市立法条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法机制。区域协调发展需要下可会同有关市建立机制。 -/
def jointMechanism (regionalNeed coordination : Bool) : Bool := regionalNeed && coordination
theorem jointMechanism_boundary (n : Bool) : jointMechanism n false = false := by cases n <;> decide
example : jointMechanism true true = true := by decide
example : jointMechanism true false = false := by decide
```

</details>

> 第十五条　法规起草工作职责划分：
> （一）市人民代表大会决定制定的法规案，由市人民代表大会主席团或者常务委员会指定市人民代表大会有关专门委员会、常务委员会有关工作机构组织专门起草小组起草或者由市人民政府组织起草；
> （二）常务委员会或者常务委员会主任会议提出的法规案，由常务委员会主任会议指定常务委员会有关工作机构负责起草；或者根据法规案涉及的主要管理事项指定市人民政府组织起草；
> （三）常务委员会组成人员五人以上联名提出的法规案，可以由提案人负责起草，也可以由常务委员会主任会议决定，交由常务委员会有关工作机构起草；
> （四）市人民代表大会专门委员会提出的法规案，由市人民代表大会有关专门委员会或者常务委员会有关工作机构组织起草或者委托有关部门起草；
> （五）市人民政府提出的法规案，由市人民政府组织起草；
> （六）专业性较强的法规案，由常务委员会主任会议根据需要作出决定，可以吸收有关领域的专家参与起草，或者委托其他机关或者大专院校、科研机构以及专家、社会组织起草。

[第 15 条 · 第三项联名法规案 · 查看 Lean 形式化](张掖市立法条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项联名法规案。常委会组成人员至少五人联名，适用第三项起草分工。 -/
def jointDraftRoute (members : Nat) : Bool := decide (5 ≤ members)
theorem jointDraftRoute_boundary : jointDraftRoute 5 = true ∧ jointDraftRoute 4 = false := by decide
example : jointDraftRoute 6 = true := by decide
example : jointDraftRoute 2 = false := by decide
```

</details>

> 第四十五条　报请批准的法规，省人民代表大会常务委员会要求修改后另行报批的，市人民代表大会法制委员会可以根据修改意见进行审议、修改，提出报告，经常务委员会主任会议决定，由市人民代表大会或者常务委员会审议通过后，再报请批准。

[第 45 条 · 修改后重新报批 · 查看 Lean 形式化](张掖市立法条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修改后重新报批。主任会议决定后，由市人大或常委会审议通过，再报批。 -/
def resubmit (decision congressPass committeePass : Bool) : Bool := decision && (congressPass || committeePass)
theorem resubmit_boundary (a b : Bool) : resubmit false a b = false := by cases a <;> cases b <;> decide
example : resubmit true false true = true := by decide
example : resubmit true false false = false := by decide
```

</details>

> 第五十六条　市人民代表大会法制委员会、市人民代表大会有关专门委员会、常务委员会有关工作机构经审查认为市人民政府的规章同宪法、法律、行政法规和本省、市制定的法规相抵触而市人民政府不予改变或者废止的，应当向常务委员会主任会议提出予以撤销的议案、建议，由常务委员会主任会议决定提请常务委员会会议审议决定。

[第 56 条 · 撤销议案或建议 · 查看 Lean 形式化](张掖市立法条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤销议案或建议。经审查认定抵触而市政府未改变或废止的，应向主任会议提出撤销议案或建议。 -/
def proposeRevocation (conflict corrected : Bool) : Bool := conflict && !corrected
theorem proposeRevocation_boundary (c : Bool) : proposeRevocation c true = false := by cases c <;> decide
example : proposeRevocation true false = true := by decide
example : proposeRevocation false false = false := by decide
```

</details>

> 第六十三条　法规的修改、废止程序，适用本条例第四章的有关规定。

[第 63 条 · 第四章程序转引 · 查看 Lean 形式化](张掖市立法条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四章程序转引。法规修改、废止适用第四章有关规定。 -/
def chapterFour (amend repeal : Bool) : Bool := amend || repeal
theorem chapterFour_boundary (r : Bool) : chapterFour true r = true := by cases r <;> decide
example : chapterFour false true = true := by decide
example : chapterFour false false = false := by decide
```

</details>

### [张掖市城市管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0)

索引公布日 2026-10-20。

> 第三十六条　本条例自2026年10月31日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261031 day

theorem boundary : ¬ started 20261030 ∧ started 20261031 := by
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
| [张掖七彩丹霞保护条例](原文/张掖七彩丹霞保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [4](张掖七彩丹霞保护条例.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 7 条 · 社会公开](条文补录1201.lean#L13) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L15) · [第 11 条 · 普遍禁止](条文补录701.lean#L14) · [第 12 条 · 禁止行为](条文补录001.lean#L14) · [第 13 条 · 条件义务](条文补录401.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L27) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 17 条 · 义务](行为规范001.lean#L31) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 19 条 · 及时办理](条文补录1201.lean#L26) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 21 条 · 罚款区间](数值规则.lean#L11) · [22](张掖七彩丹霞保护条例.lean#L21) · [第 23 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [24](张掖七彩丹霞保护条例.lean#L31) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 26 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 27 条 · 何时开始施行](条文补录14201.lean#L14) |
| [张掖市农田防护林建设管理条例](原文/张掖市农田防护林建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [3](张掖市农田防护林建设管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 会同办理](条文补录1201.lean#L39) · [第 10 条 · 会同办理](条文补录1201.lean#L52) · [第 11 条 · 并列原则核对](条文补录1401.lean#L13) · [12](张掖市农田防护林建设管理条例.lean#L21) · [第 13 条 · 并列两项任务](条文补录1101.lean#L13) · [第 14 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 15 条 · 并列两项任务](条文补录1101.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L41) · [第 17 条 · 组织活动](条文补录1701.lean#L25) · [18](张掖市农田防护林建设管理条例.lean#L31) · [第 19 条 · 直接禁止行为](条文补录14803.lean#L13) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L10) · [21](张掖市农田防护林建设管理条例.lean#L42) · [22](张掖市农田防护林建设管理条例.lean#L52) · [第 23 条 · 并列两项任务](条文补录1101.lean#L39) · [第 24 条 · 禁止行为](条文补录001.lean#L31) · [第 25 条 · 办理程度核对](条文补录2501.lean#L13) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 27 条 · 倍数罚款](条文补录101.lean#L13) · [28](张掖市农田防护林建设管理条例.lean#L64) · [第 29 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 30 条 · 罚款区间](数值规则.lean#L27) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 33 条 · 何时开始施行](条文补录14401.lean#L14) |
| [张掖市和美乡村建设条例](原文/张掖市和美乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L38) · [第 8 条 · 义务](行为规范001.lean#L42) · [第 9 条 · 义务](行为规范001.lean#L46) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L50) · [12](张掖市和美乡村建设条例.lean#L11) · [第 13 条 · 并列两项任务](条文补录1101.lean#L52) · [第 14 条 · 义务](行为规范001.lean#L54) · [第 15 条 · 义务](行为规范001.lean#L58) · [第 16 条 · 义务](行为规范001.lean#L62) · [第 17 条 · 义务](行为规范001.lean#L66) · [第 18 条 · 义务](行为规范001.lean#L70) · [第 19 条 · 义务](行为规范001.lean#L74) · [第 20 条 · 义务](行为规范001.lean#L78) · [第 21 条 · 义务](行为规范001.lean#L82) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 23 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 24 条 · 并列两项任务](条文补录1101.lean#L65) · [第 25 条 · 义务](行为规范001.lean#L86) · [第 26 条 · 并列三项任务](条文补录1101.lean#L78) · [第 27 条 · 义务](行为规范001.lean#L90) · [第 28 条 · 义务](行为规范001.lean#L94) · [第 29 条 · 各级职责](条文补录701.lean#L27) · [第 30 条 · 各级职责](条文补录701.lean#L40) · [第 31 条 · 义务](行为规范001.lean#L98) · [第 32 条 · 加强工作](条文补录1701.lean#L38) · [第 33 条 · 义务](行为规范001.lean#L102) · [第 34 条 · 义务](行为规范001.lean#L106) · [第 35 条 · 义务](行为规范001.lean#L110) · [第 36 条 · 义务](行为规范001.lean#L114) · [第 37 条 · 义务](行为规范001.lean#L118) · [第 38 条 · 义务](行为规范001.lean#L122) · [第 39 条 · 义务](行为规范001.lean#L126) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L130) · [第 42 条 · 义务](行为规范001.lean#L134) · [第 43 条 · 鼓励职责核对](条文补录2801.lean#L26) · [第 44 条 · 加强工作](条文补录1701.lean#L51) · [第 45 条 · 义务](行为规范001.lean#L138) · [第 46 条 · 义务](行为规范001.lean#L142) · [第 47 条 · 义务](行为规范001.lean#L146) · [第 48 条 · 罚款区间](条文补录001.lean#L48) · [第 49 条 · 罚款上限](条文补录101.lean#L28) · [第 50 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 51 条 · 罚款区间](数值规则.lean#L42) · [第 52 条 · 罚款区间](条文补录001.lean#L61) · [第 53 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 54 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 55 条 · 何时开始施行](条文补录14201.lean#L28) |
| [张掖市城市绿化管理条例](原文/张掖市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 条件义务](条文补录401.lean#L80) · [第 10 条 · 义务](行为规范001.lean#L187) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 12 条 · 组织实施主体](条文补录2201.lean#L25) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 条件禁止](条文补录401.lean#L106) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 16 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 17 条 · 义务](行为规范001.lean#L191) · [第 18 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [19](张掖市城市绿化管理条例.lean#L11) · [第 20 条 · 禁止](行为规范001.lean#L195) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 23 条 · 禁止](行为规范001.lean#L199) · [24](张掖市城市绿化管理条例.lean#L31) · [第 25 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 26 条 · 禁止行为](条文补录001.lean#L152) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L77) · [28](张掖市城市绿化管理条例.lean#L48) · [第 29 条 · 义务](行为规范001.lean#L203) · [第 30 条 · 加强工作](条文补录1701.lean#L90) · [第 31 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 32 条 · 罚款区间](数值规则.lean#L55) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 35 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 38 条 · 何时开始施行](条文补录001.lean#L173) |
| [张掖市城市道路交通管理条例](原文/张掖市城市道路交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 机构身份与职责记录](条文补录14802.lean#L10) · [第 5 条 · 并列两项任务](条文补录1101.lean#L117) · [第 6 条 · 推进职责核对](条文补录2801.lean#L52) · [7](张掖市城市道路交通管理条例.lean#L11) · [第 8 条 · 加强工作](条文补录1701.lean#L103) · [第 9 条 · 编制文件](条文补录1601.lean#L90) · [第 10 条 · 并列两项任务](条文补录1101.lean#L130) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 12 条 · 禁止](行为规范001.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L119) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 16 条 · 及时办理](条文补录1201.lean#L117) · [第 17 条 · 明示主体的整句选择办理](条文补录14901.lean#L28) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L16) · [第 22 条 · 分项义务](条文补录301.lean#L14) · [第 23 条 · 分项义务](条文补录301.lean#L33) · [24](张掖市城市道路交通管理条例.lean#L24) · [第 25 条 · 并列义务](条文补录401.lean#L132) · [第 26 条 · 主体许可行为](条文补录901.lean#L12) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 28 条 · 义务](行为规范001.lean#L20) · [第 29 条 · 条件禁止](条文补录401.lean#L145) · [第 30 条 · 年满周岁](条文补录101.lean#L63) · [第 31 条 · 组织活动](条文补录1701.lean#L116) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 33 条 · 可选办理方式](条文补录3101.lean#L12) · [第 34 条 · 可选办理方式](条文补录3101.lean#L26) · [35](张掖市城市道路交通管理条例.lean#L37) · [第 36 条 · 加强工作](条文补录1701.lean#L129) · [第 37 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 38 条 · 制定编制主体](条文补录2201.lean#L38) · [第 39 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 40 条 · 鼓励事项](条文补录1501.lean#L12) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L65) · [42](张掖市城市道路交通管理条例.lean#L50) · [第 43 条 · 分项义务](条文补录301.lean#L55) · [44](张掖市城市道路交通管理条例.lean#L63) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 46 条 · 并列两项任务](条文补录1101.lean#L143) · [第 47 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [48](张掖市城市道路交通管理条例.lean#L76) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 50 条 · 并列四项任务](条文补录1101.lean#L156) · [第 51 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [52](张掖市城市道路交通管理条例.lean#L90) · [53](张掖市城市道路交通管理条例.lean#L103) · [54](张掖市城市道路交通管理条例.lean#L116) · [第 55 条 · 限期指令核对](条文补录2601.lean#L12) · [第 56 条 · 同版引条前件](条文补录10201.lean#L12) · [57](张掖市城市道路交通管理条例.lean#L129) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L104) · [59](张掖市城市道路交通管理条例.lean#L144) · [第 60 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 61 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 62 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [63](张掖市城市道路交通管理条例.lean#L157) · [64](张掖市城市道路交通管理条例.lean#L170) · [65](张掖市城市道路交通管理条例.lean#L184) · [第 66 条 · 法律法规转致](条文补录1001.lean#L117) · [第 67 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 68 条 · 何时开始施行](条文补录14201.lean#L42) |
| [张掖市大气污染防治条例](原文/张掖市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L76) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L210) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L214) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 9 条 · 并列五项任务](条文补录1101.lean#L169) · [第 10 条 · 层级履行核对](条文补录4701.lean#L28) · [第 11 条 · 层级履行核对](条文补录4701.lean#L43) · [第 12 条 · 普遍禁止](条文补录701.lean#L66) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L218) · [第 15 条 · 并列三项任务](条文补录1101.lean#L182) · [第 16 条 · 并列义务](条文补录401.lean#L158) · [第 17 条 · 义务](行为规范001.lean#L222) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 23 条 · 义务](行为规范001.lean#L226) · [第 24 条 · 分句条件义务](条文补录601.lean#L53) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 27 条 · 分句条件义务](条文补录601.lean#L79) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 31 条 · 条件禁止](条文补录401.lean#L171) · [第 32 条 · 分句条件义务](条文补录601.lean#L92) · [第 33 条 · 义务](行为规范001.lean#L230) · [第 34 条 · 普遍禁止](条文补录701.lean#L79) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 36 条 · 及时办理](条文补录1201.lean#L130) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 38 条 · 明示途径核对](条文补录2701.lean#L90) · [第 39 条 · 数量下限](条文补录101.lean#L78) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L104) · [41](张掖市大气污染防治条例.lean#L11) · [第 42 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 43 条 · 义务](行为规范001.lean#L234) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 45 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 46 条 · 健全或完善事项](条文补录1601.lean#L142) · [第 47 条 · 公示公开要求](条文补录2401.lean#L24) · [第 48 条 · 条件义务](条文补录401.lean#L184) · [第 49 条 · 分句条件义务](条文补录601.lean#L118) · [第 50 条 · 义务](行为规范001.lean#L238) · [第 51 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 52 条 · 条件禁止](条文补录401.lean#L197) · [第 53 条 · 倍数罚款](条文补录101.lean#L90) · [第 54 条 · 倍数罚款](条文补录101.lean#L106) · [第 55 条 · 罚款区间](条文补录001.lean#L186) · [第 56 条 · 任一情形](条文补录001.lean#L202) · [第 57 条 · 罚款区间](条文补录001.lean#L217) · [第 58 条 · 罚款区间](条文补录001.lean#L232) · [第 59 条 · 倍数罚款](条文补录101.lean#L120) · [第 60 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 61 条 · 罚款区间](条文补录001.lean#L245) · [第 62 条 · 罚款区间](数值规则.lean#L68) · [第 63 条 · 罚款区间](条文补录001.lean#L258) · [第 64 条 · 罚款区间](条文补录001.lean#L276) · [第 65 条 · 罚款区间](条文补录001.lean#L290) · [第 66 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 68 条 · 责任转致核对](条文补录3301.lean#L12) · [第 69 条 · 何时开始施行](条文补录14201.lean#L56) |
| [张掖市文明行为促进条例](原文/张掖市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L92) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 村居委员会职责](条文补录701.lean#L105) · [第 5 条 · 并列两项任务](条文补录1101.lean#L195) · [6](张掖市文明行为促进条例.lean#L11) · [7](张掖市文明行为促进条例.lean#L28) · [8](张掖市文明行为促进条例.lean#L48) · [9](张掖市文明行为促进条例.lean#L66) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L31) · [12](张掖市文明行为促进条例.lean#L86) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L49) · [14](张掖市文明行为促进条例.lean#L103) · [15](张掖市文明行为促进条例.lean#L117) · [第 16 条 · 并列三项任务](条文补录1101.lean#L208) · [第 17 条 · 并列两项任务](条文补录1101.lean#L221) · [第 18 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L69) · [22](张掖市文明行为促进条例.lean#L134) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 24 条 · 层级履行核对](条文补录4701.lean#L58) · [第 25 条 · 罚款区间](数值规则.lean#L81) · [第 26 条 · 罚款区间](条文补录001.lean#L305) · [第 27 条 · 罚款区间](条文补录001.lean#L319) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 29 条 · 另有规定援引核对](条文补录8001.lean#L161) · [第 30 条 · 何时开始施行](条文补录14201.lean#L70) |
| [张掖市社会信用体系建设促进条例](原文/张掖市社会信用体系建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域及另有规定](条文补录301.lean#L109) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 6 条 · 加强工作](条文补录1701.lean#L142) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 9 条 · 义务](行为规范001.lean#L245) · [第 10 条 · 义务](行为规范001.lean#L249) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 12 条 · 并列两项任务](条文补录1101.lean#L234) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 16 条 · 并列两项任务](条文补录1101.lean#L247) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 19 条 · 加强工作](条文补录1701.lean#L155) · [第 20 条 · 加强工作](条文补录1701.lean#L168) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 22 条 · 并列三项任务](条文补录1101.lean#L260) · [第 23 条 · 办理程度核对](条文补录2501.lean#L91) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 25 条 · 义务](行为规范001.lean#L253) · [第 26 条 · 义务](行为规范001.lean#L257) · [第 27 条 · 义务](行为规范001.lean#L261) · [第 28 条 · 义务](行为规范001.lean#L265) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 31 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 32 条 · 征求职责核对](条文补录2801.lean#L104) · [第 33 条 · 义务](行为规范001.lean#L269) · [第 34 条 · 可选办理方式](条文补录3101.lean#L40) · [35](张掖市社会信用体系建设促进条例.lean#L11) · [第 36 条 · 义务](行为规范001.lean#L273) · [第 37 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 38 条 · 清单许可适用](条文补录2001.lean#L13) · [第 39 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 41 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 42 条 · 清单义务适用](条文补录2001.lean#L27) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 44 条 · 适用语境与行使权利](条文补录13801.lean#L79) · [第 45 条 · 并列义务](条文补录401.lean#L210) · [第 46 条 · 期限余量](数值规则.lean#L94) · [第 47 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 48 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 49 条 · 可选行为记录](条文补录9901.lean#L12) · [第 50 条 · 会同办理](条文补录1201.lean#L156) · [第 51 条 · 两项禁止](条文补录601.lean#L144) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L156) · [53](张掖市社会信用体系建设促进条例.lean#L30) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 55 条 · 另有规定援引核对](条文补录8001.lean#L176) · [第 56 条 · 何时开始施行](条文补录14201.lean#L84) |
| [张掖市立法条例](原文/张掖市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](张掖市立法条例.lean#L11) · [第 3 条 · 法律转致](条文补录1001.lean#L182) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L280) · [第 6 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [7](张掖市立法条例.lean#L21) · [第 8 条 · 办理管理主体](条文补录2201.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L284) · [第 10 条 · 主体许可行为](条文补录901.lean#L25) · [第 11 条 · 全部条件](条文补录001.lean#L332) · [第 12 条 · 义务](行为规范001.lean#L288) · [第 13 条 · 义务](行为规范001.lean#L292) · [第 14 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [15](张掖市立法条例.lean#L31) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 18 条 · 行动时效性核对](条文补录2501.lean#L104) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 20 条 · 前件与履行记录](条文补录10701.lean#L120) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 22 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 派员职责核对](条文补录2801.lean#L117) · [第 25 条 · 决定审批主体](条文补录2201.lean#L64) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 过半数](条文补录101.lean#L134) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 29 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 30 条 · 条件义务](条文补录401.lean#L223) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 32 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 36 条 · 可选决策程序](条文补录3101.lean#L82) · [第 37 条 · 派员职责核对](条文补录2801.lean#L130) · [第 38 条 · 数量下限](条文补录101.lean#L148) · [第 39 条 · 报告报送要求](条文补录2401.lean#L37) · [第 40 条 · 阶段义务](条文补录501.lean#L28) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 43 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 44 条 · 办理管理主体](条文补录2201.lean#L77) · [45](张掖市立法条例.lean#L47) · [第 46 条 · 日数余量](条文补录001.lean#L351) · [第 47 条 · 条件义务](条文补录401.lean#L236) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 49 条 · 可选事项正反记录核对](条文补录9701.lean#L92) · [第 50 条 · 决定审批主体](条文补录2201.lean#L90) · [第 51 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 52 条 · 期限余量](数值规则.lean#L108) · [第 53 条 · 日数余量](条文补录001.lean#L364) · [第 54 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 55 条 · 条件许可行为](条文补录901.lean#L38) · [56](张掖市立法条例.lean#L57) · [第 57 条 · 义务](行为规范001.lean#L296) · [第 58 条 · 公告发布主体](条文补录2201.lean#L103) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 60 条 · 条件许可行为](条文补录901.lean#L51) · [第 61 条 · 条件义务](条文补录401.lean#L249) · [第 62 条 · 及时办理](条文补录1201.lean#L169) · [63](张掖市立法条例.lean#L67) · [第 64 条 · 条件义务](条文补录401.lean#L262) · [第 65 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 67 条 · 义务](行为规范001.lean#L300) · [第 68 条 · 义务](行为规范001.lean#L304) · [第 69 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 70 条 · 何时开始施行](条文补录14201.lean#L98) |
| [张掖市地下水管理条例](原文/张掖市地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L153) · [第 7 条 · 公示公开要求](条文补录2401.lean#L11) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 9 条 · 适应关系核对](条文补录2701.lean#L25) · [第 10 条 · 并列行为核对](条文补录2301.lean#L12) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L157) · [第 14 条 · 规定要求核对](条文补录1401.lean#L26) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 16 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 17 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 18 条 · 并列四项任务](条文补录1101.lean#L91) · [第 19 条 · 办理程度核对](条文补录2501.lean#L39) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 23 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 25 条 · 层级履行核对](条文补录4701.lean#L13) · [第 26 条 · 加强工作](条文补录1701.lean#L64) · [第 27 条 · 加强工作](条文补录1701.lean#L77) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 30 条 · 何时开始施行](条文补录001.lean#L74) |
| [张掖市城市管理条例](原文/张掖市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 5 条 · 并列义务](条文补录401.lean#L54) · [第 6 条 · 并列五项任务](条文补录1101.lean#L104) · [第 7 条 · 协调关系核对](条文补录2701.lean#L38) · [第 8 条 · 禁止](行为规范001.lean#L164) · [第 9 条 · 数量上限](条文补录101.lean#L39) · [第 10 条 · 条件义务](条文补录401.lean#L67) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L168) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L172) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 19 条 · 周期办理](条文补录1201.lean#L78) · [第 20 条 · 规划方案核对](条文补录1401.lean#L39) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 22 条 · 及时办理](条文补录1201.lean#L91) · [第 23 条 · 义务](行为规范001.lean#L176) · [第 24 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L180) · [第 26 条 · 适用语境与履行义务](条文补录14804.lean#L11) · [第 27 条 · 公告发布主体](条文补录2201.lean#L12) · [第 28 条 · 罚款区间](条文补录001.lean#L87) · [第 29 条 · 罚款区间](条文补录001.lean#L100) · [第 30 条 · 罚款区间](条文补录001.lean#L113) · [第 31 条 · 罚款区间](条文补录001.lean#L126) · [第 32 条 · 罚款区间](条文补录001.lean#L139) · [第 33 条 · 罚款上限](条文补录101.lean#L52) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 35 条 · 另有规定援引核对](条文补录8001.lean#L116) · [36](施行日期.lean#L1) |
