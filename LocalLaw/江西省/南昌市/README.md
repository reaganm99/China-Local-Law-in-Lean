# 南昌市地方性法规

[返回江西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 70 件**　共归档 70 件，其中 3 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 2,796 / 2,796 个可计条号，其中 2,729 条涉及具体规则，另有 67 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [南昌市中心城区农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8)

索引公布日 2021-10-13，施行日 2022-01-01。

> 第三十条　农贸市场开办者不得对场内经营者实行歧视性待遇或者通过设置不合理的限制性条件等形式，破坏市场经营秩序。

[第 30 条 · 场内经营秩序 · 查看 Lean 形式化](南昌市中心城区农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场内经营秩序。不得歧视场内经营者，也不得通过不合理的限制性条件破坏经营秩序。 -/
def marketOrderCompliant (discriminatory unreasonableRestriction disruptsOrder : Bool) : Bool :=
  !discriminatory && !(unreasonableRestriction && disruptsOrder)

theorem discriminatoryTreatmentFails (restriction disruption : Bool) :
    marketOrderCompliant true restriction disruption = false := by
  rfl

example : marketOrderCompliant false false true = true := by decide
example : marketOrderCompliant false true true = false := by decide
```

</details>

> 第三十一条　农贸市场内不得销售法律、法规禁止销售的野生动植物及其制品和非法捕捞的渔获物。

[第 31 条 · 场内商品销售限制 · 查看 Lean 形式化](南昌市中心城区农贸市场管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场内商品销售限制。农贸市场内不得销售法律、法规禁止销售的野生动植物及其制品或非法捕捞的渔获物。 -/
def marketSaleProhibited (inMarket prohibitedWildlifeGoods unlawfullyCaughtFish : Bool) : Prop :=
  inMarket = true ∧ (prohibitedWildlifeGoods = true ∨ unlawfullyCaughtFish = true)

theorem eitherCategoryTriggersMarketBan (inMarket prohibitedWildlifeGoods unlawfullyCaughtFish : Bool)
    (inside : inMarket = true)
    (prohibited : prohibitedWildlifeGoods = true ∨ unlawfullyCaughtFish = true) :
    marketSaleProhibited inMarket prohibitedWildlifeGoods unlawfullyCaughtFish :=
  ⟨inside, prohibited⟩

example : marketSaleProhibited true false true := by unfold marketSaleProhibited; decide
example : ¬ marketSaleProhibited false true true := by unfold marketSaleProhibited; decide
```

</details>

> 第三十二条　经营动物、动物产品的农贸市场应当具备国家规定的动物防疫条件，依法建立并落实清洗、消毒和无害化处理制度，遵守区域隔离等相关规定。

[第 32 条 · 动物产品经营市场防疫管理职责 · 查看 Lean 形式化](南昌市中心城区农贸市场管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 动物产品经营市场防疫管理职责。市场经营动物或产品须满足国家防疫条件并落实法定卫生制度 -/
def animalMarketAdministrativeCompliance (animalBusiness animalProductBusiness agriculturalMarket nationalPreventionStandards statutoryHygieneSystem : Bool) : Bool :=
  (animalBusiness || animalProductBusiness) && agriculturalMarket && nationalPreventionStandards && statutoryHygieneSystem

theorem animalMarketAdministrativeComplianceBoundary :
    animalMarketAdministrativeCompliance true true true true true = true ∧ animalMarketAdministrativeCompliance true true true true false = false := by decide

example : animalMarketAdministrativeCompliance true true true true true = true := by decide
example : animalMarketAdministrativeCompliance true true true true false = false := by decide
```

</details>

### [南昌市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498)

国家库快照版本 4028abcc6127779301612876abe03498。

> 第一条　根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》及其他有关法律法规的规定，结合工作实际，制定本规则。

[第 1 条 · 制定依据 · 查看 Lean 形式化](南昌市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。制定规则结合工作实际，并依据宪法、地方组织法和人大常委会监督法。 -/
def article1Rule (constitution organizationLaw supervisionLaw workContext : Bool) : Bool :=
  constitution && organizationLaw && supervisionLaw && workContext

theorem workContextRequired (constitution organizationLaw supervisionLaw workContext : Bool) : article1Rule constitution organizationLaw supervisionLaw workContext = true → workContext = true := by
  cases workContext <;> simp [article1Rule, Bool.and_false]

example : article1Rule true true true true = true := by decide
example : article1Rule true true true false = false := by decide
```

</details>

> 第二条　南昌市人民代表大会常务委员会（以下简称常务委员会）审议议案和报告，作出决议、决定，应当充分发扬民主，实行民主集中制的原则。

[第 2 条 · 议事原则 · 查看 Lean 形式化](南昌市人民代表大会常务委员会议事规则.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议事原则。审议议案和报告、作出决议和决定，应发扬民主并实行民主集中制。 -/
def article2Rule (democracy centralism : Bool) : Bool :=
  democracy && centralism

theorem centralismRequired (democracy centralism : Bool) : article2Rule democracy centralism = true → centralism = true := by
  cases centralism <;> simp [article2Rule, Bool.and_false]

example : article2Rule true true = true := by decide
example : article2Rule true false = false := by decide
```

</details>

> 第二十四条　常务委员会听取和审议专项工作报告、执法检查报告及其他报告的年度计划，经主任会议通过，印发常务委员会组成人员并向社会公布。

[第 24 条 · 年度计划程序 · 查看 Lean 形式化](南昌市人民代表大会常务委员会议事规则.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度计划程序。主任会议通过后，年度计划印发常委会组成人员并向社会公布。 -/
def article24Rule (approved circulated published : Bool) : Bool :=
  approved && circulated && published

theorem annualPlanPublication (approved circulated published : Bool) : article24Rule approved circulated published = true → published = true := by
  cases published <;> simp [article24Rule, Bool.and_false]

example : article24Rule true true true = true := by decide
example : article24Rule true true false = false := by decide
```

</details>

> 第三十一条　常务委员会听取的专项工作报告、国民经济和社会发展计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告及审议意见，市人民政府、市中级人民法院、市人民检察院对审议意见研究处理情况或者执行决议情况的报告，向市人民代表大会代表通报并向社会公布。

[第 31 条 · 报告审议情况公开 · 查看 Lean 形式化](南昌市人民代表大会常务委员会议事规则.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告审议情况公开。所列报告及审议意见等向市人大代表通报并向社会公布。 -/
def article31Rule (delegatesInformed publicInformed : Bool) : Bool :=
  delegatesInformed && publicInformed

theorem reportsPublished (delegatesInformed publicInformed : Bool) : article31Rule delegatesInformed publicInformed = true → publicInformed = true := by
  cases publicInformed <;> simp [article31Rule, Bool.and_false]

example : article31Rule true true = true := by decide
example : article31Rule true false = false := by decide
```

</details>

> 第三十七条　质询案在主任会议决定前，提议案人要求撤回的，质询案即行终止。
> 经主任会议决定，受质询机关答复尚未作出，提议案人要求撤回的，经主任会议同意，该质询案即行终止。

[第 37 条 · 质询案撤回 · 查看 Lean 形式化](南昌市人民代表大会常务委员会议事规则.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询案撤回。提议案人请求撤回，主任会议决定前即终止；决定后答复未作出且主任会议同意时终止。 -/
def article37Rule (requested decided answered consent : Bool) : Bool :=
  requested && (!decided || (!answered && consent))

theorem answeredQuestionNotTerminated (requested consent : Bool) : article37Rule requested true true consent = false := by
  simp [article37Rule]

example : article37Rule true false false false = true := by decide
example : article37Rule true true false false = false := by decide
```

</details>

> 第四十一条　常务委员会组成人员在常务委员会各种会议上的发言和表决，不受法律追究。
> 列席常务委员会会议的省、市人民代表大会代表在常务委员会各种会议上的发言，不受法律追究。

[第 41 条 · 会议发言与表决 · 查看 Lean 形式化](南昌市人民代表大会常务委员会议事规则.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议发言与表决。常委会组成人员的发言和表决受保护，列席省市人大代表的发言受保护。 -/
def article41Rule (inMeeting member attendingDelegate speech vote : Bool) : Bool :=
  inMeeting && ((member && (speech || vote)) || (attendingDelegate && speech))

theorem attendingDelegateSpeechProtected : article41Rule true false true true false = true := by
  decide

example : article41Rule true false true true false = true := by decide
example : article41Rule true false true false true = false := by decide
```

</details>

> 第四十五条　撤职案采用无记名投票方式，任免案采用无记名投票或者按表决器方式，逐人表决。

[第 45 条 · 表决方式 · 查看 Lean 形式化](南昌市人民代表大会常务委员会议事规则.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决方式。撤职案采用无记名投票，任免案允许无记名投票或表决器，逐人表决。 -/
def article45Rule (removal secret device individual : Bool) : Bool :=
  individual && (secret || (!removal && device))

theorem removalRequiresSecretBallot (individual : Bool) : article45Rule true false true individual = false := by
  simp [article45Rule]

example : article45Rule false false true true = true := by decide
example : article45Rule true false true true = false := by decide
```

</details>

### [南昌市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a)

国家库快照版本 4028abcc612777930161287ab3f4373a。

> 第五条　市人民代表大会会议有三分之二以上的代表出席，始得举行。

[第 5 条 · 会议出席门槛 · 查看 Lean 形式化](南昌市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议出席门槛。出席代表人数达到全体代表人数的三分之二时即满足本条出席门槛。 -/
def meetsMeetingQuorum (present total : Nat) : Prop :=
  2 * total ≤ 3 * present

theorem exactQuorumMeetsThreshold (present total : Nat)
    (boundary : 3 * present = 2 * total) :
    meetsMeetingQuorum present total := by
  unfold meetsMeetingQuorum
  exact Nat.le_of_eq boundary.symm

example : meetsMeetingQuorum 20 30 := by unfold meetsMeetingQuorum; decide
example : ¬ meetsMeetingQuorum 19 30 := by unfold meetsMeetingQuorum; decide
```

</details>

> 第七条　市人民代表大会常务委员会在市人民代表大会会议举行的15日前，应当将开会日期、地点和建议会议审议的主要事项通知代表，并予以公布。如会议议程草案中列有审议地方性法规草案的，应当将地方性法规草案及其说明同时发给代表。
> 临时召集的市人民代表大会会议不适用前款有关通知和公布时间的规定。

[第 7 条 · 会议通知和公布期限 · 查看 Lean 形式化](南昌市人民代表大会议事规则.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议通知和公布期限。常规会议的通知及公布至少提前十五日；临时召集不适用该时限。 -/
def meetsMeetingNoticeTiming (temporary : Bool) (noticeDays publicationDays : Nat) : Prop :=
  temporary = true ∨ (15 ≤ noticeDays ∧ 15 ≤ publicationDays)

theorem shortNoticeRequiresTemporaryMeeting (temporary : Bool) (noticeDays publicationDays : Nat)
    (shortNotice : noticeDays < 15)
    (compliant : meetsMeetingNoticeTiming temporary noticeDays publicationDays) :
    temporary = true := by
  rcases compliant with temporaryMeeting | ⟨enoughNotice, _⟩
  · exact temporaryMeeting
  · exact False.elim (Nat.not_le_of_gt shortNotice enoughNotice)

example : meetsMeetingNoticeTiming true 3 4 := by unfold meetsMeetingNoticeTiming; decide
example : ¬ meetsMeetingNoticeTiming false 15 14 := by unfold meetsMeetingNoticeTiming; decide
```

</details>

### [南昌市人民防空设施管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a854b5b82)

国家库快照版本 4028abcc612777930161281a854b5b82。

> 第三条　本规定所称人民防空设施包括人民防空工程和人民防空通信、警报设施。
> 人民防空工程包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室。
> 人民防空通信、警报设施，是指用于战时防空与平时防灾的指挥通信、警报信号发放、控制设备及相关的通信、供电线路、构筑物等附属设施，包括无线电台、天线、交换机、通信线缆、供电设备、电源线、终端设备、警报控制设备、警报器、警报支架、警报控制箱、防雨棚等。
> 

[第 3 条 · 设施行政定义节选 · 查看 Lean 形式化](南昌市人民防空设施管理规定.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施行政定义节选。人防工程和人防通信警报设施归入统一行政类别，并包括相关附属设施。 -/
inductive FacilityCategory where
  | civilDefenseWorks | communicationsAndWarning | coveredAttachments | unrelated
  deriving DecidableEq
def civilDefenseFacility (category : FacilityCategory) : Bool := category != .unrelated
theorem civilDefenseFacilityCategories :
    civilDefenseFacility .civilDefenseWorks = true ∧ civilDefenseFacility .communicationsAndWarning = true := by decide
example : civilDefenseFacility .coveredAttachments = true := by decide
example : civilDefenseFacility .unrelated = false := by decide
```

</details>

> 第五条　市人民防空主管部门负责全市人民防空设施监督管理工作；县、区人民防空主管部门按照职责分工负责本辖区人民防空设施监督管理工作。
> 有关行政管理部门在各自的职责范围内负责有关的人民防空设施监督管理工作。 

[第 5 条 · 一般行政监督职责 · 查看 Lean 形式化](南昌市人民防空设施管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般行政监督职责。市级主管部门负责全市监督管理，县区主管部门依分工负责本辖区监督管理，有关行政管理部门依各自职责负责。 -/
inductive OversightAuthority where
  | municipal | district | other

def hasOversightResponsibility (authority : OversightAuthority)
    (inLocalArea assignedDuty withinDepartmentDuties : Bool) : Bool :=
  match authority with
  | .municipal => true
  | .district => inLocalArea && assignedDuty
  | .other => withinDepartmentDuties

theorem districtRequiresBothConditions (inLocalArea assignedDuty withinDepartmentDuties : Bool) :
    hasOversightResponsibility .district inLocalArea assignedDuty withinDepartmentDuties = true ↔
      inLocalArea = true ∧ assignedDuty = true := by
  cases inLocalArea <;> cases assignedDuty <;> simp [hasOversightResponsibility]

example : hasOversightResponsibility .district true true false = true := by decide
example : hasOversightResponsibility .district false true true = false := by decide
```

</details>

> 第七条　扩建、改建、加固改造以及拆除人民防空工程所需费用由建设单位承担。
> 

[第 7 条 · 工程费用承担 · 查看 Lean 形式化](南昌市人民防空设施管理规定.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程费用承担。扩建、改建、加固改造或拆除的费用由建设单位承担。 -/
def civilDefenseProjectExpense (listedChangesToCivilDefenseWorks constructionUnitPays : Bool) : Bool :=
  !(listedChangesToCivilDefenseWorks) || (constructionUnitPays)
theorem civilDefenseProjectExpenseRequired (constructionUnitPays : Bool) :
    civilDefenseProjectExpense true constructionUnitPays = true ↔ constructionUnitPays = true := by
  simp [civilDefenseProjectExpense]
example : civilDefenseProjectExpense true true = true := by decide
example : civilDefenseProjectExpense true false = false := by decide
```

</details>

> 第十条　新建、改建、扩建地面设施不得妨碍人民防空工程出入口、通风口及其附属设施和人民防空通信、警报设施的安全、使用。
> 

[第 10 条 · 地面设施建设限制 · 查看 Lean 形式化](南昌市人民防空设施管理规定.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地面设施建设限制。新建改建扩建地面设施不得妨碍所列人防设施安全和使用。 -/
def surfaceProjectLimits (newRenovatedOrExpandedSurfaceFacility doesNotInterfereWithSafetyOrUseOfProtectedFacilities : Bool) : Bool :=
  !(newRenovatedOrExpandedSurfaceFacility) || (doesNotInterfereWithSafetyOrUseOfProtectedFacilities)
theorem surfaceProjectLimitsRequired (doesNotInterfereWithSafetyOrUseOfProtectedFacilities : Bool) :
    surfaceProjectLimits true doesNotInterfereWithSafetyOrUseOfProtectedFacilities = true ↔ doesNotInterfereWithSafetyOrUseOfProtectedFacilities = true := by
  simp [surfaceProjectLimits]
example : surfaceProjectLimits true true = true := by decide
example : surfaceProjectLimits true false = false := by decide
```

</details>

> 第十三条　拆除人民防空工程，建设单位应当自拆除申请批准之日起一年内，按照人民防空主管部门和城市规划部门就近确定的位置予以补建。
> 补建人民防空工程的抗力等级，按照下列规定确定：
> （一）拆除等级人民防空工程，应当补建不低于原等级的人民防空工程；
> （二）拆除非等级人民防空工程，应当补建等级以上的人民防空工程。
> 补建人民防空工程的建筑面积不得小于拆除的人民防空工程建筑面积，不得代替应建防空地下室建筑面积。
> 因地质条件复杂、不符合城市规划或者拆除的建筑面积小于一个防护单元等原因难以就近补建的，应当按照实际造价缴纳人民防空工程补偿费，由人民防空主管部门组织易地建设。
> 

[第 13 条 · 补建时限及面积节选 · 查看 Lean 形式化](南昌市人民防空设施管理规定.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补建时限及面积节选。拆除获批一年内原则上按确定位置补建，面积不得减小且不能充抵另应建设面积。法定难以就近补建情形按实际造价缴费后异地建设。 -/
def civilDefenseReplacementCompliance (removedArea replacementArea : Nat) (withinOneYear prescribedLocation offsetsOtherRequiredArea : Bool) : Bool :=
  decide (removedArea ≤ replacementArea) && withinOneYear && prescribedLocation && !offsetsOtherRequiredArea
def relocationConstructionPath (localReplacementImpossible actualCostPaid authorityOrganizesConstruction : Bool) : Bool :=
  localReplacementImpossible && actualCostPaid && authorityOrganizesConstruction
theorem replacementAreaCannotBeReduced (removedArea replacementArea : Nat) :
    civilDefenseReplacementCompliance removedArea replacementArea true true false = true ↔
    removedArea ≤ replacementArea := by simp [civilDefenseReplacementCompliance]
example : civilDefenseReplacementCompliance 20 20 true true false = true := by decide
example : civilDefenseReplacementCompliance 20 19 true true false = false := by decide
example : relocationConstructionPath true false true = false := by decide
```

</details>

> 第十九条　人民防空主管部门工作人员玩忽职守、滥用职权、徇私舞弊构成犯罪的，依法追究刑事责任；不构成犯罪的，依法给予行政处分。
> 

[第 19 条 · 工作人员责任 · 查看 Lean 形式化](南昌市人民防空设施管理规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员责任。适用本条的职务违法行为构成犯罪时依法追究刑事责任，否则依法给予行政处分。 -/
inductive StaffConsequence where
  | criminalLiability | administrativeDiscipline
  deriving DecidableEq

def staffConsequence (listedMisconduct constitutesCrime : Bool) : Option StaffConsequence :=
  if listedMisconduct then
    some (if constitutesCrime then .criminalLiability else .administrativeDiscipline)
  else none

theorem noncriminalListedMisconductReceivesDiscipline
    (listedMisconduct constitutesCrime : Bool) :
    staffConsequence listedMisconduct constitutesCrime = some .administrativeDiscipline ↔
      listedMisconduct = true ∧ constitutesCrime = false := by
  cases listedMisconduct <;> cases constitutesCrime <;> decide

example : staffConsequence true false = some .administrativeDiscipline := by decide
example : staffConsequence true true = some .criminalLiability := by decide
```

</details>

### [南昌市优化投资环境条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e)

国家库快照版本 4028abcc612777930161281b5f2b5c7e。

> 第十七条　行政机关及其工作人员不得为企业指定中介服务机构和商业保险机构，不得要求企业在指定的媒体发布广告。
> 行政机关组织企业参加的各类评比活动，不得收取任何费用。
> 行政机关组织企业参加各类培训班、学习班等需收取费用的，应当按照价格主管部门依法核定的标准收费，并报同级人民政府法制机构备案。
> 

[第 17 条 · 企业评比活动与培训收费 · 查看 Lean 形式化](南昌市优化投资环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业评比活动与培训收费。行政机关组织企业参评不得收费；组织企业参加培训等确需收费时，应符合核定标准并备案。 -/
inductive EnterpriseEvent where
  | evaluation
  | training

def eventFeeCompliant (event : EnterpriseEvent) (charges meetsRate filed : Bool) : Bool :=
  match event with
  | .evaluation => !charges
  | .training => !charges || (meetsRate && filed)

theorem evaluationChargeIsForbidden (meetsRate filed : Bool) :
    eventFeeCompliant .evaluation true meetsRate filed = false := by
  rfl

example : eventFeeCompliant .training true true true = true := by decide
example : eventFeeCompliant .training true true false = false := by decide
```

</details>

> 第三十二条　因举报实施的行政检查，行政执法人员应当持有本部门负责人签发的检查批准文书，并在检查结束后5日内报同级人民政府法制机构备案。
> 

[第 32 条 · 因举报实施检查的批准文书和备案 · 查看 Lean 形式化](南昌市优化投资环境条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因举报实施检查的批准文书和备案。因举报实施检查时，执法人员须持有本部门负责人签发的批准文书，并于检查结束后五日内备案。 -/
def complaintInspectionCompliant (signedApproval : Bool) (filingDays : Nat) : Prop :=
  signedApproval = true ∧ filingDays ≤ 5

theorem timelyFilingDoesNotReplaceApproval (filingDays : Nat)
    (compliant : complaintInspectionCompliant false filingDays) : False := by
  exact Bool.noConfusion compliant.1

example : complaintInspectionCompliant true 5 := by unfold complaintInspectionCompliant; decide
example : ¬ complaintInspectionCompliant true 6 := by unfold complaintInspectionCompliant; decide
```

</details>

### [南昌市促进发展新型墙体材料条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5)

索引公布日 2019-12-16，施行日 2019-12-16。

> 第六条　新型墙体材料的发展应用，以城市为重点，逐步向农村推广。

[第 6 条 · 城市重点与农村推广 · 查看 Lean 形式化](南昌市促进发展新型墙体材料条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市重点与农村推广。新型墙体材料的发展应用以城市为重点，并逐步向农村推广。 -/
def followsDevelopmentDirection (urbanFocus gradualRuralPromotion : Bool) : Bool :=
  urbanFocus && gradualRuralPromotion

theorem urbanFocusAloneInsufficient :
    followsDevelopmentDirection true false = false := rfl

example : followsDevelopmentDirection true true = true := rfl
example : followsDevelopmentDirection false true = false := rfl
```

</details>

### [南昌市公园条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104)

索引公布日 2019-12-16，施行日 2019-12-16。

> 第二十四条　除老、幼、病、残者代步用的非机动车外，其他车辆未经公园经营管理单位同意不得进入公园。

[第 24 条 · 未经同意的车辆入园禁令及代步车例外 · 查看 Lean 形式化](南昌市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经同意的车辆入园禁令及代步车例外。未经公园经营管理单位同意车辆不得入园，老幼病残者代步非机动车除外 -/
def parkEntryVehicleBan (parkEntry vehicle parkManagerConsent nonMotorizedVehicle mobilityAidForCoveredPerson : Bool) : Bool :=
  parkEntry && vehicle && !parkManagerConsent && !(nonMotorizedVehicle && mobilityAidForCoveredPerson)

theorem parkEntryVehicleBanBoundary :
    parkEntryVehicleBan true true false true false = true ∧ parkEntryVehicleBan true true true true false = false := by decide

example : parkEntryVehicleBan true true false true false = true := by decide
example : parkEntryVehicleBan true true true true false = false := by decide
```

</details>

### [南昌市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4)

国家库快照版本 4028abcc6127779301612818df2759a4。

> 第九条　单位和个人对于违法养犬行为，有权进行劝阻、举报和投诉。
> 公安机关等部门应当公布举报、投诉电话，接到举报、投诉后应当登记并及时处理。

[第 9 条 · 违法养犬举报、投诉受理 · 查看 Lean 形式化](南昌市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法养犬举报、投诉受理。公安机关等部门应公开举报、投诉电话，收到举报或投诉后还应登记并及时处理。 -/
def complaintHandlingCompliant (phonePublic received recorded handledTimely : Bool) : Bool :=
  phonePublic && (!received || (recorded && handledTimely))

theorem receivedComplaintRequiresRecord (phonePublic handledTimely : Bool) :
    complaintHandlingCompliant phonePublic true false handledTimely = false := by
  cases phonePublic <;> rfl

example : complaintHandlingCompliant true false false false = true := by decide
example : complaintHandlingCompliant true true true false = false := by decide
```

</details>

> 第十三条　办公场所、医院诊疗区、学校教学区、学生宿舍、单位集体宿舍、幼儿园禁止养犬。

[第 13 条 · 禁止养犬的场所 · 查看 Lean 形式化](南昌市养犬管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止养犬的场所。办公场所、医院诊疗区、学校教学区、学生及单位集体宿舍和幼儿园禁养犬 -/
def dogKeepingVenueBan (dogKeeping office hospitalTreatmentZone teachingZone studentDormitory unitDormitory kindergarten : Bool) : Bool :=
  dogKeeping && (office || hospitalTreatmentZone || teachingZone || studentDormitory || unitDormitory || kindergarten)

theorem dogKeepingVenueBanBoundary :
    dogKeepingVenueBan true true true true true true true = true ∧ dogKeepingVenueBan false true true true true true true = false := by decide

example : dogKeepingVenueBan true true true true true true true = true := by decide
example : dogKeepingVenueBan false true true true true true true = false := by decide
```

</details>

> 第二十一条　养犬登记证有效期为一年。期满后需要继续养犬的，养犬人应当在期满前一个月内，持犬只免疫证明和养犬登记证到所在地区（县）公安机关指定地点办理养犬登记续期手续。

[第 21 条 · 养犬登记续期的期限和文件 · 查看 Lean 形式化](南昌市养犬管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬登记续期的期限和文件。有效期一年，继续养犬须期满前一个月内在指定地点凭免疫证明和登记证办理 -/
def dogRegistrationRenewalRequiredDocuments (continuesDogKeeping inFinalMonthBeforeExpiry designatedDistrictCountyPoliceSite hasImmunizationProof hasDogRegistration : Bool) : Bool :=
  continuesDogKeeping && inFinalMonthBeforeExpiry && designatedDistrictCountyPoliceSite && hasImmunizationProof && hasDogRegistration

theorem dogRegistrationRenewalRequiredDocumentsBoundary :
    dogRegistrationRenewalRequiredDocuments true true true true true = true ∧ dogRegistrationRenewalRequiredDocuments true true true true false = false := by decide

example : dogRegistrationRenewalRequiredDocuments true true true true true = true := by decide
example : dogRegistrationRenewalRequiredDocuments true true true true false = false := by decide
```

</details>

> 第三十二条　公园管理单位可以在公园内开设犬只活动的公共区域，该区域应当设立相应的环卫设施以及注明区域范围、开放时间、警示事项等内容的告示牌。

[第 32 条 · 公园内开设犬只活动公共区域 · 查看 Lean 形式化](南昌市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园内开设犬只活动公共区域。开设犬只活动公共区域的公园须设置环卫设施及告示牌，告示牌须注明区域范围、开放时间和警示事项。 -/
def dogActivityAreaCompliant
    (opened hasSanitation hasSign postsBoundaries postsHours postsWarnings : Bool) : Bool :=
  !opened || (hasSanitation && hasSign && postsBoundaries && postsHours && postsWarnings)

theorem openedAreaRequiresPostedHours
    (hasSanitation hasSign postsBoundaries postsWarnings : Bool) :
    dogActivityAreaCompliant true hasSanitation hasSign postsBoundaries false postsWarnings = false := by
  simp [dogActivityAreaCompliant]

example : dogActivityAreaCompliant true true true true true true = true := by decide
example : dogActivityAreaCompliant true true false true true true = false := by decide
```

</details>

### [南昌市军山湖保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7)

国家库快照版本 4028abcc6127779301612874bd9932a7。

> 第一条　为了实施鄱阳湖生态经济区规划，加强军山湖的保护和利用，防治污染，维护和改善生态环境，促进经济和社会可持续发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国水污染防治法》以及其他有关法律、法规的规定，结合军山湖实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](南昌市军山湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例旨在实施规划、保护和利用军山湖、防治污染、改善生态及促进可持续发展。 -/
def article1Rule (implementsPlan protectsLake preventsPollution improvesEcology sustainableDevelopment : Bool) : Bool :=
  implementsPlan && protectsLake && preventsPollution && improvesEcology && sustainableDevelopment

theorem sustainabilityIsPurpose (implementsPlan protectsLake preventsPollution improvesEcology sustainableDevelopment : Bool) : article1Rule implementsPlan protectsLake preventsPollution improvesEcology sustainableDevelopment = true → sustainableDevelopment = true := by
  cases sustainableDevelopment <;> simp [article1Rule, Bool.and_false]

example : article1Rule true true true true true = true := by decide
example : article1Rule true true true true false = false := by decide
```

</details>

> 第二条　军山湖保护范围包括保护区和控制区。
> 保护区是指以吴淞高程17.00米为基准线的军山湖水域及其外延五十米的区域，北至军山湖堤；控制区是指保护区外延一千米的区域。

[第 2 条 · 湖外缓冲距离 · 查看 Lean 形式化](南昌市军山湖保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湖外缓冲距离。以既定水域基线和北界为前提，保护区外延五十米，控制区自保护区再外延一千米。 -/
def article2Rule (metresFromProtectionBoundary : Nat) : Bool :=
  metresFromProtectionBoundary ≤ 1000

theorem outsideControlDistance : article2Rule 1001 = false := by
  decide

example : article2Rule 1000 = true := by decide
example : article2Rule 1001 = false := by decide
```

</details>

> 第七条　进贤县人民政府设立军山湖保护综合协调机构，综合协调军山湖保护和利用中的重大事项，督促有关部门依法履行军山湖保护的监督管理职责。

[第 7 条 · 综合协调机构职责 · 查看 Lean 形式化](南昌市军山湖保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合协调机构职责。进贤县人民政府设立协调机构协调重大事项并督促有关部门依法履职。 -/
def article7Rule (establishedByCounty coordinatesMajorMatters supervisesDepartments : Bool) : Bool :=
  establishedByCounty && coordinatesMajorMatters && supervisesDepartments

theorem departmentOversightRequired (establishedByCounty coordinatesMajorMatters supervisesDepartments : Bool) : article7Rule establishedByCounty coordinatesMajorMatters supervisesDepartments = true → supervisesDepartments = true := by
  cases supervisesDepartments <;> simp [article7Rule, Bool.and_false]

example : article7Rule true true true = true := by decide
example : article7Rule true true false = false := by decide
```

</details>

> 第二十二条　禁止向与军山湖相连的幸福港、下埠港、池溪港和钟陵港排放未达到排放标准的生活污水和工业废水，倾倒工业废渣及农业、医疗废弃物和生活垃圾。

[第 22 条 · 污水排放 · 查看 Lean 形式化](南昌市军山湖保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污水排放。禁止向本条所列四港排放不达标的生活污水或工业废水。 -/
def article22Rule (listedHarbor domestic industrial meetsStandard : Bool) : Bool :=
  listedHarbor && (domestic || industrial) && !meetsStandard

theorem noncompliantIndustrialDischarge : article22Rule true false true false = true := by
  decide

example : article22Rule true false true false = true := by decide
example : article22Rule true false true true = false := by decide
```

</details>

> 第三十五条　违反本条例规定，在保护区内新建餐饮业项目的，由进贤县工商行政管理部门予以取缔；有违法所得的，没收违法所得。

[第 35 条 · 取缔并没收条件 · 查看 Lean 形式化](南昌市军山湖保护条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取缔并没收条件。在保护区内违规新建餐饮项目由进贤县工商行政管理部门取缔，有违法所得的并予没收。 -/
def article35Rule (inProtectionArea unlawfulNewCatering unlawfulProceeds : Bool) : Bool :=
  inProtectionArea && unlawfulNewCatering && unlawfulProceeds

theorem confiscationRequiresProceeds (inProtectionArea unlawfulNewCatering unlawfulProceeds : Bool) : article35Rule inProtectionArea unlawfulNewCatering unlawfulProceeds = true → unlawfulProceeds = true := by
  cases unlawfulProceeds <;> simp [article35Rule, Bool.and_false]

example : article35Rule true true true = true := by decide
example : article35Rule true true false = false := by decide
```

</details>

> 第三十九条　本条例自2010年7月1日起施行。

[第 39 条 · 何时开始施行 · 查看 Lean 形式化](南昌市军山湖保护条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按日期顺序编码，档案所示施行日为20100701。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article39Rule (day : Nat) : Bool :=
  20100701 ≤ day

theorem lakeRegulationStarts : article39Rule 20100701 = true := by
  decide

example : article39Rule 20100701 = true := by decide
example : article39Rule 20100630 = false := by decide
```

</details>

### [南昌市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06)

国家库快照版本 4028abcc612777930161281beea65d06。

> 第六十一条　地方性法规的名称一般分为条例、规定、办法、实施办法和规则。

[第 61 条 · 地方性法规的一般名称 · 查看 Lean 形式化](南昌市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规的一般名称。通常按条例、规定、办法、实施办法或规则命名 -/
def nanchangLocalLegislationTitle (localLegislation ordinance provision measure implementationMeasure rule : Bool) : Bool :=
  localLegislation && (ordinance || provision || measure || implementationMeasure || rule)

theorem nanchangLocalLegislationTitleBoundary :
    nanchangLocalLegislationTitle true true true true true true = true ∧ nanchangLocalLegislationTitle false true true true true true = false := by decide

example : nanchangLocalLegislationTitle true true true true true true = true := by decide
example : nanchangLocalLegislationTitle false true true true true true = false := by decide
```

</details>

### [南昌市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8)

索引公布日 2017-12-05，施行日 2018-06-01。

> 第二十条　历史风貌区保护规划应当包括以下内容：
> 1.  评估风貌区特色和历史价值，提出风貌区控制内容和保护要求；
> 2.  风貌区的保护范围，包括核心保护范围和建设控制地带；
> 3.  建筑分类保护和控制措施；
> 4.  街巷、历史环境要素的保护控制。

[第 20 条 · 历史风貌区保护规划组成 · 查看 Lean 形式化](南昌市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史风貌区保护规划组成。规划评估价值、提出保护要求、划定核心建设控制区并制定建筑街巷要素保护措施 -/
def historicCharacterAreaPlanContents (historicalAssessment protectionRequirements coreAndControlAreas buildingClassControls streetAndHistoricElementControls : Bool) : Bool :=
  historicalAssessment && protectionRequirements && coreAndControlAreas && buildingClassControls && streetAndHistoricElementControls

theorem historicCharacterAreaPlanContentsBoundary :
    historicCharacterAreaPlanContents true true true true true = true ∧ historicCharacterAreaPlanContents true true true true false = false := by decide

example : historicCharacterAreaPlanContents true true true true true = true := by decide
example : historicCharacterAreaPlanContents true true true true false = false := by decide
```

</details>

### [南昌市国有企业法定代表人任期经济责任审计条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128094dc14b36)

国家库快照版本 4028abcc61277793016128094dc14b36。

> 第一条　为了加强对国有企业法定代表人任职期间经济责任的审计监督，客观、公正评价其法定代表人经营业绩，保障国有资产的安全与增值，依据《中华人民共和国审计法》和其他有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 审计立法目的 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审计立法目的。加强任期监督，客观公正评价经营业绩，保障国有资产安全和增值。 -/
def article1Rule (auditSupervision fairEvaluation assetProtection : Bool) : Bool :=
  auditSupervision && fairEvaluation && assetProtection

theorem assetPreservationPurpose (auditSupervision fairEvaluation assetProtection : Bool) : article1Rule auditSupervision fairEvaluation assetProtection = true → assetProtection = true := by
  cases assetProtection <;> simp [article1Rule, Bool.and_false]

example : article1Rule true true true = true := by decide
example : article1Rule true true false = false := by decide
```

</details>

> 第二条　市、县、区所属国有企业（包括国有资产控股企业）法定代表人任职期间的经济责任审计，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。适用于市县区所属国有企业及国有资产控股企业法定代表人的任期经济责任审计。 -/
def article2Rule (localEnterprise stateOwnedOrControlled representativeTenureAudit : Bool) : Bool :=
  localEnterprise && stateOwnedOrControlled && representativeTenureAudit

theorem tenureAuditScope (localEnterprise stateOwnedOrControlled representativeTenureAudit : Bool) : article2Rule localEnterprise stateOwnedOrControlled representativeTenureAudit = true → representativeTenureAudit = true := by
  cases representativeTenureAudit <;> simp [article2Rule, Bool.and_false]

example : article2Rule true true true = true := by decide
example : article2Rule true true false = false := by decide
```

</details>

> 第三条　国有企业法定代表人任职期满，或者因辞职、辞聘、调动、退休、撤职、解聘等原因不再担任本职务的，应当对其任职期间内的经济责任（以下简称任期经济责任）进行审计。

[第 3 条 · 审计触发 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审计触发。法定代表人任期届满或因其他列明原因离任时进行任期经济责任审计。 -/
def article3Rule (expired otherDeparture : Bool) : Bool :=
  expired || otherDeparture

theorem expiryTriggersAudit (otherDeparture : Bool) : article3Rule true otherDeparture = true := by
  simp [article3Rule]

example : article3Rule true false = true := by decide
example : article3Rule false false = false := by decide
```

</details>

> 第四条　市、县、区人民政府审计机关负责对国有企业法定代表人任期经济责任的审计工作。

[第 4 条 · 负责机关 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负责机关。市、县、区人民政府审计机关负责审计。 -/
def article4Rule (governmentAuditOffice listedLevel : Bool) : Bool :=
  governmentAuditOffice && listedLevel

theorem districtAuditAuthority : article4Rule true true = true := by
  decide

example : article4Rule true true = true := by decide
example : article4Rule false true = false := by decide
```

</details>

> 第五条　审计机关依法独立行使对国有企业法定代表人任期经济责任审计监督权。
> 国有企业法定代表人任期经济责任审计应当客观公正、实事求是。
> 审计人员应当保守实施国有企业法定代表人任期经济责任审计中知悉的商业秘密。

[第 5 条 · 审计职责 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审计职责。审计依法独立，客观公正实事求是，审计人员保守知悉的商业秘密。 -/
def article5Rule (independent objectiveAndFair keepsSecrets : Bool) : Bool :=
  independent && objectiveAndFair && keepsSecrets

theorem auditCommercialSecrecy (independent objectiveAndFair keepsSecrets : Bool) : article5Rule independent objectiveAndFair keepsSecrets = true → keepsSecrets = true := by
  cases keepsSecrets <;> simp [article5Rule, Bool.and_false]

example : article5Rule true true true = true := by decide
example : article5Rule true true false = false := by decide
```

</details>

> 第七条　审计机关和审计人员依法实施国有企业法定代表人任期经济责任审计受法律保护。任何单位和个人不得拒绝、阻碍和干扰审计机关和审计人员依法实施审计工作，不得打击陷害审计人员。

[第 7 条 · 审计工作保护 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审计工作保护。依法审计受法律保护，禁止拒绝、阻碍、干扰以及打击陷害。 -/
def article7Rule (noObstruction noRetaliation : Bool) : Bool :=
  noObstruction && noRetaliation

theorem auditNoRetaliation (noObstruction noRetaliation : Bool) : article7Rule noObstruction noRetaliation = true → noRetaliation = true := by
  cases noRetaliation <;> simp [article7Rule, Bool.and_false]

example : article7Rule true true = true := by decide
example : article7Rule true false = false := by decide
```

</details>

> 第九条　人民政府委派的国有企业法定代表人任期经济责任审计，由同级审计机关实施。其他国有企业法定代表人任期经济责任审计，可以由审计机关实施，也可以由审计机关指定的国有企业主管部门的内部审计机构或者社会审计机构实施。
> 被指定的内部审计机构或者社会审计机构（以下简称审计机构）必须具有相应的审计资格。

[第 9 条 · 实施与资格 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施与资格。政府委派由同级审计机关实施；其他审计可由审计机关或其指定且合资格的机构实施。 -/
def article9Rule (governmentAppointed sameLevel auditOffice designated qualified : Bool) : Bool :=
  if governmentAppointed then sameLevel else auditOffice || (designated && qualified)

theorem delegatedAuditNeedsQualification : article9Rule false false false true false = false := by
  decide

example : article9Rule false false false true true = true := by decide
example : article9Rule false false false true false = false := by decide
```

</details>

> 第十条　对国有企业法定代表人任期经济责任实施审计所必需的经费，应当列入本级人民政府专项财政预算，由本级人民政府予以保证。

[第 10 条 · 经费保障 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费保障。所需经费列入本级专项财政预算并由本级政府保证。 -/
def article10Rule (specialBudget guaranteed : Bool) : Bool :=
  specialBudget && guaranteed

theorem auditFundingGuaranteed (specialBudget guaranteed : Bool) : article10Rule specialBudget guaranteed = true → guaranteed = true := by
  cases guaranteed <;> simp [article10Rule, Bool.and_false]

example : article10Rule true true = true := by decide
example : article10Rule true false = false := by decide
```

</details>

> 第十一条　实施国有企业法定代表人任期经济责任审计的审计机关和审计机构，具有下列职权：
> （一）检查被审计的国有企业法定代表人所在国有企业的会计凭证、会计账簿、会计报表以及与法定代表人任期经济责任有关的其他证明资料、文件；
> （二）就审计事项涉及的有关问题向有关单位和个人进行调查，并取得证明材料；
> （三）法律、法规规定的其他职权。

[第 11 条 · 会计资料检查 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会计资料检查。实施审计的机关或机构可检查被审计代表所在企业的会计凭证等资料。 -/
def article11Rule (auditBody enterpriseOfAuditee listedAccountingMaterial : Bool) : Bool :=
  auditBody && enterpriseOfAuditee && listedAccountingMaterial

theorem accountingInspectionScope (auditBody enterpriseOfAuditee listedAccountingMaterial : Bool) : article11Rule auditBody enterpriseOfAuditee listedAccountingMaterial = true → listedAccountingMaterial = true := by
  cases listedAccountingMaterial <;> simp [article11Rule, Bool.and_false]

example : article11Rule true true true = true := by decide
example : article11Rule true true false = false := by decide
```

</details>

> 第十三条　国有企业法定代表人任期经济责任审计的内容包括：
> （一）执行财经法律、法规的情况；
> （二）国有资产保值、增值及其他经营目标完成情况；
> （三）企业资产、负债、损益情况；
> （四）有关生产、经营、投资方面重大决策及其效益情况；
> （五）其他需要审计的事项。
> 上款第（二）项应当以人民政府或者人民政府国有资产管理部门、国有企业主管部门或者国有资产经营公司下达的国有资产保值、增值及其他经营目标为依据。
> 实施国有企业法定代表人任期经济责任审计的审计机关和审计机构在审计中，为查明有关事项，有权追溯到该国有企业法定代表人任职以前的年度，但应当分清阶段和责任人。

[第 13 条 · 追溯要求 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 追溯要求。为查明事项可追溯至任职以前年度，并应分清阶段和责任人。 -/
def article13Rule (clarifiesAuditMatter distinguishesStage distinguishesResponsiblePerson : Bool) : Bool :=
  clarifiesAuditMatter && distinguishesStage && distinguishesResponsiblePerson

theorem lookbackDistinguishesResponsibility (clarifiesAuditMatter distinguishesStage distinguishesResponsiblePerson : Bool) : article13Rule clarifiesAuditMatter distinguishesStage distinguishesResponsiblePerson = true → distinguishesResponsiblePerson = true := by
  cases distinguishesResponsiblePerson <;> simp [article13Rule, Bool.and_false]

example : article13Rule true true true = true := by decide
example : article13Rule true true false = false := by decide
```

</details>

> 第十四条　国有企业法定代表人任职期满的，提请部门应当在其任职期满30日前提请审计。
> 国有企业法定代表人因辞职、辞聘、调动、退休、撤职、解聘等原因不再担任本职务的，提请部门应当自决定或者批准之日起5日内提请审计。

[第 14 条 · 提请时限 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提请时限。期满至少提前30日提请，其他列明原因自决定或批准之日起5日内提请。 -/
def article14Rule (expiry : Bool) (days : Nat) : Bool :=
  if expiry then 30 ≤ days else days ≤ 5

theorem departureRequestLate : article14Rule false 6 = false := by
  decide

example : article14Rule true 30 = true := by decide
example : article14Rule true 29 = false := by decide
```

</details>

> 第十五条　国有企业法定代表人任职期满，或者辞职、辞聘、调动、退休的，应当先审计后离任；被撤职、解聘的，可以先撤职、解聘后审计。
> 国有企业法定代表人任期经济责任未经审计，不得解除其经济责任。

[第 15 条 · 解除经济责任 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L179)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解除经济责任。未完成任期经济责任审计，不得解除经济责任。 -/
def article15Rule (audited releasesResponsibility : Bool) : Bool :=
  !releasesResponsibility || audited

theorem releaseNeedsAudit : article15Rule false true = false := by
  decide

example : article15Rule true true = true := by decide
example : article15Rule false true = false := by decide
```

</details>

> 第十六条　审计机关或者审计机构应当在受理审计后3日内，通知被审计的国有企业法定代表人及其所在国有企业。被审计的国有企业法定代表人及其所在国有企业应当准备下列资料：
> （一）国有企业法定代表人任职期间的述职报告或者工作总结；
> （二）国有企业法定代表人任职期间的经济责任文件及其有关资料；
> （三）会计凭证、会计账簿、会计报表等有关资料；
> （四）资产、负债、损益的有关资料（含有形资产盘点清册、债权债务函证和双方确认后的详细资料）；
> （五）企业章程、合同或者协议、生产经营计划及重大决策的有关资料；
> （六）与审计事项有关的其他资料。
> 被审计的国有企业法定代表人及其所在国有企业提供的资料必须真实、完整；不得转移、隐匿、篡改、毁弃会计凭证、会计账簿、会计报表以及其他与财务收支有关的资料。

[第 16 条 · 受理后通知 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L194)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受理后通知。受理审计后应在3日内通知法定代表人与所在企业。 -/
def article16Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 3

theorem acceptanceNoticeLimit : article16Rule 4 = false := by
  decide

example : article16Rule 3 = true := by decide
example : article16Rule 4 = false := by decide
```

</details>

> 第十七条　实施审计的审计机关或者审计机构应当在实施审计3日前，以书面形式通知被审计的国有企业法定代表人及其所在国有企业。

[第 17 条 · 实施前书面通知 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L215)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施前书面通知。书面通知应在实施审计3日前发出。 -/
def article17Rule (lead : Nat) : Bool :=
  3 ≤ lead

theorem writtenNoticeLead : article17Rule 2 = false := by
  decide

example : article17Rule 3 = true := by decide
example : article17Rule 2 = false := by decide
```

</details>

> 第十八条　实施审计的审计机关或者审计机构应当在发出审计通知书之日起60日内，完成审计工作。审计事项复杂，在规定期限内不能审结的，经审计机关主要负责人批准后可以适当延长，但延长时间不得超过30日。

[第 18 条 · 审结时限 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L229)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审结时限。通知发出后60日内审结，复杂且不能按期审结经批准可延长，延长不得超过30日。 -/
def article18Rule (elapsed extension : Nat) (complex unableToFinish approved : Bool) : Bool :=
  (elapsed ≤ 60) || (complex && unableToFinish && approved && extension ≤ 30 && elapsed ≤ 60 + extension)

theorem auditMaximumDuration : article18Rule 91 30 true true true = false := by
  decide

example : article18Rule 90 30 true true true = true := by decide
example : article18Rule 61 1 true true false = false := by decide
```

</details>

> 第十九条　实施国有企业法定代表人任期经济责任审计，应当出具审计报告。
> 审计报告应当征求被审计的国有企业法定代表人及其所在国有企业的意见。被审计的国有企业法定代表人及其所在国有企业应当自收到审计报告之日起10日内，提出书面意见；逾期未提出的，视为无异议。

[第 19 条 · 书面意见期限 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L243)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面意见期限。法定代表人及所在企业应自收到报告起10日内提出书面意见。 -/
def article19Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 10

theorem auditCommentLimit : article19Rule 11 = false := by
  decide

example : article19Rule 10 = true := by decide
example : article19Rule 11 = false := by decide
```

</details>

> 第二十条　审计机关和内部审计机构实施国有企业法定代表人任期经济责任审计，应当出具审计意见书。审计机关和内部审计机构出具的审计意见书，应当自出具之日起15日内，抄送国有资产管理部门和国有企业法定代表人管理部门，并送达被审计的国有企业法定代表人及其所在国有企业。
> 内部审计机构出具的审计意见书应当同时报送指定其实施审计的审计机关。
> 社会审计机构出具的审计报告应当自出具之日起15日内，报送指定其实施审计的审计机关和国有资产管理部门、国有企业法定代表人管理部门，并送达被审计的国有企业法定代表人及其所在国有企业。

[第 20 条 · 意见书及报告的送达时限 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L258)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 意见书及报告的送达时限。相应审计文书自出具起15日内完成条文要求的送达。 -/
def article20Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 15

theorem opinionDeliveryLimit : article20Rule 16 = false := by
  decide

example : article20Rule 15 = true := by decide
example : article20Rule 16 = false := by decide
```

</details>

> 第二十一条　实施审计的审计机关、指定审计机构实施审计的审计机关或者上级审计机关发现审计意见书、社会审计机构出具的审计报告存在重大问题的，可以决定复审。
> 被审计的国有企业法定代表人及其所在国有企业对审计意见书有异议的，可以自收到审计意见书之日起15日内向实施审计的审计机关、指定审计机构实施审计的审计机关申请复审。

[第 21 条 · 异议复审申请 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L274)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 异议复审申请。对意见书有异议的当事人自收到起15日内可向规定的审计机关申请复审。 -/
def article21Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 15

theorem auditReviewRequestLimit : article21Rule 16 = false := by
  decide

example : article21Rule 15 = true := by decide
example : article21Rule 16 = false := by decide
```

</details>

> 第二十二条　审计机关对违反国家规定的财务收支的行为，应当依法作出处理、处罚的审计决定或者向有关部门、单位提出处理、处罚意见。
> 审计机构对违反国家规定的财务收支行为，认为需要处理、处罚的，应当提出处理、处罚建议书，报请指定其实施审计的审计机关决定。
> 审计决定应当自作出之日起15日内，抄送国有资产管理部门、国有企业法定代表人管理部门和有关管理部门。

[第 22 条 · 审计决定抄送期限 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L289)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审计决定抄送期限。审计决定自作出之日起15日内抄送所列管理部门。 -/
def article22Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 15

theorem decisionCopyLimit : article22Rule 16 = false := by
  decide

example : article22Rule 15 = true := by decide
example : article22Rule 16 = false := by decide
```

</details>

> 第二十三条　审计机关向有关部门、单位提出对被审计国有企业法定代表人的处理、处罚意见，有关部门、单位应当及时作出决定，并将决定书面通知审计机关。

[第 23 条 · 其他部门处理审计意见 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L305)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他部门处理审计意见。收到处理处罚意见的有关部门、单位应及时作决定并书面通知审计机关。 -/
def article23Rule (timelyDecision writtenNotice : Bool) : Bool :=
  timelyDecision && writtenNotice

theorem decisionNoticeInWriting (timelyDecision writtenNotice : Bool) : article23Rule timelyDecision writtenNotice = true → writtenNotice = true := by
  cases writtenNotice <;> simp [article23Rule, Bool.and_false]

example : article23Rule true true = true := by decide
example : article23Rule true false = false := by decide
```

</details>

> 第二十四条　国有企业法定代表人管理部门未按照本条例规定提请任期经济责任审计的，由国有资产管理部门责令其按照本条例规定提请审计；拒不提请的，对直接负责的主管人员和其他直接责任人员由有关行政主管部门或者所在单位依法给予行政处分。

[第 24 条 · 拒不提请的处分条件 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L319)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不提请的处分条件。管理部门未依法提请，国资管理部门责令提请后仍拒不提请的，直接责任人员依法受处分。 -/
def article24Rule (failedToRequest orderedToRequest refused : Bool) : Bool :=
  failedToRequest && orderedToRequest && refused

theorem failureToRequestAfterOrder (failedToRequest orderedToRequest refused : Bool) : article24Rule failedToRequest orderedToRequest refused = true → refused = true := by
  cases refused <;> simp [article24Rule, Bool.and_false]

example : article24Rule true true true = true := by decide
example : article24Rule true true false = false := by decide
```

</details>

> 第二十五条　被审计的国有企业法定代表人及有关责任人员违反本条例的规定，拒绝提供与审计事项有关资料的，或者拒绝、阻碍检查的，由审计机关责令改正，可以通报批评；拒不改正的，对被审计的国有企业法定代表人处5000元以上2万元以下罚款，对负有直接责任的主管人员和其他直接责任人员处500元以上5000元以下的罚款；审计机关认为应当给予行政处分的，可以向有关部门、单位提出处分的建议；构成犯罪的，依法追究刑事责任。
> 依照前款规定，追究责任后，国有企业法定代表人及其所在国有企业仍然应当接受任期经济责任审计。

[第 25 条 · 法定代表人罚款 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L333)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定代表人罚款。在列明情形下拒不改正的，被审计法定代表人罚款区间为5000至20000元。 -/
def article25Rule (amount : Nat) : Bool :=
  5000 ≤ amount && amount ≤ 20000

theorem representativeFineCeiling : article25Rule 20001 = false := by
  decide

example : article25Rule 5000 = true := by decide
example : article25Rule 4999 = false := by decide
```

</details>

> 第二十六条　被审计的国有企业法定代表人及有关责任人员违反本条例规定，转移、隐匿、篡改、毁弃会计凭证、会计账簿、会计报表以及其他与财务收支有关资料的，由审计机关予以制止，责令交出有关资料或者采取措施予以补救；必要时，经审计机关负责人批准，暂时封存国有企业法定代表人所在国有企业与违反国家规定的财务收支有关的账册资料。

[第 26 条 · 暂时封存条件 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L348)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂时封存条件。必要时经审计机关负责人批准，可暂时封存与所涉财务收支有关的账册资料。 -/
def article26Rule (necessary approved relatedRecords : Bool) : Bool :=
  necessary && approved && relatedRecords

theorem temporarySealingRequiresRelatedRecords (necessary approved relatedRecords : Bool) : article26Rule necessary approved relatedRecords = true → relatedRecords = true := by
  cases relatedRecords <;> simp [article26Rule, Bool.and_false]

example : article26Rule true true true = true := by decide
example : article26Rule true true false = false := by decide
```

</details>

> 第二十七条　审计机构出具不实或者虚假审计报告，或者对审计中发现的重大问题在审计报告中不予说明的，由审计机关责令改正；情节严重的，依法取消其审计资格，并予以通报批评。
> 审计人员违反本条例第五条规定，侵犯商业秘密，造成被审计单位经济损失的，依法承担赔偿责任。

[第 27 条 · 取消审计资格 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L362)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取消审计资格。审计机构出具不实虚假报告或不说明重大问题，情节严重依法取消资格并通报。 -/
def article27Rule (reportViolation serious : Bool) : Bool :=
  reportViolation && serious

theorem qualificationCancellationSeverity (reportViolation serious : Bool) : article27Rule reportViolation serious = true → serious = true := by
  cases serious <;> simp [article27Rule, Bool.and_false]

example : article27Rule true true = true := by decide
example : article27Rule true false = false := by decide
```

</details>

> 第二十八条　审计人员滥用职权、徇私舞弊、玩忽职守，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，依法给予行政处分。

[第 28 条 · 审计人员行政处分 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L377)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审计人员行政处分。审计人员滥用职权、徇私舞弊或玩忽职守，尚不构成犯罪的依法行政处分。 -/
def article28Rule (misconduct crime : Bool) : Bool :=
  misconduct && !crime

theorem administrativeDisciplineBranch (misconduct : Bool) : article28Rule misconduct true = false := by
  simp [article28Rule]

example : article28Rule true false = true := by decide
example : article28Rule true true = false := by decide
```

</details>

> 第二十九条　打击陷害审计人员，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，依法给予行政处分。

[第 29 条 · 打击陷害的行政处分分支 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L391)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 打击陷害的行政处分分支。打击陷害审计人员且尚未构成犯罪时依法行政处分。 -/
def article29Rule (retaliation crime : Bool) : Bool :=
  retaliation && !crime

theorem retaliationRequired (crime : Bool) : article29Rule false crime = false := by
  simp [article29Rule]

example : article29Rule true false = true := by decide
example : article29Rule false false = false := by decide
```

</details>

> 第三十条　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起诉讼。

[第 30 条 · 处罚救济途径 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L405)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚救济途径。当事人对行政处罚决定不服可依法申请行政复议或向人民法院起诉。 -/
def article30Rule (disputes reconsideration lawsuit : Bool) : Bool :=
  disputes && (reconsideration || lawsuit)

theorem reconsiderationAvailable : article30Rule true true false = true := by
  decide

example : article30Rule true true false = true := by decide
example : article30Rule true false false = false := by decide
```

</details>

> 第三十一条　本条例具体应用中的问题由市人民政府负责解释。

[第 31 条 · 具体应用解释 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L419)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体应用解释。本条例具体应用问题由南昌市人民政府负责解释。 -/
def article31Rule (applicationQuestion cityGovernment : Bool) : Bool :=
  applicationQuestion && cityGovernment

theorem interpretationByCityGovernment (applicationQuestion cityGovernment : Bool) : article31Rule applicationQuestion cityGovernment = true → cityGovernment = true := by
  cases cityGovernment <;> simp [article31Rule, Bool.and_false]

example : article31Rule true true = true := by decide
example : article31Rule true false = false := by decide
```

</details>

> 第三十二条　本条例自公布之日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](南昌市国有企业法定代表人任期经济责任审计条例.lean#L433)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。条例从公布之日起施行，公布日作为参数。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article32Rule (publication day : Nat) : Bool :=
  publication ≤ day

theorem auditRegulationPublicationDay (publication : Nat) : article32Rule publication publication = true := by
  simp [article32Rule]

example : article32Rule 100 100 = true := by decide
example : article32Rule 100 99 = false := by decide
```

</details>

### [南昌市城乡建设档案管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3)

索引公布日 2019-04-24，施行日 2019-04-24。

> 第一条　为了加强城乡建设档案管理，发挥城乡建设档案在城乡规划、建设及其管理中的作用，根据《中华人民共和国档案法》《中华人民共和国城乡规划法》和其他有关法律、法规的规定，结合本市实际，制定本条例。\

[第 1 条 · 立法目的 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强城建档案管理，发挥其在城乡规划、建设和管理中的作用。 -/
def article1Rule (strengthensManagement supportsPlanning supportsConstruction supportsAdministration : Bool) : Bool :=
  strengthensManagement && supportsPlanning && supportsConstruction && supportsAdministration

theorem archiveManagementPurpose (strengthensManagement supportsPlanning supportsConstruction supportsAdministration : Bool) : article1Rule strengthensManagement supportsPlanning supportsConstruction supportsAdministration = true → supportsAdministration = true := by
  cases supportsAdministration <;> simp [article1Rule, Bool.and_false]

example : article1Rule true true true true = true := by decide
example : article1Rule true true true false = false := by decide
```

</details>

> 第二条　本市城市、镇、乡、村庄规划区内的城乡建设档案（以下简称城建档案）的编制、接收、收集、整理、保管和利用，适用本条例。
> 本条例所称城建档案，是指在城乡规划、建设及其管理活动中直接形成的对国家和社会具有保存价值的文字、图纸、图表、声像、电子文件等各种载体的文件材料。\

[第 2 条 · 档案定义 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案定义。城乡规划、建设及其管理活动中直接形成且有保存价值的文件属于城建档案。 -/
def article2Rule (formedDirectly planningConstructionOrManagement preservationValue : Bool) : Bool :=
  formedDirectly && planningConstructionOrManagement && preservationValue

theorem archivePreservationValue (formedDirectly planningConstructionOrManagement preservationValue : Bool) : article2Rule formedDirectly planningConstructionOrManagement preservationValue = true → preservationValue = true := by
  cases preservationValue <;> simp [article2Rule, Bool.and_false]

example : article2Rule true true true = true := by decide
example : article2Rule true true false = false := by decide
```

</details>

> 第三条　市、县人民政府应当加强对城建档案管理工作的领导，将城建档案事业发展所需经费列入本级财政预算。\

[第 3 条 · 经费预算 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费预算。市、县政府加强领导并将档案事业发展经费列入本级预算。 -/
def article3Rule (leadsManagement includesBudgetFunding : Bool) : Bool :=
  leadsManagement && includesBudgetFunding

theorem archiveBudgetRequired (leadsManagement includesBudgetFunding : Bool) : article3Rule leadsManagement includesBudgetFunding = true → includesBudgetFunding = true := by
  cases includesBudgetFunding <;> simp [article3Rule, Bool.and_false]

example : article3Rule true true = true := by decide
example : article3Rule true false = false := by decide
```

</details>

> 第四条　市、县城建档案主管部门负责本行政区域内的城建档案管理工作，业务上接受同级档案行政管理部门的监督、指导。
> 市、县城建档案馆对城建档案实行集中管理。市城建档案馆负责东湖区、西湖区、青云谱区、青山湖区、湾里区、新建区的城建档案以及跨县（区）的城建档案的接收、收集、整理、保管和提供利用；县城建档案馆负责所辖区域内的城建档案的接收、收集、整理、保管和提供利用。\

[第 4 条 · 市档案馆接收责任 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市档案馆接收责任。市档案馆接收所列六区及跨县区的城建档案。 -/
def article4Rule (listedDistrict crossCounty : Bool) : Bool :=
  listedDistrict || crossCounty

theorem cityReceivesCrossCountyRecords (listedDistrict : Bool) : article4Rule listedDistrict true = true := by
  simp [article4Rule]

example : article4Rule false true = true := by decide
example : article4Rule false false = false := by decide
```

</details>

> 第五条　城建档案馆集中管理以下城市、镇规划区内的城建档案：
> （一）工业、民用建筑工程档案，含工厂、城镇住宅、商业、机关、学校、社会公益事业及其他公共建筑工程档案；
> （二）市政基础设施工程档案，含道路、广场、停车场、桥梁、涵洞、隧道、排水、照明、污水处理等工程档案及有关现状图；
> （三）公用基础设施工程档案，含水源地、给水管网、再生水利用、燃气、热力、电力、电讯等工程档案及有关现状图；
> （四）交通基础设施工程档案，含加油站、加气站、充电站、公共交通场站、长途客运场站、铁路运输站台、集装箱运输场站、国道和高速公路城市段、轨道交通、索道、缆车等工程档案及有关现状图；
> （五）园林建设、风景名胜建设工程档案，含绿地、公园、动物园、植物园、古树名木保护和标志性设施、雕塑等工程档案；
> （六）市容环境卫生设施建设工程档案，含公厕、垃圾压缩站、垃圾填埋场及其他重要环境卫生设施工程档案；
> （七）防洪、抗震和人防工程档案；
> （八）军事工程档案中，除军事禁区和军事管理区以外的穿越市区的地下管线走向和有关隐蔽工程的位置图；
> （九）国家规定应当归档的其他城建档案。
> 城建档案馆集中管理以下乡、村庄规划区内的城建档案：
> （一）乡镇企业建设工程档案；
> （二）乡村公共设施建设工程档案；
> （三）公益事业建设工程档案；
> （四）村民住宅集中建设工程档案；
> （五）乡、村庄规划区内国有土地上的其他建设工程档案。

[第 5 条 · 乡村公益事业建设工程档案 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村公益事业建设工程档案。乡、村庄规划区内的公益事业建设工程档案由城建档案馆集中管理。 -/
def article5Rule (ruralPlanningArea publicWelfareProject : Bool) : Bool :=
  ruralPlanningArea && publicWelfareProject

theorem ruralPublicWelfareArchiveScope (ruralPlanningArea publicWelfareProject : Bool) : article5Rule ruralPlanningArea publicWelfareProject = true → publicWelfareProject = true := by
  cases publicWelfareProject <;> simp [article5Rule, Bool.and_false]

example : article5Rule true true = true := by decide
example : article5Rule true false = false := by decide
```

</details>

> 第六条　建设工程档案由建设单位会同勘察、设计、施工、监理单位负责编制，并在建设工程竣工验收合格之日起三个月内向城建档案馆移交。\
> 停建、缓建的建设工程，建设工程档案暂由建设单位保管。\
> 建设单位被撤销的，建设工程档案应当向上级主管机构或者城建档案馆移交。\
> 国家、省重点建设项目依照国家和省有关规定组织验收和移交档案。\

[第 6 条 · 工程档案移交 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程档案移交。普通建设工程竣工验收合格之日起三个月内移交档案。 -/
def article6Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 3

theorem ordinaryArchiveHandoverLimit : article6Rule 4 = false := by
  decide

example : article6Rule 3 = true := by decide
example : article6Rule 4 = false := by decide
```

</details>

> 第七条　改建、扩建和重要部位维修的建设工程，建设单位应当会同设计、施工单位根据实际情况修改、补充原建设工程档案，并在建设工程竣工验收合格之日起三个月内将修改、补充的建设工程档案移交城建档案馆，其中结构和平面布置等改变的，应当重新编制建设工程档案。\

[第 7 条 · 改扩建档案移交 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改扩建档案移交。改建、扩建和重要部位维修工程竣工验收合格之日起三个月内移交修改补充的档案。 -/
def article7Rule (elapsed : Nat) : Bool :=
  elapsed ≤ 3

theorem modifiedArchiveHandoverLimit : article7Rule 4 = false := by
  decide

example : article7Rule 3 = true := by decide
example : article7Rule 4 = false := by decide
```

</details>

> 第九条　建设单位报送的建设工程档案应当包括建设工程准备阶段文件、监理文件、施工文件、竣工图和竣工验收文件。\

[第 9 条 · 报送材料 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报送材料。报送档案包括准备阶段、监理、施工文件、竣工图和竣工验收文件。 -/
def article9Rule (preparation supervision construction asBuilt finalAcceptance : Bool) : Bool :=
  preparation && supervision && construction && asBuilt && finalAcceptance

theorem acceptanceRecordsRequired (preparation supervision construction asBuilt finalAcceptance : Bool) : article9Rule preparation supervision construction asBuilt finalAcceptance = true → finalAcceptance = true := by
  cases finalAcceptance <;> simp [article9Rule, Bool.and_false]

example : article9Rule true true true true true = true := by decide
example : article9Rule true true true true false = false := by decide
```

</details>

> 第十条　报送建设工程档案应当符合有关技术规范并遵守下列规定：\
> （一）建设工程档案齐全；\
> （二）建设工程档案内容真实、准确地反映工程建设活动和建设工程实际状况；\
> （三）建设工程竣工图应当与建设工程实体相符，图样清晰，图表整洁，签字盖章手续完备；\
> （四）建设工程档案已经按照有关规范整理立卷。
> 建设单位在报送建设工程纸质档案的同时，应当将声像档案、电子档案一并报送，电子档案应当与纸质档案一致。
> 市、县城建档案馆定期对建设单位报送城建档案工作进行指导。\

[第 10 条 · 同步报送 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同步报送。纸质、声像、电子档案一并报送，电子档案与纸质档案一致。 -/
def article10Rule (paperSubmitted audiovisualSubmitted electronicSubmitted consistentCopies : Bool) : Bool :=
  paperSubmitted && audiovisualSubmitted && electronicSubmitted && consistentCopies

theorem electronicMatchesPaper (paperSubmitted audiovisualSubmitted electronicSubmitted consistentCopies : Bool) : article10Rule paperSubmitted audiovisualSubmitted electronicSubmitted consistentCopies = true → consistentCopies = true := by
  cases consistentCopies <;> simp [article10Rule, Bool.and_false]

example : article10Rule true true true true = true := by decide
example : article10Rule true true true false = false := by decide
```

</details>

> 第十三条　建设单位在申请办理建设工程规划许可证或者乡村建设规划许可证前，应当到城建档案馆查询施工地段地下建（构）筑物、地下管线工程档案，取得其现状资料。查询城建档案，不得收取费用。\

[第 13 条 · 查询收费 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 查询收费。查询城建档案不得收取费用。 -/
def article13Rule (fee : Nat) : Bool :=
  fee == 0

theorem archiveQueriesFree : article13Rule 1 = false := by
  decide

example : article13Rule 0 = true := by decide
example : article13Rule 1 = false := by decide
```

</details>

> 第十四条　城建档案馆应当建立健全城建档案的接收、收集、
> 整理、保管、统计、鉴定、保密和提供利用等管理制度。\

[第 14 条 · 档案管理制度 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L177)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案管理制度。档案馆应建立接收收集、整理保管、统计鉴定、保密和利用制度。 -/
def article14Rule (intake arrangement preservation statistics appraisal confidentiality access : Bool) : Bool :=
  intake && arrangement && preservation && statistics && appraisal && confidentiality && access

theorem archiveAccessSystemRequired (intake arrangement preservation statistics appraisal confidentiality access : Bool) : article14Rule intake arrangement preservation statistics appraisal confidentiality access = true → access = true := by
  cases access <;> simp [article14Rule, Bool.and_false]

example : article14Rule true true true true true true true = true := by decide
example : article14Rule true true true true true true false = false := by decide
```

</details>

> 第十五条　城建档案馆应当采取措施，保证城建档案的完好和安全。\
> 城建档案馆应当做好城建档案的防火、防盗、防虫、防潮、防霉、防鼠、防光、防尘、防磁、防有害气体等工作，保持库房适当的温度和湿度，及时抢救损坏和变质的城建档案。\

[第 15 条 · 档案保存管理 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L192)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案保存管理。档案馆保证档案完好，并及时抢救损坏和变质的档案。 -/
def article15Rule (keepsIntact timelyRescue : Bool) : Bool :=
  keepsIntact && timelyRescue

theorem damagedArchivesRescued (keepsIntact timelyRescue : Bool) : article15Rule keepsIntact timelyRescue = true → timelyRescue = true := by
  cases timelyRescue <;> simp [article15Rule, Bool.and_false]

example : article15Rule true true = true := by decide
example : article15Rule true false = false := by decide
```

</details>

> 第十六条　城建档案馆对需要永久保存的城建档案，应当采取光盘、磁盘及其他现代技术手段备份保存。
> 电子档案的存放，应当符合信息安全要求，具备载体存放环境，同时进行异地备份。\

[第 16 条 · 永久档案备份 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 永久档案备份。需永久保存的城建档案应采取技术手段备份保存。 -/
def article16Rule (permanent backedUp : Bool) : Bool :=
  !permanent || backedUp

theorem permanentArchivesNeedBackup : article16Rule true false = false := by
  decide

example : article16Rule true true = true := by decide
example : article16Rule true false = false := by decide
```

</details>

> 第十七条　城建档案馆应当充分利用城建档案信息资源，建立城建档案资料信息库、目录库，汇编城建档案综合信息，为社会提供城乡建设基础数据、城乡建设信息咨询和技术服务。\
> 城建档案馆应当定期向同级国家综合档案馆报送城建档案目录，县城建档案馆应当定期向市城建档案馆报送城建档案目录。\

[第 17 条 · 县档案馆目录报送 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县档案馆目录报送。县城建档案馆定期报送目录给同级国家综合档案馆和市城建档案馆。 -/
def article17Rule (sentRegularlyToSameLevel sentRegularlyToCity : Bool) : Bool :=
  sentRegularlyToSameLevel && sentRegularlyToCity

theorem countyCatalogueSentToCity (sentRegularlyToSameLevel sentRegularlyToCity : Bool) : article17Rule sentRegularlyToSameLevel sentRegularlyToCity = true → sentRegularlyToCity = true := by
  cases sentRegularlyToCity <;> simp [article17Rule, Bool.and_false]

example : article17Rule true true = true := by decide
example : article17Rule true false = false := by decide
```

</details>

> 第十九条　市、县人民政府应当将城建档案信息化建设纳入电子政务和政府信息化建设平台，实现信息共享。\

[第 19 条 · 档案信息化 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L237)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案信息化。市县政府将档案信息化纳入电子政务和政府信息化建设平台，并实现共享。 -/
def article19Rule (includedInGovernmentPlatform shared : Bool) : Bool :=
  includedInGovernmentPlatform && shared

theorem archiveInformationSharing (includedInGovernmentPlatform shared : Bool) : article19Rule includedInGovernmentPlatform shared = true → shared = true := by
  cases shared <;> simp [article19Rule, Bool.and_false]

example : article19Rule true true = true := by decide
example : article19Rule true false = false := by decide
```

</details>

> 第二十二条　任何单位或者个人利用城建档案，应当遵
> 守有关规定，不得涂改、伪造、损毁、丢失城建档案。\

[第 22 条 · 利用档案要求 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L251)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用档案要求。利用者应遵守有关规定，禁止涂改、伪造、损毁或丢失档案。 -/
def article22Rule (followsRules noAlteration noForgery noDestruction noLoss : Bool) : Bool :=
  followsRules && noAlteration && noForgery && noDestruction && noLoss

theorem archiveUsePreventsLoss (followsRules noAlteration noForgery noDestruction noLoss : Bool) : article22Rule followsRules noAlteration noForgery noDestruction noLoss = true → noLoss = true := by
  cases noLoss <;> simp [article22Rule, Bool.and_false]

example : article22Rule true true true true true = true := by decide
example : article22Rule true true true true false = false := by decide
```

</details>

> 第二十三条　保管、利用城建档案，应当执行有关保密的法律、法规的规定，不得泄露应当保密的城建档案内容。\

[第 23 条 · 保密义务 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L266)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保密义务。保管、利用城建档案不得泄露依法应当保密的内容。 -/
def article23Rule (mustKeepSecret disclosed : Bool) : Bool :=
  !mustKeepSecret || !disclosed

theorem confidentialDisclosureForbidden : article23Rule true true = false := by
  decide

example : article23Rule true false = true := by decide
example : article23Rule true true = false := by decide
```

</details>

> 第二十五条　违反本条例规定，有下列情形之一的，由档案行政管理部门、有关主管部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：\
> （一）涂改、伪造、损毁、丢失城建档案的；
> （二）不按照国家规定开放城建档案的；
> （三）城建档案管理人员玩忽职守、滥用职权、徇私舞弊的。\

[第 25 条 · 处分事由 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L280)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处分事由。所列事由包括涂改等档案行为、未按国家规定开放、档案管理人员失职或滥权徇私。 -/
def article25Rule (archiveTampering improperClosure staffMisconduct : Bool) : Bool :=
  archiveTampering || improperClosure || staffMisconduct

theorem failureToOpenIsListed : article25Rule false true false = true := by
  decide

example : article25Rule false true false = true := by decide
example : article25Rule false false false = false := by decide
```

</details>

> 第二十七条　本条例自公布之日起施行。2006年3月1日南昌市第十二届人民代表大会常务委员会第四十二次会议通过，2006年3月30日江西省第十届人民代表大会常务委员会第二十次会议批准的《南昌市城市建设档案管理条例》同时废止。
> 南昌市人大常委会办公厅 2019年4月24日印发

[第 27 条 · 何时开始施行 · 查看 Lean 形式化](南昌市城乡建设档案管理条例.lean#L297)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按日期顺序编码，档案所示施行日为20190424。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article27Rule (day : Nat) : Bool :=
  20190424 ≤ day

theorem archivesRegulationStarts : article27Rule 20190424 = true := by
  decide

example : article27Rule 20190424 = true := by decide
example : article27Rule 20190423 = false := by decide
```

</details>

### [南昌市城市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef)

索引公布日 2026-04-03，施行日 2026-07-01。

> 第二十一条　地下管线工程开工前，建设单位应当在开工之日七日前向沿线居民公告施工计划、工期、绕行路线和临时供水、供气方案等，并要求施工单位合理安排作业时间，降低施工对居民生活的影响，因发生灾害或者紧急事故除外。

[第 21 条 · 开工公告提前量与突发例外 · 查看 Lean 形式化](南昌市城市地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开工公告提前量与突发例外。地下管线工程开工至少七日前公告沿线居民，灾害或紧急事故除外 -/
def pipelineNoticeDue (pipelineProject disaster emergency : Bool) : Bool :=
  pipelineProject && !(disaster || emergency)

def pipelineNoticeTimely (daysBeforeStart : Nat) : Bool := decide (7 ≤ daysBeforeStart)

theorem pipelineNoticeSevenDays :
    pipelineNoticeTimely 7 = true ∧ pipelineNoticeTimely 6 = false := by decide

example : pipelineNoticeDue true false false = true := by decide
example : pipelineNoticeDue true true false = false := by decide
```

</details>

> 第五十五条　本条例自2026年7月1日起施行。

[第 55 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [南昌市城市绿化管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66)

国家库快照版本 4028abcc612777930161286d07612b66。

> 第三十八条　境外的苗木、花卉、种子和其他绿化繁殖物种，须经植物检疫机构检疫合格后方可引进。

[第 38 条 · 境外绿化繁殖材料准入 · 查看 Lean 形式化](南昌市城市绿化管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 境外绿化繁殖材料准入。境外苗木花卉种子等须经植物检疫机构检疫合格后引进 -/
def importedPlantQuarantineGate (fromAbroad listedGreeningMaterial plantQuarantineAuthority quarantinePassed : Bool) : Bool :=
  fromAbroad && listedGreeningMaterial && plantQuarantineAuthority && quarantinePassed

theorem importedPlantQuarantineGateBoundary :
    importedPlantQuarantineGate true true true true = true ∧ importedPlantQuarantineGate true true true false = false := by decide

example : importedPlantQuarantineGate true true true true = true := by decide
example : importedPlantQuarantineGate true true true false = false := by decide
```

</details>

### [南昌市城市道路管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2)

国家库快照版本 4028abcc6127779301612874b8e932a2。

> 第四十五条　违反本条例规定，擅自占用或者挖掘城市道路的，由城市道路主管部门予以制止并责令限期恢复原状，逾期不恢复原状的，由城市道路主管部门组织代为恢复，费用由责任者承担，并处以城市道路占用费或者挖掘修复费二倍的罚款，但最高不得超过二万元。

[第 45 条 · 违法占挖道路的限期恢复、追偿与罚款 · 查看 Lean 形式化](南昌市城市道路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法占挖道路的限期恢复、追偿与罚款。擅自占挖道路应责令恢复，逾期由主管部门代为恢复且责任者承担费用；罚款按占用费或修复费二倍，最高二万元 -/
def roadOccupationFine (baseFee : Nat) : Nat :=
  min (2 * baseFee) 20000

def roadRestorationExpenseDue (unauthorizedActivity expiredDeadline restored : Bool) : Bool :=
  unauthorizedActivity && expiredDeadline && !restored

theorem roadOccupationFineCap :
    roadOccupationFine 8000 = 16000 ∧ roadOccupationFine 12000 = 20000 := by decide

example : roadRestorationExpenseDue true true false = true := by decide
example : roadRestorationExpenseDue true true true = false := by decide
```

</details>

### [南昌市城市防洪条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e)

国家库快照版本 4028abcc6127779301612873a805319e。

> 第一条　为了防治洪水，防御、减轻洪涝灾害，维护人民的生命和财产安全，保障城市建设和生产顺利进行，根据《中华人民共和国防洪法》及其他有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的防洪减灾 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的防洪减灾。条例以防治洪水并防御、减轻洪涝灾害为目的之一 -/
def floodMitigationPurpose (controlsFloods addressesFloodDamage : Bool) : Bool :=
  controlsFloods && addressesFloodDamage
theorem floodMitigationPurposeCriterion : floodMitigationPurpose false true = false := by
  decide
example : floodMitigationPurpose true true = true := by decide
example : floodMitigationPurpose false true = false := by decide
```

</details>

> 第三条　本条例所称城市防洪，是指在市城市防洪规划范围内进行的防治洪水、防御或者减轻洪涝灾害的各项活动。

[第 3 条 · 城市防洪定义 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市防洪定义。活动须位于城市防洪规划范围内，且属于防治洪水、防御或减轻洪涝灾害 -/
def urbanFloodControl (inPlan controls prevents mitigates : Bool) : Bool :=
  inPlan && (controls || prevents || mitigates)
theorem urbanFloodControlCriterion (controls prevents mitigates : Bool) : urbanFloodControl false controls prevents mitigates = false := by
  rfl
example : urbanFloodControl true false false true = true := by decide
example : urbanFloodControl false true true true = false := by decide
```

</details>

> 第十五条　在河道管理范围内进行下列活动，应当按照管理权限报经水主管部门批准；涉及其他部门的，由水主管部门会同有关部门批准：
> （一）采砂、采石、取土、淘金；
> （二）爆破、钻探、挖筑鱼塘；
> （三）在河道滩地存放物料、开采地下资源。
> 从事前款所列活动，必须按照批准的范围和作业方式进行。

[第 15 条 · 列明活动的批准机关 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明活动的批准机关。涉及其他部门时由水主管部门会同有关部门批准 -/
def riverActivityApproved (waterApproved involvesOther otherApproved : Bool) : Bool :=
  waterApproved && (!involvesOther || otherApproved)
theorem riverActivityApprovedCriterion : riverActivityApproved true true false = false := by
  decide
example : riverActivityApproved true false false = true := by decide
example : riverActivityApproved true true false = false := by decide
```

</details>

> 第二十条　堤防工程管理范围按照以下规定划定：
> （一）赣东大堤、富大有堤、新洲堤，其管理范围为迎水面和背水面堤脚外不少于50米（水平距离，其中险段自压浸台脚起算，下同）；
> （二）保护耕地5万亩以上的重点堤防，其管理范围为迎水面和背水面堤脚外不少于30米；
> （三）其他堤防的管理范围为迎水面和背水面堤脚外不少于20米。
> 前款三类堤防的保护范围为管理范围边缘分别外延200米、150米、100米。

[第 20 条 · 三类堤防管理范围及外延 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类堤防管理范围及外延。按条文三类顺序核对双侧管理范围下限及保护范围外延 -/
def leveeBounds (category waterSide landSide extension : Nat) : Bool :=
  let (minimum, outer) := if category = 1 then (50, 200) else if category = 2 then (30, 150) else (20, 100)
  decide (1 ≤ category ∧ category ≤ 3 ∧ minimum ≤ waterSide ∧ minimum ≤ landSide ∧ extension = outer)
theorem leveeBoundsCriterion (a b e : Nat) : leveeBounds 1 a b e = true ↔ 50 ≤ a ∧ 50 ≤ b ∧ e = 200 := by
  simp [leveeBounds]
example : leveeBounds 2 30 30 150 = true := by decide
example : leveeBounds 2 30 29 150 = false := by decide
```

</details>

> 第二十三条　在堤防工程、水闸、泵站等城市防洪工程设施的保护范围内，禁止爆破、取土、采石、打井等危害城市防洪工程设施安全的活动。
> 在堤防工程、水闸、泵站等城市防洪工程设施的管理范围内，除禁止前款规定的活动外，禁止弃置矿渣、石渣、煤灰、泥土、垃圾，建设建筑物、构筑物，堆放物料（防汛物资除外），挖掘草皮以及挖塘、开沟、挖窑、葬坟等危害城市防洪工程设施安全的活动。

[第 23 条 · 管理范围内堆放物料 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理范围内堆放物料。禁止在管理范围内堆放非防汛物资 -/
def materialStorageProhibited (inManagementArea floodSupplies : Bool) : Bool :=
  inManagementArea && !floodSupplies
theorem materialStorageProhibitedCriterion (inManagementArea : Bool) : materialStorageProhibited inManagementArea true = false := by
  cases inManagementArea <;> rfl
example : materialStorageProhibited true false = true := by decide
example : materialStorageProhibited true true = false := by decide
```

</details>

> 第二十九条　城市防汛抗洪工作实行各级人民政府行政首长负责制，统一指挥、分级分部门负责。

[第 29 条 · 防汛抗洪工作责任制 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防汛抗洪工作责任制。实行行政首长负责制，统一指挥并分级、分部门负责 -/
def floodCommandArrangement (administrativeHeadResponsible unifiedCommand tieredResponsibility departmentalResponsibility : Bool) : Bool :=
  administrativeHeadResponsible && unifiedCommand && tieredResponsibility && departmentalResponsibility
theorem floodCommandArrangementCriterion : floodCommandArrangement false true true true = false := by
  decide
example : floodCommandArrangement true true true true = true := by decide
example : floodCommandArrangement false true true true = false := by decide
```

</details>

> 第三十二条　市城市防汛指挥机构的主要职责是：
> （一）贯彻实施有关防汛工作的法律、法规和政策，执行上级有关防汛工作的命令、指示，对城市防汛、抗洪、排涝工作进行具体部署，负责执行市城市防御洪水方案并检查下级城市防汛指挥机构贯彻执行情况，督促开展防汛宣传教育工作；
> （二）负责检查、督促下级城市防汛指挥机构的防汛组织领导、防汛队伍、物资器材、抢险措施的落实工作；
> （三）负责检查、督促所管辖河道、渠道、堤防的清障工作，对清障不力的及时进行协调、处理；
> （四）掌握水情、雨情、防洪工程运行状况，根据不同情况做出相应的部署；
> （五）指导下级城市防汛指挥机构做好防汛抢险的技术分析并提出处理方案。

[第 32 条 · 市指挥机构第三项职责 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市指挥机构第三项职责。检查督促所辖河道渠道堤防清障，并及时协调处理清障不力的情况 -/
def cityClearanceOversight (inspects supervises respondsPromptlyToInadequateClearance : Bool) : Bool :=
  inspects && supervises && respondsPromptlyToInadequateClearance
theorem cityClearanceOversightCriterion : cityClearanceOversight false true true = false := by
  decide
example : cityClearanceOversight true true true = true := by decide
example : cityClearanceOversight false true true = false := by decide
```

</details>

> 第三十三条　区城市防汛指挥机构的主要职责是：
> 1.  贯彻执行市城市防汛指挥机构防汛、抗洪、排涝工作的指示、命令、规定和部署；
> （二）负责所管辖堤防的防守和渠道、水闸、泵站等城市防洪工程设施的管理；
> （三）负责完成所管辖堤防的清障检查；
> （四）负责所管辖的防汛队伍组建、物资器材准备及抢险措施落实等工作；
> （五）负责对所辖区域内的单位、居民定期进行防洪宣传教育，普及防洪知识，提高水患意识。

[第 33 条 · 区指挥机构第五项职责 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区指挥机构第五项职责。面向辖区内单位和居民定期开展防洪宣传教育 -/
def districtFloodEducation (coversOrganizations coversResidents periodic : Bool) : Bool :=
  coversOrganizations && coversResidents && periodic
theorem districtFloodEducationCriterion : districtFloodEducation false true true = false := by
  decide
example : districtFloodEducation true true true = true := by decide
example : districtFloodEducation false true true = false := by decide
```

</details>

> 第三十四条　下列部门和机构在防汛抗洪中的主要职责是：
> （一）水主管部门负责组织防洪抢险的日常工作、城市水毁防洪工程设施的修复和技术指导工作，城市防洪工程设施的监督管理，保障运行安全以及排涝工程设施的维护管理；
> （二）水文管理机构负责及时提供雨情、水情信息和洪水的预测、预报；
> （三）气象部门负责及时提供气象预报和雨情、暴雨形势分析工作；
> （四）电力部门负责供电系统的安全运行，保障电力供应；
> （五）计划、经贸、商贸、财政、民政、物资、农业、粮食、林业等部门按照各自职责负责防汛物资、经费、燃料、生产救灾物资、救济口粮的安排和供应工作；
> （六）卫生、医药部门按照各自职责负责医疗、救护、防疫队伍的组建工作，预防控制传染病发生、蔓延工作和救灾药品供应工作；
> （七）交通部门、铁路和民航管理机构负责防汛抢险和救灾物资运输，所需车辆、船舶、飞机的调度以及铁路、公路、机场防汛抢险的组织、指挥工作；
> （八）电信部门负责通信联络和本系统通信设施的防洪抢险工作，保证汛期通信联络畅通；
> （九）公安部门负责防汛抢险的治安保卫工作和交通指挥；
> （十）环境保护部门负责进行环境保护评估；
> （十一）新闻单位负责按照规定及时发布防汛的有关信息。
> 其他有关部门负责按期完成所承担的防汛任务。

[第 34 条 · 新闻单位职责 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新闻单位职责。依规及时发布防汛有关信息 -/
def floodNewsPublication (compliesWithPublicationRules timely : Bool) : Bool :=
  compliesWithPublicationRules && timely
theorem floodNewsPublicationCriterion : floodNewsPublication false true = false := by
  decide
example : floodNewsPublication true true = true := by decide
example : floodNewsPublication false true = false := by decide
```

</details>

> 第三十八条　在紧急防汛期，城市防汛指挥机构根据防汛抗洪的需要，有权在其管辖范围内调用物资、设备、交通运输工具和人力，决定采取取土占地、砍伐林木、清除阻水障碍物和其他必要的紧急措施；必要时，公安、交通等有关部门按照城市防汛指挥机构的决定，依法实施陆地和水面交通管制。
> 依照前款规定调用的物资、设备、交通运输工具等，在汛期结束后应当及时归还；造成损坏或者无法归还的，按照国务院有关规定给予适当补偿或者作其他处理。取土占地、砍伐林木的，在汛期结束后依法向有关部门补办手续；当地人民政府对取土后的土地组织复垦，对砍伐的林木组织补种。

[第 38 条 · 调用财物的汛后归还 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调用财物的汛后归还。依法调用的财物在汛期结束后应及时归还，损坏或无法归还时另行处理 -/
def returnRequisitionedProperty (requisitioned seasonEnded damaged cannotReturn : Bool) : Bool :=
  requisitioned && seasonEnded && !damaged && !cannotReturn
theorem returnRequisitionedPropertyCriterion (requisitioned damaged cannotReturn : Bool) : returnRequisitionedProperty requisitioned false damaged cannotReturn = false := by
  cases requisitioned <;> rfl
example : returnRequisitionedProperty true true false false = true := by decide
example : returnRequisitionedProperty true false false false = false := by decide
```

</details>

> 第四十条　中国人民解放军、中国人民武装警察部队和民兵在本市执行城市防汛抗洪任务时，各级人民政府、防汛指挥机构和有关单位应当为其提供便利条件。

[第 40 条 · 防汛抗洪期间提供便利 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防汛抗洪期间提供便利。有关单位等应为列明人员在本市执行城市防汛抗洪任务提供便利 -/
def floodMissionFacilitation (listedPersonnel withinCity performingUrbanFloodResponse : Bool) : Bool :=
  listedPersonnel && withinCity && performingUrbanFloodResponse
theorem floodMissionFacilitationCriterion : floodMissionFacilitation false true true = false := by
  decide
example : floodMissionFacilitation true true true = true := by decide
example : floodMissionFacilitation false true true = false := by decide
```

</details>

> 第四十六条　违反本条例规定有下列行为之一的，由水主管部门责令停止违法行为，排除阻碍或者采取其他补救措施，对单位可以处1万元以上5万元以下的罚款；对个人可以处500元以上1万元以下的罚款：
> （一）在河道、湖泊管理范围内建设妨碍行洪的建筑物、构筑物的；
> （二）在河道、湖泊管理范围内倾倒垃圾、渣土，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪活动的；
> （三）在行洪河道内种植阻碍行洪林木和高秆作物的。

[第 46 条 · 可处罚款的主体区间 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L176)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可处罚款的主体区间。单位与个人适用不同的罚款区间，两端包括在内 -/
def floodObstructionFine (organization : Bool) (amount : Nat) : Bool :=
  if organization then decide (10000 ≤ amount ∧ amount ≤ 50000) else decide (500 ≤ amount ∧ amount ≤ 10000)
theorem floodObstructionFineCriterion (amount : Nat) : floodObstructionFine false amount = true ↔ 500 ≤ amount ∧ amount ≤ 10000 := by
  simp [floodObstructionFine]
example : floodObstructionFine true 50000 = true := by decide
example : floodObstructionFine false 10001 = false := by decide
```

</details>

> 第四十七条　违反本条例规定，未经批准在河道管理范围内采砂、采石、取土、淘金的，由水主管部门责令纠正违法行为，造成损失的，责令赔偿损失，并可以处违法所得1倍以上2倍以下的罚款。
> 违反本条例规定，未经批准在河道管理范围内进行爆破、钻探、挖筑鱼塘等活动，或者在河道滩地存放物料、开采地下资源的，由水主管部门责令纠正违法行为，恢复原貌，或者赔偿损失，或者采取补救措施，并可以处恢复原貌或者采取补救措施所需资金10%以上20%以下罚款。

[第 47 条 · 第一款违法所得倍数罚款 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款违法所得倍数罚款。第一款罚款以下限为违法所得、以上限为违法所得两倍 -/
def unauthorizedExtractionFine (proceeds amount : Nat) : Bool :=
  decide (proceeds ≤ amount ∧ amount ≤ 2 * proceeds)
theorem unauthorizedExtractionFineCriterion (proceeds amount : Nat) : unauthorizedExtractionFine proceeds amount = true ↔ proceeds ≤ amount ∧ amount ≤ 2 * proceeds := by
  simp [unauthorizedExtractionFine]
example : unauthorizedExtractionFine 300 600 = true := by decide
example : unauthorizedExtractionFine 300 601 = false := by decide
```

</details>

> 第五十一条　违反本条例规定有下列行为之一的，由水主管部门责令停止违法行为，采取补救措施，可以处1000元以上５万元以下的罚款：
> （一）在堤防工程、水闸、泵站等城市防洪工程设施管理范围内进行爆破、取土、采石、打井、堆放物料（防汛物资除外）、挖掘草皮以及挖塘、开沟、挖窑、葬坟等活动，或者弃置矿渣、石渣、煤灰、泥土、垃圾，或者建设建筑物、构筑物，危害城市防洪工程设施安全的；
> （二）在堤上行驶铁轮式、履带式或者重型车辆的。

[第 51 条 · 可处罚款区间 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L204)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可处罚款区间。条文所列违法行为可并处罚款的区间为一千元至五万元 -/
def floodFacilityFine (amount : Nat) : Bool :=
  decide (1000 ≤ amount ∧ amount ≤ 50000)
theorem floodFacilityFineCriterion (amount : Nat) : floodFacilityFine amount = true ↔ 1000 ≤ amount ∧ amount ≤ 50000 := by
  simp [floodFacilityFine]
example : floodFacilityFine 1000 = true := by decide
example : floodFacilityFine 50001 = false := by decide
```

</details>

> 第五十二条　阻碍、威胁防汛指挥机构、水主管部门和其他有关部门的工作人员依法执行职务，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，由有关主管机关或者所在单位依法给予行政处分，违反《中华人民共和国治安管理处罚法》的，由公安机关依法处罚。

[第 52 条 · 未构成犯罪的行政处分 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L218)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未构成犯罪的行政处分。阻碍或威胁依法履职且未构成犯罪时，由有关主管机关或者所在单位给予行政处分 -/
def obstructionDiscipline (obstructsOrThreatens lawfulDuty criminal : Bool) : Bool :=
  obstructsOrThreatens && lawfulDuty && !criminal
theorem obstructionDisciplineCriterion (obstructsOrThreatens lawfulDuty : Bool) : obstructionDiscipline obstructsOrThreatens lawfulDuty true = false := by
  cases obstructsOrThreatens <;> cases lawfulDuty <;> rfl
example : obstructionDiscipline true true false = true := by decide
example : obstructionDiscipline true true true = false := by decide
```

</details>

> 第五十六条　国家工作人员有下列行为之一，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，由所在单位或者主管机关给予行政处分：
> （一）滥用职权、玩忽职守、徇私舞弊，致使防汛抗洪工作遭受重大损失的；
> （二）拒不执行防御洪水方案、防汛抢险指令、防汛调度方案的；
> （三）因监管不力致使防洪工程出现质量问题，造成重大险情和损失的。

[第 56 条 · 拒不执行列明方案或指令时的处理分流 · 查看 Lean 形式化](南昌市城市防洪条例.lean#L230)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不执行列明方案或指令时的处理分流。国家工作人员有第二项行为且未构成犯罪时，由所在单位或者主管机关给予行政处分 -/
def floodOrderDiscipline (stateEmployee refusesListedOrder criminal : Bool) : Bool :=
  stateEmployee && refusesListedOrder && !criminal
theorem floodOrderDisciplineCriterion (criminal : Bool) : floodOrderDiscipline true false criminal = false := by
  rfl
example : floodOrderDiscipline true true false = true := by decide
example : floodOrderDiscipline true false false = false := by decide
```

</details>

### [南昌市娱乐场所治安管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea)

国家库快照版本 4028abcc612777930161287a138836ea。

> 第七条　娱乐场所实行治安管理责任制。

[第 7 条 · 娱乐场所的治安管理责任制 · 查看 Lean 形式化](南昌市娱乐场所治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 娱乐场所的治安管理责任制。娱乐场所是实行治安管理责任制的主体。 -/
inductive PremisesKind where
  | entertainmentVenue
  | other

def responsibilitySystemRequired : PremisesKind → Bool
  | .entertainmentVenue => true
  | .other => false

theorem entertainmentVenueHasResponsibilityDuty :
    responsibilitySystemRequired .entertainmentVenue = true := rfl

example : responsibilitySystemRequired .entertainmentVenue = true := rfl
example : responsibilitySystemRequired .other = false := rfl
```

</details>

> 第九条　娱乐场所应当符合下列治安安全防范要求：
> （一）备有应急照明装置，有两个以上标志明显的出入口，疏散通道畅通；
> （二）娱乐场所大厅光照度不得低于4勒克司，包间、包厢内不得安装可调光灯，光照度不得低于3勒克司；
> （三）在出入口等显著位置张贴禁毒、禁赌、禁止卖淫嫖娼的警示牌和举报电话。

[第 9 条 · 显著位置的警示及举报信息 · 查看 Lean 形式化](南昌市娱乐场所治安管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 显著位置的警示及举报信息。在出入口等显著位置张贴禁毒、禁赌、禁止卖淫嫖娼的警示牌和举报电话。 -/
def postingComplies (prominent antidrug antigambling antisolicitation reportingNumber : Bool) :
    Bool :=
  prominent && antidrug && antigambling && antisolicitation && reportingNumber

theorem warningsNeedReportingNumber :
    postingComplies true true true true false = false := rfl

example : postingComplies true true true true true = true := rfl
example : postingComplies false true true true true = false := rfl
```

</details>

> 第二十条　公安机关应当指导娱乐场所经营单位制定、完善治安防范制度，落实治安防范措施，发现不符合治安防范要求或者存在其他治安隐患的，应当及时下达整改通知书，限期改正。

[第 20 条 · 公安机关的指导和限期整改通知 · 查看 Lean 形式化](南昌市娱乐场所治安管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关的指导和限期整改通知。公安机关对娱乐场所经营单位承担治安防范制度与措施的指导职责；发现不达标或有其他治安隐患时，须及时下达限期整改通知。 -/
def requiresRectificationNotice (noncompliance otherHazard : Bool) : Bool :=
  noncompliance || otherHazard

theorem otherHazardTriggersRectificationNotice :
    requiresRectificationNotice false true = true := rfl

example : requiresRectificationNotice true false = true := rfl
example : requiresRectificationNotice false false = false := rfl
```

</details>

### [南昌市实施《中华人民共和国集会游行示威法》若干规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e)

国家库快照版本 4028abcc612777930161286775d5262e。

> 第四条　本市集会、游行、示威的主管机关，是集会、游行、示威举行地的区公安分局或县公安局；集会、游行、示威的地点、路线跨两个以上区、县的，主管机关为市公安局。

[第 4 条 · 集会、游行、示威的行政管辖 · 查看 Lean 形式化](南昌市实施《中华人民共和国集会游行示威法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集会、游行、示威的行政管辖。按举行地点或路线涉及的区县范围确定主管机关 -/
inductive VenueJurisdiction where
  | oneDistrict | oneCounty | multipleDistrictsOrCounties

inductive CompetentAuthority where
  | districtPublicSecurityBranch | countyPublicSecurityBureau | municipalPublicSecurityBureau
  deriving DecidableEq

def assemblyCompetentAuthority : VenueJurisdiction → CompetentAuthority
  | .oneDistrict => .districtPublicSecurityBranch
  | .oneCounty => .countyPublicSecurityBureau
  | .multipleDistrictsOrCounties => .municipalPublicSecurityBureau

theorem crossDistrictMunicipalJurisdiction :
    assemblyCompetentAuthority .multipleDistrictsOrCounties = .municipalPublicSecurityBureau := rfl

example : assemblyCompetentAuthority .oneCounty = .countyPublicSecurityBureau := rfl
example : assemblyCompetentAuthority .oneDistrict ≠ .municipalPublicSecurityBureau := by decide
```

</details>

### [南昌市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f)

索引公布日 2019-12-10，施行日 2020-01-01。

> 第一条　为了促进居家养老服务社会化发展，满足居家老年人的养老服务需求，提高老年人的生活质量，根据《中华人民共和国老年人权益保障法》《江西省实施\<中华人民共和国老年人权益保障法\>办法》等法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](南昌市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例旨在促进居家养老服务社会化，满足服务需求并提高生活质量 -/
def homeCarePurpose (socializesServices meetsHomeCareNeeds improvesQualityOfLife : Bool) : Bool :=
  socializesServices && meetsHomeCareNeeds && improvesQualityOfLife
theorem homeCarePurposeCriterion : homeCarePurpose false true true = false := by
  decide
example : homeCarePurpose true true true = true := by decide
example : homeCarePurpose false true true = false := by decide
```

</details>

> 第十六条　居家养老服务设施用房应当满足通风、采光、消防安全等条件，其功能配置应当符合国家和省有关标准；没有配置电梯的，所在楼层不得高于三层。

[第 16 条 · 养老设施楼层限制 · 查看 Lean 形式化](南昌市居家养老服务条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老设施楼层限制。没有配置电梯的用房所在楼层不得高于三层 -/
def homeCareFloor (elevator : Bool) (floor : Nat) : Bool :=
  elevator || decide (floor ≤ 3)
theorem homeCareFloorCriterion (floor : Nat) : homeCareFloor false floor = true ↔ floor ≤ 3 := by
  simp [homeCareFloor]
example : homeCareFloor false 3 = true := by decide
example : homeCareFloor false 4 = false := by decide
```

</details>

### [南昌市工业园区环境保护管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d)

索引公布日 2019-12-16，施行日 2019-12-16。

> 第十八条　工业园区总排污口、重点污染源排污口应当安装在线自动监控设施，与生态环境主管部门的监控设施联网，实行污染物排放在线监控。
> 禁止损毁或者擅自停用、改动在线自动监控设施。

[第 18 条 · 排污口监测和维护 · 查看 Lean 形式化](南昌市工业园区环境保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污口监测和维护。工业园区总排污口和重点污染源排污口须安装设施、与主管部门联网并在线监控，禁止损毁或擅停擅改。 -/
def outletMonitoringCompliance (mainOutlet keySourceOutlet installed networked monitoring
    damaged stoppedWithoutAuthorization alteredWithoutAuthorization : Bool) : Bool :=
  (!(mainOutlet || keySourceOutlet) || (installed && networked && monitoring)) &&
  !damaged && !stoppedWithoutAuthorization && !alteredWithoutAuthorization
theorem coveredOutletMonitoringCompliance (installed networked monitoring
    damaged stoppedWithoutAuthorization alteredWithoutAuthorization : Bool) :
    outletMonitoringCompliance true false installed networked monitoring damaged stoppedWithoutAuthorization alteredWithoutAuthorization = true ↔
    installed = true ∧ networked = true ∧ monitoring = true ∧ damaged = false ∧
    stoppedWithoutAuthorization = false ∧ alteredWithoutAuthorization = false := by
  cases damaged <;> cases stoppedWithoutAuthorization <;> cases alteredWithoutAuthorization <;>
    simp [outletMonitoringCompliance, Bool.and_eq_true, and_assoc]
example : outletMonitoringCompliance false true true true true false false false = true := by decide
example : outletMonitoringCompliance false true true true true false true false = false := by decide
```

</details>

### [南昌市工业节约能源监察条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8)

索引公布日 2014-09-28，施行日 2014-12-01。

> 第一条　为了规范工业节约能源监察行为，推动合理用能和节约用能，保障节约能源法律、法规的实施，根据《中华人民共和国节约能源法》和《江西省实施\<中华人民共和国节约能源法\>办法》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](南昌市工业节约能源监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。规范监察行为、推动合理和节约用能并保障节能法律法规实施 -/
def energyInspectionPurpose (regulatesInspection supportsRationalEnergyUse supportsConservation supportsImplementation : Bool) : Bool :=
  regulatesInspection && supportsRationalEnergyUse && supportsConservation && supportsImplementation
theorem energyInspectionPurposeCriterion : energyInspectionPurpose false true true true = false := by
  decide
example : energyInspectionPurpose true true true true = true := by decide
example : energyInspectionPurpose false true true true = false := by decide
```

</details>

> 第十四条　节能监察人员实施节能监察，有关单位和个人应当予以配合，如实说明情况，提供相关资料，不得隐瞒、虚构事实，不得伪造、隐匿、销毁、篡改有关资料，不得拒绝和阻挠节能监察。

[第 14 条 · 配合节能监察 · 查看 Lean 形式化](南昌市工业节约能源监察条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配合节能监察。说明情况须真实，须提供相关资料，且不得隐瞒虚构、损害资料或拒绝阻挠 -/
def inspectionCooperation (truthfulAccount providesRecords preservesFacts preservesRecords doesNotObstruct : Bool) : Bool :=
  truthfulAccount && providesRecords && preservesFacts && preservesRecords && doesNotObstruct
theorem inspectionCooperationCriterion : inspectionCooperation false true true true true = false := by
  decide
example : inspectionCooperation true true true true true = true := by decide
example : inspectionCooperation false true true true true = false := by decide
```

</details>

### [南昌市市政工程设施管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377)

国家库快照版本 4028abcc612777930161287591d53377。

> 第三条　本条例所称市政工程设施是指：
> （一）城市道路：车行道、人行道、路肩、路坡、广场、公共停车场、规划道路用地以及路名牌等附属设施；
> （二）城市桥涵：跨河桥、涵洞、立交桥、人行天桥、人行地下通道等及其附属设施；
> （三）城市排水设施：雨水管渠、污水管渠、排水（涝）泵站、污水处理工程等及其附属设施；
> （四）城市照明设施：城市道路、桥涵、街巷、住宅小区、不收费的公共绿地等处的照明设施及其附属设备。

[第 3 条 · 市政工程设施的列举分类 · 查看 Lean 形式化](南昌市市政工程设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政工程设施的列举分类。将条文点名的设施按附属关系或照明地点归入四类 -/
inductive MunicipalAsset where
  | carriageway | sidewalk | shoulder | roadSlope | square | publicParking
  | plannedRoadLand | roadNameSign | otherRoadAttachment
  | riverBridge | culvert | interchange | pedestrianBridge | pedestrianUnderpass
  | bridgeAttachment | stormwaterChannel | sewerChannel | drainagePumpStation
  | sewageTreatmentWorks | drainageAttachment
  | roadLighting | bridgeLighting | alleyLighting | residentialLighting
  | freePublicGreenLighting | lightingEquipment

inductive FacilityClass where
  | road | bridgeAndCulvert | drainage | lighting
  deriving DecidableEq

def classifyMunicipalAsset : MunicipalAsset → FacilityClass
  | .carriageway | .sidewalk | .shoulder | .roadSlope | .square | .publicParking
    | .plannedRoadLand | .roadNameSign | .otherRoadAttachment => .road
  | .riverBridge | .culvert | .interchange | .pedestrianBridge | .pedestrianUnderpass
    | .bridgeAttachment => .bridgeAndCulvert
  | .stormwaterChannel | .sewerChannel | .drainagePumpStation
    | .sewageTreatmentWorks | .drainageAttachment => .drainage
  | .roadLighting | .bridgeLighting | .alleyLighting | .residentialLighting
    | .freePublicGreenLighting | .lightingEquipment => .lighting

theorem listedFacilityClasses :
    classifyMunicipalAsset .freePublicGreenLighting = .lighting ∧
    classifyMunicipalAsset .publicParking = .road := by
  exact ⟨rfl, rfl⟩

example : classifyMunicipalAsset .pedestrianUnderpass = .bridgeAndCulvert := rfl
example : classifyMunicipalAsset .stormwaterChannel ≠ .road := by decide
```

</details>

### [南昌市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d)

索引公布日 2020-12-10，施行日 2021-05-01。

> 第十七条　使用建筑幕墙的房屋，房屋使用安全责任人应当加强对建筑幕墙的安全检查和维修、养护，发现建筑幕墙存在破损、脱落等安全隐患的，应当及时设置明显的警示标志，并采取相应防护措施。

[第 17 条 · 建筑幕墙责任 · 查看 Lean 形式化](南昌市房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑幕墙责任。使用幕墙时须加强检查、维修养护；发现隐患应及时设置明显警示标志并防护。 -/
def curtainWallCompliance (usesCurtainWall hazardFound inspection maintenance
    timelyConspicuousWarning protectiveMeasures : Bool) : Bool :=
  !usesCurtainWall || (inspection && maintenance &&
    (!hazardFound || (timelyConspicuousWarning && protectiveMeasures)))
theorem curtainWallHazardCompliance (inspection maintenance timelyConspicuousWarning protectiveMeasures : Bool) :
    curtainWallCompliance true true inspection maintenance timelyConspicuousWarning protectiveMeasures = true ↔
    inspection = true ∧ maintenance = true ∧ timelyConspicuousWarning = true ∧ protectiveMeasures = true := by
  simp [curtainWallCompliance, Bool.and_eq_true, and_assoc]
example : curtainWallCompliance true false true true false false = true := by decide
example : curtainWallCompliance true true true true true false = false := by decide
```

</details>

### [南昌市拥军优属条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d)

国家库快照版本 4028abcc61277793016128756498334d。

> 第一条　为了做好拥军优属工作，加强军政、军民团结，促进国防建设，根据《中华人民共和国国防法》《中华人民共和国兵役法》《军人抚恤优待条例》等有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 优抚相关立法目的 · 查看 Lean 形式化](南昌市拥军优属条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优抚相关立法目的。做好拥军优属工作以及加强军政军民团结属于立法目的 -/
def supportPurpose (supportsServiceFamilies supportsCivilRelations : Bool) : Bool :=
  supportsServiceFamilies && supportsCivilRelations
theorem supportPurposeCriterion : supportPurpose false true = false := by
  decide
example : supportPurpose true true = true := by decide
example : supportPurpose false true = false := by decide
```

</details>

> 第三条　本条例所称优抚对象，是指中国人民解放军和中国人民武装警察部队现役军人（以下简称现役军人）、服现役或者退出现役的残疾军人以及复员军人、退伍军人、烈士遗属、因公牺牲军人遗属、病故军人遗属、现役军人家属。

[第 3 条 · 优抚对象的军人家属类别 · 查看 Lean 形式化](南昌市拥军优属条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优抚对象的军人家属类别。烈士、因公牺牲军人和病故军人的遗属以及现役军人家属属于优抚对象 -/
def eligibleServiceFamily (martyrSurvivor dutyDeathSurvivor illnessDeathSurvivor activeServiceFamily : Bool) : Bool :=
  martyrSurvivor || dutyDeathSurvivor || illnessDeathSurvivor || activeServiceFamily
theorem eligibleServiceFamilyCriterion (a b c : Bool) : eligibleServiceFamily a b c true = true := by
  cases a <;> cases b <;> cases c <;> rfl
example : eligibleServiceFamily false false true false = true := by decide
example : eligibleServiceFamily false false false false = false := by decide
```

</details>

> 第十条　各级人民政府、有关单位和公民应当支持和配合部队完成军事训练、防卫作战、战备勤务、科研试验、国防施工、抢险救灾等任务，帮助部队解决实际问题。

[第 10 条 · 抢险救灾事项的支持和配合 · 查看 Lean 形式化](南昌市拥军优属条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抢险救灾事项的支持和配合。条文列明各级人民政府、有关单位和公民在抢险救灾任务中的支持及配合义务 -/
def disasterReliefCooperation (listedActor disasterReliefTask : Bool) : Bool :=
  listedActor && disasterReliefTask
theorem disasterReliefCooperationCriterion : disasterReliefCooperation false true = false := by
  decide
example : disasterReliefCooperation true true = true := by decide
example : disasterReliefCooperation false true = false := by decide
```

</details>

> 第十四条　部队因国防建设需要征用土地或者临时使用土地，市和县、区人民政府及其国土资源主管部门应当依法优先办理。
> 部队用国防经费和地方政府拨给的经费建造营房及其他军事设施，除法律、法规规定的税费外，不得收取其他费用。

[第 14 条 · 建造营房及其他设施的收费限制 · 查看 Lean 形式化](南昌市拥军优属条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建造营房及其他设施的收费限制。以所列国防经费和地方拨款建造时，仅能收取法律、法规规定的税费 -/
def constructionChargeBarred (specifiedConstruction coveredFunding statutoryCharge : Bool) : Bool :=
  specifiedConstruction && coveredFunding && !statutoryCharge
theorem constructionChargeBarredCriterion (construction funding : Bool) : constructionChargeBarred construction funding true = false := by
  cases construction <;> cases funding <;> rfl
example : constructionChargeBarred true true false = true := by decide
example : constructionChargeBarred true true true = false := by decide
```

</details>

> 第十六条　本市行政区域内的公路、桥梁、渡口、隧道、城市道路和公共停车场对军用机动车辆免收通行费和停车费。

[第 16 条 · 通行费和停车费减免 · 查看 Lean 形式化](南昌市拥军优属条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通行费和停车费减免。本市所列交通设施对军用机动车免收通行费和停车费 -/
def vehicleFeeExemption (insideCity listedFacility militaryMotorVehicle : Bool) : Bool :=
  insideCity && listedFacility && militaryMotorVehicle
theorem vehicleFeeExemptionCriterion : vehicleFeeExemption false true true = false := by
  decide
example : vehicleFeeExemption true true true = true := by decide
example : vehicleFeeExemption false true true = false := by decide
```

</details>

> 第十八条　残疾军人凭《中华人民共和国残疾军人证》、义务兵凭《中国人民解放军士兵证》免费乘坐市内公共汽车、电车和轨道交通工具。其他现役军人和军队退休人员免费乘坐市内公共汽车、电车和轨道交通工具，具体办法由市人民政府制定。
> 残疾军人乘坐火车、轮船、国内客机、长途汽车，按照有关规定享受票价减价优待。

[第 18 条 · 凭证免费乘坐市内公共交通 · 查看 Lean 形式化](南昌市拥军优属条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 凭证免费乘坐市内公共交通。残疾军人和义务兵凭对应证件免费乘坐列明市内交通工具 -/
def freeLocalTransitWithCredential (listedTransit disabledWithCredential conscriptWithCredential : Bool) : Bool :=
  listedTransit && (disabledWithCredential || conscriptWithCredential)
theorem freeLocalTransitWithCredentialCriterion (disabledWithCredential conscriptWithCredential : Bool) : freeLocalTransitWithCredential false disabledWithCredential conscriptWithCredential = false := by
  rfl
example : freeLocalTransitWithCredential true false true = true := by decide
example : freeLocalTransitWithCredential true false false = false := by decide
```

</details>

> 第十九条　现役军人、残疾军人、军队离退休人员持有效证件参观纪念馆、博物馆、国防和爱国主义教育基地，游览公园、动物园、旅游景点免购门票；在公共停车场临时停放自行车、摩托车，免缴停车费。

[第 19 条 · 证件与门票减免 · 查看 Lean 形式化](南昌市拥军优属条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证件与门票减免。条文所列人员持有效证件进入所列场所时免购门票 -/
def admissionExemption (eligiblePerson validCredential listedVenue : Bool) : Bool :=
  eligiblePerson && validCredential && listedVenue
theorem admissionExemptionCriterion : admissionExemption false true true = false := by
  decide
example : admissionExemption true true true = true := by decide
example : admissionExemption false true true = false := by decide
```

</details>

> 第二十三条　符合安置条件的退伍军人待安置期间，由安置退伍军人所在的县、区人民政府按照不低于当地最低生活水平的原则发给生活补助费。

[第 23 条 · 待安置期间生活补助 · 查看 Lean 形式化](南昌市拥军优属条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 待安置期间生活补助。符合安置条件的退伍军人待安置时，生活补助不低于当地最低生活水平 -/
def placementAllowanceDue (eligible awaitingPlacement : Bool) (localMinimum allowance : Nat) : Bool :=
  eligible && awaitingPlacement && decide (localMinimum ≤ allowance)
theorem placementAllowanceDueCriterion (localMinimum allowance : Nat) : placementAllowanceDue true true localMinimum allowance = true ↔ localMinimum ≤ allowance := by
  simp [placementAllowanceDue]
example : placementAllowanceDue true true 500 500 = true := by decide
example : placementAllowanceDue true true 500 499 = false := by decide
```

</details>

### [南昌市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0)

索引公布日 2018-10-26，施行日 2019-01-01。

> 第七条　单位和个人应当积极参与文明行为促进工作,国家工作人员和社会公众人物应当带头示范。

[第 7 条 · 参与促进工作与带头示范 · 查看 Lean 形式化](南昌市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参与促进工作与带头示范。单位和个人均须积极参与，国家工作人员和社会公众人物另须带头示范。 -/
inductive ParticipantKind where
  | organization
  | individual
  | stateWorker
  | publicFigure

def promotionComplies (kind : ParticipantKind) (participates leads : Bool) : Bool :=
  match kind with
  | .stateWorker | .publicFigure => participates && leads
  | .organization | .individual => participates

theorem stateWorkerMustParticipateAndLead (participates leads : Bool) :
    promotionComplies .stateWorker participates leads = true ↔
      participates = true ∧ leads = true := by
  simp [promotionComplies]

example : promotionComplies .organization true false = true := rfl
example : promotionComplies .publicFigure true false = false := rfl
```

</details>

> 第十四条　公民应当爱护公共环境,禁止实施下列行为:
> 1.  在禁止吸烟的场所吸烟；
> 2.  违反规定燃放烟花爆竹；
> （三）在街道、住宅区等公共场所搭设灵棚、停放遗体、摆设花圈挽幛、摆路祭、出水、焚烧、丢撒冥币、纸钱；
> （四）违反规定露天焚烧秸秆、落叶、树枝、枯草、垃圾等产生烟尘污染的物质或者在禁止区域露天烧烤；
> （五）随地吐痰、便溺；
> （六）乱扔垃圾、杂物；
> （七）乱涂、乱画、乱刻，随意张贴、悬挂布告、启事、广告和宣传品；
> （八）在城市市区街道、广场、公园等公共场所组织娱乐、集会等活动，使用音响器材，产生干扰周围生活环境的过大音量；
> （九）占用公共绿地种植果蔬、停泊车辆、晾晒物品；
> （十）其他损害公共环境的行为。

[第 14 条 · 公共环境中若干明示禁止行为 · 查看 Lean 形式化](南昌市文明行为促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共环境中若干明示禁止行为。处理禁烟场所吸烟、随地吐痰便溺、乱扔、随意涂写张贴、过大音量干扰、公共绿地占用及其他损害行为。各输入已包含相应违法情境。 -/
def environmentalConductProhibited
    (smokingInNoSmokingArea spittingOrRelieving littering defacingOrPosting
      excessiveNoise occupyingGreenSpace otherDamage : Bool) : Bool :=
  littering || smokingInNoSmokingArea || spittingOrRelieving || defacingOrPosting ||
    excessiveNoise || occupyingGreenSpace || otherDamage

theorem litteringIsProhibited :
    environmentalConductProhibited false false true false false false false = true := rfl

example : environmentalConductProhibited false false false false true false false = true := rfl
example : environmentalConductProhibited false false false false false false false = false := rfl
```

</details>

> 第十六条　公民应当文明出行,禁止实施下列行为:
> （一）驾驶机动车、非机动车不按照交通信号指示行驶，
> 不主动让行执行紧急任务的警车、消防车、救护车、工程救险车，乱停乱放，占用人行道、消防通道、应急车道；
> 2.  驾驶机动车随意变道、穿插、超车或者超速行驶；
> 3.  驾驶机动车以手持方式使用电话，不规范使用灯光和喇叭；
> （四）驾驶机动车，行经人行横道时不减速行驶，遇行人正在通过时不停车让行；
> （五）驾驶或者乘坐机动车时，向车外抛掷物品；
> （六）驾驶非机动车不按道行驶、逆向行驶、超速行驶，违反规定载人载物；
> （七）不按交通信号指示通行，随意横穿道路，跨越、倚坐道路隔离设施；
> （八）在车行道上拦车、停留、乞讨或者向过往车辆散发小广告、兜售花卉、饰品等物品；
> （九）其他违反文明出行的行为。

[第 16 条 · 文明出行禁止行为 · 查看 Lean 形式化](南昌市文明行为促进条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明出行禁止行为。按九项分别表示行为符合禁止条件，覆盖车辆通行、让行停车、驾驶操作、车外抛物、非机动车、横穿或隔离设施、车行道活动与其他违反文明出行的行为。 -/
def travelConductProhibited
    (trafficOrYieldViolation unsafeManeuver handheldPhoneOrImproperSignals
      crossingViolation throwingFromMotorVehicle nonmotorVehicleViolation
      pedestrianViolation roadwayActivity otherViolation : Bool) : Bool :=
  throwingFromMotorVehicle || trafficOrYieldViolation || unsafeManeuver ||
    handheldPhoneOrImproperSignals || crossingViolation || nonmotorVehicleViolation ||
    pedestrianViolation || roadwayActivity || otherViolation

theorem throwingObjectsFromMotorVehicleIsProhibited :
    travelConductProhibited false false false false true false false false false = true := rfl

example : travelConductProhibited false false false true false false false false false = true := rfl
example : travelConductProhibited false false false false false false false false false = false := rfl
```

</details>

### [南昌市森林公园管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74)

国家库快照版本 4028abcc612777930161281a796d5b74。

> 第五条　森林公园的森林应当纳入公益林保护范围，森林资源培育和保护经费应当纳入同级财政预算。
> 

[第 5 条 · 森林公园公益林与预算 · 查看 Lean 形式化](南昌市森林公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林公园公益林与预算。森林纳入公益林保护范围，资源培育和保护经费纳入同级财政预算。 -/
def forestProtectionCompliant (inPublicForestScope inSameLevelBudget : Bool) : Prop :=
  inPublicForestScope = true ∧ inSameLevelBudget = true

theorem publicForestAndBudgetRequired (inPublicForestScope inSameLevelBudget : Bool)
    (compliant : forestProtectionCompliant inPublicForestScope inSameLevelBudget) :
    inPublicForestScope = true ∧ inSameLevelBudget = true :=
  compliant

example : forestProtectionCompliant true true := by unfold forestProtectionCompliant; decide
example : ¬ forestProtectionCompliant true false := by unfold forestProtectionCompliant; decide
```

</details>

> 第十八条　森林公园的门票和服务收费标准，按照价格行政管理部门的规定执行。
> 森林公园经营机构应当从旅游经营收入中提取不低于10%的比例用于森林资源的培育和保护。
> 

[第 18 条 · 森林公园经营收入提取 · 查看 Lean 形式化](南昌市森林公园管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林公园经营收入提取。门票和服务收费按价格主管部门规定执行，森林资源培育和保护经费提取不得低于旅游经营收入的百分之十。 -/
def parkRevenueCompliant (chargesCompliant : Bool) (income earmarked : Nat) : Prop :=
  chargesCompliant = true ∧ income ≤ 10 * earmarked

theorem exactTenthSatisfiesRevenueRequirement (earmarked : Nat) :
    parkRevenueCompliant true (10 * earmarked) earmarked :=
  ⟨rfl, Nat.le_refl _⟩

example : parkRevenueCompliant true 1000 100 := by unfold parkRevenueCompliant; decide
example : ¬ parkRevenueCompliant true 1000 99 := by unfold parkRevenueCompliant; decide
```

</details>

### [南昌市殡葬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb)

国家库快照版本 4028abcc612777930161286b3a5829bb。

> 第六条　本市行政区域按照省人民政府的划定，分为实行火葬的地区和土葬改革的地区。

[第 6 条 · 省级划定的殡葬地区分类 · 查看 Lean 形式化](南昌市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级划定的殡葬地区分类。以省人民政府的划定确定属于火葬地区还是土葬改革地区。 -/
inductive ProvincialDesignation where
  | cremation
  | burialReform

def isBurialReformDistrict : ProvincialDesignation → Bool
  | .cremation => false
  | .burialReform => true

theorem cremationDesignationExcludesBurialReform :
    isBurialReformDistrict .cremation = false := rfl

example : isBurialReformDistrict .burialReform = true := rfl
example : isBurialReformDistrict .cremation = false := rfl
```

</details>

> 第二十一条　殡葬服务人员应当遵守操作规程和职业道德，实行文明服务，不得刁难丧主或者向丧主索取财物。

[第 21 条 · 殡葬服务人员的职业义务 · 查看 Lean 形式化](南昌市殡葬管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 殡葬服务人员的职业义务。应遵守操作规程和职业道德，实行文明服务，不得刁难丧主或者索取财物。操作规程本身作为外部事实。 -/
def serviceComplies (followsRules professionalEthics courteous harasses solicits : Bool) :
    Bool :=
  followsRules && professionalEthics && courteous && !harasses && !solicits

theorem solicitationDefeatsCompliance (followsRules professionalEthics courteous harasses : Bool) :
    serviceComplies followsRules professionalEthics courteous harasses true = false := by
  simp [serviceComplies]

example : serviceComplies true true true false false = true := rfl
example : serviceComplies true true true true false = false := rfl
```

</details>

> 第三十八条　违反本条例规定，在市和县（区）人民政府所在地的镇城市规划区范围内有下列行为之一的，由民政主管部门或者有管理职权的其他行政部门责令改正，违反《中华人民共和国治安管理处罚法》的，由公安机关依法处罚：
> 1.  在公共场所搭设灵棚、停放遗体、摆设花圈挽幛的；
> （二）在殡仪馆、火葬场、公墓、骨灰堂以外吹奏丧事鼓乐的；
> （三）摆路祭、出水的。

[第 38 条 · 规划区内列举行为的责令改正与处罚 · 查看 Lean 形式化](南昌市殡葬管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划区内列举行为的责令改正与处罚。以已处于指定镇城市规划区为前提，区分公共场所殡葬布置、指定场所外吹奏、摆路祭或出水。责令改正由民政主管部门或其他有职权行政部门作出；违反治安管理处罚法时由公安机关依法处罚。 -/
def requiresCorrection (inPlanningArea publicFuneralSetup musicOutsideSites roadsideRites : Bool) :
    Bool :=
  inPlanningArea && (publicFuneralSetup || musicOutsideSites || roadsideRites)

def requiresPolicePenalty (correctionTriggered publicSecurityLawViolation : Bool) : Bool :=
  correctionTriggered && publicSecurityLawViolation

theorem listedConductRequiresCorrection (musicOutsideSites roadsideRites : Bool) :
    requiresCorrection true true musicOutsideSites roadsideRites = true := rfl

example : requiresCorrection false true true true = false := rfl
example : requiresPolicePenalty (requiresCorrection true false true false) false = false := rfl
example : requiresPolicePenalty (requiresCorrection true false false true) true = true := rfl
```

</details>

### [南昌市消防条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25)

国家库快照版本 4028abcc612777930161281b11205c25。

> 第三条　消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络，实施网格化管理。

[第 3 条 · 消防工作的行政组织原则及制度 · 查看 Lean 形式化](南昌市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防工作的行政组织原则及制度。核对政府统一领导、部门依法监管、单位全面负责、公民参与及责任制、社会化网络和网格化管理 -/
structure FireGovernance where
  unifiedGovernmentLeadership : Bool
  lawfulDepartmentOversight : Bool
  fullInstitutionalResponsibility : Bool
  activePublicParticipation : Bool
  responsibilitySystem : Bool
  socialNetwork : Bool
  gridManagement : Bool

def fireGovernanceOrganized (g : FireGovernance) : Bool :=
  g.unifiedGovernmentLeadership && g.lawfulDepartmentOversight &&
    g.fullInstitutionalResponsibility && g.activePublicParticipation &&
    g.responsibilitySystem && g.socialNetwork && g.gridManagement

theorem lawfulOversightRequired (g : FireGovernance)
    (h : g.lawfulDepartmentOversight = false) :
    fireGovernanceOrganized g = false := by
  simp [fireGovernanceOrganized, h]

example : fireGovernanceOrganized ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : fireGovernanceOrganized ⟨true, true, true, true, true, true, false⟩ = false := rfl
```

</details>

### [南昌市涉及国家安全事项建设项目管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b)

国家库快照版本 4028abcc6127779301612817ebab588b。

> 第十三条　市国家安全机关在审查决定中提出设置安全技术防范设施要求的，建设单位应当将安全技术防范设施作为建设项目的组成部分，统一规划、设计和施工，所需费用纳入建设项目预算。

[第 13 条 · 审查决定与建设单位责任 · 查看 Lean 形式化](南昌市涉及国家安全事项建设项目管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审查决定与建设单位责任。审查决定要求配置设施时，建设单位须统一纳入项目规划、设计、施工及预算。 -/
def reviewedProjectCompliance (reviewRequiresFacility plan design construction budget : Bool) : Bool :=
  !reviewRequiresFacility || (plan && design && construction && budget)
theorem reviewConditionIntegratedIntoProject (plan design construction budget : Bool) :
    reviewedProjectCompliance true plan design construction budget = true ↔
    plan = true ∧ design = true ∧ construction = true ∧ budget = true := by
  simp [reviewedProjectCompliance, Bool.and_eq_true, and_assoc]
example : reviewedProjectCompliance true true true true true = true := by decide
example : reviewedProjectCompliance true true true true false = false := by decide
```

</details>

> 第十五条　涉及国家安全事项建设项目投入使用后，建设单位或者使用单位应当保障安全技术防范设施正常运行，并按照市国家安全机关的要求建立维护国家安全责任制，支持、配合国家安全机关开展工作。

[第 15 条 · 投入使用后的责任 · 查看 Lean 形式化](南昌市涉及国家安全事项建设项目管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投入使用后的责任。投入使用后，责任单位须保障设施正常运行、建立责任制并支持配合主管机关工作。 -/
def projectPostUseCompliance (inUse operating responsibilitySystem cooperates : Bool) : Bool :=
  !inUse || (operating && responsibilitySystem && cooperates)
theorem postCommissioningResponsibilities (operating responsibilitySystem cooperates : Bool) :
    projectPostUseCompliance true operating responsibilitySystem cooperates = true ↔
    operating = true ∧ responsibilitySystem = true ∧ cooperates = true := by
  simp [projectPostUseCompliance, Bool.and_eq_true, and_assoc]
example : projectPostUseCompliance true true true true = true := by decide
example : projectPostUseCompliance true true false true = false := by decide
```

</details>

### [南昌市滕王阁名胜区保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d)

国家库快照版本 4028abcc6127779301612876b022349d。

> 第四条　市人民政府旅游事业管理局是滕王阁名胜区的主管部门（以下简称市滕王阁管理部门），负责滕王阁名胜区保护工作。
> 市人民政府规划、土地、公用事业、园林、环境保护、水利、工商行政管理、文化、公安、交通、市容卫生管理等部门，按照各自职责，做好滕王阁名胜区保护工作。

[第 4 条 · 保护主管机关和部门分工 · 查看 Lean 形式化](南昌市滕王阁名胜区保护条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护主管机关和部门分工。旅游事业管理局负责保护，相关市级部门按职责做好保护工作 -/
def tengwangPavilionProtectionResponsibilities (tengwangPavilionScenicProtection municipalTourismBureau listedMunicipalAgency withinAssignedDuties : Bool) : Bool :=
  tengwangPavilionScenicProtection && (municipalTourismBureau || (listedMunicipalAgency && withinAssignedDuties))

theorem tengwangPavilionProtectionResponsibilitiesBoundary :
    tengwangPavilionProtectionResponsibilities true true true true = true ∧ tengwangPavilionProtectionResponsibilities false true true true = false := by decide

example : tengwangPavilionProtectionResponsibilities true true true true = true := by decide
example : tengwangPavilionProtectionResponsibilities false true true true = false := by decide
```

</details>

> 第五条　景区、控制发展区的详细规划，由市滕王阁管理部门根据市城市总体规划和历史文化名城规划的要求编制，经市规划部门审核，报市人民政府审查批准。
> 经批准的景区、控制发展区的详细规划，任何单位和个人不得擅自改变；确需改变的，必须按照前款规定程序报经批准。
> 市人民政府应当将景区、控制发展区详细规划的编制和实施情况向市人民代表大会常务委员会报告。

[第 5 条 · 改变已批准的景区或控制发展区详细规划 · 查看 Lean 形式化](南昌市滕王阁名胜区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改变已批准的景区或控制发展区详细规划。确需改变的须按原规定程序报经批准。 -/
def planChangeCompliant (necessary preparedUnderRequiredPlans planningReview cityApproval : Bool) : Bool :=
  necessary && preparedUnderRequiredPlans && planningReview && cityApproval

theorem planChangeRequiresPlanningReview (necessary prepared cityApproval : Bool) :
    planChangeCompliant necessary prepared false cityApproval = false := by
  simp [planChangeCompliant]

example : planChangeCompliant true true true true = true := by decide
example : planChangeCompliant true true true false = false := by decide
```

</details>

> 第七条　景区建设和维护资金的来源：
> （一）政府专项拨款；
> （二）门票收入；
> （三）社会捐赠；
> （四）其他收入。
> 景区建设和维护资金应当专户储存，专款专用，不得挪作他用。

[第 7 条 · 景区建设和维护资金的保管与使用 · 查看 Lean 形式化](南昌市滕王阁名胜区保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区建设和维护资金的保管与使用。资金须专户储存并专款专用。 -/
def scenicFundsCompliant (dedicatedAccount dedicatedUse : Bool) : Bool :=
  dedicatedAccount && dedicatedUse

theorem dedicatedAccountDoesNotAllowDiversion :
    scenicFundsCompliant true false = false := by decide

example : scenicFundsCompliant true true = true := by decide
example : scenicFundsCompliant false true = false := by decide
```

</details>

### [南昌市爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779)

索引公布日 2025-04-03，施行日 2025-04-03。

> 第一条　为了加强爱国卫生工作，预防控制疾病，提升公众健康素养和健康水平，推进健康南昌建设，根据《中华人民共和国基本医疗卫生与健康促进法》、《中华人民共和国传染病防治法》、《江西省爱国卫生条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](南昌市爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举加强爱国卫生工作、预防控制疾病、提升公众健康素养和健康水平及推进健康南昌建设的目标 -/
inductive Purpose where
  | publicHygiene | diseasePrevention | healthLiteracy | healthLevel | healthyNanchang | industrialDevelopment
  deriving DecidableEq

def listedPurpose (p : Purpose) : Bool :=
  [.publicHygiene, .diseasePrevention, .healthLiteracy, .healthLevel, Purpose.healthyNanchang].contains p

theorem healthLiteracyIsPurpose : listedPurpose .healthLiteracy = true := by decide
example : listedPurpose .healthyNanchang = true := by decide
example : listedPurpose .industrialDevelopment = false := by decide
```

</details>

> 第十七条　从事病媒生物防治作业的专业人员应当具备防止病媒生物传播疾病的知识，能够识别常见的病媒生物种类，掌握正确的病媒生物杀灭方法和安全防护方法，提供安全有效的服务。
> 实施病媒生物预防控制措施应当符合国家有关技术标准和操作规程，使用的药物、器械应当符合国家有关规定，保证用药安全合理，减少对人体健康和自然环境的影响。

[第 17 条 · 专业服务和预防控制措施合规条件 · 查看 Lean 形式化](南昌市爱国卫生工作条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业服务和预防控制措施合规条件。归纳人员能力与服务要求，以及国家技术标准及操作规程、药械规定和减少影响等一般合规条件 -/
def measuresMeetRequirements (technicalStandards operatingRules drugsCompliant devicesCompliant
    safeReasonableUse minimizesHealthAndEnvironmentalImpact : Bool) : Bool :=
  technicalStandards && operatingRules && drugsCompliant && devicesCompliant &&
    safeReasonableUse && minimizesHealthAndEnvironmentalImpact

theorem standardsRequired (r d e s m : Bool) :
    measuresMeetRequirements false r d e s m = false := by rfl
example : measuresMeetRequirements true true true true true true = true := by decide
example : measuresMeetRequirements true true false true true true = false := by decide

def serviceRequirementsMet (preventiveKnowledge canRecognizeCommonTypes
    methodCompetence safetyCompetence safeEffectiveService : Bool) : Bool :=
  preventiveKnowledge && canRecognizeCommonTypes && methodCompetence &&
    safetyCompetence && safeEffectiveService

example : serviceRequirementsMet true true true true true = true := by decide
example : serviceRequirementsMet true true true false true = false := by decide
```

</details>

> 第三十九条　本条例所称病媒生物，是指能够将病原体从人或者其他动物传染给人的生物，如老鼠、蚊子、苍蝇、蟑螂、臭虫等。

[第 39 条 · 病媒生物的规制对象 · 查看 Lean 形式化](南昌市爱国卫生工作条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 病媒生物的规制对象。能将病原体从人或其他动物传染给人的生物属本条范围 -/
def nanchangVectorDefinition (livingOrganism statutoryTransmissionToHumans humanSource animalSource : Bool) : Bool :=
  livingOrganism && statutoryTransmissionToHumans && (humanSource || animalSource)

theorem nanchangVectorDefinitionBoundary :
    nanchangVectorDefinition true true true true = true ∧ nanchangVectorDefinition true false true true = false := by decide

example : nanchangVectorDefinition true true true true = true := by decide
example : nanchangVectorDefinition true false true true = false := by decide
```

</details>

### [南昌市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076)

2024年12月30日通过，2025年3月26日江西省人大常委会批准。

> 第三十一条　电梯检验、检测机构应当自受理之日起二十个工作日内完成检验、检测；经本机构负责人批准，可以延长十个工作日。检验、检测工作完成后五个工作日内，出具检验、检测报告。
> 电梯经检验、检测发现问题需要整改的，电梯使用管理人应当按照国家安全技术规范进行整改；整改期限不计入检验、检测期限。

[第 31 条 · 第一款第一句及第二款第二分句 · 查看 Lean 形式化](南昌市电梯安全管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def timelyCompletion (countedWorkdays : Nat) (extensionApproved : Bool) : Prop :=
  countedWorkdays ≤ (if extensionApproved then 30 else 20)

theorem completion_after_twenty_iff_approved (countedWorkdays : Nat)
    (extensionApproved : Bool) (afterBase : 20 < countedWorkdays) (withinExtended : countedWorkdays ≤ 30) :
    timelyCompletion countedWorkdays extensionApproved ↔ extensionApproved = true := by
  cases extensionApproved <;> simp [timelyCompletion, withinExtended] <;> omega

example : timelyCompletion 20 false := by unfold timelyCompletion; decide
example : ¬ timelyCompletion 21 false := by unfold timelyCompletion; decide
example : timelyCompletion 30 true := by unfold timelyCompletion; decide
example : ¬ timelyCompletion 31 true := by unfold timelyCompletion; decide
```

</details>

> 第三十五条　电梯应急处置服务平台应当汇集电梯运行监测、维护保养、检验、检测、应急处置等数据，实现电梯基础信息查询、应急指挥调度、运行状态监测、数据统计分析、风险预警等功能，并负责下列电梯应急处置工作：
> （一）设置96369等专用应急求助电话，并保持二十四小时畅通；
> （二）受理电梯困人求助，按照就近就快原则指挥调度应急救援；
> （三）对电梯困人故障信息、应急处置和事故情况等进行分析研判；
> （四）对发现的电梯使用管理人和维护保养单位违法违规行为，及时处理或者转交有关部门调查处理。

[第 35 条 · 电梯应急平台受理、全天通畅及违法移交职责 · 查看 Lean 形式化](南昌市电梯安全管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯应急平台受理、全天通畅及违法移交职责。平台应设置应急求助电话并保持二十四小时畅通，受理困人求助，及时处理或移送违法行为 -/
def elevatorEmergencyPlatformDuty (elevatorEmergencyPlatform continuousEmergencyLine acceptsEntrapmentRequests timelyEnforcementOrReferral : Bool) : Bool :=
  elevatorEmergencyPlatform && continuousEmergencyLine && acceptsEntrapmentRequests && timelyEnforcementOrReferral

theorem elevatorEmergencyPlatformDutyBoundary :
    elevatorEmergencyPlatformDuty true true true true = true ∧ elevatorEmergencyPlatformDuty true true true false = false := by decide

example : elevatorEmergencyPlatformDuty true true true true = true := by decide
example : elevatorEmergencyPlatformDuty true true true false = false := by decide
```

</details>

### [南昌市禁止燃放烟花爆竹规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c)

国家库快照版本 4028abcc612777930161281955d75a2c。

> 第二条　禁止在下列区域燃放烟花爆竹：
> （一）东至昌东大道，南至祥云大道、生米大桥、昌南大道，西至枫生高速，北至一环线、英雄大桥、富大有路合围的区域（扬子洲镇除外）；
> （二）新建区长堎镇。
> 确需对前款禁止燃放烟花爆竹的区域进行调整的，由市人民政府决定并向社会公布。
> 第一款规定的区域之外，各县（区）人民政府可以根据本辖区的实际情况确定禁止燃放烟花爆竹的区域并公布；经济技术开发区管理委员会、高新技术开发区管理委员会、红谷滩新区管理委员会可以根据本辖区的实际情况拟定禁止燃放烟花爆竹的区域，报市人民政府同意并公布。

[第 2 条 · 禁放区域及公布程序 · 查看 Lean 形式化](南昌市禁止燃放烟花爆竹规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域及公布程序。区分初始禁放区域、调整决定和外围划区权限，开发区管委会拟定须经市政府同意并公布 -/
inductive AreaAuthority where
  | city | countyOrDistrict | economicZone | highTechZone | honggutan
  deriving DecidableEq

def statutoryArea (insideRing yangzizhou changleng : Bool) : Bool :=
  (insideRing && !yangzizhou) || changleng

def validAreaAdjustment (authority : AreaAuthority) (necessary announced : Bool) : Bool :=
  decide (authority = .city) && necessary && announced

def validOutsideDesignation (authority : AreaAuthority)
    (outsideStatutory basedOnLocalConditions cityAgreed announced : Bool) : Bool :=
  outsideStatutory && basedOnLocalConditions && announced &&
    match authority with
    | .city => false
    | .countyOrDistrict => true
    | .economicZone | .highTechZone | .honggutan => cityAgreed

theorem committeeNeedsCityConsent :
    validOutsideDesignation .economicZone true true false true = false := by decide
example : statutoryArea false false true = true := by decide
example : statutoryArea true true false = false := by decide
example : validAreaAdjustment .city true true = true := by decide
example : validAreaAdjustment .countyOrDistrict true true = false := by decide
example : validOutsideDesignation .honggutan true true true true = true := by decide
```

</details>

> 第三条　在本规定第二条规定的区域之外，禁止在下列地点燃放烟花爆竹：
> （一）文物保护、保存单位和自然保护区、公园；
> （二）车站、码头、机场等交通枢纽以及铁路、轨道线路安全保护区内；
> （三）加油站、液化石油站、煤气站及粮、棉、油、麻等易燃易爆物品生产、销售、储存、使用场所；
> （四）输变电设施安全保护区内和架空通讯线路附近；
> （五）国家机关、医疗机构、幼儿园、学校、敬老院；
> （六）工厂、矿山内严禁烟火的场所，山林等重点防火区；
> （七）市、县（区）人民政府规定的禁止燃放烟花爆竹的其他地点。
> 禁止燃放烟花爆竹的地点及周边具体范围，由产权单位或者管理部门设置明显的禁止燃放烟花爆竹警示标志，并负责管护。

[第 3 条 · 禁放地点及警示管护 · 查看 Lean 形式化](南昌市禁止燃放烟花爆竹规定.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放地点及警示管护。以七类地点及第二区域外为地点禁放条件，产权单位或者管理部门承担标志设置和管护义务 -/
inductive Location where
  | culturalOrNature | transport | flammableMaterials | powerOrTelecom
  | publicInstitution | firePrevention | governmentDesignated | ordinary
  deriving DecidableEq

inductive SiteParty where
  | ownerUnit | managementDepartment | other
  deriving DecidableEq

def siteProhibited (outsideArticleTwo : Bool) (location : Location) : Bool :=
  outsideArticleTwo && decide (location ≠ .ordinary)

def signageAndCareRequired (insideMarkedScope : Bool) (party : SiteParty) : Bool :=
  insideMarkedScope && decide (party = .ownerUnit ∨ party = .managementDepartment)

theorem transportSiteProhibitedOutsideArea : siteProhibited true .transport = true := by decide
example : siteProhibited true .ordinary = false := by decide
example : siteProhibited false .transport = false := by decide
example : signageAndCareRequired true .managementDepartment = true := by decide
example : signageAndCareRequired true .other = false := by decide
```

</details>

> 第六条　市、县（区）公安机关是禁止燃放烟花爆竹工作的主管部门，负责本规定在本辖区的实施。
> 安全生产监督、环境保护、城市管理、市场和质量监督、交通运输、教育等部门，按照各自职责，做好禁止燃放、销售烟花爆竹相关工作。
> 乡（镇）人民政府、街道办事处、居（村）民委员会以及其他机关、团体、企业事业单位应当配合有关部门做好禁止燃放、销售烟花爆竹相关工作。

[第 6 条 · 主管、分工与配合 · 查看 Lean 形式化](南昌市禁止燃放烟花爆竹规定.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管、分工与配合。按市县区公安机关、相关职能部门及其他机关组织区分本辖区实施、按职责办理及配合 -/
inductive Actor where
  | cityPublicSecurity | countyDistrictPublicSecurity | functionalDepartment
  | township | subdistrict | residentsOrVillagersCommittee | otherOrganization | individual
  deriving DecidableEq

inductive Role where
  | localImplementation | ownFunctions | cooperation | none
  deriving DecidableEq

def articleSixRole (actor : Actor) : Role :=
  match actor with
  | .cityPublicSecurity | .countyDistrictPublicSecurity => .localImplementation
  | .functionalDepartment => .ownFunctions
  | .township | .subdistrict | .residentsOrVillagersCommittee | .otherOrganization => .cooperation
  | .individual => .none

theorem publicSecurityImplementsLocally :
    articleSixRole .cityPublicSecurity = .localImplementation ∧
    articleSixRole .countyDistrictPublicSecurity = .localImplementation := by decide
example : articleSixRole .functionalDepartment = .ownFunctions := by decide
example : articleSixRole .township ≠ .localImplementation := by decide
```

</details>

> 第七条　本市各级人民政府及其有关部门和街道办事处、居(村)民委员会应当开展禁止燃放烟花爆竹的宣传教育活动。
> 广播、电视、报刊、网络等新闻媒体，应当做好禁止燃放烟花爆竹的宣传工作。
> 学校和未成年人的监护人应当对未成年人开展禁止燃放烟花爆竹的教育。

[第 7 条 · 宣传教育分工 · 查看 Lean 形式化](南昌市禁止燃放烟花爆竹规定.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育分工。区分政府等主体开展宣传教育、新闻媒体进行宣传以及学校和监护人教育未成年人的义务 -/
inductive PublicityActor where
  | localGovernmentOrDepartment | subdistrict | residentsOrVillagersCommittee
  | newsMedia | school | guardian | other
  deriving DecidableEq

inductive EducationDuty where
  | campaigns | mediaPublicity | educationOfMinors | none
  deriving DecidableEq

def publicityDuty (actor : PublicityActor) : EducationDuty :=
  match actor with
  | .localGovernmentOrDepartment | .subdistrict | .residentsOrVillagersCommittee => .campaigns
  | .newsMedia => .mediaPublicity
  | .school | .guardian => .educationOfMinors
  | .other => .none

theorem mediaAndEducatorDuties :
    publicityDuty .newsMedia = .mediaPublicity ∧
    publicityDuty .school = .educationOfMinors ∧
    publicityDuty .guardian = .educationOfMinors := by decide
example : publicityDuty .subdistrict = .campaigns := by decide
example : publicityDuty .other ≠ .campaigns := by decide
```

</details>

> 第十三条　违反本规定，在禁止燃放烟花爆竹的区域非法销售烟花爆竹的，依据国务院《烟花爆竹安全管理条例》予以处罚。

[第 13 条 · 非法销售处罚转致 · 查看 Lean 形式化](南昌市禁止燃放烟花爆竹规定.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非法销售处罚转致。禁止燃放区域内违反规定非法销售的，转致国务院条例处罚 -/
inductive PenaltyReferral where
  | stateCouncilRegulations | none
  deriving DecidableEq

def penaltyReferral (inProhibitedArea unlawfulSale : Bool) : PenaltyReferral :=
  if inProhibitedArea && unlawfulSale then .stateCouncilRegulations else .none

theorem referralRequiresProhibitedArea (sale : Bool) :
    penaltyReferral false sale = .none := by rfl
example : penaltyReferral true true = .stateCouncilRegulations := by decide
example : penaltyReferral true false = .none := by decide
```

</details>

### [南昌市见义勇为人员奖励和保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79)

国家库快照版本 4028abcc612777930161281a7dd45b79。

> 第十四条　见义勇为基金应当用于：
> （一）见义勇为人员的表彰、奖励、慰问；
> （二）见义勇为牺牲、伤残人员的一次性补助；
> （三）见义勇为人员的医疗费用补贴；
> （四）办理见义勇为人员的人身保险；
> （五）其他用于见义勇为人员的开支。 

[第 14 条 · 基金用途 · 查看 Lean 形式化](南昌市见义勇为人员奖励和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基金用途。基金用于表彰奖励慰问、一次性补助、医疗费用补贴、人身保险及其他用于见义勇为人员的开支。 -/
inductive GoodSamaritanExpense where
  | commendationRewardComfort | deathOrDisabilityGrant | medicalSubsidy
  | personalInsurance | otherRecipientExpense | unrelated
  deriving DecidableEq
def permissibleGoodSamaritanExpense (expense : GoodSamaritanExpense) : Bool := expense != .unrelated
theorem goodSamaritanFundPurposes (expense : GoodSamaritanExpense) :
    permissibleGoodSamaritanExpense expense = true ↔ expense ≠ .unrelated := by
  cases expense <;> decide
example : permissibleGoodSamaritanExpense .personalInsurance = true := by decide
example : permissibleGoodSamaritanExpense .unrelated = false := by decide
```

</details>

> 第十九条　获得县级以上人民政府授予见义勇为荣誉称号的人员，在同等条件下，优先安排就业、入学、入伍、住房、工资晋级等。
> 

[第 19 条 · 同等条件优先 · 查看 Lean 形式化](南昌市见义勇为人员奖励和保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等条件优先。县级以上政府授予见义勇为称号人员，同等条件下享有所列安排的优先待遇。 -/
def priorityForRecognizedPerson (countyOrHigherRecognition equalConditions coveredArrangement : Bool) : Bool :=
  countyOrHigherRecognition && equalConditions && coveredArrangement
theorem recognitionPriorityIff (countyOrHigherRecognition equalConditions coveredArrangement : Bool) :
    priorityForRecognizedPerson countyOrHigherRecognition equalConditions coveredArrangement = true ↔
    countyOrHigherRecognition = true ∧ equalConditions = true ∧ coveredArrangement = true := by
  simp [priorityForRecognizedPerson, Bool.and_eq_true, and_assoc]
example : priorityForRecognizedPerson true true true = true := by decide
example : priorityForRecognizedPerson true false true = false := by decide
```

</details>

### [南昌市青山湖保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3)

国家库快照版本 4028abcc6127779301612873ad2f31a3。

> 第二条　青山湖保护范围是指：东至排水东渠外延50米，南至南京东路，西至洪都北大道，北至青山北路范围内的水域和陆地。其中，东至排水东渠外延3米，南至湖滨南路（含围墙）、南京东路，西至湖滨西二路（含湖滨西二路）、排水西渠外延3米、洪都北大道，北至青山园围墙（含围墙）、青山北路范围内的水域和陆地为保护区；保护区以外的区域为控制区。

[第 2 条 · 青山湖法定分区 · 查看 Lean 形式化](南昌市青山湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 青山湖法定分区。按原文外圈与内圈边界分别判定水陆地点，对外圈中保护区以外的地点划为控制区 -/
inductive LakeZone where
  | protectedZone | controlled | outside
  deriving DecidableEq

def lakeZone (insideOuterBoundary insideInnerBoundary : Bool) : LakeZone :=
  if insideOuterBoundary then
    if insideInnerBoundary then .protectedZone else .controlled
  else .outside

def eastOuterLimitMet (metersBeyondEastCanal : Nat) : Bool :=
  decide (metersBeyondEastCanal ≤ 50)

def eastInnerLimitMet (metersBeyondEastCanal : Nat) : Bool :=
  decide (metersBeyondEastCanal ≤ 3)

theorem controlZoneIsOuterRemainder :
    lakeZone true false = .controlled ∧ lakeZone true true = .protectedZone := by decide
example : lakeZone false false = .outside := by decide
example : eastOuterLimitMet 50 = true ∧ eastOuterLimitMet 51 = false := by decide
example : eastInnerLimitMet 3 = true ∧ eastInnerLimitMet 4 = false := by decide
```

</details>

### [南昌经济技术开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96)

国家库快照版本 4028abcc612777930161281a948a5b96。

> 第二条　南昌经济技术开发区是国务院批准设立的以发展工业、利用外资、出口创汇为主，致力发展高新技术产业的国家级经济技术开发区。
> 

[第 2 条 · 开发区性质与发展方向 · 查看 Lean 形式化](南昌经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区性质与发展方向。记录国务院批准和国家级定位，区分三项主要发展方向及高新技术产业任务 -/
inductive DevelopmentFocus where
  | industry | foreignInvestment | exportEarnings | highTechnology | fisheries
  deriving DecidableEq

inductive DevelopmentRole where
  | main | dedicated | unlisted
  deriving DecidableEq

def developmentRole (focus : DevelopmentFocus) : DevelopmentRole :=
  match focus with
  | .industry | .foreignInvestment | .exportEarnings => .main
  | .highTechnology => .dedicated
  | .fisheries => .unlisted

inductive ApprovalAuthority where
  | stateCouncil | municipalGovernment
  deriving DecidableEq

def approvalRecordedForZone (authority : ApprovalAuthority) (nationalLevel : Bool) : Bool :=
  decide (authority = .stateCouncil) && nationalLevel

theorem industrialAndEconomicMandate :
    developmentRole .industry = .main ∧ developmentRole .foreignInvestment = .main ∧
    developmentRole .exportEarnings = .main ∧ developmentRole .highTechnology = .dedicated := by decide
example : approvalRecordedForZone .stateCouncil true = true := by decide
example : approvalRecordedForZone .municipalGovernment true = false := by decide
example : developmentRole .fisheries = .unlisted := by decide
```

</details>

### [南昌高新技术产业开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d)

国家库快照版本 4028abcc612777930161281c75355d9d。

> 第四条　高新区应当逐步建设成为高新技术产业化基地、高新技术企业培育基地、科技成果孵化和辐射基地、高新技术产品出口基地和创新人才培养基地。

[第 4 条 · 高新区逐步建设目标 · 查看 Lean 形式化](南昌高新技术产业开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新区逐步建设目标。对照条文明列的五项基地建设目标 -/
structure DevelopmentZoneGoals where
  highTechIndustrialization : Bool
  highTechEnterpriseDevelopment : Bool
  researchIncubationAndDiffusion : Bool
  highTechExports : Bool
  innovativeTalentTraining : Bool

def includesAllDevelopmentZoneGoals (goals : DevelopmentZoneGoals) : Bool :=
  goals.highTechIndustrialization && goals.highTechEnterpriseDevelopment &&
    goals.researchIncubationAndDiffusion && goals.highTechExports &&
    goals.innovativeTalentTraining

theorem incubationAndDiffusionRequired (goals : DevelopmentZoneGoals)
    (h : goals.researchIncubationAndDiffusion = false) :
    includesAllDevelopmentZoneGoals goals = false := by
  simp [includesAllDevelopmentZoneGoals, h]

example : includesAllDevelopmentZoneGoals ⟨true, true, true, true, true⟩ = true := rfl
example : includesAllDevelopmentZoneGoals ⟨true, true, true, false, true⟩ = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [南昌市中心城区农贸市场管理条例](原文/南昌市中心城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 机构身份与职责记录](条文补录14204.lean#L10) · [第 8 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 9 条 · 并列两项任务](条文补录1101.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L321) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 义务](行为规范001.lean#L325) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 14 条 · 条件禁止](条文补录401.lean#L15) · [第 15 条 · 并列两项任务](条文补录1101.lean#L39) · [第 16 条 · 日数余量](条文补录001.lean#L14) · [第 17 条 · 鼓励支持职责核对](条文补录2801.lean#L13) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 19 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 20 条 · 清单义务适用](条文补录2001.lean#L13) · [第 21 条 · 数量下限](条文补录101.lean#L13) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 23 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 24 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 25 条 · 数量下限](条文补录101.lean#L28) · [第 26 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 27 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 29 条 · 主体权利行使](条文补录901.lean#L12) · [30](南昌市中心城区农贸市场管理条例.lean#L11) · [31](南昌市中心城区农贸市场管理条例.lean#L26) · [32](南昌市中心城区农贸市场管理条例.lean#L53) · [第 33 条 · 义务](行为规范001.lean#L329) · [第 34 条 · 制定编制主体](条文补录2201.lean#L12) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 36 条 · 义务](行为规范001.lean#L333) · [第 37 条 · 分句条件义务](条文补录601.lean#L14) · [第 38 条 · 提前量](条文补录101.lean#L44) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 41 条 · 层级履行核对](条文补录4701.lean#L13) · [第 42 条 · 层级履行核对](条文补录4701.lean#L28) · [第 43 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 44 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 46 条 · 层级履行核对](条文补录4701.lean#L43) · [第 47 条 · 义务](行为规范001.lean#L337) · [第 48 条 · 义务](行为规范001.lean#L341) · [第 49 条 · 会同办理](条文补录1201.lean#L13) · [第 50 条 · 并列两项任务](条文补录1101.lean#L52) · [第 51 条 · 会同办理](条文补录1201.lean#L26) · [第 52 条 · 并列义务](条文补录401.lean#L28) · [第 53 条 · 法律法规转致](条文补录1001.lean#L13) · [第 54 条 · 罚款区间](数值规则.lean#L11) · [第 55 条 · 罚款区间](条文补录001.lean#L28) · [第 56 条 · 罚款区间](条文补录001.lean#L46) · [第 57 条 · 任一情形](条文补录001.lean#L59) · [第 58 条 · 罚款区间](条文补录001.lean#L74) · [第 59 条 · 罚款区间](条文补录001.lean#L87) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 61 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 62 条 · 何时开始施行](条文补录14202.lean#L14) |
| [南昌市人民代表大会常务委员会议事规则](原文/南昌市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498) | 48 | [1](南昌市人民代表大会常务委员会议事规则.lean#L11) · [2](南昌市人民代表大会常务委员会议事规则.lean#L25) · [第 3 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 4 条 · 过半数](条文补录101.lean#L56) · [第 5 条 · 决定审批主体](条文补录2201.lean#L25) · [第 6 条 · 并列行为核对](条文补录2301.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 阶段义务](条文补录501.lean#L28) · [第 9 条 · 条件许可行为](条文补录901.lean#L25) · [第 10 条 · 主体许可行为](条文补录901.lean#L38) · [第 11 条 · 分句条件义务](条文补录601.lean#L27) · [第 12 条 · 主体许可行为](条文补录901.lean#L51) · [第 13 条 · 可选委托记录](条文补录9901.lean#L12) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 15 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 办理场合与履行记录](条文补录10701.lean#L30) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 20 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 21 条 · 决定审批主体](条文补录2201.lean#L38) · [第 22 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 23 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [24](南昌市人民代表大会常务委员会议事规则.lean#L39) · [第 25 条 · 办理场合与履行记录](条文补录10701.lean#L48) · [第 26 条 · 并列行为核对](条文补录2301.lean#L40) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 29 条 · 报告报送要求](条文补录2401.lean#L11) · [第 30 条 · 日数余量](条文补录001.lean#L206) · [31](南昌市人民代表大会常务委员会议事规则.lean#L53) · [第 32 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 33 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 34 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 35 条 · 分句条件义务](条文补录601.lean#L40) · [第 36 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [37](南昌市人民代表大会常务委员会议事规则.lean#L67) · [第 38 条 · 联名路径比例下限](条文补录11001.lean#L13) · [第 39 条 · 主体许可行为](条文补录901.lean#L64) · [第 40 条 · 义务](行为规范001.lean#L371) · [41](南昌市人民代表大会常务委员会议事规则.lean#L82) · [第 42 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 43 条 · 决定审批主体](条文补录2201.lean#L51) · [第 44 条 · 决定审批主体](条文补录2201.lean#L64) · [45](南昌市人民代表大会常务委员会议事规则.lean#L97) · [第 46 条 · 过半数](条文补录101.lean#L70) · [第 47 条 · 期限余量](数值规则.lean#L37) · [第 48 条 · 何时开始施行](条文补录14202.lean#L28) |
| [南昌市人民代表大会议事规则](原文/南昌市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a) | 70 | [第 1 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 2 条 · 主语或事项与履行记录](条文补录14821.lean#L12) · [第 3 条 · 分期最低次数核对](条文补录14836.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录14837.lean#L10) · [5](南昌市人民代表大会议事规则.lean#L11) · [第 6 条 · 列举首项与共同条件之按项核对列明工作](条文补录18701.lean#L12) · [7](南昌市人民代表大会议事规则.lean#L28) · [第 8 条 · 指定事件之前的办理记录](条文补录14824.lean#L10) · [第 9 条 · 指定事件之前的办理记录](条文补录14824.lean#L26) · [第 10 条 · 指定事件之前的办理记录](条文补录14824.lean#L42) · [第 11 条 · 指定主体实际经办的核对](条文补录14837.lean#L27) · [第 12 条 · 列举首项与共同条件之按项核对审议与决定事项](条文补录18701.lean#L33) · [第 13 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 14 条 · 义务中的两个备选分支](条文补录14842.lean#L12) · [第 15 条 · 适用语境与选择办理](条文补录14860.lean#L11) · [第 16 条 · 适用语境与选择办理](条文补录14860.lean#L28) · [第 17 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 18 条 · 明列经办方与办理记录](条文补录14801.lean#L27) · [第 19 条 · 可选行为逐份记录核对](条文补录14854.lean#L12) · [第 20 条 · 明列事项的承办核对](条文补录14826.lean#L12) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 22 条 · 向字限定与同案行为核对](条文补录14810.lean#L11) · [第 23 条 · 适用语境与履行义务](条文补录14860.lean#L45) · [第 24 条 · 适用语境与履行义务](条文补录14860.lean#L62) · [第 25 条 · 适用语境与履行义务](条文补录14860.lean#L79) · [第 26 条 · 指定主体实际经办的核对](条文补录14837.lean#L44) · [第 27 条 · 完整前件与可选分支](条文补录14813.lean#L11) · [第 28 条 · 可选行为记录](条文补录14841.lean#L12) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 30 条 · 应为事项正反记录核对](条文补录14811.lean#L12) · [第 31 条 · 计量要求的包含式上限](条文补录14835.lean#L11) · [第 32 条 · 指定事件之后的办理记录](条文补录14824.lean#L58) · [第 33 条 · 指定主体作出决定的核对](条文补录14837.lean#L61) · [第 34 条 · 明列经办方与办理记录](条文补录14801.lean#L42) · [第 35 条 · 应为事项正反记录核对](条文补录14811.lean#L32) · [第 36 条 · 指定事件之后的办理记录](条文补录14203.lean#L10) · [第 37 条 · 明列经办方与办理记录](条文补录14801.lean#L57) · [第 38 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 39 条 · 指定主体实际经办的核对](条文补录14837.lean#L78) · [第 40 条 · 联名路径人数下限](条文补录14827.lean#L13) · [第 41 条 · 义务和选项分句分别核对](条文补录14861.lean#L12) · [第 42 条 · 指定主体实际经办的核对](条文补录14837.lean#L95) · [第 43 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 44 条 · 适用语境与禁止行为](条文补录14860.lean#L96) · [第 45 条 · 明列经办方与办理记录](条文补录14801.lean#L72) · [第 46 条 · 主语或事项与履行记录](条文补录14821.lean#L30) · [第 47 条 · 明列事项的承办核对](条文补录14826.lean#L29) · [第 48 条 · 事项发生阶段核对](条文补录14823.lean#L11) · [第 49 条 · 提请决定与决定记录](条文补录14856.lean#L13) · [第 50 条 · 联名路径比例下限](条文补录14827.lean#L30) · [第 51 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 52 条 · 同一义务下的连续要求记录](条文补录14803.lean#L11) · [第 53 条 · 指定主体实际经办的核对](条文补录14837.lean#L112) · [第 54 条 · 适用语境与履行义务](条文补录14860.lean#L113) · [第 55 条 · 活动期间的办理记录](条文补录14824.lean#L74) · [第 56 条 · 适用语境与履行义务](条文补录14860.lean#L130) · [第 57 条 · 联名路径人数下限](条文补录14827.lean#L47) · [第 58 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 59 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 60 条 · 机构身份与可选事项记录](条文补录14840.lean#L10) · [第 61 条 · 明列经办方与办理记录](条文补录14801.lean#L87) · [第 62 条 · 条件义务](条文补录401.lean#L41) · [第 63 条 · 义务](行为规范001.lean#L12) · [第 64 条 · 代表发言表决范围](条文补录18601.lean#L9) · [第 65 条 · 明列经办方与办理记录](条文补录14801.lean#L102) · [第 66 条 · 适用语境与选择办理](条文补录14860.lean#L147) · [第 67 条 · 明列事项的承办核对](条文补录14826.lean#L46) · [第 68 条 · 明列经办方与办理记录](条文补录14801.lean#L117) · [第 69 条 · 指定事件之后的办理记录](条文补录14824.lean#L90) · [第 70 条 · 何时开始施行](条文补录14202.lean#L45) |
| [南昌市人民防空设施管理规定](原文/南昌市人民防空设施管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a854b5b82) | 20 | [第 1 条 · 所引规范类别与依据范围](条文补录32002.lean#L9) · [第 2 条 · 行政区域与归属范围](条文补录32001.lean#L8) · [3](南昌市人民防空设施管理规定.lean#L69) · [第 4 条 · 地方程序中的时间与方式要求](条文补录32004.lean#L9) · [5](南昌市人民防空设施管理规定.lean#L11) · [第 6 条 · 地方机关的辖区与机构类别](条文补录32005.lean#L9) · [7](南昌市人民防空设施管理规定.lean#L86) · [第 8 条 · 本地事项的依据条件与匹配结果](条文补录32003.lean#L9) · [第 9 条 · 义务](行为规范001.lean#L19) · [10](南昌市人民防空设施管理规定.lean#L100) · [第 11 条 · 地方分句所列主体与事项类别](条文补录32006.lean#L8) · [第 12 条 · 本地法规内部条款定位及引用条件](条文补录32201.lean#L8) · [13](南昌市人民防空设施管理规定.lean#L114) · [第 14 条 · 条款指定单位与人员的关系](条文补录32901.lean#L9) · [第 15 条 · 义务](行为规范001.lean#L23) · [第 16 条 · 地方分句所列主体与事项类别](条文补录32006.lean#L29) · [第 17 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 18 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [19](南昌市人民防空设施管理规定.lean#L35) · [第 20 条 · 何时开始施行](条文补录14202.lean#L62) |
| [南昌市优化投资环境条例](原文/南昌市优化投资环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e) | 75 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14822.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14831.lean#L30) · [第 3 条 · 主语或事项与履行记录](条文补录14821.lean#L48) · [第 4 条 · 适用语境与履行义务](条文补录14860.lean#L164) · [第 5 条 · 政策表述与事项](条文补录14846.lean#L13) · [第 6 条 · 工作措施与目标分列核对](条文补录14845.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L30) · [第 8 条 · 适用语境与履行义务](条文补录14860.lean#L181) · [第 9 条 · 指定主体实际经办的核对](条文补录14837.lean#L129) · [第 10 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L54) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 13 条 · 义务](行为规范001.lean#L34) · [第 14 条 · 义务](行为规范001.lean#L38) · [第 15 条 · 同句分段核对禁止与禁止](条文补录14843.lean#L12) · [第 16 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L75) · [17](南昌市优化投资环境条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L42) · [第 19 条 · 义务](行为规范001.lean#L46) · [第 20 条 · 同一记录办理事项核对](条文补录14805.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L50) · [第 22 条 · 分句条件义务](条文补录601.lean#L53) · [第 23 条 · 指定主体实际经办的核对](条文补录14837.lean#L146) · [第 24 条 · 可选办理方式](条文补录14818.lean#L12) · [第 25 条 · 两处明示条件及对应事项核对](条文补录14812.lean#L12) · [第 26 条 · 完整前件与应办分支](条文补录14813.lean#L28) · [第 27 条 · 机构身份与禁止事项记录](条文补录14840.lean#L28) · [第 28 条 · 正向行为及其限定核对](条文补录14851.lean#L12) · [第 29 条 · 限定方式与履行义务](条文补录14206.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L54) · [第 31 条 · 适用语境与履行义务](条文补录14860.lean#L198) · [32](南昌市优化投资环境条例.lean#L35) · [第 33 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 34 条 · 指定主体实际经办的核对](条文补录14837.lean#L163) · [第 35 条 · 指定事件之后的办理记录](条文补录14824.lean#L106) · [第 36 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 38 条 · 完整前件与行权分支](条文补录14813.lean#L45) · [第 39 条 · 同句分段核对义务与义务](条文补录14843.lean#L30) · [第 40 条 · 义务](行为规范001.lean#L58) · [第 41 条 · 指定主体实际经办的核对](条文补录14837.lean#L180) · [第 42 条 · 制定编制主体](条文补录2201.lean#L77) · [第 43 条 · 同一记录办理事项核对](条文补录14805.lean#L27) · [第 44 条 · 同一记录办理事项核对](条文补录14805.lean#L43) · [第 45 条 · 适用语境与禁止行为](条文补录14860.lean#L215) · [第 46 条 · 适用语境与履行义务](条文补录14860.lean#L232) · [第 47 条 · 义务](行为规范001.lean#L62) · [第 48 条 · 义务履行逐份记录核对](条文补录14854.lean#L30) · [第 49 条 · 义务](行为规范001.lean#L66) · [第 50 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 51 条 · 可选手段及所属事项核对](条文补录14830.lean#L11) · [第 52 条 · 履行时间限定核对](条文补录14804.lean#L10) · [第 53 条 · 条件与规范方向核对](条文补录14823.lean#L26) · [第 54 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 55 条 · 义务](行为规范001.lean#L70) · [第 56 条 · 义务](行为规范001.lean#L74) · [第 57 条 · 义务履行逐份记录核对](条文补录14854.lean#L48) · [第 58 条 · 义务](行为规范001.lean#L78) · [第 59 条 · 条件许可行为](条文补录901.lean#L77) · [第 60 条 · 机构身份与应办事项记录](条文补录14840.lean#L46) · [第 61 条 · 机构身份与权利行使记录](条文补录14840.lean#L64) · [第 62 条 · 处分对象及认定核对](条文补录14814.lean#L11) · [第 63 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L96) · [第 64 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L117) · [第 65 条 · 处分对象与直接责任核对](条文补录14817.lean#L11) · [第 66 条 · 责令事项及前提核对](条文补录14814.lean#L29) · [第 67 条 · 机关承办候选逐项核对](条文补录14839.lean#L10) · [第 68 条 · 机关承办候选逐项核对](条文补录14839.lean#L26) · [第 69 条 · 责令事项及前提核对](条文补录14814.lean#L47) · [第 70 条 · 适用语境与禁止行为](条文补录14860.lean#L249) · [第 71 条 · 赔偿和致损归属核对](条文补录14814.lean#L65) · [第 72 条 · 条件与行为同案核对](条文补录14838.lean#L11) · [第 73 条 · 转引依据与办理记录](条文补录14832.lean#L10) · [第 74 条 · 指定主体实际经办的核对](条文补录14837.lean#L197) · [第 75 条 · 何时开始施行](条文补录14202.lean#L76) |
| [南昌市促进发展新型墙体材料条例](原文/南昌市促进发展新型墙体材料条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 地域和事项](条文补录301.lean#L92) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [6](南昌市促进发展新型墙体材料条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L85) · [第 8 条 · 鼓励事项](条文补录1501.lean#L68) · [第 9 条 · 并列两项任务](条文补录1101.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L89) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 12 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 并列两项任务](条文补录1101.lean#L78) · [第 14 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 16 条 · 限期指令核对](条文补录2601.lean#L12) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 18 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 20 条 · 何时开始施行](条文补录14202.lean#L118) |
| [南昌市公园条例](原文/南昌市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 公告发布主体](条文补录2201.lean#L90) · [第 3 条 · 职责分工事项](条文补录801.lean#L56) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L448) · [第 8 条 · 规划方案核对](条文补录1401.lean#L26) · [第 9 条 · 规定要求核对](条文补录1401.lean#L39) · [第 10 条 · 义务](行为规范001.lean#L452) · [第 11 条 · 普遍禁止](条文补录701.lean#L14) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 13 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 14 条 · 禁止](行为规范001.lean#L456) · [第 15 条 · 加强工作](条文补录1701.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L460) · [第 17 条 · 义务](行为规范001.lean#L464) · [第 18 条 · 义务](行为规范001.lean#L468) · [第 19 条 · 义务](行为规范001.lean#L472) · [第 20 条 · 并列依据核对](条文补录2301.lean#L68) · [第 21 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 提前量](条文补录101.lean#L97) · [第 23 条 · 比例下限](条文补录101.lean#L109) · [24](南昌市公园条例.lean#L11) · [第 25 条 · 禁止行为](条文补录001.lean#L415) · [第 26 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 27 条 · 任一情形](条文补录001.lean#L439) · [第 28 条 · 罚款区间](条文补录001.lean#L455) · [第 29 条 · 罚款区间](数值规则.lean#L77) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 32 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 33 条 · 何时开始施行](条文补录14202.lean#L132) |
| [南昌市养犬管理条例](原文/南昌市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4) | 54 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录14205.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 6 条 · 义务](行为规范001.lean#L479) · [第 7 条 · 明示途径核对](条文补录2701.lean#L25) · [第 8 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [9](南昌市养犬管理条例.lean#L11) · [第 10 条 · 公告发布主体](条文补录2201.lean#L103) · [第 11 条 · 普遍禁止](条文补录701.lean#L27) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L27) · [13](南昌市养犬管理条例.lean#L54) · [第 14 条 · 周期办理](条文补录1201.lean#L65) · [第 15 条 · 全部条件](条文补录001.lean#L472) · [第 16 条 · 日数余量](条文补录001.lean#L487) · [第 17 条 · 全部条件](条文补录001.lean#L503) · [第 18 条 · 日数余量](条文补录001.lean#L520) · [第 19 条 · 工作日数余量](条文补录001.lean#L537) · [第 20 条 · 义务](行为规范001.lean#L483) · [21](南昌市养犬管理条例.lean#L68) · [第 22 条 · 日数余量](条文补录001.lean#L551) · [第 23 条 · 分句条件义务](条文补录601.lean#L79) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 25 条 · 鼓励事项](条文补录1501.lean#L82) · [第 26 条 · 义务](行为规范001.lean#L487) · [第 27 条 · 阶段义务](条文补录501.lean#L54) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 29 条 · 分项义务](条文补录301.lean#L108) · [第 30 条 · 禁令和义务分句分别核对](条文补录10301.lean#L28) · [第 31 条 · 层级权限核对](条文补录4701.lean#L103) · [32](南昌市养犬管理条例.lean#L27) · [第 33 条 · 未满周岁](条文补录101.lean#L123) · [第 34 条 · 立即办理](条文补录1201.lean#L78) · [第 35 条 · 立即办理](条文补录1201.lean#L91) · [第 36 条 · 义务](行为规范001.lean#L491) · [第 37 条 · 分句条件义务](条文补录601.lean#L92) · [第 38 条 · 期限余量](数值规则.lean#L92) · [第 39 条 · 条件许可行为](条文补录901.lean#L129) · [第 40 条 · 义务](行为规范001.lean#L495) · [第 41 条 · 义务与禁止](条文补录601.lean#L105) · [第 42 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 44 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 45 条 · 罚款上限](条文补录101.lean#L143) · [第 46 条 · 罚款区间](条文补录001.lean#L569) · [第 47 条 · 日数余量](条文补录001.lean#L591) · [第 48 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L11) · [第 49 条 · 处罚条件及认定核对](条文补录14201.lean#L11) · [第 50 条 · 责令事项核对](条文补录2601.lean#L26) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 53 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 54 条 · 何时开始施行](条文补录14202.lean#L146) |
| [南昌市军山湖保护条例](原文/南昌市军山湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7) | 39 | [1](南昌市军山湖保护条例.lean#L11) · [2](南昌市军山湖保护条例.lean#L25) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L502) · [第 6 条 · 义务](行为规范001.lean#L506) · [7](南昌市军山湖保护条例.lean#L40) · [第 8 条 · 直接负责事项](条文补录801.lean#L71) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 10 条 · 义务](行为规范001.lean#L510) · [第 11 条 · 义务](行为规范001.lean#L514) · [第 12 条 · 规划方案核对](条文补录1401.lean#L52) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 14 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 17 条 · 指导职责核对](条文补录2801.lean#L26) · [第 18 条 · 禁止行为](条文补录001.lean#L604) · [第 19 条 · 禁止行为](条文补录001.lean#L623) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [22](南昌市军山湖保护条例.lean#L54) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 24 条 · 义务](行为规范001.lean#L518) · [第 25 条 · 鼓励事项](条文补录1501.lean#L96) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 27 条 · 并列两项任务](条文补录1101.lean#L91) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 29 条 · 及时办理](条文补录1201.lean#L104) · [第 30 条 · 分句条件义务](条文补录601.lean#L118) · [第 31 条 · 罚款区间](数值规则.lean#L105) · [第 32 条 · 责令事项核对](条文补录2601.lean#L40) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 34 条 · 罚款区间](条文补录001.lean#L644) · [35](南昌市军山湖保护条例.lean#L68) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 37 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L12) · [39](南昌市军山湖保护条例.lean#L82) |
| [南昌市制定地方性法规条例](原文/南昌市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14831.lean#L48) · [第 3 条 · 义务和禁令分句分别核对](条文补录14861.lean#L28) · [第 4 条 · 主语或事项与履行记录](条文补录14821.lean#L66) · [第 5 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L30) · [第 6 条 · 机构身份与应办事项记录](条文补录14840.lean#L82) · [第 7 条 · 适用语境与履行义务](条文补录14860.lean#L266) · [第 8 条 · 指定事件之后的办理记录](条文补录14824.lean#L122) · [第 9 条 · 可选行为记录](条文补录14841.lean#L31) · [第 10 条 · 同句分段核对可选行为与可选行为](条文补录14843.lean#L48) · [第 11 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L138) · [第 12 条 · 指定主体作出决定的核对](条文补录14837.lean#L214) · [第 13 条 · 义务中的两项关联记录](条文补录14828.lean#L12) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 15 条 · 主语或事项与履行记录](条文补录14821.lean#L84) · [第 16 条 · 义务和选项分句分别核对](条文补录14861.lean#L44) · [第 17 条 · 适用语境与履行义务](条文补录14860.lean#L283) · [第 18 条 · 明列经办方与办理记录](条文补录14801.lean#L132) · [第 19 条 · 联名路径人数下限](条文补录14827.lean#L64) · [第 20 条 · 前一环节结束后的事项时序](条文补录14853.lean#L12) · [第 21 条 · 主语或事项与履行记录](条文补录14821.lean#L102) · [第 22 条 · 指定主体实际经办的核对](条文补录14837.lean#L231) · [第 23 条 · 明列经办方与办理记录](条文补录14801.lean#L147) · [第 24 条 · 会议议程入口核对](条文补录14806.lean#L12) · [第 25 条 · 适用语境与选择办理](条文补录14860.lean#L300) · [第 26 条 · 议程及表决前阶段核对](条文补录14806.lean#L26) · [第 27 条 · 提请决定与决定记录](条文补录14856.lean#L30) · [第 28 条 · 交付表决与表决记录](条文补录14856.lean#L47) · [第 29 条 · 明列经办方与办理记录](条文补录14801.lean#L162) · [第 30 条 · 联名路径人数下限](条文补录14827.lean#L81) · [第 31 条 · 前件和对应事项之事前办理](条文补录19501.lean#L44) · [第 32 条 · 前一环节结束后的事项时序](条文补录14853.lean#L30) · [第 33 条 · 办理事项与权限核对](条文补录14834.lean#L12) · [第 34 条 · 前一环节结束后的事项时序](条文补录14853.lean#L48) · [第 35 条 · 暂缓表决记录](条文补录14841.lean#L50) · [第 36 条 · 适用语境与履行义务](条文补录14860.lean#L317) · [第 37 条 · 适用语境与履行义务](条文补录14860.lean#L334) · [第 38 条 · 指定主体实际经办的核对](条文补录14837.lean#L248) · [第 39 条 · 条件义务](条文补录401.lean#L67) · [第 40 条 · 适用语境与履行义务](条文补录14860.lean#L351) · [第 41 条 · 听取职责核对](条文补录2801.lean#L52) · [第 42 条 · 可选行为记录](条文补录14841.lean#L69) · [第 43 条 · 适用语境与履行义务](条文补录14860.lean#L368) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 45 条 · 会议议程入口核对](条文补录14806.lean#L40) · [第 46 条 · 指定事件之后的办理记录](条文补录14824.lean#L138) · [第 47 条 · 联名路径人数下限](条文补录14827.lean#L98) · [第 48 条 · 适用语境与选择办理](条文补录14860.lean#L385) · [第 49 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 50 条 · 指定事件之后的办理记录](条文补录14824.lean#L154) · [第 51 条 · 指定事件之后的办理记录](条文补录14824.lean#L170) · [第 52 条 · 指定事件之后的办理记录](条文补录14824.lean#L186) · [第 53 条 · 指定主体实际经办的核对](条文补录14837.lean#L265) · [第 54 条 · 机构身份与可选事项记录](条文补录14840.lean#L100) · [第 55 条 · 指定事件之后的办理记录](条文补录14824.lean#L202) · [第 56 条 · 明列经办方与办理记录](条文补录14801.lean#L177) · [第 57 条 · 地方解释的效力层级](条文补录18601.lean#L26) · [第 58 条 · 完整前件与应办分支](条文补录14813.lean#L62) · [第 59 条 · 单项禁止记录核对](条文补录14809.lean#L12) · [第 60 条 · 机构身份与可选事项记录](条文补录14840.lean#L118) · [61](南昌市制定地方性法规条例.lean#L11) · [第 62 条 · 适用语境与履行义务](条文补录14860.lean#L402) · [第 63 条 · 适用语境与行使权利](条文补录14860.lean#L419) · [第 64 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 65 条 · 完整前件与应办分支](条文补录14813.lean#L79) · [第 66 条 · 完整前件与应办分支](条文补录14813.lean#L96) · [第 67 条 · 义务](行为规范001.lean#L96) · [第 68 条 · 适用语境与履行义务](条文补录14860.lean#L436) · [第 69 条 · 何时开始施行](条文补录14401.lean#L14) |
| [南昌市历史文化名城保护条例](原文/南昌市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L130) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 6 条 · 指定主体共同办理的核对](条文补录13901.lean#L27) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 8 条 · 鼓励事项](条文补录1501.lean#L110) · [第 9 条 · 加强工作](条文补录1701.lean#L51) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 11 条 · 及时办理](条文补录1201.lean#L117) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 13 条 · 按项核对择一事由](条文补录9301.lean#L29) · [第 14 条 · 义务](行为规范001.lean#L525) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L529) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [20](南昌市历史文化名城保护条例.lean#L11) · [第 21 条 · 清单义务适用](条文补录2001.lean#L27) · [第 22 条 · 并列时效核对](条文补录2301.lean#L82) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L156) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 27 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 29 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 30 条 · 义务中的两个备选分支](条文补录11801.lean#L12) · [第 31 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 32 条 · 条件义务](条文补录401.lean#L93) · [第 33 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 34 条 · 普遍禁止](条文补录701.lean#L53) · [第 35 条 · 阶段义务](条文补录501.lean#L67) · [第 36 条 · 规划方案核对](条文补录1401.lean#L78) · [第 37 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 38 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 39 条 · 法律法规转致](条文补录1001.lean#L78) · [第 40 条 · 罚款区间](条文补录001.lean#L657) · [第 41 条 · 罚款区间](数值规则.lean#L118) · [第 42 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 44 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 45 条 · 何时开始施行](条文补录001.lean#L671) |
| [南昌市国有企业法定代表人任期经济责任审计条例](原文/南昌市国有企业法定代表人任期经济责任审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128094dc14b36) | 32 | [1](南昌市国有企业法定代表人任期经济责任审计条例.lean#L11) · [2](南昌市国有企业法定代表人任期经济责任审计条例.lean#L25) · [3](南昌市国有企业法定代表人任期经济责任审计条例.lean#L39) · [4](南昌市国有企业法定代表人任期经济责任审计条例.lean#L53) · [5](南昌市国有企业法定代表人任期经济责任审计条例.lean#L67) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [7](南昌市国有企业法定代表人任期经济责任审计条例.lean#L83) · [第 8 条 · 阶段义务](条文补录501.lean#L80) · [9](南昌市国有企业法定代表人任期经济责任审计条例.lean#L97) · [10](南昌市国有企业法定代表人任期经济责任审计条例.lean#L112) · [11](南昌市国有企业法定代表人任期经济责任审计条例.lean#L126) · [第 12 条 · 义务](行为规范001.lean#L103) · [13](南昌市国有企业法定代表人任期经济责任审计条例.lean#L143) · [14](南昌市国有企业法定代表人任期经济责任审计条例.lean#L164) · [15](南昌市国有企业法定代表人任期经济责任审计条例.lean#L179) · [16](南昌市国有企业法定代表人任期经济责任审计条例.lean#L194) · [17](南昌市国有企业法定代表人任期经济责任审计条例.lean#L215) · [18](南昌市国有企业法定代表人任期经济责任审计条例.lean#L229) · [19](南昌市国有企业法定代表人任期经济责任审计条例.lean#L243) · [20](南昌市国有企业法定代表人任期经济责任审计条例.lean#L258) · [21](南昌市国有企业法定代表人任期经济责任审计条例.lean#L274) · [22](南昌市国有企业法定代表人任期经济责任审计条例.lean#L289) · [23](南昌市国有企业法定代表人任期经济责任审计条例.lean#L305) · [24](南昌市国有企业法定代表人任期经济责任审计条例.lean#L319) · [25](南昌市国有企业法定代表人任期经济责任审计条例.lean#L333) · [26](南昌市国有企业法定代表人任期经济责任审计条例.lean#L348) · [27](南昌市国有企业法定代表人任期经济责任审计条例.lean#L362) · [28](南昌市国有企业法定代表人任期经济责任审计条例.lean#L377) · [29](南昌市国有企业法定代表人任期经济责任审计条例.lean#L391) · [30](南昌市国有企业法定代表人任期经济责任审计条例.lean#L405) · [31](南昌市国有企业法定代表人任期经济责任审计条例.lean#L419) · [32](南昌市国有企业法定代表人任期经济责任审计条例.lean#L433) |
| [南昌市城乡建设档案管理条例](原文/南昌市城乡建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3) | 27 | [1](南昌市城乡建设档案管理条例.lean#L11) · [2](南昌市城乡建设档案管理条例.lean#L25) · [3](南昌市城乡建设档案管理条例.lean#L40) · [4](南昌市城乡建设档案管理条例.lean#L54) · [5](南昌市城乡建设档案管理条例.lean#L69) · [6](南昌市城乡建设档案管理条例.lean#L98) · [7](南昌市城乡建设档案管理条例.lean#L115) · [第 8 条 · 并列义务](条文补录401.lean#L106) · [9](南昌市城乡建设档案管理条例.lean#L129) · [10](南昌市城乡建设档案管理条例.lean#L143) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 12 条 · 条件义务](条文补录401.lean#L119) · [13](南昌市城乡建设档案管理条例.lean#L163) · [14](南昌市城乡建设档案管理条例.lean#L177) · [15](南昌市城乡建设档案管理条例.lean#L192) · [16](南昌市城乡建设档案管理条例.lean#L207) · [17](南昌市城乡建设档案管理条例.lean#L222) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [19](南昌市城乡建设档案管理条例.lean#L237) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [22](南昌市城乡建设档案管理条例.lean#L251) · [23](南昌市城乡建设档案管理条例.lean#L266) · [第 24 条 · 罚款区间](数值规则.lean#L131) · [25](南昌市城乡建设档案管理条例.lean#L280) · [第 26 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [27](南昌市城乡建设档案管理条例.lean#L297) |
| [南昌市城市地下管线管理条例](原文/南昌市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 权利行使逐份记录核对](条文补录9101.lean#L84) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 10 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 11 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 12 条 · 条件义务](条文补录401.lean#L275) · [第 13 条 · 并列义务](条文补录401.lean#L288) · [第 14 条 · 条件义务](条文补录401.lean#L301) · [第 15 条 · 分句条件义务](条文补录601.lean#L274) · [第 16 条 · 义务](行为规范001.lean#L624) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 18 条 · 阶段义务](条文补录501.lean#L145) · [第 19 条 · 并列行为核对](条文补录2301.lean#L110) · [第 20 条 · 条件义务](条文补录401.lean#L314) · [21](南昌市城市地下管线管理条例.lean#L11) · [第 22 条 · 条件禁止](条文补录401.lean#L327) · [第 23 条 · 并列行为核对](条文补录2301.lean#L124) · [第 24 条 · 条件义务](条文补录401.lean#L340) · [第 25 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 26 条 · 清单义务适用](条文补录2001.lean#L41) · [第 27 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 28 条 · 事后履责分支核对](条文补录3701.lean#L82) · [第 29 条 · 并列两项任务](条文补录1101.lean#L117) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 31 条 · 义务](行为规范001.lean#L628) · [第 32 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 33 条 · 义务](行为规范001.lean#L632) · [第 34 条 · 义务](行为规范001.lean#L636) · [第 35 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 36 条 · 条件义务](条文补录401.lean#L353) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 38 条 · 禁止](行为规范001.lean#L640) · [第 39 条 · 义务](行为规范001.lean#L644) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 41 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 42 条 · 鼓励事项](条文补录1501.lean#L124) · [第 43 条 · 义务](行为规范001.lean#L648) · [第 44 条 · 阶段义务](条文补录501.lean#L158) · [第 45 条 · 配合职责核对](条文补录2801.lean#L104) · [第 46 条 · 条件义务](条文补录401.lean#L366) · [第 47 条 · 日数余量](条文补录001.lean#L992) · [第 48 条 · 义务](行为规范001.lean#L652) · [第 49 条 · 规定要求核对](条文补录1401.lean#L169) · [第 50 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 51 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 52 条 · 限期指令核对](条文补录2601.lean#L82) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 54 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L11) · [55](施行日期.lean#L1) |
| [南昌市城市绿化管理规定](原文/南昌市城市绿化管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14822.lean#L83) · [第 2 条 · 主语或事项与履行记录](条文补录14821.lean#L174) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14840.lean#L262) · [第 5 条 · 分工和事项分别核对](条文补录14819.lean#L40) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 9 条 · 明示承办与办理环节](条文补录14808.lean#L26) · [第 10 条 · 并列主体的禁止行为](条文补录14849.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L747) · [第 12 条 · 同句分段核对义务与义务](条文补录14843.lean#L120) · [第 13 条 · 转引依据与办理记录](条文补录14832.lean#L42) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 15 条 · 完整前件与指定办理分支](条文补录14813.lean#L215) · [第 16 条 · 适用语境与履行义务](条文补录14860.lean#L674) · [第 17 条 · 明确事项核对](条文补录14820.lean#L12) · [第 18 条 · 后续条件和初始情形分开核对](条文补录14812.lean#L48) · [第 19 条 · 适用语境与履行义务](条文补录14860.lean#L691) · [第 20 条 · 机构身份与应办事项记录](条文补录14840.lean#L280) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 22 条 · 单项政策用词核对](条文补录14847.lean#L10) · [第 23 条 · 机构身份与应办事项记录](条文补录14840.lean#L298) · [第 24 条 · 义务](行为规范001.lean#L751) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 27 条 · 前件合读与禁止行为](条文补录15301.lean#L137) · [第 28 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L28) · [第 29 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 30 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L80) · [第 31 条 · 条件与行为同案核对](条文补录14838.lean#L26) · [第 32 条 · 禁令中的两个并列分支](条文补录14842.lean#L30) · [第 33 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 35 条 · 禁止](行为规范001.lean#L755) · [第 36 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 37 条 · 同句分段核对义务与禁止](条文补录14843.lean#L138) · [38](南昌市城市绿化管理规定.lean#L11) · [第 39 条 · 义务](行为规范001.lean#L759) · [第 40 条 · 责令事项及前提核对](条文补录14814.lean#L227) · [第 41 条 · 罚款区间](数值规则.lean#L258) · [第 42 条 · 处罚条件及认定核对](条文补录14814.lean#L245) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 45 条 · 参照依据与可比性记录](条文补录14832.lean#L58) · [第 46 条 · 指定主体实际经办的核对](条文补录14837.lean#L333) · [第 47 条 · 何时开始施行](条文补录14202.lean#L292) |
| [南昌市城市道路管理条例](原文/南昌市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 并列主体义务核对](条文补录14850.lean#L25) · [第 6 条 · 义务](行为规范001.lean#L766) · [第 7 条 · 可选行为记录](条文补录14841.lean#L126) · [第 8 条 · 并列行为核对](条文补录2301.lean#L138) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 10 条 · 日数余量](条文补录001.lean#L1351) · [第 11 条 · 同句分段核对义务与义务](条文补录13001.lean#L48) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 13 条 · 分句条件义务](条文补录601.lean#L417) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 15 条 · 选项和禁令分句分别核对](条文补录10301.lean#L76) · [第 16 条 · 办理管理主体](条文补录2201.lean#L220) · [第 17 条 · 当时履责分支核对](条文补录3701.lean#L124) · [第 18 条 · 办理程度核对](条文补录2501.lean#L104) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L429) · [第 20 条 · 阶段义务](条文补录501.lean#L171) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 22 条 · 制定文件](条文补录1601.lean#L129) · [第 23 条 · 义务](行为规范001.lean#L770) · [第 24 条 · 首项核对明列禁止](条文补录17501.lean#L54) · [第 25 条 · 分句条件义务](条文补录601.lean#L430) · [第 26 条 · 工作日数余量](条文补录001.lean#L1364) · [第 27 条 · 提前量](条文补录101.lean#L212) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 29 条 · 两项禁止](条文补录601.lean#L443) · [第 30 条 · 按引导语核对前两项义务](条文补录16301.lean#L130) · [第 31 条 · 日数余量](条文补录001.lean#L1377) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L191) · [第 33 条 · 工作日数余量](条文补录001.lean#L1390) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 35 条 · 标准规范核对](条文补录1401.lean#L247) · [第 36 条 · 条件义务](条文补录401.lean#L392) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 38 条 · 立即办理](条文补录1201.lean#L182) · [第 39 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 40 条 · 工作日数余量](条文补录001.lean#L1404) · [第 41 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 43 条 · 立即办理](条文补录1201.lean#L208) · [第 44 条 · 任一情形](条文补录001.lean#L1418) · [45](南昌市城市道路管理条例.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L1434) · [第 47 条 · 罚款区间](条文补录001.lean#L1451) · [第 48 条 · 罚款区间](条文补录001.lean#L1467) · [第 49 条 · 罚款区间](条文补录001.lean#L1484) · [第 50 条 · 罚款区间](数值规则.lean#L278) · [第 51 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [第 52 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L62) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 54 条 · 明列依据与办理记录核对](条文补录14802.lean#L11) · [第 55 条 · 参照执行与事项核对](条文补录8501.lean#L207) · [第 56 条 · 何时开始施行](条文补录14202.lean#L309) |
| [南昌市城市防洪条例](原文/南昌市城市防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e) | 58 | [1](南昌市城市防洪条例.lean#L11) · [第 2 条 · 主语或事项与履行记录](条文补录14821.lean#L192) · [3](南昌市城市防洪条例.lean#L23) · [第 4 条 · 并列工作原则逐项记录](条文补录14848.lean#L29) · [第 5 条 · 主语或事项与履行记录](条文补录14821.lean#L210) · [第 6 条 · 指定主体实际经办的核对](条文补录14837.lean#L350) · [第 7 条 · 直接负责事项](条文补录801.lean#L221) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 9 条 · 并列主体义务核对](条文补录14850.lean#L39) · [第 10 条 · 义务](行为规范001.lean#L777) · [第 11 条 · 适用语境与履行义务](条文补录14860.lean#L708) · [第 12 条 · 机构身份与应办事项记录](条文补录14840.lean#L316) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 14 条 · 明示承办与办理环节](条文补录14808.lean#L42) · [15](南昌市城市防洪条例.lean#L35) · [第 16 条 · 适用语境与履行义务](条文补录14860.lean#L725) · [第 17 条 · 如实提供](条文补录1201.lean#L221) · [第 18 条 · 义务](行为规范001.lean#L781) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L455) · [20](南昌市城市防洪条例.lean#L51) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L263) · [第 22 条 · 明列经办方与办理记录](条文补录14801.lean#L207) · [23](南昌市城市防洪条例.lean#L68) · [第 24 条 · 义务](行为规范001.lean#L785) · [第 25 条 · 禁止](行为规范001.lean#L789) · [第 26 条 · 适用语境与履行义务](条文补录14860.lean#L742) · [第 27 条 · 单项禁止记录核对](条文补录14809.lean#L32) · [第 28 条 · 转引依据与办理记录](条文补录14832.lean#L74) · [29](南昌市城市防洪条例.lean#L81) · [第 30 条 · 适用语境与选择办理](条文补录14860.lean#L759) · [第 31 条 · 义务](行为规范001.lean#L793) · [32](南昌市城市防洪条例.lean#L93) · [33](南昌市城市防洪条例.lean#L110) · [34](南昌市城市防洪条例.lean#L127) · [第 35 条 · 主语或事项与履行记录](条文补录14821.lean#L228) · [第 36 条 · 转引依据与办理记录](条文补录14832.lean#L90) · [第 37 条 · 适用语境与选择办理](条文补录14860.lean#L776) · [38](南昌市城市防洪条例.lean#L151) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [40](南昌市城市防洪条例.lean#L164) · [第 41 条 · 机构身份与应办事项记录](条文补录14840.lean#L334) · [第 42 条 · 机构身份与应办事项记录](条文补录14840.lean#L352) · [第 43 条 · 主语或事项与履行记录](条文补录14821.lean#L246) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 45 条 · 禁止](行为规范001.lean#L797) · [46](南昌市城市防洪条例.lean#L176) · [47](南昌市城市防洪条例.lean#L191) · [第 48 条 · 责令停止事项核对](条文补录14815.lean#L11) · [第 49 条 · 责令事项及前提核对](条文补录14814.lean#L263) · [第 50 条 · 罚款区间](数值规则.lean#L291) · [51](南昌市城市防洪条例.lean#L204) · [52](南昌市城市防洪条例.lean#L218) · [第 53 条 · 条件许可行为](条文补录901.lean#L155) · [第 54 条 · 义务履行逐份记录核对](条文补录14854.lean#L66) · [第 55 条 · 追责前提及认定核对](条文补录14814.lean#L281) · [56](南昌市城市防洪条例.lean#L230) · [第 57 条 · 指定主体实际经办的核对](条文补录14837.lean#L367) · [第 58 条 · 何时开始施行](条文补录14202.lean#L323) |
| [南昌市娱乐场所治安管理条例](原文/南昌市娱乐场所治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea) | 31 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 职责分工事项](条文补录801.lean#L236) · [第 6 条 · 义务](行为规范001.lean#L804) · [7](南昌市娱乐场所治安管理条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L808) · [9](南昌市娱乐场所治安管理条例.lean#L30) · [第 10 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L32) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L236) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L252) · [第 13 条 · 适用语境与禁止行为](条文补录13801.lean#L96) · [第 14 条 · 义务](行为规范001.lean#L812) · [第 15 条 · 数量下限](条文补录101.lean#L224) · [第 16 条 · 义务](行为规范001.lean#L816) · [第 17 条 · 禁止行为](条文补录001.lean#L1497) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 19 条 · 期限余量](数值规则.lean#L304) · [20](南昌市娱乐场所治安管理条例.lean#L48) · [第 21 条 · 义务](行为规范001.lean#L820) · [第 22 条 · 日数余量](条文补录001.lean#L1522) · [第 23 条 · 并列义务](条文补录401.lean#L405) · [第 24 条 · 禁止](行为规范001.lean#L824) · [第 25 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 26 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L62) · [第 27 条 · 罚款区间](条文补录001.lean#L1537) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 29 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 30 条 · 可选行为逐份记录核对](条文补录9101.lean#L102) · [第 31 条 · 何时开始施行](条文补录14401.lean#L45) |
| [南昌市实施《中华人民共和国集会游行示威法》若干规定](原文/南昌市实施《中华人民共和国集会游行示威法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e) | 23 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L29) · [第 2 条 · 规定要求核对](条文补录1401.lean#L260) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L117) · [4](南昌市实施《中华人民共和国集会游行示威法》若干规定.lean#L11) · [第 5 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 6 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 7 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 8 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 9 条 · 阶段义务](条文补录501.lean#L184) · [第 10 条 · 立即办理](条文补录1201.lean#L234) · [第 11 条 · 分句条件义务](条文补录601.lean#L456) · [第 12 条 · 任一情形](条文补录001.lean#L1550) · [第 13 条 · 期限余量](数值规则.lean#L341) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L147) · [第 15 条 · 未办手续禁止分支](条文补录3501.lean#L41) · [第 16 条 · 明示选择分句的行使与保留](条文补录30201.lean#L55) · [第 17 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 18 条 · 禁止行为](条文补录001.lean#L1567) · [第 19 条 · 并列行为核对](条文补录2301.lean#L152) · [第 20 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L114) · [第 21 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L119) · [第 22 条 · 办理管理主体](条文补录2201.lean#L233) · [第 23 条 · 何时开始施行](条文补录14202.lean#L354) |
| [南昌市居家养老服务条例](原文/南昌市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f) | 48 | [1](南昌市居家养老服务条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L210) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 5 条 · 分项义务](条文补录301.lean#L226) · [第 6 条 · 直接负责事项](条文补录801.lean#L251) · [第 7 条 · 分项义务](条文补录301.lean#L249) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 12 条 · 依规办理核对](条文补录3801.lean#L110) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 14 条 · 义务](行为规范001.lean#L858) · [第 15 条 · 义务](行为规范001.lean#L862) · [16](南昌市居家养老服务条例.lean#L23) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 18 条 · 标准规范核对](条文补录1401.lean#L273) · [第 19 条 · 普遍禁止](条文补录701.lean#L92) · [第 20 条 · 数量下限](条文补录101.lean#L236) · [第 21 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 24 条 · 义务](行为规范001.lean#L866) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 26 条 · 条件义务](条文补录401.lean#L418) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 29 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L131) · [第 30 条 · 鼓励事项](条文补录1501.lean#L152) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 34 条 · 机构身份与应办事项记录](条文补录14840.lean#L370) · [第 35 条 · 义务](行为规范001.lean#L870) · [第 36 条 · 并列义务](条文补录401.lean#L431) · [第 37 条 · 会同职责核对](条文补录2801.lean#L156) · [第 38 条 · 层级履行核对](条文补录4701.lean#L163) · [第 39 条 · 义务](行为规范001.lean#L874) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 41 条 · 机构身份与应办事项记录](条文补录14840.lean#L388) · [第 42 条 · 法律法规转致](条文补录1001.lean#L208) · [第 43 条 · 罚款区间](数值规则.lean#L355) · [第 44 条 · 罚款区间](条文补录001.lean#L1588) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 48 条 · 何时开始施行](条文补录001.lean#L1601) |
| [南昌市工业园区环境保护管理条例](原文/南昌市工业园区环境保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列三项任务](条文补录1101.lean#L169) · [第 4 条 · 清单义务适用](条文补录2001.lean#L83) · [第 5 条 · 职责分工事项](条文补录801.lean#L266) · [第 6 条 · 并列原则核对](条文补录1401.lean#L286) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 9 条 · 条件禁止](条文补录401.lean#L444) · [第 10 条 · 分句条件义务](条文补录601.lean#L482) · [第 11 条 · 并列行为核对](条文补录2301.lean#L166) · [第 12 条 · 义务](行为规范001.lean#L881) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 17 条 · 义务](行为规范001.lean#L885) · [18](南昌市工业园区环境保护管理条例.lean#L11) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 20 条 · 制定文件](条文补录1601.lean#L155) · [第 21 条 · 周期办理](条文补录1201.lean#L247) · [第 22 条 · 配合职责核对](条文补录2801.lean#L169) · [第 23 条 · 任一情形](条文补录001.lean#L1614) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 25 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 26 条 · 何时开始施行](条文补录14202.lean#L371) |
| [南昌市工业节约能源监察条例](原文/南昌市工业节约能源监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8) | 31 | [1](南昌市工业节约能源监察条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L268) · [第 3 条 · 直接负责事项](条文补录801.lean#L281) · [第 4 条 · 义务](行为规范001.lean#L892) · [第 5 条 · 分句条件义务](条文补录601.lean#L495) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 7 条 · 义务](行为规范001.lean#L896) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 9 条 · 提前量](条文补录101.lean#L256) · [第 10 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 11 条 · 义务限定核对·实施方](条文补录10001.lean#L33) · [第 12 条 · 逐项权限核对](条文补录4301.lean#L44) · [第 13 条 · 分句条件义务](条文补录601.lean#L508) · [14](南昌市工业节约能源监察条例.lean#L23) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 16 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 17 条 · 并列义务](条文补录401.lean#L457) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 19 条 · 条件义务](条文补录401.lean#L470) · [第 20 条 · 义务](行为规范001.lean#L900) · [第 21 条 · 并列义务](条文补录401.lean#L483) · [第 22 条 · 期限余量](数值规则.lean#L368) · [第 23 条 · 义务](行为规范001.lean#L904) · [第 24 条 · 同句分段核对权利与可选行为](条文补录13001.lean#L66) · [第 25 条 · 法律法规转致](条文补录1001.lean#L234) · [第 26 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [第 27 条 · 罚款区间](条文补录001.lean#L1631) · [第 28 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 29 条 · 单独分句中的选择办理](条文补录16401.lean#L155) · [第 30 条 · 主体许可行为](条文补录901.lean#L168) · [第 31 条 · 何时开始施行](条文补录14202.lean#L385) |
| [南昌市市政工程设施管理条例](原文/南昌市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [3](南昌市市政工程设施管理条例.lean#L11) · [第 4 条 · 分工和明示地域核对](条文补录14819.lean#L55) · [第 5 条 · 适用语境与履行义务](条文补录14860.lean#L810) · [第 6 条 · 并列主体义务核对](条文补录14850.lean#L53) · [第 7 条 · 义务](行为规范001.lean#L140) · [第 8 条 · 同句分段核对可选行为与可选行为](条文补录14843.lean#L156) · [第 9 条 · 正向行为及其限定核对](条文补录14851.lean#L76) · [第 10 条 · 并列行为核对](条文补录2301.lean#L180) · [第 11 条 · 指定事件之后的办理记录](条文补录14824.lean#L234) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 13 条 · 及时办理](条文补录1201.lean#L260) · [第 14 条 · 同句分段核对义务与禁止](条文补录14843.lean#L174) · [第 15 条 · 正向行为及其限定核对](条文补录15002.lean#L12) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 17 条 · 明示并列义务同案核对](条文补录14829.lean#L27) · [第 18 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L199) · [第 19 条 · 完整前件与应办分支](条文补录14813.lean#L232) · [第 20 条 · 限定方式与履行义务](条文补录14860.lean#L827) · [第 21 条 · 完整前件与应办分支](条文补录14813.lean#L249) · [第 22 条 · 完整前件与应办分支](条文补录14813.lean#L266) · [第 23 条 · 前件合读与选择办理](条文补录15301.lean#L497) · [第 24 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L84) · [第 25 条 · 同句分段核对义务与义务](条文补录14843.lean#L192) · [第 26 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L66) · [第 27 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L600) · [第 28 条 · 直接禁止行为](条文补录14858.lean#L13) · [第 29 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L621) · [第 30 条 · 同句分段核对义务与义务](条文补录14843.lean#L210) · [第 31 条 · 适用语境与履行义务](条文补录14860.lean#L844) · [第 32 条 · 符合要求核对](条文补录3801.lean#L124) · [第 33 条 · 适用语境与履行义务](条文补录14860.lean#L861) · [第 34 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L642) · [第 35 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 36 条 · 同句分段核对义务与义务](条文补录14843.lean#L228) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 38 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L663) · [第 39 条 · 责令限期改正事项核对](条文补录14815.lean#L26) · [第 40 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 41 条 · 罚款上限](条文补录101.lean#L280) · [第 42 条 · 完整前件与应办分支](条文补录14813.lean#L283) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 44 条 · 两处明示条件及对应事项核对](条文补录14812.lean#L66) · [第 45 条 · 处分对象及认定核对](条文补录14814.lean#L317) · [第 46 条 · 明列依据与办理记录核对](条文补录14802.lean#L26) · [第 47 条 · 参照依据与可比性记录](条文补录14832.lean#L122) · [第 48 条 · 何时开始施行](条文补录14202.lean#L413) |
| [南昌市房屋使用安全管理条例](原文/南昌市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 原则适用核对](条文补录3801.lean#L138) · [第 4 条 · 加强工作](条文补录1701.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 并列义务](条文补录401.lean#L522) · [第 7 条 · 并列两项任务](条文补录1101.lean#L182) · [第 8 条 · 层级履行核对](条文补录4701.lean#L178) · [第 9 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L66) · [第 10 条 · 清单义务适用](条文补录2001.lean#L97) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 12 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 13 条 · 分句条件义务](条文补录601.lean#L612) · [第 14 条 · 禁止行为与对象同案核对](条文补录7601.lean#L300) · [第 15 条 · 分句条件禁止](条文补录601.lean#L625) · [第 16 条 · 义务](行为规范001.lean#L945) · [17](南昌市房屋使用安全管理条例.lean#L11) · [第 18 条 · 分句条件义务](条文补录601.lean#L638) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 20 条 · 工作日数余量](条文补录001.lean#L1819) · [第 21 条 · 分句条件义务](条文补录601.lean#L651) · [第 22 条 · 义务](行为规范001.lean#L949) · [第 23 条 · 条件义务](条文补录401.lean#L535) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 26 条 · 义务](行为规范001.lean#L953) · [第 27 条 · 义务](行为规范001.lean#L957) · [第 28 条 · 立即办理](条文补录1201.lean#L286) · [第 29 条 · 期限余量](数值规则.lean#L408) · [第 30 条 · 加强工作](条文补录1701.lean#L168) · [第 31 条 · 并列义务](条文补录401.lean#L548) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 33 条 · 组织职责核对](条文补录2801.lean#L182) · [第 34 条 · 组织职责核对](条文补录2801.lean#L195) · [第 35 条 · 义务](行为规范001.lean#L961) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 37 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 39 条 · 督促职责核对](条文补录2801.lean#L208) · [第 40 条 · 禁止](行为规范001.lean#L965) · [第 41 条 · 罚款区间](条文补录001.lean#L1834) · [第 42 条 · 罚款区间](条文补录001.lean#L1847) · [第 43 条 · 罚款区间](条文补录001.lean#L1860) · [第 44 条 · 罚款区间](条文补录001.lean#L1873) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 46 条 · 罚款区间](条文补录001.lean#L1886) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 48 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 50 条 · 何时开始施行](条文补录001.lean#L1899) |
| [南昌市拥军优属条例](原文/南昌市拥军优属条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d) | 40 | [1](南昌市拥军优属条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [3](南昌市拥军优属条例.lean#L23) · [第 4 条 · 义务](行为规范001.lean#L972) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 义务](行为规范001.lean#L976) · [第 7 条 · 义务](行为规范001.lean#L980) · [第 8 条 · 义务](行为规范001.lean#L984) · [第 9 条 · 义务](行为规范001.lean#L988) · [10](南昌市拥军优属条例.lean#L35) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 12 条 · 义务](行为规范001.lean#L992) · [第 13 条 · 分句前提与独立义务核查](条文补录21001.lean#L11) · [14](南昌市拥军优属条例.lean#L47) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L42) · [16](南昌市拥军优属条例.lean#L60) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [18](南昌市拥军优属条例.lean#L72) · [19](南昌市拥军优属条例.lean#L85) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 21 条 · 义务](行为规范001.lean#L996) · [第 22 条 · 鼓励事项](条文补录1501.lean#L166) · [23](南昌市拥军优属条例.lean#L97) · [第 24 条 · 并列义务](条文补录401.lean#L561) · [第 25 条 · 阶段义务](条文补录501.lean#L197) · [第 26 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 28 条 · 两处明示条件及对应事项核对](条文补录15001.lean#L30) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L605) · [第 30 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 33 条 · 义务](行为规范001.lean#L1000) · [第 34 条 · 按时办理](条文补录1201.lean#L299) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 37 条 · 任一情形](条文补录001.lean#L1912) · [第 38 条 · 罚款区间](数值规则.lean#L423) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 40 条 · 何时开始施行](条文补录14401.lean#L59) |
| [南昌市文明行为促进条例](原文/南昌市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L319) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L336) · [第 5 条 · 职责分工事项](条文补录801.lean#L356) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L105) · [7](南昌市文明行为促进条例.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14860.lean#L878) · [第 9 条 · 义务](行为规范001.lean#L147) · [第 10 条 · 义务](行为规范001.lean#L151) · [第 11 条 · 义务](行为规范001.lean#L155) · [第 12 条 · 按项核对政策支持](条文补录9301.lean#L131) · [第 13 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L28) · [14](南昌市文明行为促进条例.lean#L35) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [16](南昌市文明行为促进条例.lean#L62) · [第 17 条 · 义务](行为规范001.lean#L159) · [第 18 条 · 并列分句核对义务与禁止](条文补录16501.lean#L48) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 20 条 · 鼓励事项](条文补录1501.lean#L208) · [第 21 条 · 政策表述与事项](条文补录14846.lean#L27) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 条件许可行为](条文补录901.lean#L194) · [第 25 条 · 鼓励事项](条文补录1501.lean#L236) · [第 26 条 · 工作措施与目标分列核对](条文补录14845.lean#L31) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 30 条 · 层级履行核对](条文补录4701.lean#L238) · [第 31 条 · 鼓励事项](条文补录1501.lean#L250) · [第 32 条 · 并列义务](条文补录401.lean#L587) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 34 条 · 义务](行为规范001.lean#L163) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 38 条 · 条件义务](条文补录401.lean#L600) · [第 39 条 · 义务分支的明文例外](条文补录11501.lean#L30) · [第 40 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 41 条 · 机构身份与应办事项记录](条文补录14840.lean#L406) · [第 42 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 43 条 · 处罚条件及认定核对](条文补录13701.lean#L209) · [第 44 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 46 条 · 何时开始施行](条文补录14202.lean#L458) |
| [南昌市森林公园管理条例](原文/南昌市森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14822.lean#L101) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14831.lean#L138) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 4 条 · 机构身份与职责记录](条文补录14840.lean#L424) · [5](南昌市森林公园管理条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L181) · [第 7 条 · 明列依据与办理记录核对](条文补录14802.lean#L41) · [第 8 条 · 受保护事项及适用前提](条文补录23201.lean#L8) · [第 9 条 · 义务](行为规范001.lean#L185) · [第 10 条 · 适用语境与履行义务](条文补录15003.lean#L11) · [第 11 条 · 工作措施与目标分列核对](条文补录14845.lean#L50) · [第 12 条 · 义务](行为规范001.lean#L189) · [第 13 条 · 义务](行为规范001.lean#L193) · [第 14 条 · 义务](行为规范001.lean#L197) · [第 15 条 · 同句分段核对禁止与义务](条文补录14843.lean#L246) · [第 16 条 · 主语或事项与履行记录](条文补录14821.lean#L264) · [第 17 条 · 义务](行为规范001.lean#L201) · [18](南昌市森林公园管理条例.lean#L28) · [第 19 条 · 主语或事项与履行记录](条文补录14821.lean#L282) · [第 20 条 · 义务中的两项关联记录](条文补录14828.lean#L46) · [第 21 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L684) · [第 22 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 24 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L705) · [第 25 条 · 处罚条件及认定核对](条文补录14814.lean#L335) · [第 26 条 · 处分对象及认定核对](条文补录14814.lean#L353) · [第 27 条 · 何时开始施行](条文补录14202.lean#L486) |
| [南昌市殡葬管理条例](原文/南昌市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb) | 51 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14822.lean#L119) · [第 2 条 · 地域边界与适用事项比对](条文补录14859.lean#L26) · [第 3 条 · 制度运行与推行核对](条文补录14833.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L208) · [第 5 条 · 分工和明示地域核对](条文补录14819.lean#L70) · [6](南昌市殡葬管理条例.lean#L11) · [第 7 条 · 各级职责](条文补录701.lean#L118) · [第 8 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L726) · [第 9 条 · 完整前件与应办分支](条文补录14813.lean#L300) · [第 10 条 · 前件合读与禁止行为](条文补录15301.lean#L677) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L209) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 14 条 · 数量上限](条文补录101.lean#L299) · [第 15 条 · 应为事项正反记录核对](条文补录14811.lean#L52) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 17 条 · 适用语境与禁止行为](条文补录14860.lean#L895) · [第 18 条 · 适用语境与禁止行为](条文补录14860.lean#L912) · [第 19 条 · 完整前件与应办分支](条文补录14813.lean#L317) · [第 20 条 · 直接禁止行为](条文补录14858.lean#L26) · [21](南昌市殡葬管理条例.lean#L30) · [第 22 条 · 适用语境与履行义务](条文补录14860.lean#L929) · [第 23 条 · 单独分句中的禁止行为](条文补录16401.lean#L227) · [第 24 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L747) · [第 25 条 · 同句分段核对禁止与禁止](条文补录14843.lean#L264) · [第 26 条 · 完整前件与应办分支](条文补录14813.lean#L334) · [第 27 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L768) · [第 28 条 · 两项措施逐项核对](条文补录14845.lean#L69) · [第 29 条 · 义务](行为规范001.lean#L212) · [第 30 条 · 后续条件和初始情形分开核对](条文补录14812.lean#L84) · [第 31 条 · 条件与行为同案核对](条文补录14838.lean#L56) · [第 32 条 · 直接禁止行为](条文补录14858.lean#L39) · [第 33 条 · 直接禁止行为](条文补录14858.lean#L52) · [第 34 条 · 义务](行为规范001.lean#L216) · [第 35 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L173) · [第 36 条 · 责令事项及前提核对](条文补录14814.lean#L371) · [第 37 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L789) · [38](南昌市殡葬管理条例.lean#L46) · [第 39 条 · 责令事项及前提核对](条文补录14814.lean#L389) · [第 40 条 · 明列经办方与办理记录](条文补录14801.lean#L222) · [第 41 条 · 责令事项及前提核对](条文补录14814.lean#L407) · [第 42 条 · 处罚条件及认定核对](条文补录14814.lean#L425) · [第 43 条 · 责令事项及前提核对](条文补录14814.lean#L443) · [第 44 条 · 责令事项及前提核对](条文补录14814.lean#L461) · [第 45 条 · 条件许可行为](条文补录14844.lean#L12) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 47 条 · 处分对象及认定核对](条文补录14814.lean#L479) · [第 48 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L113) · [第 49 条 · 转引依据与办理记录](条文补录14832.lean#L138) · [第 50 条 · 指定主体实际经办的核对](条文补录14837.lean#L435) · [第 51 条 · 何时开始施行](条文补录14202.lean#L500) |
| [南昌市消防条例](原文/南昌市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L374) · [3](南昌市消防条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 10 条 · 编制文件](条文补录1601.lean#L285) · [第 11 条 · 规定要求核对](条文补录1401.lean#L325) · [第 12 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 13 条 · 分句条件义务](条文补录601.lean#L703) · [第 14 条 · 普遍禁止](条文补录701.lean#L157) · [第 15 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L62) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 18 条 · 标准规范核对](条文补录1401.lean#L338) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 20 条 · 分项义务](条文补录301.lean#L390) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 23 条 · 义务](行为规范001.lean#L1144) · [第 24 条 · 规划方案核对](条文补录1401.lean#L351) · [第 25 条 · 周期办理](条文补录1201.lean#L377) · [第 26 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 27 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 28 条 · 分句条件义务](条文补录601.lean#L716) · [第 29 条 · 单独分句中的履行义务](条文补录16401.lean#L245) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 32 条 · 各级职责](条文补录701.lean#L170) · [第 33 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 34 条 · 义务](行为规范001.lean#L1148) · [第 35 条 · 免费办理](条文补录1201.lean#L390) · [第 36 条 · 义务](行为规范001.lean#L1152) · [第 37 条 · 并列义务](条文补录401.lean#L639) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L729) · [第 39 条 · 义务](行为规范001.lean#L1156) · [第 40 条 · 办理管理主体](条文补录2201.lean#L259) · [第 41 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L62) · [第 42 条 · 组织职责核对](条文补录2801.lean#L325) · [第 43 条 · 组织职责核对](条文补录2801.lean#L338) · [第 44 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L84) · [第 45 条 · 提前量](条文补录101.lean#L312) · [第 46 条 · 法律法规转致](条文补录1001.lean#L403) · [第 47 条 · 罚款区间](条文补录001.lean#L2018) · [第 48 条 · 罚款区间](条文补录001.lean#L2031) · [第 49 条 · 罚款区间](条文补录001.lean#L2044) · [第 50 条 · 罚款区间](条文补录001.lean#L2059) · [第 51 条 · 罚款区间](数值规则.lean#L464) · [第 52 条 · 罚款区间](条文补录001.lean#L2074) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 54 条 · 何时开始施行](条文补录14401.lean#L73) |
| [南昌市涉及国家安全事项建设项目管理条例](原文/南昌市涉及国家安全事项建设项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 地域和事项](条文补录301.lean#L410) · [第 4 条 · 直接负责事项](条文补录801.lean#L386) · [第 5 条 · 义务](行为规范001.lean#L1163) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 7 条 · 阶段义务](条文补录501.lean#L236) · [第 8 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 9 条 · 履行方式限定核对](条文补录6201.lean#L90) · [第 10 条 · 分句条件义务](条文补录601.lean#L742) · [第 11 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 12 条 · 工作日数余量](条文补录001.lean#L2087) · [13](南昌市涉及国家安全事项建设项目管理条例.lean#L11) · [第 14 条 · 分句条件义务](条文补录601.lean#L755) · [15](南昌市涉及国家安全事项建设项目管理条例.lean#L25) · [第 16 条 · 日数余量](条文补录001.lean#L2104) · [第 17 条 · 并列行为核对](条文补录2301.lean#L222) · [第 18 条 · 义务](行为规范001.lean#L1167) · [第 19 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L209) · [第 20 条 · 罚款区间](条文补录001.lean#L2117) · [第 21 条 · 罚款区间](条文补录001.lean#L2130) · [第 22 条 · 罚款区间](条文补录001.lean#L2143) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 24 条 · 期限余量](数值规则.lean#L477) · [第 25 条 · 何时开始施行](条文补录14202.lean#L528) |
| [南昌市滕王阁名胜区保护条例](原文/南昌市滕王阁名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14822.lean#L137) · [第 2 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L810) · [第 3 条 · 适用语境与履行义务](条文补录14860.lean#L946) · [4](南昌市滕王阁名胜区保护条例.lean#L57) · [5](南昌市滕王阁名胜区保护条例.lean#L11) · [第 6 条 · 限定方式与履行义务](条文补录14860.lean#L963) · [7](南昌市滕王阁名胜区保护条例.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L223) · [第 9 条 · 同一义务下的连续要求记录](条文补录14803.lean#L45) · [第 10 条 · 单独分句中的禁止行为](条文补录16401.lean#L263) · [第 11 条 · 义务](行为规范001.lean#L227) · [第 12 条 · 义务和禁令分句分别核对](条文补录14861.lean#L76) · [第 13 条 · 限定方式与履行义务](条文补录14860.lean#L980) · [第 14 条 · 征求职责核对](条文补录2801.lean#L351) · [第 15 条 · 单项禁止记录核对](条文补录14809.lean#L52) · [第 16 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 17 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L831) · [第 18 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L852) · [第 19 条 · 处罚条件及认定核对](条文补录14814.lean#L497) · [第 20 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 21 条 · 追责前提及认定核对](条文补录14814.lean#L515) · [第 22 条 · 条件许可行为](条文补录14844.lean#L25) · [第 23 条 · 指定主体实际经办的核对](条文补录14837.lean#L452) · [第 24 条 · 何时开始施行](条文补录14202.lean#L542) |
| [南昌市爱国卫生工作条例](原文/南昌市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779) | 40 | [1](南昌市爱国卫生工作条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L517) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 6 条 · 逐年活动月份核对](条文补录11301.lean#L26) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 10 条 · 明确事项核对](条文补录3001.lean#L38) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 13 条 · 并列两项任务](条文补录1101.lean#L468) · [第 14 条 · 义务](行为规范001.lean#L234) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [17](南昌市爱国卫生工作条例.lean#L27) · [第 18 条 · 组织开展活动](条文补录1701.lean#L259) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 21 条 · 并列五项任务](条文补录1101.lean#L481) · [第 22 条 · 义务](行为规范001.lean#L238) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 26 条 · 并列两项任务](条文补录1101.lean#L494) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 28 条 · 分句条件义务](条文补录601.lean#L794) · [第 29 条 · 鼓励事项](条文补录1501.lean#L292) · [第 30 条 · 并列两项任务](条文补录1101.lean#L507) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 32 条 · 并列公开核对](条文补录2301.lean#L236) · [第 33 条 · 义务](行为规范001.lean#L242) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 35 条 · 及时办理](条文补录1201.lean#L455) · [第 36 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L102) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L481) · [39](南昌市爱国卫生工作条例.lean#L61) · [第 40 条 · 何时开始施行](条文补录14202.lean#L576) |
| [南昌市电梯安全管理条例](原文/南昌市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L249) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 4 条 · 直接负责事项](条文补录801.lean#L431) · [第 5 条 · 义务](行为规范002.lean#L12) · [第 6 条 · 加强工作](条文补录1701.lean#L272) · [第 7 条 · 义务](行为规范002.lean#L16) · [第 8 条 · 鼓励事项](条文补录1501.lean#L334) · [第 9 条 · 条件义务](条文补录401.lean#L691) · [第 10 条 · 义务](行为规范002.lean#L20) · [第 11 条 · 义务](行为规范002.lean#L24) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 13 条 · 事后履责分支核对](条文补录3701.lean#L208) · [第 14 条 · 义务](行为规范002.lean#L28) · [第 15 条 · 日数余量](条文补录001.lean#L2357) · [第 16 条 · 清单义务适用](条文补录2001.lean#L139) · [第 17 条 · 义务](行为规范002.lean#L32) · [第 18 条 · 并列原则核对](条文补录1401.lean#L403) · [第 19 条 · 义务](行为规范002.lean#L36) · [第 20 条 · 分项禁止](条文补录301.lean#L594) · [第 21 条 · 工作日数余量](条文补录001.lean#L2371) · [第 22 条 · 分项义务](条文补录301.lean#L623) · [第 23 条 · 鼓励事项](条文补录1501.lean#L348) · [第 24 条 · 义务](行为规范002.lean#L40) · [第 25 条 · 分项义务](条文补录301.lean#L644) · [第 26 条 · 任一情形](条文补录001.lean#L2384) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 30 条 · 义务](行为规范002.lean#L44) · [31](南昌市电梯安全管理条例.lean#L16) · [第 32 条 · 日数余量](条文补录001.lean#L2401) · [第 33 条 · 分项义务](条文补录301.lean#L667) · [第 34 条 · 并列两项任务](条文补录1101.lean#L533) · [35](南昌市电梯安全管理条例.lean#L43) · [第 36 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 37 条 · 立即办理](条文补录1201.lean#L494) · [第 38 条 · 义务](行为规范002.lean#L48) · [第 39 条 · 条件许可行为](条文补录901.lean#L233) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 41 条 · 罚款区间](条文补录001.lean#L2414) · [第 42 条 · 罚款区间](条文补录001.lean#L2427) · [第 43 条 · 罚款区间](条文补录001.lean#L2440) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 45 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 46 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 47 条 · 何时开始施行](条文补录001.lean#L2453) |
| [南昌市禁止燃放烟花爆竹规定](原文/南昌市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c) | 18 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [2](南昌市禁止燃放烟花爆竹规定.lean#L11) · [3](南昌市禁止燃放烟花爆竹规定.lean#L46) · [第 4 条 · 分句条件义务](条文补录601.lean#L820) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [6](南昌市禁止燃放烟花爆竹规定.lean#L80) · [7](南昌市禁止燃放烟花爆竹规定.lean#L109) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 10 条 · 义务](行为规范002.lean#L55) · [第 11 条 · 分句条件义务](条文补录601.lean#L846) · [第 12 条 · 罚款区间](条文补录001.lean#L2466) · [13](南昌市禁止燃放烟花爆竹规定.lean#L139) · [第 14 条 · 罚款区间](数值规则.lean#L521) · [第 15 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L317) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 18 条 · 何时开始施行](条文补录14401.lean#L87) |
| [南昌市见义勇为人员奖励和保护条例](原文/南昌市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14822.lean#L155) · [第 2 条 · 地域边界与适用事项比对](条文补录14859.lean#L41) · [第 3 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 6 条 · 适用语境与履行义务](条文补录14860.lean#L997) · [第 7 条 · 但书及除外情形与一般规则](条文补录23301.lean#L24) · [第 8 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L894) · [第 9 条 · 应为事项正反记录核对](条文补录14811.lean#L72) · [第 10 条 · 期限余量](数值规则.lean#L567) · [第 11 条 · 两处明示条件及对应事项核对](条文补录14812.lean#L102) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 13 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L915) · [14](南昌市见义勇为人员奖励和保护条例.lean#L11) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 16 条 · 条件与行为同案核对](条文补录14838.lean#L86) · [第 17 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L936) · [第 18 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [19](南昌市见义勇为人员奖励和保护条例.lean#L32) · [第 20 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L78) · [第 21 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 22 条 · 指定事项与负责主体](条文补录19601.lean#L7) · [第 23 条 · 前件合读与禁止行为](条文补录15301.lean#L1001) · [第 24 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L29) · [第 25 条 · 指定主体实际经办的核对](条文补录14837.lean#L469) · [第 26 条 · 两处明示条件及对应事项核对](条文补录14812.lean#L120) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 28 条 · 完整前件与应办分支](条文补录14813.lean#L351) · [第 29 条 · 限定方式与履行义务](条文补录14860.lean#L1014) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 31 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L335) · [第 32 条 · 责令事项及前提核对](条文补录14814.lean#L533) · [第 33 条 · 处分对象及认定核对](条文补录14814.lean#L551) · [第 34 条 · 参照依据与可比性记录](条文补录14832.lean#L154) · [第 35 条 · 完整前件与适用依据分支](条文补录14813.lean#L368) · [第 36 条 · 何时开始施行](条文补录14202.lean#L649) |
| [南昌市青山湖保护条例](原文/南昌市青山湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [2](南昌市青山湖保护条例.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14860.lean#L1048) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 5 条 · 义务](行为规范002.lean#L159) · [第 6 条 · 义务](行为规范002.lean#L163) · [第 7 条 · 限定方式与履行义务](条文补录14860.lean#L1065) · [第 8 条 · 普遍禁止](条文补录701.lean#L261) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 10 条 · 机构身份与应办事项记录](条文补录14840.lean#L442) · [第 11 条 · 适用语境与履行义务](条文补录14860.lean#L1082) · [第 12 条 · 适用语境与禁止行为](条文补录14860.lean#L1099) · [第 13 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L978) · [第 14 条 · 机构身份与应办事项记录](条文补录14840.lean#L460) · [第 15 条 · 转引依据与办理记录](条文补录14832.lean#L186) · [第 16 条 · 限定方式与履行义务](条文补录14860.lean#L1116) · [第 17 条 · 指定主体实际经办的核对](条文补录14837.lean#L486) · [第 18 条 · 正向行为及其限定核对](条文补录14851.lean#L92) · [第 19 条 · 责令事项及前提核对](条文补录14814.lean#L587) · [第 20 条 · 罚款区间](数值规则.lean#L594) · [第 21 条 · 赔偿和致损归属核对](条文补录14814.lean#L605) · [第 22 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L353) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L371) · [第 24 条 · 处分对象及认定核对](条文补录14814.lean#L623) · [第 25 条 · 指定主体实际经办的核对](条文补录14837.lean#L503) · [第 26 条 · 本法规术语与完整定义的双向比对](条文补录14831.lean#L156) · [第 27 条 · 何时开始施行](条文补录14202.lean#L677) |
| [南昌经济技术开发区条例](原文/南昌经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14822.lean#L173) · [2](南昌经济技术开发区条例.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14860.lean#L1133) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 5 条 · 适用语境与履行义务](条文补录14860.lean#L1150) · [第 6 条 · 适用语境与行使权利](条文补录14860.lean#L1167) · [第 7 条 · 列举首项与共同条件之按项核对明列职责](条文补录18701.lean#L999) · [第 8 条 · 机构身份与应办事项记录](条文补录14840.lean#L478) · [第 9 条 · 并列工作原则逐项记录](条文补录14848.lean#L46) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L117) · [第 11 条 · 义务](行为规范001.lean#L275) · [第 12 条 · 主语或事项与履行记录](条文补录14821.lean#L300) · [第 13 条 · 工作措施与目标分列核对](条文补录14845.lean#L88) · [第 14 条 · 工作措施与目标分列核对](条文补录14845.lean#L107) · [第 15 条 · 禁止行为与对象同案核对](条文补录14851.lean#L108) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 17 条 · 义务](行为规范001.lean#L279) · [第 18 条 · 义务](行为规范001.lean#L283) · [第 19 条 · 适用语境与履行义务](条文补录14860.lean#L1184) · [第 20 条 · 主语或事项与履行记录](条文补录14821.lean#L318) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 22 条 · 适用语境与履行义务](条文补录14860.lean#L1201) · [第 23 条 · 完整前件与行权分支](条文补录14813.lean#L385) · [第 24 条 · 义务](行为规范001.lean#L287) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 26 条 · 指定主体实际经办的核对](条文补录14837.lean#L520) · [第 27 条 · 何时开始施行](条文补录14202.lean#L694) |
| [南昌高新技术产业开发区条例](原文/南昌高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14822.lean#L191) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14831.lean#L174) · [第 3 条 · 直接适用与事项核对](条文补录14807.lean#L25) · [4](南昌高新技术产业开发区条例.lean#L11) · [第 5 条 · 机构身份与可选事项记录](条文补录14840.lean#L496) · [第 6 条 · 工作措施与目标分列核对](条文补录14845.lean#L126) · [第 7 条 · 适用语境与禁止行为](条文补录14860.lean#L1218) · [第 8 条 · 义务](行为规范001.lean#L294) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 10 条 · 义务](行为规范001.lean#L298) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L1091) · [第 12 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1020) · [第 13 条 · 直接禁止行为](条文补录14858.lean#L65) · [第 14 条 · 适用语境与选择办理](条文补录14860.lean#L1235) · [第 15 条 · 指定事件之后的办理记录](条文补录14824.lean#L250) · [第 16 条 · 完整前件与可选分支](条文补录14813.lean#L402) · [第 17 条 · 按明文援引核对办理](条文补录14855.lean#L12) · [第 18 条 · 可选行为记录](条文补录14841.lean#L145) · [第 19 条 · 工作措施与目标分列核对](条文补录14845.lean#L145) · [第 20 条 · 可选行为逐份记录核对](条文补录9101.lean#L138) · [第 21 条 · 工作措施与目标分列核对](条文补录14845.lean#L164) · [第 22 条 · 适用语境与履行义务](条文补录14860.lean#L1252) · [第 23 条 · 适用语境与履行义务](条文补录14860.lean#L1269) · [第 24 条 · 同句分段核对可选行为与可选行为](条文补录14843.lean#L282) · [第 25 条 · 转引依据与办理记录](条文补录14832.lean#L202) · [第 26 条 · 完整前件与可选分支](条文补录14813.lean#L419) · [第 27 条 · 适用语境与选择办理](条文补录14860.lean#L1286) · [第 28 条 · 转引依据与办理记录](条文补录14832.lean#L218) · [第 29 条 · 基金或专项资金的设立记录](条文补录14816.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L302) · [第 31 条 · 工作措施与目标分列核对](条文补录14845.lean#L183) · [第 32 条 · 工作措施与目标分列核对](条文补录14845.lean#L202) · [第 33 条 · 许可条件与方式](条文补录2101.lean#L168) · [第 34 条 · 工作措施与目标分列核对](条文补录14845.lean#L221) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 36 条 · 直接禁止行为](条文补录14858.lean#L78) · [第 37 条 · 前件合读与禁止行为](条文补录15301.lean#L1127) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [第 39 条 · 同一义务下的连续要求记录](条文补录14803.lean#L62) · [第 40 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 41 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 42 条 · 义务](行为规范001.lean#L306) · [第 43 条 · 适用语境与履行义务](条文补录14860.lean#L1303) · [第 44 条 · 适用语境与选择办理](条文补录14860.lean#L1320) · [第 45 条 · 义务](行为规范001.lean#L310) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 47 条 · 义务](行为规范001.lean#L314) · [第 48 条 · 限定方式与履行义务](条文补录14860.lean#L1337) · [第 49 条 · 明列经办方与办理记录](条文补录14801.lean#L237) · [第 50 条 · 适用语境与履行义务](条文补录14860.lean#L1354) · [第 51 条 · 规划方案核对](条文补录1401.lean#L455) · [第 52 条 · 适用语境与履行义务](条文补录14860.lean#L1371) · [第 53 条 · 处理依据转引核对](条文补录14814.lean#L641) · [第 54 条 · 依法办理主体核对](条文补录14825.lean#L12) · [第 55 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L96) · [第 56 条 · 指定主体实际经办的核对](条文补录14837.lean#L537) · [第 57 条 · 何时开始施行](条文补录14202.lean#L708) |
| [南昌市人民代表大会常务委员会规范性文件备案审查规定](原文/南昌市人民代表大会常务委员会规范性文件备案审查规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14831.lean#L12) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 5 条 · 日数余量](条文补录001.lean#L100) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L348) · [第 8 条 · 工作日数余量](条文补录001.lean#L115) · [第 9 条 · 工作日数余量](条文补录001.lean#L130) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 11 条 · 列举情形之一](条文补录301.lean#L14) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 13 条 · 日数余量](条文补录001.lean#L148) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 15 条 · 任一情形](条文补录001.lean#L162) · [第 16 条 · 工作日数余量](条文补录001.lean#L180) · [第 17 条 · 义务](行为规范001.lean#L352) · [第 18 条 · 义务](行为规范001.lean#L356) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L360) · [第 21 条 · 义务](行为规范001.lean#L364) · [第 22 条 · 何时开始施行](条文补录001.lean#L193) |
| [南昌市低碳发展促进条例](原文/南昌市低碳发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L378) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L382) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L386) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 13 条 · 义务](行为规范001.lean#L390) · [第 14 条 · 义务](行为规范001.lean#L394) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 16 条 · 义务](行为规范001.lean#L398) · [第 17 条 · 并列义务](条文补录401.lean#L54) · [第 18 条 · 鼓励事项](条文补录1501.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L402) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 21 条 · 结合情形核对](条文补录2701.lean#L12) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 23 条 · 鼓励事项](条文补录1501.lean#L26) · [第 24 条 · 义务](行为规范001.lean#L406) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 26 条 · 义务](行为规范001.lean#L410) · [第 27 条 · 义务](行为规范001.lean#L414) · [第 28 条 · 比例下限](条文补录101.lean#L84) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 30 条 · 鼓励事项](条文补录1501.lean#L40) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 34 条 · 义务](行为规范001.lean#L418) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 36 条 · 义务](行为规范001.lean#L422) · [第 37 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 40 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 41 条 · 层级履行核对](条文补录4701.lean#L58) · [第 42 条 · 层级履行核对](条文补录4701.lean#L73) · [第 43 条 · 层级履行核对](条文补录4701.lean#L88) · [第 44 条 · 主体许可行为](条文补录901.lean#L90) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 46 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 47 条 · 鼓励事项](条文补录1501.lean#L54) · [第 48 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 49 条 · 义务](行为规范001.lean#L426) · [第 50 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 53 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 54 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 55 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 57 条 · 罚款区间](条文补录001.lean#L221) · [第 58 条 · 罚款区间](数值规则.lean#L51) · [第 59 条 · 罚款区间](条文补录001.lean#L234) · [第 60 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 61 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 62 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 63 条 · 何时开始施行](条文补录14202.lean#L90) |
| [南昌市住房公积金管理条例](原文/南昌市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 公示公开要求](条文补录2401.lean#L24) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L433) · [第 8 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 10 条 · 日数余量](条文补录001.lean#L247) · [第 11 条 · 日数余量](条文补录001.lean#L262) · [第 12 条 · 并列公开核对](条文补录2301.lean#L54) · [第 13 条 · 期限余量](数值规则.lean#L64) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 15 条 · 日数余量](条文补录001.lean#L276) · [第 16 条 · 日数余量](条文补录001.lean#L291) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 18 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 19 条 · 登记备案要求](条文补录2401.lean#L37) · [第 20 条 · 逐年办理](条文补录1201.lean#L39) · [第 21 条 · 任一情形](条文补录001.lean#L305) · [第 22 条 · 列举情形之一](条文补录301.lean#L68) · [第 23 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 24 条 · 日数余量](条文补录001.lean#L321) · [第 25 条 · 条件许可行为](条文补录901.lean#L103) · [第 26 条 · 全部条件](条文补录001.lean#L336) · [第 27 条 · 全部条件](条文补录001.lean#L355) · [第 28 条 · 工作日数余量](条文补录001.lean#L371) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 32 条 · 义务](行为规范001.lean#L437) · [第 33 条 · 义务](行为规范001.lean#L441) · [第 34 条 · 阶段义务](条文补录501.lean#L41) · [第 35 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 36 条 · 可选行为记录](条文补录9901.lean#L50) · [第 37 条 · 条件许可行为](条文补录901.lean#L116) · [第 38 条 · 日数余量](条文补录001.lean#L386) · [第 39 条 · 特定人义务与承担记录](条文补录21401.lean#L9) · [第 40 条 · 日数余量](条文补录001.lean#L401) · [第 41 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 42 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 45 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 46 条 · 何时开始施行](条文补录14202.lean#L104) |
| [南昌市国民经济和社会发展计划审查监督条例](原文/南昌市国民经济和社会发展计划审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 6 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 7 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L110) · [第 9 条 · 听取职责核对](条文补录2801.lean#L78) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L114) · [第 12 条 · 层级履行核对](条文补录4701.lean#L118) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 14 条 · 义务](行为规范001.lean#L118) · [第 15 条 · 义务](行为规范001.lean#L122) · [第 16 条 · 组织实施主体](条文补录2201.lean#L116) · [第 17 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 18 条 · 报告报送要求](条文补录2401.lean#L50) · [第 19 条 · 阶段义务](条文补录501.lean#L93) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 21 条 · 义务](行为规范001.lean#L126) · [第 22 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 23 条 · 何时开始施行](条文补录14202.lean#L160) |
| [南昌市城乡规划管理规定](原文/南昌市城乡规划管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 规定要求核对](条文补录1401.lean#L91) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 各级职责](条文补录701.lean#L66) · [第 5 条 · 分句条件义务](条文补录601.lean#L144) · [第 6 条 · 义务](行为规范001.lean#L536) · [第 7 条 · 义务](行为规范001.lean#L540) · [第 8 条 · 规划方案核对](条文补录1401.lean#L117) · [第 9 条 · 条件义务](条文补录401.lean#L132) · [第 10 条 · 符合要求核对](条文补录3801.lean#L40) · [第 11 条 · 工作日数余量](条文补录001.lean#L684) · [第 12 条 · 工作日数余量](条文补录001.lean#L698) · [第 13 条 · 分句条件义务](条文补录601.lean#L157) · [第 14 条 · 期限余量](数值规则.lean#L144) · [第 15 条 · 条件禁止](条文补录401.lean#L145) · [第 16 条 · 数量下限](条文补录101.lean#L154) · [第 17 条 · 公告发布主体](条文补录2201.lean#L129) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [第 19 条 · 日数余量](条文补录001.lean#L712) · [第 20 条 · 工作日数余量](条文补录001.lean#L726) · [第 21 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 23 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 25 条 · 前件和对应事项之事前办理](条文补录19501.lean#L62) · [第 26 条 · 数量上限](条文补录101.lean#L172) · [第 27 条 · 条件义务](条文补录401.lean#L158) · [第 28 条 · 分句条件义务](条文补录601.lean#L183) · [第 29 条 · 工作日数余量](条文补录001.lean#L744) · [第 30 条 · 工作日数余量](条文补录001.lean#L758) · [第 31 条 · 加强工作](条文补录1701.lean#L64) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 33 条 · 义务与禁止](条文补录601.lean#L196) · [第 34 条 · 阶段义务](条文补录501.lean#L106) · [第 35 条 · 条件义务](条文补录401.lean#L171) · [第 36 条 · 分句条件义务](条文补录601.lean#L209) · [第 37 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 39 条 · 责令事项核对](条文补录2601.lean#L54) · [第 40 条 · 责令事项核对](条文补录2601.lean#L68) · [第 41 条 · 数量下限](条文补录101.lean#L185) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 43 条 · 罚款区间](条文补录001.lean#L782) · [第 44 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 45 条 · 组织实施主体](条文补录2201.lean#L142) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 47 条 · 何时开始施行](条文补录14202.lean#L174) |
| [南昌市城市中小学校用地保护规定](原文/南昌市城市中小学校用地保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 5 条 · 义务](行为规范001.lean#L547) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 8 条 · 禁止](行为规范001.lean#L551) · [第 9 条 · 普遍禁止](条文补录701.lean#L79) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 13 条 · 任一情形](条文补录001.lean#L795) · [第 14 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 15 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 17 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 18 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 20 条 · 可选参照与事项核对](条文补录8501.lean#L95) · [第 21 条 · 何时开始施行](条文补录14202.lean#L188) |
| [南昌市城市供水和节约用水管理条例](原文/南昌市城市供水和节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 职责分工事项](条文补录801.lean#L131) · [第 4 条 · 并列原则核对](条文补录1401.lean#L130) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 开展活动](条文补录1701.lean#L77) · [第 7 条 · 并列义务](条文补录401.lean#L184) · [第 8 条 · 义务](行为规范001.lean#L558) · [第 9 条 · 阶段义务](条文补录501.lean#L119) · [第 10 条 · 规定要求核对](条文补录1401.lean#L143) · [第 11 条 · 义务](行为规范001.lean#L562) · [第 12 条 · 条件禁止](条文补录401.lean#L197) · [第 13 条 · 分句条件禁止](条文补录601.lean#L235) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 15 条 · 办理管理主体](条文补录2201.lean#L155) · [第 16 条 · 分句条件义务](条文补录601.lean#L248) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 20 条 · 禁止](行为规范001.lean#L566) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 22 条 · 义务](行为规范001.lean#L570) · [第 23 条 · 义务](行为规范001.lean#L574) · [第 24 条 · 条件义务](条文补录401.lean#L210) · [第 25 条 · 义务](行为规范001.lean#L578) · [第 26 条 · 义务](行为规范001.lean#L582) · [第 27 条 · 组织实施主体](条文补录2201.lean#L168) · [第 28 条 · 期限余量](数值规则.lean#L158) · [第 29 条 · 加强工作](条文补录1701.lean#L90) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 31 条 · 日数余量](条文补录001.lean#L811) · [第 32 条 · 禁止行为](条文补录001.lean#L825) · [第 33 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 35 条 · 并列行为核对](条文补录2301.lean#L96) · [第 36 条 · 义务](行为规范001.lean#L586) · [第 37 条 · 义务](行为规范001.lean#L590) · [第 38 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 39 条 · 义务](行为规范001.lean#L594) · [第 40 条 · 条件义务](条文补录401.lean#L223) · [第 41 条 · 条件义务](条文补录401.lean#L236) · [第 42 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 43 条 · 工作日数余量](条文补录001.lean#L843) · [第 44 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 45 条 · 条件义务](条文补录401.lean#L249) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 47 条 · 并列两项任务](条文补录1101.lean#L104) · [第 48 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 49 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 51 条 · 罚款区间](条文补录001.lean#L861) · [第 52 条 · 罚款区间](条文补录001.lean#L874) · [第 53 条 · 罚款区间](条文补录001.lean#L890) · [第 54 条 · 任一情形](条文补录001.lean#L909) · [第 55 条 · 罚款区间](条文补录001.lean#L930) · [第 56 条 · 罚款区间](条文补录001.lean#L943) · [第 57 条 · 适用语境与选择办理](条文补录14601.lean#L11) · [第 58 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 59 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 60 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 61 条 · 何时开始施行](条文补录14202.lean#L205) |
| [南昌市城市公共汽车电车客运管理条例](原文/南昌市城市公共汽车电车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14822.lean#L29) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14831.lean#L66) · [第 3 条 · 适用语境与履行义务](条文补录14860.lean#L453) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 5 条 · 适用语境与履行义务](条文补录14860.lean#L470) · [第 6 条 · 义务](行为规范001.lean#L601) · [第 7 条 · 义务](行为规范001.lean#L605) · [第 8 条 · 同句分段核对义务与禁止](条文补录14843.lean#L66) · [第 9 条 · 阶段义务](条文补录501.lean#L132) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 11 条 · 主语或事项与履行记录](条文补录14821.lean#L120) · [第 12 条 · 主语或事项与履行记录](条文补录14821.lean#L138) · [第 13 条 · 义务](行为规范001.lean#L609) · [第 14 条 · 指定主体实际经办的核对](条文补录14837.lean#L282) · [第 15 条 · 机构身份与可选事项记录](条文补录14840.lean#L136) · [第 16 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L159) · [第 17 条 · 明列经办方与办理记录](条文补录14801.lean#L192) · [第 18 条 · 完整前件与禁止分支](条文补录14813.lean#L113) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 20 条 · 完整前件与应办分支](条文补录14813.lean#L130) · [第 21 条 · 完整前件与应办分支](条文补录14813.lean#L147) · [第 22 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L180) · [第 23 条 · 正向行为及其限定核对](条文补录14851.lean#L28) · [第 24 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L201) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 26 条 · 适用语境与履行义务](条文补录14860.lean#L487) · [第 27 条 · 适用语境与禁止行为](条文补录14860.lean#L504) · [第 28 条 · 适用语境与履行义务](条文补录14860.lean#L521) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 30 条 · 整句前提与禁止行为](条文补录27101.lean#L11) · [第 31 条 · 单位及个人监督权核对](条文补录14857.lean#L11) · [第 32 条 · 正向行为及其限定核对](条文补录14851.lean#L44) · [第 33 条 · 义务](行为规范001.lean#L613) · [第 34 条 · 禁止](行为规范001.lean#L617) · [第 35 条 · 并列主体义务核对](条文补录14850.lean#L11) · [第 36 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L222) · [第 37 条 · 罚款区间](数值规则.lean#L174) · [第 38 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L243) · [第 39 条 · 罚款区间](条文补录001.lean#L959) · [第 40 条 · 罚款区间](条文补录001.lean#L975) · [第 41 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L264) · [第 42 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 43 条 · 处罚条件及认定核对](条文补录14814.lean#L83) · [第 44 条 · 处分对象及认定核对](条文补录14814.lean#L101) · [第 45 条 · 指定主体实际经办的核对](条文补录14837.lean#L299) · [第 46 条 · 何时开始施行](条文补录14401.lean#L31) |
| [南昌市城市出租汽车管理条例](原文/南昌市城市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14822.lean#L47) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14831.lean#L84) · [第 3 条 · 直接适用与事项核对](条文补录14807.lean#L11) · [第 4 条 · 分工和事项分别核对](条文补录14819.lean#L10) · [第 5 条 · 会同办理](条文补录1201.lean#L130) · [第 6 条 · 并列措施记录核对](条文补录14848.lean#L12) · [第 7 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L285) · [第 8 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L306) · [第 9 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 10 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L327) · [第 11 条 · 同句分段核对义务与义务](条文补录14843.lean#L84) · [第 12 条 · 须事先取得批准](条文补录1301.lean#L273) · [第 13 条 · 指定主体实际经办的核对](条文补录14837.lean#L316) · [第 14 条 · 完整前件与应办分支](条文补录14813.lean#L164) · [第 15 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L348) · [第 16 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L369) · [第 17 条 · 适用语境与履行义务](条文补录14860.lean#L538) · [第 18 条 · 适用语境与履行义务](条文补录14860.lean#L555) · [第 19 条 · 义务中的两项关联记录](条文补录14828.lean#L29) · [第 20 条 · 明确要求的前件与履行记录](条文补录17201.lean#L30) · [第 21 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L390) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 23 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L48) · [第 24 条 · 可选行为记录](条文补录14841.lean#L88) · [第 25 条 · 同句分段核对义务与义务](条文补录14843.lean#L102) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 27 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L411) · [第 28 条 · 主语或事项与履行记录](条文补录14821.lean#L156) · [第 29 条 · 适用语境与禁止行为](条文补录14860.lean#L572) · [第 30 条 · 义务](行为规范001.lean#L133) · [第 31 条 · 机构身份与应办事项记录](条文补录14840.lean#L154) · [第 32 条 · 在字限定与同案行为核对](条文补录14810.lean#L26) · [第 33 条 · 完整前件与可选分支](条文补录14813.lean#L181) · [第 34 条 · 可选行为记录](条文补录14841.lean#L107) · [第 35 条 · 条件与规范方向核对](条文补录14823.lean#L41) · [第 36 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L432) · [第 37 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L453) · [第 38 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L474) · [第 39 条 · 单独分句中的选择办理](条文补录16401.lean#L47) · [第 40 条 · 条件义务](条文补录401.lean#L262) · [第 41 条 · 责令事项及前提核对](条文补录14814.lean#L119) · [第 42 条 · 单独分句中的选择办理](条文补录16401.lean#L65) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 44 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 45 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 46 条 · 处分对象及认定核对](条文补录14814.lean#L137) · [第 47 条 · 何时开始施行](条文补录18101.lean#L14) |
| [南昌市城市市容和环境卫生管理条例](原文/南昌市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 5 条 · 义务](行为规范001.lean#L659) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L663) · [第 8 条 · 义务与禁止](条文补录601.lean#L300) · [第 9 条 · 标准规范核对](条文补录1401.lean#L182) · [第 10 条 · 条件义务](条文补录401.lean#L379) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 12 条 · 禁止](行为规范001.lean#L667) · [第 13 条 · 禁止](行为规范001.lean#L671) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 16 条 · 分句条件义务](条文补录601.lean#L313) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 18 条 · 依规办理核对](条文补录3801.lean#L82) · [第 19 条 · 指定事件之后的办理记录](条文补录14824.lean#L218) · [第 20 条 · 期限余量](数值规则.lean#L187) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 23 条 · 组织实施主体](条文补录2201.lean#L181) · [第 24 条 · 禁止行为与对象同案核对](条文补录7601.lean#L204) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 26 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 27 条 · 分项禁止](条文补录301.lean#L147) · [第 28 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 29 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 30 条 · 标准规范核对](条文补录1401.lean#L195) · [第 31 条 · 参加职责核对](条文补录2801.lean#L117) · [第 32 条 · 义务](行为规范001.lean#L675) · [第 33 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 35 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 36 条 · 日数余量](条文补录001.lean#L1005) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 38 条 · 罚款区间](条文补录001.lean#L1018) · [第 39 条 · 任一情形](条文补录001.lean#L1031) · [第 40 条 · 任一情形](条文补录001.lean#L1048) · [第 41 条 · 任一情形](条文补录001.lean#L1064) · [第 42 条 · 罚款区间](条文补录001.lean#L1084) · [第 43 条 · 倍数罚款](条文补录101.lean#L197) · [第 44 条 · 罚款区间](条文补录001.lean#L1098) · [第 45 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 46 条 · 处罚条件及认定核对](条文补录14814.lean#L155) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 48 条 · 追责前提及认定核对](条文补录13701.lean#L101) · [第 49 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 50 条 · 何时开始施行](条文补录14202.lean#L219) |
| [南昌市城市建筑垃圾管理条例](原文/南昌市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14831.lean#L102) · [第 4 条 · 义务](行为规范001.lean#L682) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 12 条 · 鼓励事项](条文补录1501.lean#L138) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 14 条 · 期限余量](数值规则.lean#L200) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 16 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 17 条 · 明示并列义务同案核对](条文补录14829.lean#L11) · [第 18 条 · 分项义务](条文补录301.lean#L169) · [第 19 条 · 义务](行为规范001.lean#L686) · [第 20 条 · 立即办理](条文补录1201.lean#L156) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 22 条 · 义务](行为规范001.lean#L690) · [第 23 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 24 条 · 按项核对明列禁止](条文补录9301.lean#L97) · [第 25 条 · 分项义务](条文补录301.lean#L189) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L338) · [第 27 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 29 条 · 组织活动](条文补录1701.lean#L116) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 31 条 · 义务](行为规范001.lean#L694) · [第 32 条 · 义务](行为规范001.lean#L698) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 34 条 · 罚款区间](条文补录001.lean#L1111) · [第 35 条 · 罚款区间](条文补录001.lean#L1124) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 37 条 · 任一情形](条文补录001.lean#L1137) · [第 38 条 · 罚款区间](条文补录001.lean#L1154) · [第 39 条 · 罚款区间](条文补录001.lean#L1167) · [第 40 条 · 责令事项核对](条文补录2601.lean#L96) · [第 41 条 · 罚款区间](条文补录001.lean#L1180) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 43 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 45 条 · 何时开始施行](条文补录14202.lean#L233) |
| [南昌市城市房屋租赁管理条例](原文/南昌市城市房屋租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 并列原则核对](条文补录1401.lean#L208) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 任一情形](条文补录001.lean#L1193) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 8 条 · 日数余量](条文补录001.lean#L1210) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 10 条 · 期限余量](数值规则.lean#L215) · [第 11 条 · 日数余量](条文补录001.lean#L1229) · [第 12 条 · 罚款区间](条文补录001.lean#L1242) · [第 13 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 15 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [第 16 条 · 何时开始施行](条文补录14202.lean#L247) |
| [南昌市城市水土保持条例](原文/南昌市城市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14822.lean#L65) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14831.lean#L120) · [第 3 条 · 地域边界与适用事项比对](条文补录14859.lean#L11) · [第 4 条 · 同一义务下的连续要求记录](条文补录14803.lean#L28) · [第 5 条 · 机构身份与应办事项记录](条文补录14840.lean#L172) · [第 6 条 · 分工和明示地域核对](条文补录14819.lean#L25) · [第 7 条 · 备案报送与收件事实](条文补录14856.lean#L64) · [第 8 条 · 机构身份与应办事项记录](条文补录14840.lean#L190) · [第 9 条 · 机构身份与应办事项记录](条文补录14840.lean#L208) · [第 10 条 · 并列两项任务](条文补录1101.lean#L130) · [第 11 条 · 适用语境与履行义务](条文补录14860.lean#L589) · [第 12 条 · 转引依据与办理记录](条文补录14832.lean#L26) · [第 13 条 · 列举首项与共同条件之按项核对办理规定](条文补录18701.lean#L495) · [第 14 条 · 期限余量](数值规则.lean#L228) · [第 15 条 · 适用语境与履行义务](条文补录14860.lean#L606) · [第 16 条 · 适用语境与履行义务](条文补录14860.lean#L623) · [第 17 条 · 适用语境与履行义务](条文补录14860.lean#L640) · [第 18 条 · 机构身份与应办事项记录](条文补录14840.lean#L226) · [第 19 条 · 机构身份与应办事项记录](条文补录14840.lean#L244) · [第 20 条 · 两处明示条件及对应事项核对](条文补录15001.lean#L12) · [第 21 条 · 义务和义务分句分别核对](条文补录14861.lean#L60) · [第 22 条 · 义务](行为规范001.lean#L705) · [第 23 条 · 制度运行与推行核对](条文补录14833.lean#L11) · [第 24 条 · 事项发生阶段核对](条文补录14823.lean#L56) · [第 25 条 · 义务](行为规范001.lean#L709) · [第 26 条 · 责令事项及前提核对](条文补录14814.lean#L173) · [第 27 条 · 明示承办与办理环节](条文补录14808.lean#L10) · [第 28 条 · 完整前件与指定办理分支](条文补录14813.lean#L198) · [第 29 条 · 后续条件和初始情形分开核对](条文补录14812.lean#L30) · [第 30 条 · 处分对象及认定核对](条文补录14814.lean#L191) · [第 31 条 · 处分对象及认定核对](条文补录14814.lean#L209) · [第 32 条 · 何时开始施行](条文补录14202.lean#L264) |
| [南昌市城市管理条例](原文/南昌市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 7 条 · 主体许可行为](条文补录901.lean#L142) · [第 8 条 · 职责分工事项](条文补录801.lean#L191) · [第 9 条 · 清单义务适用](条文补录2001.lean#L55) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 义务](行为规范001.lean#L716) · [第 12 条 · 层级履行核对](条文补录4701.lean#L133) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 16 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 17 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 18 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 19 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [第 20 条 · 规定要求核对](条文补录1401.lean#L221) · [第 21 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 22 条 · 义务](行为规范001.lean#L720) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 24 条 · 分句条件义务](条文补录601.lean#L339) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 26 条 · 标准规范核对](条文补录1401.lean#L234) · [第 27 条 · 义务与禁止](条文补录601.lean#L352) · [第 28 条 · 义务](行为规范001.lean#L724) · [第 29 条 · 分句条件义务](条文补录601.lean#L365) · [第 30 条 · 分句条件禁止](条文补录601.lean#L378) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 33 条 · 擅自行为限制](条文补录1301.lean#L377) · [第 34 条 · 适用语境与禁止行为](条文补录14860.lean#L657) · [第 35 条 · 制定编制主体](条文补录2201.lean#L194) · [第 36 条 · 加强工作](条文补录1701.lean#L142) · [第 37 条 · 义务](行为规范001.lean#L728) · [第 38 条 · 并列两项任务](条文补录1101.lean#L143) · [第 39 条 · 当时履责分支核对](条文补录3701.lean#L110) · [第 40 条 · 条件下的义务与禁止](条文补录601.lean#L391) · [第 41 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 44 条 · 并列五项任务](条文补录1101.lean#L156) · [第 45 条 · 层级履行核对](条文补录4701.lean#L148) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 48 条 · 组织职责核对](条文补录2801.lean#L130) · [第 49 条 · 及时办理](条文补录1201.lean#L169) · [第 50 条 · 义务](行为规范001.lean#L732) · [第 51 条 · 期限余量](数值规则.lean#L243) · [第 52 条 · 义务](行为规范001.lean#L736) · [第 53 条 · 义务](行为规范001.lean#L740) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 55 条 · 制定编制主体](条文补录2201.lean#L207) · [第 56 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 57 条 · 罚款区间](条文补录001.lean#L1255) · [第 58 条 · 罚款区间](条文补录001.lean#L1268) · [第 59 条 · 罚款区间](条文补录001.lean#L1281) · [第 60 条 · 罚款区间](条文补录001.lean#L1294) · [第 61 条 · 罚款区间](条文补录001.lean#L1307) · [第 62 条 · 任一情形](条文补录001.lean#L1320) · [第 63 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 64 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 65 条 · 任一情形](条文补录001.lean#L1335) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 67 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 68 条 · 参照执行与事项核对](条文补录8501.lean#L179) · [第 69 条 · 何时开始施行](条文补录14202.lean#L278) |
| [南昌市安全生产条例](原文/南昌市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f) | 45 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 4 条 · 行动合法性核对](条文补录14852.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L831) · [第 6 条 · 义务](行为规范001.lean#L835) · [第 7 条 · 指定主体实际经办的核对](条文补录14837.lean#L384) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 10 条 · 条件与行为同案核对](条文补录14838.lean#L41) · [第 11 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L516) · [第 12 条 · 适用语境与履行义务](条文补录14860.lean#L793) · [第 13 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L537) · [第 14 条 · 义务](行为规范001.lean#L839) · [第 15 条 · 转引依据与办理记录](条文补录14832.lean#L106) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 17 条 · 义务](行为规范001.lean#L843) · [第 18 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L558) · [第 19 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L79) · [第 20 条 · 两类标准或规定的适用分支](条文补录31301.lean#L9) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L101) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 25 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 27 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L579) · [第 28 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L83) · [第 29 条 · 正向行为及其限定核对](条文补录14851.lean#L60) · [第 30 条 · 指定主体实际经办的核对](条文补录14837.lean#L401) · [第 31 条 · 指定主体实际经办的核对](条文补录14837.lean#L418) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 33 条 · 义务](行为规范001.lean#L847) · [第 34 条 · 义务](行为规范001.lean#L851) · [第 35 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 36 条 · 并列分句核对义务与禁止](条文补录16501.lean#L30) · [第 37 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 38 条 · 罚款区间](数值规则.lean#L328) · [第 39 条 · 责令事项及前提核对](条文补录14814.lean#L299) · [第 40 条 · 责令事项及前提核对](条文补录13701.lean#L173) · [第 41 条 · 单独分句中的选择办理](条文补录16401.lean#L119) · [第 42 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L28) · [第 43 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L101) · [第 44 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 45 条 · 何时开始施行](条文补录14202.lean#L340) |
| [南昌市工会劳动法律监督条例](原文/南昌市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 3 条 · 地域和事项](条文补录301.lean#L285) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 7 条 · 义务](行为规范001.lean#L911) · [第 8 条 · 义务](行为规范001.lean#L915) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 10 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L165) · [第 11 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 12 条 · 可选行为记录](条文补录9901.lean#L69) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L173) · [第 17 条 · 数量上限](条文补录101.lean#L269) · [第 18 条 · 义务](行为规范001.lean#L919) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 20 条 · 期限余量](数值规则.lean#L381) · [第 21 条 · 条件许可行为](条文补录901.lean#L181) · [第 22 条 · 工作日数余量](条文补录001.lean#L1644) · [第 23 条 · 日数余量](条文补录001.lean#L1659) · [第 24 条 · 日数余量](条文补录001.lean#L1673) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 28 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L96) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 30 条 · 分句条件义务](条文补录601.lean#L521) · [第 31 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 32 条 · 制定编制主体](条文补录2201.lean#L246) · [第 33 条 · 何时开始施行](条文补录14202.lean#L399) |
| [南昌市建筑市场管理规定](原文/南昌市建筑市场管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L301) · [第 3 条 · 并列原则核对](条文补录1401.lean#L299) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 义务](行为规范001.lean#L926) · [第 6 条 · 并列义务](条文补录401.lean#L496) · [第 7 条 · 禁止行为](条文补录001.lean#L1687) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 11 条 · 禁止行为](条文补录001.lean#L1704) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 13 条 · 分句条件义务](条文补录601.lean#L547) · [第 14 条 · 分句条件义务](条文补录601.lean#L560) · [第 15 条 · 义务](行为规范001.lean#L930) · [第 16 条 · 义务](行为规范001.lean#L934) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 18 条 · 及时办理](条文补录1201.lean#L273) · [第 19 条 · 条件禁止](条文补录401.lean#L509) · [第 20 条 · 并列行为核对](条文补录2301.lean#L194) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 22 条 · 期限余量](数值规则.lean#L395) · [第 23 条 · 办理程度核对](条文补录2501.lean#L156) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 25 条 · 条件下的两项禁止](条文补录601.lean#L586) · [第 26 条 · 分句条件义务](条文补录601.lean#L599) · [第 27 条 · 并列行为核对](条文补录2301.lean#L208) · [第 28 条 · 义务](行为规范001.lean#L938) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 30 条 · 法律法规转致](条文补录1001.lean#L260) · [第 31 条 · 罚款区间](条文补录001.lean#L1723) · [第 32 条 · 罚款区间](条文补录001.lean#L1739) · [第 33 条 · 任一情形](条文补录001.lean#L1752) · [第 34 条 · 罚款区间](条文补录001.lean#L1767) · [第 35 条 · 罚款区间](条文补录001.lean#L1780) · [第 36 条 · 罚款区间](条文补录001.lean#L1793) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 38 条 · 罚款区间](条文补录001.lean#L1806) · [第 39 条 · 单独分句中的选择办理](条文补录16401.lean#L191) · [第 40 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 41 条 · 何时开始施行](条文补录14202.lean#L427) |
| [南昌市散装水泥应用管理条例](原文/南昌市散装水泥应用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 职责分工事项](条文补录801.lean#L341) · [第 4 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 5 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 7 条 · 条件义务](条文补录401.lean#L574) · [第 8 条 · 任一情形](条文补录001.lean#L1930) · [第 9 条 · 社会公开](条文补录1201.lean#L312) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 12 条 · 规定要求核对](条文补录1401.lean#L312) · [第 13 条 · 阶段禁止](条文补录501.lean#L210) · [第 14 条 · 清单义务适用](条文补录2001.lean#L111) · [第 15 条 · 义务](行为规范001.lean#L1007) · [第 16 条 · 义务](行为规范001.lean#L1011) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 18 条 · 阶段义务](条文补录501.lean#L223) · [第 19 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 20 条 · 适用语境与选择办理](条文补录13801.lean#L181) · [第 21 条 · 期限余量](数值规则.lean#L436) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L338) · [第 24 条 · 明示预算列入核对](条文补录12101.lean#L11) · [第 25 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 27 条 · 限期指令核对](条文补录2601.lean#L110) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 29 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 31 条 · 何时开始施行](条文补录14202.lean#L441) |
| [南昌市数字经济促进条例](原文/南昌市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 义务](行为规范001.lean#L1018) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 10 条 · 义务](行为规范001.lean#L1022) · [第 11 条 · 推动职责核对](条文补录2801.lean#L247) · [第 12 条 · 义务](行为规范001.lean#L1026) · [第 13 条 · 义务](行为规范001.lean#L1030) · [第 14 条 · 并列三项任务](条文补录1101.lean#L195) · [第 15 条 · 义务](行为规范001.lean#L1034) · [第 16 条 · 义务](行为规范001.lean#L1038) · [第 17 条 · 支持职责核对](条文补录2801.lean#L260) · [第 18 条 · 义务](行为规范001.lean#L1042) · [第 19 条 · 并列六项任务](条文补录1101.lean#L208) · [第 20 条 · 义务](行为规范001.lean#L1046) · [第 21 条 · 并列四项任务](条文补录1101.lean#L221) · [第 22 条 · 义务](行为规范001.lean#L1050) · [第 23 条 · 义务](行为规范001.lean#L1054) · [第 24 条 · 义务](行为规范001.lean#L1058) · [第 25 条 · 义务](行为规范001.lean#L1062) · [第 26 条 · 并列两项任务](条文补录1101.lean#L234) · [第 27 条 · 鼓励职责核对](条文补录2801.lean#L273) · [第 28 条 · 义务](行为规范001.lean#L1066) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 30 条 · 义务](行为规范001.lean#L1070) · [第 31 条 · 并列五项任务](条文补录1101.lean#L247) · [第 32 条 · 义务](行为规范001.lean#L1074) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 34 条 · 并列两项任务](条文补录1101.lean#L260) · [第 35 条 · 义务](行为规范001.lean#L1078) · [第 36 条 · 并列三项任务](条文补录1101.lean#L273) · [第 37 条 · 并列四项任务](条文补录1101.lean#L286) · [第 38 条 · 推动职责核对](条文补录2801.lean#L286) · [第 39 条 · 并列三项任务](条文补录1101.lean#L299) · [第 40 条 · 鼓励事项](条文补录1501.lean#L180) · [第 41 条 · 并列三项任务](条文补录1101.lean#L312) · [第 42 条 · 并列六项任务](条文补录1101.lean#L325) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 44 条 · 义务](行为规范001.lean#L1082) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 46 条 · 义务](行为规范001.lean#L1086) · [第 47 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 48 条 · 义务](行为规范001.lean#L1090) · [第 49 条 · 义务](行为规范001.lean#L1094) · [第 50 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 51 条 · 层级履行核对](条文补录4701.lean#L193) · [第 52 条 · 统筹职责核对](条文补录2801.lean#L299) · [第 53 条 · 层级履行核对](条文补录4701.lean#L208) · [第 54 条 · 并列五项任务](条文补录1101.lean#L338) · [第 55 条 · 并列两项任务](条文补录1101.lean#L351) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 58 条 · 并列三项任务](条文补录1101.lean#L364) · [第 59 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 60 条 · 加强工作](条文补录1701.lean#L194) · [第 61 条 · 支持事项](条文补录1501.lean#L194) · [第 62 条 · 并列五项任务](条文补录1101.lean#L377) · [第 63 条 · 并列三项任务](条文补录1101.lean#L390) · [第 64 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 65 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 66 条 · 层级履行核对](条文补录4701.lean#L223) · [第 67 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 69 条 · 何时开始施行](条文补录001.lean#L1949) |
| [南昌市机动车和非道路移动机械排放污染防治若干规定](原文/南昌市机动车和非道路移动机械排放污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 许可条件与方式](条文补录2101.lean#L103) · [第 4 条 · 职责分工事项](条文补录801.lean#L371) · [第 5 条 · 主体许可行为](条文补录901.lean#L207) · [第 6 条 · 义务](行为规范001.lean#L170) · [第 7 条 · 条件义务](条文补录401.lean#L613) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 10 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L216) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 12 条 · 义务](行为规范001.lean#L174) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 14 条 · 法律法规转致](条文补录1001.lean#L351) · [第 15 条 · 限期指令核对](条文补录2601.lean#L124) · [第 16 条 · 限期指令核对](条文补录2601.lean#L138) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 18 条 · 何时开始施行](条文补录14202.lean#L472) |
| [南昌市水资源条例](原文/南昌市水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L357) · [第 3 条 · 层级履行核对](条文补录4701.lean#L253) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 免费办理](条文补录1201.lean#L364) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 8 条 · 义务](行为规范001.lean#L1101) · [第 9 条 · 编制文件](条文补录1601.lean#L246) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 11 条 · 事前履责分支核对](条文补录3701.lean#L194) · [第 12 条 · 分句条件义务](条文补录601.lean#L677) · [第 13 条 · 义务](行为规范001.lean#L1105) · [第 14 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 15 条 · 义务](行为规范001.lean#L1109) · [第 16 条 · 义务](行为规范001.lean#L1113) · [第 17 条 · 层级履行核对](条文补录4701.lean#L268) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 19 条 · 义务](行为规范001.lean#L1117) · [第 20 条 · 并列五项任务](条文补录1101.lean#L403) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 22 条 · 加强工作](条文补录1701.lean#L207) · [第 23 条 · 加强工作](条文补录1701.lean#L220) · [第 24 条 · 义务](行为规范001.lean#L1121) · [第 25 条 · 义务](行为规范001.lean#L1125) · [第 26 条 · 并列义务](条文补录401.lean#L626) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 30 条 · 条件与行为同案核对](条文补录14838.lean#L71) · [第 31 条 · 并列三项任务](条文补录1101.lean#L416) · [第 32 条 · 加强工作](条文补录1701.lean#L233) · [第 33 条 · 并列四项任务](条文补录1101.lean#L429) · [第 34 条 · 并列两项任务](条文补录1101.lean#L442) · [第 35 条 · 义务](行为规范001.lean#L1129) · [第 36 条 · 义务](行为规范001.lean#L1133) · [第 37 条 · 义务](行为规范001.lean#L1137) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 39 条 · 法律法规转致](条文补录1001.lean#L377) · [第 40 条 · 罚款区间](条文补录001.lean#L1962) · [第 41 条 · 罚款区间](条文补录001.lean#L1977) · [第 42 条 · 罚款区间](数值规则.lean#L451) · [第 43 条 · 罚款区间](条文补录001.lean#L1990) · [第 44 条 · 罚款区间](条文补录001.lean#L2003) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 46 条 · 何时开始施行](条文补录14202.lean#L514) |
| [南昌市燃气管理条例](原文/南昌市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L426) · [第 3 条 · 并列三项任务](条文补录1101.lean#L455) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 5 条 · 并列原则核对](条文补录1401.lean#L364) · [第 6 条 · 加强工作](条文补录1701.lean#L246) · [第 7 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 8 条 · 阶段义务](条文补录501.lean#L249) · [第 9 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 11 条 · 期限余量](数值规则.lean#L490) · [第 12 条 · 义务](行为规范001.lean#L1174) · [第 13 条 · 日数余量](条文补录001.lean#L2156) · [第 14 条 · 条件禁止](条文补录401.lean#L652) · [第 15 条 · 数量上限](条文补录101.lean#L324) · [第 16 条 · 数量下限](条文补录101.lean#L337) · [第 17 条 · 分项义务](条文补录301.lean#L442) · [第 18 条 · 分项义务](条文补录301.lean#L461) · [第 19 条 · 分项义务](条文补录301.lean#L479) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L125) · [第 21 条 · 日数余量](条文补录001.lean#L2176) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 25 条 · 按时办理](条文补录1201.lean#L403) · [第 26 条 · 分项义务](条文补录301.lean#L498) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 29 条 · 办理管理主体](条文补录2201.lean#L272) · [第 30 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L84) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 32 条 · 周期办理](条文补录1201.lean#L416) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 34 条 · 义务](行为规范001.lean#L1178) · [第 35 条 · 义务](行为规范001.lean#L1182) · [第 36 条 · 数量下限](条文补录101.lean#L355) · [第 37 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L130) · [第 38 条 · 阶段义务](条文补录501.lean#L262) · [第 39 条 · 禁止行为](条文补录001.lean#L2189) · [第 40 条 · 会同办理](条文补录1201.lean#L429) · [第 41 条 · 鼓励事项](条文补录1501.lean#L278) · [第 42 条 · 条件下的义务与禁止](条文补录601.lean#L768) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 44 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 45 条 · 直接负责事项](条文补录801.lean#L401) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 47 条 · 逐项权限核对](条文补录4301.lean#L60) · [第 48 条 · 及时办理](条文补录1201.lean#L442) · [第 49 条 · 义务](行为规范001.lean#L1186) · [第 50 条 · 法律法规转致](条文补录1001.lean#L442) · [第 51 条 · 罚款区间](条文补录001.lean#L2207) · [第 52 条 · 罚款区间](条文补录001.lean#L2220) · [第 53 条 · 限期指令核对](条文补录2601.lean#L152) · [第 54 条 · 罚款区间](条文补录001.lean#L2233) · [第 55 条 · 罚款区间](条文补录001.lean#L2248) · [第 56 条 · 罚款区间](条文补录001.lean#L2261) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 59 条 · 文内指定范围与排除适用](条文补录21301.lean#L11) · [第 60 条 · 何时开始施行](条文补录14202.lean#L559) |
| [南昌市电动自行车管理条例](原文/南昌市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L534) · [第 3 条 · 并列原则核对](条文补录1401.lean#L377) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 并列两项任务](条文补录1101.lean#L520) · [第 7 条 · 义务](行为规范001.lean#L1193) · [第 8 条 · 社会公开](条文补录1201.lean#L468) · [第 9 条 · 社会公开](条文补录1201.lean#L481) · [第 10 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 11 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L46) · [第 12 条 · 鼓励事项](条文补录1501.lean#L306) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 14 条 · 期限余量](数值规则.lean#L504) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 16 条 · 并列义务](条文补录401.lean#L665) · [第 17 条 · 日数余量](条文补录001.lean#L2280) · [第 18 条 · 日数余量](条文补录001.lean#L2296) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 20 条 · 义务](行为规范001.lean#L1197) · [第 21 条 · 日数余量](条文补录001.lean#L2309) · [第 22 条 · 年满周岁](条文补录101.lean#L373) · [第 23 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L113) · [第 24 条 · 分项义务](条文补录301.lean#L551) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 26 条 · 禁止行为](条文补录001.lean#L2323) · [第 27 条 · 两项禁止](条文补录601.lean#L807) · [第 28 条 · 并列行为核对](条文补录2301.lean#L250) · [第 29 条 · 条件义务](条文补录401.lean#L678) · [第 30 条 · 阶段义务](条文补录501.lean#L275) · [第 31 条 · 分项禁止](条文补录301.lean#L574) · [第 32 条 · 标准规范核对](条文补录1401.lean#L390) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 34 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 35 条 · 限定方式与履行义务](条文补录13801.lean#L232) · [第 36 条 · 义务](行为规范001.lean#L1201) · [第 37 条 · 鼓励事项](条文补录1501.lean#L320) · [第 38 条 · 法律法规转致](条文补录1001.lean#L494) · [第 39 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 40 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L227) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L263) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L281) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L299) · [第 46 条 · 条件许可行为](条文补录901.lean#L220) · [第 47 条 · 阶段义务](条文补录501.lean#L288) · [第 48 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 49 条 · 何时开始施行](条文补录001.lean#L2344) |
| [南昌市科学技术投入条例](原文/南昌市科学技术投入条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 5 条 · 同句分段核对义务与义务](条文补录13001.lean#L84) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 7 条 · 加强工作](条文补录1701.lean#L285) · [第 8 条 · 直接负责事项](条文补录801.lean#L446) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L364) · [第 11 条 · 义务](行为规范001.lean#L249) · [第 12 条 · 比例下限](条文补录101.lean#L384) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 14 条 · 义务](行为规范001.lean#L253) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 16 条 · 许可条件与方式](条文补录2101.lean#L129) · [第 17 条 · 鼓励事项](条文补录1501.lean#L362) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 21 条 · 可选行为及其限定核对](条文补录7601.lean#L348) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 25 条 · 义务](行为规范001.lean#L257) · [第 26 条 · 报告报送要求](条文补录2401.lean#L63) · [第 27 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 28 条 · 周期办理](条文补录1201.lean#L520) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 30 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 31 条 · 处理依据转引核对](条文补录13701.lean#L227) · [第 32 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 34 条 · 追责前提及认定核对](条文补录13701.lean#L245) · [第 35 条 · 何时开始施行](条文补录14202.lean#L590) |
| [南昌市粉煤灰综合利用管理条例](原文/南昌市粉煤灰综合利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 7 条 · 义务](行为规范002.lean#L62) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 11 条 · 条件禁止](条文补录401.lean#L704) · [第 12 条 · 条件义务](条文补录401.lean#L717) · [第 13 条 · 可选行为记录](条文补录9901.lean#L88) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 16 条 · 并列分句核对义务与义务](条文补录16501.lean#L66) · [第 17 条 · 并列义务](条文补录401.lean#L730) · [第 18 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 19 条 · 义务](行为规范002.lean#L66) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 21 条 · 普遍禁止](条文补录701.lean#L235) · [第 22 条 · 按项核对可选方式](条文补录9301.lean#L182) · [第 23 条 · 指定经费与列支范围之明示预算列入核对](条文补录23401.lean#L11) · [第 24 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L87) · [第 25 条 · 罚款区间](数值规则.lean#L534) · [第 26 条 · 条件许可行为](条文补录901.lean#L246) · [第 27 条 · 追责前提及认定核对](条文补录13701.lean#L263) · [第 28 条 · 何时开始施行](条文补录14202.lean#L604) |
| [南昌市职业教育条例](原文/南昌市职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 5 条 · 并列三项任务](条文补录1101.lean#L546) · [第 6 条 · 直接负责事项](条文补录801.lean#L461) · [第 7 条 · 义务](行为规范002.lean#L73) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L102) · [第 9 条 · 鼓励事项](条文补录1501.lean#L376) · [第 10 条 · 分句条件禁止](条文补录601.lean#L859) · [第 11 条 · 条件义务](条文补录401.lean#L743) · [第 12 条 · 层级履行核对](条文补录4701.lean#L283) · [第 13 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L637) · [第 15 条 · 鼓励事项](条文补录1501.lean#L390) · [第 16 条 · 禁止行为](条文补录001.lean#L2479) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 19 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 20 条 · 许可条件与依据](条文补录2101.lean#L155) · [第 21 条 · 可选事项正反记录核对](条文补录9701.lean#L312) · [第 22 条 · 并列行为核对](条文补录2301.lean#L264) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 25 条 · 前件和对应事项之同时办理](条文补录19501.lean#L116) · [第 26 条 · 加强工作](条文补录1701.lean#L298) · [第 27 条 · 义务](行为规范002.lean#L77) · [第 28 条 · 义务](行为规范002.lean#L81) · [第 29 条 · 义务](行为规范002.lean#L85) · [第 30 条 · 义务](行为规范002.lean#L89) · [第 31 条 · 未满周岁](条文补录101.lean#L401) · [第 32 条 · 义务](行为规范002.lean#L93) · [第 33 条 · 普遍禁止](条文补录701.lean#L248) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 35 条 · 鼓励事项](条文补录1501.lean#L404) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 37 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 38 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 40 条 · 鼓励事项](条文补录1501.lean#L418) · [第 41 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 42 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 43 条 · 罚款区间](数值规则.lean#L554) · [第 44 条 · 责令事项核对](条文补录2601.lean#L166) · [第 45 条 · 罚款区间](条文补录001.lean#L2497) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 47 条 · 何时开始施行](条文补录14202.lean#L621) |
| [南昌市荣誉市民条例](原文/南昌市荣誉市民条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec) | 16 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 直接负责事项](条文补录801.lean#L476) · [第 3 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L873) · [第 4 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 5 条 · 阶段义务](条文补录501.lean#L301) · [第 6 条 · 数量下限](条文补录101.lean#L413) · [第 7 条 · 义务](行为规范001.lean#L264) · [第 8 条 · 分句条件义务](条文补录601.lean#L872) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 10 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 11 条 · 义务](行为规范001.lean#L268) · [第 12 条 · 列举情形之一](条文补录301.lean#L687) · [第 13 条 · 条件义务](条文补录401.lean#L756) · [第 14 条 · 组织实施主体](条文补录2201.lean#L285) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 16 条 · 何时开始施行](条文补录14202.lean#L635) |
| [南昌市轨道交通条例](原文/南昌市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L708) · [第 3 条 · 并列原则核对](条文补录1401.lean#L416) · [第 4 条 · 义务](行为规范002.lean#L100) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 7 条 · 鼓励事项](条文补录1501.lean#L432) · [第 8 条 · 并列两项任务](条文补录1101.lean#L559) · [第 9 条 · 义务](行为规范002.lean#L104) · [第 10 条 · 阶段义务](条文补录501.lean#L314) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 12 条 · 义务](行为规范002.lean#L108) · [第 13 条 · 义务](行为规范002.lean#L112) · [第 14 条 · 条件义务](条文补录401.lean#L769) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 17 条 · 规定要求核对](条文补录1401.lean#L429) · [第 18 条 · 并列义务](条文补录401.lean#L782) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 20 条 · 条件义务](条文补录401.lean#L795) · [第 21 条 · 条件义务](条文补录401.lean#L808) · [第 22 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L120) · [第 23 条 · 转引依据与办理记录](条文补录14832.lean#L170) · [第 24 条 · 义务](行为规范002.lean#L116) · [第 25 条 · 义务](行为规范002.lean#L120) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 27 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L957) · [第 28 条 · 义务](行为规范002.lean#L124) · [第 29 条 · 义务](行为规范002.lean#L128) · [第 30 条 · 义务](行为规范002.lean#L132) · [第 31 条 · 适用语境与履行义务](条文补录14860.lean#L1031) · [第 32 条 · 条件义务](条文补录401.lean#L821) · [第 33 条 · 分句条件义务](条文补录601.lean#L885) · [第 34 条 · 分项禁止](条文补录301.lean#L725) · [第 35 条 · 义务](行为规范002.lean#L136) · [第 36 条 · 并列行为核对](条文补录2301.lean#L278) · [第 37 条 · 期限余量](数值规则.lean#L580) · [第 38 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 39 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 40 条 · 义务](行为规范002.lean#L140) · [第 41 条 · 前一环节结束后的事项时序](条文补录11201.lean#L67) · [第 42 条 · 工作日数余量](条文补录001.lean#L2510) · [第 43 条 · 分句条件义务](条文补录601.lean#L898) · [第 44 条 · 禁止行为与对象同案核对](条文补录7601.lean#L428) · [第 45 条 · 禁止行为](条文补录001.lean#L2530) · [第 46 条 · 义务](行为规范002.lean#L144) · [第 47 条 · 义务](行为规范002.lean#L148) · [第 48 条 · 义务](行为规范002.lean#L152) · [第 49 条 · 条件义务](条文补录401.lean#L834) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 51 条 · 及时办理](条文补录1201.lean#L533) · [第 52 条 · 处理依据转引核对](条文补录14814.lean#L569) · [第 53 条 · 罚款上限](条文补录101.lean#L425) · [第 54 条 · 罚款区间](条文补录001.lean#L2548) · [第 55 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L164) · [第 56 条 · 罚款区间](条文补录001.lean#L2567) · [第 57 条 · 罚款区间](条文补录002.lean#L14) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 59 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 60 条 · 何时开始施行](条文补录14202.lean#L663) |
| [南昌市饮用水水源保护条例](原文/南昌市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L756) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 4 条 · 并列两项任务](条文补录1101.lean#L572) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 6 条 · 直接负责事项](条文补录801.lean#L506) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L274) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L377) · [第 11 条 · 公示公开要求](条文补录2401.lean#L76) · [第 12 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L117) · [第 13 条 · 层级履行核对](条文补录4701.lean#L298) · [第 14 条 · 鼓励事项](条文补录1501.lean#L446) · [第 15 条 · 层级履行核对](条文补录4701.lean#L313) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 17 条 · 义务](行为规范002.lean#L170) · [第 18 条 · 制定编制主体](条文补录2201.lean#L298) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 20 条 · 期限余量](数值规则.lean#L612) · [第 21 条 · 协调关系核对](条文补录2701.lean#L103) · [第 22 条 · 禁止行为](条文补录002.lean#L27) · [第 23 条 · 分项禁止](条文补录301.lean#L773) · [第 24 条 · 分项禁止](条文补录301.lean#L796) · [第 25 条 · 规定要求核对](条文补录1401.lean#L442) · [第 26 条 · 办理程度核对](条文补录2501.lean#L208) · [第 27 条 · 阶段义务](条文补录501.lean#L327) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 30 条 · 义务](行为规范002.lean#L174) · [第 31 条 · 并列五项任务](条文补录1101.lean#L585) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 33 条 · 义务](行为规范002.lean#L178) · [第 34 条 · 义务](行为规范002.lean#L182) · [第 35 条 · 并列四项任务](条文补录1101.lean#L598) · [第 36 条 · 义务](行为规范002.lean#L186) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L376) · [第 38 条 · 条件义务](条文补录401.lean#L847) · [第 39 条 · 阶段义务](条文补录501.lean#L340) · [第 40 条 · 罚款区间](条文补录002.lean#L45) · [第 41 条 · 罚款区间](条文补录002.lean#L59) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 44 条 · 何时开始施行](条文补录002.lean#L73) |
| [南昌市公益林保护条例](原文/南昌市公益林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beacd5d01) | 待核 | [原文第 46 行](原文/南昌市公益林保护条例.md?plain=1#L46) · [节选 · 适用范围](条文节选.lean#L8) |
| [南昌市城市湖泊保护条例](原文/南昌市城市湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a1d7036ef) | 待核 | [原文第 26 行](原文/南昌市城市湖泊保护条例.md?plain=1#L26) · [节选 · 适用范围](条文节选.lean#L28) |
| [南昌市防雷减灾条例](原文/南昌市防雷减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452ca76a310bc) | 待核 | [原文第 117 行](原文/南昌市防雷减灾条例.md?plain=1#L117) · [节选 · 行为要求](条文节选.lean#L48) |
