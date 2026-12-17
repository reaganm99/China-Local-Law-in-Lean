# 太原市地方性法规

[返回山西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 87 件**　共归档 87 件，其中 4 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 3,342 / 3,342 个可计条号，其中 3,265 条涉及具体规则，另有 77 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [太原市东西山绿化条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744)

施行日 2006-05-01。

> 第十一条　绿化东西山是本市全民义务植树的组成部分。
> 市人民政府应当安排本市市区的适龄公民（除丧失劳动能力者外）每人每年在东西山植树造林基地完成不少于两株的义务植树任务。

[第 11 条 · 市区公民年度任务 · 查看 Lean 形式化](太原市东西山绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区公民年度任务。市区适龄且未丧失劳动能力的公民应由市政府安排在东西山基地完成每年至少两株的任务 -/
def annualTaskAtBaseOk (urban eligible lostCapacity atBase : Bool) (trees : Nat) : Prop :=
  (urban && eligible && !lostCapacity) = true → atBase = true ∧ 2 ≤ trees

theorem annualTaskAtBase (trees : Nat) (h : annualTaskAtBaseOk true true false true trees) :
    2 ≤ trees :=
  (h rfl).2

example : annualTaskAtBaseOk true true false true 2 := by unfold annualTaskAtBaseOk; decide
example : ¬ annualTaskAtBaseOk true true false true 1 := by unfold annualTaskAtBaseOk; decide
example : annualTaskAtBaseOk true true true false 0 := by unfold annualTaskAtBaseOk; decide
```

</details>

> 第十五条　凡符合绿化规划，在条件许可的范围内，并在规定期限完成造林绿化任务，林草覆盖率不低于80%的绿化单位和个人，可以兴办种植、养殖、加工、旅游、服务等养林企业。

[第 15 条 · 养林企业设立条件 · 查看 Lean 形式化](太原市东西山绿化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养林企业设立条件。同时检查规划、许可条件、完成期限和覆盖率 -/
def forestryEnterpriseEligible (plan conditions onTime : Bool) (coveragePercent : Nat) : Prop :=
  plan = true ∧ conditions = true ∧ onTime = true ∧ 80 ≤ coveragePercent

theorem coverageBelowThreshold (plan conditions onTime : Bool) (coverage : Nat)
    (h : coverage < 80) : ¬ forestryEnterpriseEligible plan conditions onTime coverage :=
  fun eligible => Nat.not_le_of_lt h eligible.2.2.2

example : forestryEnterpriseEligible true true true 80 := by unfold forestryEnterpriseEligible; decide
example : ¬ forestryEnterpriseEligible true true true 79 := by unfold forestryEnterpriseEligible; decide
example : ¬ forestryEnterpriseEligible true true false 80 := by unfold forestryEnterpriseEligible; decide
```

</details>

### [太原市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14)

施行日 2017-01-01。

> 第二十三条　中小学校、幼儿园建设资金按照下列渠道筹措：
> （一）市、县（市、区）人民政府的财政拨款；
> （二）依法征收的教育费附加、地方教育费附加和土地出让收益计提百分之十；
> （三）社会组织和个人的捐资；
> （四）建设单位纳入综合开发计划的建设资金；
> （五）法律、法规规定的其他渠道筹措的资金。

[第 23 条 · 土地出让收益计提 · 查看 Lean 形式化](太原市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地出让收益计提。以自然数表示同一货币单位的收益和计提额，直接核对百分之十的比例，不设舍入方式 -/
def IsLandRevenueAllocation (revenue allocation : Nat) : Prop :=
  10 * allocation = revenue

theorem landRevenueAllocationUnique (revenue first second : Nat)
    (hFirst : IsLandRevenueAllocation revenue first)
    (hSecond : IsLandRevenueAllocation revenue second) : first = second := by
  unfold IsLandRevenueAllocation at hFirst hSecond
  omega

example : IsLandRevenueAllocation 2500 250 := by
  unfold IsLandRevenueAllocation
  decide

example : ¬ IsLandRevenueAllocation 2500 251 := by
  unfold IsLandRevenueAllocation
  decide
```

</details>

> 第四十二条　本条例施行前，建设单位配建的中小学校、幼儿园未移交教育行政部门的，由市、县（市、区）人民政府组织，经教育行政部门与建设单位协商一致，由有批准权的人民政府批准，可以收回中小学校、幼儿园的建设用地使用权。

[第 42 条 · 施行前配建未移交情形 · 查看 Lean 形式化](太原市中小学校幼儿园规划建设条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行前配建未移交情形。以布尔事实记录配建、未移交、组织、协商和批准条件 -/
def MayRecoverSchoolLand (builtBefore notTransferred governmentOrganized
    agreementReached competentApproval : Bool) : Bool :=
  builtBefore && notTransferred && governmentOrganized && agreementReached &&
    competentApproval

theorem approvalRequiredForRecovery (builtBefore notTransferred governmentOrganized
    agreementReached : Bool) :
    MayRecoverSchoolLand builtBefore notTransferred governmentOrganized
      agreementReached false = false := by
  simp [MayRecoverSchoolLand]

example : MayRecoverSchoolLand true true true true true = true := by decide
example : MayRecoverSchoolLand true true true false true = false := by decide
```

</details>

### [太原市中小学校教学用地保护办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac)

国家库快照版本 4028abcc612777930161281d65ea5eac。

> 第七条　城市旧区改造时，改造区内现有的中小学校教学用地面积低于国家规定标准的，由市、县（市）人民政府根据实际情况给予补足。

[第 7 条 · 城市旧区改造范围内的现有中小学校 · 查看 Lean 形式化](太原市中小学校教学用地保护办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市旧区改造范围内的现有中小学校。教学用地面积低于国家标准时，由市、县（市）政府按实际情况补足。 -/
def requiresLandSupplement (urbanRenewal existingSchoolInArea : Bool)
    (teachingArea nationalMinimum : Nat) : Bool :=
  urbanRenewal && existingSchoolInArea && decide (teachingArea < nationalMinimum)

theorem noSupplementAtStandard (area minimum : Nat) (h : minimum ≤ area) :
    requiresLandSupplement true true area minimum = false := by
  simp [requiresLandSupplement, Nat.not_lt.mpr h]

example : requiresLandSupplement true true 99 100 = true := by decide
example : requiresLandSupplement true false 99 100 = false := by decide
example : requiresLandSupplement true true 100 100 = false := by decide
```

</details>

> 第九条　中小学校校园内不得建设与教学无关的建筑物、构筑物和其他设施，不得新建、扩建教师、职工住宅。
> 中小学校教师、职工的住宅建设用地由市、县（市）人民政府解决。

[第 9 条 · 中小学校校园内建设 · 查看 Lean 形式化](太原市中小学校教学用地保护办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小学校校园内建设。在校园内建设非教学设施，或新建、扩建教职工住宅，分别触发禁止条件。 -/
def campusConstructionProhibited (inCampus unrelatedToTeaching newStaffHousing
    expandedStaffHousing : Bool) : Bool :=
  inCampus && (unrelatedToTeaching || newStaffHousing || expandedStaffHousing)

theorem campusStaffHousingExpansionProhibited (unrelated newHousing : Bool) :
    campusConstructionProhibited true unrelated newHousing true = true := by
  simp [campusConstructionProhibited]

example : campusConstructionProhibited true false false true = true := by decide
example : campusConstructionProhibited true true false false = true := by decide
example : campusConstructionProhibited false true false true = false := by decide
```

</details>

### [太原市人民代表大会常务委员会讨论决定重大事项的规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5)

国家库快照版本 4028abcc612777930161281aa1cc5ba5。

> 第四条　下列重大事项应当提请市人民代表大会常务委员会决定：
> （一）国民经济和社会发展计划、预算的调整和部分变更，本级决算；
> （二）依法治市，科教兴市纲要；
> （三）撤销县（市、区）人民代表大会及其常务委员会不适当的决议或决定。
> （四）撤销市人民政府不适当的规章、决定和命令；
> （五）市人民检察院检察长在重大问题上不同意检察委员会多数人的决定而提请的事项；
> （六）授予或撤销地方荣誉称号；
> （七）法律、法规规定应当由市人民代表大会常务委员会决定的其他重大事项。

[第 4 条 · 第五项 · 查看 Lean 形式化](太原市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项。检察长在重大问题上不同意检察委员会多数决定且已提请的事项，应提请市人大常委会决定。 -/
def prosecutorReferral (major disagreement submitted : Bool) : Bool :=
  major && disagreement && submitted

theorem referralDependsOnDisagreement (disagreement : Bool) :
    prosecutorReferral true disagreement true = disagreement := by
  cases disagreement <;> rfl

example : prosecutorReferral true true true = true := rfl
example : prosecutorReferral true true false = false := rfl
```

</details>

> 第八条　列入市人民代表大会常务委员会会议议程的重大事项的议案或报告，在常务委员会全体会议上听取提请人的说明后，召开分组会议进行审议；根据需要，也可以召开联组会议或者全体会议进行审议。
> 列入市人民代表大会常务委员会会议议程的重大事项的议案或报告，在交付表决前，提案人要求撤回的，经常务委员会主任会议同意，在向常务委员会全体会议作出说明后，对该议案或报告的审议即行终止。
> 列入市人民代表大会常务委员会会议议程的重大事项的议案或报告，在审议中有重大问题需进一步研究的，由常务委员会主任或常务委员会主任会议提出，经常务委员会全体会议同意，可以暂不付表决，交有关专门委员会进一步审议，提出审议报告，由下次或者以后的常务委员会会议进行审议和表决。

[第 8 条 · 第二款 · 查看 Lean 形式化](太原市人民代表大会常务委员会讨论决定重大事项的规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。已列入议程的议案或报告在交付表决前经提案人要求撤回、主任会议同意并向全体会议说明后，审议即行终止。 -/
def terminatesOnWithdrawal (onAgenda beforeVote requested approved explained : Bool) : Bool :=
  onAgenda && beforeVote && requested && approved && explained

theorem terminationRequiresExplanation
    (onAgenda beforeVote requested approved : Bool) :
    terminatesOnWithdrawal onAgenda beforeVote requested approved false = false := by
  simp [terminatesOnWithdrawal]

example : terminatesOnWithdrawal true true true true true = true := rfl
example : terminatesOnWithdrawal true false true true true = false := rfl
```

</details>

### [太原市人民防空工程管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5)

施行日 2011-09-01。

> 第一条　为了规范人民防空工程管理，提高城市的整体防护能力，根据《中华人民共和国人民防空法》、《山西省实施〈中华人民共和国人民防空法〉办法》、《山西省人民防空工程建设条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。规范工程管理是本条例明列的目的。 -/
inductive LegislativePurpose where
  | regulateManagement | improveOverallProtection | other
def statedManagementPurpose : LegislativePurpose → Bool
  | .regulateManagement | .improveOverallProtection => true
  | .other => false
theorem managementPurpose : statedManagementPurpose .regulateManagement = true := by decide
example : statedManagementPurpose .improveOverallProtection = true := by decide
example : statedManagementPurpose .other = false := by decide
```

</details>

> 第二条　本市行政区域内人民防空工程的建设、使用及其管理活动适用本条例。
> 本条例所称人民防空工程，包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑（以下简称公用人防工程）；结合民用建筑修建的地下防护建筑（以下简称结建人防工程）；结合城乡地下空间开发利用修建的地下防护建筑（以下简称地开人防工程）。
> 单体人民防空工程由工程主体、孔口、口部伪装房、设备设施和配套工程（含变配电室、设备房、仓库、管理房、通信和警报线路等设施）等部分组成。

[第 2 条 · 属地和活动范围 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地和活动范围。本市行政区域内的建设、使用及管理活动适用。 -/
inductive Activity where
  | construction | use | administration | other
def applies (inCity : Bool) (activity : Activity) : Bool :=
  inCity && match activity with
  | .construction | .use | .administration => true
  | .other => false
theorem outsideScope (activity : Activity) : applies false activity = false := by
  cases activity <;> decide
example : applies true .use = true := by decide
example : applies true .other = false := by decide
```

</details>

> 第四条　市、县（市、区）人民政府应当将人民防空工程的规划和建设纳入国民经济和社会发展计划及城乡总体规划。
> 人民防空工程建设规划由人民防空主管部门会同相关部门共同编制，与城乡建设同步实施。
> 编制人民防空工程建设规划应当坚持平战结合、地上地下结合、单建附建结合、配套建设的原则。城乡地下空间开发利用的规划和建设，城乡公共绿地、广场、地下交通干线以及其他重大基础设施的规划和建设，应当满足人民防空需求。

[第 4 条 · 规划纳入与编制 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划纳入与编制。市县两级政府应将规划和建设纳入发展计划及城乡总体规划，建设规划由主管部门会同相关部门编制并与城乡建设同步实施。 -/
def planningCompliance (inDevelopmentPlan inOverallPlan jointlyPrepared synchronous : Bool) : Bool :=
  inDevelopmentPlan && inOverallPlan && jointlyPrepared && synchronous
theorem missingOverallPlan (a b c : Bool) : planningCompliance a false b c = false := by
  cases a <;> rfl
example : planningCompliance true true true true = true := by decide
example : planningCompliance true false true true = false := by decide
```

</details>

> 第五条　人民防空工程建设项目（包括配套设施及附属工程），属于国防工程和社会公益性建设项目，享受相应的优惠政策。经人民防空主管部门批准建设的人民防空工程，免收城市基础设施配套费、新型墙体材料专项资金、散装水泥专项基金、城市消防设施配套费等规费；供电部门要优先保障人民防空工程的用电需要，并按照民用价格收取费用。

[第 5 条 · 费用待遇 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用待遇。批准建设的项目免收列明规费，供电部门优先保障用电并按民用价格收费。 -/
inductive Charge where
  | infrastructure | wallMaterials | bulkCement | fireFacilities | other
def listedFeeWaived (approved : Bool) (charge : Charge) : Bool :=
  approved && match charge with
  | .infrastructure | .wallMaterials | .bulkCement | .fireFacilities => true
  | .other => false
def electricityCompliant (priority civilianPrice : Bool) : Bool := priority && civilianPrice
theorem noApprovalNoExemption (charge : Charge) :
    listedFeeWaived false charge = false := by cases charge <;> decide
example : listedFeeWaived true .infrastructure = true := by decide
example : listedFeeWaived true .other = false := by decide
example : electricityCompliant true false = false := by decide
```

</details>

> 第七条　除人民防空指挥、通信等涉密工程外，人民防空工程的设计、施工、监理和防护设备的采购，建设单位应当依法实行招标。

[第 7 条 · 建设单位招标义务 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位招标义务。适用所列业务且工程不存在涉密例外时，建设单位应依法招标。 -/
def tenderRequired (listedBusiness classified : Bool) : Bool := listedBusiness && !classified
theorem exceptionToTenderRequirement (listedBusiness : Bool) :
    tenderRequired listedBusiness true = false := by cases listedBusiness <;> decide
example : tenderRequired true false = true := by decide
example : tenderRequired true true = false := by decide
```

</details>

> 第九条　与地面建筑未同步修建防空地下室的建设项目，应当向人民防空主管部门全额缴纳防空地下室易地建设费；后续按照要求建设的，根据工程进度返还。

[第 9 条 · 易地建设费及返还 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易地建设费及返还。未同步修建的项目应全额向主管部门缴费，后续按要求建设时按进度返还。 -/
def fullFeeRequired (synchronous : Bool) : Bool := !synchronous
def progressRefundRequired (synchronous subsequentCompliantConstruction : Bool) : Bool :=
  fullFeeRequired synchronous && subsequentCompliantConstruction
theorem noRefundWithoutCompliantConstruction (synchronous : Bool) :
    progressRefundRequired synchronous false = false := by cases synchronous <;> decide
example : progressRefundRequired false true = true := by decide
example : progressRefundRequired true true = false := by decide
```

</details>

> 第十条　依法不能同步修建防空地下室的新建民用建筑工程项目，应当减免防空地下室易地建设费：
> （一）享受国家优惠政策建设的保障性住房，减半收取；
> （二）新建幼儿园、学校教学楼、养老院以及为残疾人修建的生活服务设施等民用建筑，减半收取；
> （三）临时民用建筑和危房改造项目原面积部分，予以免收；
> （四）因遭受水灾、火灾或者其他不可抗拒的自然灾害造成损坏后按原建筑面积修复的民用建筑，予以免收。
> 除前款和国家另有规定的减免项目外，各级政府、任何部门和个人不得批准少建、不建防空地下室，不得批准减免易地建设费。

[第 10 条 · 易地建设费减免 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易地建设费减免。依法不能同步修建的新建民用项目按法定类别减半或免收。政府、部门或个人不得在本条及国家另有规定之外批准特例。 -/
inductive FeeCategory where
  | subsidizedHousing | serviceBuilding | temporaryBuilding | originalAreaRenovation
  | originalAreaRestoration | other
def feePercent (qualifyingNewCivilProject : Bool) (category : FeeCategory) : Nat :=
  if qualifyingNewCivilProject then
    match category with
    | .subsidizedHousing | .serviceBuilding => 50
    | .temporaryBuilding | .originalAreaRenovation | .originalAreaRestoration => 0
    | .other => 100
  else 100
def specialApprovalBarred (listedReduction nationalException : Bool) : Bool :=
  !listedReduction && !nationalException
theorem originalAreaRestorationExempt : feePercent true .originalAreaRestoration = 0 := by decide
example : feePercent true .serviceBuilding = 50 := by decide
example : feePercent false .serviceBuilding = 100 := by decide
example : specialApprovalBarred false false = true := by decide
example : specialApprovalBarred false true = false := by decide
```

</details>

> 第十一条　对应当修建防空地下室的工程项目，建设单位未提供人民防空主管部门核发的人民防空工程建设审查批准书；对经批准不修建防空地下室的工程项目，建设单位未提供人民防空主管部门发给的批准文件和足额缴纳易地建设费凭证的，规划部门不得发给建设工程规划许可证，住建部门不得发给建设工程施工许可证，消防部门不得办理相关手续，建设单位不得擅自开工。

[第 11 条 · 建设项目审批材料 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目审批材料。须修建与获准不修建的项目适用不同材料要求。 -/
inductive ProjectApprovalStatus where
  | requiredConstruction
  | approvedExemption

def projectApprovalDocumentsComplete (status : ProjectApprovalStatus)
    (constructionApproval exemptionApproval fullPaymentReceipt : Bool) : Bool :=
  match status with
  | .requiredConstruction => constructionApproval
  | .approvedExemption => exemptionApproval && fullPaymentReceipt

theorem approvalDocumentsByProjectStatus (constructionApproval exemptionApproval fullPaymentReceipt : Bool) :
    projectApprovalDocumentsComplete .requiredConstruction constructionApproval exemptionApproval fullPaymentReceipt = constructionApproval ∧
    projectApprovalDocumentsComplete .approvedExemption constructionApproval exemptionApproval fullPaymentReceipt = (exemptionApproval && fullPaymentReceipt) := by
  exact ⟨rfl, rfl⟩

example : projectApprovalDocumentsComplete .requiredConstruction true false false = true := by decide
example : projectApprovalDocumentsComplete .requiredConstruction false true true = false := by decide
example : projectApprovalDocumentsComplete .approvedExemption false true true = true := by decide
example : projectApprovalDocumentsComplete .approvedExemption true true false = false := by decide
```

</details>

> 第十二条　建设项目竣工后，建设单位应当持建设工程竣工验收报告、建设工程档案认可文件等材料及时报请人民防空主管部门进行人民防空工程专项验收。经验收合格的，人民防空主管部门发给人民防空工程认可书。验收不合格且无法补救的，建设单位应当补建，不能补建的，应当足额缴纳易地建设费。
> 未取得人民防空工程认可书或者足额缴纳易地建设费凭证的，住建部门不得办理建设项目竣工备案手续，房产部门不得办理房屋所有权证书。

[第 12 条 · 竣工备案及房屋权证的凭证 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工备案及房屋权证的凭证。单独建模竣工备案及房屋所有权证书的凭证要求。 -/
def completionRecordEvidence (recognitionLetter fullPaymentReceipt : Bool) : Bool :=
  recognitionLetter || fullPaymentReceipt

theorem completionRecordRequiresEvidence (recognitionLetter fullPaymentReceipt : Bool) :
    completionRecordEvidence recognitionLetter fullPaymentReceipt = true ↔
      recognitionLetter = true ∨ fullPaymentReceipt = true := by
  cases recognitionLetter <;> cases fullPaymentReceipt <;> decide

example : completionRecordEvidence true false = true := by decide
example : completionRecordEvidence false true = true := by decide
example : completionRecordEvidence false false = false := by decide
```

</details>

> 第十四条　地下空间开发利用的工程项目，按照不低于地下建筑总面积的百分之十五修建防护级别为六级以上的防空地下室。

[第 14 条 · 第十四条配建面积比例和项目范围 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L260)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条配建面积比例和项目范围。仅比较地下空间开发利用项目中符合条文要求的配建面积与地下建筑总面积。两项均按相同面积单位的非负整数输入，合格面积归属与等级由外部认定。总面积须为正，合格部分不超过总面积。未命中可能是数据无效、项目不适用或比例不足。 -/
def meetsAreaShare (withinScope : Bool) (total eligible : Nat) : Bool :=
  withinScope && decide (0 < total ∧ eligible ≤ total ∧ 15 * total ≤ 100 * eligible)

theorem meetsAreaShareIff (total eligible : Nat) (positive : 0 < total)
    (bounded : eligible ≤ total) :
    meetsAreaShare true total eligible = true ↔ 3 * total ≤ 20 * eligible := by
  simp only [meetsAreaShare, Bool.true_and, decide_eq_true_eq]
  omega

theorem moreEligibleArea (total prior current : Nat)
    (passes : meetsAreaShare true total prior = true)
    (larger : prior ≤ current) (bounded : current ≤ total) :
    meetsAreaShare true total current = true := by
  simp only [meetsAreaShare, Bool.true_and, decide_eq_true_eq] at passes ⊢
  omega

example : meetsAreaShare true 100 15 = true := by decide
example : meetsAreaShare true 100 14 = false := by decide
example : meetsAreaShare true 101 15 = false := by decide
example : meetsAreaShare true 101 16 = true := by decide
example : meetsAreaShare true 0 0 = false := by decide
example : meetsAreaShare true 10 11 = false := by decide
example : meetsAreaShare false 100 15 = false := by decide
```

</details>

> 第十八条　除涉密工程外，建设或者使用人民防空工程的单位和个人应当设置统一标识，并负责维护管理。

[第 18 条 · 非涉密工程标识责任 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非涉密工程标识责任。非涉密工程的建设或使用单位和个人负责设置统一标识及维护管理。 -/
def markingDuty (builds uses classified : Bool) : Bool := (builds || uses) && !classified
theorem ordinaryUserHasDuty (builds : Bool) : markingDuty builds true false = true := by
  cases builds <;> decide
example : markingDuty true false false = true := by decide
example : markingDuty true false true = false := by decide
```

</details>

> 第二十条　人民防空工程可依法进行交易，但不得改变人民防空工程的战时功能。

[第 20 条 · 工程交易许可 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程交易许可。工程可依法交易，交易不得改变其法定战时功能。 -/
def transactionAllowed (lawful changesProtectedFunction : Bool) : Bool :=
  lawful && !changesProtectedFunction
theorem changeBarsTransaction (lawful : Bool) : transactionAllowed lawful true = false := by
  cases lawful <;> decide
example : transactionAllowed true false = true := by decide
example : transactionAllowed false false = false := by decide
```

</details>

> 第二十一条　战时或者遇有突发事件时，所有的人民防空工程及设备、设施，由市人民政府统一调配使用。

[第 21 条 · 行政职权主体 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L203)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政职权主体。出现条文所列状态时，市人民政府是统一调配用的主体。 -/
inductive Authority where
  | cityGovernment | other
deriving DecidableEq
def assignedAuthority (wartime emergency : Bool) : Option Authority :=
  if wartime || emergency then some .cityGovernment else none
theorem emergencyMunicipalAuthority (wartime : Bool) :
    assignedAuthority wartime true = some .cityGovernment := by cases wartime <;> decide
example : assignedAuthority true false = some .cityGovernment := by decide
example : assignedAuthority false false = none := by decide
```

</details>

> 第二十二条　人民防空工程的维护管理应当落实和执行国家、省有关人民防空工程维护管理的维护责任、技术规程和安全标准。

[第 22 条 · 维护责任 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L218)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护责任。维护管理应落实并执行国家及省规定的维护责任。 -/
def maintenanceDutiesMet (national provincial : Bool) : Bool := national && provincial
theorem provincialDutyRequired (national : Bool) :
    maintenanceDutiesMet national false = false := by cases national <;> decide
example : maintenanceDutiesMet true true = true := by decide
example : maintenanceDutiesMet true false = false := by decide
```

</details>

> 第二十四条　人民防空工程施工图设计文件未经审查或者审查不合格，建设单位擅自施工，或者建设单位擅自变更施工图设计文件进行施工的，由县级以上人民政府人民防空主管部门责令限期改正；逾期不改正的，责令停止施工。
> 设计单位未按照人民防空工程设计条件进行人民防空工程设计，或者未经人民防空主管部门批准，擅自变更人民防空工程规范图纸的，取消其人民防空工程设计资质。

[第 24 条 · 行政处理 · 查看 Lean 形式化](太原市人民防空工程管理条例.lean#L229)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处理。擅自施工或擅改施工图进行施工的，主管部门责令限期改正，逾期未改正则责令停工。设计单位违反所列义务则取消相关设计资质。 -/
inductive ConstructionOrder where
  | none | correctByDeadline | stop
deriving DecidableEq
def constructionOrder (unauthorizedWork overdueUncorrected : Bool) : ConstructionOrder :=
  if unauthorizedWork then
    if overdueUncorrected then .stop else .correctByDeadline
  else .none
def cancelDesignQualification (violatesDesignConditions unauthorizedChange : Bool) : Bool :=
  violatesDesignConditions || unauthorizedChange
theorem uncuredViolationStopsWork : constructionOrder true true = .stop := by decide
example : constructionOrder true false = .correctByDeadline := by decide
example : constructionOrder false false = .none := by decide
example : cancelDesignQualification false true = true := by decide
example : cancelDesignQualification false false = false := by decide
```

</details>

### [太原市企务公开办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b)

国家库快照版本 4028abcc612777930161281d584a5e9b。

> 第三条　企务公开是企业的领导人员将生产经营与改革发展的重大决策、涉及职工切身利益的有关事项等内容，通过一定形式向职工公示的行为。

[第 3 条 · 企务公开定义 · 查看 Lean 形式化](太原市企务公开办法.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企务公开定义。企业领导人员以一定形式向职工公示重大经营与改革决策及职工切身利益有关事项等内容。 -/
def enterpriseDisclosure (enterpriseLeadershipDiscloses formalDisclosure employeesAsAudience majorOperationsAndReformDecisionsCovered employeeInterestsCovered : Bool) : Bool :=
  enterpriseLeadershipDiscloses && formalDisclosure && employeesAsAudience && majorOperationsAndReformDecisionsCovered && employeeInterestsCovered

theorem enterpriseDisclosureIff (enterpriseLeadershipDiscloses formalDisclosure employeesAsAudience majorOperationsAndReformDecisionsCovered employeeInterestsCovered : Bool) :
    enterpriseDisclosure enterpriseLeadershipDiscloses formalDisclosure employeesAsAudience majorOperationsAndReformDecisionsCovered employeeInterestsCovered = true ↔ enterpriseLeadershipDiscloses = true ∧ formalDisclosure = true ∧ employeesAsAudience = true ∧ majorOperationsAndReformDecisionsCovered = true ∧ employeeInterestsCovered = true := by
  simp [enterpriseDisclosure, Bool.and_eq_true, and_assoc]

example : enterpriseDisclosure true true true true true = true := by decide
example : enterpriseDisclosure false true true true true = false := by decide
example : enterpriseDisclosure true false true true true = false := by decide
example : enterpriseDisclosure true true false true true = false := by decide
example : enterpriseDisclosure true true true false true = false := by decide
example : enterpriseDisclosure true true true true false = false := by decide
```

</details>

> 第七条　企务公开的时间：
> （一）向职工大会或职工代表大会报告的，一年不得少于一次；
> （二）属于常规性工作的应当定期公开，属于阶段性工作的应当及时公开。

[第 7 条 · 企务公开的报告频次与工作公开时点 · 查看 Lean 形式化](太原市企务公开办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企务公开的报告频次与工作公开时点。向职工大会或职工代表大会报告的每年不少于一次，常规性工作定期公开，阶段性工作及时公开。 -/
def enterpriseDisclosureTimingMet
    (reportsThisYear : Nat) (routineWorkDisclosedPeriodically stagedWorkDisclosedPromptly : Bool) :
    Bool :=
  decide (1 ≤ reportsThisYear) && routineWorkDisclosedPeriodically && stagedWorkDisclosedPromptly

theorem annualReportAndDisclosureTiming (extraReports : Nat) :
    enterpriseDisclosureTimingMet (extraReports + 1) true true = true := by
  simp [enterpriseDisclosureTimingMet]

example : enterpriseDisclosureTimingMet 1 true true = true := rfl
example : enterpriseDisclosureTimingMet 0 true true = false := rfl
example : enterpriseDisclosureTimingMet 2 false true = false := rfl
example : enterpriseDisclosureTimingMet 2 true false = false := rfl
```

</details>

> 第十条　职工依照本办法对企务公开实施监督应当保护。对参与监督的职工打击报复造成后果的，依法追究其责任。

[第 10 条 · 对参与企务公开监督的职工打击报复的责任 · 查看 Lean 形式化](太原市企务公开办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对参与企务公开监督的职工打击报复的责任。对参与监督的职工打击报复造成后果的，依法追究责任。 -/
def retaliationAccountabilityTriggered
    (employeeParticipatedInOversight retaliatedAgainstEmployee causedConsequences : Bool) : Bool :=
  employeeParticipatedInOversight && retaliatedAgainstEmployee && causedConsequences

theorem accountabilityForRetaliationAgainstSupervisingEmployee :
    retaliationAccountabilityTriggered true true true = true := rfl

example : retaliationAccountabilityTriggered true true false = false := rfl
example : retaliationAccountabilityTriggered true false true = false := rfl
```

</details>

### [太原市住房公积金管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417)

施行日 2007-01-01。

> 第二十八条　市住房公积金管理中心在保证住房公积金提取和贷款的前提下，经市财政部门审核，太原住房公积金管理委员会批准，可以将住房公积金用于购买国债。

[第 28 条 · 国债购买 · 查看 Lean 形式化](太原市住房公积金管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国债购买。保障提取和贷款，并经市财政部门审核及管理委员会批准，方可将公积金用于购买国债。 -/
def mayPurchaseBonds (withdrawalsGuaranteed loansGuaranteed financeReviewed committeeApproved : Bool) : Bool :=
  withdrawalsGuaranteed && loansGuaranteed && financeReviewed && committeeApproved

theorem bondPurchaseBlockedWithoutCommittee (withdrawalsGuaranteed loansGuaranteed financeReviewed : Bool) :
    mayPurchaseBonds withdrawalsGuaranteed loansGuaranteed financeReviewed false = false := by
  simp [mayPurchaseBonds]

example : mayPurchaseBonds true true true true = true := by decide
example : mayPurchaseBonds true false true true = false := by decide
```

</details>

> 第三十七条　违反本条例规定，由市住房公积金管理中心给予下列处罚：
> （一）单位不办理住房公积金缴存登记的，责令限期办理；逾期不办理的，处以一万元以上五万元以下的罚款。
> （二）单位未为职工个人办理住房公积金账户的设立、转移或者封存、启封手续的，责令限期补办；逾期不补办的，处以一万元以上五万元以下的罚款。

[第 37 条 · 第一项 · 查看 Lean 形式化](太原市住房公积金管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项。单位未办理缴存登记，且被责令限期办理后逾期仍未办理时，罚款区间为一万元至五万元，含两端。 -/
def registrationFineApplies (registered ordered deadlinePassed : Bool) : Bool :=
  !registered && ordered && deadlinePassed

def validRegistrationFine (registered ordered deadlinePassed : Bool) (yuan : Nat) : Prop :=
  registrationFineApplies registered ordered deadlinePassed = true ∧
    10000 ≤ yuan ∧ yuan ≤ 50000

theorem registrationFineRequiresAllConditions {registered ordered deadlinePassed : Bool} {yuan : Nat}
    (h : validRegistrationFine registered ordered deadlinePassed yuan) :
    registered = false ∧ ordered = true ∧ deadlinePassed = true := by
  simpa [validRegistrationFine, registrationFineApplies, and_assoc] using h.1

example : validRegistrationFine false true true 10000 := by unfold validRegistrationFine registrationFineApplies; decide
example : ¬ validRegistrationFine false true true 50001 := by unfold validRegistrationFine registrationFineApplies; decide
example : ¬ validRegistrationFine false true false 10000 := by unfold validRegistrationFine registrationFineApplies; decide
```

</details>

### [太原市体育发展条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137)

索引公布日 2023-08-08，施行日 2023-10-01。

> 第四十五条　市、县（市、区）人民政府应当打造或者引进国际、国内、区域性知名品牌赛事。积极举办太原马拉松赛、环太原国际公路自行车赛、太原汾河龙舟公开赛等体现本市特色的体育赛事。发挥“全国篮球城市”等品牌作用，举办或者承办相关体育赛事。

[第 45 条 · 第一款品牌赛事 · 查看 Lean 形式化](太原市体育发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款品牌赛事。用赛事知名度、地域层级及政府打造或引进的方式判定该赛事是否属于第一款所指品牌赛事工作 -/
inductive BrandEventReach where
  | international | domestic | regional | other
  deriving DecidableEq

def brandEventWork (reach : BrandEventReach)
    (recognized creates introduces : Bool) : Bool :=
  decide (reach ≠ .other) && recognized && (creates || introduces)

theorem eitherMethodForEligibleEvent (reach : BrandEventReach) (h : reach ≠ .other)
    (creates introduces : Bool) :
    brandEventWork reach true creates introduces = (creates || introduces) := by
  simp [brandEventWork, h]

example : brandEventWork .regional true false true = true := by decide
example : brandEventWork .international false true false = false := by decide
example : brandEventWork .domestic true false false = false := by decide
```

</details>

> 第四十八条　市、县（市、区）人民政府体育行政部门鼓励社会力量组建体育职业俱乐部，支持其举办或者参加各类职业体育联赛，促进职业体育市场化发展。

[第 48 条 · 职业体育联赛支持对象和活动 · 查看 Lean 形式化](太原市体育发展条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业体育联赛支持对象和活动。体育行政部门支持社会力量组建的职业俱乐部举办或者参加职业体育联赛 -/
def professionalLeagueSupport (sociallyFormedProfessionalClub professionalLeague
    organizes participates : Bool) : Bool :=
  sociallyFormedProfessionalClub && professionalLeague && (organizes || participates)

theorem eitherRoleForSocialClub (organizes participates : Bool) :
    professionalLeagueSupport true true organizes participates =
      (organizes || participates) := rfl

example : professionalLeagueSupport true true false true = true := by decide
example : professionalLeagueSupport true false true false = false := by decide
example : professionalLeagueSupport false true true true = false := by decide
```

</details>

### [太原市体育设施建设和管理办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363)

施行日 2008-01-01。

> 第十二条　凡老城区与已建成居住区无群众健身设施的，或者现有设施没有达到规划建设指标要求的，要通过改造等多种方式予以完善。

[第 12 条 · 既有城区与居住区的设施完善 · 查看 Lean 形式化](太原市体育设施建设和管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有城区与居住区的设施完善。在适用地区，无设施或者现有设施不达规划指标即触发完善要求 -/
def improvementRequired (covered hasFacility meetsPlan : Bool) : Bool :=
  covered && (!hasFacility || !meetsPlan)

theorem missingFacilityTriggersImprovement (meetsPlan : Bool) :
    improvementRequired true false meetsPlan = true := by rfl

example : improvementRequired true true false = true := by decide
example : improvementRequired true true true = false := by decide
```

</details>

> 第十九条　公共体育设施的管理单位提供服务可以适当收取费用，收费项目和标准应当按规定程序向物价部门申报审批。

[第 19 条 · 公共体育设施服务收费 · 查看 Lean 形式化](太原市体育设施建设和管理办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共体育设施服务收费。管理单位收费时，项目与标准均须按规定程序向物价部门申报审批 -/
def feeFilingRequirementMet (charges itemFiled standardFiled : Bool) : Bool :=
  !charges || (itemFiled && standardFiled)

theorem feeItemFilingAloneInsufficient :
    feeFilingRequirementMet true true false = false := by rfl

example : feeFilingRequirementMet true true true = true := by decide
example : feeFilingRequirementMet true false true = false := by decide
```

</details>

### [太原市促进专利转化办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd)

施行日 2007-11-01。

> 第十二条　市、县（市、区）人民政府科技行政部门的科学技术经费，每年应当有一定的比例用于专利转化。专利转化的财政经费，主要用于专利转化的引导资金、贷款贴息和风险投资等。

[第 12 条 · 年度专利转化经费 · 查看 Lean 形式化](太原市促进专利转化办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度专利转化经费。用同一单位比较年度科技经费中划拨的专利转化经费与科技经费总额，划拨须为正且不得超过总额 -/
def annualPatentAllocation (total allocated : Nat) : Bool :=
  decide (0 < allocated ∧ allocated ≤ total)

theorem noPatentAllocationFails (total : Nat) :
    annualPatentAllocation total 0 = false := by
  simp [annualPatentAllocation]

example : annualPatentAllocation 100 10 = true := rfl
example : annualPatentAllocation 100 0 = false := rfl
example : annualPatentAllocation 100 101 = false := rfl
```

</details>

> 第二十二条　在专利转化活动中发生的专利纠纷，由当事人依法申请专利管理部门处理或者依法提起诉讼。

[第 22 条 · 专利纠纷的处理途径 · 查看 Lean 形式化](太原市促进专利转化办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专利纠纷的处理途径。专利转化活动中发生的专利纠纷，可由当事人依法申请专利管理部门处理或依法提起诉讼 -/
def usesListedDisputeRoute
    (conversionPatentDispute lawfulAgencyRequest lawfulSuit : Bool) : Bool :=
  conversionPatentDispute && (lawfulAgencyRequest || lawfulSuit)

theorem lawfulSuitSuffices (lawfulAgencyRequest : Bool) :
    usesListedDisputeRoute true lawfulAgencyRequest true = true := by
  simp [usesListedDisputeRoute]

example : usesListedDisputeRoute true false true = true := rfl
example : usesListedDisputeRoute true true false = true := rfl
example : usesListedDisputeRoute true false false = false := rfl
example : usesListedDisputeRoute false true false = false := rfl
```

</details>

### [太原市促进文化产业发展条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0)

施行日 2009-05-01。

> 第二条　凡在本市行政区域内从事文化产业经营和管理活动，均应遵守本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](太原市促进文化产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。在太原市行政区域内从事文化产业经营或管理活动的，应遵守本条例 -/
def regulationApplies (inCity culturalOperation culturalManagement : Bool) : Bool :=
  inCity && (culturalOperation || culturalManagement)

theorem localOperationOrManagementCovered (operation management : Bool)
    (activity : operation = true ∨ management = true) :
    regulationApplies true operation management = true := by
  rcases activity with h | h
  · simp [regulationApplies, h]
  · simp [regulationApplies, h]

example : regulationApplies true false true = true := by decide
example : regulationApplies false true true = false := by decide
```

</details>

> 第三十六条　推进利用高新技术成果发展文化产业。
> 被认定为高新技术文化企业的，除享受文化企业的优惠待遇外，同时享受高新技术企业的相应待遇。

[第 36 条 · 第二款 · 查看 Lean 形式化](太原市促进文化产业发展条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。被认定为高新技术文化企业的，同时享受文化企业优惠待遇和高新技术企业相应待遇 -/
inductive EnterpriseTreatment where
  | culturalPreference
  | highTechTreatment
  deriving DecidableEq

def treatmentsUnderArticle36 (recognized : Bool) : List EnterpriseTreatment :=
  if recognized then [.culturalPreference, .highTechTreatment] else []

theorem recognizedEnterpriseReceivesBothTreatments (recognized : Bool)
    (h : recognized = true) :
    EnterpriseTreatment.culturalPreference ∈ treatmentsUnderArticle36 recognized ∧
    EnterpriseTreatment.highTechTreatment ∈ treatmentsUnderArticle36 recognized := by
  subst recognized
  decide

example : EnterpriseTreatment.highTechTreatment ∈ treatmentsUnderArticle36 true := by decide
example : EnterpriseTreatment.highTechTreatment ∉ treatmentsUnderArticle36 false := by decide
```

</details>

### [太原市促进科技服务业发展办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52)

施行日 2010-01-01。

> 第二条　本办法所称科技服务业，是指运用现代科学知识、技术和信息等要素，通过科技服务机构和组织为经济社会发展提供技术和智力服务的产业。主要包括技术转移、推广和咨询等技术中介服务，技术监测检验、科技数据文献检索等科技基础条件服务，科技企业孵化、科技风险投资和知识产权服务等公共科技服务，软件和信息服务等新兴专业技术服务，科学技术知识的传播、普及等。
> 本办法所称科技服务机构和组织，是指从事科技服务的企业、事业、民办非企业单位和社会团体等。

[第 2 条 · 第一款列举的技术转移服务 · 查看 Lean 形式化](太原市促进科技服务业发展办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款列举的技术转移服务。检查是否由科技服务机构或组织运用相关要素向经济社会发展提供该项服务 -/
def technologyTransferScope (byServiceOrganization usesScienceTechnologyOrInformation
    servesEconomicOrSocialDevelopment providesTechnologyTransfer : Bool) : Bool :=
  byServiceOrganization && usesScienceTechnologyOrInformation &&
    servesEconomicOrSocialDevelopment && providesTechnologyTransfer

theorem technologyTransferIncluded :
    technologyTransferScope true true true true = true := by decide

example : technologyTransferScope true true true true = true := by decide
example : technologyTransferScope true true false true = false := by decide
```

</details>

> 第十五条　鼓励金融机构、担保机构为科技服务机构和组织提供信贷支持。

[第 15 条 · 信贷支持的鼓励对象 · 查看 Lean 形式化](太原市促进科技服务业发展办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信贷支持的鼓励对象。对金融机构或担保机构，向科技服务机构或组织提供的信贷支持属于本条鼓励事项 -/
def creditSupportEncouraged (financialInstitution guaranteeInstitution
    technologyServiceRecipient providesCreditSupport : Bool) : Bool :=
  (financialInstitution || guaranteeInstitution) && technologyServiceRecipient &&
    providesCreditSupport

theorem guaranteeInstitutionCreditEncouraged :
    creditSupportEncouraged false true true true = true := by decide

example : creditSupportEncouraged true false true true = true := by decide
example : creditSupportEncouraged false true false true = false := by decide
```

</details>

### [太原市保护中小学教育环境办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4)

国家库快照版本 4028abcc6127779301612871e77e2ff4。

> 第二条　本办法所称教育环境，主要是指直接影响中小学生健康成长的学校、社会和家庭环境。

[第 2 条 · 教育环境定义 · 查看 Lean 形式化](太原市保护中小学教育环境办法.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育环境定义。直接影响中小学生健康成长的学校、社会和家庭环境为主要范围。 -/
inductive Context where
  | school | social | family | other
def withinMainScope (directEffect : Bool) (context : Context) : Bool :=
  directEffect && match context with
  | .school | .social | .family => true
  | .other => false
theorem directEffectRequired (context : Context) : withinMainScope false context = false := by
  cases context <;> decide
example : withinMainScope true .family = true := by decide
example : withinMainScope true .other = false := by decide
```

</details>

> 第十条　学校要重视安全环境建设，建立安全教育制度，制定安全防范措施。

[第 10 条 · 学校安全教育制度 · 查看 Lean 形式化](太原市保护中小学教育环境办法.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校安全教育制度。学校应建立安全教育制度。 -/
def safetyEducationDutyMet (school hasSystem : Bool) : Bool := !school || hasSystem
theorem schoolWithoutSystemFailsDuty : safetyEducationDutyMet true false = false := by decide
example : safetyEducationDutyMet true true = true := by decide
example : safetyEducationDutyMet true false = false := by decide
```

</details>

> 第十二条　禁止在校园内摆摊设点，从事以师生为消费对象的盈利性活动。

[第 12 条 · 校内经营活动 · 查看 Lean 形式化](太原市保护中小学教育环境办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校内经营活动。校园内设摊且以师生为消费对象的盈利活动落入本条禁止范围 -/
def campusStallProhibited (onCampus stall targetsSchoolCommunity forProfit : Bool) : Bool :=
  onCampus && stall && targetsSchoolCommunity && forProfit

theorem nonprofitStallOutsideProhibition (onCampus stall targetsSchoolCommunity : Bool) :
    campusStallProhibited onCampus stall targetsSchoolCommunity false = false := by
  simp [campusStallProhibited]

example : campusStallProhibited true true true true = true := by decide
example : campusStallProhibited true true false true = false := by decide
```

</details>

> 第十六条　营业性的电子游戏机、台球、歌舞厅、卡拉ＯＫ厅及其他中小学生和未成年人不宜进入的场所，均应当在显著位置设立禁止中小学生入内的标志，并采取有效措施禁止中小学生进入。

[第 16 条 · 营业场所义务 · 查看 Lean 形式化](太原市保护中小学教育环境办法.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营业场所义务。所列场所须在显著位置设禁止中小学生入内的标志，并有效禁止其进入。 -/
def admissionDutyMet (covered conspicuousSign effectiveRestriction : Bool) : Bool :=
  !covered || (conspicuousSign && effectiveRestriction)
theorem signAloneInsufficient : admissionDutyMet true true false = false := by decide
example : admissionDutyMet true true true = true := by decide
example : admissionDutyMet true false true = false := by decide
```

</details>

> 第十七条　交通主管部门要在临街学校的街道上设置禁止机动车鸣号标志。

[第 17 条 · 临街学校道路禁鸣标志 · 查看 Lean 形式化](太原市保护中小学教育环境办法.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临街学校道路禁鸣标志。交通主管部门在临街学校的街道设置禁止机动车鸣号标志。 -/
def hornSignDutyMet (streetFrontSchool posted : Bool) : Bool := !streetFrontSchool || posted
theorem schoolStreetRequiresSign : hornSignDutyMet true false = false := by decide
example : hornSignDutyMet true true = true := by decide
example : hornSignDutyMet true false = false := by decide
```

</details>

> 第二十条　任何单位或者个人不得侵占、挤占学校校舍和场地，不得任意将学校的校舍场地改作他用，个别确实需要改变用途的，需经主管的教育行政部门报同级人民政府批准。

[第 20 条 · 校舍和场地改变用途的例外 · 查看 Lean 形式化](太原市保护中小学教育环境办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校舍和场地改变用途的例外。确需改变用途的个别情形由主管教育行政部门报同级人民政府批准 -/
def schoolUseChangeException
    (individualNecessity educationAuthorityReferral peerGovernmentApproval : Bool) : Bool :=
  individualNecessity && educationAuthorityReferral && peerGovernmentApproval

theorem referralAloneInsufficient (individualNecessity : Bool) :
    schoolUseChangeException individualNecessity true false = false := by
  simp [schoolUseChangeException]

example : schoolUseChangeException true true true = true := by decide
example : schoolUseChangeException true false true = false := by decide
```

</details>

> 第二十三条　在学校附近不允许从事有严重污染和噪音的生产经营活动。

[第 23 条 · 校旁生产经营限制 · 查看 Lean 形式化](太原市保护中小学教育环境办法.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校旁生产经营限制。禁止在学校附近从事有严重污染和噪音的生产经营活动。 -/
def businessBarred (nearSchool business seriousPollution noise : Bool) : Bool :=
  nearSchool && business && seriousPollution && noise
theorem outsideSchoolVicinity (business seriousPollution noise : Bool) :
    businessBarred false business seriousPollution noise = false := by rfl
example : businessBarred true true true true = true := by decide
example : businessBarred false true true true = false := by decide
```

</details>

### [太原市公园条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592)

索引公布日 2016-02-02，施行日 2016-02-02。

> 第二十一条　公园内水、电、燃气等管线应当隐蔽设置，不得影响公园景观及树木生长，不得危及游人人身及财产安全。
> 已建成公园不符合前款要求的，应当进行改建。

[第 21 条 · 已建成公园的管线改建 · 查看 Lean 形式化](太原市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建成公园的管线改建。将影响景观或树木、未隐蔽设置或危及游人人身或财产安全视作不符合要求 -/
def needsPipelineRetrofit (built concealed harmsLandscape harmsTrees threatensVisitors : Bool) : Bool :=
  built && (!concealed || harmsLandscape || harmsTrees || threatensVisitors)

theorem retrofitWhenTreeGrowthAffected (concealed harmsLandscape threatensVisitors : Bool) :
    needsPipelineRetrofit true concealed harmsLandscape true threatensVisitors = true := by
  cases concealed <;> cases harmsLandscape <;> rfl

example : needsPipelineRetrofit true false false false false = true := rfl
example : needsPipelineRetrofit true true false false false = false := rfl
example : needsPipelineRetrofit false false false false false = false := rfl
```

</details>

> 第二十二条　公园内引进游乐和商业服务项目，应当采取公开招投标的形式。

[第 22 条 · 公园项目引进方式 · 查看 Lean 形式化](太原市公园条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园项目引进方式。把公园内引进的游乐和商业服务项目列入公开招投标要求 -/
def meetsOpenTenderRequirement (inPark introduced amusement commercial openTender : Bool) : Bool :=
  !(inPark && introduced && (amusement || commercial)) || openTender

theorem commercialProjectWithoutOpenTender (amusement : Bool) :
    meetsOpenTenderRequirement true true amusement true false = false := by
  cases amusement <;> rfl

example : meetsOpenTenderRequirement true true true false false = false := rfl
example : meetsOpenTenderRequirement true true false true true = true := rfl
example : meetsOpenTenderRequirement false true true true false = true := rfl
```

</details>

### [太原市兰村泉域水资源保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第二条　兰村泉域水资源保护区范围：
> 东边界：太原市与阳泉市、晋中市行政区划边界。
> 南边界：从王封村起向东经三给村、杨家峪村、孟家井村至张家河村。
> 西边界：沿柳林河与狮子河分水岭向南至王封村。
> 北边界：太原市与忻州市行政区划边界。

[第 2 条 · 保护区边界 · 查看 Lean 形式化](太原市兰村泉域水资源保护条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区边界。四个方向分别依法定行政区划线、村落经过顺序和分水岭确定。 -/
inductive Direction where
  | east | south | west | north
def boundaryMarkers : Direction → List String
  | .east => ["太原市与阳泉市、晋中市行政区划边界"]
  | .south => ["王封村", "三给村", "杨家峪村", "孟家井村", "张家河村"]
  | .west => ["柳林河与狮子河分水岭", "王封村"]
  | .north => ["太原市与忻州市行政区划边界"]
theorem southBoundaryEndpoints :
    (boundaryMarkers .south).head? = some "王封村" ∧
    (boundaryMarkers .south).getLast? = some "张家河村" := by decide
example : "王封村" ∈ boundaryMarkers .west := by decide
example : "王封村" ∉ boundaryMarkers .north := by decide
```

</details>

> 第七条　兰村泉域水资源保护区按照水文地质特征和水资源保护的要求，划分为一级保护区、二级保护区、三级保护区，实行分级保护与管理。
> 在兰村泉域水资源保护区范围内，应当搞好水土保持、植树造林、涵养水源工作。
> 在兰村泉域水资源保护区内，省人民政府划定的兰村、枣沟、三给地垒和西张城市饮用水水源地，按照国家、省的饮用水水源保护区的有关规定实施保护。

[第 7 条 · 指定城市饮用水水源地的保护 · 查看 Lean 形式化](太原市兰村泉域水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定城市饮用水水源地的保护。建模四处列名水源地在保护区内且经省政府划定时适用饮用水水源保护规定的条件 -/
inductive WaterSource where
  | lancun | zaogou | sangeidilei | xizhang | other
  deriving DecidableEq

def specialSourceProtection (site : WaterSource) (inZone provinceDesignated : Bool) : Bool :=
  inZone && provinceDesignated && decide (site ≠ .other)

theorem namedSourceOutsideZone (site : WaterSource) (designated : Bool) :
    specialSourceProtection site false designated = false := rfl

example : specialSourceProtection .zaogou true true = true := by decide
example : specialSourceProtection .xizhang true false = false := by decide
example : specialSourceProtection .other true true = false := by decide
```

</details>

> 第十六条　在兰村泉域水资源保护区内进行水文地质勘探，应当持有自然资源主管部门颁发的勘查许可证，并向县（市、区）水行政主管部门备案。
> 勘探结束后，除须留作长期监测和科学实验的钻孔外，其他钻孔应当限期封闭。未经水行政主管部门批准，任何单位或者个人，不得将勘探孔变更为水源井。

[第 16 条 · 区内水文地质勘探的前置手续 · 查看 Lean 形式化](太原市兰村泉域水资源保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区内水文地质勘探的前置手续。把自然资源主管部门颁发勘查许可证和向县级水行政主管部门备案作为并列要求 -/
def explorationPrerequisites (resourceAuthorityPermit countyWaterAuthorityFiling : Bool) :
    Bool :=
  resourceAuthorityPermit && countyWaterAuthorityFiling

theorem permitWithoutFiling : explorationPrerequisites true false = false := rfl

example : explorationPrerequisites true true = true := by decide
example : explorationPrerequisites false true = false := by decide
```

</details>

### [太原市关于集会游行示威的若干规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608)

国家库快照版本 4028abcc612777930161287832ad3608。

> 第二条　本市集会、游行、示威的主管机关是集会、游行、示威举行地的区公安分局，县（市）公安局。游行、示威路线经过两个以上区（县、市）的，主管机关是市公安局。

[第 2 条 · 主管机关 · 查看 Lean 形式化](太原市关于集会游行示威的若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管机关。按活动种类和路线跨越的行政区数量区分市局与举行地主管机关 -/
inductive Event where
  | assembly | march | demonstration

def cityAuthority (event : Event) (districts : Nat) : Bool :=
  match event with
  | .assembly => false
  | .march | .demonstration => decide (2 ≤ districts)

theorem cityAuthorityOfCrossDistrictRoute (event : Event) (districts : Nat)
    (kind : event = .march ∨ event = .demonstration) (count : 2 ≤ districts) :
    cityAuthority event districts = true := by
  rcases kind with h | h <;> subst event <;> simp [cityAuthority, count]

example : cityAuthority .march 2 = true := by decide
example : cityAuthority .demonstration 1 = false := by decide
example : cityAuthority .assembly 2 = false := by decide
```

</details>

> 第五条　举行集会、游行、示威，其负责人须持本人居民身份证或者其他能证明身份的有效证件，在举行集会、游行、示威的五日前，直接向主管机关办理申请事宜。
> 以口头、信件、电报、电话提出申请的，主管机关不予受理。

[第 5 条 · 申请手续 · 查看 Lean 形式化](太原市关于集会游行示威的若干规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请手续。负责人本人持有效身份证明并于举行五日前直接向主管机关申请 -/
def applicationRequirements (responsiblePerson validId direct : Bool)
    (daysBefore : Nat) : Bool :=
  responsiblePerson && validId && direct && decide (5 ≤ daysBefore)

theorem directApplicationMeetsRequirements (daysBefore : Nat) (h : 5 ≤ daysBefore) :
    applicationRequirements true true true daysBefore = true := by
  simp [applicationRequirements, h]

example : applicationRequirements true true true 5 = true := by decide
example : applicationRequirements true true true 4 = false := by decide
example : applicationRequirements true true false 7 = false := by decide
```

</details>

### [太原市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31)

索引公布日 2019-09-30，施行日 2019-11-01。

> 第十条　犬只实行免疫制度。
> 养犬人应当将饲养的犬只送依法设立的动物诊疗机构进行狂犬病等疫病免疫，取得犬只免疫证明。
> 养犬人应当自犬只免疫有效期届满的三十日前，再次对犬只进行免疫。

[第 10 条 · 行政证明与复免期限 · 查看 Lean 形式化](太原市养犬管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政证明与复免期限。犬只免疫由依法设立的机构实施并取得证明，须在有效期满三十日前再次免疫。 -/
def animalCertificate10 (lawfulInstitution proofObtained : Bool) : Bool := lawfulInstitution && proofObtained
def timelyRenewal10 (daysBeforeExpiry : Nat) : Bool := decide (30 ≤ daysBeforeExpiry)
theorem dogRenewalBoundary10 : timelyRenewal10 30 = true := by decide
example : timelyRenewal10 31 = true := by decide
example : timelyRenewal10 29 = false := by decide
example : animalCertificate10 true false = false := rfl
```

</details>

> 第十八条　在重点管理区域内养犬，每户限养一只。

[第 18 条 · 全文 · 查看 Lean 形式化](太原市养犬管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。重点管理区每户最多一只。 -/
def householdDogLimit18 (keyArea : Bool) (count : Nat) : Bool := !keyArea || decide (count ≤ 1)
theorem dogCountBoundary18 : householdDogLimit18 true 1 = true := by decide
example : householdDogLimit18 false 2 = true := by decide
example : householdDogLimit18 true 2 = false := by decide
```

</details>

> 第二十条　在重点管理区域内，携带犬只出户应当遵守下列规定：
> （一）由完全民事行为能力人携带；
> （二）为犬只束牵引带，牵引带长度不得超过1.2米；
> （三）主动避让行人尤其是老年人、残疾人、孕妇和儿童;
> （四）即时清除犬只排泄的粪便；
> （五）制止犬只吠叫和攻击行为；
> （六）携带犬只乘坐电梯的，应当避开乘坐电梯的高峰期；
> （七）法律法规规定的其他情形。

[第 20 条 · 重点管理区域内携犬出户的前两项要求 · 查看 Lean 形式化](太原市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区域内携犬出户的前两项要求。携带人须具有完全民事行为能力，犬只须束牵引带且带长不超过120厘米。 -/
def carrierAndLeash (fullCapacity leashed : Bool) (lengthCm : Nat) : Bool :=
  fullCapacity && leashed && decide (lengthCm ≤ 120)

theorem carrierAndLeashRequirements (capacity leashed : Bool) (cm : Nat) :
    carrierAndLeash capacity leashed cm = true ↔
      capacity = true ∧ leashed = true ∧ cm ≤ 120 := by
  simp [carrierAndLeash, Bool.and_eq_true, and_assoc]

example : carrierAndLeash true true 120 = true := by decide
example : carrierAndLeash true true 121 = false := by decide
example : carrierAndLeash true false 100 = false := by decide
```

</details>

> 第二十七条　重点管理区域内犬只生育幼犬的，养犬人应当在幼犬出生后三个月内，将超过限养数量的犬只转让他人饲养或者交由公安机关犬只留检机构收留。

[第 27 条 · 重点管理区域内出生幼犬后超出限养数量的犬只 · 查看 Lean 形式化](太原市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区域内出生幼犬后超出限养数量的犬只。养犬人须在出生后三个月内转让超额犬只给他人饲养，或者送交公安机关犬只留检机构收留。 -/
def excessDogDisposition (withinThreeMonths transferred acceptedByHoldingFacility : Bool) : Bool :=
  withinThreeMonths && (transferred || acceptedByHoldingFacility)

theorem excessDogDispositionRequirements (timely transferred held : Bool) :
    excessDogDisposition timely transferred held = true ↔
      timely = true ∧ (transferred = true ∨ held = true) := by
  simp [excessDogDisposition, Bool.and_eq_true, Bool.or_eq_true]

example : excessDogDisposition true true false = true := by decide
example : excessDogDisposition true false true = true := by decide
example : excessDogDisposition false true false = false := by decide
example : excessDogDisposition true false false = false := by decide
```

</details>

> 第三十五条　举办大型犬只展览、比赛、表演等活动的，犬只应当经农业农村部门检疫合格后，在活动举办的二十日前依法到举办地的公安机关办理安全许可手续。

[第 35 条 · 全文 · 查看 Lean 形式化](太原市养犬管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。大型犬展等须检疫合格，并在举办二十日前向举办地公安机关办理许可。 -/
def permitFilingComplies35 (largeEvent quarantinePassed venuePolice : Bool) (daysAhead : Nat) : Bool :=
  largeEvent && quarantinePassed && venuePolice && decide (20 ≤ daysAhead)
theorem dogEventPermitBoundary35 : permitFilingComplies35 true true true 20 = true := by decide
example : permitFilingComplies35 true true true 21 = true := by decide
example : permitFilingComplies35 true true true 19 = false := by decide
```

</details>

> 第四十二条　农业农村部门负责犬只的免疫、诊疗、规模养殖等监督管理，做好疫情监测工作。

[第 42 条 · 主管职责 · 查看 Lean 形式化](太原市养犬管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管职责。农业农村部门承担犬只免疫、诊疗、规模养殖监管及疫情监测。 -/
def animalDepartmentOversight42 (agricultureDepartment dogImmunization animalDiagnosis scaledBreeding epidemicMonitoring : Bool) : Bool := agricultureDepartment && (dogImmunization || animalDiagnosis || scaledBreeding || epidemicMonitoring)
theorem animalDepartmentOversight42Positive : animalDepartmentOversight42 true false false false true = true := rfl
example : animalDepartmentOversight42 true false false false true = true := rfl
example : animalDepartmentOversight42 false false false false true = false := rfl
```

</details>

> 第四十三条　卫生健康部门负责人用狂犬疫苗的供应和防疫注射，预防狂犬病等疾病宣传教育，人患狂犬病诊治以及疫情监测等监督管理。

[第 43 条 · 主管职责 · 查看 Lean 形式化](太原市养犬管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管职责。卫生健康部门承担人用防疫相关监管、宣传教育及疫情监测。 -/
def healthDepartmentOversight43 (healthDepartment vaccineSupply diseaseEducation humanDiagnosisOversight monitoring : Bool) : Bool := healthDepartment && (vaccineSupply || diseaseEducation || humanDiagnosisOversight || monitoring)
theorem healthDepartmentOversight43Positive : healthDepartmentOversight43 true false true false false = true := rfl
example : healthDepartmentOversight43 true false true false false = true := rfl
example : healthDepartmentOversight43 false false true false false = false := rfl
```

</details>

> 第五十八条　违反本条例规定，未将犬只尸体送至指定的无害化处理场所处理或者进入市场交易的犬只未取得动物防疫合格证明的，由农业农村部门依照《中华人民共和国动物防疫法》的有关规定处罚。

[第 58 条 · 执法职责 · 查看 Lean 形式化](太原市养犬管理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法职责。未送指定场所处置或无合格证明进入市场交易，由农业农村部门依法处罚。 -/
def dogEnforcement58 (agricultureDepartment missingDesignatedDelivery petMarketWithoutProof statutoryAnimalEpidemicBasis : Bool) : Bool := agricultureDepartment && (missingDesignatedDelivery || petMarketWithoutProof) && statutoryAnimalEpidemicBasis
theorem dogEnforcement58Positive : dogEnforcement58 true false true true = true := rfl
example : dogEnforcement58 true false true true = true := rfl
example : dogEnforcement58 false false true true = false := rfl
```

</details>

### [太原市养老机构条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07)

施行日 2017-03-02。

> 第二十四条　举办养老机构应当按照有关规定，办理相关登记手续：
> （一）非营利性养老机构，经批准设置为事业单位的，向事业单位登记管理机关办理登记手续；符合民办非企业单位登记条件的，向民政部门办理登记手续。
> （二）营利性养老机构，向工商行政管理部门办理登记注册后，取得许可方可经营。

[第 24 条 · 营利性养老机构经营的登记和许可条件 · 查看 Lean 形式化](太原市养老机构条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营利性养老机构经营的登记和许可条件。营利性养老机构须向工商行政管理部门办理登记注册，取得许可后方可经营 -/
def forProfitOperationConditions (businessRegistration licenseObtained : Bool) : Bool :=
  businessRegistration && licenseObtained

theorem forProfitOperationRequiresRegistrationAndLicense
    (businessRegistration licenseObtained : Bool)
    (h : forProfitOperationConditions businessRegistration licenseObtained = true) :
    businessRegistration = true ∧ licenseObtained = true := by
  cases businessRegistration <;> cases licenseObtained <;> simp_all [forProfitOperationConditions]

example : forProfitOperationConditions true true = true := rfl
example : forProfitOperationConditions true false = false := rfl
example : forProfitOperationConditions false true = false := rfl
```

</details>

> 第二十七条　对非营利性养老机构建设全额免征行政事业性收费，对营利性养老机构建设减半征收行政事业性收费。

[第 27 条 · 全文 · 查看 Lean 形式化](太原市养老机构条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。非营利养老机构建设全额免行政事业性收费，营利性养老机构建设减半。 -/
def constructionFee27 (nonprofit : Bool) (ordinaryFee : Nat) : Nat :=
  if nonprofit then 0 else ordinaryFee / 2
theorem eldercareConstructionFee27 : constructionFee27 false 100 = 50 := by decide
example : constructionFee27 true 100 = 0 := rfl
example : constructionFee27 false 100 ≠ 0 := by decide
```

</details>

> 第五十一条　政府举办的保障性养老机构收费标准实行政府定价或者政府指导价；其他养老机构自主确定收费标准。
> 养老机构配套设置的医疗机构开展医疗服务，执行医疗服务价格管理的有关规定。
> 养老机构应当将收费项目、收费标准等内容在收费场所显著位置进行公示，建有门户网站的同时在网站进行公示，接受社会监督。公示内容包括养老机构基本设施与条件、服务内容与等级、收费项目与标准等事项。

[第 51 条 · 养老机构收费信息公示地点 · 查看 Lean 形式化](太原市养老机构条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老机构收费信息公示地点。收费场所显著位置应公示，有门户网站的还应在网站公示 -/
def feeDisclosureLocations (postedProminently hasPortal postedOnPortal : Bool) : Bool :=
  postedProminently && (!hasPortal || postedOnPortal)

theorem feeDisclosureRequiresPremisesAndExistingPortal
    (postedProminently hasPortal postedOnPortal : Bool)
    (h : feeDisclosureLocations postedProminently hasPortal postedOnPortal = true) :
    postedProminently = true ∧ (hasPortal = true → postedOnPortal = true) := by
  cases postedProminently <;> cases hasPortal <;> cases postedOnPortal <;>
    simp_all [feeDisclosureLocations]

example : feeDisclosureLocations true false false = true := rfl
example : feeDisclosureLocations true true true = true := rfl
example : feeDisclosureLocations true true false = false := rfl
example : feeDisclosureLocations false true true = false := rfl
```

</details>

### [太原市农业资源综合管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369)

国家库快照版本 4028abcc6127779301612812e0585369。

> 第二条　凡在本市行政区域内从事与农业资源开发、利用、保护和管理以及相关活动的单位和个人，必须遵守本条例。
> 本条例所称农业资源，是指与种植业、林业、畜牧业、渔业生产相关的土地、水、气候、生物等自然资源。

[第 2 条 · 行政区域与活动范围 · 查看 Lean 形式化](太原市农业资源综合管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政区域与活动范围。本市行政区域内从事农业资源开发、利用、保护、管理或相关活动的单位及个人适用本条例 -/
inductive ResourceActivity where
  | development | use | protection | management | related | other

def coveredActivity (inCity : Bool) (activity : ResourceActivity) : Bool :=
  inCity && match activity with
  | .development | .use | .protection | .management | .related => true
  | .other => false

theorem outsideCityNotCovered (activity : ResourceActivity) :
    coveredActivity false activity = false := by
  rfl

example : coveredActivity true .related = true := by decide
example : coveredActivity true .other = false := by decide
example : coveredActivity false .protection = false := by decide
```

</details>

> 第三条　农业资源综合管理与保护，坚持因地适宜、统筹规划，开发与保护并重的原则。在城市规划区内，农业资源开发利用规划应符合城市总体规划要求。

[第 3 条 · 城市规划区内农业资源开发利用规划 · 查看 Lean 形式化](太原市农业资源综合管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市规划区内农业资源开发利用规划。在城市规划区内，农业资源开发利用规划应符合城市总体规划 -/
def meetsUrbanPlanClause (inUrbanPlanningArea resourceDevelopmentUsePlan conforms : Bool) :
    Bool :=
  !(inUrbanPlanningArea && resourceDevelopmentUsePlan) || conforms

theorem urbanResourcePlanRequiresConformity (conforms : Bool) :
    meetsUrbanPlanClause true true conforms = conforms := by
  cases conforms <;> decide

example : meetsUrbanPlanClause true true true = true := by decide
example : meetsUrbanPlanClause true true false = false := by decide
example : meetsUrbanPlanClause false true false = true := by decide
```

</details>

### [太原市农村自建房管理服务条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61)

索引公布日 2022-01-17，施行日 2022-05-01。

> 第十四条　村民一户只能拥有一处宅基地。新申请宅基地面积每户不得超过省规定的面积。

[第 14 条 · 宅基地数量和新申请面积 · 查看 Lean 形式化](太原市农村自建房管理服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宅基地数量和新申请面积。村民一户最多拥有一处宅基地，新申请面积上限采用省规定的数值 -/
def homesteadLimits (held requested provincialLimit : Nat) : Prop :=
  held ≤ 1 ∧ requested ≤ provincialLimit

theorem homesteadLimits_iff (held requested provincialLimit : Nat) :
    homesteadLimits held requested provincialLimit ↔
      held ≤ 1 ∧ requested ≤ provincialLimit := by
  rfl

example : homesteadLimits 1 100 100 := by
  unfold homesteadLimits
  decide

example : ¬ homesteadLimits 2 100 100 := by
  unfold homesteadLimits
  decide

example : ¬ homesteadLimits 1 101 100 := by
  unfold homesteadLimits
  decide
```

</details>

> 第二十条　经批准用地建房的建房人，应当在开工前向乡（镇）人民政府申请划定宅基地用地范围，乡（镇）人民政府进行开工查验，实地确定建房位置。

[第 20 条 · 开工前申请划定用地范围 · 查看 Lean 形式化](太原市农村自建房管理服务条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开工前申请划定用地范围。已获用地建房批准的建房人，应在开工前向乡镇人民政府申请划定宅基地用地范围 -/
def preconstructionApplication (approved beforeStart toTownship : Bool) : Prop :=
  approved = true → beforeStart = true ∧ toTownship = true

theorem preconstructionApplication_iff (beforeStart toTownship : Bool) :
    preconstructionApplication true beforeStart toTownship ↔
      beforeStart = true ∧ toTownship = true := by
  simp [preconstructionApplication]

example : preconstructionApplication true true true := by
  unfold preconstructionApplication
  decide

example : ¬ preconstructionApplication true false true := by
  unfold preconstructionApplication
  decide

example : ¬ preconstructionApplication true true false := by
  unfold preconstructionApplication
  decide
```

</details>

### [太原市农民专业合作社条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6)

施行日 2011-05-01。

> 第三条　农民专业合作社是在农村家庭承包经营基础上，同类农产品的生产经营者或者同类农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。

[第 3 条 · 全文 · 查看 Lean 形式化](太原市农民专业合作社条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。农民合作社以家庭承包经营为基础，同类主体自愿联合、民主管理、互助经营。 -/
def cooperativeDefinition3 (familyContracting similarProducts similarFarmServices voluntary democratic mutualAid : Bool) : Bool := familyContracting && (similarProducts || similarFarmServices) && voluntary && democratic && mutualAid
theorem cooperativeDefinition3Positive : cooperativeDefinition3 true false true true true true = true := rfl
example : cooperativeDefinition3 true false true true true true = true := rfl
example : cooperativeDefinition3 true false true true false true = false := rfl
```

</details>

> 第十一条　农民专业合作社成员入社不设最低出资额限制。以非货币财产出资的，不需要提供验资证明。
> 农民在土地承包期内未改变土地用途的，可以用其土地承包经营权的预期收益作价出资加入农民专业合作社，或者设立相应的土地流转合作社。以土地承包经营权出资的，出资年限不得超过土地承包期剩余年限。

[第 11 条 · 土地承包经营权出资 · 查看 Lean 形式化](太原市农民专业合作社条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地承包经营权出资。以土地承包经营权预期收益作价时，土地用途须保持不变，出资年限不得超过承包期剩余年限。 -/
def landContributionConditions (withinContract unchangedUse : Bool)
    (contributionYears remainingYears : Nat) : Prop :=
  withinContract = true ∧ unchangedUse = true ∧ contributionYears ≤ remainingYears

theorem landContributionAtRemainingTerm (years : Nat) :
    landContributionConditions true true years years :=
  ⟨rfl, rfl, Nat.le_refl _⟩

example : landContributionConditions true true 4 4 := by
  unfold landContributionConditions
  decide

example : ¬ landContributionConditions true true 5 4 := by
  unfold landContributionConditions
  decide

example : ¬ landContributionConditions true false 3 4 := by
  unfold landContributionConditions
  decide
```

</details>

> 第十二条　农民专业合作社的成员主体为农民。农民专业合作社应当有五名以上成员，其中农民至少应当占成员总数的百分之八十。
> 农民专业合作社成员资格条件不受地域限制。农民可以跨区域加入农民专业合作社，也可以加入多个农民专业合作社。
> 鼓励公民以及从事与农民专业合作社业务直接有关的生产经营活动的企业、事业单位或者社会团体依法参办农民专业合作社。

[第 12 条 · 合作社成员人数和农民成员比例 · 查看 Lean 形式化](太原市农民专业合作社条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合作社成员人数和农民成员比例。成员至少五名，其中农民至少占成员总数的百分之八十。 -/
def memberComposition (members farmers : Nat) : Prop :=
  5 ≤ members ∧ farmers ≤ members ∧ 4 * members ≤ 5 * farmers

theorem memberCompositionAtExactShare (members farmers : Nat)
    (enoughMembers : 5 ≤ members) (validCount : farmers ≤ members)
    (exactShare : 4 * members = 5 * farmers) :
    memberComposition members farmers :=
  ⟨enoughMembers, validCount, Nat.le_of_eq exactShare⟩

example : memberComposition 5 4 := by
  unfold memberComposition
  decide

example : ¬ memberComposition 5 3 := by
  unfold memberComposition
  decide

example : ¬ memberComposition 4 4 := by
  unfold memberComposition
  decide
```

</details>

### [太原市动物和动物产品检疫条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd)

索引公布日 2025-04-02，施行日 2025-05-01。

> 第六条　市、县（市、区）人民政府应当对在动物、动物产品检疫工作中做出突出成绩和贡献的单位、个人，以及提供动物、动物产品检疫重大违法案件线索或者证据的举报人，按照国家有关规定给予表彰和奖励。

[第 6 条 · 表彰奖励对象 · 查看 Lean 形式化](太原市动物和动物产品检疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励对象。单位或个人在检疫工作中做出突出成绩和贡献，或者举报人提供重大违法案件的线索或证据时，属于按国家有关规定予以表彰奖励的对象 -/
def recognitionEligible (unitOrIndividual outstandingPerformance outstandingContribution
    reporter majorCase clue evidence : Bool) : Bool :=
  (unitOrIndividual && outstandingPerformance && outstandingContribution) ||
    (reporter && majorCase && (clue || evidence))

theorem recognitionEligible_iff
    (unitOrIndividual outstandingPerformance outstandingContribution reporter majorCase clue evidence : Bool) :
    recognitionEligible unitOrIndividual outstandingPerformance outstandingContribution
      reporter majorCase clue evidence = true ↔
      (unitOrIndividual = true ∧ outstandingPerformance = true ∧ outstandingContribution = true) ∨
      (reporter = true ∧ majorCase = true ∧ (clue = true ∨ evidence = true)) := by
  simp [recognitionEligible, and_assoc]

example : recognitionEligible false false false true true false true = true := by decide
example : recognitionEligible true true false true false true true = false := by decide
```

</details>

> 第八条　市、县（市、区）人民政府农业农村主管部门应当加强动物检疫申报点的建设，制定动物检疫申报点建设计划，经本级人民政府批准后实施。
> 乡（镇）人民政府、街道办事处按照动物检疫申报点建设计划，做好相关工作。

[第 8 条 · 申报点建设计划审批 · 查看 Lean 形式化](太原市动物和动物产品检疫条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申报点建设计划审批。市县农业农村主管部门制定的建设计划须经本级人民政府批准后实施 -/
def implementationPrerequisites (planPrepared approvedBySameLevelGovernment : Bool) : Bool :=
  planPrepared && approvedBySameLevelGovernment

theorem implementationPrerequisites_iff (prepared approved : Bool) :
    implementationPrerequisites prepared approved = true ↔
      prepared = true ∧ approved = true := by
  simp [implementationPrerequisites]

example : implementationPrerequisites true true = true := by decide
example : implementationPrerequisites true false = false := by decide
```

</details>

> 第十条　动物检疫申报点应当建立申报检疫档案，真实完整记录申报检疫情况。

[第 10 条 · 全文 · 查看 Lean 形式化](太原市动物和动物产品检疫条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。检疫申报点建档并真实完整记录。 -/
def quarantineStationRecords10 (quarantineApplicationStation recordsKept truthful complete : Bool) : Bool := quarantineApplicationStation && recordsKept && truthful && complete
theorem quarantineStationRecords10Positive : quarantineStationRecords10 true true true true = true := rfl
example : quarantineStationRecords10 true true true true = true := rfl
example : quarantineStationRecords10 true true true false = false := rfl
```

</details>

> 第十二条　申报检疫的，应当提交检疫申报单以及国家、省规定的其他材料，并对申报材料的真实性负责。
> 申报检疫采取在申报点填报或者通过传真、电子数据交换等方式申报。

[第 12 条 · 全文 · 查看 Lean 形式化](太原市动物和动物产品检疫条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。检疫申报须交表及其他法定材料，对真实性负责。 -/
def quarantineSubmission12 (quarantineApplicant applicationForm otherRequiredMaterials truthfulness : Bool) : Bool := quarantineApplicant && applicationForm && otherRequiredMaterials && truthfulness
theorem quarantineSubmission12Positive : quarantineSubmission12 true true true true = true := rfl
example : quarantineSubmission12 true true true true = true := rfl
example : quarantineSubmission12 true true true false = false := rfl
```

</details>

> 第十四条　出售或者运输的动物、动物产品，经所在地市、县（市、区）动物卫生监督机构的官方兽医检疫合格后，方可离开产地。

[第 14 条 · 全文 · 查看 Lean 形式化](太原市动物和动物产品检疫条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。出售运输的动物动物产品须所在地机构官方兽医检疫合格才离开产地。 -/
def originRelease14 (animalOrAnimalProduct soldOrTransported officialLocalVeterinarian passedQuarantine : Bool) : Bool := (animalOrAnimalProduct && soldOrTransported) && officialLocalVeterinarian && passedQuarantine
theorem originRelease14Positive : originRelease14 true true true true = true := rfl
example : originRelease14 true true true true = true := rfl
example : originRelease14 true true false true = false := rfl
```

</details>

> 第十五条　出售或者运输的动物，经检疫符合下列条件的，出具动物检疫合格证明：
> （一）来自非封锁区及未发生相关动物疫情的饲养场（户）；
> （二）来自符合风险分级管理有关规定的饲养场（户）；
> （三）申报材料符合检疫规程规定；
> （四）畜禽标识符合规定；
> （五）按照规定已进行强制免疫，并在有效保护期内；
> （六）临床检查健康；
> （七）需要进行实验室疫病检测的，检测结果合格。
> 出售、运输的种用动物精液、卵、胚胎、种蛋，经检疫其种用动物饲养场符合第一款第一项规定，申报材料符合第一款第三项规定，供体动物符合第一款第四项、第五项、第六项、第七项规定的，出具动物检疫合格证明。
> 出售、运输的生皮、原毛、绒、血液、角等产品，经检疫其饲养场（户）符合第一款第一项规定，申报材料符合第一款第三项规定，供体动物符合第一款第四项、第五项、第六项、第七项规定，且按规定消毒合格的，出具动物检疫合格证明。

[第 15 条 · 第一款证明资格 · 查看 Lean 形式化](太原市动物和动物产品检疫条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款证明资格。出售运输动物符合来源、材料、标识、免疫保护期及法定合格条件后出具证明。 -/
def animalQuarantineCertificate15 (soldOrTransportedAnimal authorizedOrigin riskTierCompliance validDocuments markingCompliance legalImmunizationProof clinicalClearance laboratoryTestRequired laboratoryTestPassed : Bool) : Bool := soldOrTransportedAnimal && authorizedOrigin && riskTierCompliance && validDocuments && markingCompliance && legalImmunizationProof && clinicalClearance && (!laboratoryTestRequired || laboratoryTestPassed)
theorem animalQuarantineCertificate15Positive : animalQuarantineCertificate15 true true true true true true true false false = true := rfl
example : animalQuarantineCertificate15 true true true true true true true false false = true := rfl
example : animalQuarantineCertificate15 true true true true true true true true false = false := rfl
example : animalQuarantineCertificate15 true true true true true true true true true = true := rfl
example : animalQuarantineCertificate15 true true true false true true true false false = false := rfl
```

</details>

> 第十七条　官方兽医应当做好产地检疫记录档案，详细登记货主姓名、地址、检疫申报时间、检疫时间、检疫地点、检疫动物种类、数量及用途、检疫处理、检疫证明编号等，并由货主签名。

[第 17 条 · 全文 · 查看 Lean 形式化](太原市动物和动物产品检疫条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。官方兽医记录产地检疫法定信息并由货主签名。 -/
def quarantineRecordSignature17 (officialVeterinarian originRecord statutoryRecordFields ownerSignature : Bool) : Bool := officialVeterinarian && originRecord && statutoryRecordFields && ownerSignature
theorem quarantineRecordSignature17Positive : quarantineRecordSignature17 true true true true = true := rfl
example : quarantineRecordSignature17 true true true true = true := rfl
example : quarantineRecordSignature17 true true true false = false := rfl
```

</details>

> 第十八条　经航空、铁路、道路运出产地的动物、动物产品，托运人托运时应当提供动物卫生监督机构出具的动物检疫合格证明。没有动物检疫合格证明的，承运人不得承运。

[第 18 条 · 全文 · 查看 Lean 形式化](太原市动物和动物产品检疫条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。动物及产品航空铁路公路托运须提供检疫证，否则禁止承运。 -/
def carrierQuarantineCondition18 (air rail road animalOrAnimalProduct quarantineCertificate : Bool) : Bool := (air || rail || road) && animalOrAnimalProduct && quarantineCertificate
theorem carrierQuarantineCondition18Positive : carrierQuarantineCondition18 false false true true true = true := rfl
example : carrierQuarantineCondition18 false false true true true = true := rfl
example : carrierQuarantineCondition18 false false true true false = false := rfl
```

</details>

> 第二十一条　进入屠宰加工场所的动物应当附有动物检疫合格证明，并佩戴畜禽标识。

[第 21 条 · 全文 · 查看 Lean 形式化](太原市动物和动物产品检疫条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。入屠宰加工场所须动物检疫证明及畜禽标识。 -/
def slaughterEntryDocuments21 (animalsEnterSlaughterSite animalQuarantineCertificate livestockMarking : Bool) : Bool := animalsEnterSlaughterSite && animalQuarantineCertificate && livestockMarking
theorem slaughterEntryDocuments21Positive : slaughterEntryDocuments21 true true true = true := rfl
example : slaughterEntryDocuments21 true true true = true := rfl
example : slaughterEntryDocuments21 true true false = false := rfl
```

</details>

> 第二十二条　屠宰加工场所应当执行动物入场查验登记、待宰巡查等制度，查验动物检疫合格证明和畜禽标识，开展动物疫病、违禁药品、非法添加物、肉品水分等检测，并接受驻场官方兽医监督。

[第 22 条 · 行政检查和监督 · 查看 Lean 形式化](太原市动物和动物产品检疫条例.lean#L141)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政检查和监督。加工场执行入场查验、证牌核对并接受官方兽医监督。 -/
def slaughterDocumentation22 (slaughterFacility entryVerificationRecords certificateAndMarkChecked acceptsOfficialOversight : Bool) : Bool := slaughterFacility && entryVerificationRecords && certificateAndMarkChecked && acceptsOfficialOversight
theorem slaughterDocumentation22Positive : slaughterDocumentation22 true true true true = true := rfl
example : slaughterDocumentation22 true true true true = true := rfl
example : slaughterDocumentation22 true true true false = false := rfl
```

</details>

> 第三十七条　官方兽医实施动物、动物产品检疫工作时，应当持有官方兽医证，并对检疫结果负责。

[第 37 条 · 全文 · 查看 Lean 形式化](太原市动物和动物产品检疫条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。官方兽医检疫须持证对结果负责。 -/
def veterinarianCredentials37 (officialVeterinarian conductsQuarantine credentialHeld responsibleForOutcome : Bool) : Bool := officialVeterinarian && conductsQuarantine && credentialHeld && responsibleForOutcome
theorem veterinarianCredentials37Positive : veterinarianCredentials37 true true true true = true := rfl
example : veterinarianCredentials37 true true true true = true := rfl
example : veterinarianCredentials37 true true false true = false := rfl
```

</details>

### [太原市区（市）人民代表大会常务委员会街道工作委员会工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405)

国家库快照版本 4028abcc612777930161281375755405。

> 第六条　街道工作委员会负责人列席区（市）人民代表大会常务委员会会议。

[第 6 条 · 全文 · 查看 Lean 形式化](太原市区（市）人民代表大会常务委员会街道工作委员会工作条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。街道工委负责人列席区市人大常委会会议。 -/
def streetCommitteeAttendance6 (streetWorkingCommitteeHead districtOrCityRnpcStandingCommitteeMeeting : Bool) : Bool := streetWorkingCommitteeHead && districtOrCityRnpcStandingCommitteeMeeting
theorem streetCommitteeAttendance6Positive : streetCommitteeAttendance6 true true = true := rfl
example : streetCommitteeAttendance6 true true = true := rfl
example : streetCommitteeAttendance6 true false = false := rfl
```

</details>

> 第七条　街道工作委员会举行会议时，根据工作需要，可以通知街道办事处、区（市）人民政府所属部门派驻街道的工作机构及有关单位负责人列席；也可以邀请辖区内的区（市）人民代表大会代表列席。

[第 7 条 · 街道工作委员会会议列席 · 查看 Lean 形式化](太原市区（市）人民代表大会常务委员会街道工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道工作委员会会议列席。街道工作委员会举行会议时，可以按工作需要通知有关负责人列席，也可以邀请辖区内区（市）人大代表列席 -/
inductive MeetingAttendee where
  | subdistrictOfficeHead
  | stationedGovernmentOfficeHead
  | relatedUnitHead
  | districtOrCityDeputy (withinArea : Bool)

def eligibleForAttendance (holdingMeeting workNeedsAttendance : Bool)
    (attendee : MeetingAttendee) : Bool :=
  holdingMeeting && (match attendee with
    | .districtOrCityDeputy withinArea => withinArea
    | .subdistrictOfficeHead | .stationedGovernmentOfficeHead | .relatedUnitHead =>
      workNeedsAttendance)

theorem outsideAreaDeputyIneligible (holdingMeeting workNeedsAttendance : Bool) :
    eligibleForAttendance holdingMeeting workNeedsAttendance (.districtOrCityDeputy false) =
      false := by
  cases holdingMeeting <;> rfl

example : eligibleForAttendance true true .subdistrictOfficeHead = true := rfl
example : eligibleForAttendance true false .relatedUnitHead = false := rfl
example : eligibleForAttendance true true (.districtOrCityDeputy true) = true := rfl
example : eligibleForAttendance false true (.districtOrCityDeputy true) = false := rfl
```

</details>

### [太原市医疗急救服务条例](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6)

索引公布日 2020-12-01，施行日 2021-01-01。

> 第三十四条　急救中心（站）、急救网络医院不得擅自停业、终止提供医疗急救服务工作。
> 急救中心（站）、急救网络医院因故停业、终止提供医疗急救服务工作的，除不可抗力外，应当至少于停业、终止前两个月向卫生健康主管部门报告，卫生健康主管部门接到报告后，应当采取必要措施确保该区域内的医疗急救服务工作不受影响。

[第 34 条 · 停业或终止的事前报告 · 查看 Lean 形式化](太原市医疗急救服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停业或终止的事前报告。覆盖受条例约束的机构，存在不可抗力时免于本款事前报告时限 -/
def reportTimingMet (interruptsService forceMajeure submitted : Bool) (monthsAhead : Nat) : Bool :=
  !interruptsService || forceMajeure || (submitted && decide (2 ≤ monthsAhead))

theorem twoMonthsSufficeForReport : reportTimingMet true false true 2 = true := by decide

example : reportTimingMet true false true 1 = false := by decide
example : reportTimingMet true true false 0 = true := by decide
example : reportTimingMet true false false 2 = false := by decide
```

</details>

> 第三十八条　任何公民、法人或者其他组织非因医疗急救需求不得擅自调用救护车，因重大活动等确需救护车进行保障的，应当向卫生健康主管部门提出申请，按照收费标准支付费用或者依据有关规定执行。

[第 38 条 · 重大活动等确需保障的行政手续 · 查看 Lean 形式化](太原市医疗急救服务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大活动等确需保障的行政手续。非急救需求且确需活动保障时，应向主管部门提出申请，并按收费标准支付或按有关规定执行 -/
def eventProcedureMet (applied paidUnderStandard followedOtherRules : Bool) : Bool :=
  applied && (paidUnderStandard || followedOtherRules)

theorem paymentAloneInsufficient (otherRules : Bool) :
    eventProcedureMet false true otherRules = false := by rfl

example : eventProcedureMet true false true = true := by decide
example : eventProcedureMet true false false = false := by decide
```

</details>

### [太原市博物馆促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d)

索引公布日 2020-08-03，施行日 2020-09-01。

> 第十九条　鼓励自然人、法人或者非法人组织通过捐赠资金、藏品、设备等方式，支持博物馆发展。
> 接受捐赠的博物馆应当出具接受捐赠凭证，定期编制受赠目录，并向社会公布。博物馆使用受赠藏品时，应当根据捐赠人的意愿标明其来源。
> 管理与服务

[第 19 条 · 受赠藏品来源标示 · 查看 Lean 形式化](太原市博物馆促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受赠藏品来源标示。博物馆使用受赠藏品时，须按捐赠人意愿标明其来源 -/
def donationSourceMarkSatisfied (usesDonatedCollection marksAsDonorWishes : Bool) : Bool :=
  !usesDonatedCollection || marksAsDonorWishes

theorem sourceMarkRequiredOnUse (marksAsDonorWishes : Bool) :
    donationSourceMarkSatisfied true marksAsDonorWishes = marksAsDonorWishes := by
  cases marksAsDonorWishes <;> rfl

example : donationSourceMarkSatisfied true true = true := by decide
example : donationSourceMarkSatisfied true false = false := by decide
example : donationSourceMarkSatisfied false false = true := by decide
```

</details>

> 第二十条　博物馆的设立、变更、终止依照《博物馆条例》办理。
> 未经依法登记的博物馆，不得以博物馆名义进行活动。

[第 20 条 · 以博物馆名义活动 · 查看 Lean 形式化](太原市博物馆促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以博物馆名义活动。未经依法登记的博物馆不得以博物馆名义进行活动 -/
def museumNameActivityProhibited (registered usesMuseumName : Bool) : Bool :=
  !registered && usesMuseumName

theorem unregisteredNamedActivityProhibited (usesMuseumName : Bool) :
    museumNameActivityProhibited false usesMuseumName = usesMuseumName := by
  cases usesMuseumName <;> rfl

example : museumNameActivityProhibited false true = true := by decide
example : museumNameActivityProhibited false false = false := by decide
example : museumNameActivityProhibited true true = false := by decide
```

</details>

### [太原市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749)

索引公布日 2023-04-10，施行日 2023-05-01。

> 第十一条　本市加强与山西中部城市群各市以及周边地区的协作，协同推进历史文化名城保护体系建设。

[第 11 条 · 全文 · 查看 Lean 形式化](太原市历史文化名城保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。与山西中部城市群及周边协作建设历史文化名城保护体系。 -/
def historicCityRegionalCooperation11 (municipalProgram centralShanxiCity neighboringRegion heritageProtectionSystem : Bool) : Bool := municipalProgram && (centralShanxiCity || neighboringRegion) && heritageProtectionSystem
theorem historicCityRegionalCooperation11Positive : historicCityRegionalCooperation11 true false true true = true := rfl
example : historicCityRegionalCooperation11 true false true true = true := rfl
example : historicCityRegionalCooperation11 true false false true = false := rfl
```

</details>

> 第十二条　历史文化名城的保护范围覆盖本市全部行政区域内的保护对象，重点保护汾河文化遗产廊道、西山历史文化带、东山历史文化带、太原府城和晋阳古城文化核心区以及历史文化名城保护规划确定的文化遗产聚集区等区域。

[第 12 条 · 重点范围 · 查看 Lean 形式化](太原市历史文化名城保护条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点范围。覆盖市域保护对象并重点保护所列廊道、文化带、古城核心及规划聚集区。 -/
def historicCityProtectionScope12 (withinCity protectedObject fenRiver westernOrEasternMountains historicCore plannedHeritageCluster : Bool) : Bool := withinCity && protectedObject && (fenRiver || westernOrEasternMountains || historicCore || plannedHeritageCluster)
theorem historicCityProtectionScope12Positive : historicCityProtectionScope12 true true false false false true = true := rfl
example : historicCityProtectionScope12 true true false false false true = true := rfl
example : historicCityProtectionScope12 false true false false false true = false := rfl
```

</details>

> 第二十九条　历史城区保护更新要严格控制建设强度，确保公共利益优先，实施下列保护要求：
> （一）优化历史城区用地功能；
> （二）控制建筑密度、容量和高度，保护和改善历史城区居民居住环境；
> （三）维持历史街巷空间尺度，不得因解决交通问题而拓宽历史街巷宽度；
> （四）改善公共服务配套设施、市政基础设施和交通设施；
> （五）优先发展公共交通，建立以公共交通为主的交通出行体系；
> （六）符合保护规划规定的其他保护要求。

[第 29 条 · 第（三）项 · 查看 Lean 形式化](太原市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）项。历史城区保护更新不得因解决交通问题而拓宽历史街巷 -/
def meetsStreetRule (widensHistoricLane addressesTraffic : Bool) : Bool :=
  !(widensHistoricLane && addressesTraffic)

theorem trafficWideningFails (widensHistoricLane : Bool) :
    meetsStreetRule widensHistoricLane true = !widensHistoricLane := by
  cases widensHistoricLane <;> rfl

example : meetsStreetRule true true = false := by decide
example : meetsStreetRule false true = true := by decide
```

</details>

> 第三十一条　在历史文化名镇、名村保护规划，传统村落保护发展规划和历史文化街区保护规划确定的核心保护范围内，拆除文物、历史建筑以外的建筑物、构筑物或者其他设施的，[应当经市人民政府确定的主管部门批准。]{.mark}

[第 31 条 · 核心保护范围内的拆除 · 查看 Lean 形式化](太原市历史文化名城保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护范围内的拆除。拆除其他建筑物、构筑物或者设施时，应当取得市人民政府确定的主管部门批准 -/
def meetsDemolitionApprovalRule
    (inCoreArea removesOtherStructure departmentApproved : Bool) : Bool :=
  !(inCoreArea && removesOtherStructure) || departmentApproved

theorem unapprovedDemolitionFails (departmentApproved : Bool) :
    meetsDemolitionApprovalRule true true departmentApproved = departmentApproved := by
  rfl

example : meetsDemolitionApprovalRule true true false = false := by decide
example : meetsDemolitionApprovalRule true true true = true := by decide
example : meetsDemolitionApprovalRule false true false = true := by decide
```

</details>

### [太原市发展新型墙体材料条例](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204)

索引公布日 2020-12-01，施行日 2020-12-01。

> 第二十条　在本市城市规划区域内,所有新建、改建、扩建的建筑工程应当按照要求保质保量使用新型墙体材料。
> 在本市城市规划区域外，属于政府投资和补贴的建筑工程应当按照要求保质保量使用新型墙体材料。
> 在本市城市规划区域外，非政府投资和补贴的建筑工程提倡使用新型墙体材料，逐步减少使用粘土砖。

[第 20 条 · 建筑工程使用新型墙体材料 · 查看 Lean 形式化](太原市发展新型墙体材料条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑工程使用新型墙体材料。规划区域内新改扩建工程须按要求使用，区域外政府投资或补贴工程须按要求使用 -/
def wallMaterialsRequired (inside newOrAlteredOrExpanded governmentFunded governmentSubsidized : Bool) : Bool :=
  if inside then newOrAlteredOrExpanded else governmentFunded || governmentSubsidized

theorem wallMaterialsOutsideIff (funded subsidized : Bool) :
    wallMaterialsRequired false false funded subsidized = true ↔
      funded = true ∨ subsidized = true := by
  cases funded <;> cases subsidized <;> decide

example : wallMaterialsRequired true true false false = true := by decide
example : wallMaterialsRequired false true false true = true := by decide
example : wallMaterialsRequired false true false false = false := by decide
```

</details>

> 第二十三条　在本市城市规划区域内因保护文物或者其他特殊情况需要使用粘土砖的，应当经市新型墙体材料行政主管部门批准。
> [第四章 服务与管理]{.mark}

[第 23 条 · 规划区域内特殊情形使用粘土砖 · 查看 Lean 形式化](太原市发展新型墙体材料条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划区域内特殊情形使用粘土砖。保护文物或其他特殊情况确需使用粘土砖时应经市主管部门批准 -/
def clayBrickApprovalRequired (inside needsClayBricks heritage otherSpecial : Bool) : Bool :=
  inside && needsClayBricks && (heritage || otherSpecial)

theorem heritageNeedRequiresApproval (otherSpecial : Bool) :
    clayBrickApprovalRequired true true true otherSpecial = true := by
  rfl

example : clayBrickApprovalRequired true true false true = true := by decide
example : clayBrickApprovalRequired true false true false = false := by decide
example : clayBrickApprovalRequired false true true true = false := by decide
```

</details>

### [太原市古树名木保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2)

施行日 2014-05-01。

> 第三条　本条例所称古树，是指树龄在一百年以上的树木；名木，是指树种稀有或者具有重要历史、文化、科学研究价值和特殊纪念意义的树木。
> 古树名木属于珍贵树木。

[第 3 条 · 古树树龄认定 · 查看 Lean 形式化](太原市古树名木保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树树龄认定。树龄达到一百年的树木属于古树 -/
def isAncient (age : Nat) : Bool := decide (100 ≤ age)

theorem ancientAtThreshold (age : Nat) (h : 100 ≤ age) :
    isAncient age = true := by simp [isAncient, h]

example : isAncient 100 = true := by decide
example : isAncient 99 = false := by decide
```

</details>

> 第八条　古树名木实行分级保护。树龄在一千年以上的，实行特级保护；三百年以上不足一千年的，实行一级保护；一百年以上不足三百年的，实行二级保护。名木实行一级保护。

[第 8 条 · 按树龄确定保护等级 · 查看 Lean 形式化](太原市古树名木保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按树龄确定保护等级。一千年以上为特级，三百年以上不足一千年为一级，一百年以上不足三百年为二级 -/
inductive ProtectionGrade where
  | special | first | second
  deriving DecidableEq

def gradeByAge (age : Nat) : Option ProtectionGrade :=
  if 1000 ≤ age then some .special
  else if 300 ≤ age then some .first
  else if 100 ≤ age then some .second else none

theorem firstGradeFromAge (age : Nat) (lower : 300 ≤ age) (upper : age < 1000) :
    gradeByAge age = some .first := by
  simp [gradeByAge, Nat.not_le.mpr upper, lower]

example : gradeByAge 300 = some .first := by decide
example : gradeByAge 1000 ≠ some .first := by decide
example : gradeByAge 299 = some .second := by decide
```

</details>

### [太原市商业网点管理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611)

国家库快照版本 4028abcc612777930161287841ba3611。

> 第七条　商业网点发展规划的内容包括：发展目标、发展规模、发展重点、地区布局、行业结构和规模结构等。
> 商业网点建设计划的内容包括：网点的建设性质、行业性质、投资规模、资金来源等。

[第 7 条 · 规划计划内容 · 查看 Lean 形式化](太原市商业网点管理办法.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划计划内容。发展规划须含目标规模重点及布局结构，建设计划须明确性质、投资与资金来源。 -/
def commercialOutletPlan7 (developmentPlan goalsScalePriorities layoutAndStructures : Bool) : Bool := developmentPlan && goalsScalePriorities && layoutAndStructures
theorem commercialOutletPlan7Positive : commercialOutletPlan7 true true true = true := rfl
example : commercialOutletPlan7 true true true = true := rfl
example : commercialOutletPlan7 true true false = false := rfl
```

</details>

> 第八条　新建工矿区、住宅小区、车站、旅游点和成片改造旧城区，应当将商业网点同时规划、同时设计、同时施工、同时交付使用。
> 新建、改建住宅小区，应当按建筑总面积的百分之五至七规划配套商业网点，建设单位应按规划组织实施。

[第 8 条 · 住宅小区商业网点配套比例 · 查看 Lean 形式化](太原市商业网点管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区商业网点配套比例。按建筑总面积的百分之五至七规划 -/
def residentialAreaCompliant (total retail : Nat) : Prop :=
  0 < total ∧ 5 * total ≤ 100 * retail ∧ 100 * retail ≤ 7 * total

theorem residentialAreaBounds {total retail : Nat}
    (h : residentialAreaCompliant total retail) :
    5 * total ≤ 100 * retail ∧ 100 * retail ≤ 7 * total := h.2

example : residentialAreaCompliant 1000 50 := by
  unfold residentialAreaCompliant
  decide
example : residentialAreaCompliant 1000 70 := by
  unfold residentialAreaCompliant
  decide
example : ¬ residentialAreaCompliant 1000 71 := by
  unfold residentialAreaCompliant
  decide
```

</details>

> 第十五条　市、县（市、区）商业网点主管部门管理的商业用房，必须用于设置商业网点，不得擅自改做它用，需要改变使用性质的，应当报经市、县（市、区）人民政府批准。

[第 15 条 · 主管部门管理的商业用房变更用途 · 查看 Lean 形式化](太原市商业网点管理办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门管理的商业用房变更用途。需要变更用途时须由有权的市、县（市、区）人民政府批准 -/
def useChangeMeetsApprovalRule (managed changesUse governmentApproved : Bool) : Bool :=
  !(managed && changesUse) || governmentApproved

theorem changeRequiresGovernmentApproval :
    useChangeMeetsApprovalRule true true false = false := rfl

example : useChangeMeetsApprovalRule true true true = true := rfl
example : useChangeMeetsApprovalRule true false false = true := rfl
```

</details>

### [太原市城乡建设档案管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14)

索引公布日 2025-09-30，施行日 2025-09-30。

> 第二十条　城乡建设档案管理机构对馆藏的重要珍贵档案应当用复制件代替原件提供利用。载有档案馆签章标识的档案复制件，具有与档案原件同等的效力。

[第 20 条 · 馆藏重要珍贵档案的利用及复制件效力 · 查看 Lean 形式化](太原市城乡建设档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 馆藏重要珍贵档案的利用及复制件效力。重要珍贵馆藏档案应以复制件提供利用，载有馆签章标识的复制件与原件效力相同 -/
def substituteRequired (importantPreciousHolding : Bool) : Bool :=
  importantPreciousHolding

def copyHasOriginalEffect (copy bearsArchiveSeal : Bool) : Bool :=
  copy && bearsArchiveSeal

def qualifyingSubstitute (importantPreciousHolding copy bearsArchiveSeal : Bool) : Bool :=
  (substituteRequired importantPreciousHolding && copy) &&
    copyHasOriginalEffect copy bearsArchiveSeal

theorem bothCopyConditions (holding copy marked : Bool) :
    qualifyingSubstitute holding copy marked = true ↔
      holding = true ∧ copy = true ∧ marked = true := by
  cases holding <;> cases copy <;> cases marked <;> decide

example : qualifyingSubstitute true true true = true := rfl
example : qualifyingSubstitute true true false = false := rfl
```

</details>

> 第二十九条　违反本条例规定，未报送测绘成果或者报送的测绘成果资料不真实，造成地下建筑物、构筑物、管线被损坏的，应当依法承担责任。

[第 29 条 · 违法报送并造成地下设施损坏的责任 · 查看 Lean 形式化](太原市城乡建设档案管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法报送并造成地下设施损坏的责任。未报送或报送不实，且相应行为造成所列地下设施损坏的，应依法承担责任 -/
def reportingLiability (submitted truthful causedCoveredDamage : Bool) : Bool :=
  (!submitted || !truthful) && causedCoveredDamage

theorem submittedRequiresFalseAndDamage (truthful causedDamage : Bool) :
    reportingLiability true truthful causedDamage = true ↔
      truthful = false ∧ causedDamage = true := by
  cases truthful <;> cases causedDamage <;> decide

example : reportingLiability false true true = true := rfl
example : reportingLiability true false false = false := rfl
```

</details>

### [太原市城乡环境卫生设施管理条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5)

索引公布日 2020-04-02，施行日 2020-05-01。

> 第十二条　城乡环境卫生收集设施应当满足生活垃圾的分类收集要求，生活垃圾分类收集方式应当与分类处置方式相适应。
> 城乡环境卫生收集设施位置应当相对固定，方便居民生活。

[第 12 条 · 城乡环境卫生收集设施 · 查看 Lean 形式化](太原市城乡环境卫生设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡环境卫生收集设施。分开核验分类收集要求、收集与处置方式的相适性、位置相对固定及居民便利四项条件 -/
def collectionRequirements (supportsSorting compatibleMethods stableSite convenientForResidents : Bool) : Bool :=
  supportsSorting && compatibleMethods && stableSite && convenientForResidents

theorem collectionFailsIfMethodsMismatch (supportsSorting stableSite convenientForResidents : Bool) :
    collectionRequirements supportsSorting false stableSite convenientForResidents = false := by
  cases supportsSorting <;> rfl

example : collectionRequirements true true true true = true := rfl
example : collectionRequirements true true true false = false := rfl
```

</details>

> 第十三条　城乡环境卫生转运设施应当布局在交通运输方便的场所，满足收集、分类、转运作业要求。

[第 13 条 · 城乡环境卫生转运设施 · 查看 Lean 形式化](太原市城乡环境卫生设施管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡环境卫生转运设施。交通便利性与收集、分类、转运三类作业能力须同时满足 -/
def transferRequirements (transportConvenient supportsCollection supportsSorting supportsTransfer : Bool) : Bool :=
  transportConvenient && supportsCollection && supportsSorting && supportsTransfer

theorem transferFailsWithoutSorting (supportsTransfer : Bool) :
    transferRequirements true true false supportsTransfer = false := rfl

example : transferRequirements true true true true = true := rfl
example : transferRequirements false true true true = false := rfl
```

</details>

### [太原市城乡社区治理促进条例](https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856)

索引公布日 2021-04-13，施行日 2021-07-01。

> 第二十四条　市、县（市、区）人民政府及其部门应当采取措施减轻居（村）民委员会工作负担，严格落实不应由基层群众性自治组织出具证明事项清单，对居（村）民委员会提出的本社区的意见建议，应当及时办理，不得转交居（村）民委员会办理。

[第 24 条 · 本社区意见建议办理 · 查看 Lean 形式化](太原市城乡社区治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本社区意见建议办理。市、县（市、区）人民政府及其部门应当及时办理居（村）民委员会提出的本社区意见建议，不得转交该委员会办理 -/
def communitySuggestionCompliant
    (coveredAuthority committeeSubmitted ownCommunity timely transferredToCommittee : Bool) : Bool :=
  !(coveredAuthority && committeeSubmitted && ownCommunity) ||
    (timely && !transferredToCommittee)

theorem timelyTransferStillFails :
    communitySuggestionCompliant true true true true true = false := by decide

example : communitySuggestionCompliant true true true true false = true := by decide
example : communitySuggestionCompliant true true true false false = false := by decide
```

</details>

> 第二十五条　县（市、区）人民政府及其有关部门应当指导建立由城乡社区党组织、居（村）民委员会牵头，居民参与的议事协商机制，引导居（村）民委员会开展灵活多样的协商活动。对涉及城乡社区公共利益的重大决策事项、关乎居民群众切身利益的实际困难问题以及矛盾纠纷等，一般由城乡社区协商解决。\
> 鼓励城乡社区居民积极参与需求表达、协商议事、问题解决，集聚群众力量化解矛盾纠纷。

[第 25 条 · 社区议事协商机制 · 查看 Lean 形式化](太原市城乡社区治理促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区议事协商机制。县（市、区）人民政府及其有关部门应当指导建立由城乡社区党组织和居（村）民委员会牵头、居民参与的机制，并引导委员会开展协商活动 -/
def consultationMechanismCompliant
    (partyOrganizationLeads committeeLeads residentsParticipate guidesActivities : Bool) : Bool :=
  partyOrganizationLeads && committeeLeads && residentsParticipate && guidesActivities

theorem missingResidentParticipation :
    consultationMechanismCompliant true true false true = false := by decide

example : consultationMechanismCompliant true true true true = true := by decide
example : consultationMechanismCompliant true false true true = false := by decide
```

</details>

### [太原市城市供水管理办法](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc)

索引公布日 2025-09-30，施行日 2025-09-30。

> 第十三条　城市供水工程建设资金以国家投资为主，并鼓励社会、企业和外商参与投资。

[第 13 条 · 全文 · 查看 Lean 形式化](太原市城市供水管理办法.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。城市供水工程以国家投资为主，鼓励社会、企业和外商参与。 -/
def urbanWaterProjectFunding13 (urbanWaterProject stateInvestmentPrimary socialFunds businessFunds foreignFunds : Bool) : Bool := urbanWaterProject && stateInvestmentPrimary && (socialFunds || businessFunds || foreignFunds)
theorem urbanWaterProjectFunding13Positive : urbanWaterProjectFunding13 true true false false true = true := rfl
example : urbanWaterProjectFunding13 true true false false true = true := rfl
example : urbanWaterProjectFunding13 true false false false true = false := rfl
```

</details>

> 第二十七条　居民用水应当抄表到户，计量收费。新建居民住宅应当在住宅单元的公共部位分户安装计量水表。
> 现有居民供水通过改造逐步实行水表出户、抄表到户。

[第 27 条 · 新建居民住宅的分户计量 · 查看 Lean 形式化](太原市城市供水管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建居民住宅的分户计量。应在住宅单元公共部位分户安装计量水表。 -/
def newResidenceMetering (publicUnitArea individualMeters : Bool) : Bool :=
  publicUnitArea && individualMeters

theorem newResidenceMetering_iff (publicUnitArea individualMeters : Bool) :
    newResidenceMetering publicUnitArea individualMeters = true ↔
      publicUnitArea = true ∧ individualMeters = true := by
  cases publicUnitArea <;> cases individualMeters <;> decide

example : newResidenceMetering true true = true := by decide
example : newResidenceMetering true false = false := by decide
example : newResidenceMetering false true = false := by decide
```

</details>

> 第三十二条　二次供水设施外围三米内不得有污水管道，四米内不得有化粪池，十米内不得有渗水厕所、污水渗水坑、垃圾堆放点等污染源。

[第 32 条 · 二次供水设施外围明确列举的污染源 · 查看 Lean 形式化](太原市城市供水管理办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水设施外围明确列举的污染源。以整厘米表示距离，分别检查污水管道、化粪池、渗水厕所、污水渗水坑和垃圾堆放点，按三米、四米、十米内不得存在处理。 -/
def waterSourceSpacing (sewer septic toilet pit waste : Nat) : Prop :=
  300 < sewer ∧ 400 < septic ∧ 1000 < toilet ∧ 1000 < pit ∧ 1000 < waste

theorem waterSourceSpacing_iff (sewer septic toilet pit waste : Nat)
    (hs : 300 < sewer) (ht : 400 < septic) :
    waterSourceSpacing sewer septic toilet pit waste ↔
      1000 < toilet ∧ 1000 < pit ∧ 1000 < waste := by
  constructor
  · intro h
    exact h.2.2
  · intro h
    exact ⟨hs, ht, h⟩

example : waterSourceSpacing 301 401 1001 1001 1001 := by
  unfold waterSourceSpacing
  decide

example : ¬ waterSourceSpacing 301 401 1001 1000 1001 := by
  unfold waterSourceSpacing
  decide
```

</details>

> 第三十九条　在城市水源输水管道及其附属设施垂直面及两侧五十米内，城市配水管道及其附属设施垂直面及两侧各五米内，禁止爆破、挖坑取土、堆放垃圾、物料，修建建（构）筑物及其他危害供水设施安全的行为。

[第 39 条 · 法定距离及禁令 · 查看 Lean 形式化](太原市城市供水管理办法.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定距离及禁令。水源输水设施两侧50米、配水设施两侧5米内禁止列举危害行为。 -/
def waterSafetyActivityBar39 (sourceTransfer listedHazard : Bool) (distance : Nat) : Bool :=
  listedHazard && decide (distance ≤ if sourceTransfer then 50 else 5)
theorem waterTransferLimit39 : waterSafetyActivityBar39 true true 50 = true := by decide
example : waterSafetyActivityBar39 false true 5 = true := by decide
example : waterSafetyActivityBar39 false true 6 = false := by decide
example : waterSafetyActivityBar39 true false 20 = false := by decide
```

</details>

### [太原市城市供热管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef)

施行日 2009-05-01。

> 第二十七条　因下列情况之一，室内温度达不到规定标准的，由热用户承担责任：
> （一）室内供热设施不能正常使用的；
> （二）人为造成门窗等保温设施不保温的；
> （三）擅自改变房屋结构或者室内供热设施的；
> （四）擅自在供热设施上安装使用热交换器、散热器、取水装置的；
> （五）室内装修或者其他设施严重遮挡散热器，影响供热效果的；
> （六）其他由热用户自身原因造成室内温度达不到规定标准的。
> 因上述原因给其他热用户造成损失的，由责任人负责赔偿。

[第 27 条 · 第二款 · 查看 Lean 形式化](太原市城市供热管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。第一款所列原因给其他热用户造成损失时，由责任人负责赔偿 -/
def compensationRequired (listedCause lossToOtherUsers : Bool) : Bool :=
  listedCause && lossToOtherUsers

theorem compensationWhenOtherUsersSufferLoss :
    compensationRequired true true = true := by decide

example : compensationRequired true false = false := by decide
example : compensationRequired false true = false := by decide
```

</details>

> 第四十三条　违反本条例规定，擅自建设供热工程的，由供热行政主管部门会同有关部门，责令停止建设，并处以工程总造价的百分之三以上百分之五以下的罚款。

[第 43 条 · 罚款额度 · 查看 Lean 形式化](太原市城市供热管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款额度。对擅自建设供热工程，罚款上下界为工程总造价的百分之三及百分之五，均含本数 -/
def fineWithinRange (cost fine : Nat) : Prop :=
  3 * cost ≤ 100 * fine ∧ 100 * fine ≤ 5 * cost

theorem fineAcceptsBothEndpoints (units : Nat) :
    fineWithinRange (100 * units) (3 * units) ∧
    fineWithinRange (100 * units) (5 * units) := by
  unfold fineWithinRange
  omega

example : fineWithinRange 1000 40 := by unfold fineWithinRange; decide
example : ¬ fineWithinRange 1000 29 := by unfold fineWithinRange; decide
example : ¬ fineWithinRange 1000 51 := by unfold fineWithinRange; decide
```

</details>

### [太原市城市地下管网条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03)

施行日 2016-05-01。

> 第二十三条　新建、改建、扩建道路需要迁移、改建地下管线的，道路建设单位应当通知有关地下管线产权单位或者管理单位，告知迁移或者改建的设计要求，由地下管线产权单位或者管理单位负责迁移或者改建，并与道路工程同步施工建设。迁移或者改建地下管线所需费用由道路建设单位给予补偿。
> 新建、改建、扩建道路施工过程中，因场地条件或者地下空间占用等原因，需要变动地下管线平面位置、标高和规格的，应当按照原审批程序办理变更手续后，方可组织施工。

[第 23 条 · 道路工程迁改补偿 · 查看 Lean 形式化](太原市城市地下管网条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路工程迁改补偿。抽取道路新建、改建或扩建时确需迁改的补偿责任 -/
inductive RoadProjectKind where
  | newConstruction | reconstruction | expansion | other

def owesRelocationCompensation : RoadProjectKind → Bool → Bool
  | .newConstruction, needsRelocation
  | .reconstruction, needsRelocation
  | .expansion, needsRelocation => needsRelocation
  | .other, _ => false

theorem roadProjectOwesRelocationCompensation (kind : RoadProjectKind)
    (covered : kind ≠ .other) :
    owesRelocationCompensation kind true = true := by
  cases kind <;> simp_all [owesRelocationCompensation]

example : owesRelocationCompensation .expansion true = true := by decide
example : owesRelocationCompensation .expansion false = false := by decide
example : owesRelocationCompensation .other true = false := by decide
```

</details>

> 第五十五条　地下管网建设单位、产权单位或者管理单位向市城乡建设档案管理机构移交的工程档案应当真实、准确、完整。

[第 55 条 · 移交工程档案的质量 · 查看 Lean 形式化](太原市城市地下管网条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移交工程档案的质量。以真实、准确及完整三项条件判断移交的工程档案是否符合本条 -/
def compliantArchive (authentic accurate complete : Bool) : Bool :=
  authentic && accurate && complete

theorem incompleteArchiveFails (authentic accurate : Bool) :
    compliantArchive authentic accurate false = false := by
  simp [compliantArchive]

example : compliantArchive true true true = true := by decide
example : compliantArchive true true false = false := by decide
```

</details>

### [太原市城市房地产交易管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b)

施行日 2011-05-01。

> 第八条　下列房地产不得转让：
> （一）未依法登记领取权属证书的；
> （二）权属不明或者有争议的；
> （三）预售商品房未取得商品房预售许可证的；
> （四）共有房地产未经其他共有人书面同意的；
> （五）已办理房屋他项权利登记，未经他项权利人同意的；
> （六）依法裁定、决定查封或者以其他形式限制房地产权利的；
> （七）法律、行政法规规定不得转让的其他情形。

[第 8 条 · 第八条各项转让限制 · 查看 Lean 形式化](太原市城市房地产交易管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条各项转让限制。任一列举情形出现即触发转让禁止，其他法律和行政法规规定的禁止情形也作为输入 -/
def transferBarred (lacksCertificate uncertainTitle unlicensedPresale missingWrittenConsent
    missingRegisteredRightHolderConsent restrictedByDecision otherStatutoryBar : Bool) : Bool :=
  lacksCertificate || uncertainTitle || unlicensedPresale || missingWrittenConsent ||
    missingRegisteredRightHolderConsent || restrictedByDecision || otherStatutoryBar

theorem transferBarredWithoutWrittenConsent :
    transferBarred false false false true false false false = true := rfl

example : transferBarred false false false false true false false = true := rfl
example : transferBarred false false false false false false false = false := rfl
```

</details>

> 第十八条　房地产开发企业取得商品房预（销）售许可证后，方可发布商品房销售广告。
> 商品房销售广告应当载明房地产开发企业名称、商品房价格、环境、质量、交付使用日期等内容。商品房预售广告，还应当载明预售许可证文号。中介服务机构代理销售的，还应当在商品房销售广告中载明其机构名称。

[第 18 条 · 第十八条销售广告发布与列示条件 · 查看 Lean 形式化](太原市城市房地产交易管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十八条销售广告发布与列示条件。用布尔量记录开发企业许可和通用列示内容，预售另核对许可证文号，中介代理另核对机构名称 -/
def saleAdMeetsArticle18 (licensed commonDetails presale permitNumber brokered agencyName : Bool) : Bool :=
  licensed && commonDetails && (!presale || permitNumber) && (!brokered || agencyName)

theorem brokeredPresaleNeedsAgencyName :
    saleAdMeetsArticle18 true true true true true false = false := rfl

example : saleAdMeetsArticle18 true true true true true true = true := rfl
example : saleAdMeetsArticle18 true true true false false false = false := rfl
```

</details>

### [太原市城市排水管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56)

施行日 2010-05-01。

> 第三十七条　排水户应当按照许可的排水种类、总量、时限、排放口位置和数量、排放的污染物种类和浓度等排放污水。
> 重点排污工业企业和重点排水户应当将排放水量、水质检测数据定期报市城市排水主管部门。
> 需要变更排水许可内容的，排水户应当向市城市排水主管部门重新申请办理城市排水许可证。

[第 37 条 · 第三款 · 查看 Lean 形式化](太原市城市排水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。排水户需要变更许可内容时，应重新申请办理城市排水许可证 -/
def ChangeRuleMet (needsChange reapplied : Bool) : Prop :=
  needsChange = true → reapplied = true

theorem reapplication_satisfies_change_rule :
    ChangeRuleMet true true := by
  intro _
  rfl

example : ChangeRuleMet false false := by
  unfold ChangeRuleMet
  decide

example : ¬ ChangeRuleMet true false := by
  unfold ChangeRuleMet
  decide
```

</details>

> 第四十六条　违反本条例规定，建设单位有下列行为之一的，由市城市排水主管部门责令改正，处以工程合同价款2％以上4％以下的罚款；造成损失的，依法承担赔偿责任：
> （一）未组织竣工验收，擅自交付使用的；
> （二）验收不合格，擅自交付使用的;
> （三)对不合格的城市排水设施工程按照合格工程验收的。

[第 46 条 · 罚款幅度 · 查看 Lean 形式化](太原市城市排水管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款幅度。有列举行为之一时，罚款以工程合同价款为基准，幅度为百分之二至百分之四，含两端 -/
def WithinFineRange (deliveredWithoutAcceptance deliveredAfterFailedAcceptance
    acceptedDefectiveAsQualified : Bool) (ratePercent : Nat) : Prop :=
  (deliveredWithoutAcceptance = true ∨ deliveredAfterFailedAcceptance = true ∨
    acceptedDefectiveAsQualified = true) ∧ 2 ≤ ratePercent ∧ ratePercent ≤ 4

theorem lower_rate_allowed_for_any_listed_violation (a b c : Bool)
    (violation : a = true ∨ b = true ∨ c = true) :
    WithinFineRange a b c 2 := by
  exact ⟨violation, by decide, by decide⟩

example : WithinFineRange false true false 4 := by
  unfold WithinFineRange
  decide

example : ¬ WithinFineRange true false false 5 := by
  unfold WithinFineRange
  decide
```

</details>

### [太原市城市桥梁管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae)

施行日 2015-05-01。

> 第二十八条　城市桥梁垂直投影面下除水面、铁路和道路以外的空间及场地为桥下空间。
> 使用桥下空间，应当经城市桥梁行政主管部门批准。未经批准，任何单位和个人不得擅自占用桥下空间。
> 城市桥梁行政主管部门管理桥下空间，可以按照市政特许经营相关法律、法规实施。

[第 28 条 · 第一、二款 · 查看 Lean 形式化](太原市城市桥梁管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款。垂直投影下排除水面、铁路、道路，属于桥下空间的使用须经主管部门批准 -/
inductive ProjectedSurface where
  | water | railway | road | other

def isUnderBridgeSpace (inProjection : Bool) (surface : ProjectedSurface) : Bool :=
  inProjection && (match surface with
    | .other => true
    | _ => false)

def useProhibitedByArticle28 (inProjection : Bool) (surface : ProjectedSurface)
    (authorityApproved : Bool) : Bool :=
  isUnderBridgeSpace inProjection surface && !authorityApproved

theorem unapprovedUseWithinScope (surface : ProjectedSurface) :
    useProhibitedByArticle28 true surface false = true ↔
      surface = .other := by
  cases surface <;> simp [useProhibitedByArticle28, isUnderBridgeSpace]

example : useProhibitedByArticle28 true .other false = true := by decide
example : useProhibitedByArticle28 true .road false = false := by decide
example : useProhibitedByArticle28 true .other true = false := by decide
example : useProhibitedByArticle28 false .other false = false := by decide
```

</details>

> 第二十九条　在不影响安全的情况下，桥下空间可以用于停放车辆、设置道班房或者城市绿化。

[第 29 条 · 全条所列用途 · 查看 Lean 形式化](太原市城市桥梁管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条所列用途。桥下空间用于车辆停放、设置道班房或城市绿化，应以不影响安全为条件 -/
inductive UnderBridgeUse where
  | vehicleParking | roadCrewFacility | urbanGreening | other

def meetsArticle29 (affectsSafety : Bool) (use : UnderBridgeUse) : Bool :=
  !affectsSafety && (match use with
    | .vehicleParking | .roadCrewFacility | .urbanGreening => true
    | .other => false)

theorem unsafeUseFailsArticle29 (use : UnderBridgeUse) :
    meetsArticle29 true use = false := rfl

example : meetsArticle29 false .roadCrewFacility = true := by decide
example : meetsArticle29 true .vehicleParking = false := by decide
example : meetsArticle29 false .other = false := by decide
```

</details>

### [太原市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217)

索引公布日 2022-10-10，施行日 2022-10-10。

> 第七条　政府鼓励和加强绿化科学研究和成果转化，推广先进技术和材料，加强生物多样性保护。

[第 7 条 · 全文 · 查看 Lean 形式化](太原市城市绿化条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。政府支持绿化科研、成果转化、技术材料推广及生物多样性保护。 -/
def greeningSupport7 (government research resultsTransfer newTechnologyMaterials biodiversityProtection : Bool) : Bool := government && (research || resultsTransfer || newTechnologyMaterials || biodiversityProtection)
theorem greeningSupport7Positive : greeningSupport7 true false false false true = true := rfl
example : greeningSupport7 true false false false true = true := rfl
example : greeningSupport7 false false false false true = false := rfl
```

</details>

> 第十九条　工程建设项目的配套绿化工程应当与主体工程同时规划、同时设计、同时施工、同时验收。
> 绿化配套工程确因情况特殊不能与主体工程同时竣工的，经市人民政府城市绿化主管部门同意，可以推迟，但不得晚于主体工程竣工后的第一个绿化季节。

[第 19 条 · 配套绿化工程推迟竣工 · 查看 Lean 形式化](太原市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套绿化工程推迟竣工。特殊情况导致不能同时竣工且经市绿化主管部门同意时，可推迟至主体工程竣工后的第一个绿化季节以内 -/
def art19MayDelay (exceptionPreventsConcurrentCompletion cityApproval : Bool)
    (seasonAfterMainCompletion : Nat) : Bool :=
  exceptionPreventsConcurrentCompletion && cityApproval && decide (seasonAfterMainCompletion ≤ 1)

theorem lateCompletionNotPermitted (exceptionPreventsConcurrentCompletion cityApproval : Bool)
    (seasonAfterMainCompletion : Nat) (late : 1 < seasonAfterMainCompletion) :
    art19MayDelay exceptionPreventsConcurrentCompletion cityApproval seasonAfterMainCompletion = false := by
  simp [art19MayDelay, Nat.not_le_of_gt late]

example : art19MayDelay true true 1 = true := by decide
example : art19MayDelay true false 1 = false := by decide
example : art19MayDelay true true 2 = false := by decide
```

</details>

> 第二十九条　下列区域应当划定城市绿线：
> （一）现有的和规划的公园绿地、生产绿地、防护绿地、附属绿地以及其他绿地；
> （二）城市规划区内的河流、湖泊、水塘、湿地、山体等城市景观生态控制区域；
> （三）城市规划区内的风景名胜区、散生林植被规定的保护范围等；
> （四）其他对城市生态和景观产生积极作用的区域。

[第 29 条 · 城市绿线划定 · 查看 Lean 形式化](太原市城市绿化条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿线划定。现有或规划绿地、规划区内的特定景观生态控制区域及规定保护范围、其他有积极生态和景观作用区域均须划线 -/
def art29RequiresGreenLine (existingOrPlannedGreenSpace inPlanningArea ecologicalControlArea
    specifiedProtectedArea otherBeneficialArea : Bool) : Bool :=
  existingOrPlannedGreenSpace ||
    (inPlanningArea && (ecologicalControlArea || specifiedProtectedArea)) ||
    otherBeneficialArea

theorem plannedEcologicalControlAreaRequiresGreenLine
    (existingOrPlannedGreenSpace specifiedProtectedArea otherBeneficialArea : Bool) :
    art29RequiresGreenLine existingOrPlannedGreenSpace true true
      specifiedProtectedArea otherBeneficialArea = true := by
  simp [art29RequiresGreenLine]

example : art29RequiresGreenLine false true false true false = true := by decide
example : art29RequiresGreenLine false false true true false = false := by decide
example : art29RequiresGreenLine false false false false true = true := by decide
```

</details>

### [太原市城市节约用水条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37)

索引公布日 2020-12-01，施行日 2020-12-01。

> 第七条　城市用水总需求超过总供给能力时，为确保城市居民生活用水，经市人民政府批准，城市节约用水主管部门可以对部分用水单位采取限制用水和调整计划用水指标的措施。

[第 7 条 · 城市用水限制措施 · 查看 Lean 形式化](太原市城市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市用水限制措施。将总需求严格超过总供给能力、保障居民生活用水目的和市政府批准建模为主管部门对部分单位采取措施的条件 -/
def restrictionAllowed (demand supply : Nat) (protectResidents cityApproval : Bool) : Bool :=
  decide (supply < demand) && protectResidents && cityApproval

theorem restrictions_permitted {demand supply : Nat} (shortage : supply < demand) :
    restrictionAllowed demand supply true true = true := by
  simp [restrictionAllowed, shortage]

example : restrictionAllowed 101 100 true true = true := by decide
example : restrictionAllowed 100 100 true true = false := by decide
example : restrictionAllowed 101 100 true false = false := by decide
example : restrictionAllowed 101 100 false true = false := by decide
```

</details>

> 第十四条　对非居民用水实行超定额累进加价收费制度。超定额用水的，由城市节约用水主管部门定期核定。城市公共供水企业负责收取超定额加价水费。依照下列规定征收超定额用水加价水费：
> （一）超出定额用水不足百分之二十的水量部分，按现行水价加一倍征收；
> （二）超出定额用水百分之二十及以上不足百分之四十的，按现行水价加二倍征收；
> （三）超出定额用水百分之四十及以上不足百分之六十的，按照现行水价加三倍征收；
> （四）超出定额用水百分之六十及以上的，按现行水价加四倍征收。
> 对高耗能、高污染、产能严重过剩的限制类、淘汰类等行业用水实行严于前款规定的累进加价制度。

[第 14 条 · 一般非居民超定额用水的累进加价分档 · 查看 Lean 形式化](太原市城市节约用水条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般非居民超定额用水的累进加价分档。按超额水量所在档位与定额的比例确定该档加价倍数，比例用整数交叉相乘比较 -/
def surchargeAddition (quota excess : Nat) : Nat :=
  if 100 * excess < 20 * quota then 1
  else if 100 * excess < 40 * quota then 2
  else if 100 * excess < 60 * quota then 3
  else 4

theorem third_surcharge_band {quota excess : Nat}
    (lower : 40 * quota ≤ 100 * excess) (upper : 100 * excess < 60 * quota) :
    surchargeAddition quota excess = 3 := by
  have first : ¬ 100 * excess < 20 * quota := by omega
  have second : ¬ 100 * excess < 40 * quota := by omega
  simp [surchargeAddition, first, second, upper]

example : surchargeAddition 100 40 = 3 := by decide
example : surchargeAddition 100 60 ≠ 3 := by decide
```

</details>

> 第十五条　收取的超定额用水累进加价水费主要用于城市供水管网以及户表改造、完善计量设施、水质提升、用水单位节水技术改造、节水技术工艺推广等。

[第 15 条 · 全文 · 查看 Lean 形式化](太原市城市节约用水条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。收取的超定额累进水费主要用于列举管网计量水质及节水项目。 -/
def waterSurchargeUses15 (progressiveWaterCharge networkOrMeterReform meteringFacilities waterQuality conservationRetrofit conservingTechnologyPromotion : Bool) : Bool := progressiveWaterCharge && (networkOrMeterReform || meteringFacilities || waterQuality || conservationRetrofit || conservingTechnologyPromotion)
theorem waterSurchargeUses15Positive : waterSurchargeUses15 true false false false true false = true := rfl
example : waterSurchargeUses15 true false false false true false = true := rfl
example : waterSurchargeUses15 false false false false true false = false := rfl
```

</details>

### [太原市城市规划条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb)

施行日 2004-01-01。

> 第十五条　按照城市规划建成的地区，未经规划调整，不得插建、改建和扩建。

[第 15 条 · 依城市规划建成地区的建设活动 · 查看 Lean 形式化](太原市城市规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依城市规划建成地区的建设活动。在此类地区未经规划调整，不得插建、改建或扩建 -/
def plannedAreaWorkProhibited (builtAsPlanned adjusted infill remodel extend : Bool) : Bool :=
  builtAsPlanned && !adjusted && (infill || remodel || extend)

theorem unadjustedPlannedAreaAnyCoveredWork (infill remodel extend : Bool) :
    plannedAreaWorkProhibited true false infill remodel extend =
      (infill || remodel || extend) := by
  rfl

example : plannedAreaWorkProhibited true false false true false = true := by decide
example : plannedAreaWorkProhibited true true false true false = false := by decide
```

</details>

> 第三十五条　建设单位或者个人在取得建设工程规划许可证和有关批准文件后，方可按照批准内容申请办理工程招投标和施工许可手续。

[第 35 条 · 按批准内容申请工程招投标或施工许可手续的证件前提 · 查看 Lean 形式化](太原市城市规划条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按批准内容申请工程招投标或施工许可手续的证件前提。建设工程规划许可证和有关批准文件均须取得 -/
def applicationDocumentsReady (planningPermit otherApprovals : Bool) : Bool :=
  planningPermit && otherApprovals

theorem eitherDocumentAloneInsufficient :
    applicationDocumentsReady true false = false ∧
      applicationDocumentsReady false true = false := by decide

example : applicationDocumentsReady true true = true := by decide
example : applicationDocumentsReady false false = false := by decide
```

</details>

> 第四十八条　擅自改变临时建设使用性质和进行出租、转让、交换、买卖、赠与的，其建筑物、构筑物或者其他设施予以拆除。

[第 48 条 · 全文 · 查看 Lean 形式化](太原市城市规划条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。临时建设擅改使用性质并实施出租、转让、交换、买卖或赠与的，设施予以拆除。 -/
def temporaryDevelopmentRemoval48 (temporaryBuildingOrFacility unauthorizedUseChange rental transfer exchange sale gift : Bool) : Bool := temporaryBuildingOrFacility && unauthorizedUseChange && (rental || transfer || exchange || sale || gift)
theorem temporaryDevelopmentRemoval48Positive : temporaryDevelopmentRemoval48 true true false false false true false = true := rfl
example : temporaryDevelopmentRemoval48 true true false false false true false = true := rfl
example : temporaryDevelopmentRemoval48 false true false false false true false = false := rfl
```

</details>

### [太原市城市道路管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54)

国家库快照版本 4028abcc61277793016128713cad2f54。

> 第六条　城市道路的建设资金采取政府投资、国内外贷款、受益者出资及其他方式筹集。

[第 6 条 · 全文 · 查看 Lean 形式化](太原市城市道路管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。城市道路建设资金来自政府投资、国内外贷款、受益者出资及其他方式。 -/
def urbanRoadFunding6 (urbanRoadConstruction governmentInvestment domesticForeignLoans beneficiaryFunding otherMethod : Bool) : Bool := urbanRoadConstruction && (governmentInvestment || domesticForeignLoans || beneficiaryFunding || otherMethod)
theorem urbanRoadFunding6Positive : urbanRoadFunding6 true false true false false = true := rfl
example : urbanRoadFunding6 true false true false false = true := rfl
example : urbanRoadFunding6 false false true false false = false := rfl
```

</details>

> 第七条　城市道路建设与各类管线敷设应当同步规划、同步实施，有条件的应当同步建设公共管线走廊。

[第 7 条 · 城市道路建设和管线敷设 · 查看 Lean 形式化](太原市城市道路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路建设和管线敷设。应同步规划和实施，具备条件时还应同步建设公共管线走廊。 -/
def coordinatedRoadWorks (planning implementation feasible corridor : Bool) : Bool :=
  planning && implementation && (!feasible || corridor)

theorem corridorRequiredWhenFeasible :
    coordinatedRoadWorks true true true false = false := by decide

example : coordinatedRoadWorks true true false false = true := by decide
example : coordinatedRoadWorks true false true true = false := by decide
```

</details>

> 第二十一条　挖掘城市道路遇地下设施时，建设单位应当采取保护措施，不得擅自移动、损坏，并及时报告市城市道路主管部门。

[第 21 条 · 挖掘城市道路遇地下设施 · 查看 Lean 形式化](太原市城市道路管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 挖掘城市道路遇地下设施。遇地下设施时，建设单位采取保护措施，避免擅自移动或损坏，并及时报告市城市道路主管部门。 -/
def roadExcavationFacilityDuties
    (encountered protectionTaken unauthorizedMove damaged promptReport : Bool) : Bool :=
  !encountered || (protectionTaken && !unauthorizedMove && !damaged && promptReport)

theorem reportRequiredAfterFindingFacility :
    roadExcavationFacilityDuties true true false false false = false := by decide

example : roadExcavationFacilityDuties true true false false true = true := by decide
example : roadExcavationFacilityDuties true true true false true = false := by decide
```

</details>

### [太原市大数据发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8)

索引公布日 2023-12-08，施行日 2024-03-01。

> 第十二条　市人民政府统筹规划培育数据要素市场，建立市场运营体系，推进数据要素市场化配置改革，促进数据要素依法有序流动。
> 市大数据发展应用主管部门应当支持、引导自然人、法人和非法人组织参与数据要素市场建设。

[第 12 条 · 市级政府及市大数据主管部门的数据要素市场职责 · 查看 Lean 形式化](太原市大数据发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级政府及市大数据主管部门的数据要素市场职责。市政府负责市场培育及改革等事项，市大数据发展应用主管部门支持和引导法定类别参与市场建设。 -/
inductive MarketParticipant where
  | naturalPerson
  | legalPerson
  | unincorporatedOrganization

def marketParticipantDuty (supported guided : MarketParticipant → Bool)
    (participant : MarketParticipant) : Bool :=
  supported participant && guided participant

theorem marketParticipationNeedsGuidanceAlongsideSupport
    (supported guided : MarketParticipant → Bool) (participant : MarketParticipant)
    (hasSupport : supported participant = true) :
    marketParticipantDuty supported guided participant = guided participant := by
  simp [marketParticipantDuty, hasSupport]

example : marketParticipantDuty (fun _ => true) (fun _ => true) .legalPerson = true := by decide
example : marketParticipantDuty (fun _ => true) (fun _ => false) .naturalPerson = false := by decide
example : marketParticipantDuty (fun _ => false) (fun _ => true)
    .unincorporatedOrganization = false := by decide
```

</details>

> 第二十八条　自然人、法人或者非法人组织利用依法获取的数据加工形成的数据产品和服务受法律保护。
> 开展数据处理活动，应当遵守法律、法规，尊重社会公德和伦理，遵守商业道德和职业道德，诚实守信，履行数据安全保护义务，承担社会责任，不得危害国家安全、公共利益，不得损害个人、组织的合法权益。

[第 28 条 · 依法获取的数据加工形成的产品和服务 · 查看 Lean 形式化](太原市大数据发展促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法获取的数据加工形成的产品和服务。以第一款所列的主体范围、数据取得和加工形成条件表示本款的保护适用范围。 -/
def protectedDataOutput
    (listedParticipant lawfulAcquisition formedByProcessing : Bool) : Bool :=
  listedParticipant && lawfulAcquisition && formedByProcessing

theorem formedDataOutputNeedsLawfulAcquisition (lawfulAcquisition : Bool) :
    protectedDataOutput true lawfulAcquisition true = lawfulAcquisition := by
  cases lawfulAcquisition <;> decide

example : protectedDataOutput true true true = true := by decide
example : protectedDataOutput true false true = false := by decide
example : protectedDataOutput true true false = false := by decide
```

</details>

### [太原市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第三十三条　市、县（市、区）人民政府应当将重污染天气应对纳入突发事件应急管理体系，制定重污染天气应对预案，报上一级人民政府生态环境主管部门备案并公布。
> 市、县（市）人民政府应当依据重污染天气的预警等级，及时启动应急预案，根据应急需要可以采取责令有关企业停产或者限产、限制部分机动车行驶、禁止燃放烟花爆竹、停止工地土石方作业和建筑物拆除施工、停止露天烧烤、停止幼儿园和学校组织的户外活动、组织开展人工影响天气作业等应急措施。

[第 33 条 · 重污染天气预案编制、备案及公开 · 查看 Lean 形式化](太原市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气预案编制、备案及公开。按本条第一款，市和县级政府应将应对纳入突发事件应急管理体系，制定预案并报上一级政府生态环境主管部门备案，同时公布 -/
def emergencyPlanComplete (integrated prepared filedWithSuperiorAuthority published : Bool) : Bool :=
  integrated && prepared && filedWithSuperiorAuthority && published

theorem filing_without_publication_incomplete (integrated prepared filed : Bool) :
    emergencyPlanComplete integrated prepared filed false = false := by
  simp [emergencyPlanComplete]

example : emergencyPlanComplete true true true true = true := by decide
example : emergencyPlanComplete true true false true = false := by decide
```

</details>

> 第三十六条　机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。

[第 36 条 · 机动车排放检验不合格时的道路行驶 · 查看 Lean 形式化](太原市大气污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车排放检验不合格时的道路行驶。机动车驾驶人驾驶排放检验不合格的机动车上道路行驶，由公安机关交通管理部门依法予以处罚 -/
def triggersEmissionInspectionPenalty (driver operatingMotorVehicle onRoad failedInspection : Bool) : Bool :=
  driver && operatingMotorVehicle && onRoad && failedInspection

theorem failed_inspection_without_road_driving (driver operatingMotorVehicle : Bool) :
    triggersEmissionInspectionPenalty driver operatingMotorVehicle false true = false := by
  simp [triggersEmissionInspectionPenalty]

example : triggersEmissionInspectionPenalty true true true true = true := by decide
example : triggersEmissionInspectionPenalty true true true false = false := by decide
```

</details>

### [太原市天然林保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7)

国家库快照版本 4028abcc61277793016128795f6b36a7。

> 第十五条　市、县（市、区）林业行政主管部门应当定期对天然林资源消长、病虫害及火险等情况进行监测，并将监测结果报同级人民政府和上级林业行政主管部门。

[第 15 条 · 天然林资源定期监测及其结果报送 · 查看 Lean 形式化](太原市天然林保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 天然林资源定期监测及其结果报送。以资源消长、病虫害及火险三个列举事项和两个报送对象作为覆盖条件 -/
def monitoringAndReports
    (resourceChange pests fireRisk sameLevelGovernment superiorForestry : Bool) : Bool :=
  resourceChange && pests && fireRisk && sameLevelGovernment && superiorForestry

theorem missingSuperiorReportFails (resourceChange pests fireRisk sameLevelGovernment : Bool) :
    monitoringAndReports resourceChange pests fireRisk sameLevelGovernment false = false := by
  simp [monitoringAndReports]

example : monitoringAndReports true true true true true = true := by decide
example : monitoringAndReports true true true false true = false := by decide
```

</details>

> 第十九条　在天然林保护范围内，严格限制勘查、开采矿藏和各项建设工程。

[第 19 条 · 全文 · 查看 Lean 形式化](太原市天然林保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。天然林保护范围内严格限制矿产勘查开采及建设工程。 -/
def forestDevelopmentRestriction19 (withinNaturalForestProtection mineralExploration mining construction : Bool) : Bool := withinNaturalForestProtection && (mineralExploration || mining || construction)
theorem forestDevelopmentRestriction19Positive : forestDevelopmentRestriction19 true false false true = true := rfl
example : forestDevelopmentRestriction19 true false false true = true := rfl
example : forestDevelopmentRestriction19 false false false true = false := rfl
```

</details>

> 第二十六条　违反本条例第二十一条规定的，由林业行政主管部门没收非法经营的木材和违法所得，并处违法所得二倍以下的罚款。

[第 26 条 · 违反第二十一条的没收项目和罚款上限 · 查看 Lean 形式化](太原市天然林保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第二十一条的没收项目和罚款上限。没收非法经营的木材及违法所得，并对罚款施加违法所得两倍上限 -/
def meetsPenaltyRequirements (woodConfiscated proceedsConfiscated : Bool)
    (illegalProceeds fine : Nat) : Prop :=
  woodConfiscated = true ∧ proceedsConfiscated = true ∧ fine ≤ 2 * illegalProceeds

theorem fineOverTwiceFails (woodConfiscated proceedsConfiscated : Bool)
    (illegalProceeds fine : Nat) (over : 2 * illegalProceeds < fine) :
    ¬ meetsPenaltyRequirements woodConfiscated proceedsConfiscated illegalProceeds fine :=
  fun penalty => Nat.not_le_of_lt over penalty.2.2

example : meetsPenaltyRequirements true true 700 1400 := by unfold meetsPenaltyRequirements; decide
example : ¬ meetsPenaltyRequirements true true 700 1401 := by unfold meetsPenaltyRequirements; decide
```

</details>

### [太原市奖励和保护见义勇为人员条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8)

国家库快照版本 4028abcc6127779301612871ea872ff8。

> 第七条　市、县（市、区）人民政府应当根据见义勇为人员的表现和贡献,批准给予下列单项或多项奖励:
> （一）授予荣誉称号;
> （二）记功;
> （三）嘉奖;
> （四）发给奖金;
> （五）其他奖励。
> 本条（一）项所列荣誉称号由市人民政府批准授予的,享受市劳动模范待遇;由县（市、区）人民政府批准授予的,享受县（市、区）劳动模范待遇。

[第 7 条 · 荣誉称号对应的劳动模范待遇 · 查看 Lean 形式化](太原市奖励和保护见义勇为人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 荣誉称号对应的劳动模范待遇。经市级政府批准授予荣誉称号对应市劳动模范待遇，县级政府批准对应县级劳动模范待遇 -/
inductive GovernmentLevel where
  | municipal
  | county
  deriving DecidableEq

def modelWorkerBenefit (approvedBy : GovernmentLevel) (honorAwarded : Bool) :
    Option GovernmentLevel :=
  if honorAwarded then some approvedBy else none

theorem withoutHonorNoBenefit (approvedBy : GovernmentLevel) :
    modelWorkerBenefit approvedBy false = none := rfl

example : modelWorkerBenefit .municipal true = some .municipal := by decide
example : modelWorkerBenefit .county true = some .county := by decide
example : modelWorkerBenefit .municipal false ≠ some .municipal := by decide
```

</details>

> 第二十二条　见义勇为人员的合法权益依照本条例规定没有得到保护的,本人及其亲属或者所在单位、村（居）民委员会可以向市、县（市、区）人民政府或有关部门申诉。对拒不执行本条例规定的责任人,由有关部门给予行政处分;情节严重构成犯罪的,由司法机关依法追究刑事责任。

[第 22 条 · 权益未获保护时的申诉人 · 查看 Lean 形式化](太原市奖励和保护见义勇为人员条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 权益未获保护时的申诉人。权益未依条例获得保护时，本人、亲属、所在单位或村（居）民委员会可以申诉 -/
inductive Appellant where
  | person
  | relative
  | employer
  | villageCommittee
  | residentsCommittee
  | other

def mayAppeal (rightsUnprotected : Bool) (appellant : Appellant) : Bool :=
  rightsUnprotected && (match appellant with
    | .person | .relative | .employer | .villageCommittee | .residentsCommittee => true
    | .other => false)

theorem unlistedCannotAppeal (rightsUnprotected : Bool) :
    mayAppeal rightsUnprotected .other = false := by
  cases rightsUnprotected <;> decide

example : mayAppeal true .residentsCommittee = true := by decide
example : mayAppeal false .relative = false := by decide
```

</details>

### [太原市学前教育管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f)

施行日 2004-11-01。

> 第二十七条　学前教育机构的负责人除具备幼儿教师的条件外，还应当具有相应的组织管理能力。

[第 27 条 · 学前教育机构负责人任职条件 · 查看 Lean 形式化](太原市学前教育管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学前教育机构负责人任职条件。同时要求符合幼儿教师条件和具备相应组织管理能力 -/
def preschoolHeadMeetsArticleRequirements
    (meetsTeacherRequirements hasManagementAbility : Bool) : Bool :=
  meetsTeacherRequirements && hasManagementAbility

theorem managementAbilityAloneInsufficient (hasManagementAbility : Bool)
    (h : hasManagementAbility = true) :
    preschoolHeadMeetsArticleRequirements false hasManagementAbility = false := by
  simp [preschoolHeadMeetsArticleRequirements, h]

example : preschoolHeadMeetsArticleRequirements true true = true := by decide
example : preschoolHeadMeetsArticleRequirements true false = false := by decide
```

</details>

> 第三十条　学前教育机构依法向家长收取的费用必须专款专用，任何单位不得调控。

[第 30 条 · 学前教育机构依法向家长收取的费用 · 查看 Lean 形式化](太原市学前教育管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学前教育机构依法向家长收取的费用。本条对该类费用并行要求专款专用和任何单位不得调控 -/
def preschoolFeesMeetArticleRestrictions
    (usedForDesignatedPurpose reallocatedByAnyUnit : Bool) : Bool :=
  usedForDesignatedPurpose && !reallocatedByAnyUnit

theorem earmarkedUseDoesNotPermitReallocation (usedForDesignatedPurpose : Bool)
    (h : usedForDesignatedPurpose = true) :
    preschoolFeesMeetArticleRestrictions usedForDesignatedPurpose true = false := by
  simp [preschoolFeesMeetArticleRestrictions, h]

example : preschoolFeesMeetArticleRestrictions true false = true := by decide
example : preschoolFeesMeetArticleRestrictions false false = false := by decide
```

</details>

### [太原市学校安全条例](https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4)

索引公布日 2023-04-10，施行日 2023-05-01。

> 第二十九条　学校使用校车接送学生的，应当按照国家和省有关规定，建立健全[校车安全管理制度](https://baike.sogou.com/lemma/ShowInnerLink.htm?lemmaId=47029209&ss_c=ssc.citiao.link)，加强安全教育和管理，保障学生乘车安全。
> 学校租用社会车辆的，应当选择具有相应资质的服务单位，签订租赁协议或者运输合同，明确安全责任。

[第 29 条 · 第二款 · 查看 Lean 形式化](太原市学校安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。租用社会车辆时需要相应资质、租赁协议或运输合同及明确安全责任 -/
def hiredTransportRequirements (qualified rentalAgreement transportContract dutiesClear : Bool) : Bool :=
  qualified && ((rentalAgreement || transportContract) && dutiesClear)

theorem transportContractSufficesWithQualificationAndResponsibilities (rentalAgreement : Bool) :
    hiredTransportRequirements true rentalAgreement true true = true := by
  cases rentalAgreement <;> rfl

example : hiredTransportRequirements true true false true = true := by decide
example : hiredTransportRequirements true false true true = true := by decide
example : hiredTransportRequirements true true true false = false := by decide
example : hiredTransportRequirements false false true true = false := by decide
```

</details>

> 第三十八条　学校应当建立健全学生安全信息通报制度，加强学生考勤管理，发现学生未正常出勤时，应当及时告知监护人，必要时向公安机关报告。

[第 38 条 · 发现学生未正常出勤后的通报 · 查看 Lean 形式化](太原市学校安全条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现学生未正常出勤后的通报。发现未正常出勤后应及时告知监护人，必要时还需向公安机关报告 -/
def absenceNotificationMet (irregularAttendance reportNeeded timelyGuardianNotice reported : Bool) : Bool :=
  !irregularAttendance || (timelyGuardianNotice && (!reportNeeded || reported))

theorem guardianNoticeAloneInsufficientWhenReportNeeded :
    absenceNotificationMet true true true false = false := rfl

example : absenceNotificationMet true true true true = true := by decide
example : absenceNotificationMet true false true false = true := by decide
example : absenceNotificationMet true false false false = false := by decide
```

</details>

### [太原市客运出租汽车服务管理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530)

索引公布日 2021-10-08，施行日 2021-10-08。

> 第十七条　从事客运出租汽车服务的驾驶员，应当持相关资质证明材料,向市客运出租汽车管理机构提出申请，经审核并经市客运出租汽车管理机构考试合格后，核发客运出租汽车驾驶员从业资格证。不合格的不予核发，并书面通知申请人。
> 取得从业资格证的客运出租汽车驾驶员，经客运出租汽车管理机构注册后，方可从事出租汽车客运服务。

[第 17 条 · 驾驶员从业手续 · 查看 Lean 形式化](太原市客运出租汽车服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驾驶员从业手续。对本条规定的从业手续，以取得从业资格证和完成管理机构注册为条件 -/
def driverFormalitiesComplete (hasCertificate registered : Bool) : Bool :=
  hasCertificate && registered

theorem certificateAloneInsufficient :
    driverFormalitiesComplete true false = false := by decide

example : driverFormalitiesComplete true true = true := by decide
example : driverFormalitiesComplete false true = false := by decide
```

</details>

> 第二十一条　客运出租汽车应当在批准的范围内营运，不得超范围营运，不得在异地营运，但是根据乘客要求，可以将乘客送达异地或者返回。

[第 21 条 · 跨区域载客例外 · 查看 Lean 形式化](太原市客运出租汽车服务管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区域载客例外。营运限于批准范围，依乘客要求送达异地或返回属于例外 -/
def tripAllowed (withinApprovedArea passengerRequested outOfAreaDropoffOrReturn : Bool) :
    Bool :=
  withinApprovedArea || (passengerRequested && outOfAreaDropoffOrReturn)

theorem requestedTripQualifies :
    tripAllowed false true true = true := by decide

example : tripAllowed true false false = true := by decide
example : tripAllowed false false true = false := by decide
```

</details>

### [太原市崛山围山景区建设和管理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9)

施行日 2008-05-01。

> 第三条　崛山围山景区（以下简称景区），是指本市西北部多福寺、净因寺、窦大夫祠、汾河二库（柳林河）、悬泉寺等已开放的景观区域和二龙山、烈石寒泉、来龙湾等区域。景区的具体范围，由市人民政府划定。
> 多福寺、净因寺、窦大夫祠等全国重点文物保护单位的保护范围为景区的核心景观区域。

[第 3 条 · 已划定景区内的核心景观区域 · 查看 Lean 形式化](太原市崛山围山景区建设和管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已划定景区内的核心景观区域。市人民政府划定景区具体范围，条例所指全国重点文物保护单位的保护范围为核心景观区域。 -/
def coreLandscapeFor (withinScenicArea protectedSite withinProtectionBoundary : Bool) : Bool :=
  withinScenicArea && protectedSite && withinProtectionBoundary

theorem withinScenicAreaOutsideProtectionBoundary (protectedSite : Bool) :
    coreLandscapeFor true protectedSite false = false := by
  cases protectedSite <;> decide

example : coreLandscapeFor true true true = true := by decide
example : coreLandscapeFor true false true = false := by decide
```

</details>

> 第二十五条　在景区内举办集会、庙会、文化、体育等大型活动，应当依法报公安机关批准。

[第 25 条 · 景区内的大型活动 · 查看 Lean 形式化](太原市崛山围山景区建设和管理办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区内的大型活动。在景区内举办集会、庙会、文化、体育等大型活动，应当依法报公安机关批准。 -/
def eventApprovalRequired (inScenicArea large coveredType : Bool) : Bool :=
  inScenicArea && large && coveredType

theorem coveredEventRequiresBothLocationAndScale (inScenicArea large : Bool) :
    eventApprovalRequired inScenicArea large true = true ↔
      inScenicArea = true ∧ large = true := by
  cases inScenicArea <;> cases large <;> decide

example : eventApprovalRequired true true true = true := by decide
example : eventApprovalRequired true false true = false := by decide
example : eventApprovalRequired false true true = false := by decide
```

</details>

### [太原市市容和环境卫生管理办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686)

国家库快照版本 4028abcc6127779301612879251c3686。

> 第三十三条　运输流体、散装货物和垃圾的车辆，应当装载适量、密闭苫盖，不得沿途遗撒、泄露，污染路面或者形成二次扬尘。

[第 33 条 · 运输流体、散装货物或垃圾的车辆 · 查看 Lean 形式化](太原市市容和环境卫生管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输流体、散装货物或垃圾的车辆。装载适量与密闭苫盖分别是运输义务 -/
def transportDuties (covered properLoad sealed spilled leaked polluted dusty : Bool) : Bool :=
  !covered || (properLoad && sealed && !spilled && !leaked && !polluted && !dusty)

theorem uncoveredLoadFails (spilled leaked polluted dusty : Bool) :
    transportDuties true true false spilled leaked polluted dusty = false := by
  simp [transportDuties]

example : transportDuties true true true false false false false = true := by decide
example : transportDuties true true true true false false false = false := by decide
```

</details>

> 第三十七条　居民（村民）委托环境卫生专业单位承运生活垃圾的单位，应当将垃圾装袋后，按市容环境卫生行政主管部门规定的时间，投放到指定的垃圾站（桶、池）。

[第 37 条 · 条文所述委托环境卫生专业单位承运生活垃圾的投放 · 查看 Lean 形式化](太原市市容和环境卫生管理办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所述委托环境卫生专业单位承运生活垃圾的投放。生活垃圾装袋后，应在规定时间投放至指定垃圾站、桶或池 -/
def depositDuties (covered bagged prescribedTime designatedPlace : Bool) : Bool :=
  !covered || (bagged && prescribedTime && designatedPlace)

theorem depositOutsidePrescribedTimeFails (designatedPlace : Bool) :
    depositDuties true true false designatedPlace = false := by
  simp [depositDuties]

example : depositDuties true true true true = true := by decide
example : depositDuties true true true false = false := by decide
```

</details>

### [太原市户外广告设施设置管理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae)

施行日 2007-11-01。

> 第五条　第三条、第四条规定的建筑物、构筑物、场地及其空间、交通工具统称为阵地，依附阵地设置的户外广告设施统称为户外广告设施阵地，户外广告设施阵地分为经营性和非经营性。

[第 5 条 · 全文 · 查看 Lean 形式化](太原市户外广告设施设置管理办法.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。依附法定阵地设置的户外广告设施阵地分经营与非经营。 -/
def outdoorAdvertisingSite5 (statutoryBase attachedOutdoorAdvertising commercial noncommercial : Bool) : Bool := statutoryBase && attachedOutdoorAdvertising && (commercial || noncommercial)
theorem outdoorAdvertisingSite5Positive : outdoorAdvertisingSite5 true true false true = true := rfl
example : outdoorAdvertisingSite5 true true false true = true := rfl
example : outdoorAdvertisingSite5 true false false true = false := rfl
```

</details>

> 第十五条　公开出让的户外广告设施阵地使用期限按照公开出让时确定的期限执行。
> 户外广告设施阵地使用期满后，设置人不继续使用的应当自行拆除。

[第 15 条 · 阵地期满后的自行拆除 · 查看 Lean 形式化](太原市户外广告设施设置管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 阵地期满后的自行拆除。公开出让时确定使用期限。此处建模期满后设置人不继续使用时的自行拆除义务。 -/
def selfRemovalRequired (termExpired continuedUse : Bool) : Bool :=
  termExpired && !continuedUse

theorem removalAtExpiry (continuedUse : Bool) :
    selfRemovalRequired true continuedUse = !continuedUse := by
  simp [selfRemovalRequired]

example : selfRemovalRequired true false = true := by decide
example : selfRemovalRequired true true = false := by decide
example : selfRemovalRequired false false = false := by decide
```

</details>

> 第三十三条　户外广告设施阵地发生倒塌、坠落等，造成他人人身伤害或者财产损失的，设置人应当依法承担责任。

[第 33 条 · 设施事件造成损害时的责任条件 · 查看 Lean 形式化](太原市户外广告设施设置管理办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施事件造成损害时的责任条件。设置人责任以设施倒塌、坠落等事件造成他人人身伤害或财产损失为条件。 -/
def liabilityTriggered (qualifyingFacilityIncident causedInjuryToAnother
    causedPropertyLossToAnother : Bool) : Bool :=
  qualifyingFacilityIncident && (causedInjuryToAnother || causedPropertyLossToAnother)

theorem propertyLossTriggersLiability (causedInjuryToAnother : Bool) :
    liabilityTriggered true causedInjuryToAnother true = true := by
  simp [liabilityTriggered]

example : liabilityTriggered true true false = true := by decide
example : liabilityTriggered true false false = false := by decide
```

</details>

### [太原市拥军优属规定](https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04)

索引公布日 2024-08-09，施行日 2024-08-09。

> 第二条　凡在本市行政区域内的中国人民解放军、武装警察部队和优抚对象，依照本规定享受优待。

[第 2 条 · 优待适用范围 · 查看 Lean 形式化](太原市拥军优属规定.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优待适用范围。本市行政区域内中国人民解放军、武警部队和优抚对象依本规定享受优待。 -/
inductive Beneficiary where
  | liberationArmy | armedPolice | preferentialCareRecipient | other
  deriving DecidableEq

def preferentialTreatmentScope (withinCity : Bool) (beneficiary : Beneficiary) : Bool :=
  withinCity && (beneficiary != .other)
theorem preferentialTreatmentScopeIff (withinCity : Bool) (beneficiary : Beneficiary) :
    preferentialTreatmentScope withinCity beneficiary = true ↔ withinCity = true ∧ beneficiary ≠ .other := by
  cases withinCity <;> cases beneficiary <;> decide
example : preferentialTreatmentScope true .armedPolice = true := by decide
example : preferentialTreatmentScope false .armedPolice = false := by decide
```

</details>

> 第三条　本规定所称优抚对象，是指现役军人、残疾军人、复员退伍军人、革命烈士家属、因公牺牲军人家属、病故军人家属、现役军人家属。
> 本规定所称家属，是指军人的父母、配偶、子女和依靠军人生活的18周岁以下的弟妹，以及军人自幼曾依靠其抚养长大现在又必须依靠军人生活的其他亲属。

[第 3 条 · 军人家属定义 · 查看 Lean 形式化](太原市拥军优属规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军人家属定义。父母、配偶、子女直接纳入，弟妹须未满十八周岁且依靠军人生活，其他亲属须曾抚养军人且现在必须依靠军人生活。 -/
inductive ServiceRelative where
  | parent | spouse | child | youngerSibling | otherRelative | unrelated

def isServiceFamily (relation : ServiceRelative) (age : Nat)
    (dependent raisedFromChildhood necessarilyDependent : Bool) : Bool :=
  match relation with
  | .parent | .spouse | .child => true
  | .youngerSibling => decide (age < 18) && dependent
  | .otherRelative => raisedFromChildhood && necessarilyDependent
  | .unrelated => false

theorem eighteenFailsSiblingCondition :
    isServiceFamily .youngerSibling 18 true false false = false := by decide

example : isServiceFamily .youngerSibling 17 true false false = true := by decide
example : isServiceFamily .otherRelative 60 true true false = false := by decide
```

</details>

> 第十条　飞机场、火车站、汽车客运站应当对军人实行优先售票，有条件的应当设立军人售票窗口和军人候车（机）室。

[第 10 条 · 交通站点优先售票 · 查看 Lean 形式化](太原市拥军优属规定.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通站点优先售票。机场、火车站、汽车客运站须优先售票；具备条件的须设立军人售票窗口和候车机室。 -/
def militaryStationService (coveredStation hasFacilities prioritySales dedicatedWindow waitingRoom : Bool) : Bool :=
  !coveredStation || (prioritySales && (!hasFacilities || (dedicatedWindow && waitingRoom)))
theorem stationPriorityFacilities (prioritySales dedicatedWindow waitingRoom : Bool) :
    militaryStationService true true prioritySales dedicatedWindow waitingRoom = true ↔
    prioritySales = true ∧ dedicatedWindow = true ∧ waitingRoom = true := by
  simp [militaryStationService, Bool.and_eq_true]
example : militaryStationService true true true true true = true := by decide
example : militaryStationService true true true false true = false := by decide
example : militaryStationService true false true false false = true := by decide
```

</details>

> 第十三条　现役军人、残疾军人持证乘坐市内公共汽车、电车和轨道交通工具免费；持证游览公园、动物园、旅游景点，参观纪念馆、博物馆免购门票。
> 公共汽车、电车内，游览、参观场所和公共停车场的收费处，应当设置军人或者军车免费标志。

[第 13 条 · 公共交通和场所门票减免 · 查看 Lean 形式化](太原市拥军优属规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通和场所门票减免。持证现役军人和残疾军人乘坐列举的市内公共交通免费，游览参观列举场所免购门票。 -/
inductive FeeWaiverPerson where
  | activeService | disabledService | other
  deriving DecidableEq

inductive FeeWaiverService where
  | cityBus | cityTrolley | cityRail | park | zoo | attraction | memorial | museum | other
  deriving DecidableEq

def feeWaived (person : FeeWaiverPerson) (holdsCertificate : Bool)
    (service : FeeWaiverService) : Bool :=
  (person != .other) && holdsCertificate && (service != .other)

theorem certifiedDisabledServiceMemberMuseumAdmission :
    feeWaived .disabledService true .museum = true := by decide

example : feeWaived .activeService true .cityRail = true := by decide
example : feeWaived .activeService false .cityBus = false := by decide
example : feeWaived .other true .park = false := by decide
```

</details>

> 第十四条　现役军人子女、革命烈士子女报考市属中等、高等学校，同等条件下优先录取，优先享受学生贷款。

[第 14 条 · 报考市属学校优先待遇 · 查看 Lean 形式化](太原市拥军优属规定.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报考市属学校优先待遇。现役军人、革命烈士子女报考市属中高等学校同等条件下优先录取、优先享受学生贷款。 -/
def studentAdmissionPreference (activeServiceChild martyrChild municipalSchool equalConditions : Bool) : Bool :=
  (activeServiceChild || martyrChild) && municipalSchool && equalConditions
theorem studentAdmissionPreferenceIff (activeServiceChild martyrChild municipalSchool equalConditions : Bool) :
    studentAdmissionPreference activeServiceChild martyrChild municipalSchool equalConditions = true ↔
    (activeServiceChild = true ∨ martyrChild = true) ∧ municipalSchool = true ∧ equalConditions = true := by
  simp [studentAdmissionPreference, Bool.and_eq_true, Bool.or_eq_true, and_assoc]
example : studentAdmissionPreference false true true true = true := by decide
example : studentAdmissionPreference true false true false = false := by decide
```

</details>

> 第十五条　在乡老复员军人、七至十级残疾军人，在当地县（市、区）卫生系统所属医院住院期间，药品减免20%，手术费减免40%，床位费减免60%。
> 在乡老复员军人、七至十级残疾军人、带病回乡退伍军人在当地卫生系统所属医院看病免收挂号费、诊疗费、注射费。

[第 15 条 · 当地卫生系统医院费用优待 · 查看 Lean 形式化](太原市拥军优属规定.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 当地卫生系统医院费用优待。在乡老复员军人和七至十级残疾军人住院享有三项不同减免；两类和带病回乡退伍军人在当地卫生系统医院看病免收指定三项费用。用整数表示法定减免百分率。 -/
inductive PatientStatus where
  | ruralDemobilizedVeteran | disabledVeteran (grade : Nat) | returnedIllVeteran | other

inductive FeeKind where
  | medication | surgery | bed | registration | consultation | injection

def coveredInpatientVeteran : PatientStatus → Bool
  | .ruralDemobilizedVeteran => true
  | .disabledVeteran grade => decide (7 ≤ grade ∧ grade ≤ 10)
  | _ => false

def coveredOutpatientVeteran : PatientStatus → Bool
  | .returnedIllVeteran => true
  | status => coveredInpatientVeteran status

def hospitalFeeDiscount (status : PatientStatus) (localHealthSystemHospital inpatient : Bool)
    (kind : FeeKind) : Nat :=
  if !localHealthSystemHospital then 0 else
  match kind with
  | .medication => if inpatient && coveredInpatientVeteran status then 20 else 0
  | .surgery => if inpatient && coveredInpatientVeteran status then 40 else 0
  | .bed => if inpatient && coveredInpatientVeteran status then 60 else 0
  | .registration | .consultation | .injection =>
    if coveredOutpatientVeteran status then 100 else 0

theorem returnedIllVeteranFees :
    hospitalFeeDiscount .returnedIllVeteran true true .medication = 0 ∧
    hospitalFeeDiscount .returnedIllVeteran true false .registration = 100 := by decide

example : hospitalFeeDiscount (.disabledVeteran 10) true true .bed = 60 := by decide
example : hospitalFeeDiscount (.disabledVeteran 6) true true .bed = 0 := by decide
example : hospitalFeeDiscount .ruralDemobilizedVeteran false true .surgery = 0 := by decide
```

</details>

> 第十六条　义务兵荣获三等功以上奖励的，由其家属户籍所在地优待金发放单位给其家属发放奖励金。

[第 16 条 · 向义务兵家属发放奖励金 · 查看 Lean 形式化](太原市拥军优属规定.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向义务兵家属发放奖励金。义务兵荣获三等功或更高奖励时，由家属户籍所在地优待金发放单位向其家属发放奖励金。 -/
inductive MeritClass where
  | first | second | third | other
  deriving DecidableEq

def familyAwardDue (conscript : Bool) (merit : MeritClass) : Bool :=
  conscript && (merit != .other)

theorem thirdClassMeritMeetsFamilyAwardThreshold :
    familyAwardDue true .third = true := by decide

example : familyAwardDue true .first = true := by decide
example : familyAwardDue true .other = false := by decide
example : familyAwardDue false .third = false := by decide
```

</details>

> 第二十条　现役军人随军家属、转业军人和随迁家属、军队离退休干部和随迁家属、复员退伍军人的户籍，符合规定的，公安部门应当及时办理落户手续。

[第 20 条 · 户籍办理 · 查看 Lean 形式化](太原市拥军优属规定.lean#L173)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户籍办理。符合规定的所列军人和随军随迁家属由公安部门及时办理落户。 -/
inductive MilitaryHouseholdApplicant where
  | accompanyingActiveFamily | transferredVeteran | accompanyingTransferredFamily
  | retiredCadre | accompanyingRetiredCadreFamily | demobilizedVeteran | other
  deriving DecidableEq
def timelyPoliceRegistrationRequired (applicant : MilitaryHouseholdApplicant) (qualifies : Bool) : Bool :=
  (applicant != .other) && qualifies
theorem militaryHouseholdRegistrationIff (applicant : MilitaryHouseholdApplicant) (qualifies : Bool) :
    timelyPoliceRegistrationRequired applicant qualifies = true ↔ applicant ≠ .other ∧ qualifies = true := by
  cases applicant <;> cases qualifies <;> decide
example : timelyPoliceRegistrationRequired .retiredCadre true = true := by decide
example : timelyPoliceRegistrationRequired .retiredCadre false = false := by decide
```

</details>

> 第二十六条　退役军人的军龄连同待分配时间一并计算为所在单位的连续工龄和养老保险投保年限，并在工资、住房和其他方面享受同工龄、同工种职工的待遇。

[第 26 条 · 工龄与投保年限 · 查看 Lean 形式化](太原市拥军优属规定.lean#L190)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工龄与投保年限。军龄与待分配时间一并计入连续工龄及养老保险投保年限，享受同工龄同工种职工待遇。 -/
def veteranCredit (service awaitingPlacement : Nat) : Nat × Nat :=
  (service + awaitingPlacement, service + awaitingPlacement)
def sameWorkerBenefitsRequired (sameSeniority sameJobType : Bool) : Bool :=
  sameSeniority && sameJobType
theorem veteranCreditUsesBothPeriods (service awaitingPlacement : Nat) :
    (veteranCredit service awaitingPlacement).1 = service + awaitingPlacement ∧
    (veteranCredit service awaitingPlacement).2 = service + awaitingPlacement := by
  simp [veteranCredit]
example : veteranCredit 20 2 = (22, 22) := by decide
example : veteranCredit 20 2 ≠ (20, 20) := by decide
example : sameWorkerBenefitsRequired true false = false := by decide
```

</details>

> 第二十七条　地方和军队发生矛盾和纠纷时，涉及到的地方单位应当立即向所在地县（市、区）退役军人工作主管部门反映情况，县（市、区）退役军人工作主管部门应当协调处理。

[第 27 条 · 军地纠纷行政程序 · 查看 Lean 形式化](太原市拥军优属规定.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军地纠纷行政程序。发生军地矛盾纠纷时，涉及的地方单位须立即向所在地县级退役军人工作主管部门反映，该部门协调处理。 -/
def militaryCivilDisputeProcedure (involvedLocalUnitReportsImmediately reportsToLocalCountyVeteransAuthority authorityCoordinates : Bool) : Bool :=
  involvedLocalUnitReportsImmediately && reportsToLocalCountyVeteransAuthority && authorityCoordinates

theorem militaryCivilDisputeProcedureIff (involvedLocalUnitReportsImmediately reportsToLocalCountyVeteransAuthority authorityCoordinates : Bool) :
    militaryCivilDisputeProcedure involvedLocalUnitReportsImmediately reportsToLocalCountyVeteransAuthority authorityCoordinates = true ↔ involvedLocalUnitReportsImmediately = true ∧ reportsToLocalCountyVeteransAuthority = true ∧ authorityCoordinates = true := by
  simp [militaryCivilDisputeProcedure, Bool.and_eq_true, and_assoc]

example : militaryCivilDisputeProcedure true true true = true := by decide
example : militaryCivilDisputeProcedure false true true = false := by decide
example : militaryCivilDisputeProcedure true false true = false := by decide
example : militaryCivilDisputeProcedure true true false = false := by decide
```

</details>

### [太原市文明行为促进条例](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095)

索引公布日 2017-12-04，施行日 2018-03-01。

> 第十六条　禁止在城镇道路、建筑物、构筑物、树木、市政及其他设施上涂写、刻画，擅自张贴广告、墙报、标语和海报等宣传品。

[第 16 条 · 指定载体上的宣传品张贴 · 查看 Lean 形式化](太原市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定载体上的宣传品张贴。本模型检查指定载体上的宣传品是否构成擅自张贴 -/
def prohibitedPosting (coveredSurface promotionalMaterial posted authorized : Bool) : Bool :=
  coveredSurface && promotionalMaterial && posted && !authorized

theorem coveredPostingProhibitedWhenUnauthorized (authorized : Bool) :
    prohibitedPosting true true true authorized = !authorized := rfl

example : prohibitedPosting true true true false = true := rfl
example : prohibitedPosting true true true true = false := rfl
```

</details>

> 第三十一条　国家机关、企业事业单位、村民委员会、居民委员会和其他组织应当对其工作场所、营业场所或者服务区域范围内发生的不文明行为进行劝阻、制止。

[第 31 条 · 组织责任区域内的不文明行为 · 查看 Lean 形式化](太原市文明行为促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织责任区域内的不文明行为。所列组织应对其工作场所、营业场所或服务区域内发生的不文明行为进行劝阻和制止 -/
def responseCompliance
    (coveredOrganization atWorkplace atBusinessSite inServiceArea uncivilBehavior
      discouraged intervened : Bool) : Bool :=
  !(coveredOrganization && (atWorkplace || atBusinessSite || inServiceArea) && uncivilBehavior) ||
    (discouraged && intervened)

theorem coveredIncidentRequiresDiscouragementAndIntervention
    (atWorkplace atBusinessSite inServiceArea discouraged intervened : Bool)
    (inScope : (atWorkplace || atBusinessSite || inServiceArea) = true) :
    responseCompliance true atWorkplace atBusinessSite inServiceArea true discouraged intervened =
      (discouraged && intervened) := by
  simp [responseCompliance, inScope]

example : responseCompliance true false false true true true true = true := rfl
example : responseCompliance true false true false true true false = false := rfl
```

</details>

### [太原市文物保护和管理办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc)

国家库快照版本 4028abcc6127779301612870b3b72ecc。

> 第十条　全国重点文物保护单位由市文物主管部门委托专门机构负责管理。
> 经核定公布的省、市、县级文物保护单位，有使用人的，由文物主管部门委托使用人对文物进行保护；没有使用人的，由市或者县（市、区）文物主管部门委托专门机构、组织或者专人负责管理。

[第 10 条 · 文物保护单位委托对象 · 查看 Lean 形式化](太原市文物保护和管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物保护单位委托对象。全国重点单位由市主管部门委托专门机构，其他经核定公布的省市县级单位按有无使用人分流 -/
inductive Entrustment
  | citySpecialAgency
  | authorityToUser
  | cityOrCountyToAgencyOrganizationOrPerson
  deriving DecidableEq

def chooseEntrustment (nationalKey publishedLocal hasUser : Bool) : Option Entrustment :=
  if nationalKey then some .citySpecialAgency
  else if publishedLocal then
    if hasUser then some .authorityToUser
    else some .cityOrCountyToAgencyOrganizationOrPerson
  else none

theorem nationalKeepsSpecialAgency (publishedLocal : Bool) :
    chooseEntrustment true publishedLocal true = some .citySpecialAgency := rfl

example : chooseEntrustment false true true = some .authorityToUser := by decide
example : chooseEntrustment false true false ≠ some .authorityToUser := by decide
example : chooseEntrustment false false true = none := by decide
```

</details>

> 第二十四条　凡因进行基本建设和生产建设需要的考古调查、勘探、发掘，所需费用由建设单位列入建设工程预算。

[第 24 条 · 工程预算中的考古费用 · 查看 Lean 形式化](太原市文物保护和管理办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程预算中的考古费用。在因基本建设或生产建设而需要考古调查、勘探或发掘时，由建设单位将相关费用列入工程预算 -/
def archaeologyBudgetRequired
    (capitalConstruction productionConstruction survey exploration excavation : Bool) : Bool :=
  (capitalConstruction || productionConstruction) && (survey || exploration || excavation)

theorem budgetRequiresArchaeology (capitalConstruction productionConstruction : Bool) :
    archaeologyBudgetRequired capitalConstruction productionConstruction false false false = false := by
  simp [archaeologyBudgetRequired]

example : archaeologyBudgetRequired true false false true false = true := by decide
example : archaeologyBudgetRequired false false true false false = false := by decide
example : archaeologyBudgetRequired false true false false true = true := by decide
```

</details>

### [太原市晋祠保护条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae)

索引公布日 2017-12-04，施行日 2017-12-04。

> 第二条　晋祠保护区分为重点保护区和建设控制区。
> 重点保护区的范围是晋祠围墙内和以围墙为基线，向东、南、北方向各延伸50米，向西延伸至悬瓮山主峰的区域。
> 建设控制区的范围是从重点保护区外围向东延伸至晋夏公路，向南延伸至马房峪沙河，向北延伸明仙峪沙河，向西延伸至悬瓮山西麓。

[第 2 条 · 东、南、北三向重点保护区边界 · 查看 Lean 形式化](太原市晋祠保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 东、南、北三向重点保护区边界。按距围墙向外的整数米数核对三向五十米边界，西向界线不在此模型内 -/
inductive BoundedDirection where
  | east | south | north

def WithinOuterBoundary (_direction : BoundedDirection) (distance : Nat) : Prop :=
  distance ≤ 50

theorem beyondOuterBoundary (direction : BoundedDirection) (distance : Nat)
    (h : 50 < distance) : ¬ WithinOuterBoundary direction distance := by
  unfold WithinOuterBoundary
  omega

example : WithinOuterBoundary .north 50 := by unfold WithinOuterBoundary; decide
example : ¬ WithinOuterBoundary .east 51 := by unfold WithinOuterBoundary; decide
```

</details>

> 第五条　晋祠保护、管理和维修经费的主要来源：
> （一）国家、省人民政府和其他有关部门的专项拨款；
> （二）市财政预算；
> （三）国内外团体和个人的捐赠款。

[第 5 条 · 保护、管理和维修经费的主要来源 · 查看 Lean 形式化](太原市晋祠保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护、管理和维修经费的主要来源。核对所列专项拨款、市财政预算和境内外团体或个人捐赠三类经费 -/
inductive DonorOrigin where
  | domestic | foreign

inductive DonorKind where
  | organization | individual

inductive FundingSource where
  | specialAppropriation
  | municipalBudget
  | donation (origin : DonorOrigin) (kind : DonorKind)
  | other

def IsListedMainSource : FundingSource → Bool
  | .specialAppropriation | .municipalBudget | .donation _ _ => true
  | .other => false

theorem donationsFromBothOrigins (kind : DonorKind) :
    IsListedMainSource (.donation .domestic kind) = true ∧
    IsListedMainSource (.donation .foreign kind) = true := by
  exact ⟨rfl, rfl⟩

example : IsListedMainSource .municipalBudget = true := by decide
example : IsListedMainSource .other = false := by decide
```

</details>

> 第十二条　禁止机动车辆驶入晋祠围墙内，执行消防、急救、抢险任务的车辆除外。

[第 12 条 · 全文 · 查看 Lean 形式化](太原市晋祠保护条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。机动车不得驶入晋祠围墙内，执行消防、急救、抢险任务除外。 -/
def jinsiVehicleBan12 (motorVehicle withinTempleWall firefighting emergencyMedical rescue : Bool) : Bool := motorVehicle && withinTempleWall && !(firefighting || emergencyMedical || rescue)
theorem jinsiVehicleBan12Positive : jinsiVehicleBan12 true true false false false = true := rfl
example : jinsiVehicleBan12 true true false false false = true := rfl
example : jinsiVehicleBan12 true true false false true = false := rfl
```

</details>

### [太原市晋祠泉域水资源保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第二条　晋祠泉域水资源保护区范围：
> 东边界：沿柳林河与狮子河的分水岭向南至王封村，折向三给村，沿汾河至汾河二坝。
> 南边界：从汾河二坝经清徐县西高白村沿古交市与交城县的行政分界线至郭家梁村。
> 西边界：沿娄烦县、古交市、静乐县的交界处往南经牛头山、罗家曲村、白家滩村、康庄村到郭家梁村。
> 北边界：古交市与静乐县的行政分界线。

[第 2 条 · 晋祠泉域四至 · 查看 Lean 形式化](太原市晋祠泉域水资源保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 晋祠泉域四至。以四条边界的地名和地理段描述保护区；模型按方向记录沿线地点和分界线，不计算实际地理定位。 -/
inductive Bearing where
  | east | south | west | north

def jinciBoundary : Bearing → List String
  | .east => ["柳林河与狮子河的分水岭", "王封村", "三给村", "汾河", "汾河二坝"]
  | .south => ["汾河二坝", "清徐县西高白村", "古交市与交城县的行政分界线", "郭家梁村"]
  | .west => ["娄烦县、古交市、静乐县的交界处", "牛头山", "罗家曲村", "白家滩村", "康庄村", "郭家梁村"]
  | .north => ["古交市与静乐县的行政分界线"]

theorem westernBoundaryEndpoints :
    (jinciBoundary .west).head? = some "娄烦县、古交市、静乐县的交界处" ∧
    (jinciBoundary .west).getLast? = some "郭家梁村" := by decide

example : "汾河二坝" ∈ jinciBoundary .south := by decide
example : "汾河二坝" ∉ jinciBoundary .north := by decide
```

</details>

> 第七条　晋祠泉域水资源保护区按照水文地质特征和水资源保护的要求，划分为一级保护区、二级保护区、三级保护区，实行分级保护和管理。
> 在晋祠泉域水资源保护区范围内，应当搞好水土保持、植树造林、涵养水源工作。

[第 7 条 · 晋祠泉域水资源保护区内的保护工作 · 查看 Lean 形式化](太原市晋祠泉域水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 晋祠泉域水资源保护区内的保护工作。以一、二、三级表示保护区分级，区内三项保护工作分别为水土保持、植树造林和涵养水源。 -/
inductive ProtectionZone where
  | first | second | third

def protectionWorkMet (zone : Option ProtectionZone)
    (soilConservation afforestation waterConservation : Bool) : Bool :=
  match zone with
  | none => true
  | some _ => soilConservation && afforestation && waterConservation

theorem missingAfforestationWithinZone (zone : ProtectionZone)
    (soil water : Bool) :
    protectionWorkMet (some zone) soil false water = false := by
  simp [protectionWorkMet]

example : protectionWorkMet (some .third) true true true = true := by decide
example : protectionWorkMet (some .first) true false true = false := by decide
```

</details>

> 第十五条　在晋祠泉域水资源保护区内进行水文地质勘探，应当持有自然资源主管部门颁发的勘查许可证，并向当地县（市、区）水行政主管部门备案。
> 勘探结束后，除须留作长期监测和科学实验的钻孔外，其他钻孔应当限期封闭。未经水行政主管部门批准，任何单位或者个人，不得将勘探孔变更为水源井。

[第 15 条 · 保护区内水文地质勘探的许可、备案与勘探结束后的钻孔封闭 · 查看 Lean 形式化](太原市晋祠泉域水资源保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区内水文地质勘探的许可、备案与勘探结束后的钻孔封闭。勘探须同时具备自然资源主管部门许可和当地水行政主管部门备案；结束后应限期封闭未保留作长期监测或科学实验的钻孔。 -/
def explorationConditionsMet (permit filed completed longTermMonitoring
    scientificExperiment closedOnTime : Bool) : Bool :=
  permit && filed &&
    (!completed || longTermMonitoring || scientificExperiment || closedOnTime)

theorem unretainedBoreholeMustClose (permit filed : Bool) :
    explorationConditionsMet permit filed true false false false = false := by
  simp [explorationConditionsMet]

example : explorationConditionsMet true true true false true false = true := by decide
example : explorationConditionsMet true true true false false false = false := by decide
example : explorationConditionsMet true false false false false false = false := by decide
```

</details>

### [太原市晋阳古城遗址保护管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31)

索引公布日 2017-12-04，施行日 2017-12-04。

> 第十条　市人民政府根据保护晋阳古城遗址的实际需要，经省人民政府批准，可以在晋阳古城遗址保护范围外划出一定的建设控制地带，并予以公布。

[第 10 条 · 保护范围外建设控制地带 · 查看 Lean 形式化](太原市晋阳古城遗址保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围外建设控制地带。存在实际保护需要且经省人民政府批准时，市人民政府可以在保护范围外划出建设控制地带，并予以公布。 -/
def canDesignateZone (needsProtection provincialApproval outsideProtectedArea : Bool) : Bool :=
  needsProtection && provincialApproval && outsideProtectedArea

def mustPublishDesignation (designated : Bool) : Bool :=
  designated

theorem designationNeedsProtection (needsProtection : Bool) :
    canDesignateZone needsProtection true true = needsProtection ∧
      mustPublishDesignation true = true := by
  cases needsProtection <;> exact ⟨rfl, rfl⟩

example : canDesignateZone true true true = true := rfl
example : canDesignateZone true true false = false := rfl
```

</details>

> 第二十八条　有关行政管理部门及晋阳古城遗址保护管理机构的工作人员,违反本条例规定，滥用职权、玩忽职守、徇私舞弊,尚未构成犯罪的，依法给予处分；构成犯罪的,依法追究刑事责任。

[第 28 条 · 工作人员责任分流 · 查看 Lean 形式化](太原市晋阳古城遗址保护管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员责任分流。有关工作人员违反条例并实施所列失职违法行为的，按是否构成犯罪区分处分和刑事责任。 -/
inductive StaffLiability where
  | outsideArticle
  | discipline
  | criminal

def staffLiability (coveredStaff violatesOrdinance abuse neglect favoritism crime : Bool) :
    StaffLiability :=
  if coveredStaff && violatesOrdinance && (abuse || neglect || favoritism) then
    if crime then .criminal else .discipline
  else .outsideArticle

theorem liabilityDependsOnCrime (crime : Bool) :
    staffLiability true true false true false crime =
      (if crime then .criminal else .discipline) := by
  cases crime <;> rfl

example : staffLiability true true true false false true = .criminal := rfl
example : staffLiability true true false false true false = .discipline := rfl
example : staffLiability true false true false false true = .outsideArticle := rfl
```

</details>

### [太原市晋阳湖生态保护与修复条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405)

索引公布日 2021-10-08，施行日 2021-11-01。

> 第十三条　晋阳湖的开发利用应当以不影响湖区功能和不超过生态环境承载力为前提，开发利用项目应当以生态、文化、旅游、康养、休闲为主。

[第 13 条 · 开发利用前提 · 查看 Lean 形式化](太原市晋阳湖生态保护与修复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发利用前提。开发利用不得影响湖区功能，且环境负荷不得超过生态环境承载力。 -/
def meetsDevelopmentPrerequisites (affectsLakeFunctions : Bool) (load capacity : Nat) : Prop :=
  affectsLakeFunctions = false ∧ load ≤ capacity

theorem developmentAtCapacityRequiresLakeFunctionsUnaffected (affectsLakeFunctions : Bool) (capacity : Nat) :
    meetsDevelopmentPrerequisites affectsLakeFunctions capacity capacity ↔ affectsLakeFunctions = false := by
  simp [meetsDevelopmentPrerequisites]

example : meetsDevelopmentPrerequisites false 100 100 := by unfold meetsDevelopmentPrerequisites; decide
example : ¬ meetsDevelopmentPrerequisites false 101 100 := by unfold meetsDevelopmentPrerequisites; decide
```

</details>

> 第十七条　在三级保护区内，控制下列行为：
> （一）开山采石、采矿、挖砂取土；
> （二）建设人造景点、滑雪场、索道等大型项目；
> （三）法律法规规定的其他行为。
> 属于事关经济社会发展的重大建设项目，经有关部门论证，依法办理有关审批手续后方可实施。

[第 17 条 · 第二款重大建设项目 · 查看 Lean 形式化](太原市晋阳湖生态保护与修复条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款重大建设项目。对三级保护区内受控的重大建设项目，项目须事关经济社会发展，并经有关部门论证及依法办理有关审批手续后方可实施。 -/
def meetsMajorProjectConditions (importantForDevelopment reviewed approvalsCompleted : Bool) : Bool :=
  importantForDevelopment && reviewed && approvalsCompleted

theorem majorProjectReviewDoesNotSuffice :
    meetsMajorProjectConditions true true false = false := by decide

example : meetsMajorProjectConditions true true true = true := by decide
example : meetsMajorProjectConditions true false true = false := by decide
```

</details>

### [太原市机动车和非道路移动机械排气污染防治办法](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第十九条　市公安机关交通管理部门对未达到本地执行的机动车污染物排放标准的机动车，不得核发安全技术检验合格标志。
> 新购置的列入环保达标车型目录的轻型汽油车、柴油车在注册登记时，免予机动车大气污染物排放检验。

[第 19 条 · 第二款注册登记排放免检 · 查看 Lean 形式化](太原市机动车和非道路移动机械排气污染防治办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款注册登记排放免检。同时满足新购置、列入环保达标车型目录、车型适格和注册登记时免予排放检验 -/
def registrationEmissionExemption
    (newlyPurchased catalogued eligibleVehicleType atRegistration : Bool) : Bool :=
  newlyPurchased && catalogued && eligibleVehicleType && atRegistration

theorem exemptionRequiresAllConditions
    (newlyPurchased catalogued eligibleVehicleType atRegistration : Bool) :
    registrationEmissionExemption newlyPurchased catalogued eligibleVehicleType
        atRegistration = true ↔
      newlyPurchased = true ∧ catalogued = true ∧
        eligibleVehicleType = true ∧ atRegistration = true := by
  simp [registrationEmissionExemption, and_assoc]

example : registrationEmissionExemption true true true true = true := by decide
example : registrationEmissionExemption true false true true = false := by decide
example : registrationEmissionExemption true true true false = false := by decide
```

</details>

> 第三十九条　违反本办法规定，使用排放不合格的非道路移动机械或者在用非道路移动机械未按照规定加装、更换符合要求的排放控制系统或者采取其他有效措施的，由生态环境主管部门按照职责责令改正，处每辆五千元的罚款。

[第 39 条 · 按辆计罚 · 查看 Lean 形式化](太原市机动车和非道路移动机械排气污染防治办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按辆计罚。使用排放不合格机械或在用机械违反规定的控制措施要求，每辆罚款五千元，同辆机械按是否符合任一情形计入 -/
def nonroadMachineFine (usedWithNoncompliantEmissions lacksRequiredControl : Bool) : Nat :=
  if usedWithNoncompliantEmissions || lacksRequiredControl then 5000 else 0

theorem oneMachineFineForEitherGround (usedWithNoncompliantEmissions
    lacksRequiredControl : Bool) :
    nonroadMachineFine usedWithNoncompliantEmissions lacksRequiredControl = 5000 ↔
      usedWithNoncompliantEmissions = true ∨ lacksRequiredControl = true := by
  cases usedWithNoncompliantEmissions <;> cases lacksRequiredControl <;> decide

example : nonroadMachineFine true false = 5000 := by decide
example : nonroadMachineFine false true = 5000 := by decide
example : nonroadMachineFine false false = 0 := by decide
```

</details>

### [太原市森林防火条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc)

施行日 2015-01-01。

> 第三条　森林防火工作实行预防为主、积极消灭的方针。

[第 3 条 · 全文 · 查看 Lean 形式化](太原市森林防火条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。森林防火实行预防为主与积极消灭相结合。 -/
def forestFirePrinciple3 (forestFireWork preventionPrimary proactiveSuppression : Bool) : Bool := forestFireWork && preventionPrimary && proactiveSuppression
theorem forestFirePrinciple3Positive : forestFirePrinciple3 true true true = true := rfl
example : forestFirePrinciple3 true true true = true := rfl
example : forestFirePrinciple3 true false true = false := rfl
```

</details>

> 第六条　森林、林木、林地的经营单位和个人，在其经营范围内承担森林防火责任。

[第 6 条 · 全文 · 查看 Lean 形式化](太原市森林防火条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。森林林木林地经营主体在其经营范围内承担防火责任。 -/
def forestOperatorDuty6 (entity individual forest trees woodland withinBusinessArea : Bool) : Bool := (entity || individual) && (forest || trees || woodland) && withinBusinessArea
theorem forestOperatorDuty6Positive : forestOperatorDuty6 false true false false true true = true := rfl
example : forestOperatorDuty6 false true false false true true = true := rfl
example : forestOperatorDuty6 false true false false true false = false := rfl
```

</details>

> 第七条　市、县（市、区）人民政府应当对在森林防火工作中作出突出成绩的单位和个人给予表彰和奖励。

[第 7 条 · 表彰奖励条件 · 查看 Lean 形式化](太原市森林防火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励条件。分别核实市或县（市、区）政府的表彰和奖励。
同一对象、同一事迹及管辖关系由外部核实，未达到本条条件不推断其他奖励依据。 -/
inductive Contributor where
  | unit | person

inductive AwardAuthority where
  | city | countyLevel | other

inductive AwardResult where
  | outside | noTrigger | missingBoth | missingAward | missingCommendation | complete

def reviewAward (org : AwardAuthority) (subject : Contributor)
    (inForestPrevention outstanding : Bool) (honoured rewarded : Contributor → Bool) : AwardResult :=
  match org with
  | .other => .outside
  | .city | .countyLevel =>
    if inForestPrevention && outstanding then
      match honoured subject, rewarded subject with
      | true, true => .complete
      | true, false => .missingAward
      | false, true => .missingCommendation
      | false, false => .missingBoth
    else .noTrigger

theorem commendationAloneInsufficient (who : Contributor)
    (honoured rewarded : Contributor → Bool) (h : honoured who = true) (r : rewarded who = false) :
    reviewAward .city who true true honoured rewarded = .missingAward ∧
    reviewAward .countyLevel who true true honoured rewarded = .missingAward := by
  simp [reviewAward, h, r]

example : reviewAward .city .person true true (fun _ => true) (fun _ => true) = .complete := rfl
example : reviewAward .countyLevel .unit true true (fun _ => false) (fun _ => true) =
    .missingCommendation := rfl
example : reviewAward .city .person false true (fun _ => true) (fun _ => true) = .noTrigger := rfl
example : reviewAward .other .unit true true (fun _ => true) (fun _ => true) = .outside := rfl
```

</details>

> 第十四条　禁止在铁路、公路和田间的林网林带烧灰积肥、堆放秸草及其他易燃易爆物品。

[第 14 条 · 全文 · 查看 Lean 形式化](太原市森林防火条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。铁路公路及田间林带内禁止烧灰积肥、堆放秸秆和其他易燃易爆物。 -/
def shelterbeltFireBan14 (railway road field shelterbelt burningForFertilizer strawStorage flammableStorage : Bool) : Bool := (railway || road || field) && shelterbelt && (burningForFertilizer || strawStorage || flammableStorage)
theorem shelterbeltFireBan14Positive : shelterbeltFireBan14 false false true true false true false = true := rfl
example : shelterbeltFireBan14 false false true true false true false = true := rfl
example : shelterbeltFireBan14 false false true false false true false = false := rfl
```

</details>

> 第三十条　森林防火实行市、县（市、区）、乡（镇）、村及森林经营单位联防责任制度。
> 森林防火工作涉及两个以上行政区域的，有关地方人民政府应当建立森林防火联防机制，确定联防区域，互通防火信息，并加强监督检查。
> 乡（镇）人民政府应当与属地森林经营单位建立森林防火联防机制。

[第 30 条 · 跨行政区域森林防火联防 · 查看 Lean 形式化](太原市森林防火条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨行政区域森林防火联防。森林防火工作涉及两个以上行政区域时，有关地方人民政府应建立联防机制 -/
def crossRegionMechanismRequired (regionCount : Nat) : Bool :=
  decide (2 ≤ regionCount)

theorem twoRegionsTriggerJointMechanism :
    crossRegionMechanismRequired 2 = true := by decide

example : crossRegionMechanismRequired 3 = true := by decide
example : crossRegionMechanismRequired 1 = false := by decide
```

</details>

> 第三十八条　辖区范围内发生森林火灾的（雷击等自然因素引起的火灾除外），追究县（市、区）人民政府行政首长的领导责任,根据森林火灾受损情况，依据有关规定承担相应行政责任。
> 其他负有领导责任的人员，依其应承担的责任分别给予相应的处分。

[第 38 条 · 全文 · 查看 Lean 形式化](太原市森林防火条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。辖区非自然起火时追究县级行政首长及其他负有领导责任人员的相应责任。 -/
def forestFireLeadership38 (fireInJurisdiction naturalCause countyExecutive : Bool) : Bool := fireInJurisdiction && !naturalCause && countyExecutive
theorem forestFireLeadership38Positive : forestFireLeadership38 true false true = true := rfl
example : forestFireLeadership38 true false true = true := rfl
example : forestFireLeadership38 true true true = false := rfl
```

</details>

> 第四十八条　本市森林防火重点区，包括凌井沟自然保护区、汾河上游自然保护区、云顶山自然保护区、天龙山国家级森林公园、清徐县葡峰森林公园、山西省金牛森林公园、阳曲县新阳森林公园、娄烦县娄烦森林公园、山西省龙城森林公园、汾河公园，以及本市城区东西山范围内的森林和林地等。

[第 48 条 · 全文 · 查看 Lean 形式化](太原市森林防火条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。重点防火区含列举自然保护区、公园及城区东西山森林林地。 -/
def forestKeyProtectionArea48 (namedReserveOrPark urbanEastWestMountains forestOrWoodland : Bool) : Bool := namedReserveOrPark || (urbanEastWestMountains && forestOrWoodland)
theorem forestKeyProtectionArea48Positive : forestKeyProtectionArea48 false true true = true := rfl
example : forestKeyProtectionArea48 false true true = true := rfl
example : forestKeyProtectionArea48 false true false = false := rfl
```

</details>

> 第四十九条　各开发区、街道办事处所辖区域的森林防火工作按照本条例执行。

[第 49 条 · 全文 · 查看 Lean 形式化](太原市森林防火条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。开发区及街道辖区森林防火适用本条例。 -/
def forestRegulationCoverage49 (developmentZone streetJurisdiction forestFireWork : Bool) : Bool := (developmentZone || streetJurisdiction) && forestFireWork
theorem forestRegulationCoverage49Positive : forestRegulationCoverage49 false true true = true := rfl
example : forestRegulationCoverage49 false true true = true := rfl
example : forestRegulationCoverage49 false true false = false := rfl
```

</details>

### [太原市残疾人保障条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32)

索引公布日 2025-09-30，施行日 2025-09-30。

> 第三十八条　市、县（市、区）人民政府应当将同时具备以下条件的残疾人纳入特困人员救助供养范围：
> （一）无劳动能力；
> （二）无生活来源；
> （三）无法定赡养、抚养、扶养义务人或者其法定义务人无履行义务能力。

[第 38 条 · 特困人员救助供养 · 查看 Lean 形式化](太原市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特困人员救助供养。对残疾人核对劳动能力、生活来源及法定义务人能否履行义务 -/
def qualifiesForSupport (canWork hasIncome hasObligor obligorCanFulfill : Bool) : Bool :=
  !canWork && !hasIncome && (!hasObligor || !obligorCanFulfill)

theorem incomePrecludesSupport (canWork hasObligor obligorCanFulfill : Bool) :
    qualifiesForSupport canWork true hasObligor obligorCanFulfill = false := by
  simp [qualifiesForSupport]

example : qualifiesForSupport false false true false = true := rfl
example : qualifiesForSupport false false false false = true := rfl
example : qualifiesForSupport false false true true = false := rfl
```

</details>

> 第五十一条　违反本条例规定，用人单位未按照规定缴纳残疾人就业保障金的，由财政部门给予警告，责令限期缴纳；逾期仍不缴纳的，除补缴欠缴数额外，还应当自欠缴之日起，按日加收千分之五的滞纳金。

[第 51 条 · 就业保障金逾期滞纳金 · 查看 Lean 形式化](太原市残疾人保障条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就业保障金逾期滞纳金。逾期仍未缴纳时，按欠缴数额和自欠缴日起的天数计算滞纳金，以金额基本单位的千分之一表示 -/
def lateFeeThousandths (unpaidAfterDeadline : Bool) (arrears daysFromArrears : Nat) : Nat :=
  if unpaidAfterDeadline then arrears * (5 * daysFromArrears) else 0

theorem twoDaysLateFee (arrears : Nat) :
    lateFeeThousandths true arrears 2 = arrears * 10 := rfl

example : lateFeeThousandths true 1500 2 = 15000 := rfl
example : lateFeeThousandths false 1500 2 = 0 := rfl
```

</details>

### [太原市殡葬管理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d)

施行日 1996-01-01。

> 第二十二条　信教群众在丧事活动中举行宗教仪式，应当在县级以上人民政府批准的场所内进行。

[第 22 条 · 宗教仪式的场所条件 · 查看 Lean 形式化](太原市殡葬管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宗教仪式的场所条件。信教群众在丧事活动中举行宗教仪式，应使用县级以上人民政府批准的场所 -/
inductive VenueApproval where
  | none
  | townshipGovernment
  | countyOrHigherGovernment
  deriving DecidableEq

def satisfiesRiteVenueRule (religiousRiteAtFuneral : Bool) (approval : VenueApproval) : Bool :=
  !religiousRiteAtFuneral || decide (approval = .countyOrHigherGovernment)

theorem coveredRiteRequiresCountyOrHigherApproval (approval : VenueApproval) :
    satisfiesRiteVenueRule true approval = true ↔ approval = .countyOrHigherGovernment := by
  cases approval <;> decide

example : satisfiesRiteVenueRule true .countyOrHigherGovernment = true := by decide
example : satisfiesRiteVenueRule true .townshipGovernment = false := by decide
```

</details>

> 第三十一条　被处罚人对处罚决定不服的，可依法申请行政复议或者提起行政诉讼。

[第 31 条 · 处罚救济方式 · 查看 Lean 形式化](太原市殡葬管理办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚救济方式。被处罚人对处罚决定不服的，可以依法申请行政复议或提起行政诉讼 -/
inductive PenaltyRemedy where
  | administrativeReconsideration
  | administrativeLitigation
  deriving DecidableEq

def remediesListedByArticle31 (penalized contestsDecision : Bool) : List PenaltyRemedy :=
  if penalized && contestsDecision then
    [.administrativeReconsideration, .administrativeLitigation]
  else []

theorem contestingPenaltyListsBothRemedies (penalized contestsDecision : Bool)
    (hPenalized : penalized = true) (hContests : contestsDecision = true) :
    PenaltyRemedy.administrativeReconsideration ∈ remediesListedByArticle31 penalized contestsDecision ∧
    PenaltyRemedy.administrativeLitigation ∈ remediesListedByArticle31 penalized contestsDecision := by
  subst penalized
  subst contestsDecision
  decide

example : PenaltyRemedy.administrativeLitigation ∈ remediesListedByArticle31 true true := by decide
example : PenaltyRemedy.administrativeReconsideration ∉ remediesListedByArticle31 true false := by decide
```

</details>

### [太原市法律援助条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83)

施行日 2014-07-01。

> 第十一条　法律援助的对象：
> （一）因经济困难无力支付法律服务费用的公民，即家庭成员人均年收入不高于当地人民政府批准的最低生活保障标准二倍的人员；
> （二）其他符合法定条件的公民。
> 农民工请求支付劳动报酬、工伤赔偿，公民因维护公共利益、公共安全等原因提起公益诉讼以及因见义勇为致使自身合法权益受到损害申请法律援助的，不受经济困难标准限制。

[第 11 条 · 经济困难标准及农民工劳动报酬和工伤赔偿请求的例外 · 查看 Lean 形式化](太原市法律援助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济困难标准及农民工劳动报酬和工伤赔偿请求的例外。收入等于两倍标准时通过经济条件，农民工提出所列请求时免受该标准限制 -/
def economicConditionMet (perCapitaAnnualIncome localMinimumStandard : Nat)
    (migrantWorker wageClaim workInjuryClaim : Bool) : Bool :=
  decide (perCapitaAnnualIncome ≤ 2 * localMinimumStandard) ||
    (migrantWorker && (wageClaim || workInjuryClaim))

theorem migrantWageClaimExempt (income standard : Nat) :
    economicConditionMet income standard true true false = true := by
  simp [economicConditionMet]

example : economicConditionMet 200 100 false false false = true := by decide
example : economicConditionMet 201 100 false true false = false := by decide
```

</details>

> 第十七条　申请人持有下列证件、证明材料的，无需提交经济困难证明：
> （一）城市居民最低生活保障证或者农村居民最低生活保障证；
> （二）农村“五保”供养证；
> （三）人民法院给予申请人司法救助的决定；
> （四）在社会福利机构中，由政府出资供养或者由慈善机构出资供养的证明材料；
> （五）残疾证及申请人住所地或者经常居住地的居（村）民委员会出具的无固定生活来源的证明材料；
> （六）依靠政府或者单位给付抚恤金生活的证明材料；
> （七）因自然灾害等原因导致生活出现暂时困难，正在接受政府临时救济的证明材料；
> （八）法律、法规及省、市人民政府规定的能够证明法律援助申请人经济困难的其他证件、证明材料。

[第 17 条 · 第一项及第五项的经济困难证明免交条件 · 查看 Lean 形式化](太原市法律援助条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项及第五项的经济困难证明免交条件。城乡低保证任一项可触发免交，第五项同时要求残疾证和适格居村委会出具的无固定生活来源证明 -/
def separateProofWaived (urbanMinimumAllowanceCertificate ruralMinimumAllowanceCertificate
    disabilityCertificate qualifyingNoFixedIncomeCertificate : Bool) : Bool :=
  urbanMinimumAllowanceCertificate || ruralMinimumAllowanceCertificate ||
    (disabilityCertificate && qualifyingNoFixedIncomeCertificate)

theorem certificateRoutes :
    separateProofWaived true false false false = true ∧
    separateProofWaived false true false false = true ∧
    separateProofWaived false false true false = false := by decide

example : separateProofWaived false false true true = true := by decide
example : separateProofWaived false false false true = false := by decide
```

</details>

### [太原市流动人口服务管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221)

索引公布日 2022-10-10，施行日 2022-10-10。

> 第二十七条　持有居住证的流动人口，在居住地享有以下权益和公共服务：
> （一）按照规定参加职业技能培训并享受公共就业服务；
> （二）依法参加各项社会保险，享受有关待遇；
> （三）依法享受法律服务和法律援助；
> （四）实行计划生育的育龄夫妻免费享受国家规定的基本项目计划生育技术服务；
> （五）享受基本公共卫生服务和预防接种服务；
> （六）在居住地申办机动车驾驶证和办理机动车注册登记手续；
> （七）按照国家有关规定办理出入境证件；
> （八）参与有关公共决策和社会事务管理；
> （九）按规定参加居住地专业技术职务任职资格评定或者考试；
> （十）参加科技发明、创新成果申报，按照规定申请科技人才计划资助、科技项目资助或者专利补助基金；
> （十一）子女符合义务教育入学条件的，由居住地教育行政部门统筹安排就学；
> （十二）符合本市规定条件的，可以申请办理常住户口；
> （十三）按照国家有关规定换领、补领居民身份证；
> （十四）法律法规规定应当享受的其他权益和公共服务。

[第 27 条 · 第十一项义务教育入学安排 · 查看 Lean 形式化](太原市流动人口服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一项义务教育入学安排。持有居住证的流动人口子女符合义务教育入学条件的，由居住地教育行政部门统筹安排就学 -/
def residenceEducationPlacement
    (migrantResident hasResidencePermit childMeetsEnrollmentRequirements : Bool) : Bool :=
  migrantResident && hasResidencePermit && childMeetsEnrollmentRequirements

theorem certificateAloneInsufficientForPlacement (migrantResident : Bool) :
    residenceEducationPlacement migrantResident true false = false := by
  simp [residenceEducationPlacement]

example : residenceEducationPlacement true true true = true := by decide
example : residenceEducationPlacement true false true = false := by decide
```

</details>

> 第二十八条　在劳动年龄内有就业能力和就业愿望的流动人口可以到市、县（市、区）人民政府公共就业服务机构进行求职登记，并享受其免费提供的政策咨询、就业信息、职业介绍和职业指导等就业服务。

[第 28 条 · 求职登记和免费公共就业服务 · 查看 Lean 形式化](太原市流动人口服务管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 求职登记和免费公共就业服务。劳动年龄内有就业能力和就业愿望的流动人口可在指定公共就业服务机构登记并享受免费就业服务 -/
def publicEmploymentServiceEligible
    (migrantResident workingAge ableToWork wishesToWork : Bool) : Bool :=
  migrantResident && workingAge && ableToWork && wishesToWork

theorem employmentWillingnessCannotReplaceCapacity :
    publicEmploymentServiceEligible true true false true = false := by decide

example : publicEmploymentServiceEligible true true true true = true := by decide
example : publicEmploymentServiceEligible true false true true = false := by decide
```

</details>

### [太原市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b)

索引公布日 2019-12-04，施行日 2020-01-01。

> 第十二条　下列建设工程项目的海绵城市设计方案应当
> 进行专家论证并出具书面意见：
> （一）国家、省、市级重点建设工程项目；
> （二）在湿陷性黄土、煤矿采空区等地质结构复杂区域的建设工程项目；
> （三）对排水流域影响重大的河、湖、渠、公园、绿地或者占用、覆盖河、湖、渠、湿地的建设工程项目；
> （四）对原有自然生态、地形地貌影响较大的建设工程项目；
> （五）在重要地块占地面积超过3公顷的建设工程项目。

[第 12 条 · 海绵城市设计方案的专家论证 · 查看 Lean 形式化](太原市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市设计方案的专家论证。五类工程任一触发专家论证及书面意见要求，重要地块的面积项以平方米计 -/
def needsExpertReview (keyProject complexGeology drainageOrWaterImpact
    ecologicalOrTerrainImpact importantParcel : Bool) (areaSqM : Nat) : Bool :=
  keyProject || complexGeology || drainageOrWaterImpact || ecologicalOrTerrainImpact ||
    (importantParcel && decide (30000 < areaSqM))

theorem importantParcelOverThreeHectares (areaSqM : Nat) (h : 30000 < areaSqM) :
    needsExpertReview false false false false true areaSqM = true := by
  simp [needsExpertReview, h]

example : needsExpertReview false false false false true 30000 = false := by decide
example : needsExpertReview false false false false true 30001 = true := by decide
example : needsExpertReview false true false false false 100 = true := by decide
```

</details>

> 第二十条　市政设施、公园绿地、道路广场等基础设施项目的海绵城市设施应当由各项目管理单位或者各相关行业管理部门维护管理；公共建筑、住宅小区等开发项目的海绵城市设施由产权人或者其委托的物业服务单位维护管理。

[第 20 条 · 海绵城市设施维护管理主体 · 查看 Lean 形式化](太原市海绵城市建设管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市设施维护管理主体。分别核对基础设施项目与开发项目的维护主体，受委托的物业服务单位须有产权人委托 -/
inductive ProjectKind where
  | infrastructure
  | development

inductive Maintainer where
  | projectManager
  | relevantIndustryDepartment
  | owner
  | propertyService (entrustedByOwner : Bool)

def eligibleMaintainer : ProjectKind → Maintainer → Bool
  | .infrastructure, .projectManager => true
  | .infrastructure, .relevantIndustryDepartment => true
  | .development, .owner => true
  | .development, .propertyService entrustedByOwner => entrustedByOwner
  | _, _ => false

theorem entrustedPropertyServiceForDevelopment (entrustedByOwner : Bool) :
    eligibleMaintainer .development (.propertyService entrustedByOwner) = true ↔
      entrustedByOwner = true := by
  rfl

example : eligibleMaintainer .infrastructure .relevantIndustryDepartment = true := rfl
example : eligibleMaintainer .development (.propertyService false) = false := rfl
example : eligibleMaintainer .development .projectManager = false := rfl
```

</details>

### [太原市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57)

索引公布日 2025-09-30，施行日 2025-09-30。

> 第八条　物业管理区域的划分以有利于实施物业管理为原则，综合考虑规划条件、建筑物规模、共有设施设备、业主人数、自然界限、社区建设等因素。

[第 8 条 · 全文 · 查看 Lean 形式化](太原市物业管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。物业区域划分有利于管理并综合六项因素。 -/
def propertyDivision8 (facilitatesManagement planning buildingScale sharedFacilities ownerCount naturalBoundaries communityConstruction : Bool) : Bool := facilitatesManagement && planning && buildingScale && sharedFacilities && ownerCount && naturalBoundaries && communityConstruction
theorem propertyDivision8Positive : propertyDivision8 true true true true true true true = true := rfl
example : propertyDivision8 true true true true true true true = true := rfl
example : propertyDivision8 true true true true true false true = false := rfl
```

</details>

> 第十五条　房屋的所有权人为业主。
> 业主应当按照法律、法规、临时管理规约、管理规约或者业主大会议事规则等，实名参加业主自治活动，行使权利、履行义务。

[第 15 条 · 业主参加自治活动 · 查看 Lean 形式化](太原市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主参加自治活动。对业主参加自治活动的方式检查实名及遵循适用法律法规和自治规范 -/
def ownerParticipationMeetsRequirements (realName followsApplicableRules : Bool) : Bool :=
  realName && followsApplicableRules

theorem anonymousParticipationFails (followsRules : Bool) :
    ownerParticipationMeetsRequirements false followsRules = false := rfl

example : ownerParticipationMeetsRequirements true true = true := by decide
example : ownerParticipationMeetsRequirements true false = false := by decide
```

</details>

> 第二十九条　新建物业项目的开发建设单位应当向物业买受人明示以下内容：
> （一）选聘的物业服务企业；
> （二）前期物业服务合同；
> （三）临时管理规约；
> （四）物业管理区域备案资料；
> （五）其他依法应当明示的内容。

[第 29 条 · 新建物业项目向买受人明示资料 · 查看 Lean 形式化](太原市物业管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建物业项目向买受人明示资料。分别检查选聘的物业服务企业、前期合同、临时规约、区域备案资料和其他依法应明示内容 -/
def requiredDisclosuresComplete
    (provider contract interimRules areaFiling otherRequired : Bool) : Bool :=
  provider && contract && interimRules && areaFiling && otherRequired

theorem missingAreaFilingPreventsCompleteDisclosure :
    requiredDisclosuresComplete true true true false true = false := rfl

example : requiredDisclosuresComplete true true true true true = true := by decide
example : requiredDisclosuresComplete true true true true false = false := by decide
```

</details>

> 第四十三条　建设单位、物业服务企业或者其他管理人等利用业主的共有部分产生的收入，在扣除合理成本之后，属于业主共有。

[第 43 条 · 全文 · 查看 Lean 形式化](太原市物业管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。开发、物业或其他管理者利用共有部分的收入扣除合理成本后归业主共有。 -/
def ownerJointIncome43 (commonPartUsed : Bool) (income reasonableCost : Nat) : Nat :=
  if commonPartUsed then income - reasonableCost else 0
theorem jointIncomeAfterCost43 : ownerJointIncome43 true 100 20 = 80 := by decide
example : ownerJointIncome43 true 100 0 = 100 := by decide
example : ownerJointIncome43 false 100 20 ≠ 80 := by decide
```

</details>

> 第六十四条　本条例中有关专业用语的含义：
> 专有部分：是指门户以内的房间、厨房、卫生间、阳台、天井、庭院以及室内墙面等部位；
> 专有设备：是指门户（户表）以内，业主自用的门窗、卫生洁具和通向总管的供水、排水、燃气管道、电线以及水、电、气户表设备等；
> 共用部位：房屋承重结构、房屋主体结构、公共阳台、疏散通道、安全出口、消防车通道内天井、户外墙壁、屋面、传达室、治安监控室、消防监控室、消防设备用房等；
> 共用设施设备：绿地、道路、化粪池、污水井、雨水井、垃圾中转站、电梯、房屋的排水管道、信报箱、消防设施、公共照明设施、监控设施、避雷设施、公用天线、露天停车场、非机动车库、公用设施设备用房等。

[第 64 条 · 专有设备 · 查看 Lean 形式化](太原市物业管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专有设备。门户或户表以内为业主自用的规定器具及管线属于专有设备。 -/
def propertyExclusiveEquipment64 (insideDoorOrMeter ownerPrivateUse listedEquipment : Bool) : Bool := insideDoorOrMeter && ownerPrivateUse && listedEquipment
theorem propertyExclusiveEquipment64Positive : propertyExclusiveEquipment64 true true true = true := rfl
example : propertyExclusiveEquipment64 true true true = true := rfl
example : propertyExclusiveEquipment64 true false true = false := rfl
```

</details>

### [太原市献血条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52)

施行日 2015-01-01。

> 第二条　本市行政区域内的献血、采血、供血、用血及其相关活动，适用本条例。

[第 2 条 · 地域及活动范围 · 查看 Lean 形式化](太原市献血条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及活动范围。适用于本市行政区域内献血、采血、供血、用血及其相关活动。 -/
inductive BloodActivity where
  | donation | collection | supply | use | related | unrelated
  deriving DecidableEq
def bloodRegulationApplies (withinCity : Bool) (activity : BloodActivity) : Bool :=
  withinCity && (activity != .unrelated)
theorem bloodActivityTerritorialScope (withinCity : Bool) (activity : BloodActivity) :
    bloodRegulationApplies withinCity activity = true ↔ withinCity = true ∧ activity ≠ .unrelated := by
  cases withinCity <;> cases activity <;> decide
example : bloodRegulationApplies true .related = true := by decide
example : bloodRegulationApplies false .collection = false := by decide
```

</details>

> 第七条　市血液中心具体组织实施献血工作，负责血液的采集、检验、分离、储存和供应等工作，保障采血、供血安全。

[第 7 条 · 机构行政职责 · 查看 Lean 形式化](太原市献血条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构行政职责。市血液中心组织献血，负责条文所列作业管理，并保障采血供血安全。 -/
def municipalBloodCenterResponsibilities (organizesDonation managesCollection managesTesting managesSeparation managesStorage managesSupply protectsCollectionSafety protectsSupplySafety : Bool) : Bool :=
  organizesDonation && managesCollection && managesTesting && managesSeparation && managesStorage && managesSupply && protectsCollectionSafety && protectsSupplySafety

theorem municipalBloodCenterResponsibilitiesIff (organizesDonation managesCollection managesTesting managesSeparation managesStorage managesSupply protectsCollectionSafety protectsSupplySafety : Bool) :
    municipalBloodCenterResponsibilities organizesDonation managesCollection managesTesting managesSeparation managesStorage managesSupply protectsCollectionSafety protectsSupplySafety = true ↔ organizesDonation = true ∧ managesCollection = true ∧ managesTesting = true ∧ managesSeparation = true ∧ managesStorage = true ∧ managesSupply = true ∧ protectsCollectionSafety = true ∧ protectsSupplySafety = true := by
  simp [municipalBloodCenterResponsibilities, Bool.and_eq_true, and_assoc]

example : municipalBloodCenterResponsibilities true true true true true true true true = true := by decide
example : municipalBloodCenterResponsibilities false true true true true true true true = false := by decide
example : municipalBloodCenterResponsibilities true false true true true true true true = false := by decide
example : municipalBloodCenterResponsibilities true true false true true true true true = false := by decide
example : municipalBloodCenterResponsibilities true true true false true true true true = false := by decide
example : municipalBloodCenterResponsibilities true true true true false true true true = false := by decide
example : municipalBloodCenterResponsibilities true true true true true false true true = false := by decide
example : municipalBloodCenterResponsibilities true true true true true true false true = false := by decide
example : municipalBloodCenterResponsibilities true true true true true true true false = false := by decide
```

</details>

> 第十三条　每年一月和八月为本市无偿献血宣传活动月。

[第 13 条 · 宣传月 · 查看 Lean 形式化](太原市献血条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传月。每年一月、八月为无偿献血宣传活动月。 -/
def isBloodDonationCampaignMonth (month : Nat) : Bool := (month == 1) || (month == 8)
theorem bloodDonationCampaignMonths (month : Nat) :
    isBloodDonationCampaignMonth month = true ↔ month = 1 ∨ month = 8 := by
  simp [isBloodDonationCampaignMonth, Bool.or_eq_true]
example : isBloodDonationCampaignMonth 8 = true := by decide
example : isBloodDonationCampaignMonth 7 = false := by decide
```

</details>

> 第十七条　市血液中心采集血液应当严格遵守法律法规和国家、省有关技术标准、操作规程和相关规定，保障献血安全。
> 市血液中心及其设置的献血点应当为献血者提供安全、卫生、便利的条件和必要的食品、饮品。

[第 17 条 · 机构合规及服务 · 查看 Lean 形式化](太原市献血条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构合规及服务。采血须遵循法律法规与国家、省级技术标准规程和相关规定并保障安全。市血液中心和献血点须提供安全卫生便利条件及必要食品饮品。 -/
def bloodCollectionAdministrativeCompliance (obeysLawsAndRegulations obeysNationalStandardsAndRules obeysProvincialStandardsAndRules protectsDonorSafety safeHygienicConvenientConditions necessaryFood necessaryDrinks : Bool) : Bool :=
  obeysLawsAndRegulations && obeysNationalStandardsAndRules && obeysProvincialStandardsAndRules && protectsDonorSafety && safeHygienicConvenientConditions && necessaryFood && necessaryDrinks

theorem bloodCollectionAdministrativeComplianceIff (obeysLawsAndRegulations obeysNationalStandardsAndRules obeysProvincialStandardsAndRules protectsDonorSafety safeHygienicConvenientConditions necessaryFood necessaryDrinks : Bool) :
    bloodCollectionAdministrativeCompliance obeysLawsAndRegulations obeysNationalStandardsAndRules obeysProvincialStandardsAndRules protectsDonorSafety safeHygienicConvenientConditions necessaryFood necessaryDrinks = true ↔ obeysLawsAndRegulations = true ∧ obeysNationalStandardsAndRules = true ∧ obeysProvincialStandardsAndRules = true ∧ protectsDonorSafety = true ∧ safeHygienicConvenientConditions = true ∧ necessaryFood = true ∧ necessaryDrinks = true := by
  simp [bloodCollectionAdministrativeCompliance, Bool.and_eq_true, and_assoc]

example : bloodCollectionAdministrativeCompliance true true true true true true true = true := by decide
example : bloodCollectionAdministrativeCompliance false true true true true true true = false := by decide
example : bloodCollectionAdministrativeCompliance true false true true true true true = false := by decide
example : bloodCollectionAdministrativeCompliance true true false true true true true = false := by decide
example : bloodCollectionAdministrativeCompliance true true true false true true true = false := by decide
example : bloodCollectionAdministrativeCompliance true true true true false true true = false := by decide
example : bloodCollectionAdministrativeCompliance true true true true true false true = false := by decide
example : bloodCollectionAdministrativeCompliance true true true true true true false = false := by decide
```

</details>

> 第十八条　全血献血者每次可以献二百毫升至四百毫升血液，间隔时间不少于六个月；单采血小板献血者每次可以献一至两个治疗单位，间隔时间不少于两周；单采血小板后与全血献血间隔时间不少于四周；全血献血后与单采血小板献血间隔时间不少于三个月。

[第 18 条 · 第十八条所列记录的单位与间隔 · 查看 Lean 形式化](太原市献血条例.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十八条所列记录的单位与间隔。以两次记录的先后类别选取法定单位。全血按毫升，单采血小板按治疗单位。外部核实实足月数或周数，二者不折算。只比对本版文字，不判断个人是否适合献血。 -/
inductive DonationKind where
  | whole
  | platelets

inductive TimeUnit where
  | months
  | weeks
  deriving DecidableEq

def recordedAmount (kind : DonationKind) (amount : Nat) : Bool :=
  match kind with
  | .whole => decide (200 ≤ amount ∧ amount ≤ 400)
  | .platelets => decide (amount = 1 ∨ amount = 2)

def intervalRequirement : DonationKind → DonationKind → TimeUnit × Nat
  | .whole, .whole => (.months, 6)
  | .platelets, .platelets => (.weeks, 2)
  | .platelets, .whole => (.weeks, 4)
  | .whole, .platelets => (.months, 3)

def intervalFits (earlier later : DonationKind) (unit : TimeUnit) (elapsed : Nat) : Bool :=
  let bound := intervalRequirement earlier later
  decide (unit = bound.1 ∧ bound.2 ≤ elapsed)

theorem crossKindUnits (unit : TimeUnit) (n : Nat) :
    intervalFits .platelets .whole unit n = true ↔ unit = .weeks ∧ 4 ≤ n := by
  simp [intervalFits, intervalRequirement]

theorem oppositeDirection (unit : TimeUnit) (n : Nat) :
    intervalFits .whole .platelets unit n = true ↔ unit = .months ∧ 3 ≤ n := by
  simp [intervalFits, intervalRequirement]

example : intervalFits .whole .whole .months 6 = true := by decide
example : intervalFits .whole .whole .months 5 = false := by decide
example : intervalFits .platelets .platelets .weeks 2 = true := by decide
example : intervalFits .platelets .platelets .weeks 1 = false := by decide
example : intervalFits .platelets .whole .weeks 4 = true := by decide
example : intervalFits .platelets .whole .months 4 = false := by decide
example : intervalFits .whole .platelets .months 3 = true := by decide
example : intervalFits .whole .platelets .weeks 3 = false := by decide
example : recordedAmount .whole 200 = true ∧ recordedAmount .whole 400 = true := by decide
example : recordedAmount .whole 199 = false ∧ recordedAmount .whole 401 = false := by decide
example : recordedAmount .platelets 1 = true ∧ recordedAmount .platelets 2 = true := by decide
example : recordedAmount .platelets 0 = false ∧ recordedAmount .platelets 3 = false := by decide
```

</details>

> 第二十条　市血液中心应当对采集的血液按照国家、省有关技术标准、操作规程和相关规定及时检测，登记入库，标明献血者条码、血型、品种、采血日期、有效期、储存温度、采供血机构名称等，保障血液安全。

[第 20 条 · 检测登记和标签管理 · 查看 Lean 形式化](太原市献血条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检测登记和标签管理。市血液中心须依规则及时检测、登记入库、标示所列项目并保障安全。 -/
def bloodLabelAndRegistryCompliance (followsNationalAndProvincialStandardsAndRules promptlyTested enteredInStockRegister donorBarcode bloodGroup productType collectionDate expiryDate storageTemperatureLabel collectingOrganizationName ensuresBloodSafety : Bool) : Bool :=
  followsNationalAndProvincialStandardsAndRules && promptlyTested && enteredInStockRegister && donorBarcode && bloodGroup && productType && collectionDate && expiryDate && storageTemperatureLabel && collectingOrganizationName && ensuresBloodSafety

theorem bloodLabelAndRegistryComplianceIff (followsNationalAndProvincialStandardsAndRules promptlyTested enteredInStockRegister donorBarcode bloodGroup productType collectionDate expiryDate storageTemperatureLabel collectingOrganizationName ensuresBloodSafety : Bool) :
    bloodLabelAndRegistryCompliance followsNationalAndProvincialStandardsAndRules promptlyTested enteredInStockRegister donorBarcode bloodGroup productType collectionDate expiryDate storageTemperatureLabel collectingOrganizationName ensuresBloodSafety = true ↔ followsNationalAndProvincialStandardsAndRules = true ∧ promptlyTested = true ∧ enteredInStockRegister = true ∧ donorBarcode = true ∧ bloodGroup = true ∧ productType = true ∧ collectionDate = true ∧ expiryDate = true ∧ storageTemperatureLabel = true ∧ collectingOrganizationName = true ∧ ensuresBloodSafety = true := by
  simp [bloodLabelAndRegistryCompliance, Bool.and_eq_true, and_assoc]

example : bloodLabelAndRegistryCompliance true true true true true true true true true true true = true := by decide
example : bloodLabelAndRegistryCompliance false true true true true true true true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true false true true true true true true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true false true true true true true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true false true true true true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true false true true true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true true false true true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true true true false true true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true true true true false true true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true true true true true false true true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true true true true true true false true = false := by decide
example : bloodLabelAndRegistryCompliance true true true true true true true true true true false = false := by decide
```

</details>

> 第二十三条　市血液中心对临床用血的检测、分离、包装、储存、运输等应当遵守国家、省有关技术标准、操作规程和相关规定，禁止向医疗机构提供不符合标准的血液。

[第 23 条 · 临床用血合规和禁止供应 · 查看 Lean 形式化](太原市献血条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临床用血合规和禁止供应。临床用血处理各环节遵循国家、省规定，不得向医疗机构提供不符合标准的血液。 -/
def clinicalBloodSupplyCompliance (processingMeetsNationalRules processingMeetsProvincialRules noNoncompliantBloodSupplied : Bool) : Bool :=
  processingMeetsNationalRules && processingMeetsProvincialRules && noNoncompliantBloodSupplied

theorem clinicalBloodSupplyComplianceIff (processingMeetsNationalRules processingMeetsProvincialRules noNoncompliantBloodSupplied : Bool) :
    clinicalBloodSupplyCompliance processingMeetsNationalRules processingMeetsProvincialRules noNoncompliantBloodSupplied = true ↔ processingMeetsNationalRules = true ∧ processingMeetsProvincialRules = true ∧ noNoncompliantBloodSupplied = true := by
  simp [clinicalBloodSupplyCompliance, Bool.and_eq_true, and_assoc]

example : clinicalBloodSupplyCompliance true true true = true := by decide
example : clinicalBloodSupplyCompliance false true true = false := by decide
example : clinicalBloodSupplyCompliance true false true = false := by decide
example : clinicalBloodSupplyCompliance true true false = false := by decide
```

</details>

> 第二十七条　医疗机构临床用血应当符合临床输血指征，鼓励成分输血、自体输血，并采用节血手术等先进技术，避免浪费和滥用血液。

[第 27 条 · 临床用血管理节选 · 查看 Lean 形式化](太原市献血条例.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临床用血管理节选。医疗机构临床用血须符合临床输血指征并避免浪费、滥用。本模型核对规范性条件及资源管理。 -/
def clinicalBloodUseGovernance (meetsIndications waste misuse : Bool) : Bool :=
  meetsIndications && !waste && !misuse
theorem clinicalBloodUseGovernanceIff (meetsIndications waste misuse : Bool) :
    clinicalBloodUseGovernance meetsIndications waste misuse = true ↔
    meetsIndications = true ∧ waste = false ∧ misuse = false := by
  cases meetsIndications <;> cases waste <;> cases misuse <;> decide
example : clinicalBloodUseGovernance true false false = true := by decide
example : clinicalBloodUseGovernance true true false = false := by decide
```

</details>

> 第三十二条　在本市献血的献血者及其配偶、父母、子女临床用血时，凭身份证、无偿献血证等有效证件享受下列优惠用血：
> （一）自献血之日起，五年内献血者按献血量的五倍免费用血；五年后按献血量的两倍免费用血；献血量超过八百毫升的终身免费用血。
> （二）自献血之日起，献血者的配偶、父母、子女按献血量等量免费用血。
> （三）捐献单采血小板的，按照省有关规定执行。

[第 32 条 · 配偶父母子女的用血费用优惠 · 查看 Lean 形式化](太原市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配偶父母子女的用血费用优惠。在本市捐献全血且凭有效证件时，列明亲属按献血量享受等量免费额度 -/
def relativeAllowance (localWholeBlood eligibleRelative validDocuments : Bool)
    (donatedMl : Nat) : Option Nat :=
  if localWholeBlood && eligibleRelative && validDocuments then some donatedMl else none

theorem relativeAllowanceMatchesDonation (donatedMl : Nat) :
    relativeAllowance true true true donatedMl = some donatedMl := by
  rfl

example : relativeAllowance true true true 400 = some 400 := by decide
example : relativeAllowance true true false 400 = none := by decide
example : relativeAllowance true false true 400 = none := by decide
```

</details>

> 第三十三条　献血者及其配偶、父母、子女免交临床用血费用的，免费部分在就诊的医疗机构予以核销；医疗机构不具备核销条件的，凭身份证、无偿献血证等有效证件到市血液中心报销。

[第 33 条 · 免费用血费用核销 · 查看 Lean 形式化](太原市献血条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免费用血费用核销。有免费待遇时先依据就诊机构能否核销确定途径，无法在就诊机构核销时凭有效证件到市血液中心报销 -/
inductive Settlement where
  | hospital | cityBloodCenter
  deriving DecidableEq

def settlement (freeEligible hospitalCanSettle validDocuments : Bool) :
    Option Settlement :=
  if freeEligible then
    if hospitalCanSettle then some .hospital
    else if validDocuments then some .cityBloodCenter
    else none
  else none

theorem centerReimbursementWhenHospitalCannotSettle (validDocuments : Bool) :
    settlement true false validDocuments = some .cityBloodCenter ↔
      validDocuments = true := by
  cases validDocuments <;> decide

example : settlement true false true = some .cityBloodCenter := by decide
example : settlement true false false = none := by decide
example : settlement true true true = some .hospital := by decide
```

</details>

> 第四十九条　驻并部队血站的采血、供血工作按照部队有关规定执行。

[第 49 条 · 驻并部队血站适用规则 · 查看 Lean 形式化](太原市献血条例.lean#L195)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驻并部队血站适用规则。驻太原部队血站的采血、供血工作适用部队有关规定。 -/
inductive MilitaryBloodStationTask where
  | collection | supply | other
  deriving DecidableEq
def militaryBloodStationRulesApply (localMilitaryBloodStation : Bool) (task : MilitaryBloodStationTask) : Bool :=
  localMilitaryBloodStation && (task != .other)
theorem militaryBloodStationReference (localMilitaryBloodStation : Bool) (task : MilitaryBloodStationTask) :
    militaryBloodStationRulesApply localMilitaryBloodStation task = true ↔
    localMilitaryBloodStation = true ∧ (task = .collection ∨ task = .supply) := by
  cases localMilitaryBloodStation <;> cases task <;> decide
example : militaryBloodStationRulesApply true .collection = true := by decide
example : militaryBloodStationRulesApply true .other = false := by decide
```

</details>

### [太原市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第二十一条　推行净菜上市、洁净农副产品进城。
> 果蔬批发市场、集贸市场的经营者或者管理者，应当配置果蔬垃圾就地处置设施。

[第 21 条 · 市场的果蔬垃圾就地处置设施 · 查看 Lean 形式化](太原市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场的果蔬垃圾就地处置设施。果蔬批发市场或集贸市场的经营者或者管理者须配置就地处置设施。 -/
def produceFacilityDuty (wholesaleMarket bazaar operator manager : Bool) : Bool :=
  (wholesaleMarket || bazaar) && (operator || manager)

theorem produceFacilityDutyRequirements (wholesale bazaar operator manager : Bool) :
    produceFacilityDuty wholesale bazaar operator manager = true ↔
      (wholesale = true ∨ bazaar = true) ∧ (operator = true ∨ manager = true) := by
  simp [produceFacilityDuty, Bool.and_eq_true, Bool.or_eq_true]

example : produceFacilityDuty true false true false = true := by decide
example : produceFacilityDuty false true false true = true := by decide
example : produceFacilityDuty false false true true = false := by decide
example : produceFacilityDuty true false false false = false := by decide
```

</details>

> 第三十二条　生活垃圾应当按照以下方式进行分类处置：
> （一）可回收物应当由依法设立的再生资源回收企业进行再生处置；
> （二）有害垃圾应当进行无害化处置，其中经过分类的危险废物，由取得危险废物经营许可证的单位进行无害化处置；
> （三）厨余垃圾应当按照规定进行就地就近生化处置或者交由符合规定的单位集中处置；
> （四）其他垃圾应当按照规定进行无害化、资源化处置。

[第 32 条 · 第三项厨余垃圾分类处置 · 查看 Lean 形式化](太原市生活垃圾分类管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项厨余垃圾分类处置。按照规定就地就近进行生化处置，或者交由符合规定的单位集中处置。 -/
def kitchenWasteDisposal (localBiochemical compliantLocal centralized compliantUnit : Bool) : Bool :=
  (localBiochemical && compliantLocal) || (centralized && compliantUnit)

theorem kitchenWasteDisposalRequirements (localTreatment localComplies centralized unitComplies : Bool) :
    kitchenWasteDisposal localTreatment localComplies centralized unitComplies = true ↔
      (localTreatment = true ∧ localComplies = true) ∨
        (centralized = true ∧ unitComplies = true) := by
  simp [kitchenWasteDisposal, Bool.and_eq_true, Bool.or_eq_true]

example : kitchenWasteDisposal true true false false = true := by decide
example : kitchenWasteDisposal false false true true = true := by decide
example : kitchenWasteDisposal true false true false = false := by decide
```

</details>

### [太原市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb)

索引公布日 2017-12-04，施行日 2018-05-01。

> 第十八条　电动自行车所有权发生转移，当事人办理转移登记的，应当向公安机关交通管理部门提交下列材料，并交验车辆。
> 1.  原车辆所有人和现车辆所有人的身份证明；
> 2.  原车辆的号牌、行驶证；
> 3.  车辆所有权转移的有关证明、凭证。
> 实行过渡期管理的电动自行车不得转移登记。

[第 18 条 · 电动自行车所有权转移后申请转移登记 · 查看 Lean 形式化](太原市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车所有权转移后申请转移登记。提交原车主与现车主身份证明、原号牌与行驶证、所有权转移证明凭证并交验车辆，过渡期车辆不得办理转移登记 -/
def transferRegistrationConditions
    (previousOwnerId currentOwnerId originalPlate originalPermit transferEvidence
      vehiclePresented transitional : Bool) : Bool :=
  !transitional && previousOwnerId && currentOwnerId && originalPlate &&
    originalPermit && transferEvidence && vehiclePresented

theorem transitionVehicleCannotBeRegisteredForTransfer
    (previousOwnerId currentOwnerId originalPlate originalPermit transferEvidence
      vehiclePresented : Bool) :
    transferRegistrationConditions previousOwnerId currentOwnerId originalPlate
      originalPermit transferEvidence vehiclePresented true = false := by
  simp [transferRegistrationConditions]

example : transferRegistrationConditions true true true true true true false = true := rfl
example : transferRegistrationConditions true true true true true true true = false := rfl
example : transferRegistrationConditions true true true true true false false = false := rfl
```

</details>

> 第二十三条　电动自行车应当经登记并取得公安机关交通管理部门核发的有效号牌、行驶证后，方可上道路行驶。

[第 23 条 · 电动自行车上道路行驶的登记证牌条件 · 查看 Lean 形式化](太原市电动自行车管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车上道路行驶的登记证牌条件。上道路行驶前须登记，并取得公安机关交通管理部门核发的有效号牌及行驶证 -/
def roadUseCredentialConditions (registered validOfficialPlate officialPermit : Bool) : Bool :=
  registered && validOfficialPlate && officialPermit

theorem roadUseRequiresRegistrationAndBothCredentials
    (registered validOfficialPlate officialPermit : Bool)
    (h : roadUseCredentialConditions registered validOfficialPlate officialPermit = true) :
    registered = true ∧ validOfficialPlate = true ∧ officialPermit = true := by
  cases registered <;> cases validOfficialPlate <;> cases officialPermit <;>
    simp_all [roadUseCredentialConditions]

example : roadUseCredentialConditions true true true = true := rfl
example : roadUseCredentialConditions true true false = false := rfl
example : roadUseCredentialConditions true false true = false := rfl
```

</details>

> 第二十七条　鼓励电动自行车驾驶人采取下列措施，保护人身和财产安全：
> 1.  佩戴安全头盔;
> （二）加装定位装置；
> （三）其他安全措施。

[第 27 条 · 全文 · 查看 Lean 形式化](太原市电动自行车管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。鼓励电动自行车驾驶人佩戴头盔、加装定位或采取其他安全措施。 -/
def electricBikeSafetyEncouragement27 (electricBicycleRider safetyHelmet locationDevice otherSafetyMeasure : Bool) : Bool := electricBicycleRider && (safetyHelmet || locationDevice || otherSafetyMeasure)
theorem electricBikeSafetyEncouragement27Positive : electricBikeSafetyEncouragement27 true false true false = true := rfl
example : electricBikeSafetyEncouragement27 true false true false = true := rfl
example : electricBikeSafetyEncouragement27 false false true false = false := rfl
```

</details>

### [太原市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b)

索引公布日 2025-12-02，施行日 2026-05-01。

> 第十八条　电梯使用单位是指实际行使电梯使用管理权的单位。符合下列情形之一的为电梯使用单位：
> （一）新安装未移交所有权人的，建设单位是电梯使用单位；
> （二）所有权人自行管理的，所有权人为电梯使用单位，电梯属于多个所有权人共有且自行管理的，共有人还应当书面约定电梯管理的实际负责人；
> （三）所有权人以出租、出借等方式转移含有电梯的场所使用权的，所有权人为电梯使用单位，法律另有规定或者当事人另有约定的，从其规定或者约定；
> （四）所有权人委托物业服务人、维护保养单位或者其他管理人管理电梯的，受托人为电梯使用单位。
> 除上述情形之外无法确定电梯使用单位的，电梯所在地乡（镇）人民政府、街道办事处应当指导、协调和督促所有权人确定电梯使用单位。
> 未确定使用单位的电梯不得投入使用。

[第 18 条 · 出租、出借等移转场所使用权时认定电梯使用单位 · 查看 Lean 形式化](太原市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租、出借等移转场所使用权时认定电梯使用单位。移转含电梯场所使用权时默认由所有权人担任，法律另有规定或者当事人另有约定的，从其规定或者约定 -/
def transferUsesDefaultOwner (legalException specialAgreement : Bool) : Bool :=
  !(legalException || specialAgreement)

theorem transferWithLegalExceptionHasNoDefault (specialAgreement : Bool) :
    transferUsesDefaultOwner true specialAgreement = false := by
  rfl

example : transferUsesDefaultOwner false false = true := by decide
example : transferUsesDefaultOwner false true = false := by decide
```

</details>

> 第二十五条　经业主共同决定，住宅专项维修资金可以用于住宅电梯的更新、改造、修理；未缴存住宅专项维修资金或者专项维修资金余额不足的，电梯更新、改造、修理所需费用由业主协商承担、自行筹集或者续交该专项维修资金后申请使用。

[第 25 条 · 住宅电梯更新、改造、修理的维修资金条件 · 查看 Lean 形式化](太原市电梯安全管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅电梯更新、改造、修理的维修资金条件。业主共同决定后可以使用住宅专项维修资金，未缴存或者余额不足时适用费用筹措途径 -/
def canUseExistingRepairFunds (ownersDecided deposited sufficientBalance : Bool) : Bool :=
  (ownersDecided && deposited) && sufficientBalance

theorem insufficientBalanceBlocksDirectUse (ownersDecided deposited : Bool) :
    canUseExistingRepairFunds ownersDecided deposited false = false := by
  simp [canUseExistingRepairFunds]

example : canUseExistingRepairFunds true true true = true := by decide
example : canUseExistingRepairFunds true true false = false := by decide
example : canUseExistingRepairFunds false true true = false := by decide
```

</details>

> 第五十三条　本条例自2026年5月1日起施行。

[第 53 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [太原市禁止燃放烟花爆竹的规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e)

施行日 1994-09-01。

> 第八条　无行为能力人违反本规定，限制行为能力人违反本规定本人没有经济收入的，损害赔偿责任由其监护人承担。

[第 8 条 · 监护人的损害赔偿责任 · 查看 Lean 形式化](太原市禁止燃放烟花爆竹的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监护人的损害赔偿责任。违法者无行为能力，或者违法者为限制行为能力人且本人没有经济收入，触发本条的监护人赔偿规则 -/
inductive Capacity
  | none | limited | full
  deriving DecidableEq

def guardianCompensation (violation : Bool) (capacity : Capacity)
    (hasIncome : Bool) : Prop :=
  violation = true ∧
    (capacity = .none ∨ (capacity = .limited ∧ hasIncome = false))

theorem limitedWithIncome_notGuardianCompensation (violation : Bool) :
    ¬ guardianCompensation violation .limited true := by
  simp [guardianCompensation]

example : guardianCompensation true .none true := by
  unfold guardianCompensation
  decide

example : guardianCompensation true .limited false := by
  unfold guardianCompensation
  decide

example : ¬ guardianCompensation false .none false := by
  unfold guardianCompensation
  decide
```

</details>

> 第十条　对违反本规定燃放、销售、运入烟花爆竹的行为，单位和公民均可以劝阻、举报；举报有功的，由人民政府给予表彰或奖励。

[第 10 条 · 有功举报的表彰或奖励 · 查看 Lean 形式化](太原市禁止燃放烟花爆竹的规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有功举报的表彰或奖励。人民政府应当对举报有功者给予表彰或者奖励 -/
def reportRecognition (meritorious commendation reward : Bool) : Prop :=
  meritorious = true → commendation = true ∨ reward = true

theorem reportRecognition_iff (commendation reward : Bool) :
    reportRecognition true commendation reward ↔
      (commendation || reward) = true := by
  unfold reportRecognition
  cases commendation <;> cases reward <;> decide

example : reportRecognition true true false := by
  unfold reportRecognition
  decide

example : reportRecognition true false true := by
  unfold reportRecognition
  decide

example : ¬ reportRecognition true false false := by
  unfold reportRecognition
  decide
```

</details>

### [太原市科学技术经费投入和管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000)

国家库快照版本 4028abcc6127779301612871f3143000。

> 第十六条　企业每年应当从销售收入总额中提取一定比例的经费用于技术开发。科技型企业和高新技术企业提取的比例应当不低于3％，其他企业不低于1％。
> 企业的技术开发费用可按实际发生额计入成本。

[第 16 条 · 企业年度技术开发经费提取 · 查看 Lean 形式化](太原市科学技术经费投入和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业年度技术开发经费提取。科技型企业和高新技术企业的提取下限为销售收入总额的百分之三，其他企业为百分之一。 -/
def annualDevelopmentAllocation (technologyEnterprise highTechEnterprise : Bool)
    (sales allocation : Nat) : Prop :=
  (if technologyEnterprise || highTechEnterprise then 3 else 1) * sales ≤
    100 * allocation

theorem designatedEnterpriseMeetsMinimumAtThreePercent
    (technologyEnterprise highTechEnterprise : Bool) (sales allocation : Nat)
    (designated : (technologyEnterprise || highTechEnterprise) = true)
    (exactAllocation : 100 * allocation = 3 * sales) :
    annualDevelopmentAllocation technologyEnterprise highTechEnterprise sales allocation := by
  simp [annualDevelopmentAllocation, designated, exactAllocation]

example : annualDevelopmentAllocation false true 100 3 := by
  unfold annualDevelopmentAllocation
  decide

example : ¬ annualDevelopmentAllocation true false 100 2 := by
  unfold annualDevelopmentAllocation
  decide

example : annualDevelopmentAllocation false false 100 1 := by
  unfold annualDevelopmentAllocation
  decide
```

</details>

> 第十八条　技术进步先进企业和高新技术企业的固定资产折旧率可按10－20％执行。
> 技术开发型科研机构应当提取固定资产折旧费，扩大科技经费积累。

[第 18 条 · 指定企业的固定资产折旧率 · 查看 Lean 形式化](太原市科学技术经费投入和管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定企业的固定资产折旧率。技术进步先进企业和高新技术企业可以在百分之十至百分之二十的区间执行固定资产折旧率。 -/
def eligibleDepreciationRate (advancedEnterprise highTechEnterprise : Bool)
    (rateBasisPoints : Nat) : Prop :=
  (advancedEnterprise || highTechEnterprise) = true ∧
    1000 ≤ rateBasisPoints ∧ rateBasisPoints ≤ 2000

theorem depreciationRangeIncludesEndpoints (advancedEnterprise highTechEnterprise : Bool)
    (eligible : (advancedEnterprise || highTechEnterprise) = true) :
    eligibleDepreciationRate advancedEnterprise highTechEnterprise 1000 ∧
      eligibleDepreciationRate advancedEnterprise highTechEnterprise 2000 :=
  ⟨⟨eligible, by decide, by decide⟩, ⟨eligible, by decide, by decide⟩⟩

example : eligibleDepreciationRate true false 1500 := by
  unfold eligibleDepreciationRate
  decide

example : ¬ eligibleDepreciationRate false true 2001 := by
  unfold eligibleDepreciationRate
  decide

example : ¬ eligibleDepreciationRate false false 1500 := by
  unfold eligibleDepreciationRate
  decide
```

</details>

### [太原市科技资源开放共享条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b)

施行日 2011-01-01。

> 第十条　科技资源拥有者提供科技资源共享服务享有下列权利，并履行相应义务：
> （一）科技资源的所有权和其他权利受法律保护；
> （二）按照本条例第九条的规定收取费用；
> （三）提供共享服务达到考核要求的，可以获得财政资金的运行补贴和升级改造补助费；
> （四）具备保管、维护科技资源的技术水平、专业人员、相关设施以及管理制度等条件，保持科技资源的完好正常，保证用户使用；
> （五）为用户保守技术秘密。

[第 10 条 · 第三项财政补助 · 查看 Lean 形式化](太原市科技资源开放共享条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项财政补助。科技资源拥有者提供共享服务达到考核要求后，可以获得财政资金运行补贴和升级改造补助费 -/
def subsidyEligibility (providesSharedServices meetsAssessment : Bool) : Bool :=
  providesSharedServices && meetsAssessment

theorem subsidyEligibility_iff (providesSharedServices meetsAssessment : Bool) :
    subsidyEligibility providesSharedServices meetsAssessment = true ↔
      providesSharedServices = true ∧ meetsAssessment = true := by
  simp [subsidyEligibility]

example : subsidyEligibility true true = true := by decide
example : subsidyEligibility true false = false := by decide
```

</details>

> 第十一条　科技资源使用者享有下列权利，并履行相应义务：
> （一）依法使用共享科技资源的权利；
> （二）除法律另有规定或者双方当事人另有约定外，对利用共享科技资源形成的成果和新的科技资源，具有所有权；
> （三）按照本条例第九条的规定支付费用；
> （四）合理、妥善使用科技资源，采取有效保护和管理措施，防止科技资源的损毁或者丢失；
> （五）不得侵犯科技资源拥有者的知识产权和相关权益。

[第 11 条 · 第二项成果和新资源所有权 · 查看 Lean 形式化](太原市科技资源开放共享条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项成果和新资源所有权。利用共享资源形成的成果和新的科技资源原则上归使用者所有，法律另有规定或双方另有约定时从其规定或约定 -/
def defaultOwnership (formedUsingSharedResources lawProvidesOtherwise
    partiesAgreeOtherwise : Bool) : Bool :=
  formedUsingSharedResources && !lawProvidesOtherwise && !partiesAgreeOtherwise

theorem defaultOwnership_iff (formedUsingSharedResources lawProvidesOtherwise partiesAgreeOtherwise : Bool) :
    defaultOwnership formedUsingSharedResources lawProvidesOtherwise partiesAgreeOtherwise = true ↔
      formedUsingSharedResources = true ∧ lawProvidesOtherwise = false ∧
        partiesAgreeOtherwise = false := by
  simp [defaultOwnership, and_assoc]

example : defaultOwnership true false false = true := by decide
example : defaultOwnership true true false = false := by decide
example : defaultOwnership true false true = false := by decide
```

</details>

### [太原市科技风险投资促进条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d)

施行日 2009-07-01。

> 第十一条　科技风险投资机构可以从事以下业务：
> （一）开展向高新技术企业和科技型中小企业的风险投资业务；
> （二）代理其他科技风险投资机构或者个人的风险投资业务；
> （三）为科技型创业企业提供创业管理服务；
> （四）提供科技风险投资咨询服务；
> （五）法律、法规许可的其他业务。

[第 11 条 · 科技风险投资机构的许可业务 · 查看 Lean 形式化](太原市科技风险投资促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技风险投资机构的许可业务。前四项按列明的类型建模，其他业务须得到法律或法规许可 -/
inductive BusinessKind where
  | investmentInEligibleEnterprise
  | agencyInvestment
  | startupManagement
  | investmentConsulting
  | other

def permittedBusiness (business : BusinessKind) (lawOrRegulationPermits : Bool) : Bool :=
  match business with
  | .other => lawOrRegulationPermits
  | _ => true

theorem otherBusinessRequiresLegalPermission (permitted : Bool) :
    permittedBusiness .other permitted = permitted := by rfl

example : permittedBusiness .agencyInvestment false = true := by decide
example : permittedBusiness .other false = false := by decide
example : permittedBusiness .other true = true := by decide
```

</details>

> 第十六条　科技风险投资机构对单个企业的投资不得超过科技风险投资机构总资产的30%。

[第 16 条 · 对单个企业的投资比例上限 · 查看 Lean 形式化](太原市科技风险投资促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对单个企业的投资比例上限。以同一单位的非负整数金额交叉相乘核验投资额是否超过总资产的百分之三十 -/
def individualInvestmentWithinCap (investment totalAssets : Nat) : Prop :=
  100 * investment ≤ 30 * totalAssets

theorem capAtOneHundred (investment : Nat) :
    individualInvestmentWithinCap investment 100 ↔ investment ≤ 30 := by
  unfold individualInvestmentWithinCap
  omega

example : individualInvestmentWithinCap 30 100 := by
  unfold individualInvestmentWithinCap
  decide
example : ¬ individualInvestmentWithinCap 31 100 := by
  unfold individualInvestmentWithinCap
  decide
```

</details>

> 第四十一条　符合规定的个人投资者享受与科技风险投资机构相同的政策支持。

[第 41 条 · 全文 · 查看 Lean 形式化](太原市科技风险投资促进条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。符合规定的个人投资者享受同等科创风投支持。 -/
def individualVentureSupport41 (individualInvestor meetsRequirements sameSupportAsVentureInstitution : Bool) : Bool := individualInvestor && meetsRequirements && sameSupportAsVentureInstitution
theorem individualVentureSupport41Positive : individualVentureSupport41 true true true = true := rfl
example : individualVentureSupport41 true true true = true := rfl
example : individualVentureSupport41 true false true = false := rfl
```

</details>

### [太原市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01)

按索引 2024-08-09 公布版本，2024-08-09 施行。

> 第四十四条　列入常务委员会会议议程的法规案，经常务委员会会议审议后，应当将法规草案及其起草、修改的说明向社会公布，征求意见。但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见情况应当向社会通报。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](太原市立法条例.lean#L13)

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

### [太原市终身教育促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9)

施行日 2017-03-02。

> 第二条　本条例适用于本市行政区域内除现代国民教育体系外的终身教育活动。
> 本条例所称终身教育，是指由国家机关、社会团体、企业事业单位、民办非企业等组织依托各类教育资源开展的社区教育、职工教育和农村成人教育等活动。
> 本条例所称社区教育，是指面向社区内居民开展的以丰富居民精神文化生活、优化社区人文环境、构建和谐社区为主的教育活动。
> 本条例所称职工教育，是指依照岗位规范对国家机关、社会团体、企业事业单位、民办非企业单位等在职人员开展的以专业知识、职业技能培训为主的教育活动。
> 本条例所称农村成人教育，是指以农村实用技术培训和农村剩余劳动力转移就业培训为主的教育活动。

[第 2 条 · 地域与教育体系适用范围 · 查看 Lean 形式化](太原市终身教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与教育体系适用范围。本市行政区域内的终身教育活动适用本条例，但现代国民教育体系内的活动除外 -/
def withinLifelongEducationScope (inTaiyuan lifelongActivity inModernEducationSystem : Bool) : Bool :=
  inTaiyuan && lifelongActivity && !inModernEducationSystem

theorem modernEducationSystemExcluded (inTaiyuan lifelongActivity : Bool) :
    withinLifelongEducationScope inTaiyuan lifelongActivity true = false := by
  simp [withinLifelongEducationScope]

example : withinLifelongEducationScope true true false = true := by decide
example : withinLifelongEducationScope true true true = false := by decide
example : withinLifelongEducationScope false true false = false := by decide
```

</details>

> 第二十六条　图书馆、博物馆、科技馆、文化馆（群艺馆）、体育馆、美术馆、工人文化宫、青少年活动中心、妇女儿童活动中心、老年人活动中心等公益性设施应当扩大免费开放的范围，开展有益于提高市民素质的公益活动。

[第 26 条 · 公益性设施开放与活动 · 查看 Lean 形式化](太原市终身教育促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益性设施开放与活动。公益性设施须扩大免费开放范围，并开展有益于提高市民素质的公益活动 -/
def publicFacilityDutiesSatisfied
    (isPublicFacility expandedFreeAccess heldQualifyingPublicActivity : Bool) : Bool :=
  !isPublicFacility || (expandedFreeAccess && heldQualifyingPublicActivity)

theorem freeAccessExpansionAloneInsufficient :
    publicFacilityDutiesSatisfied true true false = false := by decide

example : publicFacilityDutiesSatisfied true true true = true := by decide
example : publicFacilityDutiesSatisfied true false true = false := by decide
```

</details>

### [太原市绿色转型促进条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3)

施行日 2009-05-01。

> 第二十一条　实行主体功能区制度。依据生态环境承载力评价报告，确定优化开发区、重点开发区、限制开发区、禁止开发区，按照功能区划要求，制定功能区内经济社会发展规划及区域开发建设规划。对不符合生态环境承载力、功能区划要求的污染企业实施淘汰或者异地搬迁改造；对重要水资源涵养区、水土保护重点预防区等重要生态功能区的生态系统进行保护与修复。

[第 21 条 · 污染企业的处置 · 查看 Lean 形式化](太原市绿色转型促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染企业的处置。对经判定不符合生态环境承载力、功能区划要求的污染企业实施淘汰或者异地搬迁改造 -/
def meetsEnterpriseDispositionRule
    (pollutingEnterprise requirementsNotMet phasedOut relocatedAndUpgraded : Bool) : Bool :=
  !(pollutingEnterprise && requirementsNotMet) || phasedOut || relocatedAndUpgraded

theorem noMeasureFailsWhenRequired (phasedOut relocatedAndUpgraded : Bool) :
    meetsEnterpriseDispositionRule true true phasedOut relocatedAndUpgraded =
      (phasedOut || relocatedAndUpgraded) := by
  rfl

example : meetsEnterpriseDispositionRule true true false false = false := by decide
example : meetsEnterpriseDispositionRule true true true false = true := by decide
example : meetsEnterpriseDispositionRule true true false true = true := by decide
```

</details>

> 第二十四条　营业性炉灶、茶（浴）炉、土小锅炉以及产热量在规定标准以下的锅炉禁止燃用原煤，推广使用太阳能、天然气、煤气、液化气、型煤等清洁能源。
> 在农村积极推广使用沼气。

[第 24 条 · 禁止燃用原煤 · 查看 Lean 形式化](太原市绿色转型促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止燃用原煤。营业性炉灶、茶浴炉、土小锅炉以及产热量在规定标准以下的锅炉禁止燃用原煤 -/
inductive HeatingAppliance where
  | commercialStove
  | teaOrBathFurnace
  | smallTraditionalBoiler
  | otherBoiler (heatBelowSpecifiedStandard : Bool)
  | other

def subjectToRawCoalBan : HeatingAppliance → Bool
  | .commercialStove | .teaOrBathFurnace | .smallTraditionalBoiler => true
  | .otherBoiler below => below
  | .other => false

def violatesRawCoalBan (appliance : HeatingAppliance) (burnsRawCoal : Bool) : Bool :=
  subjectToRawCoalBan appliance && burnsRawCoal

theorem belowStandardCoalBoilerProhibited (burnsRawCoal : Bool) :
    violatesRawCoalBan (.otherBoiler true) burnsRawCoal = burnsRawCoal := by
  rfl

example : violatesRawCoalBan (.otherBoiler true) true = true := by decide
example : violatesRawCoalBan (.otherBoiler false) true = false := by decide
example : violatesRawCoalBan .commercialStove false = false := by decide
```

</details>

> 第二十五条　对建筑、开采矿、物流、发电、煤焦、冶炼、水泥、电石等容易产生粉尘、噪声的行业，执行扬尘、粉尘、噪声污染排放标准及控制污染的操作规程。

[第 25 条 · 全文 · 查看 Lean 形式化](太原市绿色转型促进条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。所列易扬尘粉尘噪声行业应遵守排放标准和控制规程。 -/
def pollutingIndustryStandards25 (enumeratedDustOrNoiseIndustry followsDustStandard followsNoiseStandard followsControlProcedures : Bool) : Bool := enumeratedDustOrNoiseIndustry && followsDustStandard && followsNoiseStandard && followsControlProcedures
theorem pollutingIndustryStandards25Positive : pollutingIndustryStandards25 true true true true = true := rfl
example : pollutingIndustryStandards25 true true true true = true := rfl
example : pollutingIndustryStandards25 true true true false = false := rfl
```

</details>

### [太原市老年人权益保障办法](https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853)

索引公布日 2018-12-05，施行日 2018-12-05。

> 第一条　为保障老年人合法权益，使老年人逐步实现老有所养、老有所医、老有所学、老有所为、老有所乐，根据《中华人民共和国老年人权益保障法》《山西省实施\<中华人民共和国老年人权益保障法\>办法》和其他有关法律、法规，结合本市实际，制定本办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](太原市老年人权益保障办法.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以保障老年人合法权益为目的，涵盖赡养、医疗、学习、发挥作用及娱乐。 -/
inductive Goal where
  | support | healthcare | learning | contribution | recreation | other
def statedGoal : Goal → Bool
  | .support | .healthcare | .learning | .contribution | .recreation => true
  | .other => false
theorem learningIsStatedGoal : statedGoal .learning = true := by decide
example : statedGoal .support = true := by decide
example : statedGoal .other = false := by decide
```

</details>

> 第九条　赡养人应当在经济上供养老年人，保证老年人的基本生活水平不低于家庭其他成员的平均基本生活水平。

[第 9 条 · 赡养的基本生活水平下限 · 查看 Lean 形式化](太原市老年人权益保障办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赡养的基本生活水平下限。老年人基本生活水平不得低于家庭其他成员平均水平，以正人数和合计值表示平均水平 -/
def meetsLivingStandardFloor (elderLevel otherMembers totalOtherLevels : Nat) : Prop :=
  0 < otherMembers ∧ totalOtherLevels ≤ elderLevel * otherMembers

theorem belowLivingStandardFloor (elderLevel otherMembers totalOtherLevels : Nat)
    (below : elderLevel * otherMembers < totalOtherLevels) :
    ¬ meetsLivingStandardFloor elderLevel otherMembers totalOtherLevels := by
  intro meets
  exact (Nat.not_lt_of_ge meets.2) below

example : meetsLivingStandardFloor 5 2 10 := by
  unfold meetsLivingStandardFloor
  decide
example : ¬ meetsLivingStandardFloor 5 2 11 := by
  unfold meetsLivingStandardFloor
  decide
```

</details>

> 第三十一条　六十五周岁以上的老年人除享受前条规定的优待服务外，还可以享受以下待遇：
> (一)免费乘坐市内公共汽车、电车和轨道交通，具体实施办法由市人民政府制定；
> (二)就医免收普通门诊挂号费；
> (三)免费进入旅游景区。
> 七十周岁以上单独居住的老年人，需要安装有线电视的，免收安装费。

[第 31 条 · 有线电视安装费减免 · 查看 Lean 形式化](太原市老年人权益保障办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有线电视安装费减免。七十周岁以上、单独居住且需要安装有线电视的老年人免收安装费 -/
def cableInstallationFeeWaived (age : Nat) (livesAlone needsInstallation : Bool) : Prop :=
  70 ≤ age ∧ (livesAlone && needsInstallation) = true

theorem cableInstallationFeeWaiverIff (age : Nat) (alone needs : Bool) :
    cableInstallationFeeWaived age alone needs ↔
      70 ≤ age ∧ alone = true ∧ needs = true := by
  cases alone <;> cases needs <;> simp [cableInstallationFeeWaived]

example : cableInstallationFeeWaived 70 true true := by
  unfold cableInstallationFeeWaived
  decide
example : ¬ cableInstallationFeeWaived 69 true true := by
  unfold cableInstallationFeeWaived
  decide
example : ¬ cableInstallationFeeWaived 75 false true := by
  unfold cableInstallationFeeWaived
  decide
```

</details>

### [太原市艾滋病性病防治条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60)

索引公布日 2017-12-04，施行日 2017-12-04。

> 第三条　本条例所称艾滋病，是指人类免疫缺陷病毒（艾滋病病毒）引起的获得性免疫缺陷综合征。
> 本条例所称性病，是指除艾滋病之外的淋病、梅毒、非淋菌性尿道炎、尖锐湿疣、软下疳、生殖器疱疹、性病性淋巴肉芽肿以及国家规定的其他性传播疾病。

[第 3 条 · 法律定义 · 查看 Lean 形式化](太原市艾滋病性病防治条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律定义。艾滋病系法定综合征；性病为艾滋病之外的法定列举疾病。 -/
def diseaseClassification3 (aidsSyndrome linkedToHiv otherCaseIsAids listedOrNationalSti : Bool) : Bool := (aidsSyndrome && linkedToHiv) || (!otherCaseIsAids && listedOrNationalSti)
theorem diseaseClassification3Positive : diseaseClassification3 false false false true = true := rfl
example : diseaseClassification3 false false false true = true := rfl
example : diseaseClassification3 false false true false = false := rfl
```

</details>

> 第十八条　医疗机构和采供血机构应当对人体组织、器官、骨髓、细胞、精液、血液的捐献者和受捐者进行艾滋病病毒抗体检测。
> 艾滋病病毒感染者和艾滋病病人不得捐献人体组织、器官、骨髓、细胞、精液或者血液。但是，用于艾滋病防治科研、教学的除外。

[第 18 条 · 第二款行政限制 · 查看 Lean 形式化](太原市艾滋病性病防治条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款行政限制。感染者和病人不得捐献所列人体材料，依法用于科研教学的除外。 -/
def donationAdministrativeBan18 (infectedPerson aidsPatient coveredDonation aidsResearchOrEducation : Bool) : Bool := (infectedPerson || aidsPatient) && coveredDonation && !aidsResearchOrEducation
theorem donationAdministrativeBan18Positive : donationAdministrativeBan18 false true true false = true := rfl
example : donationAdministrativeBan18 false true true false = true := rfl
example : donationAdministrativeBan18 false true true true = false := rfl
```

</details>

> 第二十条　艾滋病病毒感染者、艾滋病病人登记结婚的，应当向对方说明患病或者感染的事实，并到医疗保健机构接受医学指导。

[第 20 条 · 行政告知义务 · 查看 Lean 形式化](太原市艾滋病性病防治条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政告知义务。登记结婚时告知对方并到医疗保健机构接受指导。 -/
def marriageHealthDisclosure20 (infectedPerson aidsPatient marriageRegistration disclosure healthGuidance : Bool) : Bool := (infectedPerson || aidsPatient) && marriageRegistration && disclosure && healthGuidance
theorem marriageHealthDisclosure20Positive : marriageHealthDisclosure20 false true true true true = true := rfl
example : marriageHealthDisclosure20 false true true true true = true := rfl
example : marriageHealthDisclosure20 false true true false true = false := rfl
```

</details>

> 第二十一条　医疗机构、疾病预防控制机构、科学研究机构对用于艾滋病诊断治疗研究的检验、医疗器械应当按规定消毒，做好污染物品的消毒处理。

[第 21 条 · 行政主体与合规 · 查看 Lean 形式化](太原市艾滋病性病防治条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政主体与合规。列举机构依法履行艾滋病诊疗研究器械和污染物的消毒管理义务。 -/
def facilityDisinfectionDuty21 (medicalInstitution diseaseControl researchOrganization coveredEquipment regulatoryTreatment : Bool) : Bool := (medicalInstitution || diseaseControl || researchOrganization) && coveredEquipment && regulatoryTreatment
theorem facilityDisinfectionDuty21Positive : facilityDisinfectionDuty21 false false true true true = true := rfl
example : facilityDisinfectionDuty21 false false true true true = true := rfl
example : facilityDisinfectionDuty21 false false true true false = false := rfl
```

</details>

> 第三十条　医疗机构、采供血机构发现艾滋病病毒感染者、艾滋病病人和性病病人，应当依法及时向当地疾病预防控制机构报告。

[第 30 条 · 全文 · 查看 Lean 形式化](太原市艾滋病性病防治条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。发现法定病例，医疗及采供血机构依法及时报当地疾控。 -/
def localHealthReporting30 (medicalInstitution bloodService coveredDiagnosisFound promptlyReportedToLocalDiseaseControl : Bool) : Bool := (medicalInstitution || bloodService) && coveredDiagnosisFound && promptlyReportedToLocalDiseaseControl
theorem localHealthReporting30Positive : localHealthReporting30 false true true true = true := rfl
example : localHealthReporting30 false true true true = true := rfl
example : localHealthReporting30 false true true false = false := rfl
```

</details>

> 第三十七条　对自愿进行艾滋病病毒抗体检测的人员实行免费咨询。对自愿并以实名进行艾滋病病毒抗体检测的人员予以免费。

[第 37 条 · 检测免费资格 · 查看 Lean 形式化](太原市艾滋病性病防治条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检测免费资格。自愿检测享免费咨询，实名自愿检测者免检测费。 -/
def voluntaryHealthFeeWaiver37 (voluntary namedApplicant coveredTest : Bool) : Bool := voluntary && namedApplicant && coveredTest
def voluntaryHealthConsultationFree37 (voluntary coveredTest : Bool) : Bool :=
  voluntary && coveredTest

example : voluntaryHealthConsultationFree37 true true = true := rfl
example : voluntaryHealthConsultationFree37 false true = false := rfl

theorem voluntaryHealthFeeWaiver37Positive : voluntaryHealthFeeWaiver37 true true true = true := rfl
example : voluntaryHealthFeeWaiver37 true true true = true := rfl
example : voluntaryHealthFeeWaiver37 true false true = false := rfl
```

</details>

> 第三十九条　农业、民政、财政等有关部门以及工会、共青团、妇联等社会团体应当扶持有劳动能力的艾滋病病毒感染者和艾滋病病人，从事力所能及的生产劳动。

[第 39 条 · 有关部门及社会团体的生产劳动扶持 · 查看 Lean 形式化](太原市艾滋病性病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门及社会团体的生产劳动扶持。条文所列部门及团体应扶持有劳动能力的艾滋病病毒感染者及病人从事力所能及的生产劳动 -/
def workSupportRequired
    (listedBody hasHiv hasAids canWork : Bool) : Bool :=
  listedBody && (hasHiv || hasAids) && canWork

theorem workSupportDutyApplies
    (listedBody hasHiv hasAids canWork : Bool)
    (body : listedBody = true) (status : (hasHiv || hasAids) = true)
    (ability : canWork = true) :
    workSupportRequired listedBody hasHiv hasAids canWork = true := by
  simp [workSupportRequired, body, status, ability]

example : workSupportRequired true false true true = true := by decide
example : workSupportRequired true true false false = false := by decide
```

</details>

> 第四十一条　任何单位和个人不得歧视艾滋病病毒感染者和艾滋病病人及其家属，不得侵犯艾滋病病毒感染者、艾滋病病人及其家属依法享有的医疗服务、劳动就业、学习和参加社会活动的权利。

[第 41 条 · 依法享有的社会活动权利 · 查看 Lean 形式化](太原市艾滋病性病防治条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法享有的社会活动权利。任何单位和个人均不得侵犯艾滋病病毒感染者、病人或其家属依法享有的参加社会活动的权利 -/
def socialParticipationInfringementProhibited
    (hasHiv hasAids familyMember lawfulRight infringes : Bool) : Bool :=
  (hasHiv || hasAids || familyMember) && lawfulRight && infringes

theorem socialParticipationRightProtected
    (hasHiv hasAids familyMember lawfulRight infringes : Bool)
    (covered : (hasHiv || hasAids || familyMember) = true)
    (right : lawfulRight = true) (act : infringes = true) :
    socialParticipationInfringementProhibited
      hasHiv hasAids familyMember lawfulRight infringes = true := by
  simp [socialParticipationInfringementProhibited, covered, right, act]

example : socialParticipationInfringementProhibited false false true true true = true := by decide
example : socialParticipationInfringementProhibited false false true false true = false := by decide
```

</details>

### [太原市财政投资评审管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab)

施行日 2011-07-01。

> 第八条　财政投资评审的内容：
> （一）项目审批文件；
> （二）项目施工图预算和招标控制价的合理性；
> （三）项目预算、竣工决（结）算；
> （四）项目工程造价的合理性；
> （五）相关财务管理制度的执行情况；
> （六）材料、设备价格及执行政府采购规定的情况；
> （七）项目资金使用管理的合法性、合理性；
> （八）项目资金使用效益评价。

[第 8 条 · 财政投资评审的列明内容 · 查看 Lean 形式化](太原市财政投资评审管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政投资评审的列明内容。审查资金使用管理的合法性和合理性，并评价项目资金使用效益 -/
def fundReviewCoversListedTopics (legality reasonableness benefits : Bool) : Bool :=
  legality && reasonableness && benefits

theorem fundReviewCoversManagementAndBenefits (legality reasonableness benefits : Bool) :
    fundReviewCoversListedTopics legality reasonableness benefits = true ↔
      legality = true ∧ reasonableness = true ∧ benefits = true := by
  cases legality <;> cases reasonableness <;> cases benefits <;> decide

example : fundReviewCoversListedTopics true true true = true := rfl
example : fundReviewCoversListedTopics true false true = false := rfl
```

</details>

> 第十二条　财政投资评审结论的效力：
> （一）是财政部门核拨款项、办理结算、批复工程竣工财务决算和交付资产的依据；
> （二）对招标控制价的评审结论是实施招标及签订合同的依据；
> （三）项目效益评审结论是安排项目资金的依据。

[第 12 条 · 招标控制价及项目效益评审结论的效力 · 查看 Lean 形式化](太原市财政投资评审管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招标控制价及项目效益评审结论的效力。控制价评审结论是实施招标及签订合同的依据，效益评审结论是安排项目资金的依据 -/
inductive ReviewConclusion where
  | tenderPriceCap | projectBenefits
inductive Decision where
  | tender | signContract | allocateProjectFunds

def isBasisUnderSelectedClauses : ReviewConclusion → Decision → Bool
  | .tenderPriceCap, .tender | .tenderPriceCap, .signContract => true
  | .projectBenefits, .allocateProjectFunds => true
  | _, _ => false

theorem reviewConclusionsHaveListedUses :
    isBasisUnderSelectedClauses .tenderPriceCap .tender = true ∧
    isBasisUnderSelectedClauses .tenderPriceCap .signContract = true ∧
    isBasisUnderSelectedClauses .projectBenefits .allocateProjectFunds = true :=
  ⟨rfl, rfl, rfl⟩

example : isBasisUnderSelectedClauses .tenderPriceCap .signContract = true := rfl
example : isBasisUnderSelectedClauses .projectBenefits .signContract = false := rfl
```

</details>

### [太原市道路交通安全管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817)

索引公布日 2019-04-08，施行日 2019-05-01。

> 第十二条　新建、改建、扩建大型建筑项目，应当由市、县(市、区)人民政府组织城乡规划、公安机关交通管理部门以及其他有关部门进行道路交通影响评价。对道路交通有不利影响的，应当提出改进措施，消除不利影响;对道路交通有重大不利影响，又无法消除的，不予批准。

[第 12 条 · 大型建筑项目道路交通影响评价后的不予批准 · 查看 Lean 形式化](太原市道路交通安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型建筑项目道路交通影响评价后的不予批准。新建、改建、扩建的大型建筑项目有重大且无法消除的交通不利影响时不予批准 -/
def refuseForImpact (coveredProject majorAdverseImpact removable : Bool) : Bool :=
  coveredProject && majorAdverseImpact && !removable

theorem requiresScopeAndUnremovableMajorImpact (covered major removable : Bool) :
    refuseForImpact covered major removable = true ↔
      covered = true ∧ major = true ∧ removable = false := by
  cases covered <;> cases major <;> cases removable <;> decide

example : refuseForImpact true true false = true := rfl
example : refuseForImpact true true true = false := rfl
```

</details>

> 第十八条　机动车驾驶人吸食、注射毒品或者长期服用国家管制的精神药品或者麻醉药品成瘾尚未戒除的，不得驾驶机动车。

[第 18 条 · 行政禁驾 · 查看 Lean 形式化](太原市道路交通安全管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政禁驾。法定吸食注射毒品或未戒除受管制药品成瘾的机动车驾驶人不得驾驶。 -/
def motorDrivingRestriction18 (motorVehicleDriver usedIllegalDrugs unresolvedControlledMedicationDependence : Bool) : Bool := motorVehicleDriver && (usedIllegalDrugs || unresolvedControlledMedicationDependence)
theorem motorDrivingRestriction18Positive : motorDrivingRestriction18 true false true = true := rfl
example : motorDrivingRestriction18 true false true = true := rfl
example : motorDrivingRestriction18 true false false = false := rfl
```

</details>

> 第二十四条　损坏道路交通安全设施的责任人应当承担恢复原状或者赔偿责任。
> 责任人要求自行恢复原状的，应当征得公安机关交通管理部门同意，并经公安机关交通管理部门验收合格后方可安装。
> 责任人缴纳赔偿费用的数额，应当依据评估机构出具的评估报告和成本进行赔偿。

[第 24 条 · 损坏道路交通安全设施的责任人自行恢复并安装 · 查看 Lean 形式化](太原市道路交通安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损坏道路交通安全设施的责任人自行恢复并安装。在责任人要求自行恢复的情形，安装前须获得公安机关交通管理部门同意并经该部门验收合格 -/
def meetsInstallationConditions (consent accepted : Bool) : Bool :=
  consent && accepted

theorem installationRequiresConsentAndAcceptance (consent accepted : Bool) :
    meetsInstallationConditions consent accepted = true ↔
      consent = true ∧ accepted = true := by
  cases consent <;> cases accepted <;> decide

example : meetsInstallationConditions true true = true := rfl
example : meetsInstallationConditions true false = false := rfl
```

</details>

> 第二十七条　禁止下列车辆在快速路、高架道路或者上跨式立交桥通行：
> 1.  特型机动车、中型和重型专项作业车、轮式专用机械车以及运输危险物品的车辆；
> 2.  悬挂教练汽车号牌和试验用临时行驶车号牌的机动车；
> 3.  铰接式客车、拖挂施工机具的车辆、专项作业车;
> 4.  非机动车；
> （五）根据道路通行管理需要禁止通行的其他车辆。

[第 27 条 · 全文 · 查看 Lean 形式化](太原市道路交通安全管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。快速路高架及上跨立交禁止所列车辆通行。 -/
def limitedRoadVehicleBan27 (expressRoad elevatedRoad overpass specialVehicle trainingOrTestPlate articulatedOrConstructionTrailer nonMotorized otherDesignated : Bool) : Bool := (expressRoad || elevatedRoad || overpass) && (specialVehicle || trainingOrTestPlate || articulatedOrConstructionTrailer || nonMotorized || otherDesignated)
theorem limitedRoadVehicleBan27Positive : limitedRoadVehicleBan27 false false true false false false true false = true := rfl
example : limitedRoadVehicleBan27 false false true false false false true false = true := rfl
example : limitedRoadVehicleBan27 false false false false false false true false = false := rfl
```

</details>

### [太原市雷电灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef)

索引公布日 2024-08-09，施行日 2024-08-09。

> 第十三条　新建、改建、扩建建（构）筑物场所或者设施的防雷装置，应当与主体工程同时设计、同时施工、同时投入使用。

[第 13 条 · 新建、改建或扩建项目的防雷装置与主体工程的进度关系 · 查看 Lean 形式化](太原市雷电灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建或扩建项目的防雷装置与主体工程的进度关系。以三个独立布尔值核验设计、施工和投入使用各阶段是否同时 -/
def lightningWorkSynchronized (designTogether buildTogether commissionTogether : Bool) : Bool :=
  designTogether && buildTogether && commissionTogether

theorem synchronizationFailsOnDifferentCommissioning (designTogether buildTogether : Bool) :
    lightningWorkSynchronized designTogether buildTogether false = false := by
  cases designTogether <;> cases buildTogether <;> rfl

example : lightningWorkSynchronized true true true = true := rfl
example : lightningWorkSynchronized true false true = false := rfl
```

</details>

> 第十六条　房屋建筑、市政基础设施、公路、水路、铁路、民航、水利、电力、核电、通信等建设工程的主管部门，负责相应领域内建设工程的防雷管理。

[第 16 条 · 全文 · 查看 Lean 形式化](太原市雷电灾害防御条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。所列工程主管部门管理本领域建设工程防雷。 -/
def lightningDepartmentDuty16 (competentDepartment constructionProject withinAssignedSector : Bool) : Bool := competentDepartment && constructionProject && withinAssignedSector
theorem lightningDepartmentDuty16Positive : lightningDepartmentDuty16 true true true = true := rfl
example : lightningDepartmentDuty16 true true true = true := rfl
example : lightningDepartmentDuty16 true true false = false := rfl
```

</details>

> 第十七条　建设工程设计、施工、监理、检测单位以及业主单位等承担防雷工程质量安全责任。

[第 17 条 · 全文 · 查看 Lean 形式化](太原市雷电灾害防御条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。建设防雷工程质量安全责任由法定参与单位承担。 -/
def lightningProjectResponsibility17 (designer contractor supervisor tester owner lightningQualitySafety : Bool) : Bool := (designer || contractor || supervisor || tester || owner) && lightningQualitySafety
theorem lightningProjectResponsibility17Positive : lightningProjectResponsibility17 false false false false true true = true := rfl
example : lightningProjectResponsibility17 false false false false true true = true := rfl
example : lightningProjectResponsibility17 false false false false true false = false := rfl
```

</details>

> 第二十一条　防雷检测单位在检测中发现防雷装置存在安全隐患的，应当及时通知被检测单位，并向相应防雷管理机构报告。

[第 21 条 · 防雷检测发现装置存在安全隐患后的沟通义务 · 查看 Lean 形式化](太原市雷电灾害防御条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防雷检测发现装置存在安全隐患后的沟通义务。发现隐患时同时核验是否及时通知被检测单位及是否向相应机构报告 -/
def hazardResponseSatisfied (hazardFound notifiedInspectedPartyPromptly reportedToAuthority : Bool) : Bool :=
  !hazardFound || (notifiedInspectedPartyPromptly && reportedToAuthority)

theorem hazardResponseFailsWithoutReport (notifiedInspectedPartyPromptly : Bool) :
    hazardResponseSatisfied true notifiedInspectedPartyPromptly false = false := by
  cases notifiedInspectedPartyPromptly <;> rfl

example : hazardResponseSatisfied true true true = true := rfl
example : hazardResponseSatisfied true false true = false := rfl
example : hazardResponseSatisfied false false false = true := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [太原市东西山绿化条例](原文/太原市东西山绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L206) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L210) · [第 9 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [11](太原市东西山绿化条例.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [第 13 条 · 组织实施主体](条文补录2201.lean#L12) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [15](太原市东西山绿化条例.lean#L28) · [第 16 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 19 条 · 义务](行为规范001.lean#L214) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 21 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 22 条 · 可选行为记录](条文补录9901.lean#L12) · [第 23 条 · 分句条件义务](条文补录601.lean#L27) · [第 24 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L12) · [第 25 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 26 条 · 明示同意或批准门槛核对](条文补录6901.lean#L10) · [第 27 条 · 罚款区间](数值规则.lean#L11) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 29 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 30 条 · 何时开始施行](条文补录14201.lean#L14) |
| [太原市中小学校幼儿园规划建设条例](原文/太原市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 阶段义务](条文补录501.lean#L15) · [第 7 条 · 并列公开核对](条文补录2301.lean#L12) · [第 8 条 · 登记备案要求](条文补录2401.lean#L11) · [第 9 条 · 并列行为核对](条文补录2301.lean#L26) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 分项义务](条文补录301.lean#L14) · [第 13 条 · 分句条件义务](条文补录601.lean#L40) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 15 条 · 阶段义务](条文补录501.lean#L28) · [第 16 条 · 会同分工核对](条文补录4401.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L221) · [第 18 条 · 直接负责事项](条文补录801.lean#L41) · [第 19 条 · 规定要求核对](条文补录1401.lean#L26) · [第 20 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 22 条 · 义务](行为规范001.lean#L225) · [23](太原市中小学校幼儿园规划建设条例.lean#L11) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 27 条 · 分句条件义务](条文补录601.lean#L53) · [第 28 条 · 义务](行为规范001.lean#L229) · [第 29 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 30 条 · 条件义务](条文补录401.lean#L41) · [第 31 条 · 条件义务](条文补录401.lean#L54) · [第 32 条 · 及时办理](条文补录1201.lean#L13) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 34 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 35 条 · 并列义务](条文补录401.lean#L67) · [第 36 条 · 依规办理核对](条文补录3801.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L233) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 39 条 · 罚款区间](数值规则.lean#L29) · [第 40 条 · 责令事项核对](条文补录2601.lean#L12) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [42](太原市中小学校幼儿园规划建设条例.lean#L38) · [第 43 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 44 条 · 何时开始施行](条文补录14201.lean#L28) |
| [太原市中小学校教学用地保护办法](原文/太原市中小学校教学用地保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L34) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 4 条 · 分句条件禁止](条文补录601.lean#L66) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 阶段义务](条文补录501.lean#L41) · [7](太原市中小学校教学用地保护办法.lean#L11) · [第 8 条 · 分句条件义务](条文补录601.lean#L79) · [9](太原市中小学校教学用地保护办法.lean#L28) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [第 11 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 12 条 · 条件许可行为](条文补录901.lean#L12) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 14 条 · 罚款上限](条文补录101.lean#L13) · [第 15 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 16 条 · 罚款区间](数值规则.lean#L42) · [第 17 条 · 条件许可行为](条文补录901.lean#L25) · [第 18 条 · 何时开始施行](条文补录14201.lean#L42) |
| [太原市人民代表大会常务委员会讨论决定重大事项的规定](原文/太原市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5) | 13 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [4](太原市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [第 5 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 6 条 · 决定审批主体](条文补录2201.lean#L25) · [第 7 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [8](太原市人民代表大会常务委员会讨论决定重大事项的规定.lean#L33) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 11 条 · 期限余量](数值规则.lean#L55) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 13 条 · 何时开始施行](条文补录18101.lean#L14) |
| [太原市人民防空工程管理条例](原文/太原市人民防空工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5) | 26 | [1](太原市人民防空工程管理条例.lean#L64) · [2](太原市人民防空工程管理条例.lean#L78) · [第 3 条 · 职责分工事项](条文补录801.lean#L56) · [4](太原市人民防空工程管理条例.lean#L96) · [5](太原市人民防空工程管理条例.lean#L110) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [7](太原市人民防空工程管理条例.lean#L128) · [第 8 条 · 分项义务](条文补录301.lean#L52) · [9](太原市人民防空工程管理条例.lean#L139) · [10](太原市人民防空工程管理条例.lean#L152) · [11](太原市人民防空工程管理条例.lean#L11) · [12](太原市人民防空工程管理条例.lean#L36) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L13) · [14](太原市人民防空工程管理条例.lean#L260) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 16 条 · 直接负责事项](条文补录801.lean#L71) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L39) · [18](太原市人民防空工程管理条例.lean#L180) · [第 19 条 · 分句条件义务](条文补录601.lean#L92) · [20](太原市人民防空工程管理条例.lean#L191) · [21](太原市人民防空工程管理条例.lean#L203) · [22](太原市人民防空工程管理条例.lean#L218) · [第 23 条 · 分句条件义务](条文补录601.lean#L105) · [24](太原市人民防空工程管理条例.lean#L229) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 26 条 · 何时开始施行](条文补录14201.lean#L59) |
| [太原市企务公开办法](原文/太原市企务公开办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b) | 11 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L69) · [3](太原市企务公开办法.lean#L57) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 6 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [7](太原市企务公开办法.lean#L11) · [第 8 条 · 组织实施主体](条文补录2201.lean#L38) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [10](太原市企务公开办法.lean#L32) · [第 11 条 · 何时开始施行](条文补录14201.lean#L73) |
| [太原市住房公积金管理条例](原文/太原市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L85) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 主体许可行为](条文补录901.lean#L38) · [第 5 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 8 条 · 主体权利行使](条文补录901.lean#L51) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 10 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L240) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 16 条 · 日数余量](条文补录001.lean#L14) · [第 17 条 · 义务](行为规范001.lean#L244) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 19 条 · 期限余量](数值规则.lean#L68) · [第 20 条 · 数量上限](条文补录101.lean#L24) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 22 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 23 条 · 日数余量](条文补录001.lean#L27) · [第 24 条 · 条件义务](条文补录401.lean#L80) · [第 25 条 · 日数余量](条文补录001.lean#L42) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 日数余量](条文补录001.lean#L57) · [28](太原市住房公积金管理条例.lean#L11) · [第 29 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L248) · [第 31 条 · 逐年办理](条文补录1201.lean#L65) · [第 32 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 33 条 · 清单义务适用](条文补录2001.lean#L13) · [第 34 条 · 义务](行为规范001.lean#L252) · [第 35 条 · 日数余量](条文补录001.lean#L71) · [第 36 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [37](太原市住房公积金管理条例.lean#L26) · [第 38 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 40 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 41 条 · 处分对象及认定核对](条文补录13701.lean#L29) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 43 条 · 何时开始施行](条文补录14201.lean#L90) |
| [太原市体育发展条例](原文/太原市体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 并列三项任务](条文补录1101.lean#L13) · [第 7 条 · 主体许可行为](条文补录901.lean#L64) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 鼓励事项](条文补录1501.lean#L12) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 11 条 · 制定文件](条文补录1601.lean#L64) · [第 12 条 · 并列三项任务](条文补录1101.lean#L26) · [第 13 条 · 并列三项任务](条文补录1101.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L259) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 16 条 · 并列三项任务](条文补录1101.lean#L52) · [第 17 条 · 办理程度核对](条文补录2501.lean#L52) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 19 条 · 办理管理主体](条文补录2201.lean#L51) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 21 条 · 义务](行为规范001.lean#L263) · [第 22 条 · 数量下限](条文补录101.lean#L42) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 24 条 · 并列两项任务](条文补录1101.lean#L65) · [第 25 条 · 并列两项任务](条文补录1101.lean#L78) · [第 26 条 · 义务](行为规范001.lean#L267) · [第 27 条 · 周期办理](条文补录1201.lean#L78) · [第 28 条 · 主体许可行为](条文补录901.lean#L77) · [第 29 条 · 办理程度核对](条文补录2501.lean#L65) · [第 30 条 · 周期办理](条文补录1201.lean#L91) · [第 31 条 · 并列两项任务](条文补录1101.lean#L91) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 33 条 · 逐年办理](条文补录1201.lean#L104) · [第 34 条 · 鼓励事项](条文补录1501.lean#L40) · [第 35 条 · 义务](行为规范001.lean#L271) · [第 36 条 · 义务](行为规范001.lean#L275) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 38 条 · 层级履行核对](条文补录4701.lean#L13) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 40 条 · 并列两项任务](条文补录1101.lean#L104) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 44 条 · 并列三项任务](条文补录1101.lean#L117) · [45](太原市体育发展条例.lean#L11) · [第 46 条 · 支持事项](条文补录1501.lean#L54) · [第 47 条 · 并列三项任务](条文补录1101.lean#L130) · [48](太原市体育发展条例.lean#L33) · [第 49 条 · 义务](行为规范001.lean#L279) · [第 50 条 · 职责分工事项](条文补录801.lean#L86) · [第 51 条 · 分句条件义务](条文补录601.lean#L118) · [第 52 条 · 并列行为核对](条文补录2301.lean#L40) · [第 53 条 · 期限余量](数值规则.lean#L81) · [第 54 条 · 责任转致核对](条文补录3301.lean#L12) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 56 条 · 数量下限](条文补录101.lean#L54) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 58 条 · 何时开始施行](条文补录001.lean#L85) |
| [太原市体育设施建设和管理办法](原文/太原市体育设施建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L101) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 组织活动](条文补录1701.lean#L12) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 8 条 · 鼓励事项](条文补录1501.lean#L68) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 11 条 · 层级履行核对](条文补录4701.lean#L28) · [12](太原市体育设施建设和管理办法.lean#L11) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 15 条 · 条件义务](条文补录401.lean#L93) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 17 条 · 数量上限](条文补录101.lean#L68) · [第 18 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [19](太原市体育设施建设和管理办法.lean#L25) · [第 20 条 · 加强工作](条文补录1701.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L286) · [第 22 条 · 期限余量](数值规则.lean#L95) · [第 23 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 24 条 · 倍数罚款](条文补录101.lean#L79) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 26 条 · 何时开始施行](条文补录14201.lean#L104) |
| [太原市促进专利转化办法](原文/太原市促进专利转化办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L117) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 8 条 · 制定编制主体](条文补录2201.lean#L64) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 11 条 · 层级履行核对](条文补录4701.lean#L43) · [12](太原市促进专利转化办法.lean#L11) · [第 13 条 · 并列两项任务](条文补录1101.lean#L143) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 17 条 · 鼓励事项](条文补录1501.lean#L82) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 19 条 · 义务](行为规范001.lean#L20) · [第 20 条 · 条件义务](条文补录401.lean#L106) · [第 21 条 · 按项核对政策支持](条文补录9301.lean#L12) · [22](太原市促进专利转化办法.lean#L27) · [第 23 条 · 何时开始施行](条文补录14201.lean#L118) |
| [太原市促进文化产业发展条例](原文/太原市促进文化产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0) | 47 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L116) · [2](太原市促进文化产业发展条例.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 5 条 · 并列两项任务](条文补录1101.lean#L156) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 12 条 · 制定文件](条文补录1601.lean#L116) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 并列三项任务](条文补录1101.lean#L169) · [第 15 条 · 义务](行为规范001.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L31) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 18 条 · 并列义务](条文补录401.lean#L119) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 20 条 · 并列行为核对](条文补录2301.lean#L54) · [第 21 条 · 鼓励事项](条文补录1501.lean#L124) · [第 22 条 · 鼓励事项](条文补录1501.lean#L138) · [第 23 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 24 条 · 并列义务](条文补录401.lean#L132) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 26 条 · 并列两项任务](条文补录1101.lean#L182) · [第 27 条 · 鼓励事项](条文补录1501.lean#L166) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 30 条 · 推进职责核对](条文补录2801.lean#L26) · [第 31 条 · 并列三项任务](条文补录1101.lean#L195) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 33 条 · 义务](行为规范001.lean#L35) · [第 34 条 · 并列两项任务](条文补录1101.lean#L208) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [36](太原市促进文化产业发展条例.lean#L29) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 39 条 · 并列三项任务](条文补录1101.lean#L221) · [第 40 条 · 并列三项任务](条文补录1101.lean#L234) · [第 41 条 · 义务](行为规范001.lean#L39) · [第 42 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 43 条 · 并列三项任务](条文补录1101.lean#L247) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 45 条 · 并列义务](条文补录401.lean#L145) · [第 46 条 · 层级履行核对](条文补录4701.lean#L73) · [第 47 条 · 何时开始施行](条文补录14201.lean#L132) |
| [太原市促进科技服务业发展办法](原文/太原市促进科技服务业发展办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](太原市促进科技服务业发展办法.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 制定文件](条文补录1601.lean#L142) · [第 5 条 · 并列义务](条文补录401.lean#L158) · [第 6 条 · 分项义务](条文补录301.lean#L133) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L46) · [第 9 条 · 并列三项任务](条文补录1101.lean#L260) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 11 条 · 并列四项任务](条文补录1101.lean#L273) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 14 条 · 支持事项](条文补录1501.lean#L194) · [15](太原市促进科技服务业发展办法.lean#L28) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 17 条 · 可选办理方式](条文补录3101.lean#L12) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 19 条 · 加强工作](条文补录1701.lean#L51) · [第 20 条 · 层级履行核对](条文补录4701.lean#L88) · [第 21 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 22 条 · 何时开始施行](条文补录14201.lean#L146) |
| [太原市保护中小学教育环境办法](原文/太原市保护中小学教育环境办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4) | 36 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L30) · [2](太原市保护中小学教育环境办法.lean#L52) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 4 条 · 义务](行为规范001.lean#L293) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 8 条 · 义务](行为规范001.lean#L297) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [10](太原市保护中小学教育环境办法.lean#L68) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L39) · [12](太原市保护中小学教育环境办法.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [16](太原市保护中小学教育环境办法.lean#L78) · [17](太原市保护中小学教育环境办法.lean#L89) · [第 18 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 19 条 · 普遍禁止](条文补录701.lean#L40) · [20](太原市保护中小学教育环境办法.lean#L26) · [第 21 条 · 普遍禁止](条文补录701.lean#L53) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L65) · [23](太原市保护中小学教育环境办法.lean#L99) · [第 24 条 · 普遍禁止](条文补录701.lean#L66) · [第 25 条 · 普遍禁止](条文补录701.lean#L79) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 28 条 · 配合职责核对](条文补录2801.lean#L39) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 31 条 · 罚款区间](条文补录001.lean#L98) · [第 32 条 · 任一情形](条文补录001.lean#L114) · [第 33 条 · 罚款区间](数值规则.lean#L109) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 35 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 36 条 · 经准许或通过后的事项时序](条文补录14809.lean#L12) |
| [太原市公园条例](原文/太原市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 4 条 · 义务](行为规范001.lean#L304) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 8 条 · 义务](行为规范001.lean#L308) · [第 9 条 · 符合要求核对](条文补录3801.lean#L40) · [第 10 条 · 数量上限](条文补录101.lean#L95) · [第 11 条 · 并列行为核对](条文补录2301.lean#L68) · [第 12 条 · 条件禁止](条文补录401.lean#L171) · [第 13 条 · 规划方案核对](条文补录1401.lean#L52) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 18 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 20 条 · 条件义务](条文补录401.lean#L184) · [21](太原市公园条例.lean#L11) · [22](太原市公园条例.lean#L28) · [第 23 条 · 规定要求核对](条文补录1401.lean#L65) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 25 条 · 数量下限](条文补录101.lean#L110) · [第 26 条 · 条件禁止](条文补录401.lean#L197) · [第 27 条 · 义务](行为规范001.lean#L312) · [第 28 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 29 条 · 分项义务](条文补录301.lean#L153) · [第 30 条 · 分项义务](条文补录301.lean#L175) · [第 31 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 32 条 · 条件义务](条文补录401.lean#L210) · [第 33 条 · 条件义务](条文补录401.lean#L223) · [第 34 条 · 规定要求核对](条文补录1401.lean#L78) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 37 条 · 义务](行为规范001.lean#L316) · [第 38 条 · 条件义务](条文补录401.lean#L236) · [第 39 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 40 条 · 分项禁止](条文补录301.lean#L197) · [第 41 条 · 主体许可行为](条文补录901.lean#L90) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 43 条 · 任一情形](条文补录001.lean#L129) · [第 44 条 · 任一情形](条文补录001.lean#L146) · [第 45 条 · 罚款区间](数值规则.lean#L122) · [第 46 条 · 罚款区间](条文补录001.lean#L162) · [第 47 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 49 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 50 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 51 条 · 何时开始施行](条文补录14201.lean#L160) |
| [太原市兰村泉域水资源保护条例](原文/太原市兰村泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [2](太原市兰村泉域水资源保护条例.lean#L57) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L42) · [7](太原市兰村泉域水资源保护条例.lean#L11) · [第 8 条 · 分项禁止](条文补录301.lean#L228) · [第 9 条 · 分句条件义务](条文补录601.lean#L170) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 12 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 13 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [16](太原市兰村泉域水资源保护条例.lean#L32) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 18 条 · 义务](行为规范001.lean#L323) · [第 19 条 · 条件义务](条文补录401.lean#L249) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 22 条 · 任一情形](条文补录001.lean#L179) · [第 23 条 · 罚款区间](数值规则.lean#L138) · [第 24 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 27 条 · 何时开始施行](条文补录14201.lean#L174) |
| [太原市关于集会游行示威的若干规定](原文/太原市关于集会游行示威的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608) | 27 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [2](太原市关于集会游行示威的若干规定.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L255) · [第 4 条 · 任一情形](条文补录001.lean#L195) · [5](太原市关于集会游行示威的若干规定.lean#L33) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 9 条 · 条件义务](条文补录401.lean#L262) · [第 10 条 · 任一情形](条文补录001.lean#L211) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 期限余量](数值规则.lean#L151) · [第 13 条 · 分句条件义务](条文补录601.lean#L196) · [第 14 条 · 任一情形](条文补录001.lean#L228) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 17 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 18 条 · 按条内指引核对完整前件与行权分支](条文补录18501.lean#L28) · [第 19 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 20 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 21 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 22 条 · 列举情形之一](条文补录301.lean#L276) · [第 23 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L10) · [第 24 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 25 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 27 条 · 指定事件之后的办理记录](条文补录14805.lean#L10) |
| [太原市养犬管理条例](原文/太原市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31) | 63 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 并列三项任务](条文补录1101.lean#L286) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 8 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 9 条 · 适用语境与行使权利](条文补录13801.lean#L28) · [10](太原市养犬管理条例.lean#L63) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 14 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 15 条 · 工作日数余量](条文补录001.lean#L246) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 17 条 · 条件义务](条文补录401.lean#L275) · [18](太原市养犬管理条例.lean#L77) · [第 19 条 · 日数余量](条文补录001.lean#L259) · [20](太原市养犬管理条例.lean#L11) · [第 21 条 · 分项义务](条文补录301.lean#L296) · [第 22 条 · 禁令和义务分句分别核对](条文补录10301.lean#L12) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 24 条 · 主体许可行为](条文补录901.lean#L103) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L130) · [27](太原市养犬管理条例.lean#L35) · [第 28 条 · 条件义务](条文补录401.lean#L288) · [第 29 条 · 条件义务](条文补录401.lean#L301) · [第 30 条 · 义务](行为规范001.lean#L330) · [第 31 条 · 限定方式与履行义务](条文补录13801.lean#L45) · [第 32 条 · 义务](行为规范001.lean#L334) · [第 33 条 · 条件下的两项禁止](条文补录601.lean#L235) · [第 34 条 · 日数余量](条文补录001.lean#L273) · [35](太原市养犬管理条例.lean#L87) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 38 条 · 期限余量](数值规则.lean#L164) · [第 39 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 40 条 · 并列两项任务](条文补录1101.lean#L299) · [第 41 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [42](太原市养犬管理条例.lean#L98) · [43](太原市养犬管理条例.lean#L108) · [第 44 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 45 条 · 直接负责事项](条文补录801.lean#L191) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 47 条 · 义务](行为规范001.lean#L338) · [第 48 条 · 条件义务](条文补录401.lean#L314) · [第 49 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 50 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L62) · [第 51 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L11) · [第 52 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 53 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 55 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 56 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 57 条 · 责令事项核对](条文补录2601.lean#L26) · [58](太原市养犬管理条例.lean#L118) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 60 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 61 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L28) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 63 条 · 转引依据与办理记录](条文补录14202.lean#L10) |
| [太原市养老机构条例](原文/太原市养老机构条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L316) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 层级履行核对](条文补录4701.lean#L103) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 9 条 · 义务](行为规范001.lean#L345) · [第 10 条 · 鼓励事项](条文补录1501.lean#L250) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 13 条 · 规定要求核对](条文补录1401.lean#L91) · [第 14 条 · 分句条件义务](条文补录601.lean#L248) · [第 15 条 · 条件义务](条文补录401.lean#L327) · [第 16 条 · 鼓励事项](条文补录1501.lean#L264) · [第 17 条 · 两项禁止](条文补录601.lean#L261) · [第 18 条 · 并列依据核对](条文补录2301.lean#L82) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 20 条 · 义务](行为规范001.lean#L349) · [第 21 条 · 期限余量](数值规则.lean#L178) · [第 22 条 · 日数余量](条文补录001.lean#L286) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [24](太原市养老机构条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L353) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [27](太原市养老机构条例.lean#L63) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 32 条 · 义务](行为规范001.lean#L357) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 34 条 · 义务](行为规范001.lean#L361) · [第 35 条 · 义务](行为规范001.lean#L365) · [第 36 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 37 条 · 义务](行为规范001.lean#L369) · [第 38 条 · 义务](行为规范001.lean#L373) · [第 39 条 · 义务](行为规范001.lean#L377) · [第 40 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 41 条 · 义务](行为规范001.lean#L381) · [第 42 条 · 义务](行为规范001.lean#L385) · [第 43 条 · 义务](行为规范001.lean#L389) · [第 44 条 · 义务](行为规范001.lean#L393) · [第 45 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 46 条 · 义务](行为规范001.lean#L397) · [第 47 条 · 义务](行为规范001.lean#L401) · [第 48 条 · 义务](行为规范001.lean#L405) · [第 49 条 · 分句条件义务](条文补录601.lean#L274) · [第 50 条 · 规定要求核对](条文补录1401.lean#L104) · [51](太原市养老机构条例.lean#L31) · [第 52 条 · 义务](行为规范001.lean#L409) · [第 53 条 · 义务](行为规范001.lean#L413) · [第 54 条 · 并列行为核对](条文补录2301.lean#L96) · [第 55 条 · 义务](行为规范001.lean#L417) · [第 56 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 57 条 · 周期办理](条文补录1201.lean#L130) · [第 58 条 · 并列义务](条文补录401.lean#L340) · [第 59 条 · 义务](行为规范001.lean#L421) · [第 60 条 · 罚款上限](条文补录101.lean#L122) · [第 61 条 · 责令事项及前提核对](条文补录13701.lean#L83) · [第 62 条 · 罚款上限](条文补录101.lean#L133) · [第 63 条 · 罚款区间](条文补录001.lean#L300) · [第 64 条 · 罚款区间](条文补录001.lean#L313) · [第 65 条 · 任一情形](条文补录001.lean#L331) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 67 条 · 何时开始施行](条文补录14201.lean#L188) |
| [太原市农业资源综合管理条例](原文/太原市农业资源综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [2](太原市农业资源综合管理条例.lean#L11) · [3](太原市农业资源综合管理条例.lean#L33) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 分项义务](条文补录301.lean#L332) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 9 条 · 如实提供](条文补录1201.lean#L143) · [第 10 条 · 规划方案核对](条文补录1401.lean#L117) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 13 条 · 并列三项任务](条文补录1101.lean#L312) · [第 14 条 · 鼓励职责核对](条文补录2801.lean#L52) · [第 15 条 · 层级履行核对](条文补录4701.lean#L118) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 17 条 · 逐年办理](条文补录1201.lean#L156) · [第 18 条 · 逐年办理](条文补录1201.lean#L169) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 20 条 · 义务](行为规范001.lean#L53) · [第 21 条 · 周期办理](条文补录1201.lean#L182) · [第 22 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 23 条 · 何时开始施行](条文补录14201.lean#L202) |
| [太原市农村自建房管理服务条例](原文/太原市农村自建房管理服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 职责分工事项](条文补录801.lean#L236) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 并列两项任务](条文补录1101.lean#L325) · [第 7 条 · 义务](行为规范001.lean#L428) · [第 8 条 · 主体权利行使](条文补录901.lean#L116) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 11 条 · 条件义务](条文补录401.lean#L353) · [第 12 条 · 义务](行为规范001.lean#L432) · [第 13 条 · 条件义务](条文补录401.lean#L366) · [14](太原市农村自建房管理服务条例.lean#L11) · [第 15 条 · 择一事由和适用性核对](条文补录7901.lean#L34) · [第 16 条 · 任一情形](条文补录001.lean#L348) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 18 条 · 日数余量](条文补录001.lean#L367) · [第 19 条 · 期限余量](数值规则.lean#L191) · [20](太原市农村自建房管理服务条例.lean#L36) · [第 21 条 · 义务](行为规范001.lean#L436) · [第 22 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 23 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 26 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 27 条 · 层级履行核对](条文补录4701.lean#L133) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 30 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 32 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 35 条 · 日数余量](条文补录001.lean#L382) · [第 36 条 · 直接负责事项](条文补录801.lean#L266) · [第 37 条 · 依法许可事项核对](条文补录5501.lean#L26) · [第 38 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 40 条 · 条件禁止](条文补录401.lean#L379) · [第 41 条 · 并列行为核对](条文补录2301.lean#L110) · [第 42 条 · 工作日数余量](条文补录001.lean#L398) · [第 43 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 45 条 · 层级履行核对](条文补录4701.lean#L148) · [第 46 条 · 明示途径核对](条文补录2701.lean#L77) · [第 47 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 48 条 · 为字限定与同案行为核对](条文补录8101.lean#L26) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 51 条 · 义务](行为规范001.lean#L440) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 53 条 · 鼓励事项](条文补录1501.lean#L278) · [第 54 条 · 加强工作](条文补录1701.lean#L77) · [第 55 条 · 义务](行为规范001.lean#L444) · [第 56 条 · 责任转致核对](条文补录3301.lean#L26) · [第 57 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 59 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 60 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 61 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 62 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 63 条 · 何时开始施行](条文补录001.lean#L412) |
| [太原市农民专业合作社条例](原文/太原市农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L350) · [3](太原市农民专业合作社条例.lean#L75) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 并列义务](条文补录401.lean#L392) · [第 7 条 · 开展活动](条文补录1701.lean#L90) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 9 条 · 须事先办理手续](条文补录1301.lean#L182) · [第 10 条 · 登记备案要求](条文补录2401.lean#L24) · [11](太原市农民专业合作社条例.lean#L11) · [12](太原市农民专业合作社条例.lean#L37) · [第 13 条 · 可选行为记录](条文补录9901.lean#L31) · [第 14 条 · 数量下限](条文补录101.lean#L144) · [第 15 条 · 签署事项核对](条文补录3001.lean#L25) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 17 条 · 比例下限](条文补录101.lean#L156) · [第 18 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 19 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 22 条 · 层级履行核对](条文补录4701.lean#L163) · [第 23 条 · 制定编制主体](条文补录2201.lean#L77) · [第 24 条 · 清单职责适用](条文补录2001.lean#L27) · [第 25 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 26 条 · 周期办理](条文补录1201.lean#L195) · [第 27 条 · 并列行为核对](条文补录2301.lean#L124) · [第 28 条 · 义务](行为规范001.lean#L60) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 30 条 · 义务](行为规范001.lean#L64) · [第 31 条 · 分句条件义务](条文补录601.lean#L313) · [第 32 条 · 义务](行为规范001.lean#L68) · [第 33 条 · 鼓励事项](条文补录1501.lean#L292) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 38 条 · 何时开始施行](条文补录14201.lean#L216) |
| [太原市动物和动物产品检疫条例](原文/太原市动物和动物产品检疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd) | 41 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L366) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L10) · [第 5 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [6](太原市动物和动物产品检疫条例.lean#L11) · [第 7 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [8](太原市动物和动物产品检疫条例.lean#L32) · [第 9 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [10](太原市动物和动物产品检疫条例.lean#L59) · [第 11 条 · 提前量](条文补录101.lean#L172) · [12](太原市动物和动物产品检疫条例.lean#L69) · [第 13 条 · 阶段义务](条文补录501.lean#L93) · [14](太原市动物和动物产品检疫条例.lean#L80) · [15](太原市动物和动物产品检疫条例.lean#L90) · [第 16 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [17](太原市动物和动物产品检疫条例.lean#L111) · [18](太原市动物和动物产品检疫条例.lean#L121) · [第 19 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L12) · [第 20 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [21](太原市动物和动物产品检疫条例.lean#L131) · [22](太原市动物和动物产品检疫条例.lean#L141) · [第 23 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 24 条 · 数量下限](条文补录101.lean#L184) · [第 25 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L30) · [第 26 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 27 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 28 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L29) · [第 29 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 30 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 31 条 · 数量下限](条文补录101.lean#L195) · [第 32 条 · 条件义务](条文补录401.lean#L405) · [第 33 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 36 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [37](太原市动物和动物产品检疫条例.lean#L151) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 39 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L51) · [第 40 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 41 条 · 何时开始施行](条文补录001.lean#L425) |
| [太原市区（市）人民代表大会常务委员会街道工作委员会工作条例](原文/太原市区（市）人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405) | 9 | [第 1 条 · 制定目的中多项目标核对](条文补录12201.lean#L11) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 3 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L46) · [第 4 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [6](太原市区（市）人民代表大会常务委员会街道工作委员会工作条例.lean#L49) · [7](太原市区（市）人民代表大会常务委员会街道工作委员会工作条例.lean#L11) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 9 条 · 何时开始施行](条文补录14201.lean#L230) |
| [太原市医疗急救服务条例](原文/太原市医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6) | 55 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 并列两项任务](条文补录1101.lean#L338) · [第 7 条 · 并列两项任务](条文补录1101.lean#L351) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 11 条 · 义务](行为规范001.lean#L451) · [第 12 条 · 标准规范核对](条文补录1401.lean#L143) · [第 13 条 · 义务](行为规范001.lean#L455) · [第 14 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L12) · [第 15 条 · 清单义务适用](条文补录2001.lean#L41) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 17 条 · 逐年办理](条文补录1201.lean#L221) · [第 18 条 · 主体许可行为](条文补录901.lean#L129) · [第 19 条 · 义务履行逐份记录核对](条文补录15001.lean#L12) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 21 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L459) · [第 23 条 · 及时办理](条文补录1201.lean#L234) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 25 条 · 阶段义务](条文补录501.lean#L106) · [第 26 条 · 义务](行为规范001.lean#L463) · [第 27 条 · 义务](行为规范001.lean#L467) · [第 28 条 · 标准规范核对](条文补录1401.lean#L156) · [第 29 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 30 条 · 制定编制主体](条文补录2201.lean#L90) · [第 31 条 · 义务](行为规范001.lean#L471) · [第 32 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 33 条 · 条件义务](条文补录401.lean#L418) · [34](太原市医疗急救服务条例.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L475) · [第 36 条 · 加强工作](条文补录1701.lean#L116) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [38](太原市医疗急救服务条例.lean#L26) · [第 39 条 · 首项核对权利行使](条文补录17501.lean#L33) · [第 40 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 41 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L28) · [第 42 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L45) · [第 43 条 · 加强工作](条文补录1701.lean#L129) · [第 44 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 45 条 · 机构身份与应办事项记录](条文补录14807.lean#L10) · [第 46 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 47 条 · 禁止行为](条文补录001.lean#L438) · [第 48 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L29) · [第 49 条 · 罚款区间](数值规则.lean#L206) · [第 50 条 · 本法规的违反与遵守](条文补录32601.lean#L8) · [第 51 条 · 罚款区间](条文补录001.lean#L458) · [第 52 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 54 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 55 条 · 何时开始施行](条文补录001.lean#L471) |
| [太原市博物馆促进条例](原文/太原市博物馆促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L382) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 7 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 8 条 · 义务](行为规范001.lean#L482) · [第 9 条 · 层级履行核对](条文补录4701.lean#L178) · [第 10 条 · 并列两项任务](条文补录1101.lean#L364) · [第 11 条 · 可选办理方式](条文补录3101.lean#L26) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 14 条 · 主体许可行为](条文补录901.lean#L142) · [第 15 条 · 可选办理方式](条文补录3101.lean#L40) · [第 16 条 · 层级履行核对](条文补录4701.lean#L193) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 18 条 · 鼓励事项](条文补录1501.lean#L306) · [19](太原市博物馆促进条例.lean#L11) · [20](太原市博物馆促进条例.lean#L29) · [第 21 条 · 义务](行为规范001.lean#L486) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 23 条 · 通过字限定与同案行为核对](条文补录8101.lean#L41) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 25 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 26 条 · 制定文件](条文补录1601.lean#L298) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 31 条 · 会同办理](条文补录1201.lean#L247) · [第 32 条 · 机构身份与应办事项记录](条文补录14807.lean#L28) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 34 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 35 条 · 处分对象及认定核对](条文补录14803.lean#L11) · [第 36 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 37 条 · 何时开始施行](条文补录001.lean#L484) |
| [太原市历史文化名城保护条例](原文/太原市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L400) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 职责分工事项](条文补录801.lean#L341) · [第 7 条 · 并列义务](条文补录401.lean#L431) · [第 8 条 · 义务](行为规范001.lean#L493) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 10 条 · 支持事项](条文补录1501.lean#L320) · [11](太原市历史文化名城保护条例.lean#L59) · [12](太原市历史文化名城保护条例.lean#L69) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 14 条 · 符合要求核对](条文补录3801.lean#L54) · [第 15 条 · 义务](行为规范001.lean#L497) · [第 16 条 · 数量下限](条文补录101.lean#L208) · [第 17 条 · 会同办理](条文补录1201.lean#L260) · [第 18 条 · 期限余量](数值规则.lean#L221) · [第 19 条 · 义务](行为规范001.lean#L501) · [第 20 条 · 阶段义务](条文补录501.lean#L119) · [第 21 条 · 列明范围的单向归入](条文补录19401.lean#L30) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 23 条 · 数量下限](条文补录101.lean#L222) · [第 24 条 · 一致关系核对](条文补录2701.lean#L103) · [第 25 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 26 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 27 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 28 条 · 办理管理主体](条文补录2201.lean#L103) · [29](太原市历史文化名城保护条例.lean#L11) · [第 30 条 · 禁止事项正反记录核对](条文补录9701.lean#L92) · [31](太原市历史文化名城保护条例.lean#L32) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 33 条 · 禁止](行为规范001.lean#L505) · [第 34 条 · 立即办理](条文补录1201.lean#L273) · [第 35 条 · 普遍禁止](条文补录701.lean#L92) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 37 条 · 并列两项任务](条文补录1101.lean#L377) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 39 条 · 会同办理](条文补录1201.lean#L286) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 42 条 · 义务](行为规范001.lean#L509) · [第 43 条 · 义务](行为规范001.lean#L513) · [第 44 条 · 义务](行为规范001.lean#L517) · [第 45 条 · 主体权利行使](条文补录901.lean#L155) · [第 46 条 · 责任转致核对](条文补录3301.lean#L40) · [第 47 条 · 责令事项及前提核对](条文补录13701.lean#L119) · [第 48 条 · 罚款区间](条文补录001.lean#L497) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 50 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 51 条 · 何时开始施行](条文补录001.lean#L510) |
| [太原市发展新型墙体材料条例](原文/太原市发展新型墙体材料条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L416) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 4 条 · 标准规范核对](条文补录1401.lean#L169) · [第 5 条 · 并列原则核对](条文补录1401.lean#L182) · [第 6 条 · 义务](行为规范001.lean#L524) · [第 7 条 · 职责分工事项](条文补录801.lean#L356) · [第 8 条 · 主体权利行使](条文补录901.lean#L168) · [第 9 条 · 主体许可行为](条文补录901.lean#L181) · [第 10 条 · 鼓励事项](条文补录1501.lean#L334) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 12 条 · 义务](行为规范001.lean#L528) · [第 13 条 · 义务与禁止](条文补录601.lean#L326) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 16 条 · 鼓励事项](条文补录1501.lean#L348) · [第 17 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 18 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 19 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [20](太原市发展新型墙体材料条例.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 22 条 · 期限余量](数值规则.lean#L237) · [23](太原市发展新型墙体材料条例.lean#L30) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 25 条 · 义务](行为规范001.lean#L532) · [第 26 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 27 条 · 义务](行为规范001.lean#L536) · [第 28 条 · 加强工作](条文补录1701.lean#L142) · [第 29 条 · 义务](行为规范001.lean#L540) · [第 30 条 · 并列行动分别核对](条文补录6001.lean#L130) · [第 31 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L544) · [第 33 条 · 义务](行为规范001.lean#L548) · [第 34 条 · 义务](行为规范001.lean#L552) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 36 条 · 限期指令核对](条文补录2601.lean#L40) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 38 条 · 罚款上限](条文补录101.lean#L236) · [第 39 条 · 罚款区间](条文补录001.lean#L523) · [第 40 条 · 罚款区间](条文补录001.lean#L536) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 42 条 · 何时开始施行](条文补录14201.lean#L247) |
| [太原市古树名木保护条例](原文/太原市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L433) · [3](太原市古树名木保护条例.lean#L11) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 5 条 · 并列义务](条文补录401.lean#L444) · [第 6 条 · 加强工作](条文补录1701.lean#L155) · [第 7 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [8](太原市古树名木保护条例.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L559) · [第 10 条 · 组织实施主体](条文补录2201.lean#L116) · [第 11 条 · 义务](行为规范001.lean#L563) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 13 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 14 条 · 决定审批主体](条文补录2201.lean#L129) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 16 条 · 条件义务](条文补录401.lean#L457) · [第 17 条 · 义务](行为规范001.lean#L567) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 19 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 21 条 · 并列行为核对](条文补录2301.lean#L138) · [第 22 条 · 义务](行为规范001.lean#L571) · [第 23 条 · 普遍禁止](条文补录701.lean#L118) · [第 24 条 · 逐项禁令核对](条文补录4301.lean#L92) · [第 25 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 27 条 · 罚款区间](数值规则.lean#L250) · [第 28 条 · 倍数罚款](条文补录101.lean#L247) · [第 29 条 · 罚款区间](条文补录001.lean#L549) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 32 条 · 制定编制主体](条文补录2201.lean#L142) · [第 33 条 · 何时开始施行](条文补录14201.lean#L261) |
| [太原市商业网点管理办法](原文/太原市商业网点管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611) | 25 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L281) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 规划方案核对](条文补录1401.lean#L195) · [第 5 条 · 直接负责事项](条文补录801.lean#L371) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L116) · [7](太原市商业网点管理办法.lean#L58) · [8](太原市商业网点管理办法.lean#L11) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 10 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 13 条 · 职责清单中适用项目的记录](条文补录12801.lean#L80) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L273) · [15](太原市商业网点管理办法.lean#L34) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 17 条 · 责令事项核对](条文补录2601.lean#L54) · [第 18 条 · 罚款区间](数值规则.lean#L263) · [第 19 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 20 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 21 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L79) · [第 22 条 · 司法机关追究分支](条文补录1001.lean#L208) · [第 23 条 · 释义的正向归入](条文补录21201.lean#L34) · [第 24 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 25 条 · 经准许或通过后的事项时序](条文补录14809.lean#L30) |
| [太原市城乡建设档案管理条例](原文/太原市城乡建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 6 条 · 职责分工事项](条文补录801.lean#L386) · [第 7 条 · 层级履行核对](条文补录4701.lean#L208) · [第 8 条 · 列举前两项分别核对](条文补录6101.lean#L113) · [第 9 条 · 标准规范核对](条文补录1401.lean#L208) · [第 10 条 · 日数余量](条文补录001.lean#L566) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 12 条 · 义务](行为规范001.lean#L578) · [第 13 条 · 日数余量](条文补录001.lean#L580) · [第 14 条 · 日数余量](条文补录001.lean#L593) · [第 15 条 · 数量上限](条文补录101.lean#L263) · [第 16 条 · 期限余量](数值规则.lean#L276) · [第 17 条 · 并列两项任务](条文补录1101.lean#L390) · [第 18 条 · 义务](行为规范001.lean#L582) · [第 19 条 · 分项义务](条文补录301.lean#L449) · [20](太原市城乡建设档案管理条例.lean#L11) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 22 条 · 义务](行为规范001.lean#L586) · [第 23 条 · 指定主体共同办理的核对](条文补录13901.lean#L129) · [第 24 条 · 义务](行为规范001.lean#L590) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 26 条 · 义务](行为规范001.lean#L594) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L221) · [29](太原市城乡建设档案管理条例.lean#L34) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 32 条 · 何时开始施行](条文补录14201.lean#L275) |
| [太原市城乡环境卫生设施管理条例](原文/太原市城乡环境卫生设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L469) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 并列三项任务](条文补录1101.lean#L403) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 6 条 · 鼓励事项](条文补录1501.lean#L362) · [第 7 条 · 组织开展活动](条文补录1701.lean#L168) · [第 8 条 · 主体权利行使](条文补录901.lean#L194) · [第 9 条 · 加强工作](条文补录1701.lean#L181) · [第 10 条 · 义务](行为规范001.lean#L601) · [第 11 条 · 义务](行为规范001.lean#L605) · [12](太原市城乡环境卫生设施管理条例.lean#L11) · [13](太原市城乡环境卫生设施管理条例.lean#L27) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 15 条 · 并列三项任务](条文补录1101.lean#L416) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 17 条 · 主体许可行为](条文补录901.lean#L207) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 19 条 · 鼓励事项](条文补录1501.lean#L376) · [第 20 条 · 主体许可行为](条文补录901.lean#L220) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 22 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 23 条 · 禁止](行为规范001.lean#L609) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 25 条 · 鼓励事项](条文补录1501.lean#L390) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 27 条 · 责任转致核对](条文补录3301.lean#L54) · [第 28 条 · 罚款区间](数值规则.lean#L289) · [第 29 条 · 罚款区间](条文补录001.lean#L606) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 31 条 · 列明范围的单向归入](条文补录19401.lean#L52) · [第 32 条 · 何时开始施行](条文补录14201.lean#L289) |
| [太原市城乡社区治理促进条例](原文/太原市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L485) · [第 3 条 · 分项义务](条文补录301.lean#L502) · [第 4 条 · 层级履行核对](条文补录4701.lean#L223) · [第 5 条 · 可选行为及其限定核对](条文补录14808.lean#L12) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 7 条 · 义务](行为规范001.lean#L616) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L404) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 10 条 · 层级履行核对](条文补录4701.lean#L238) · [第 11 条 · 义务](行为规范001.lean#L620) · [第 12 条 · 层级履行核对](条文补录4701.lean#L253) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 15 条 · 并列两项任务](条文补录1101.lean#L429) · [第 16 条 · 并列两项任务](条文补录1101.lean#L442) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 18 条 · 鼓励事项](条文补录1501.lean#L418) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [第 20 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 23 条 · 两项禁止](条文补录601.lean#L339) · [24](太原市城乡社区治理促进条例.lean#L11) · [25](太原市城乡社区治理促进条例.lean#L27) · [第 26 条 · 义务](行为规范001.lean#L624) · [第 27 条 · 并列三项任务](条文补录1101.lean#L455) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 29 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 30 条 · 义务](行为规范001.lean#L628) · [第 31 条 · 加强工作](条文补录1701.lean#L194) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 33 条 · 层级履行核对](条文补录4701.lean#L268) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L446) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 36 条 · 支持职责核对](条文补录2801.lean#L104) · [第 37 条 · 鼓励事项](条文补录1501.lean#L460) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 39 条 · 支持职责核对](条文补录2801.lean#L117) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L121) · [第 41 条 · 层级履行核对](条文补录4701.lean#L283) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 43 条 · 并列两项任务](条文补录1101.lean#L468) · [第 44 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 45 条 · 加强工作](条文补录1701.lean#L207) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 47 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 49 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 50 条 · 责任转致核对](条文补录3301.lean#L68) · [第 51 条 · 任一情形](条文补录001.lean#L619) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 53 条 · 何时开始施行](条文补录001.lean#L634) |
| [太原市城市供水管理办法](原文/太原市城市供水管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L401) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 9 条 · 并列行为核对](条文补录2301.lean#L152) · [第 10 条 · 周期办理](条文补录1201.lean#L299) · [第 11 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L138) · [13](太原市城市供水管理办法.lean#L65) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 15 条 · 分句条件义务](条文补录601.lean#L352) · [第 16 条 · 层级履行核对](条文补录4701.lean#L298) · [第 17 条 · 条件义务](条文补录401.lean#L470) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 19 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 22 条 · 周期办理](条文补录1201.lean#L312) · [第 23 条 · 提前量](条文补录101.lean#L275) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 25 条 · 签署事项核对](条文补录3001.lean#L51) · [第 26 条 · 义务](行为规范001.lean#L635) · [27](太原市城市供水管理办法.lean#L11) · [第 28 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L30) · [第 29 条 · 条件许可行为](条文补录901.lean#L233) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 31 条 · 义务](行为规范001.lean#L639) · [32](太原市城市供水管理办法.lean#L29) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 34 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 36 条 · 义务](行为规范001.lean#L643) · [第 37 条 · 义务](行为规范001.lean#L647) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L378) · [39](太原市城市供水管理办法.lean#L75) · [第 40 条 · 办理场合与履行记录](条文补录10701.lean#L139) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 42 条 · 办理管理主体](条文补录2201.lean#L155) · [第 43 条 · 鼓励与支持事项](条文补录1501.lean#L474) · [第 44 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 45 条 · 罚款区间](条文补录001.lean#L647) · [第 46 条 · 罚款区间](数值规则.lean#L302) · [第 47 条 · 罚款区间](条文补录001.lean#L663) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 49 条 · 何时开始施行](条文补录14201.lean#L303) |
| [太原市城市供热管理条例](原文/太原市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 地域和事项](条文补录301.lean#L523) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L488) · [第 5 条 · 义务](行为规范001.lean#L654) · [第 6 条 · 义务](行为规范001.lean#L658) · [第 7 条 · 擅自行为限制](条文补录1301.lean#L338) · [第 8 条 · 义务](行为规范001.lean#L662) · [第 9 条 · 标准规范核对](条文补录1401.lean#L221) · [第 10 条 · 组织职责核对](条文补录2801.lean#L130) · [第 11 条 · 必经手续要求](条文补录3501.lean#L41) · [第 12 条 · 日数余量](条文补录001.lean#L680) · [第 13 条 · 阶段义务](条文补录501.lean#L132) · [第 14 条 · 条件义务](条文补录401.lean#L483) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 17 条 · 义务](行为规范001.lean#L666) · [第 18 条 · 须事先取得批准](条文补录1301.lean#L351) · [第 19 条 · 义务](行为规范001.lean#L670) · [第 20 条 · 义务](行为规范001.lean#L674) · [第 21 条 · 符合要求核对](条文补录3801.lean#L96) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 23 条 · 及时办理](条文补录1201.lean#L325) · [第 24 条 · 义务](行为规范001.lean#L678) · [第 25 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L391) · [27](太原市城市供热管理条例.lean#L11) · [第 28 条 · 条件义务](条文补录401.lean#L496) · [第 29 条 · 义务](行为规范001.lean#L682) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 31 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 32 条 · 分句条件义务](条文补录601.lean#L404) · [第 33 条 · 义务](行为规范001.lean#L686) · [第 34 条 · 并列两项任务](条文补录1101.lean#L481) · [第 35 条 · 日数余量](条文补录001.lean#L694) · [第 36 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 38 条 · 分句条件义务](条文补录601.lean#L417) · [第 39 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 40 条 · 任一情形](条文补录001.lean#L708) · [第 41 条 · 倍数罚款](条文补录101.lean#L286) · [第 42 条 · 责令事项核对](条文补录2601.lean#L68) · [43](太原市城市供热管理条例.lean#L32) · [第 44 条 · 罚款区间](数值规则.lean#L317) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 47 条 · 何时开始施行](条文补录14201.lean#L320) |
| [太原市城市地下管网条例](原文/太原市城市地下管网条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03) | 73 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L74) · [第 4 条 · 并列原则核对](条文补录1401.lean#L234) · [第 5 条 · 义务](行为规范001.lean#L693) · [第 6 条 · 直接负责事项](条文补录801.lean#L416) · [第 7 条 · 直接负责事项](条文补录801.lean#L431) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 9 条 · 义务](行为规范001.lean#L697) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 12 条 · 书面方式](条文补录1201.lean#L338) · [第 13 条 · 分句条件义务](条文补录601.lean#L430) · [第 14 条 · 阶段义务](条文补录501.lean#L145) · [第 15 条 · 义务](行为规范001.lean#L701) · [第 16 条 · 条件义务](条文补录401.lean#L509) · [第 17 条 · 条件义务](条文补录401.lean#L522) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L53) · [第 19 条 · 分项义务](条文补录301.lean#L539) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 21 条 · 义务](行为规范001.lean#L705) · [第 22 条 · 阶段义务](条文补录501.lean#L158) · [23](太原市城市地下管网条例.lean#L11) · [第 24 条 · 分句条件义务](条文补录601.lean#L443) · [第 25 条 · 阶段义务](条文补录501.lean#L171) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 27 条 · 分项义务](条文补录301.lean#L559) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 31 条 · 义务](行为规范001.lean#L709) · [第 32 条 · 条件授权分支核对](条文补录14802.lean#L12) · [第 33 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 34 条 · 条件义务](条文补录401.lean#L535) · [第 35 条 · 禁止](行为规范001.lean#L713) · [第 36 条 · 禁止行为](条文补录001.lean#L725) · [第 37 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 38 条 · 逐项权限核对](条文补录4301.lean#L108) · [第 39 条 · 鼓励事项](条文补录1501.lean#L502) · [第 40 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 41 条 · 并列三项任务](条文补录1101.lean#L494) · [第 42 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L80) · [第 43 条 · 事项发生阶段核对](条文补录7001.lean#L56) · [第 44 条 · 分项义务](条文补录301.lean#L577) · [第 45 条 · 分项义务](条文补录301.lean#L598) · [第 46 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L33) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 48 条 · 义务](行为规范001.lean#L717) · [第 49 条 · 义务](行为规范001.lean#L721) · [第 50 条 · 主语或事项与履行记录](条文补录10701.lean#L157) · [第 51 条 · 阶段义务](条文补录501.lean#L184) · [第 52 条 · 阶段义务](条文补录501.lean#L197) · [第 53 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 54 条 · 及时办理](条文补录1201.lean#L364) · [55](太原市城市地下管网条例.lean#L35) · [第 56 条 · 条件义务](条文补录401.lean#L548) · [第 57 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 58 条 · 义务](行为规范001.lean#L725) · [第 59 条 · 组织实施主体](条文补录2201.lean#L168) · [第 60 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 61 条 · 义务](行为规范001.lean#L729) · [第 62 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 63 条 · 法律法规转致](条文补录1001.lean#L299) · [第 64 条 · 限期指令核对](条文补录2601.lean#L82) · [第 65 条 · 责令事项核对](条文补录2601.lean#L96) · [第 66 条 · 限期指令核对](条文补录2601.lean#L110) · [第 67 条 · 责令事项核对](条文补录2601.lean#L124) · [第 68 条 · 罚款区间](数值规则.lean#L334) · [第 69 条 · 限期指令核对](条文补录2601.lean#L138) · [第 70 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 71 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 72 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 73 条 · 何时开始施行](条文补录14201.lean#L334) |
| [太原市城市房地产交易管理条例](原文/太原市城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b) | 56 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 并列原则核对](条文补录1401.lean#L247) · [第 4 条 · 职责分工事项](条文补录801.lean#L446) · [第 5 条 · 义务](行为规范001.lean#L736) · [第 6 条 · 分项义务](条文补录301.lean#L618) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [8](太原市城市房地产交易管理条例.lean#L11) · [第 9 条 · 如实提供](条文补录1201.lean#L377) · [第 10 条 · 文书及材料核对](条文补录3001.lean#L64) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 13 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 14 条 · 分项义务](条文补录301.lean#L637) · [第 15 条 · 阶段义务](条文补录501.lean#L210) · [第 16 条 · 义务](行为规范001.lean#L740) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L124) · [18](太原市城市房地产交易管理条例.lean#L34) · [第 19 条 · 禁止行为](条文补录001.lean#L744) · [第 20 条 · 日数余量](条文补录001.lean#L762) · [第 21 条 · 期限余量](数值规则.lean#L347) · [第 22 条 · 工作日数余量](条文补录001.lean#L778) · [第 23 条 · 分项义务](条文补录301.lean#L659) · [第 24 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L28) · [第 25 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 26 条 · 分项义务](条文补录301.lean#L680) · [第 27 条 · 任一情形](条文补录001.lean#L792) · [第 28 条 · 工作日数余量](条文补录001.lean#L808) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 30 条 · 如实提供](条文补录1201.lean#L403) · [第 31 条 · 范围含有明示项目](条文补录21201.lean#L56) · [第 32 条 · 日数余量](条文补录001.lean#L822) · [第 33 条 · 分项义务](条文补录301.lean#L701) · [第 34 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 35 条 · 必经手续要求](条文补录3501.lean#L55) · [第 36 条 · 日数余量](条文补录001.lean#L836) · [第 37 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 38 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 39 条 · 日数余量](条文补录001.lean#L849) · [第 40 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 41 条 · 任一情形](条文补录001.lean#L863) · [第 42 条 · 义务](行为规范001.lean#L744) · [第 43 条 · 协助职责核对](条文补录2801.lean#L143) · [第 44 条 · 全部条件](条文补录001.lean#L881) · [第 45 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 47 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 48 条 · 禁止行为](条文补录001.lean#L899) · [第 49 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L101) · [第 50 条 · 条件许可行为](条文补录901.lean#L246) · [第 51 条 · 限期指令核对](条文补录2601.lean#L152) · [第 52 条 · 罚款区间](条文补录001.lean#L919) · [第 53 条 · 罚款区间](条文补录001.lean#L932) · [第 54 条 · 罚款区间](条文补录001.lean#L947) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 56 条 · 何时开始施行](条文补录14201.lean#L348) |
| [太原市城市排水管理条例](原文/太原市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 义务](行为规范001.lean#L751) · [第 6 条 · 同句分段核对义务与权利](条文补录13001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L755) · [第 8 条 · 条件义务](条文补录401.lean#L561) · [第 9 条 · 义务](行为规范001.lean#L759) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L175) · [第 11 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 12 条 · 日数余量](条文补录001.lean#L960) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 14 条 · 日数余量](条文补录001.lean#L975) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 17 条 · 可选办理方式](条文补录3101.lean#L68) · [第 18 条 · 义务](行为规范001.lean#L763) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 20 条 · 义务](行为规范001.lean#L767) · [第 21 条 · 义务](行为规范001.lean#L771) · [第 22 条 · 义务](行为规范001.lean#L775) · [第 23 条 · 义务](行为规范001.lean#L779) · [第 24 条 · 阶段义务](条文补录501.lean#L223) · [第 25 条 · 义务](行为规范001.lean#L783) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L377) · [第 27 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 28 条 · 办理管理主体](条文补录2201.lean#L181) · [第 29 条 · 义务](行为规范001.lean#L787) · [第 30 条 · 义务](行为规范001.lean#L791) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 32 条 · 批准或同意等前提](条文补录501.lean#L236) · [第 33 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 34 条 · 期限余量](数值规则.lean#L361) · [第 35 条 · 指定主体共同办理的核对](条文补录13901.lean#L146) · [第 36 条 · 日数提前量核对](条文补录3201.lean#L26) · [37](太原市城市排水管理条例.lean#L11) · [第 38 条 · 禁止行为](条文补录001.lean#L990) · [第 39 条 · 事项发生阶段核对](条文补录7001.lean#L71) · [第 40 条 · 义务](行为规范001.lean#L795) · [第 41 条 · 逐项可选行为核对](条文补录7901.lean#L70) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 43 条 · 任一情形](条文补录001.lean#L1013) · [第 44 条 · 限期指令核对](条文补录2601.lean#L166) · [第 45 条 · 倍数罚款](条文补录101.lean#L300) · [46](太原市城市排水管理条例.lean#L34) · [第 47 条 · 罚款区间](条文补录001.lean#L1030) · [第 48 条 · 罚款区间](条文补录001.lean#L1043) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 51 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 52 条 · 可选参照与事项核对](条文补录8501.lean#L123) · [第 53 条 · 何时开始施行](条文补录14201.lean#L362) |
| [太原市城市桥梁管理条例](原文/太原市城市桥梁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 4 条 · 原则适用核对](条文补录3801.lean#L110) · [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 6 条 · 层级履行核对](条文补录4701.lean#L313) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 8 条 · 权利行使对象核对](条文补录2901.lean#L68) · [第 9 条 · 条件禁止](条文补录401.lean#L574) · [第 10 条 · 分项义务](条文补录301.lean#L725) · [第 11 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 12 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L96) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L802) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 16 条 · 义务](行为规范001.lean#L806) · [第 17 条 · 义务](行为规范001.lean#L810) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 19 条 · 条内完整释义与用语一致性](条文补录19401.lean#L96) · [第 20 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 22 条 · 立即办理](条文补录1201.lean#L416) · [第 23 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 24 条 · 条件义务](条文补录401.lean#L587) · [第 25 条 · 并列行为核对](条文补录2301.lean#L166) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L495) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [28](太原市城市桥梁管理条例.lean#L11) · [29](太原市城市桥梁管理条例.lean#L40) · [第 30 条 · 分项义务](条文补录301.lean#L746) · [第 31 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 32 条 · 禁止行为](条文补录001.lean#L1056) · [第 33 条 · 禁止行为](条文补录001.lean#L1075) · [第 34 条 · 义务](行为规范001.lean#L814) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 36 条 · 罚款上限](条文补录101.lean#L314) · [第 37 条 · 赔偿和致损归属核对](条文补录13701.lean#L155) · [第 38 条 · 罚款区间](数值规则.lean#L375) · [第 39 条 · 罚款区间](条文补录001.lean#L1094) · [第 40 条 · 赔偿和致损归属核对](条文补录13701.lean#L173) · [第 41 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 43 条 · 参照执行与事项核对](条文补录8501.lean#L151) · [第 44 条 · 何时开始施行](条文补录14201.lean#L376) |
| [太原市城市绿化条例](原文/太原市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217) | 55 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 层级履行核对](条文补录4701.lean#L328) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 5 条 · 办理程度核对](条文补录2501.lean#L169) · [第 6 条 · 直接负责事项](条文补录801.lean#L491) · [7](太原市城市绿化条例.lean#L65) · [第 8 条 · 并列两项任务](条文补录1101.lean#L507) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 10 条 · 层级履行核对](条文补录4701.lean#L343) · [第 11 条 · 条件义务](条文补录401.lean#L600) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 13 条 · 义务](行为规范001.lean#L821) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 15 条 · 数量下限](条文补录101.lean#L325) · [第 16 条 · 条件禁止](条文补录401.lean#L613) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 18 条 · 明确事项核对](条文补录3001.lean#L90) · [19](太原市城市绿化条例.lean#L11) · [第 20 条 · 期限余量](数值规则.lean#L388) · [第 21 条 · 义务与禁止](条文补录601.lean#L508) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 23 条 · 并列义务](条文补录401.lean#L626) · [第 24 条 · 数量下限](条文补录101.lean#L342) · [第 25 条 · 征求职责核对](条文补录2801.lean#L156) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 28 条 · 会同办理](条文补录1201.lean#L429) · [29](太原市城市绿化条例.lean#L30) · [第 30 条 · 会同办理](条文补录1201.lean#L442) · [第 31 条 · 鼓励事项](条文补录1501.lean#L516) · [第 32 条 · 办理管理主体](条文补录2201.lean#L194) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 34 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L134) · [第 35 条 · 数量上限](条文补录101.lean#L358) · [第 36 条 · 工作日数余量](条文补录001.lean#L1107) · [第 37 条 · 决定审批主体](条文补录2201.lean#L207) · [第 38 条 · 阶段义务](条文补录501.lean#L249) · [第 39 条 · 日数余量](条文补录001.lean#L1133) · [第 40 条 · 阶段义务](条文补录501.lean#L262) · [第 41 条 · 加强工作](条文补录1701.lean#L220) · [第 42 条 · 禁止行为](条文补录001.lean#L1146) · [第 43 条 · 条件义务](条文补录401.lean#L639) · [第 44 条 · 条件许可行为](条文补录901.lean#L259) · [第 45 条 · 责令事项及前提核对](条文补录13701.lean#L191) · [第 46 条 · 罚款区间](条文补录001.lean#L1170) · [第 47 条 · 限期指令核对](条文补录2601.lean#L180) · [第 48 条 · 罚款区间](条文补录001.lean#L1183) · [第 49 条 · 罚款区间](条文补录001.lean#L1196) · [第 50 条 · 罚款区间](条文补录001.lean#L1213) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 52 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 53 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 54 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 55 条 · 何时开始施行](条文补录14201.lean#L390) |
| [太原市城市节约用水条例](原文/太原市城市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 直接负责事项](条文补录801.lean#L506) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 5 条 · 并列三项任务](条文补录1101.lean#L520) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L126) · [7](太原市城市节约用水条例.lean#L11) · [第 8 条 · 阶段义务](条文补录501.lean#L275) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 10 条 · 列举条件择一核对](条文补录4201.lean#L95) · [第 11 条 · 会同办理](条文补录1201.lean#L455) · [第 12 条 · 决定审批主体](条文补录2201.lean#L220) · [第 13 条 · 义务](行为规范001.lean#L828) · [14](太原市城市节约用水条例.lean#L28) · [15](太原市城市节约用水条例.lean#L64) · [第 16 条 · 条件义务](条文补录401.lean#L652) · [第 17 条 · 条件义务](条文补录401.lean#L665) · [第 18 条 · 义务](行为规范001.lean#L832) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L193) · [第 20 条 · 条件许可行为](条文补录901.lean#L272) · [第 21 条 · 并列两项任务](条文补录1101.lean#L533) · [第 22 条 · 义务](行为规范001.lean#L836) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 24 条 · 加强工作](条文补录1701.lean#L233) · [第 25 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 26 条 · 罚款区间](条文补录001.lean#L1226) · [第 27 条 · 罚款区间](条文补录001.lean#L1239) · [第 28 条 · 罚款区间](条文补录001.lean#L1252) · [第 29 条 · 罚款区间](数值规则.lean#L402) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 31 条 · 何时开始施行](条文补录14201.lean#L404) |
| [太原市城市规划条例](原文/太原市城市规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb) | 51 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 直接负责事项](条文补录801.lean#L521) · [第 4 条 · 规划方案核对](条文补录1401.lean#L260) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 6 条 · 公示公开要求](条文补录2401.lean#L37) · [第 7 条 · 阶段义务](条文补录501.lean#L288) · [第 8 条 · 决定审批主体](条文补录2201.lean#L233) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 10 条 · 办理管理主体](条文补录2201.lean#L246) · [第 11 条 · 办理管理主体](条文补录2201.lean#L259) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L116) · [第 13 条 · 并列原则核对](条文补录1401.lean#L273) · [第 14 条 · 阶段义务](条文补录501.lean#L301) · [15](太原市城市规划条例.lean#L11) · [第 16 条 · 标准规范核对](条文补录1401.lean#L286) · [第 17 条 · 办理程度核对](条文补录2501.lean#L195) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L211) · [第 19 条 · 规划方案核对](条文补录1401.lean#L299) · [第 20 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 22 条 · 数量上限](条文补录101.lean#L372) · [第 23 条 · 义务](行为规范001.lean#L75) · [第 24 条 · 义务](行为规范001.lean#L79) · [第 25 条 · 阶段义务](条文补录501.lean#L314) · [第 26 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 29 条 · 未办手续禁止分支](条文补录3501.lean#L69) · [第 30 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 31 条 · 数量上限](条文补录101.lean#L383) · [第 32 条 · 义务接收对象核对](条文补录2901.lean#L82) · [第 33 条 · 编制文件](条文补录1601.lean#L376) · [第 34 条 · 按项核对办理规定](条文补录9301.lean#L148) · [35](太原市城市规划条例.lean#L27) · [第 36 条 · 条件义务](条文补录401.lean#L678) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L208) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 39 条 · 数量上限](条文补录101.lean#L396) · [第 40 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 41 条 · 规划方案核对](条文补录1401.lean#L312) · [第 42 条 · 义务](行为规范001.lean#L83) · [第 43 条 · 并列行为核对](条文补录2301.lean#L180) · [第 44 条 · 条件许可行为](条文补录901.lean#L285) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 46 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 47 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [48](太原市城市规划条例.lean#L52) · [第 49 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 51 条 · 何时开始施行](条文补录14201.lean#L418) |
| [太原市城市道路管理条例](原文/太原市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54) | 32 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 直接负责事项](条文补录801.lean#L536) · [第 4 条 · 义务](行为规范001.lean#L843) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [6](太原市城市道路管理条例.lean#L50) · [7](太原市城市道路管理条例.lean#L11) · [第 8 条 · 标准规范核对](条文补录1401.lean#L325) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 10 条 · 条件义务](条文补录401.lean#L691) · [第 11 条 · 日数余量](条文补录001.lean#L1265) · [第 12 条 · 及时办理](条文补录1201.lean#L468) · [第 13 条 · 办理程度核对](条文补录2501.lean#L221) · [第 14 条 · 并列行为核对](条文补录2301.lean#L194) · [第 15 条 · 禁止行为](条文补录001.lean#L1280) · [第 16 条 · 阶段禁止](条文补录501.lean#L327) · [第 17 条 · 义务](行为规范001.lean#L847) · [第 18 条 · 条件义务](条文补录401.lean#L704) · [第 19 条 · 条件义务](条文补录401.lean#L717) · [第 20 条 · 条件义务](条文补录401.lean#L730) · [21](太原市城市道路管理条例.lean#L25) · [第 22 条 · 条件义务](条文补录401.lean#L743) · [第 23 条 · 及时办理](条文补录1201.lean#L481) · [第 24 条 · 未办手续禁止分支](条文补录3501.lean#L83) · [第 25 条 · 标准规范核对](条文补录1401.lean#L338) · [第 26 条 · 标准规范核对](条文补录1401.lean#L351) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 28 条 · 罚款区间](数值规则.lean#L415) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 31 条 · 参照执行与事项核对](条文补录8501.lean#L193) · [第 32 条 · 何时开始施行](条文补录14201.lean#L432) |
| [太原市大数据发展促进条例](原文/太原市大数据发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L766) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 5 条 · 直接负责事项](条文补录801.lean#L551) · [第 6 条 · 制定编制主体](条文补录2201.lean#L272) · [第 7 条 · 义务](行为规范001.lean#L854) · [第 8 条 · 阶段义务](条文补录501.lean#L340) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 11 条 · 加强工作](条文补录1701.lean#L246) · [12](太原市大数据发展促进条例.lean#L11) · [第 13 条 · 并列三项任务](条文补录1101.lean#L546) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 16 条 · 推动职责核对](条文补录2801.lean#L169) · [第 17 条 · 并列两项任务](条文补录1101.lean#L559) · [第 18 条 · 加强工作](条文补录1701.lean#L259) · [第 19 条 · 义务](行为规范001.lean#L858) · [第 20 条 · 鼓励事项](条文补录1501.lean#L530) · [第 21 条 · 加强工作](条文补录1701.lean#L272) · [第 22 条 · 加强工作](条文补录1701.lean#L285) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 24 条 · 并列两项任务](条文补录1101.lean#L572) · [第 25 条 · 义务](行为规范001.lean#L862) · [第 26 条 · 支持事项](条文补录1501.lean#L544) · [第 27 条 · 支持事项](条文补录1501.lean#L558) · [28](太原市大数据发展促进条例.lean#L37) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 30 条 · 责任转致核对](条文补录3301.lean#L82) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 32 条 · 何时开始施行](条文补录001.lean#L1304) |
| [太原市大气污染防治条例](原文/太原市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L783) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 5 条 · 职责分工事项](条文补录801.lean#L566) · [第 6 条 · 公示公开要求](条文补录2401.lean#L50) · [第 7 条 · 并列两项任务](条文补录1101.lean#L585) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 9 条 · 义务](行为规范001.lean#L869) · [第 10 条 · 并列两项任务](条文补录1101.lean#L598) · [第 11 条 · 层级职责核对](条文补录4701.lean#L358) · [第 12 条 · 登记备案要求](条文补录2401.lean#L63) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 15 条 · 两项禁止](条文补录601.lean#L547) · [第 16 条 · 及时办理](条文补录1201.lean#L507) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 18 条 · 登记备案要求](条文补录2401.lean#L76) · [第 19 条 · 条件禁止](条文补录401.lean#L756) · [第 20 条 · 并列行为核对](条文补录2301.lean#L208) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 23 条 · 分句条件义务](条文补录601.lean#L560) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 25 条 · 层级权限核对](条文补录4701.lean#L373) · [第 26 条 · 义务](行为规范001.lean#L873) · [第 27 条 · 义务](行为规范001.lean#L877) · [第 28 条 · 并列三项任务](条文补录1101.lean#L611) · [第 29 条 · 加强工作](条文补录1701.lean#L298) · [第 30 条 · 加强工作](条文补录1701.lean#L311) · [第 31 条 · 层级履行核对](条文补录4701.lean#L388) · [第 32 条 · 并列三项任务](条文补录1101.lean#L624) · [33](太原市大气污染防治条例.lean#L11) · [第 34 条 · 阶段义务](条文补录501.lean#L353) · [第 35 条 · 责任转致核对](条文补录3301.lean#L96) · [36](太原市大气污染防治条例.lean#L27) · [第 37 条 · 罚款区间](条文补录001.lean#L1317) · [第 38 条 · 罚款区间](数值规则.lean#L433) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 40 条 · 何时开始施行](条文补录14201.lean#L446) |
| [太原市天然林保护条例](原文/太原市天然林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 5 条 · 直接负责事项](条文补录801.lean#L581) · [第 6 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L90) · [第 8 条 · 制定文件](条文补录1601.lean#L428) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 10 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 11 条 · 义务](行为规范001.lean#L94) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 13 条 · 分句条件义务](条文补录601.lean#L573) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L207) · [15](太原市天然林保护条例.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L98) · [第 17 条 · 擅自行为限制](条文补录1301.lean#L468) · [第 18 条 · 规定要求核对](条文补录1401.lean#L364) · [19](太原市天然林保护条例.lean#L54) · [第 20 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 22 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 23 条 · 倍数罚款](条文补录101.lean#L410) · [第 24 条 · 责令事项核对](条文补录2601.lean#L194) · [第 25 条 · 限期指令核对](条文补录2601.lean#L208) · [26](太原市天然林保护条例.lean#L27) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 29 条 · 何时开始施行](条文补录14201.lean#L460) |
| [太原市奖励和保护见义勇为人员条例](原文/太原市奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 4 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 5 条 · 义务](行为规范001.lean#L105) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [7](太原市奖励和保护见义勇为人员条例.lean#L11) · [第 8 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 9 条 · 前件和对应事项之事后办理](条文补录19501.lean#L62) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 11 条 · 及时办理](条文补录1201.lean#L520) · [第 12 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L32) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 14 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L30) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 16 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 18 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 21 条 · 可选行为记录](条文补录9901.lean#L50) · [22](太原市奖励和保护见义勇为人员条例.lean#L38) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 24 条 · 经准许或通过后的事项时序](条文补录14809.lean#L48) |
| [太原市学前教育管理条例](原文/太原市学前教育管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L229) · [第 6 条 · 义务](行为规范001.lean#L884) · [第 7 条 · 职责分工事项](条文补录801.lean#L596) · [第 8 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 9 条 · 全部条件](条文补录001.lean#L1330) · [第 10 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 11 条 · 义务](行为规范001.lean#L888) · [第 12 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 15 条 · 义务](行为规范001.lean#L892) · [第 16 条 · 规定要求核对](条文补录1401.lean#L377) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 19 条 · 义务](行为规范001.lean#L896) · [第 20 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L9) · [第 21 条 · 义务](行为规范001.lean#L900) · [第 22 条 · 义务](行为规范001.lean#L904) · [第 23 条 · 义务](行为规范001.lean#L908) · [第 24 条 · 层级履行核对](条文补录4701.lean#L403) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 26 条 · 制定文件](条文补录1601.lean#L441) · [27](太原市学前教育管理条例.lean#L11) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 29 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [30](太原市学前教育管理条例.lean#L28) · [第 31 条 · 禁止](行为规范001.lean#L912) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 33 条 · 分句条件禁止](条文补录601.lean#L586) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 35 条 · 禁止](行为规范001.lean#L916) · [第 36 条 · 限期指令核对](条文补录2601.lean#L222) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 38 条 · 任一情形](条文补录001.lean#L1347) · [第 39 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 41 条 · 何时开始施行](条文补录14201.lean#L477) |
| [太原市学校安全条例](原文/太原市学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和事项](条文补录301.lean#L799) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 直接负责事项](条文补录801.lean#L611) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L247) · [第 9 条 · 义务](行为规范001.lean#L923) · [第 10 条 · 并列义务](条文补录401.lean#L769) · [第 11 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 12 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L30) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 15 条 · 条件义务](条文补录401.lean#L782) · [第 16 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 17 条 · 条件义务](条文补录401.lean#L795) · [第 18 条 · 义务](行为规范001.lean#L927) · [第 19 条 · 义务](行为规范001.lean#L931) · [第 20 条 · 义务](行为规范001.lean#L935) · [第 21 条 · 义务](行为规范001.lean#L939) · [第 22 条 · 义务](行为规范001.lean#L943) · [第 23 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 24 条 · 标准规范核对](条文补录1401.lean#L390) · [第 25 条 · 周期办理](条文补录1201.lean#L533) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 27 条 · 义务](行为规范001.lean#L947) · [第 28 条 · 义务](行为规范001.lean#L951) · [29](太原市学校安全条例.lean#L11) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L454) · [第 31 条 · 并列两项任务](条文补录1101.lean#L637) · [第 32 条 · 义务](行为规范001.lean#L955) · [第 33 条 · 义务](行为规范001.lean#L959) · [第 34 条 · 并列行为核对](条文补录2301.lean#L222) · [第 35 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L9) · [第 36 条 · 义务与禁止](条文补录601.lean#L599) · [第 37 条 · 制定文件](条文补录1601.lean#L467) · [38](太原市学校安全条例.lean#L29) · [第 39 条 · 义务](行为规范001.lean#L963) · [第 40 条 · 义务](行为规范001.lean#L967) · [第 41 条 · 义务](行为规范001.lean#L971) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L546) · [第 43 条 · 分项义务](条文补录301.lean#L818) · [第 44 条 · 义务](行为规范001.lean#L975) · [第 45 条 · 条件义务](条文补录401.lean#L808) · [第 46 条 · 阶段义务](条文补录501.lean#L366) · [第 47 条 · 立即办理](条文补录1201.lean#L559) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 49 条 · 任一情形](条文补录001.lean#L1366) · [第 50 条 · 及时办理](条文补录1201.lean#L572) · [第 51 条 · 责任转致核对](条文补录3301.lean#L110) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 57 条 · 何时开始施行](条文补录001.lean#L1388) |
| [太原市客运出租汽车服务管理条例](原文/太原市客运出租汽车服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L838) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L146) · [第 4 条 · 并列原则核对](条文补录1401.lean#L403) · [第 5 条 · 组织职责核对](条文补录2801.lean#L182) · [第 6 条 · 直接负责事项](条文补录801.lean#L626) · [第 7 条 · 并列行为核对](条文补录2301.lean#L236) · [第 8 条 · 鼓励事项](条文补录1501.lean#L572) · [第 9 条 · 义务](行为规范001.lean#L982) · [第 10 条 · 条件义务](条文补录401.lean#L821) · [第 11 条 · 数量上限](条文补录101.lean#L426) · [第 12 条 · 全部条件](条文补录001.lean#L1401) · [第 13 条 · 日数余量](条文补录001.lean#L1421) · [第 14 条 · 全部条件](条文补录001.lean#L1442) · [第 15 条 · 义务](行为规范001.lean#L986) · [第 16 条 · 分项义务](条文补录301.lean#L854) · [17](太原市客运出租汽车服务管理条例.lean#L11) · [第 18 条 · 条件禁止](条文补录401.lean#L834) · [第 19 条 · 提前量](条文补录101.lean#L438) · [第 20 条 · 期限余量](数值规则.lean#L446) · [21](太原市客运出租汽车服务管理条例.lean#L26) · [第 22 条 · 分项义务](条文补录301.lean#L875) · [第 23 条 · 禁止行为](条文补录001.lean#L1465) · [第 24 条 · 分项义务](条文补录301.lean#L899) · [第 25 条 · 任一情形](条文补录001.lean#L1485) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 27 条 · 层级履行核对](条文补录4701.lean#L418) · [第 28 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L54) · [第 29 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 30 条 · 擅自行为限制](条文补录1301.lean#L520) · [第 31 条 · 分项义务](条文补录301.lean#L926) · [第 32 条 · 义务](行为规范001.lean#L990) · [第 33 条 · 选项和选项分句分别核对](条文补录10301.lean#L60) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 35 条 · 义务](行为规范001.lean#L994) · [第 36 条 · 工作日数余量](条文补录001.lean#L1502) · [第 37 条 · 任一情形](条文补录001.lean#L1516) · [第 38 条 · 任一情形](条文补录001.lean#L1534) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 40 条 · 罚款区间](条文补录001.lean#L1553) · [第 41 条 · 罚款区间](条文补录001.lean#L1566) · [第 42 条 · 罚款区间](条文补录001.lean#L1582) · [第 43 条 · 任一情形](条文补录001.lean#L1596) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 45 条 · 任一情形](条文补录001.lean#L1611) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 47 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 48 条 · 何时开始施行](条文补录14201.lean#L491) |
| [太原市崛山围山景区建设和管理办法](原文/太原市崛山围山景区建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9) | 31 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L147) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [3](太原市崛山围山景区建设和管理办法.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L416) · [第 5 条 · 义务](行为规范001.lean#L1001) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 7 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 8 条 · 分句前提与独立行权核查](条文补录19701.lean#L28) · [第 9 条 · 义务](行为规范001.lean#L1005) · [第 10 条 · 协同原则与两端核对](条文补录7701.lean#L71) · [第 11 条 · 义务](行为规范001.lean#L1009) · [第 12 条 · 禁止](行为规范001.lean#L1013) · [第 13 条 · 义务](行为规范001.lean#L1017) · [第 14 条 · 义务](行为规范001.lean#L1021) · [第 15 条 · 义务](行为规范001.lean#L1025) · [第 16 条 · 义务](行为规范001.lean#L1029) · [第 17 条 · 义务](行为规范001.lean#L1033) · [第 18 条 · 条件义务](条文补录401.lean#L847) · [第 19 条 · 及时办理](条文补录1201.lean#L585) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 21 条 · 义务](行为规范001.lean#L1037) · [第 22 条 · 义务](行为规范001.lean#L1041) · [第 23 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 24 条 · 首项核对明列禁止](条文补录17501.lean#L117) · [25](太原市崛山围山景区建设和管理办法.lean#L27) · [第 26 条 · 责令事项核对](条文补录2601.lean#L236) · [第 27 条 · 任一情形](条文补录001.lean#L1631) · [第 28 条 · 责令事项核对](条文补录2601.lean#L250) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 31 条 · 何时开始施行](条文补录14201.lean#L505) |
| [太原市市容和环境卫生管理办法](原文/太原市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 直接负责事项](条文补录801.lean#L641) · [第 4 条 · 义务](行为规范001.lean#L1048) · [第 5 条 · 并列行动分别核对](条文补录6001.lean#L205) · [第 6 条 · 义务](行为规范001.lean#L1052) · [第 7 条 · 并列两项任务](条文补录1101.lean#L650) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L220) · [第 9 条 · 标准规范核对](条文补录1401.lean#L429) · [第 10 条 · 义务](行为规范001.lean#L1056) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 12 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 13 条 · 条件许可行为](条文补录901.lean#L298) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 15 条 · 标准规范核对](条文补录1401.lean#L442) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 19 条 · 分句条件义务](条文补录601.lean#L612) · [第 20 条 · 必经手续要求](条文补录3501.lean#L97) · [第 21 条 · 禁止](行为规范001.lean#L1060) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 23 条 · 办理管理主体](条文补录2201.lean#L285) · [第 24 条 · 禁止](行为规范001.lean#L1064) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 26 条 · 禁止](行为规范001.lean#L1068) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 30 条 · 分句条件义务](条文补录601.lean#L625) · [第 31 条 · 逐项禁令核对](条文补录4301.lean#L140) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L598) · [33](太原市市容和环境卫生管理办法.lean#L11) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 35 条 · 条件义务](条文补录401.lean#L860) · [第 36 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [37](太原市市容和环境卫生管理办法.lean#L26) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 39 条 · 办理管理主体](条文补录2201.lean#L298) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 41 条 · 履行时间限定核对](条文补录6201.lean#L74) · [第 42 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 43 条 · 同句分段核对义务与禁止](条文补录13001.lean#L30) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 45 条 · 义务](行为规范001.lean#L1072) · [第 46 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 47 条 · 登记备案要求](条文补录2401.lean#L89) · [第 48 条 · 并列行为核对](条文补录2301.lean#L250) · [第 49 条 · 可选事项正反记录核对](条文补录9701.lean#L212) · [第 50 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 51 条 · 任一情形](条文补录001.lean#L1646) · [第 52 条 · 罚款区间](条文补录001.lean#L1668) · [第 53 条 · 罚款区间](数值规则.lean#L459) · [第 54 条 · 任一情形](条文补录001.lean#L1681) · [第 55 条 · 罚款区间](条文补录001.lean#L1698) · [第 56 条 · 罚款上限](条文补录101.lean#L449) · [第 57 条 · 任一情形](条文补录001.lean#L1711) · [第 58 条 · 罚款区间](条文补录001.lean#L1727) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 61 条 · 办理管理主体](条文补录2201.lean#L311) · [第 62 条 · 何时开始施行](条文补录14201.lean#L519) |
| [太原市户外广告设施设置管理办法](原文/太原市户外广告设施设置管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae) | 37 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 2 条 · 地域和事项](条文补录301.lean#L947) · [第 3 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L54) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [5](太原市户外广告设施设置管理办法.lean#L54) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 7 条 · 规定要求核对](条文补录1401.lean#L455) · [第 8 条 · 直接负责事项](条文补录801.lean#L656) · [第 9 条 · 主体权利行使](条文补录901.lean#L311) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 11 条 · 任一情形](条文补录001.lean#L1749) · [第 12 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 13 条 · 决定审批主体](条文补录2201.lean#L324) · [第 14 条 · 义务](行为规范001.lean#L1079) · [15](太原市户外广告设施设置管理办法.lean#L11) · [第 16 条 · 必经手续要求](条文补录3501.lean#L111) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 18 条 · 义务](行为规范001.lean#L1083) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 20 条 · 公示公开要求](条文补录2401.lean#L102) · [第 21 条 · 组织实施主体](条文补录2201.lean#L337) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 23 条 · 日数余量](条文补录001.lean#L1769) · [第 24 条 · 分句条件义务](条文补录601.lean#L638) · [第 25 条 · 分句条件义务](条文补录601.lean#L651) · [第 26 条 · 分句条件义务](条文补录601.lean#L664) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 28 条 · 义务](行为规范001.lean#L1087) · [第 29 条 · 处罚条件及认定核对](条文补录13701.lean#L209) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 31 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 32 条 · 罚款区间](数值规则.lean#L472) · [33](太原市户外广告设施设置管理办法.lean#L28) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 36 条 · 条件许可行为](条文补录901.lean#L324) · [第 37 条 · 何时开始施行](条文补录14201.lean#L536) |
| [太原市拥军优属规定](原文/太原市拥军优属规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04) | 29 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [2](太原市拥军优属规定.lean#L88) · [3](太原市拥军优属规定.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L671) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 7 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 8 条 · 分句条件义务](条文补录601.lean#L677) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L624) · [10](太原市拥军优属规定.lean#L105) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 12 条 · 两项禁止](条文补录601.lean#L690) · [13](太原市拥军优属规定.lean#L34) · [14](太原市拥军优属规定.lean#L120) · [15](太原市拥军优属规定.lean#L134) · [16](太原市拥军优属规定.lean#L59) · [第 17 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 19 条 · 按时办理](条文补录1201.lean#L611) · [20](太原市拥军优属规定.lean#L173) · [第 21 条 · 行动优先性核对](条文补录2501.lean#L260) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 25 条 · 并列行为核对](条文补录2301.lean#L264) · [26](太原市拥军优属规定.lean#L190) · [27](太原市拥军优属规定.lean#L207) · [第 28 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 29 条 · 何时开始施行](条文补录14401.lean#L14) |
| [太原市文明行为促进条例](原文/太原市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L963) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 6 条 · 直接负责事项](条文补录801.lean#L686) · [第 7 条 · 义务](行为规范001.lean#L1094) · [第 8 条 · 机构身份与应办事项记录](条文补录14807.lean#L46) · [第 9 条 · 义务](行为规范001.lean#L1098) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 11 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 15 条 · 条件义务](条文补录401.lean#L873) · [16](太原市文明行为促进条例.lean#L11) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L480) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 20 条 · 并列两项任务](条文补录1101.lean#L663) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L493) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 24 条 · 义务](行为规范001.lean#L1102) · [第 25 条 · 义务](行为规范001.lean#L1106) · [第 26 条 · 义务](行为规范001.lean#L1110) · [第 27 条 · 主体许可行为](条文补录901.lean#L337) · [第 28 条 · 并列行为核对](条文补录2301.lean#L278) · [第 29 条 · 组织职责核对](条文补录2801.lean#L195) · [第 30 条 · 制定文件](条文补录1601.lean#L519) · [31](太原市文明行为促进条例.lean#L25) · [第 32 条 · 适用语境与行使权利](条文补录14810.lean#L11) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L227) · [第 34 条 · 任一情形](条文补录001.lean#L1782) · [第 35 条 · 任一情形](条文补录001.lean#L1800) · [第 36 条 · 罚款区间](条文补录001.lean#L1817) · [第 37 条 · 罚款区间](数值规则.lean#L488) · [第 38 条 · 本法规的违反与遵守](条文补录32601.lean#L22) · [第 39 条 · 罚款区间](条文补录001.lean#L1830) · [第 40 条 · 任一情形](条文补录001.lean#L1843) · [第 41 条 · 罚款区间](条文补录001.lean#L1859) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 43 条 · 法律法规转致](条文补录1001.lean#L624) · [第 44 条 · 处分对象及认定核对](条文补录14803.lean#L29) · [第 45 条 · 何时开始施行](条文补录001.lean#L1872) |
| [太原市文物保护和管理办法](原文/太原市文物保护和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc) | 30 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 直接负责事项](条文补录801.lean#L701) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 6 条 · 明文义务的履行记录](条文补录19201.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L1117) · [第 8 条 · 周期办理](条文补录1201.lean#L624) · [第 9 条 · 义务](行为规范001.lean#L1121) · [10](太原市文物保护和管理办法.lean#L11) · [第 11 条 · 条件许可行为](条文补录901.lean#L350) · [第 12 条 · 禁止行为](条文补录001.lean#L1885) · [第 13 条 · 义务](行为规范001.lean#L1125) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 17 条 · 义务](行为规范001.lean#L1129) · [第 18 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 19 条 · 义务](行为规范001.lean#L1133) · [第 20 条 · 鼓励事项](条文补录1501.lean#L586) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 22 条 · 日数余量](条文补录001.lean#L1903) · [第 23 条 · 期限余量](数值规则.lean#L501) · [24](太原市文物保护和管理办法.lean#L37) · [第 25 条 · 条件许可行为](条文补录901.lean#L363) · [第 26 条 · 分句条件禁止](条文补录601.lean#L729) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L245) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 29 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 30 条 · 何时开始施行](条文补录14201.lean#L550) |
| [太原市晋祠保护条例](原文/太原市晋祠保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae) | 23 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L47) · [2](太原市晋祠保护条例.lean#L11) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [5](太原市晋祠保护条例.lean#L32) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L1140) · [第 8 条 · 义务](行为规范001.lean#L1144) · [第 9 条 · 义务](行为规范001.lean#L1148) · [第 10 条 · 义务](行为规范001.lean#L1152) · [第 11 条 · 禁止行为](条文补录001.lean#L1918) · [12](太原市晋祠保护条例.lean#L74) · [第 13 条 · 并列行为核对](条文补录2301.lean#L292) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L247) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 17 条 · 禁止行为](条文补录001.lean#L1937) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 19 条 · 罚款上限](条文补录101.lean#L460) · [第 20 条 · 罚款区间](数值规则.lean#L514) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 23 条 · 何时开始施行](条文补录14201.lean#L567) |
| [太原市晋祠泉域水资源保护条例](原文/太原市晋祠泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [2](太原市晋祠泉域水资源保护条例.lean#L63) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 4 条 · 加强工作](条文补录1701.lean#L324) · [第 5 条 · 直接负责事项](条文补录801.lean#L716) · [第 6 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L87) · [7](太原市晋祠泉域水资源保护条例.lean#L11) · [第 8 条 · 分项禁止](条文补录301.lean#L979) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 12 条 · 文书及材料核对](条文补录3001.lean#L103) · [第 13 条 · 义务接收对象核对](条文补录2901.lean#L96) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L236) · [15](太原市晋祠泉域水资源保护条例.lean#L34) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 17 条 · 并列行为核对](条文补录2301.lean#L306) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L379) · [第 19 条 · 义务](行为规范001.lean#L1159) · [第 20 条 · 条件义务](条文补录401.lean#L886) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 23 条 · 任一情形](条文补录001.lean#L1955) · [第 24 条 · 罚款区间](数值规则.lean#L527) · [第 25 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 28 条 · 何时开始施行](条文补录14201.lean#L584) |
| [太原市晋阳古城遗址保护管理条例](原文/太原市晋阳古城遗址保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 4 条 · 义务](行为规范001.lean#L112) · [第 5 条 · 职责分工事项](条文补录801.lean#L731) · [第 6 条 · 鼓励事项](条文补录1501.lean#L600) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 8 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L102) · [第 9 条 · 义务](行为规范001.lean#L116) · [10](太原市晋阳古城遗址保护管理条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L120) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L728) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L742) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L236) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L235) · [第 18 条 · 符合要求核对](条文补录3801.lean#L194) · [第 19 条 · 明确事项核对](条文补录3001.lean#L116) · [第 20 条 · 义务](行为规范001.lean#L124) · [第 21 条 · 及时办理](条文补录1201.lean#L637) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L614) · [第 23 条 · 支持事项](条文补录1501.lean#L628) · [第 24 条 · 并列义务](条文补录401.lean#L899) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 26 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 27 条 · 追责前提及认定核对](条文补录13701.lean#L263) · [28](太原市晋阳古城遗址保护管理条例.lean#L30) · [第 29 条 · 何时开始施行](条文补录14201.lean#L598) |
| [太原市晋阳湖生态保护与修复条例](原文/太原市晋阳湖生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 义务](行为规范001.lean#L1166) · [第 5 条 · 职责分工事项](条文补录801.lean#L746) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 7 条 · 组织活动](条文补录1701.lean#L337) · [第 8 条 · 主体权利行使](条文补录901.lean#L376) · [第 9 条 · 义务](行为规范001.lean#L1170) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 11 条 · 分项义务](条文补录301.lean#L1009) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L286) · [13](太原市晋阳湖生态保护与修复条例.lean#L11) · [第 14 条 · 并列行为核对](条文补录2301.lean#L320) · [第 15 条 · 层级履行核对](条文补录4701.lean#L433) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [17](太原市晋阳湖生态保护与修复条例.lean#L26) · [第 18 条 · 禁止行为](条文补录001.lean#L1972) · [第 19 条 · 禁止行为](条文补录001.lean#L1990) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 21 条 · 分句条件禁止](条文补录601.lean#L755) · [第 22 条 · 义务](行为规范001.lean#L1174) · [第 23 条 · 层级履行核对](条文补录4701.lean#L448) · [第 24 条 · 并列两项任务](条文补录1101.lean#L676) · [第 25 条 · 并列四项任务](条文补录1101.lean#L689) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L299) · [第 27 条 · 义务](行为规范001.lean#L1178) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L312) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 31 条 · 义务](行为规范001.lean#L1182) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L545) · [第 33 条 · 义务](行为规范001.lean#L1186) · [第 34 条 · 责任转致核对](条文补录3301.lean#L124) · [第 35 条 · 罚款区间](数值规则.lean#L540) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 37 条 · 何时开始施行](条文补录001.lean#L2014) |
| [太原市机动车和非道路移动机械排气污染防治办法](原文/太原市机动车和非道路移动机械排气污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 义务](行为规范001.lean#L1193) · [第 5 条 · 直接负责事项](条文补录801.lean#L761) · [第 6 条 · 并列四项任务](条文补录1101.lean#L702) · [第 7 条 · 加强工作](条文补录1701.lean#L350) · [第 8 条 · 表彰奖励适用对象核对](条文补录4801.lean#L117) · [第 9 条 · 义务](行为规范001.lean#L1197) · [第 10 条 · 鼓励事项](条文补录1501.lean#L642) · [第 11 条 · 阶段义务](条文补录501.lean#L392) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 16 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L165) · [第 17 条 · 条件禁止](条文补录401.lean#L912) · [第 18 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L62) · [19](太原市机动车和非道路移动机械排气污染防治办法.lean#L11) · [第 20 条 · 主体许可行为](条文补录901.lean#L389) · [第 21 条 · 分句条件义务](条文补录601.lean#L768) · [第 22 条 · 分项义务](条文补录301.lean#L1029) · [第 23 条 · 许可条件与依据](条文补录2101.lean#L142) · [第 24 条 · 制定编制主体](条文补录2201.lean#L350) · [第 25 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L196) · [第 26 条 · 首项明确行为的选择办理](条文补录18401.lean#L113) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 28 条 · 分项义务](条文补录301.lean#L1050) · [第 29 条 · 义务](行为规范001.lean#L1201) · [第 30 条 · 首项核对办理要求](条文补录17501.lean#L138) · [第 31 条 · 并列两项任务](条文补录1101.lean#L715) · [第 32 条 · 社会公开](条文补录1201.lean#L650) · [第 33 条 · 阶段义务](条文补录501.lean#L405) · [第 34 条 · 责任转致核对](条文补录3301.lean#L138) · [第 35 条 · 罚款区间](数值规则.lean#L553) · [第 36 条 · 任一情形](条文补录001.lean#L2027) · [第 37 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 38 条 · 依法办理主体核对](条文补录5501.lean#L54) · [39](太原市机动车和非道路移动机械排气污染防治办法.lean#L33) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 41 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 42 条 · 何时开始施行](条文补录18101.lean#L31) |
| [太原市森林防火条例](原文/太原市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1069) · [3](太原市森林防火条例.lean#L77) · [第 4 条 · 机关与会议行为对应](条文补录29201.lean#L26) · [第 5 条 · 职责分工事项](条文补录801.lean#L776) · [6](太原市森林防火条例.lean#L87) · [7](太原市森林防火条例.lean#L11) · [第 8 条 · 并列五项任务](条文补录1101.lean#L728) · [第 9 条 · 按起止月日核对年度区间](条文补录31101.lean#L8) · [第 10 条 · 可选办理方式](条文补录3101.lean#L96) · [第 11 条 · 并列行为核对](条文补录2301.lean#L334) · [第 12 条 · 向特定机关报告或申请](条文补录29201.lean#L44) · [第 13 条 · 禁止行为](条文补录001.lean#L2045) · [14](太原市森林防火条例.lean#L97) · [第 15 条 · 组织职责核对](条文补录2801.lean#L208) · [第 16 条 · 经指定机关办理的程序前提](条文补录29201.lean#L62) · [第 17 条 · 义务与禁止](条文补录601.lean#L781) · [第 18 条 · 并列义务](条文补录401.lean#L925) · [第 19 条 · 条件义务](条文补录401.lean#L938) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 21 条 · 编制文件](条文补录1601.lean#L558) · [第 22 条 · 立即办理](条文补录1201.lean#L663) · [第 23 条 · 阶段义务](条文补录501.lean#L418) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L116) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 29 条 · 并列义务](条文补录401.lean#L951) · [30](太原市森林防火条例.lean#L51) · [第 31 条 · 按引导语核对前两项义务](条文补录16301.lean#L147) · [第 32 条 · 周期办理](条文补录1201.lean#L676) · [第 33 条 · 并列义务](条文补录401.lean#L964) · [第 34 条 · 阶段义务](条文补录501.lean#L431) · [第 35 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L131) · [第 36 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 37 条 · 及时办理](条文补录1201.lean#L689) · [38](太原市森林防火条例.lean#L107) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 40 条 · 罚款区间](条文补录001.lean#L2062) · [第 41 条 · 罚款区间](数值规则.lean#L566) · [第 42 条 · 罚款区间](条文补录001.lean#L2075) · [第 43 条 · 罚款区间](条文补录001.lean#L2088) · [第 44 条 · 同版引条前件](条文补录10201.lean#L12) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 46 条 · 单独分句中的选择办理](条文补录16401.lean#L65) · [第 47 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [48](太原市森林防火条例.lean#L118) · [49](太原市森林防火条例.lean#L128) · [第 50 条 · 何时开始施行](条文补录14201.lean#L612) |
| [太原市残疾人保障条例](原文/太原市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32) | 55 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 3 条 · 加强工作](条文补录1701.lean#L363) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L325) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 6 条 · 并列义务](条文补录401.lean#L977) · [第 7 条 · 并列行为核对](条文补录2301.lean#L348) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 10 条 · 并列两项任务](条文补录1101.lean#L741) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L265) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 13 条 · 并列两项任务](条文补录1101.lean#L754) · [第 14 条 · 分句条件义务](条文补录601.lean#L794) · [第 15 条 · 并列义务](条文补录401.lean#L990) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 17 条 · 行动优先性核对](条文补录2501.lean#L338) · [第 18 条 · 并列义务](条文补录401.lean#L1003) · [第 19 条 · 层级履行核对](条文补录4701.lean#L463) · [第 20 条 · 加强工作](条文补录1701.lean#L376) · [第 21 条 · 鼓励事项](条文补录1501.lean#L656) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 23 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L43) · [第 24 条 · 层级履行核对](条文补录4701.lean#L478) · [第 25 条 · 并列义务](条文补录401.lean#L1016) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L351) · [第 27 条 · 层级履行核对](条文补录4701.lean#L493) · [第 28 条 · 层级履行核对](条文补录4701.lean#L508) · [第 29 条 · 并列义务](条文补录401.lean#L1029) · [第 30 条 · 办理管理主体](条文补录2201.lean#L363) · [第 31 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 32 条 · 可选办理方式](条文补录3101.lean#L110) · [第 33 条 · 层级履行核对](条文补录4701.lean#L523) · [第 34 条 · 组织职责核对](条文补录2801.lean#L221) · [第 35 条 · 条件义务](条文补录401.lean#L1042) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [38](太原市残疾人保障条例.lean#L11) · [第 39 条 · 层级履行核对](条文补录4701.lean#L538) · [第 40 条 · 层级履行核对](条文补录4701.lean#L553) · [第 41 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 43 条 · 行动优先性核对](条文补录2501.lean#L364) · [第 44 条 · 比例下限](条文补录101.lean#L471) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L584) · [第 46 条 · 标准规范核对](条文补录1401.lean#L468) · [第 47 条 · 禁止](行为规范001.lean#L1208) · [第 48 条 · 层级履行核对](条文补录4701.lean#L568) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 50 条 · 条件义务](条文补录401.lean#L1055) · [51](太原市残疾人保障条例.lean#L30) · [第 52 条 · 任一情形](条文补录001.lean#L2101) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 54 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 55 条 · 何时开始施行](条文补录14201.lean#L626) |
| [太原市殡葬管理办法](原文/太原市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L249) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L50) · [第 4 条 · 直接负责事项](条文补录801.lean#L791) · [第 5 条 · 制定编制主体](条文补录2201.lean#L376) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 7 条 · 普遍禁止](条文补录701.lean#L170) · [第 8 条 · 数量上限](条文补录101.lean#L494) · [第 9 条 · 日数余量](条文补录001.lean#L2121) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 11 条 · 必经手续要求](条文补录3501.lean#L125) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 13 条 · 决定审批主体](条文补录2201.lean#L389) · [第 14 条 · 明示同意或批准门槛核对](条文补录6901.lean#L40) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 16 条 · 阶段义务](条文补录501.lean#L444) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 18 条 · 登记备案要求](条文补录2401.lean#L115) · [第 19 条 · 加强工作](条文补录1701.lean#L389) · [第 20 条 · 并列主体禁令核对](条文补录5401.lean#L39) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L871) · [22](太原市殡葬管理办法.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L1215) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 25 条 · 罚款区间](数值规则.lean#L579) · [第 26 条 · 倍数罚款](条文补录101.lean#L506) · [第 27 条 · 任一情形](条文补录001.lean#L2138) · [第 28 条 · 处罚条件及认定核对](条文补录13701.lean#L281) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L741) · [31](太原市殡葬管理办法.lean#L32) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 33 条 · 办理管理主体](条文补录2201.lean#L402) · [第 34 条 · 何时开始施行](条文补录27401.lean#L14) |
| [太原市法律援助条例](原文/太原市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1085) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 5 条 · 许可条件与依据](条文补录2101.lean#L155) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L377) · [第 7 条 · 并列两项任务](条文补录1101.lean#L767) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 10 条 · 将字限定与同案行为核对](条文补录8101.lean#L131) · [11](太原市法律援助条例.lean#L11) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 15 条 · 可选行为及其限定核对](条文补录7601.lean#L252) · [第 16 条 · 清单义务适用](条文补录2001.lean#L83) · [17](太原市法律援助条例.lean#L31) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 20 条 · 阶段义务](条文补录501.lean#L457) · [第 21 条 · 工作日数余量](条文补录001.lean#L2154) · [第 22 条 · 期限余量](数值规则.lean#L597) · [第 23 条 · 任一情形](条文补录001.lean#L2169) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 25 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 26 条 · 日数余量](条文补录001.lean#L2186) · [第 27 条 · 并列分句核对义务与禁止](条文补录16501.lean#L30) · [第 28 条 · 并列义务](条文补录401.lean#L1068) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 30 条 · 日数余量](条文补录001.lean#L2199) · [第 31 条 · 义务](行为规范001.lean#L1222) · [第 32 条 · 逐项权利核对](条文补录4301.lean#L156) · [第 33 条 · 分项义务](条文补录301.lean#L1101) · [第 34 条 · 逐项权利核对](条文补录4301.lean#L172) · [第 35 条 · 分项义务](条文补录301.lean#L1121) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 38 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 41 条 · 何时开始施行](条文补录14201.lean#L640) |
| [太原市流动人口服务管理条例](原文/太原市流动人口服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和事项](条文补录301.lean#L1140) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 4 条 · 并列原则核对](条文补录1401.lean#L481) · [第 5 条 · 直接负责事项](条文补录801.lean#L806) · [第 6 条 · 直接负责事项](条文补录801.lean#L821) · [第 7 条 · 村居委员会职责](条文补录701.lean#L183) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 10 条 · 日数余量](条文补录001.lean#L2213) · [第 11 条 · 工作日数余量](条文补录001.lean#L2227) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 14 条 · 工作日数余量](条文补录001.lean#L2241) · [第 15 条 · 义务](行为规范002.lean#L12) · [第 16 条 · 期限余量](数值规则.lean#L611) · [第 17 条 · 未满周岁](条文补录101.lean#L521) · [第 18 条 · 两项禁止](条文补录601.lean#L807) · [第 19 条 · 工作日数余量](条文补录001.lean#L2255) · [第 20 条 · 条件义务](条文补录401.lean#L1081) · [第 21 条 · 工作日数余量](条文补录001.lean#L2270) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 23 条 · 前件和对应事项之同时办理](条文补录19501.lean#L152) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 25 条 · 另有规定转致核对](条文补录3301.lean#L152) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L636) · [27](太原市流动人口服务管理条例.lean#L11) · [28](太原市流动人口服务管理条例.lean#L41) · [第 29 条 · 规定要求核对](条文补录1401.lean#L494) · [第 30 条 · 义务](行为规范002.lean#L16) · [第 31 条 · 义务](行为规范002.lean#L20) · [第 32 条 · 义务](行为规范002.lean#L24) · [第 33 条 · 义务](行为规范002.lean#L28) · [第 34 条 · 义务](行为规范002.lean#L32) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L250) · [第 36 条 · 责任转致核对](条文补录3301.lean#L166) · [第 37 条 · 任一情形](条文补录001.lean#L2284) · [第 38 条 · 罚款上限](条文补录101.lean#L533) · [第 39 条 · 罚款区间](条文补录001.lean#L2302) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 41 条 · 单类引用要求核对](条文补录5201.lean#L222) · [第 42 条 · 何时开始施行](条文补录14201.lean#L654) |
| [太原市海绵城市建设管理条例](原文/太原市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L1156) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 4 条 · 义务](行为规范002.lean#L39) · [第 5 条 · 职责分工事项](条文补录801.lean#L836) · [第 6 条 · 层级履行核对](条文补录4701.lean#L583) · [第 7 条 · 规定要求核对](条文补录1401.lean#L507) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 9 条 · 义务](行为规范002.lean#L43) · [第 10 条 · 义务](行为规范002.lean#L47) · [第 11 条 · 条件义务](条文补录401.lean#L1094) · [12](太原市海绵城市建设管理条例.lean#L11) · [第 13 条 · 明确事项核对](条文补录3001.lean#L129) · [第 14 条 · 义务](行为规范002.lean#L51) · [第 15 条 · 标准规范核对](条文补录1401.lean#L520) · [第 16 条 · 并列义务](条文补录401.lean#L1107) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 18 条 · 列举条件择一核对](条文补录4201.lean#L151) · [第 19 条 · 义务](行为规范002.lean#L55) · [20](太原市海绵城市建设管理条例.lean#L35) · [第 21 条 · 义务](行为规范002.lean#L59) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 23 条 · 禁止](行为规范002.lean#L63) · [第 24 条 · 并列两项任务](条文补录1101.lean#L780) · [第 25 条 · 并列两项任务](条文补录1101.lean#L793) · [第 26 条 · 义务](行为规范002.lean#L67) · [第 27 条 · 义务](行为规范002.lean#L71) · [第 28 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L132) · [第 29 条 · 义务](行为规范002.lean#L75) · [第 30 条 · 义务](行为规范002.lean#L79) · [第 31 条 · 义务](行为规范002.lean#L83) · [第 32 条 · 义务](行为规范002.lean#L87) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 34 条 · 逐项可选行为核对](条文补录7901.lean#L87) · [第 35 条 · 责任转致核对](条文补录3301.lean#L180) · [第 36 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L43) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 38 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L161) · [第 39 条 · 何时开始施行](条文补录001.lean#L2319) |
| [太原市物业管理条例](原文/太原市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L1173) · [第 3 条 · 并列原则核对](条文补录1401.lean#L533) · [第 4 条 · 直接负责事项](条文补录801.lean#L851) · [第 5 条 · 直接负责事项](条文补录801.lean#L866) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 7 条 · 义务](行为规范002.lean#L94) · [8](太原市物业管理条例.lean#L56) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L820) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 11 条 · 义务](行为规范002.lean#L98) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 13 条 · 日数余量](条文补录001.lean#L2332) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [15](太原市物业管理条例.lean#L11) · [第 16 条 · 条件许可行为](条文补录901.lean#L402) · [第 17 条 · 日数余量](条文补录001.lean#L2351) · [第 18 条 · 日数余量](条文补录001.lean#L2366) · [第 19 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 20 条 · 书面方式](条文补录1201.lean#L702) · [第 21 条 · 分项禁止](条文补录301.lean#L1190) · [第 22 条 · 期限余量](数值规则.lean#L624) · [第 23 条 · 分项义务](条文补录301.lean#L1212) · [第 24 条 · 日数余量](条文补录001.lean#L2387) · [第 25 条 · 逐年办理](条文补录1201.lean#L715) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 27 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L146) · [29](太原市物业管理条例.lean#L26) · [第 30 条 · 条件义务](条文补录401.lean#L1120) · [第 31 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [第 32 条 · 主体许可行为](条文补录901.lean#L415) · [第 33 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 34 条 · 禁止行为](条文补录001.lean#L2402) · [第 35 条 · 阶段义务](条文补录501.lean#L470) · [第 36 条 · 首项核对办理要求](条文补录17501.lean#L159) · [第 37 条 · 义务](行为规范002.lean#L102) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 39 条 · 规定要求核对](条文补录1401.lean#L546) · [第 40 条 · 分项禁止](条文补录301.lean#L1234) · [第 41 条 · 义务与禁止](条文补录601.lean#L833) · [第 42 条 · 分句条件义务](条文补录601.lean#L846) · [43](太原市物业管理条例.lean#L66) · [第 44 条 · 义务](行为规范002.lean#L106) · [第 45 条 · 义务](行为规范002.lean#L110) · [第 46 条 · 明示前提的承办核对](条文补录14806.lean#L12) · [第 47 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 48 条 · 工作日数余量](条文补录001.lean#L2422) · [第 49 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 50 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 51 条 · 按项核对列明工作](条文补录9301.lean#L182) · [第 52 条 · 清单义务适用](条文补录2001.lean#L97) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 54 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 56 条 · 日数余量](条文补录001.lean#L2445) · [第 57 条 · 罚款区间](条文补录001.lean#L2459) · [第 58 条 · 罚款区间](条文补录001.lean#L2472) · [第 59 条 · 限期指令核对](条文补录2601.lean#L264) · [第 60 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 61 条 · 任一情形](条文补录001.lean#L2485) · [第 62 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L780) · [64](太原市物业管理条例.lean#L77) · [第 65 条 · 参照执行与事项核对](条文补录8501.lean#L263) · [第 66 条 · 何时开始施行](条文补录14201.lean#L668) |
| [太原市献血条例](原文/太原市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52) | 50 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [2](太原市献血条例.lean#L67) · [第 3 条 · 可选决策程序](条文补录3101.lean#L152) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 6 条 · 职责分工事项](条文补录801.lean#L881) · [7](太原市献血条例.lean#L83) · [第 8 条 · 及时办理](条文补录1201.lean#L728) · [第 9 条 · 鼓励事项](条文补录1501.lean#L670) · [第 10 条 · 并列两项任务](条文补录1101.lean#L806) · [第 11 条 · 免费办理](条文补录1201.lean#L741) · [第 12 条 · 协助职责核对](条文补录2801.lean#L234) · [13](太原市献血条例.lean#L105) · [第 14 条 · 义务](行为规范002.lean#L117) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 16 条 · 并列行为核对](条文补录2301.lean#L362) · [17](太原市献血条例.lean#L117) · [18](太原市献血条例.lean#L222) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [20](太原市献血条例.lean#L139) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L923) · [23](太原市献血条例.lean#L164) · [第 24 条 · 制定文件](条文补录1601.lean#L701) · [第 25 条 · 义务](行为规范002.lean#L121) · [第 26 条 · 规定要求核对](条文补录1401.lean#L559) · [27](太原市献血条例.lean#L181) · [第 28 条 · 阶段义务](条文补录501.lean#L483) · [第 29 条 · 规定要求核对](条文补录1401.lean#L572) · [第 30 条 · 义务](行为规范002.lean#L125) · [第 31 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L60) · [32](太原市献血条例.lean#L11) · [33](太原市献血条例.lean#L31) · [第 34 条 · 并列三项任务](条文补录1101.lean#L819) · [第 35 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L227) · [第 36 条 · 并列原则分项复核](条文补录5901.lean#L116) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 39 条 · 义务](行为规范002.lean#L129) · [第 40 条 · 义务](行为规范002.lean#L133) · [第 41 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L147) · [第 42 条 · 阶段义务](条文补录501.lean#L496) · [第 43 条 · 明确要求的前件与履行记录](条文补录17201.lean#L102) · [第 44 条 · 罚款区间](条文补录001.lean#L2501) · [第 45 条 · 罚款区间](数值规则.lean#L644) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 48 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [49](太原市献血条例.lean#L195) · [第 50 条 · 何时开始施行](条文补录14201.lean#L682) |
| [太原市生活垃圾分类管理条例](原文/太原市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L176) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L102) · [第 4 条 · 并列原则核对](条文补录1401.lean#L585) · [第 5 条 · 义务](行为规范002.lean#L140) · [第 6 条 · 直接负责事项](条文补录801.lean#L896) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 9 条 · 并列两项任务](条文补录1101.lean#L832) · [第 10 条 · 鼓励事项](条文补录1501.lean#L684) · [第 11 条 · 义务](行为规范002.lean#L144) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L300) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 14 条 · 义务](行为规范002.lean#L148) · [第 15 条 · 义务](行为规范002.lean#L152) · [第 16 条 · 并列三项任务](条文补录1101.lean#L845) · [第 17 条 · 结合特定情况办理](条文补录1801.lean#L207) · [第 18 条 · 办理程度核对](条文补录2501.lean#L390) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L545) · [21](太原市生活垃圾分类管理条例.lean#L11) · [第 22 条 · 先义务后禁止分句核对](条文补录4901.lean#L80) · [第 23 条 · 分项释义同一对象核对](条文补录9201.lean#L191) · [第 24 条 · 义务](行为规范002.lean#L156) · [第 25 条 · 义务](行为规范002.lean#L160) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 29 条 · 分项义务](条文补录301.lean#L1261) · [第 30 条 · 数量上限](条文补录101.lean#L547) · [第 31 条 · 分项义务](条文补录301.lean#L1282) · [32](太原市生活垃圾分类管理条例.lean#L30) · [第 33 条 · 分句条件义务](条文补录601.lean#L859) · [第 34 条 · 并列义务](条文补录401.lean#L1133) · [第 35 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 36 条 · 义务](行为规范002.lean#L164) · [第 37 条 · 可选会同办理环节](条文补录7501.lean#L26) · [第 38 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L199) · [第 39 条 · 义务](行为规范002.lean#L168) · [第 40 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 41 条 · 制定编制主体](条文补录2201.lean#L415) · [第 42 条 · 责任转致核对](条文补录3301.lean#L194) · [第 43 条 · 罚款区间](数值规则.lean#L657) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 45 条 · 何时开始施行](条文补录14201.lean#L696) |
| [太原市电动自行车管理条例](原文/太原市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 地域和事项](条文补录301.lean#L1303) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 5 条 · 直接负责事项](条文补录801.lean#L911) · [第 6 条 · 义务](行为规范002.lean#L175) · [第 7 条 · 鼓励事项](条文补录1501.lean#L698) · [第 8 条 · 明示途径核对](条文补录2701.lean#L298) · [第 9 条 · 标准规范核对](条文补录1401.lean#L598) · [第 10 条 · 义务](行为规范002.lean#L179) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L872) · [第 12 条 · 分项禁止](条文补录301.lean#L1319) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 14 条 · 直接负责事项](条文补录801.lean#L926) · [第 15 条 · 期限余量](数值规则.lean#L672) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 17 条 · 条件义务](条文补录401.lean#L1146) · [18](太原市电动自行车管理条例.lean#L11) · [第 19 条 · 列举情形之一](条文补录301.lean#L1339) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 21 条 · 明示主体的整句选择办理](条文补录14901.lean#L62) · [第 22 条 · 义务](行为规范002.lean#L183) · [23](太原市电动自行车管理条例.lean#L37) · [第 24 条 · 年满周岁](条文补录101.lean#L565) · [第 25 条 · 禁止行为](条文补录001.lean#L2517) · [第 26 条 · 条件义务](条文补录401.lean#L1159) · [27](太原市电动自行车管理条例.lean#L66) · [第 28 条 · 加强工作](条文补录1701.lean#L402) · [第 29 条 · 层级履行核对](条文补录4701.lean#L598) · [第 30 条 · 并列两项任务](条文补录1101.lean#L858) · [第 31 条 · 并列两项任务](条文补录1101.lean#L871) · [第 32 条 · 义务](行为规范002.lean#L187) · [第 33 条 · 义务](行为规范002.lean#L191) · [第 34 条 · 义务](行为规范002.lean#L195) · [第 35 条 · 义务](行为规范002.lean#L199) · [第 36 条 · 义务](行为规范002.lean#L203) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 38 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L147) · [第 39 条 · 任一情形](条文补录001.lean#L2543) · [第 40 条 · 任一情形](条文补录001.lean#L2562) · [第 41 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L216) · [第 42 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L164) · [第 43 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 45 条 · 义务](行为规范002.lean#L207) · [第 46 条 · 何时开始施行](条文补录27401.lean#L28) |
| [太原市电梯安全管理条例](原文/太原市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录301.lean#L1358) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 4 条 · 直接负责事项](条文补录801.lean#L941) · [第 5 条 · 义务](行为规范002.lean#L214) · [第 6 条 · 义务](行为规范002.lean#L218) · [第 7 条 · 义务](行为规范002.lean#L222) · [第 8 条 · 鼓励事项](条文补录1501.lean#L712) · [第 9 条 · 义务](行为规范002.lean#L226) · [第 10 条 · 标准规范核对](条文补录1401.lean#L611) · [第 11 条 · 并列两项任务](条文补录1101.lean#L884) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L103) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 15 条 · 数量下限](条文补录101.lean#L584) · [第 16 条 · 日数余量](条文补录001.lean#L2580) · [第 17 条 · 并列原则核对](条文补录1401.lean#L624) · [18](太原市电梯安全管理条例.lean#L11) · [第 19 条 · 首项核对办理要求](条文补录17501.lean#L180) · [第 20 条 · 分项义务](条文补录301.lean#L1375) · [第 21 条 · 数量下限](条文补录101.lean#L597) · [第 22 条 · 加强工作](条文补录1701.lean#L415) · [第 23 条 · 日数余量](条文补录001.lean#L2597) · [第 24 条 · 分项禁止](条文补录301.lean#L1394) · [25](太原市电梯安全管理条例.lean#L32) · [第 26 条 · 日数余量](条文补录001.lean#L2611) · [第 27 条 · 两项禁止](条文补录601.lean#L898) · [第 28 条 · 数量下限](条文补录101.lean#L611) · [第 29 条 · 义务](行为规范002.lean#L230) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 32 条 · 义务](行为规范002.lean#L234) · [第 33 条 · 并列行为核对](条文补录2301.lean#L376) · [第 34 条 · 任一情形](条文补录001.lean#L2626) · [第 35 条 · 任一情形](条文补录001.lean#L2644) · [第 36 条 · 日数余量](条文补录001.lean#L2661) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 38 条 · 层级履行核对](条文补录4701.lean#L613) · [第 39 条 · 义务](行为规范002.lean#L238) · [第 40 条 · 义务](行为规范002.lean#L242) · [第 41 条 · 及时办理](条文补录1201.lean#L754) · [第 42 条 · 数量上限](条文补录101.lean#L633) · [第 43 条 · 逐年办理](条文补录1201.lean#L767) · [第 44 条 · 条件义务](条文补录401.lean#L1172) · [第 45 条 · 义务](行为规范002.lean#L246) · [第 46 条 · 层级履行核对](条文补录4701.lean#L628) · [第 47 条 · 责任转致核对](条文补录3301.lean#L208) · [第 48 条 · 罚款区间](条文补录001.lean#L2674) · [第 49 条 · 罚款区间](条文补录001.lean#L2687) · [第 50 条 · 罚款区间](条文补录001.lean#L2700) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 52 条 · 条内完整释义与用语一致性](条文补录19401.lean#L114) · [53](施行日期.lean#L1) |
| [太原市禁止燃放烟花爆竹的规定](原文/太原市禁止燃放烟花爆竹的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e) | 12 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 直接负责事项](条文补录801.lean#L956) · [第 3 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 4 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 5 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 6 条 · 罚款区间](数值规则.lean#L689) · [第 7 条 · 刑事责任分支](条文补录1001.lean#L858) · [8](太原市禁止燃放烟花爆竹的规定.lean#L11) · [第 9 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [10](太原市禁止燃放烟花爆竹的规定.lean#L41) · [第 11 条 · 办理管理主体](条文补录2201.lean#L428) · [第 12 条 · 何时开始施行](条文补录27401.lean#L42) |
| [太原市科学技术经费投入和管理条例](原文/太原市科学技术经费投入和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L206) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 4 条 · 明示途径核对](条文补录2701.lean#L311) · [第 5 条 · 直接负责事项](条文补录801.lean#L971) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L198) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L727) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L283) · [第 9 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 10 条 · 层级履行核对](条文补录4701.lean#L643) · [第 11 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L55) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 15 条 · 及时办理](条文补录1201.lean#L780) · [16](太原市科学技术经费投入和管理条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L131) · [18](太原市科学技术经费投入和管理条例.lean#L41) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L301) · [第 20 条 · 许可条件与依据](条文补录2101.lean#L181) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L319) · [第 22 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 23 条 · 并列两项任务](条文补录1101.lean#L897) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L220) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L337) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 27 条 · 义务限定核对·用途限定](条文补录10001.lean#L54) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L355) · [第 29 条 · 与字限定与同案行为核对](条文补录8101.lean#L161) · [第 30 条 · 办理管理主体](条文补录2201.lean#L441) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 33 条 · 书面方式](条文补录1201.lean#L793) · [第 34 条 · 并列行为核对](条文补录2301.lean#L390) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 36 条 · 周期办理](条文补录1201.lean#L806) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L373) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L740) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 42 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L181) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 44 条 · 本地机关的归属和特定职务](条文补录31401.lean#L25) |
| [太原市科技资源开放共享条例](原文/太原市科技资源开放共享条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b) | 19 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L192) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L291) · [第 3 条 · 决定审批主体](条文补录2201.lean#L454) · [第 4 条 · 并列义务](条文补录401.lean#L1185) · [第 5 条 · 直接负责事项](条文补录801.lean#L986) · [第 6 条 · 义务](行为规范001.lean#L138) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 8 条 · 义务](行为规范001.lean#L142) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L176) · [10](太原市科技资源开放共享条例.lean#L11) · [11](太原市科技资源开放共享条例.lean#L32) · [第 12 条 · 层级履行核对](条文补录4701.lean#L658) · [第 13 条 · 条件义务](条文补录401.lean#L1198) · [第 14 条 · 分句条件义务](条文补录601.lean#L924) · [第 15 条 · 并列行为核对](条文补录2301.lean#L404) · [第 16 条 · 义务](行为规范001.lean#L146) · [第 17 条 · 表彰奖励适用对象核对](条文补录4801.lean#L162) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 19 条 · 何时开始施行](条文补录14201.lean#L710) |
| [太原市科技风险投资促进条例](原文/太原市科技风险投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域和事项](条文补录301.lean#L1419) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L75) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 6 条 · 直接负责事项](条文补录801.lean#L1001) · [第 7 条 · 层级履行核对](条文补录4701.lean#L673) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L726) · [第 9 条 · 主体许可行为](条文补录901.lean#L428) · [第 10 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L69) · [11](太原市科技风险投资促进条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L153) · [第 13 条 · 义务](行为规范001.lean#L157) · [第 14 条 · 义务](行为规范001.lean#L161) · [第 15 条 · 两条可选路径核对](条文补录5301.lean#L67) · [16](太原市科技风险投资促进条例.lean#L40) · [第 17 条 · 逐项权限核对](条文补录4301.lean#L188) · [第 18 条 · 数量下限](条文补录101.lean#L644) · [第 19 条 · 义务](行为规范001.lean#L165) · [第 20 条 · 并列原则核对](条文补录1401.lean#L637) · [第 21 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 22 条 · 清单义务适用](条文补录2001.lean#L111) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 24 条 · 可选行为及其限定核对](条文补录7601.lean#L316) · [第 25 条 · 义务](行为规范001.lean#L169) · [第 26 条 · 义务](行为规范001.lean#L173) · [第 27 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 28 条 · 制定编制主体](条文补录2201.lean#L467) · [第 29 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L221) · [第 30 条 · 清单许可适用](条文补录2001.lean#L125) · [第 31 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 32 条 · 可选事项正反记录核对](条文补录9701.lean#L392) · [第 33 条 · 鼓励事项](条文补录1501.lean#L740) · [第 34 条 · 并列两项任务](条文补录1101.lean#L910) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L754) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 37 条 · 并列两项任务](条文补录1101.lean#L923) · [第 38 条 · 行动优先性核对](条文补录2501.lean#L403) · [第 39 条 · 组织活动](条文补录1701.lean#L428) · [第 40 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [41](太原市科技风险投资促进条例.lean#L70) · [第 42 条 · 义务](行为规范001.lean#L177) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 45 条 · 何时开始施行](条文补录14201.lean#L724) |
| [太原市立法条例](原文/太原市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L265) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 10 条 · 义务](行为规范002.lean#L253) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 13 条 · 义务](行为规范002.lean#L257) · [第 14 条 · 义务](行为规范002.lean#L261) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 17 条 · 分句条件义务](条文补录601.lean#L937) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L391) · [第 19 条 · 并列行为核对](条文补录2301.lean#L418) · [第 20 条 · 期间履责分支核对](条文补录3701.lean#L250) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L180) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 25 条 · 派员职责核对](条文补录2801.lean#L247) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L194) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L208) · [第 31 条 · 过半数](条文补录101.lean#L663) · [第 32 条 · 条件许可行为](条文补录901.lean#L441) · [第 33 条 · 条件义务](条文补录401.lean#L1211) · [第 34 条 · 阶段义务](条文补录501.lean#L509) · [第 35 条 · 可选办理方式](条文补录3101.lean#L222) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L236) · [第 37 条 · 日数余量](条文补录002.lean#L14) · [第 38 条 · 条件义务](条文补录401.lean#L1224) · [第 39 条 · 可选决策程序](条文补录3101.lean#L250) · [第 40 条 · 派员职责核对](条文补录2801.lean#L260) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 42 条 · 阶段义务](条文补录501.lean#L522) · [第 43 条 · 并列行为核对](条文补录2301.lean#L432) · [44](太原市立法条例.lean#L13) · [第 45 条 · 事前授权分支核对](条文补录3701.lean#L264) · [第 46 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 47 条 · 暂缓表决记录](条文补录9901.lean#L69) · [第 48 条 · 可选决策程序](条文补录3101.lean#L264) · [第 49 条 · 过半数](条文补录101.lean#L676) · [第 50 条 · 过半数](条文补录101.lean#L691) · [第 51 条 · 可选办理方式](条文补录3101.lean#L278) · [第 52 条 · 择一事由和适用性核对](条文补录7901.lean#L122) · [第 53 条 · 主体许可行为](条文补录901.lean#L454) · [第 54 条 · 决定审批主体](条文补录2201.lean#L480) · [第 55 条 · 过半数](条文补录101.lean#L704) · [第 56 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 57 条 · 义务](行为规范002.lean#L265) · [第 58 条 · 阶段义务](条文补录501.lean#L535) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 60 条 · 日数余量](条文补录002.lean#L28) · [第 61 条 · 直接负责事项](条文补录801.lean#L1016) · [第 62 条 · 列举情形之一](条文补录301.lean#L1435) · [第 63 条 · 日数余量](条文补录002.lean#L42) · [第 64 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 65 条 · 公告发布主体](条文补录2201.lean#L493) · [第 66 条 · 并列行为核对](条文补录2301.lean#L446) · [第 67 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 68 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 69 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 70 条 · 条件义务](条文补录401.lean#L1237) · [第 71 条 · 日数余量](条文补录002.lean#L56) · [第 72 条 · 及时办理](条文补录1201.lean#L819) · [第 73 条 · 条件许可行为](条文补录901.lean#L467) · [第 74 条 · 义务](行为规范002.lean#L269) · [第 75 条 · 所据情况和办理记录](条文补录10901.lean#L97) · [第 76 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 77 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 78 条 · 何时开始施行](条文补录14201.lean#L738) |
| [太原市终身教育促进条例](原文/太原市终身教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [2](太原市终身教育促进条例.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 5 条 · 鼓励事项](条文补录1501.lean#L768) · [第 6 条 · 加强工作](条文补录1701.lean#L441) · [第 7 条 · 层级履行核对](条文补录4701.lean#L688) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 9 条 · 分项义务](条文补录301.lean#L1456) · [第 10 条 · 机构身份与职责记录](条文补录13401.lean#L46) · [第 11 条 · 鼓励事项](条文补录1501.lean#L782) · [第 12 条 · 并列两项任务](条文补录1101.lean#L936) · [第 13 条 · 直接负责事项](条文补录801.lean#L1031) · [第 14 条 · 并列两项任务](条文补录1101.lean#L949) · [第 15 条 · 直接负责事项](条文补录801.lean#L1046) · [第 16 条 · 机构身份与职责记录](条文补录13401.lean#L64) · [第 17 条 · 会同办理](条文补录1201.lean#L832) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 19 条 · 鼓励事项](条文补录1501.lean#L796) · [第 20 条 · 逐年活动指定周核对](条文补录11301.lean#L11) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L792) · [第 22 条 · 义务](行为规范001.lean#L184) · [第 23 条 · 鼓励事项](条文补录1501.lean#L810) · [第 24 条 · 加强工作](条文补录1701.lean#L454) · [第 25 条 · 加强工作](条文补录1701.lean#L467) · [26](太原市终身教育促进条例.lean#L31) · [第 27 条 · 办理程度核对](条文补录2501.lean#L416) · [第 28 条 · 并列义务](条文补录401.lean#L1250) · [第 29 条 · 并列义务](条文补录401.lean#L1263) · [第 30 条 · 并列义务](条文补录401.lean#L1276) · [第 31 条 · 禁止](行为规范001.lean#L188) · [第 32 条 · 同案履行及禁止核对](条文补录6001.lean#L280) · [第 33 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 35 条 · 何时开始施行](条文补录14201.lean#L755) |
| [太原市绿色转型促进条例](原文/太原市绿色转型促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3) | 56 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L210) · [第 2 条 · 义务](行为规范002.lean#L276) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 5 条 · 职责分工事项](条文补录801.lean#L1061) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L805) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L818) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L831) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 12 条 · 义务](行为规范002.lean#L280) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 15 条 · 条件许可行为](条文补录901.lean#L480) · [第 16 条 · 直接负责事项](条文补录801.lean#L1076) · [第 17 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 18 条 · 数量上限](条文补录101.lean#L718) · [第 19 条 · 鼓励事项](条文补录1501.lean#L824) · [第 20 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [21](太原市绿色转型促进条例.lean#L11) · [第 22 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L988) · [24](太原市绿色转型促进条例.lean#L29) · [25](太原市绿色转型促进条例.lean#L68) · [第 26 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 27 条 · 明确事项核对](条文补录3001.lean#L142) · [第 28 条 · 分句条件义务](条文补录601.lean#L950) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 30 条 · 义务](行为规范002.lean#L284) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 35 条 · 并列三项任务](条文补录1101.lean#L962) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L857) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 38 条 · 并列两项任务](条文补录1101.lean#L975) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 40 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 41 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 42 条 · 禁止行为与对象同案核对](条文补录7601.lean#L444) · [第 43 条 · 期限余量](数值规则.lean#L705) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 45 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 47 条 · 义务](行为规范002.lean#L288) · [第 48 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 49 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 50 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 51 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L92) · [第 52 条 · 主体许可行为](条文补录901.lean#L493) · [第 53 条 · 处罚条件及认定核对](条文补录13701.lean#L299) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 56 条 · 何时开始施行](条文补录14201.lean#L769) |
| [太原市老年人权益保障办法](原文/太原市老年人权益保障办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853) | 41 | [1](太原市老年人权益保障办法.lean#L69) · [第 2 条 · 地域和事项](条文补录301.lean#L1477) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 4 条 · 原则适用核对](条文补录3801.lean#L208) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L883) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 7 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 8 条 · 协助职责核对](条文补录2801.lean#L286) · [9](太原市老年人权益保障办法.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 11 条 · 义务](行为规范001.lean#L195) · [第 12 条 · 阶段义务](条文补录501.lean#L548) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 14 条 · 明文权利的行使记录](条文补录19201.lean#L45) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 16 条 · 可选行为记录](条文补录9901.lean#L88) · [第 17 条 · 义务](行为规范001.lean#L199) · [第 18 条 · 制定编制主体](条文补录2201.lean#L506) · [第 19 条 · 并列行动分别核对](条文补录6001.lean#L295) · [第 20 条 · 完整前件与指定办理分支](条文补录13201.lean#L62) · [第 21 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 23 条 · 在字限定与同案行为核对](条文补录8101.lean#L191) · [第 24 条 · 未办手续禁止分支](条文补录3501.lean#L139) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 26 条 · 并列行为核对](条文补录2301.lean#L460) · [第 27 条 · 并列两项任务](条文补录1101.lean#L988) · [第 28 条 · 条件禁止](条文补录401.lean#L1289) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [31](太原市老年人权益保障办法.lean#L32) · [第 32 条 · 制定编制主体](条文补录2201.lean#L519) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 34 条 · 条件义务](条文补录401.lean#L1302) · [第 35 条 · 责令事项及前提核对](条文补录13701.lean#L317) · [第 36 条 · 可选申请及提议](条文补录3101.lean#L292) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 38 条 · 责令事项及前提核对](条文补录13701.lean#L335) · [第 39 条 · 可选程序对象核对](条文补录2901.lean#L124) · [第 40 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L155) · [第 41 条 · 何时开始施行](条文补录14201.lean#L783) |
| [太原市艾滋病性病防治条例](原文/太原市艾滋病性病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 地域和事项](条文补录301.lean#L1494) · [3](太原市艾滋病性病防治条例.lean#L60) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 6 条 · 职责分工事项](条文补录801.lean#L1091) · [第 7 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L84) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L177) · [第 9 条 · 无偿办理](条文补录1201.lean#L845) · [第 10 条 · 义务](行为规范002.lean#L295) · [第 11 条 · 会同办理](条文补录1201.lean#L858) · [第 12 条 · 层级履行核对](条文补录4701.lean#L703) · [第 13 条 · 义务](行为规范002.lean#L299) · [第 14 条 · 在字限定与同案行为核对](条文补录8101.lean#L206) · [第 15 条 · 明确事项核对](条文补录3001.lean#L155) · [第 16 条 · 依规办理核对](条文补录3801.lean#L222) · [第 17 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L78) · [18](太原市艾滋病性病防治条例.lean#L71) · [第 19 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L51) · [20](太原市艾滋病性病防治条例.lean#L82) · [21](太原市艾滋病性病防治条例.lean#L92) · [第 22 条 · 日数余量](条文补录002.lean#L70) · [第 23 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 25 条 · 全部条件](条文补录002.lean#L83) · [第 26 条 · 条件义务](条文补录401.lean#L1315) · [第 27 条 · 义务](行为规范002.lean#L303) · [第 28 条 · 义务](行为规范002.lean#L307) · [第 29 条 · 禁止](行为规范002.lean#L311) · [30](太原市艾滋病性病防治条例.lean#L102) · [第 31 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L72) · [第 32 条 · 日数余量](条文补录002.lean#L100) · [第 33 条 · 禁止](行为规范002.lean#L315) · [第 34 条 · 批准或同意等前提](条文补录501.lean#L561) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 36 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L79) · [37](太原市艾滋病性病防治条例.lean#L112) · [第 38 条 · 对字限定与同案行为核对](条文补录8101.lean#L221) · [39](太原市艾滋病性病防治条例.lean#L11) · [第 40 条 · 列举的两种以上主体身份](条文补录31801.lean#L38) · [41](太原市艾滋病性病防治条例.lean#L30) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 43 条 · 罚款区间](条文补录002.lean#L113) · [第 44 条 · 罚款区间](条文补录002.lean#L126) · [第 45 条 · 罚款区间](数值规则.lean#L718) · [第 46 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L64) · [第 47 条 · 何时开始施行](条文补录14201.lean#L800) |
| [太原市财政投资评审管理条例](原文/太原市财政投资评审管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab) | 17 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L228) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L305) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 4 条 · 分项义务](条文补录301.lean#L1510) · [第 5 条 · 可选行为记录](条文补录9901.lean#L107) · [第 6 条 · 并列原则核对](条文补录1401.lean#L650) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [8](太原市财政投资评审管理条例.lean#L11) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 10 条 · 期限余量](数值规则.lean#L731) · [第 11 条 · 工作日数余量](条文补录002.lean#L139) · [12](太原市财政投资评审管理条例.lean#L35) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [第 14 条 · 处理依据转引核对](条文补录13701.lean#L353) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 16 条 · 可选参照与事项核对](条文补录8501.lean#L319) · [第 17 条 · 何时开始施行](条文补录14201.lean#L814) |
| [太原市道路交通安全管理条例](原文/太原市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 直接负责事项](条文补录801.lean#L1106) · [第 5 条 · 周期办理](条文补录1201.lean#L871) · [第 6 条 · 层级履行核对](条文补录4701.lean#L718) · [第 7 条 · 会同办理](条文补录1201.lean#L884) · [第 8 条 · 并列原则核对](条文补录1401.lean#L663) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 11 条 · 职责分工事项](条文补录801.lean#L1121) · [12](太原市道路交通安全管理条例.lean#L11) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [第 14 条 · 年满周岁](条文补录101.lean#L730) · [第 15 条 · 逐项禁令核对](条文补录4301.lean#L204) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L1053) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L137) · [18](太原市道路交通安全管理条例.lean#L55) · [第 19 条 · 日数余量](条文补录002.lean#L159) · [第 20 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L60) · [第 21 条 · 阶段义务](条文补录501.lean#L574) · [第 22 条 · 条件义务](条文补录401.lean#L1328) · [第 23 条 · 直接负责事项](条文补录801.lean#L1136) · [24](太原市道路交通安全管理条例.lean#L27) · [第 25 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L138) · [第 26 条 · 主语或事项与履行记录](条文补录14804.lean#L12) · [27](太原市道路交通安全管理条例.lean#L65) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 30 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L79) · [第 31 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L52) · [第 32 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L120) · [第 33 条 · 逐项履行和适用性核对](条文补录7901.lean#L157) · [第 34 条 · 逐项履行和适用性核对](条文补录7901.lean#L181) · [第 35 条 · 按引导语核对前两项义务](条文补录16301.lean#L266) · [第 36 条 · 分句条件禁止](条文补录601.lean#L963) · [第 37 条 · 义务](行为规范002.lean#L322) · [第 38 条 · 义务](行为规范002.lean#L326) · [第 39 条 · 鼓励事项](条文补录1501.lean#L838) · [第 40 条 · 周期办理](条文补录1201.lean#L897) · [第 41 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L250) · [第 42 条 · 数量上限](条文补录101.lean#L747) · [第 43 条 · 同句分段核对禁止与义务](条文补录13001.lean#L48) · [第 44 条 · 层级履行核对](条文补录4701.lean#L733) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L896) · [第 47 条 · 及时办理](条文补录1201.lean#L910) · [第 48 条 · 首项核对列明工作](条文补录17501.lean#L222) · [第 49 条 · 阶段义务](条文补录501.lean#L587) · [第 50 条 · 条件义务](条文补录401.lean#L1341) · [第 51 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 52 条 · 直接负责事项](条文补录801.lean#L1151) · [第 53 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 54 条 · 并列两项任务](条文补录1101.lean#L1001) · [第 55 条 · 义务](行为规范002.lean#L330) · [第 56 条 · 义务](行为规范002.lean#L334) · [第 57 条 · 组织职责核对](条文补录2801.lean#L299) · [第 58 条 · 建立或设立事项](条文补录1601.lean#L909) · [第 59 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 60 条 · 义务](行为规范002.lean#L338) · [第 61 条 · 前件合读与选择办理](条文补录15301.lean#L515) · [第 62 条 · 任一情形](条文补录002.lean#L172) · [第 63 条 · 义务](行为规范002.lean#L342) · [第 64 条 · 数量下限](条文补录101.lean#L759) · [第 65 条 · 责任转致核对](条文补录3301.lean#L222) · [第 66 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 67 条 · 罚款区间](条文补录002.lean#L190) · [第 68 条 · 罚款区间](数值规则.lean#L750) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 70 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 71 条 · 罚款区间](条文补录002.lean#L214) · [第 72 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L99) · [第 73 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 75 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 76 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 77 条 · 何时开始施行](条文补录002.lean#L228) |
| [太原市雷电灾害防御条例](原文/太原市雷电灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef) | 29 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L1530) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 4 条 · 加强工作](条文补录1701.lean#L480) · [第 5 条 · 直接负责事项](条文补录801.lean#L1166) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 7 条 · 并列义务](条文补录401.lean#L1354) · [第 8 条 · 组织职责核对](条文补录2801.lean#L312) · [第 9 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 10 条 · 义务](行为规范002.lean#L349) · [第 11 条 · 义务](行为规范002.lean#L353) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [13](太原市雷电灾害防御条例.lean#L11) · [第 14 条 · 义务](行为规范002.lean#L357) · [第 15 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L114) · [16](太原市雷电灾害防御条例.lean#L52) · [17](太原市雷电灾害防御条例.lean#L62) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 20 条 · 逐年办理](条文补录1201.lean#L923) · [21](太原市雷电灾害防御条例.lean#L26) · [第 22 条 · 义务](行为规范002.lean#L361) · [第 23 条 · 立即办理](条文补录1201.lean#L936) · [第 24 条 · 及时办理](条文补录1201.lean#L949) · [第 25 条 · 罚款区间](条文补录002.lean#L241) · [第 26 条 · 罚款区间](数值规则.lean#L773) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 28 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 29 条 · 何时开始施行](条文补录14201.lean#L828) |
| [太原市城市更新条例](原文/太原市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c38ea9973fe9) | 待核 | [原文第 29 行](原文/太原市城市更新条例.md?plain=1#L29) · [节选 · 适用范围](条文节选.lean#L8) |
| [太原市旅游条例](原文/太原市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc14d0f266643) | 待核 | [原文第 42 行](原文/太原市旅游条例.md?plain=1#L42) · [节选 · 适用范围](条文节选.lean#L28) |
| [太原市生态环境保护条例](原文/太原市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a258ef1565) | 待核 | [原文第 27 行](原文/太原市生态环境保护条例.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L48) |
| [太原市餐厨废弃物管理条例](原文/太原市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809a976615dd) | 待核 | [原文第 27 行](原文/太原市餐厨废弃物管理条例.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L68) |
