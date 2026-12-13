# 威海市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 23 件**　共归档 23 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,033 / 1,033 个可计条号，其中 1,010 条涉及具体规则，另有 23 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [威海市传统村落保护传承利用条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4)

索引公布日 2026-09-24，施行日 2026-11-01。

> 第十一条　因自然灾害等不可抗力原因造成威海市传统村落历史文化资源严重破坏并且失去保护价值，或者因市级以上重点项目需要征收、搬迁的，区（县级市）人民政府向市人民政府提出退出申请，市人民政府审核同意后，移出威海市传统村落名录。

[第 11 条 · 传统村落名录退出程序 · 查看 Lean 形式化](威海市传统村落保护传承利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统村落名录退出程序。不可抗力严重破坏且失去保护价值，或者市级以上重点项目需要征收或搬迁的，由区（县级市）政府申请，经市政府审核同意后移出。 -/
def villageRemoval (forceMajeureSevereDamage lossOfProtectionValue
    qualifyingProjectRequiresAcquisition qualifyingProjectRequiresRelocation
    districtGovernmentApplied municipalGovernmentApproved : Bool) : Bool :=
  municipalGovernmentApproved && districtGovernmentApplied &&
    ((forceMajeureSevereDamage && lossOfProtectionValue) ||
      qualifyingProjectRequiresAcquisition || qualifyingProjectRequiresRelocation)

theorem municipalApprovalRequired (damage value acquisition relocation applied : Bool) :
    villageRemoval damage value acquisition relocation applied false = false := rfl

example : villageRemoval true true false false true true = true := rfl
example : villageRemoval false false false true true true = true := rfl
example : villageRemoval true false false false true true = false := rfl
example : villageRemoval false false true false false true = false := rfl
```

</details>

> 第四十三条　本条例自2026年11月1日起施行。

[第 43 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [威海市停车管理和服务条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd)

索引公布日 2021-12-06，施行日 2022-01-01。

> 第六条　有序推进市、区（县级市）人民政府智能化停车管理和服务，促进智慧交通城市发展。

[第 6 条 · 智能化停车职责的地方层级 · 查看 Lean 形式化](威海市停车管理和服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 智能化停车职责的地方层级。智能化停车管理和服务的有序推进覆盖市和区（县级市）人民政府。 -/
def parkingDigitalizationCoverage (city district : Bool) : Prop :=
  city = true ∧ district = true

theorem parkingDigitalizationIncludesDistrictLevel {c d : Bool}
    (coverage : parkingDigitalizationCoverage c d) : d = true :=
  coverage.2

example : parkingDigitalizationCoverage true true := by unfold parkingDigitalizationCoverage; decide
example : ¬ parkingDigitalizationCoverage true false := by unfold parkingDigitalizationCoverage; decide
```

</details>

> 第二十七条　本着同一停车区域地上高于地下、白天高于夜间、道路停车泊位高于停车场和停车泊位紧张区域高于停车泊位宽松区域的原则，合理确定政府投资建设的公共停车场和道路停车泊位的停车收费价格，并建立价格动态调整机制，充分发挥政府指导价在解决城市停车困难方面的价格调节作用。

[第 27 条 · 政府投资停车设施的收费比较原则 · 查看 Lean 形式化](威海市停车管理和服务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资停车设施的收费比较原则。对适用收费的比较，用严格不等式表达地上高于地下、白天高于夜间、道路泊位高于停车场、泊位紧张区域高于泊位宽松区域。 -/
def parkingPriceOrder (above below day night street lot scarce ample : Nat) : Prop :=
  below < above ∧ night < day ∧ lot < street ∧ ample < scarce

theorem streetParkingCostsMoreThanCarPark
    {above below day night street lot scarce ample : Nat}
    (order : parkingPriceOrder above below day night street lot scarce ample) : lot < street :=
  order.2.2.1

example : parkingPriceOrder 5 4 4 3 6 5 8 2 := by unfold parkingPriceOrder; decide
example : ¬ parkingPriceOrder 5 4 4 3 6 6 8 2 := by unfold parkingPriceOrder; decide
```

</details>

### [威海市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077)

按索引 2024-11-25 公布版本，2024-11-25 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](威海市制定地方性法规条例.lean#L13)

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

### [威海市危险废物管理办法](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed)

索引公布日 2026-07-24，施行日 2026-08-15。

> 第一条　为了加强危险废物管理，防治环境污染，保障公众健康，维护生态安全，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。办法以防治环境污染和保障公众健康为目的。 -/
def identifiesEnvironmentalPurposesRule (pollution health : Bool) : Bool :=
  pollution && health

theorem identifiesEnvironmentalPurposes (pollution health : Bool) : identifiesEnvironmentalPurposesRule pollution health = (pollution && health) := rfl

example : identifiesEnvironmentalPurposesRule true true = true := by decide
example : identifiesEnvironmentalPurposesRule true false = false := by decide
```

</details>

> 第二条　本市行政区域内危险废物的产生、收集、贮存、运输、利用、处置以及监督管理，适用本办法。
> 法律、法规对危险废物管理另有规定的，从其规定。

[第 2 条 · 地域适用及特别规定 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域适用及特别规定。本市行政区域内的危险废物管理活动原则上适用本办法，另有规定时从其规定。 -/
def localWasteManagementAppliesRule (withinCity otherRule : Bool) : Bool :=
  withinCity && !otherRule

theorem localWasteManagementApplies (withinCity otherRule : Bool) : localWasteManagementAppliesRule withinCity otherRule = (withinCity && !otherRule) := rfl

example : localWasteManagementAppliesRule true false = true := by decide
example : localWasteManagementAppliesRule true true = false := by decide
```

</details>

> 第三条　本办法所称危险废物，是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的固体废物。

[第 3 条 · 危险废物定义 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险废物定义。对具有危险特性的固体废物，名录或者国家规定的鉴别认定均可成立。 -/
def recognizesHazardousSolidWasteRule (hazardous solid listed identified : Bool) : Bool :=
  hazardous && solid && (listed || identified)

theorem recognizesHazardousSolidWaste (hazardous solid listed identified : Bool) : recognizesHazardousSolidWasteRule hazardous solid listed identified = (hazardous && solid && (listed || identified)) := rfl

example : recognizesHazardousSolidWasteRule true true false true = true := by decide
example : recognizesHazardousSolidWasteRule true true false false = false := by decide
```

</details>

> 第四条　危险废物的管理坚持源头减量、分类收集、科学利用、集中处置、全程监管的原则。

[第 4 条 · 管理原则 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。管理坚持源头减量、分类收集、科学利用、集中处置和全程监管。 -/
def coversWasteManagementPrinciplesRule (reduction sorting utilization disposal oversight : Bool) : Bool :=
  reduction && sorting && utilization && disposal && oversight

theorem coversWasteManagementPrinciples (reduction sorting utilization disposal oversight : Bool) : coversWasteManagementPrinciplesRule reduction sorting utilization disposal oversight = (reduction && sorting && utilization && disposal && oversight) := rfl

example : coversWasteManagementPrinciplesRule true true true true true = true := by decide
example : coversWasteManagementPrinciplesRule true true true true false = false := by decide
```

</details>

> 第六条　生态环境主管部门对危险废物污染防治工作实施统一监督管理。
> 发展改革、教育、科技、工业和信息化、公安、财政、自然资源、城乡规划、住房城乡建设、交通运输、农业农村、海洋、卫生健康、应急、市场监督管理等主管部门，按照各自职责做好危险废物监督管理的相关工作。

[第 6 条 · 监督管理职责分配 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理职责分配。生态环境主管部门统一监督管理，其他主管部门依各自职责开展相关工作。 -/
def assignsWasteOversightRule (unified oversightByDuty : Bool) : Bool :=
  unified && oversightByDuty

theorem assignsWasteOversight (unified oversightByDuty : Bool) : assignsWasteOversightRule unified oversightByDuty = (unified && oversightByDuty) := rfl

example : assignsWasteOversightRule true true = true := by decide
example : assignsWasteOversightRule false true = false := by decide
```

</details>

> 第七条　生态环境主管部门和其他负有危险废物监督管理职责的部门，应当依法公开危险废物管理相关信息，完善公众参与程序，为公众参与和监督危险废物管理提供便利。

[第 7 条 · 信息公开与公众参与 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息公开与公众参与。有监管职责的部门依法公开相关信息，并完善参与程序、提供便利。 -/
def supportsPublicParticipationRule (discloses improves facilitates : Bool) : Bool :=
  discloses && improves && facilitates

theorem supportsPublicParticipation (discloses improves facilitates : Bool) : supportsPublicParticipationRule discloses improves facilitates = (discloses && improves && facilitates) := rfl

example : supportsPublicParticipationRule true true true = true := by decide
example : supportsPublicParticipationRule true false true = false := by decide
```

</details>

> 第八条　任何单位和个人均有权对违反危险废物管理的行为进行投诉和举报。接受投诉和举报的部门应当依法处理或者移交有权部门处理，并及时反馈处理结果。
> 市、区（县级市）人民政府应当加强危险废物污染防治的宣传引导，按照国家和省有关规定对在危险废物管理工作中做出显著成绩的单位和个人按照有关规定给予奖励。

[第 8 条 · 投诉举报办理 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报办理。受理部门依法处理或移交有权部门，并及时反馈结果。 -/
def handlesWasteComplaintRule (processes refers timely : Bool) : Bool :=
  (processes || refers) && timely

theorem handlesWasteComplaint (processes refers timely : Bool) : handlesWasteComplaintRule processes refers timely = ((processes || refers) && timely) := rfl

example : handlesWasteComplaintRule false true true = true := by decide
example : handlesWasteComplaintRule true false false = false := by decide
```

</details>

> 第十五条　建立危险废物经营许可证审批与生态环境影响评价文件审批的有效衔接机制。
> 从事危险废物经营活动的单位，应当按照生态环境主管部门批复的生态环境影响报告文件、危险废物经营许可证核准的经营方式、废物类别、经营规模、经营范围和有效期限等要求从事经营活动。

[第 15 条 · 经营审批要求 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营审批要求。危险废物经营活动应当符合批复的环评文件和许可证核准要求。 -/
def followsWasteOperationApprovalsRule (assessment permit : Bool) : Bool :=
  assessment && permit

theorem followsWasteOperationApprovals (assessment permit : Bool) : followsWasteOperationApprovalsRule assessment permit = (assessment && permit) := rfl

example : followsWasteOperationApprovalsRule true true = true := by decide
example : followsWasteOperationApprovalsRule true false = false := by decide
```

</details>

> 第十六条　产生危险废物和从事危险废物经营活动的企业事业单位，应当按照国家环境保护标准建设贮存设施或者场所。

[第 16 条 · 贮存设施建设行政标准 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 贮存设施建设行政标准。相关企事业单位建设贮存设施或者场所应符合国家环境保护标准。 -/
def meetsWasteFacilityStandardRule (covered nationallyCompliant : Bool) : Bool :=
  !covered || nationallyCompliant

theorem meetsWasteFacilityStandard (covered nationallyCompliant : Bool) : meetsWasteFacilityStandardRule covered nationallyCompliant = (!covered || nationallyCompliant) := rfl

example : meetsWasteFacilityStandardRule true true = true := by decide
example : meetsWasteFacilityStandardRule true false = false := by decide
```

</details>

> 第十七条　收集、贮存危险废物，应当根据危险废物的特性，选择安全的包装材料和包装方式分类包装，包装物和容器的外表层应当标明危险废物的形态、性质和安全保护要求。

[第 17 条 · 外层标识行政要求 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外层标识行政要求。包装物和容器外表层标明废物形态、性质及安全保护要求。 -/
def hasWastePackageLabelsRule (form nature protection : Bool) : Bool :=
  form && nature && protection

theorem hasWastePackageLabels (form nature protection : Bool) : hasWastePackageLabelsRule form nature protection = (form && nature && protection) := rfl

example : hasWastePackageLabelsRule true true true = true := by decide
example : hasWastePackageLabelsRule true true false = false := by decide
```

</details>

> 第十九条　运输危险废物，应当使用危险货物专用运输车辆。运输危险废物的车辆，应当安装视频监控设备，全程记录危险废物运输过程，监控数据至少保存三个月。
> 交通运输主管部门应当公开具有危险废物运输资质的单位和车辆信息。

[第 19 条 · 运输资质信息公开 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L145)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输资质信息公开。交通运输主管部门公开有资质的单位和车辆信息。 -/
def publishesQualifiedTransportInformationRule (organizations vehicles : Bool) : Bool :=
  organizations && vehicles

theorem publishesQualifiedTransportInformation (organizations vehicles : Bool) : publishesQualifiedTransportInformationRule organizations vehicles = (organizations && vehicles) := rfl

example : publishesQualifiedTransportInformationRule true true = true := by decide
example : publishesQualifiedTransportInformationRule true false = false := by decide
```

</details>

> 第二十二条　产生危险废物和从事危险废物经营活动的企业事业单位在搬迁、转产、关闭之前，应当安全处置已经产生或者贮存的危险废物，并按照有关规定开展土壤污染风险管控和修复。
> 停止使用或者运行期满的危险废物填埋场地，管理单位应当采取植被覆盖等封闭措施，对土壤污染实施修复。
> 违反第二款规定，由生态环境主管部门依照《中华人民共和国生态环境法典》等有关规定追究法律责任。

[第 22 条 · 第二款违法的主管部门 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L159)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款违法的主管部门。违反第二款规定，由生态环境主管部门依法追究法律责任。 -/
def routesLandfillClosureViolationRule (violation ecologyDepartment : Bool) : Bool :=
  violation && ecologyDepartment

theorem routesLandfillClosureViolation (violation ecologyDepartment : Bool) : routesLandfillClosureViolationRule violation ecologyDepartment = (violation && ecologyDepartment) := rfl

example : routesLandfillClosureViolationRule true true = true := by decide
example : routesLandfillClosureViolationRule true false = false := by decide
```

</details>

> 第二十四条　医疗卫生机构产生的医疗废物应当交由医疗废物集中处置单位进行处置。
> 对在医疗临床过程中产生的能够辨认的人体组织、器官等，医疗卫生机构应当按照有关规定单独进行分类包装、冷冻贮存，由医疗废物集中处置单位交由殡葬机构处置。

[第 24 条 · 第一款集中处置交接 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款集中处置交接。医疗卫生机构产生的医疗废物交由医疗废物集中处置单位处置。 -/
def routesHealthcareWasteRule (covered centralized : Bool) : Bool :=
  !covered || centralized

theorem routesHealthcareWaste (covered centralized : Bool) : routesHealthcareWasteRule covered centralized = (!covered || centralized) := rfl

example : routesHealthcareWasteRule true true = true := by decide
example : routesHealthcareWasteRule true false = false := by decide
```

</details>

> 第二十六条　兽医实验室、动物诊疗机构、乡村兽医和畜禽养殖场、养殖专业户，应当将为防治动物传染病而需要收集和处置的医疗废物交由医疗废物集中处置单位进行处置。

[第 26 条 · 集中处置交接对象 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L188)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中处置交接对象。适用该条的主体将属于该条范围的医疗废物交给医疗废物集中处置单位。 -/
def routesCoveredVeterinaryWasteRule (coveredActor coveredWaste centralized : Bool) : Bool :=
  !(coveredActor && coveredWaste) || centralized

theorem routesCoveredVeterinaryWaste (coveredActor coveredWaste centralized : Bool) : routesCoveredVeterinaryWasteRule coveredActor coveredWaste centralized = (!(coveredActor && coveredWaste) || centralized) := rfl

example : routesCoveredVeterinaryWasteRule true true true = true := by decide
example : routesCoveredVeterinaryWasteRule true true false = false := by decide
```

</details>

> 第二十九条　教育、科研、监（检）测机构应当建立实验室危险废物管理制度，规范建设危险废物贮存设施，明确管理人员，加强对本单位实验室危险废物管理工作。

[第 29 条 · 管理制度及管理人员 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L201)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理制度及管理人员。教育、科研、监（检）测机构建立实验室危险废物管理制度并明确管理人员。 -/
def assignsLaboratoryWasteManagementRule (policy designatedStaff : Bool) : Bool :=
  policy && designatedStaff

theorem assignsLaboratoryWasteManagement (policy designatedStaff : Bool) : assignsLaboratoryWasteManagementRule policy designatedStaff = (policy && designatedStaff) := rfl

example : assignsLaboratoryWasteManagementRule true true = true := by decide
example : assignsLaboratoryWasteManagementRule true false = false := by decide
```

</details>

> 第三十条　依法收缴或者接收危险废物的行政管理部门，应当将收缴或者接收的危险废物交由从事危险废物经营活动的单位进行处置，处置费用由同级人民政府先行支付。有明确责任人的，处置费用由收缴或者接收危险废物的行政管理部门向责任人追缴；责任人无法确定的，处置费用由所在地人民政府承担。

[第 30 条 · 责任人不确定时的费用承担 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L214)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任人不确定时的费用承担。责任人无法确定时，处置费用由所在地人民政府承担。 -/
def allocatesUnattributedDisposalCostRule (covered responsiblePartyKnown : Bool) : Bool :=
  covered && !responsiblePartyKnown

theorem allocatesUnattributedDisposalCost (covered responsiblePartyKnown : Bool) : allocatesUnattributedDisposalCostRule covered responsiblePartyKnown = (covered && !responsiblePartyKnown) := rfl

example : allocatesUnattributedDisposalCostRule true false = true := by decide
example : allocatesUnattributedDisposalCostRule true true = false := by decide
```

</details>

> 第三十二条　本办法自2020年3月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](威海市危险废物管理办法.lean#L227)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。第三十二条原文载明自2020年3月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def startsOnStatedWasteDateRule (ymd : Nat) : Bool :=
  decide (20200301 ≤ ymd)

theorem startsOnStatedWasteDate (ymd : Nat) : startsOnStatedWasteDateRule ymd = (decide (20200301 ≤ ymd)) := rfl

example : startsOnStatedWasteDateRule 20200301 = true := by decide
example : startsOnStatedWasteDateRule 20200229 = false := by decide
```

</details>

### [威海市城乡供水安全条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153)

索引公布日 2023-12-01，施行日 2024-01-01。

> 第三条　城乡供水安全工作遵循政府主导、分级负责、公众参与、预防为主、防治结合的原则。

[第 3 条 · 供水治理原则 · 查看 Lean 形式化](威海市城乡供水安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水治理原则。安全工作实行政府主导、分级负责、公众参与、预防为主和防治结合。 -/
def coversWaterGovernancePrinciplesRule (government levels participation prevention combined : Bool) : Bool :=
  government && levels && participation && prevention && combined

theorem coversWaterGovernancePrinciples (government levels participation prevention combined : Bool) : coversWaterGovernancePrinciplesRule government levels participation prevention combined = (government && levels && participation && prevention && combined) := rfl

example : coversWaterGovernancePrinciplesRule true true true true true = true := by decide
example : coversWaterGovernancePrinciplesRule true true false true true = false := by decide
```

</details>

> 第十六条　城乡供水工程规划、现状图以及管线的综合图文资料等的管理和使用，应当符合保密规定，确保相关信息安全。

[第 16 条 · 资料管理和使用的保密义务 · 查看 Lean 形式化](威海市城乡供水安全条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资料管理和使用的保密义务。城乡供水工程所列资料的管理和使用均应符合保密规定。 -/
def meetsWaterRecordsConfidentialityRule (management use : Bool) : Bool :=
  management && use

theorem meetsWaterRecordsConfidentiality (management use : Bool) : meetsWaterRecordsConfidentialityRule management use = (management && use) := rfl

example : meetsWaterRecordsConfidentialityRule true true = true := by decide
example : meetsWaterRecordsConfidentialityRule true false = false := by decide
```

</details>

> 第二十一条　在城乡供水设施安全保护范围内，禁止从事下列可能损毁、破坏供水设施或者危害供水安全的活动：
> （一）采石、爆破、挖坑、取土、挖沙、打桩或者顶进作业；
> （二）生产、加工、储存易燃、易爆、剧毒、放射性等危险物品；
> （三）排放、倾倒有毒有害物质；
> （四）修建建筑物、构筑物；
> （五）其他可能损毁、破坏供水设施或者危害供水安全的活动。

[第 21 条 · 第四项建设禁令 · 查看 Lean 形式化](威海市城乡供水安全条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项建设禁令。在城乡供水设施安全保护范围内禁止修建建筑物、构筑物。 -/
def prohibitsProtectedAreaConstructionRule (protectedArea building otherStructure : Bool) : Bool :=
  protectedArea && (building || otherStructure)

theorem prohibitsProtectedAreaConstruction (protectedArea building otherStructure : Bool) : prohibitsProtectedAreaConstructionRule protectedArea building otherStructure = (protectedArea && (building || otherStructure)) := rfl

example : prohibitsProtectedAreaConstructionRule true false true = true := by decide
example : prohibitsProtectedAreaConstructionRule false false true = false := by decide
```

</details>

> 第三十五条　城乡供水单位、二次供水设施管理单位应当健全设施维护、清洗消毒、水质检测、档案管理、应急安全等制度并组织实施，保证供水安全。

[第 35 条 · 档案管理制度 · 查看 Lean 形式化](威海市城乡供水安全条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案管理制度。城乡供水单位和二次供水设施管理单位应健全并组织实施档案管理制度。 -/
def implementsWaterRecordsPolicyRule (established implemented : Bool) : Bool :=
  established && implemented

theorem implementsWaterRecordsPolicy (established implemented : Bool) : implementsWaterRecordsPolicyRule established implemented = (established && implemented) := rfl

example : implementsWaterRecordsPolicyRule true true = true := by decide
example : implementsWaterRecordsPolicyRule true false = false := by decide
```

</details>

> 第四十三条　违反本条例规定，供水水质不符合国家规定标准的，由城乡供水、卫生健康等部门依照《中华人民共和国水污染防治法》《中华人民共和国传染病防治法》等有关法律、法规的规定予以处罚。

[第 43 条 · 供水水质不符合标准的主管部门 · 查看 Lean 形式化](威海市城乡供水安全条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水水质不符合标准的主管部门。供水水质不符合国家规定标准时，城乡供水、卫生健康等部门依法处罚。 -/
def routesWaterQualityViolationRule (noncompliant authorizedDepartment : Bool) : Bool :=
  noncompliant && authorizedDepartment

theorem routesWaterQualityViolation (noncompliant authorizedDepartment : Bool) : routesWaterQualityViolationRule noncompliant authorizedDepartment = (noncompliant && authorizedDepartment) := rfl

example : routesWaterQualityViolationRule true true = true := by decide
example : routesWaterQualityViolationRule false true = false := by decide
```

</details>

> 第四十四条　违反本条例规定，未按照规定对二次供水设施进行清洗消毒的，由卫生健康、城乡供水等部门依照《中华人民共和国传染病防治法》等有关法律、法规的规定予以处罚。

[第 44 条 · 二次供水违规的主管部门 · 查看 Lean 形式化](威海市城乡供水安全条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水违规的主管部门。未按规定清洗消毒二次供水设施时，卫生健康、城乡供水等部门依法处罚。 -/
def routesSecondaryWaterMaintenanceViolationRule (violation authorizedDepartment : Bool) : Bool :=
  violation && authorizedDepartment

theorem routesSecondaryWaterMaintenanceViolation (violation authorizedDepartment : Bool) : routesSecondaryWaterMaintenanceViolationRule violation authorizedDepartment = (violation && authorizedDepartment) := rfl

example : routesSecondaryWaterMaintenanceViolationRule true true = true := by decide
example : routesSecondaryWaterMaintenanceViolationRule true false = false := by decide
```

</details>

### [威海市城市国际化促进条例](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175)

索引公布日 2021-08-03，施行日 2021-08-03。

> 第三条　本市城市国际化的战略目标是通过建设开放之城、海洋之城、创新之城、生态之城、宜居之城，打造具有国际要素集聚能力、全球目光吸引能力、国家对外战略承接能力、创新驱动发展能力，具备专精特色的蓝色活力之都。

[第 3 条 · 战略目标的建设方向与能力要求 · 查看 Lean 形式化](威海市城市国际化促进条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 战略目标的建设方向与能力要求。五个建设方向和四项能力共同构成条文列举的目标要素，专精特色和蓝色活力一并保留。 -/
def hasStrategicGoals (openCity marineCity innovativeCity ecologicalCity livableCity
    attractsFactors attractsAttention servesNationalStrategy innovationDriven
    specialized blueVitality : Bool) : Bool :=
  openCity && marineCity && innovativeCity && ecologicalCity && livableCity &&
    attractsFactors && attractsAttention && servesNationalStrategy && innovationDriven &&
    specialized && blueVitality

theorem capabilitiesRequired (a b c d e f : Bool) :
    hasStrategicGoals true true true true true a b c d e f =
      (a && b && c && d && e && f) := by rfl

example : hasStrategicGoals true true true true true true true true true true true = true := by decide
example : hasStrategicGoals true true true true true true true false true true true = false := by decide
```

</details>

> 第十四条　市、区（县级市）人民政府应当规划建设或者改造一批国际街区和社区，完善教育、文化、医疗、休闲等配套设施，提供符合国际标准的原生态生活服务环境。

[第 14 条 · 市、区（县级市）政府建设或改造国际街区和社区及完善配套设施的要求 · 查看 Lean 形式化](威海市城市国际化促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区（县级市）政府建设或改造国际街区和社区及完善配套设施的要求。以规划建设或改造及四类列举配套设施为检查项。 -/
def internationalCommunityRequirementsMet
    (plannedNewBuild plannedRenovation education culture medical leisure : Bool) : Bool :=
  (plannedNewBuild || plannedRenovation) && education && culture && medical && leisure

theorem internationalCommunityRequiresMedicalSupport
    (plannedNewBuild plannedRenovation : Bool)
    (h : (plannedNewBuild || plannedRenovation) = true) (medical : Bool) :
    internationalCommunityRequirementsMet plannedNewBuild plannedRenovation
      true true medical true = medical := by
  cases medical <;> simp [internationalCommunityRequirementsMet, h]

example : internationalCommunityRequirementsMet false true true true true true = true := by decide
example : internationalCommunityRequirementsMet true false true true false true = false := by decide
```

</details>

> 第二十条　积极参加国际组织发起的儿童友好型城市、老年友好型城市等创建活动。

[第 20 条 · 国际组织发起的友好型城市创建活动 · 查看 Lean 形式化](威海市城市国际化促进条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国际组织发起的友好型城市创建活动。积极参加国际组织发起的儿童友好型、老年友好型等城市创建活动。 -/
inductive Campaign where
  | childFriendly | seniorFriendly | other (comparableCreationActivity : Bool)

def callsForActiveParticipation (internationalOrganizationInitiated : Bool)
    (campaign : Campaign) : Bool :=
  internationalOrganizationInitiated && (match campaign with
    | .childFriendly | .seniorFriendly => true
    | .other comparable => comparable)

theorem namedCampaignsCovered :
    callsForActiveParticipation true .childFriendly = true ∧
    callsForActiveParticipation true .seniorFriendly = true := by decide

example : callsForActiveParticipation true (.other true) = true := by decide
example : callsForActiveParticipation false .childFriendly = false := by decide
```

</details>

> 第三十条　市、区（县级市）人民政府制定产业发展规划和政策，应当结合区位、经济、文化等特色优势，立足日韩、面向全球，深度融入"一带一路"建设，全方位对接国家开放发展战略，拓展开放发展空间，实现产业国际化融合。

[第 30 条 · 市、区和县级市人民政府制定产业发展规划和政策 · 查看 Lean 形式化](威海市城市国际化促进条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区和县级市人民政府制定产业发展规划和政策。制定时结合特色优势、立足日韩并面向全球、融入一带一路、对接国家开放战略，并以拓展开放空间和产业国际化融合为方向。 -/
inductive Government where
  | city | district | countyLevelCity | other

def coveredIndustryPlanning (government : Government) (industrialPlanOrPolicy : Bool) : Bool :=
  industrialPlanOrPolicy && (match government with
    | .city | .district | .countyLevelCity => true
    | .other => false)

def fulfillsIndustryPlanningRule (government : Government) (industrialPlanOrPolicy
    usesLocalStrengths basedOnJapanAndKorea globalOrientation beltAndRoad alignedWithNationalStrategy
    expandsOpening pursuesInternationalIntegration : Bool) : Bool :=
  if coveredIndustryPlanning government industrialPlanOrPolicy then
    usesLocalStrengths && basedOnJapanAndKorea && globalOrientation && beltAndRoad &&
      alignedWithNationalStrategy && expandsOpening && pursuesInternationalIntegration
  else true

theorem globalOrientationRequired (government : Government)
    (covered : coveredIndustryPlanning government true = true) :
    fulfillsIndustryPlanningRule government true true true false true true true true = false := by
  simp [fulfillsIndustryPlanningRule, covered]

example : fulfillsIndustryPlanningRule .district true true true true true true true true = true := by decide
example : fulfillsIndustryPlanningRule .countyLevelCity true true true true false true true true = false := by decide
```

</details>

> 第三十四条　对标国际生态与经济可持续良性互动城市，建设国际水准的生态治理运行体系，全面提升低碳经济发展水平，打造蓝碳产业发展领先城市。

[第 34 条 · 国际对标和生态经济发展目标 · 查看 Lean 形式化](威海市城市国际化促进条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国际对标和生态经济发展目标。落实对标、生态治理体系、低碳经济提升及蓝碳产业领先城市四个建设要求。 -/
def achievesEcologicalDevelopmentGoals (internationalBenchmark internationalGovernance
    raisesLowCarbonDevelopment buildsBlueCarbonLeader : Bool) : Bool :=
  internationalBenchmark && internationalGovernance && raisesLowCarbonDevelopment &&
    buildsBlueCarbonLeader

theorem governanceAloneInsufficient (benchmark lowCarbon blueCarbon : Bool) :
    achievesEcologicalDevelopmentGoals benchmark true lowCarbon blueCarbon =
      (benchmark && lowCarbon && blueCarbon) := by
  cases benchmark <;> rfl

example : achievesEcologicalDevelopmentGoals true true true true = true := by decide
example : achievesEcologicalDevelopmentGoals true true true false = false := by decide
```

</details>

> 第五十条　建立国际友人奖励制度。对本市经济社会发展和国际交流作出突出贡献的外籍人员，市人民政府可以授予"威海市荣誉市民"称号或者授予"威海友谊奖"。

[第 50 条 · 市人民政府授予两种国际友人奖励的条文授权条件 · 查看 Lean 形式化](威海市城市国际化促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府授予两种国际友人奖励的条文授权条件。将外籍身份、对本市经济社会发展和国际交流的突出贡献及所选奖励纳入授权检查。 -/
inductive InternationalAward where
  | honoraryCitizen
  | friendshipAward
  | other

def internationalAwardAuthorized
    (foreignNational socialEconomicContribution exchangeContribution : Bool)
    (award : InternationalAward) : Bool :=
  match award with
  | .honoraryCitizen | .friendshipAward =>
    foreignNational && socialEconomicContribution && exchangeContribution
  | .other => false

theorem listedInternationalAwardRequiresForeignStatus
    (foreignNational : Bool) (award : InternationalAward)
    (h : award = .honoraryCitizen ∨ award = .friendshipAward) :
    internationalAwardAuthorized foreignNational true true award = foreignNational := by
  rcases h with h | h <;> subst award <;> cases foreignNational <;> decide

example : internationalAwardAuthorized true true true .honoraryCitizen = true := by decide
example : internationalAwardAuthorized true true false .friendshipAward = false := by decide
example : internationalAwardAuthorized true true true .other = false := by decide
```

</details>

### [威海市客运出租汽车管理若干规定](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fca79ed3435e)

索引公布日 2023-07-28，施行日 2023-07-28。

> 第二条　本规定所称客运出租汽车包括巡游出租汽车和网络预约出租汽车。

[第 2 条 · 客运出租汽车分类 · 查看 Lean 形式化](威海市客运出租汽车管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客运出租汽车分类。巡游出租汽车与网络预约出租汽车均为客运出租汽车。 -/
def isPassengerTaxiRule (cruising booked : Bool) : Bool :=
  cruising || booked

theorem isPassengerTaxi (cruising booked : Bool) : isPassengerTaxiRule cruising booked = (cruising || booked) := rfl

example : isPassengerTaxiRule false true = true := by decide
example : isPassengerTaxiRule false false = false := by decide
```

</details>

> 第五条　客运出租汽车应当安装、使用具有行驶记录功能的车辆卫星定位装置、应急报警装置、监控设备等车载运营设施设备。
> 巡游出租汽车还应当安装、使用计程计价设备、车载顶灯等车载运营设施设备。

[第 5 条 · 巡游出租汽车附加设备义务 · 查看 Lean 形式化](威海市客运出租汽车管理若干规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 巡游出租汽车附加设备义务。巡游出租汽车还应当安装、使用计程计价设备和车载顶灯。 -/
def meetsCruisingTaxiEquipmentDutyRule (cruising usesMeter usesRoofLight : Bool) : Bool :=
  !cruising || (usesMeter && usesRoofLight)

theorem meetsCruisingTaxiEquipmentDuty (cruising usesMeter usesRoofLight : Bool) : meetsCruisingTaxiEquipmentDutyRule cruising usesMeter usesRoofLight = (!cruising || (usesMeter && usesRoofLight)) := rfl

example : meetsCruisingTaxiEquipmentDutyRule true true true = true := by decide
example : meetsCruisingTaxiEquipmentDutyRule true false true = false := by decide
```

</details>

> 第八条　客运出租汽车驾驶员发现乘客遗失物应当妥善保管，及时联系失主领取，或者送交公安机关等有关部门处理。

[第 8 条 · 遗失物保管及处理 · 查看 Lean 形式化](威海市客运出租汽车管理若干规定.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗失物保管及处理。驾驶员应妥善保管，并及时联系失主领取或者送交有关部门。 -/
def handlesTaxiLostPropertyRule (kept timelyContact delivered : Bool) : Bool :=
  kept && (timelyContact || delivered)

theorem handlesTaxiLostProperty (kept timelyContact delivered : Bool) : handlesTaxiLostPropertyRule kept timelyContact delivered = (kept && (timelyContact || delivered)) := rfl

example : handlesTaxiLostPropertyRule true false true = true := by decide
example : handlesTaxiLostPropertyRule true false false = false := by decide
```

</details>

### [威海市居民养老服务保障条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a)

索引公布日 2020-01-17，施行日 2020-01-17。

> 第三条　居民养老服务保障坚持政府主导、社会参与、市场运作、统筹发展、保障基本、普遍惠及的原则，建立和完善居家为基础、社区为依托、机构为补充、医养相结合的养老服务保障体系，满足老年人基本养老服务需求。

[第 3 条 · 养老服务体系的组织结构 · 查看 Lean 形式化](威海市居民养老服务保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务体系的组织结构。居家为基础、社区为依托、机构为补充，并结合医养服务。 -/
def careStructure (home community institution integrated : Bool) : Prop :=
  home = true ∧ community = true ∧ institution = true ∧ integrated = true

theorem homeBasedStructureRequiresHome {h c i m : Bool}
    (requirements : careStructure h c i m) : h = true :=
  requirements.1

example : careStructure true true true true := by unfold careStructure; decide
example : ¬ careStructure true true false true := by unfold careStructure; decide
```

</details>

> 第五十一条　养老机构和社区养老服务设施内设医疗机构的医师、护士、康复技师等卫生专业技术人员，在执业资格、注册考核、专业技术职务评审等方面，执行与医疗卫生机构同类专业技术人员相同的政策。

[第 51 条 · 内设医疗机构的专业技术人员政策 · 查看 Lean 形式化](威海市居民养老服务保障条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内设医疗机构的专业技术人员政策。在适用本条的人员与同类医疗卫生机构人员之间，资格、注册考核和职务评审政策均保持一致。 -/
def staffPolicyParity (qualification registration appraisal : Bool) : Prop :=
  qualification = true ∧ registration = true ∧ appraisal = true

theorem registrationMismatchPreventsParity {q a : Bool} :
    ¬ staffPolicyParity q false a := by
  intro parity
  cases parity.2.1

example : staffPolicyParity true true true := by unfold staffPolicyParity; decide
example : ¬ staffPolicyParity true false true := by unfold staffPolicyParity; decide
```

</details>

> 第五十四条　建立老年人能力评估制度，为科学确定老年人照料护理等级以及明确护理、养老服务等补贴领取资格提供依据。

[第 54 条 · 老年人能力评估制度的用途 · 查看 Lean 形式化](威海市居民养老服务保障条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老年人能力评估制度的用途。能力评估同时为确定照料护理等级及明确补贴领取资格提供依据。 -/
def assessmentPurposes (careLevel subsidyEligibility : Bool) : Prop :=
  careLevel = true ∧ subsidyEligibility = true

theorem assessmentSupportsSubsidyEligibility {level subsidy : Bool}
    (purposes : assessmentPurposes level subsidy) : subsidy = true :=
  purposes.2

example : assessmentPurposes true true := by unfold assessmentPurposes; decide
example : ¬ assessmentPurposes true false := by unfold assessmentPurposes; decide
```

</details>

### [威海市山体保护条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea)

索引公布日 2020-12-01，施行日 2021-01-01。

> 第十条　山体保护专项规划应当包括下列内容：保护名录、保护区域、保护级别、法定图则、管控措施以及其他有关事项。

[第 10 条 · 专项规划的内容 · 查看 Lean 形式化](威海市山体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划的内容。规划须涵盖列明的五类内容以及其他有关事项。 -/
def planComplete (inventory area level statutoryPlans controls otherRelevant : Bool) : Bool :=
  inventory && area && level && statutoryPlans && controls && otherRelevant

theorem missingInventoryFails (area level statutoryPlans controls otherRelevant : Bool) :
    planComplete false area level statutoryPlans controls otherRelevant = false := rfl

example : planComplete true true true true true true = true := rfl
example : planComplete true true true true true false = false := rfl
```

</details>

> 第十八条　市、区（县级市）人民政府应当组织相关部门制定森林火灾、林业有害生物、地质灾害的防治措施和应急预案。

[第 18 条 · 制定措施和预案的组织职责 · 查看 Lean 形式化](威海市山体保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定措施和预案的组织职责。市、区和县级市人民政府负责组织相关部门制定两类文件。 -/
inductive GovernmentLevel
  | city | district | countyLevelCity | township

def hasOrganizationDuty : GovernmentLevel → Bool
  | .city | .district | .countyLevelCity => true
  | .township => false

def satisfiesOrganizationDuty (level : GovernmentLevel)
    (organizedDepartments preventionMeasures emergencyPlans : Bool) : Bool :=
  !hasOrganizationDuty level || (organizedDepartments && preventionMeasures && emergencyPlans)

theorem preventionAloneInsufficient :
    satisfiesOrganizationDuty .countyLevelCity true true false = false := rfl

example : satisfiesOrganizationDuty .district true true true = true := rfl
example : satisfiesOrganizationDuty .city false true true = false := rfl
```

</details>

### [威海市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed)

索引公布日 2018-09-21，施行日 2019-01-01。

> 第十六条　公民应当文明上网，不编造、散布虚假信息，不以发帖、跟帖评论等方式侮辱或者诽谤他人，不播发、转发道路交通事故、火灾等灾害现场血腥画面或者伤害公民情感的照片、视频，不得允许未成年人进入互联网上网服务营业场所。

[第 16 条 · 未成年人进入互联网上网服务营业场所的禁止规定 · 查看 Lean 形式化](威海市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年人进入互联网上网服务营业场所的禁止规定。以已认定的未成年人身份、场所类别与允许进入三个事实检查此项禁止规定。 -/
def minorAdmissionViolation (isMinor isInternetServiceBusiness allowsEntry : Bool) : Bool :=
  isMinor && isInternetServiceBusiness && allowsEntry

theorem minorAdmissionViolationDependsOnVenue (isInternetServiceBusiness : Bool) :
    minorAdmissionViolation true isInternetServiceBusiness true = isInternetServiceBusiness := by
  cases isInternetServiceBusiness <;> decide

example : minorAdmissionViolation true true true = true := by decide
example : minorAdmissionViolation true true false = false := by decide
example : minorAdmissionViolation false true true = false := by decide
```

</details>

> 第十八条　公民应当遵守社区文明行为规范，自觉遵守下列规定：
> 1.  邻里之间和睦相处、团结互助，爱护和合理使用公共空间、设施设备，参与楼院、社区的公益活动；
> 2.  不违法搭建建筑物、构筑物，不乱停乱放车辆或者堵塞消防通道；
> （三）装修房屋不干扰他人正常生活，不野蛮装修影响建筑安全；
> （四）不侵占公共绿地、草坪等种植蔬菜、水果等农作物，不占用公共空间堆放物品和饲养家禽、家畜等动物；
> （五）其他社区物业管理规定和文明行为规范。

[第 18 条 · 第二项和第三项所列社区行为禁令 · 查看 Lean 形式化](威海市文明行为促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项和第三项所列社区行为禁令。区分违法搭建、乱停乱放车辆、堵塞消防通道、装修干扰他人正常生活及野蛮装修影响建筑安全。 -/
def communityConductViolation
    (illegalConstruction improperParking blockedFireLane renovationDisruptsLife
      recklessRenovation endangersBuildingSafety : Bool) : Bool :=
  illegalConstruction || improperParking || blockedFireLane || renovationDisruptsLife ||
    (recklessRenovation && endangersBuildingSafety)

theorem blockedFireLaneViolatesCommunityRule
    (illegalConstruction improperParking renovationDisruptsLife
      recklessRenovation endangersBuildingSafety : Bool) :
    communityConductViolation illegalConstruction improperParking true renovationDisruptsLife
      recklessRenovation endangersBuildingSafety = true := by
  simp [communityConductViolation]

example : communityConductViolation false false false false true true = true := by decide
example : communityConductViolation false false false false true false = false := by decide
example : communityConductViolation false true false false false false = true := by decide
```

</details>

> 第二十四条　移风易俗，文明办理婚丧事宜，文明祭扫。

[第 24 条 · 婚丧事宜、祭扫及移风易俗 · 查看 Lean 形式化](威海市文明行为促进条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 婚丧事宜、祭扫及移风易俗。婚丧事宜和祭扫分别适用文明办理及文明祭扫要求，移风易俗同时保留。 -/
def meetsCustomsNorm (reformsCustoms hasWeddingOrFuneral civilWeddingOrFuneral
    hasMemorialVisit civilMemorialVisit : Bool) : Bool :=
  reformsCustoms && (!hasWeddingOrFuneral || civilWeddingOrFuneral) &&
    (!hasMemorialVisit || civilMemorialVisit)

theorem civilMemorialRequired (civilMemorialVisit : Bool) :
    meetsCustomsNorm true true true true civilMemorialVisit = civilMemorialVisit := by rfl

example : meetsCustomsNorm true false false true true = true := by decide
example : meetsCustomsNorm true true false true true = false := by decide
```

</details>

> 第二十五条　热情真诚对待外来人员，并提供力所能及的帮助。

[第 25 条 · 文明对待外来人员 · 查看 Lean 形式化](威海市文明行为促进条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明对待外来人员。对外来人员热情真诚，并在力所能及时提供帮助。 -/
def meetsVisitorNorm (outsider warm sincere canHelp helps : Bool) : Bool :=
  !outsider || (warm && sincere && (!canHelp || helps))

theorem availableHelpRequired (helps : Bool) :
    meetsVisitorNorm true true true true helps = helps := by rfl

example : meetsVisitorNorm true true true false false = true := by decide
example : meetsVisitorNorm true true true true false = false := by decide
```

</details>

> 第三十三条　鼓励、支持和保护公民为需要紧急救助的人员实施紧急救助或者提供必要帮助。

[第 33 条 · 对公民紧急救助和必要帮助的政策性保障 · 查看 Lean 形式化](威海市文明行为促进条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对公民紧急救助和必要帮助的政策性保障。公民为需要紧急救助的人员实施紧急救助或者提供必要帮助，落入鼓励、支持和保护的范围。 -/
def eligibleForRescueEncouragementSupportAndProtection
    (citizen recipientNeedsUrgentRescue providesUrgentRescue providesNecessaryHelp : Bool) : Bool :=
  citizen && recipientNeedsUrgentRescue && (providesUrgentRescue || providesNecessaryHelp)

theorem necessaryHelpQualifies (providesUrgentRescue : Bool) :
    eligibleForRescueEncouragementSupportAndProtection true true providesUrgentRescue true = true := by
  cases providesUrgentRescue <;> rfl

example : eligibleForRescueEncouragementSupportAndProtection true true true false = true := by decide
example : eligibleForRescueEncouragementSupportAndProtection true false true true = false := by decide
```

</details>

> 第四十六条　公安机关应当依法制止和查处违反社会治安管理、网络安全、扰乱公共秩序的不文明行为和违法行为。

[第 46 条 · 节选建模，公安机关对扰乱公共秩序的不文明行为和违法行为依法制止和查处 · 查看 Lean 形式化](威海市文明行为促进条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选建模，公安机关对扰乱公共秩序的不文明行为和违法行为依法制止和查处。按扰乱公共秩序分支建模，公安机关依法制止和查处。 -/
def fulfillsPublicOrderDuties (disruptsPublicOrder uncivil unlawful lawfullyStops
    lawfullyInvestigatesAndHandles : Bool) : Bool :=
  if disruptsPublicOrder && (uncivil || unlawful) then
    lawfullyStops && lawfullyInvestigatesAndHandles
  else true

theorem bothPublicOrderDutiesApply (stops handles : Bool) :
    fulfillsPublicOrderDuties true true false stops handles = (stops && handles) := by rfl

example : fulfillsPublicOrderDuties true false true true true = true := by decide
example : fulfillsPublicOrderDuties true false true true false = false := by decide
```

</details>

### [威海市森林防火规定](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b)

索引公布日 2024-11-22，施行日 2025-01-01。

> 第三条　市、区（县级市）人民政府应当将森林防火工作纳入国民经济和社会发展规划，并将森林防火经费纳入本级财政预算，保障森林防火工作需要。

[第 3 条 · 市、区（县级市）政府的森林防火规划与预算 · 查看 Lean 形式化](威海市森林防火规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区（县级市）政府的森林防火规划与预算。政府既须将森林防火纳入经济和社会发展规划，也须将经费纳入本级财政预算。 -/
def firePlanningAndBudget (inPlan inBudget : Bool) : Prop :=
  inPlan = true ∧ inBudget = true

theorem planningAloneDoesNotMeetBudgetDuty : ¬ firePlanningAndBudget true false := by
  unfold firePlanningAndBudget
  decide

example : firePlanningAndBudget true true := by unfold firePlanningAndBudget; decide
example : ¬ firePlanningAndBudget false true := by unfold firePlanningAndBudget; decide
```

</details>

> 第八条　对在森林防火工作中做出突出成绩的单位和个人，按照国家有关规定，给予表彰和奖励。

[第 8 条 · 按国家有关规定授予表彰和奖励 · 查看 Lean 形式化](威海市森林防火规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按国家有关规定授予表彰和奖励。单位或个人在森林防火工作中做出突出成绩的，按国家有关规定给予表彰和奖励。 -/
def recognitionApplies (outstanding underNationalRules : Bool) : Bool :=
  outstanding && underNationalRules

theorem outstandingQualifyingWorkIsRecognized {o n : Bool}
    (work : o = true) (rules : n = true) : recognitionApplies o n = true := by
  simp [recognitionApplies, work, rules]

example : recognitionApplies true true = true := by decide
example : recognitionApplies true false = false := by decide
```

</details>

> 第九条　森林防火工作涉及两个以上行政区域的，有关区（县级市）人民政府应当建立跨区域、跨部门的森林防火联防联治机制，实行信息共享，提升火灾综合防控能力。

[第 9 条 · 跨行政区域森林防火协作 · 查看 Lean 形式化](威海市森林防火规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨行政区域森林防火协作。涉及两个以上行政区域时，有关区（县级市）政府须建立联防联治机制、实行信息共享。 -/
def jointPreventionRequired (regionCount : Nat) : Prop :=
  2 ≤ regionCount

theorem twoRegionsTriggerCoordination {regionCount : Nat}
    (count : regionCount = 2) : jointPreventionRequired regionCount := by
  simp [jointPreventionRequired, count]

example : jointPreventionRequired 3 := by unfold jointPreventionRequired; decide
example : ¬ jointPreventionRequired 1 := by unfold jointPreventionRequired; decide
```

</details>

> 第十四条　在常年森林防火区和森林防火期内的森林防火区，除依法批准的计划用火外，任何单位和个人不得实施下列行为：
> （一）烧荒、焚烧垃圾、焚烧农作物废弃物料；
> （二）燃放烟花爆竹、吸烟、野炊、生篝火、祭祀用火；
> （三）投放孔明灯等空中移动火源；
> （四）爆破等工程用火；
> （五）其他野外用火行为。

[第 14 条 · 防火区内焚烧垃圾的禁止条件 · 查看 Lean 形式化](威海市森林防火规定.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防火区内焚烧垃圾的禁止条件。在常年森林防火区或处于森林防火期的森林防火区内，焚烧垃圾适用本条禁止，依法批准的计划用火除外。 -/
def wasteBurningProhibited (yearRound seasonal inSeason approvedPlan : Bool) : Bool :=
  (yearRound || (seasonal && inSeason)) && !approvedPlan

theorem yearRoundZoneProhibitsUnapprovedWasteBurning (s t : Bool) :
    wasteBurningProhibited true s t false = true := by
  simp [wasteBurningProhibited]

example : wasteBurningProhibited false true true false = true := by decide
example : wasteBurningProhibited true false false true = false := by decide
```

</details>

> 第十六条　森林、林木、林地的经营单位和个人，以及在森林防火区内从事其他生产经营活动的单位和个人，应当在其经营范围内履行森林防火责任，严格落实森林防火责任制，配备必要的森林防火设施和器材，经常性开展安全隐患排查，并对进入其经营和管理范围的人员进行森林防火安全教育。

[第 16 条 · 适用经营主体的隐患排查与人员教育 · 查看 Lean 形式化](威海市森林防火规定.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用经营主体的隐患排查与人员教育。适用经营主体在经营范围内经常排查安全隐患，并对进入经营和管理范围的人员进行森林防火安全教育。 -/
def operatorInspectionAndEducation (inspects educates : Bool) : Prop :=
  inspects = true ∧ educates = true

theorem operatorDutiesRequireRegularInspections {i e : Bool}
    (duties : operatorInspectionAndEducation i e) : i = true :=
  duties.1

example : operatorInspectionAndEducation true true := by unfold operatorInspectionAndEducation; decide
example : ¬ operatorInspectionAndEducation true false := by unfold operatorInspectionAndEducation; decide
```

</details>

> 第二十四条　对因扑救森林火灾负伤、致残或者死亡的人员，按照有关规定给予医疗、抚恤。

[第 24 条 · 森林火灾扑救人员适用医疗、抚恤规定的事由 · 查看 Lean 形式化](威海市森林防火规定.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林火灾扑救人员适用医疗、抚恤规定的事由。因扑救森林火灾负伤、致残或者死亡的人员，按有关规定给予医疗、抚恤。 -/
def fireResponseBenefitBasis (causedByResponse injury disability death : Bool) : Bool :=
  causedByResponse && (injury || disability || death)

theorem firefightingDisabilityMeetsCausalCondition (injury death : Bool) :
    fireResponseBenefitBasis true injury true death = true := by
  cases injury <;> simp [fireResponseBenefitBasis]

example : fireResponseBenefitBasis true false false true = true := by decide
example : fireResponseBenefitBasis false true false false = false := by decide
```

</details>

### [威海市气瓶安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3)

索引公布日 2022-12-22，施行日 2023-01-01。

> 第一条　为了加强气瓶安全管理，预防和减少气瓶安全事故，保障人身和财产安全，根据《中华人民共和国安全生产法》《中华人民共和国特种设备安全法》《危险化学品安全管理条例》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](威海市气瓶安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例以预防和减少气瓶安全事故、保障人身和财产安全为目的。 -/
def coversCylinderSafetyPurposesRule (accidents persons property : Bool) : Bool :=
  accidents && persons && property

theorem coversCylinderSafetyPurposes (accidents persons property : Bool) : coversCylinderSafetyPurposesRule accidents persons property = (accidents && persons && property) := rfl

example : coversCylinderSafetyPurposesRule true true true = true := by decide
example : coversCylinderSafetyPurposesRule true false true = false := by decide
```

</details>

> 第二条　本条例适用于本市行政区域内气瓶的充装、检验和瓶装气体的销售、储存、运输、使用以及相关安全监督管理等活动。
> 本条例所规范的气瓶范围按照国务院批准的特种设备目录确定。仅在灭火时承受瞬时压力的消防灭火气瓶，以及手提式干粉型灭火用气瓶，水基式灭火用气瓶，钎焊结构气瓶，军事装备、核设施、航空航天器、铁路机车、海上设施和船舶、矿山井下、民用机场专用设施使用的气瓶除外。

[第 2 条 · 地域、目录及除外范围 · 查看 Lean 形式化](威海市气瓶安全管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域、目录及除外范围。活动在本市且属于条文列举范围时，气瓶须纳入目录并不属列举除外。 -/
def cylinderRegulationAppliesRule (withinCity coveredActivity listed excluded : Bool) : Bool :=
  withinCity && coveredActivity && listed && !excluded

theorem cylinderRegulationApplies (withinCity coveredActivity listed excluded : Bool) : cylinderRegulationAppliesRule withinCity coveredActivity listed excluded = (withinCity && coveredActivity && listed && !excluded) := rfl

example : cylinderRegulationAppliesRule true true true false = true := by decide
example : cylinderRegulationAppliesRule true true true true = false := by decide
```

</details>

> 第七条　从事气瓶充装、检验和瓶装气体销售、储存、运输活动的单位，应当配备与生产经营相适应的专业技术人员、设施、设备和场所，建立完善安全管理、岗位责任、安全培训等规章制度，依法取得行政许可。
> 从事气瓶充装、检验和瓶装气体运输活动的人员应当依法取得相应资格，按照安全技术规范和标准操作。

[第 7 条 · 行政许可和人员资格 · 查看 Lean 形式化](威海市气瓶安全管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政许可和人员资格。从事所列活动的单位依法取得行政许可，充装、检验和瓶装气体运输人员依法取得相应资格。 -/
def meetsCylinderLicensingRequirementsRule (coveredUnit licensed coveredWorker qualified : Bool) : Bool :=
  (!coveredUnit || licensed) && (!coveredWorker || qualified)

theorem meetsCylinderLicensingRequirements (coveredUnit licensed coveredWorker qualified : Bool) : meetsCylinderLicensingRequirementsRule coveredUnit licensed coveredWorker qualified = ((!coveredUnit || licensed) && (!coveredWorker || qualified)) := rfl

example : meetsCylinderLicensingRequirementsRule true true true true = true := by decide
example : meetsCylinderLicensingRequirementsRule true true true false = false := by decide
```

</details>

> 第二十八条　任何单位和个人不得有下列影响气瓶安全的行为：
> （一）将移动式压力容器内的气体直接对气瓶进行倒装或者将气瓶内的气体直接对其他气瓶进行倒装；
> （二）向气瓶内添加可能对气瓶安全造成危害或者损伤的物质；
> （三）将报废气瓶（包括气瓶附件）修理、翻新后销售、使用；
> （四）将未经消除使用功能处理的报废气瓶转让给其他单位或者个人；
> （五）擅自改换气瓶检验标志和颜色标志；
> （六）加装、改造车用气瓶；
> （七）法律、法规、规章和安全技术规范等禁止的其他行为。

[第 28 条 · 第五项标志管理 · 查看 Lean 形式化](威海市气瓶安全管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项标志管理。禁止擅自改换气瓶检验标志和颜色标志。 -/
def changesCylinderMarksWithoutAuthorizationRule (changes authorized : Bool) : Bool :=
  changes && !authorized

theorem changesCylinderMarksWithoutAuthorization (changes authorized : Bool) : changesCylinderMarksWithoutAuthorizationRule changes authorized = (changes && !authorized) := rfl

example : changesCylinderMarksWithoutAuthorizationRule true false = true := by decide
example : changesCylinderMarksWithoutAuthorizationRule true true = false := by decide
```

</details>

> 第三十七条　违反本条例规定，相关单位未及时上传气瓶或者瓶装气体相关信息的，按照下列规定进行处罚：
> 1.  气瓶充装单位或者检验机构未及时上传气瓶相关信息的，由市场监督管理主管部门责令改正，处一万元以上三万元以下罚款；
> 2.  瓶装燃气销售、储存单位未及时上传瓶装气体相关信息的，由住房城乡建设主管部门责令改正，处一万元以上三万元以下罚款；
> 3.  瓶装危险化学品气体（瓶装燃气除外）销售、储存单位未及时上传瓶装气体相关信息的，由应急管理主管部门责令改正，处一万元以上三万元以下罚款。

[第 37 条 · 责令改正和罚款 · 查看 Lean 形式化](威海市气瓶安全管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正和罚款。条列相关单位未及时上传信息的，由对应主管部门责令改正并处一万元至三万元罚款。 -/
def withinCylinderReportingPenaltyRule (correctiveOrder : Bool) (fine : Nat) : Bool :=
  correctiveOrder && decide (10000 ≤ fine) && decide (fine ≤ 30000)

theorem withinCylinderReportingPenalty (correctiveOrder : Bool) (fine : Nat) : withinCylinderReportingPenaltyRule correctiveOrder fine = (correctiveOrder && decide (10000 ≤ fine) && decide (fine ≤ 30000)) := rfl

example : withinCylinderReportingPenaltyRule true 10000 = true := by decide
example : withinCylinderReportingPenaltyRule true 30001 = false := by decide
```

</details>

### [威海市海上交通安全条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0)

索引公布日 2023-09-29，施行日 2023-09-29。

> 第二十一条　禁止未按照规定取得船名船号、船籍港、船舶证书的船舶以及国家规定应当强制报废的船舶在海上航行、作业。

[第 21 条 · 海上航行和作业禁止情形 · 查看 Lean 形式化](威海市海上交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海上航行和作业禁止情形。未按规定取得船名船号、船籍港或船舶证书，或者依法应强制报废的船舶，不得在海上航行、作业。 -/
def prohibitedAtSea (shipNameAndNumber portOfRegistry certificates mandatoryScrapping : Bool) : Bool :=
  mandatoryScrapping || !(shipNameAndNumber && portOfRegistry && certificates)

theorem mandatoryScrappingProhibits (nameNumber port certificates : Bool) :
    prohibitedAtSea nameNumber port certificates true = true := rfl

example : prohibitedAtSea true true true false = false := rfl
example : prohibitedAtSea true false true false = true := rfl
```

</details>

> 第五十九条　违反本条例第四十一条、第四十六条规定，谎报、瞒报、夸大海上险情信息以及恶意拨打海上搜救报警电话的，或者编造、散布有关海上险情或者搜寻救助的虚假信息的，依照《中华人民共和国治安管理处罚法》及有关法律、法规的规定处理。

[第 59 条 · 海上险情和搜救虚假信息的法律衔接 · 查看 Lean 形式化](威海市海上交通安全条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海上险情和搜救虚假信息的法律衔接。违反援引条文的相关行为，或编造、散布有关虚假信息的，转由治安管理处罚法及有关法律法规处理。 -/
def externalLawApplies (breachesReferencedArticles falseReport concealment exaggeration
    maliciousRescueCall fabrication dissemination : Bool) : Bool :=
  dissemination || fabrication ||
    (breachesReferencedArticles && (falseReport || concealment || exaggeration || maliciousRescueCall))

theorem disseminationTriggersReferral (breach report conceal exaggerate call fabricate : Bool) :
    externalLawApplies breach report conceal exaggerate call fabricate true = true := rfl

example : externalLawApplies true false false false true false false = true := rfl
example : externalLawApplies false false false false false false false = false := rfl
```

</details>

> 第六十一条　海上军事管辖区和军用船舶、海上设施的内部海上交通安全管理，军用航标的设立和管理，以及为军事目的进行作业或者水上水下活动的管理，不适用本条例。

[第 61 条 · 条例适用范围排除 · 查看 Lean 形式化](威海市海上交通安全条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围排除。军事管辖区和军用船舶、海上设施的内部管理，军用航标设立和管理，以及军事目的作业或活动的管理均列为排除事项。 -/
def excludedFromRegulation (militaryInternalManagement militaryNavigationAids
    militaryPurposeOperationsOrActivities : Bool) : Bool :=
  militaryNavigationAids || militaryInternalManagement || militaryPurposeOperationsOrActivities

theorem militaryNavigationAidsExcluded (internalManagement militaryActivity : Bool) :
    excludedFromRegulation internalManagement true militaryActivity = true := rfl

example : excludedFromRegulation false false true = true := rfl
example : excludedFromRegulation false false false = false := rfl
```

</details>

### [威海市海洋牧场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b)

索引公布日 2022-01-22，施行日 2022-05-01。

> 第七条　本市会同胶东经济圈其他四个设区的市加强海洋牧场及相关产业基础研究、技术创新，引进和培养高层次科研团队和人才，合力打造高能级海洋牧场科技创新平台，联合推动海洋牧场科技成果转化，全面提升海洋牧场及相关产业创新能力。

[第 7 条 · 胶东经济圈海洋牧场合作的对象 · 查看 Lean 形式化](威海市海洋牧场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 胶东经济圈海洋牧场合作的对象。本市会同胶东经济圈其他四个设区的市开展本条合作。 -/
def marineCooperationPartnerCount (otherCities : Nat) : Prop :=
  otherCities = 4

theorem threePartnerCitiesFallShort : ¬ marineCooperationPartnerCount 3 := by
  unfold marineCooperationPartnerCount
  decide

example : marineCooperationPartnerCount 4 := by unfold marineCooperationPartnerCount; decide
example : ¬ marineCooperationPartnerCount 5 := by unfold marineCooperationPartnerCount; decide
```

</details>

> 第十四条　在海洋牧场海域内从事生产经营活动时，应当防止环境污染，保护生态环境，并遵守下列规定：
> （一）从事养殖的，应当科学确定养殖模式、种类和密度，使用的药物、肥料、饵料应当符合技术规范；
> （二）从事捕捞的，应当遵守渔具准入等管理规定；
> （三）从事垂钓等休闲活动的，其活动方式应当符合法律规定；
> （四）法律、法规规定的其他要求。

[第 14 条 · 捕捞活动的渔具准入义务 · 查看 Lean 形式化](威海市海洋牧场管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捕捞活动的渔具准入义务。在海洋牧场海域内从事捕捞的，遵守渔具准入管理规定。 -/
def ranchGearCompliance (inRanch fishing gearCompliant : Bool) : Prop :=
  inRanch = true → fishing = true → gearCompliant = true

theorem fishingWithinRanchRequiresGearCompliance {g : Bool}
    (compliance : ranchGearCompliance true true g) : g = true :=
  compliance rfl rfl

example : ranchGearCompliance true true true := by intro _ _; rfl
example : ¬ ranchGearCompliance true true false := by intro h; cases h rfl rfl
```

</details>

> 第十七条　海洋牧场所有人或者经营人应当对海洋牧场的生产经营和平台运营的安全承担主体责任，并遵守下列规定：
> （一）遵守安全生产、环境保护等法律、法规，建立健全安全生产管理制度，完善安全生产防护措施；
> （二）配备适合的海陆通讯设备，保持通讯畅通；
> （三）制定应急救援预案，并定期组织演练；
> （四）法律、法规规定的其他要求。
> 海洋牧场内发生事故或者险情，其所有人或者经营人应当按照应急救援预案的要求，采取应急救援措施，并及时向渔业行政主管部门、海上搜救机构报告。

[第 17 条 · 海洋牧场事故或险情的报告对象 · 查看 Lean 形式化](威海市海洋牧场管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海洋牧场事故或险情的报告对象。牧场内发生事故或者险情时，所有人或者经营人须及时向渔业行政主管部门和海上搜救机构报告。 -/
def ranchReporting (incident danger fisheriesReported rescueReported : Bool) : Prop :=
  (incident = true ∨ danger = true) → fisheriesReported = true ∧ rescueReported = true

theorem incidentReportingRequiresBothAgencies {f r : Bool}
    (reports : ranchReporting true false f r) : f = true ∧ r = true :=
  reports (Or.inl rfl)

example : ranchReporting false true true true := by intro _; exact ⟨rfl, rfl⟩
example : ¬ ranchReporting false true true false := by
  intro reports
  cases (reports (Or.inr rfl)).2
```

</details>

> 第二十条　海洋牧场平台所有人或者经营人应当遵守下列规定：
> 1.  配备符合标准的船舶自动识别终端，正确显示号灯、号型，并保持正常运行；
> 2.  配备能够熟练掌握救生、消防、通信、避碰等专业技能的人员，且符合最低安全配员要求；
> 3.  配备与其规模相适应的救生、消防、通信、定位、视频监控以及防漏电、防雷击等安全设施，且保持完好状态；
> 4.  建立日常维护保养、安全生产培训等制度，制定岗位安全操作规程，完善安全营运档案
> ，定期排查安全隐患；
> 5.  配备垃圾分类回收设备设施，及时清理打捞平台周边垃圾；
> 6.  法律、法规规定的其他要求。

[第 20 条 · 平台垃圾分类回收与周边垃圾清理 · 查看 Lean 形式化](威海市海洋牧场管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平台垃圾分类回收与周边垃圾清理。平台所有人或者经营人须配备分类回收设备设施，并及时清理打捞平台周边垃圾。 -/
def platformWasteDuty (recycling timelyCleanup : Bool) : Prop :=
  recycling = true ∧ timelyCleanup = true

theorem recyclingEquipmentAloneDoesNotSatisfyWasteDuty : ¬ platformWasteDuty true false := by
  unfold platformWasteDuty
  decide

example : platformWasteDuty true true := by unfold platformWasteDuty; decide
example : ¬ platformWasteDuty false true := by unfold platformWasteDuty; decide
```

</details>

> 第二十一条　利用海洋牧场平台从事观光、垂钓、餐饮、娱乐、文化、科普等活动，除遵守本条例第二十条规定外，还应当遵守下列规定：
> 1.  保持人员值守瞭望；
> 2.  在显著位置悬挂或者张贴安全须知、设置警示标牌；
> （三） 建立临时登乘人员登离台账，实际承载人数不得超过核载人数；
> （四）法律、法规规定的其他要求。

[第 21 条 · 休闲等活动平台的人员台账与载员上限 · 查看 Lean 形式化](威海市海洋牧场管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 休闲等活动平台的人员台账与载员上限。适用平台须建立临时登乘人员登离台账，实际承载人数不得超过核载人数。 -/
def platformPassengerCompliance (hasLog : Bool) (actual rated : Nat) : Prop :=
  hasLog = true ∧ actual ≤ rated

theorem passengerCountMayEqualRatedCapacity (rated : Nat) :
    platformPassengerCompliance true rated rated :=
  ⟨rfl, Nat.le_refl rated⟩

example : platformPassengerCompliance true 7 8 := by unfold platformPassengerCompliance; decide
example : ¬ platformPassengerCompliance true 9 8 := by unfold platformPassengerCompliance; decide
```

</details>

> 第三十一条　本条例中下列用语的含义：
> 1.  海洋牧场，是指基于海洋生态系统原理，在特定海域，通过建设人工鱼礁、增殖放流、立体养殖等措施，构建或者修复海洋生物繁殖、生长、索饵或者避敌所需的场所，增殖养护渔业资源，改善海域生态环境，实现渔业资源可持续利用的渔业模式。
> 2.  海洋牧场平台，是指在海洋牧场海域内设置的用于开展海洋牧场环境监测、渔业生产、海上看护、牧渔体验、生态观光、安全救助等活动的设施。
> 3.  人工鱼礁，是指为修复和优化海洋生态环境，保护和增殖渔业资源，有目的地在自然海域中设置的人工构筑物。
> （四）临时登乘人员，是指临时登上海洋牧场平台从事牧渔体验、生态观光等活动的人员。

[第 31 条 · 临时登乘人员的定义 · 查看 Lean 形式化](威海市海洋牧场管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时登乘人员的定义。临时登上海洋牧场平台并参与牧渔体验、生态观光等活动的人员，属于临时登乘人员。 -/
def temporaryPlatformVisitor (temporaryBoarding coveredActivity : Bool) : Bool :=
  temporaryBoarding && coveredActivity

theorem temporaryPlatformVisitorRequiresBothConditions {b a : Bool}
    (visitor : temporaryPlatformVisitor b a = true) : b = true ∧ a = true := by
  simpa [temporaryPlatformVisitor] using visitor

example : temporaryPlatformVisitor true true = true := by decide
example : temporaryPlatformVisitor false true = false := by decide
```

</details>

### [威海市精致城市建设条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb)

索引公布日 2020-09-28，施行日 2020-11-01。

> 第十七条　编制城市地下管线综合规划应当综合考虑城市发展远景和人民防空需要，结合地下空间开发利用、地下管线、道路交通等专项规划，合理确定工程布局、管线敷设方式、管线种类、断面形式、平面位置、竖向控制等建设要素，实现建设规模、时序与城市发展相协调。

[第 17 条 · 城市地下管线综合规划的民用规划要求 · 查看 Lean 形式化](威海市精致城市建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市地下管线综合规划的民用规划要求。考虑城市发展远景，结合有关专项规划，确定建设要素，并使建设规模和时序与城市发展协调。 -/
structure CivilPlanningChecks where
  considersCityOutlook : Bool
  integratesSpecializedPlans : Bool
  determinesEngineeringLayout : Bool
  determinesLayingMethod : Bool
  determinesPipeTypes : Bool
  determinesCrossSections : Bool
  determinesHorizontalPosition : Bool
  determinesVerticalControls : Bool
  coordinatesScale : Bool
  coordinatesTiming : Bool

def civilPlanningRequirements (checks : CivilPlanningChecks) : Bool :=
  checks.coordinatesTiming && checks.coordinatesScale && checks.considersCityOutlook &&
    checks.integratesSpecializedPlans && checks.determinesEngineeringLayout &&
    checks.determinesLayingMethod && checks.determinesPipeTypes &&
    checks.determinesCrossSections && checks.determinesHorizontalPosition &&
    checks.determinesVerticalControls

theorem inconsistentTimingFails (checks : CivilPlanningChecks)
    (h : checks.coordinatesTiming = false) : civilPlanningRequirements checks = false := by
  simp [civilPlanningRequirements, h]

example : civilPlanningRequirements ⟨true,true,true,true,true,true,true,true,true,true⟩ = true := rfl
example : civilPlanningRequirements ⟨true,false,true,true,true,true,true,true,true,true⟩ = false := rfl
```

</details>

> 第五十八条　城市道路两侧的环境和秩序管理实行"门前三包"管理责任制。
> "门前三包"的责任区域和管理要求由镇人民政府、街道办事处与责任人签订"门前三包"协议确定；对"门前三包"的责任区域和管理要求有争议的，由区（县级市）城市建设管理主管部门确定。

[第 58 条 · 城市道路两侧门前三包的确定主体 · 查看 Lean 形式化](威海市精致城市建设条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路两侧门前三包的确定主体。有争议时由区（县级市）城市建设管理主管部门确定；无争议时由镇政府或街道办事处与责任人签订协议确定。 -/
inductive ResponsibilityDetermination where
  | outsideScope | agreementWithResponsibleParty | districtAuthority
  deriving DecidableEq

def responsibilityDetermination (urbanRoadside disputed : Bool) : ResponsibilityDetermination :=
  if !urbanRoadside then .outsideScope
  else if disputed then .districtAuthority
  else .agreementWithResponsibleParty

theorem disputeUsesDistrictDetermination :
    responsibilityDetermination true true = .districtAuthority := rfl

example : responsibilityDetermination true false = .agreementWithResponsibleParty := rfl
example : responsibilityDetermination false true ≠ .districtAuthority := by decide
```

</details>

> 第六十七条　大型公园、广场，机场、车站、码头等公共场所应当配备必要的应急医疗救护物品，滨海公园还应当配备必要的救生物品，其管理服务人员应当接受必要的医疗救护和救生培训。

[第 67 条 · 滨海公园救生物品和人员培训义务 · 查看 Lean 形式化](威海市精致城市建设条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 滨海公园救生物品和人员培训义务。滨海公园须另配必要救生物品，管理服务人员须接受必要救生培训。 -/
def coastalLifesavingRequirements (coastalPark equipment staffTraining : Bool) : Bool :=
  !coastalPark || (equipment && staffTraining)

theorem coastalEquipmentAloneInsufficient :
    coastalLifesavingRequirements true true false = false := rfl

example : coastalLifesavingRequirements true true true = true := rfl
example : coastalLifesavingRequirements true false true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [威海市传统村落保护传承利用条例](原文/威海市传统村落保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 组织开展活动](条文补录1701.lean#L12) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L15) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [11](威海市传统村落保护传承利用条例.lean#L11) · [第 12 条 · 条件许可行为](条文补录901.lean#L12) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 14 条 · 日数余量](条文补录001.lean#L14) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L49) · [第 17 条 · 日数余量](条文补录001.lean#L29) · [第 18 条 · 义务](行为规范001.lean#L53) · [第 19 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 20 条 · 义务](行为规范001.lean#L57) · [第 21 条 · 并列原则核对](条文补录1401.lean#L13) · [第 22 条 · 并列两项任务](条文补录1101.lean#L13) · [第 23 条 · 禁止行为](条文补录001.lean#L42) · [第 24 条 · 义务](行为规范001.lean#L61) · [第 25 条 · 鼓励事项](条文补录1501.lean#L12) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 27 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 32 条 · 鼓励事项](条文补录1501.lean#L40) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 37 条 · 分句条件义务](条文补录601.lean#L14) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 39 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 40 条 · 责任转致核对](条文补录3301.lean#L12) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 42 条 · 罚款区间](条文补录001.lean#L61) · [43](施行日期.lean#L1) |
| [威海市停车管理和服务条例](原文/威海市停车管理和服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 并列四项任务](条文补录1101.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [6](威海市停车管理和服务条例.lean#L11) · [第 7 条 · 鼓励事项](条文补录1501.lean#L54) · [第 8 条 · 分句条件义务](条文补录601.lean#L27) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 10 条 · 分句条件义务](条文补录601.lean#L40) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 条件义务](条文补录401.lean#L28) · [第 13 条 · 鼓励事项](条文补录1501.lean#L68) · [第 14 条 · 数量下限](条文补录101.lean#L13) · [第 15 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 16 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 17 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L68) · [第 19 条 · 鼓励事项](条文补录1501.lean#L82) · [第 20 条 · 义务](行为规范001.lean#L72) · [第 21 条 · 期限余量](数值规则.lean#L11) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 23 条 · 分项义务](条文补录301.lean#L14) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 26 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [27](威海市停车管理和服务条例.lean#L26) · [第 28 条 · 分项义务](条文补录301.lean#L37) · [第 29 条 · 分项义务](条文补录301.lean#L58) · [第 30 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 31 条 · 禁止](行为规范001.lean#L76) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 33 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 34 条 · 义务](行为规范001.lean#L80) · [第 35 条 · 责任转致核对](条文补录3301.lean#L26) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 37 条 · 罚款区间](条文补录001.lean#L74) · [第 38 条 · 罚款区间](条文补录001.lean#L87) · [第 39 条 · 罚款区间](条文补录001.lean#L100) · [第 40 条 · 罚款区间](条文补录001.lean#L114) · [第 41 条 · 罚款区间](条文补录001.lean#L129) · [第 42 条 · 条件许可行为](条文补录901.lean#L25) · [第 43 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 44 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 45 条 · 何时开始施行](条文补录001.lean#L142) |
| [威海市制定地方性法规条例](原文/威海市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077) | 78 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 10 条 · 义务](行为规范001.lean#L150) · [第 11 条 · 主语或事项与履行记录](条文补录14802.lean#L30) · [第 12 条 · 办理程度核对](条文补录2501.lean#L26) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 14 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 15 条 · 决定审批主体](条文补录2201.lean#L12) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 派员职责核对](条文补录2801.lean#L13) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 24 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 26 条 · 过半数](条文补录101.lean#L26) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 28 条 · 条件义务](条文补录401.lean#L54) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 33 条 · 派员职责核对](条文补录2801.lean#L26) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 35 条 · 条件义务](条文补录401.lean#L67) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 37 条 · 阶段义务](条文补录501.lean#L28) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [39](威海市制定地方性法规条例.lean#L13) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 42 条 · 过半数](条文补录101.lean#L39) · [第 43 条 · 可选决策程序](条文补录3101.lean#L96) · [第 44 条 · 可选办理方式](条文补录3101.lean#L110) · [第 45 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 46 条 · 义务](行为规范001.lean#L154) · [第 47 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 48 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 49 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 50 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 51 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 54 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 55 条 · 并列行为核对](条文补录2301.lean#L12) · [第 56 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 57 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 59 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 60 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 61 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 62 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 63 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 64 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 66 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 67 条 · 及时办理](条文补录1201.lean#L13) · [第 68 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 69 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 70 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 71 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 72 条 · 决定审批主体](条文补录2201.lean#L25) · [第 73 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 74 条 · 过半数](条文补录101.lean#L54) · [第 75 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 76 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 77 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 78 条 · 何时开始施行](条文补录14201.lean#L28) |
| [威海市危险废物管理办法](原文/威海市危险废物管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed) | 32 | [1](威海市危险废物管理办法.lean#L11) · [2](威海市危险废物管理办法.lean#L24) · [3](威海市危险废物管理办法.lean#L38) · [4](威海市危险废物管理办法.lean#L51) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [6](威海市危险废物管理办法.lean#L64) · [7](威海市危险废物管理办法.lean#L78) · [8](威海市危险废物管理办法.lean#L91) · [第 9 条 · 并列两项任务](条文补录1101.lean#L39) · [第 10 条 · 义务](行为规范001.lean#L161) · [第 11 条 · 并列两项任务](条文补录1101.lean#L52) · [第 12 条 · 罚款区间](数值规则.lean#L49) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L78) · [15](威海市危险废物管理办法.lean#L105) · [16](威海市危险废物管理办法.lean#L119) · [17](威海市危险废物管理办法.lean#L132) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [19](威海市危险废物管理办法.lean#L145) · [第 20 条 · 鼓励事项](条文补录1501.lean#L96) · [第 21 条 · 条件义务](条文补录401.lean#L93) · [22](威海市危险废物管理办法.lean#L159) · [第 23 条 · 义务](行为规范001.lean#L165) · [24](威海市危险废物管理办法.lean#L174) · [第 25 条 · 义务](行为规范001.lean#L169) · [26](威海市危险废物管理办法.lean#L188) · [第 27 条 · 义务](行为规范001.lean#L173) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L64) · [29](威海市危险废物管理办法.lean#L201) · [30](威海市危险废物管理办法.lean#L214) · [第 31 条 · 义务](行为规范001.lean#L177) · [32](威海市危险废物管理办法.lean#L227) |
| [威海市城乡供水安全条例](原文/威海市城乡供水安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [3](威海市城乡供水安全条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L184) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 9 条 · 并列两项任务](条文补录1101.lean#L78) · [第 10 条 · 义务](行为规范001.lean#L188) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 13 条 · 规划方案核对](条文补录1401.lean#L52) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 分句条件禁止](条文补录601.lean#L53) · [16](威海市城乡供水安全条例.lean#L24) · [第 17 条 · 分句条件义务](条文补录601.lean#L66) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 19 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [21](威海市城乡供水安全条例.lean#L37) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 条件义务](条文补录401.lean#L119) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 25 条 · 条件义务](条文补录401.lean#L132) · [第 26 条 · 禁止行为](条文补录001.lean#L177) · [第 27 条 · 规定要求核对](条文补录1401.lean#L65) · [第 28 条 · 并列义务](条文补录401.lean#L145) · [第 29 条 · 阶段义务](条文补录501.lean#L41) · [第 30 条 · 义务](行为规范001.lean#L192) · [第 31 条 · 义务](行为规范001.lean#L196) · [第 32 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 33 条 · 并列公开核对](条文补录2301.lean#L40) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L65) · [35](威海市城乡供水安全条例.lean#L55) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 37 条 · 禁止](行为规范001.lean#L200) · [第 38 条 · 禁止行为](条文补录001.lean#L197) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 41 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 42 条 · 罚款区间](数值规则.lean#L64) · [43](威海市城乡供水安全条例.lean#L68) · [44](威海市城乡供水安全条例.lean#L81) · [第 45 条 · 何时开始施行](条文补录001.lean#L216) |
| [威海市城市国际化促进条例](原文/威海市城市国际化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [3](威海市城市国际化促进条例.lean#L68) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 7 条 · 并列三项任务](条文补录1101.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 12 条 · 并列两项任务](条文补录1101.lean#L104) · [第 13 条 · 加强工作](条文补录1701.lean#L25) · [14](威海市城市国际化促进条例.lean#L11) · [第 15 条 · 并列三项任务](条文补录1101.lean#L117) · [第 16 条 · 可选办理方式](条文补录3101.lean#L138) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 18 条 · 加强工作](条文补录1701.lean#L38) · [第 19 条 · 邀请职责核对](条文补录2801.lean#L39) · [20](威海市城市国际化促进条例.lean#L87) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 22 条 · 义务](行为规范001.lean#L16) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 26 条 · 并列两项任务](条文补录1101.lean#L130) · [第 27 条 · 并列四项任务](条文补录1101.lean#L143) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [30](威海市城市国际化促进条例.lean#L108) · [第 31 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 33 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [34](威海市城市国际化促进条例.lean#L137) · [第 35 条 · 鼓励支持职责核对](条文补录2801.lean#L52) · [第 36 条 · 并列两项任务](条文补录1101.lean#L156) · [第 37 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 40 条 · 并列三项任务](条文补录1101.lean#L169) · [第 41 条 · 并列三项任务](条文补录1101.lean#L182) · [第 42 条 · 制定文件](条文补录1601.lean#L90) · [第 43 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 44 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 45 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 46 条 · 组织职责核对](条文补录2801.lean#L65) · [第 47 条 · 义务](行为规范001.lean#L20) · [第 48 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 49 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [50](威海市城市国际化促进条例.lean#L30) · [第 51 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 52 条 · 何时开始施行](条文补录14201.lean#L45) |
| [威海市客运出租汽车管理若干规定](原文/威海市客运出租汽车管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fca79ed3435e) | 9 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [2](威海市客运出租汽车管理若干规定.lean#L11) · [第 3 条 · 鼓励事项](条文补录1501.lean#L124) · [第 4 条 · 清单义务适用](条文补录2001.lean#L27) · [5](威海市客运出租汽车管理若干规定.lean#L24) · [第 6 条 · 罚款区间](数值规则.lean#L92) · [第 7 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [8](威海市客运出租汽车管理若干规定.lean#L38) · [第 9 条 · 何时开始施行](条文补录14201.lean#L76) |
| [威海市居民养老服务保障条例](原文/威海市居民养老服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a) | 64 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L78) · [3](威海市居民养老服务保障条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 14 条 · 分句条件义务](条文补录601.lean#L79) · [第 15 条 · 标准规范核对](条文补录1401.lean#L91) · [第 16 条 · 并列行为核对](条文补录2301.lean#L54) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 21 条 · 办理程度核对](条文补录2501.lean#L91) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 24 条 · 条件义务](条文补录401.lean#L184) · [第 25 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 26 条 · 村居委员会职责](条文补录701.lean#L14) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 28 条 · 义务](行为规范001.lean#L262) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 31 条 · 义务](行为规范001.lean#L266) · [第 32 条 · 并列义务](条文补录401.lean#L197) · [第 33 条 · 明示途径核对](条文补录2701.lean#L77) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 35 条 · 鼓励事项](条文补录1501.lean#L152) · [第 36 条 · 符合要求核对](条文补录3801.lean#L26) · [第 37 条 · 义务](行为规范001.lean#L270) · [第 38 条 · 义务](行为规范001.lean#L274) · [第 39 条 · 义务](行为规范001.lean#L278) · [第 40 条 · 义务](行为规范001.lean#L282) · [第 41 条 · 义务](行为规范001.lean#L286) · [第 42 条 · 义务](行为规范001.lean#L290) · [第 43 条 · 周期办理](条文补录1201.lean#L39) · [第 44 条 · 分句条件义务](条文补录601.lean#L92) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 46 条 · 支持事项](条文补录1501.lean#L166) · [第 47 条 · 并列两项任务](条文补录1101.lean#L208) · [第 48 条 · 义务](行为规范001.lean#L294) · [第 49 条 · 鼓励事项](条文补录1501.lean#L180) · [第 50 条 · 直接负责事项](条文补录801.lean#L71) · [51](威海市居民养老服务保障条例.lean#L26) · [第 52 条 · 义务](行为规范001.lean#L298) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L335) · [54](威海市居民养老服务保障条例.lean#L42) · [第 55 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 56 条 · 及时办理](条文补录1201.lean#L52) · [第 57 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 58 条 · 罚款上限](条文补录101.lean#L105) · [第 59 条 · 罚款区间](数值规则.lean#L107) · [第 60 条 · 责令改正主体](条文补录2201.lean#L51) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 62 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 63 条 · 年满周岁](条文补录101.lean#L119) · [第 64 条 · 何时开始施行](条文补录14401.lean#L14) |
| [威海市山体保护条例](原文/威海市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L94) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 主体权利行使](条文补录901.lean#L38) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 8 条 · 组织开展活动](条文补录1701.lean#L64) · [第 9 条 · 义务](行为规范001.lean#L305) · [10](威海市山体保护条例.lean#L11) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 13 条 · 数量下限](条文补录101.lean#L134) · [第 14 条 · 必经手续要求](条文补录3501.lean#L13) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 17 条 · 义务](行为规范001.lean#L309) · [18](威海市山体保护条例.lean#L25) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 20 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L11) · [第 21 条 · 禁止行为](条文补录001.lean#L243) · [第 22 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 23 条 · 并列原则核对](条文补录1401.lean#L117) · [第 24 条 · 及时办理](条文补录1201.lean#L78) · [第 25 条 · 义务](行为规范001.lean#L313) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 27 条 · 并列行为核对](条文补录2301.lean#L68) · [第 28 条 · 责任转致核对](条文补录3301.lean#L68) · [第 29 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 30 条 · 罚款区间](条文补录001.lean#L263) · [第 31 条 · 罚款区间](数值规则.lean#L120) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 33 条 · 何时开始施行](条文补录001.lean#L276) |
| [威海市文明行为促进条例](原文/威海市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed) | 60 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 5 条 · 分项义务](条文补录301.lean#L110) · [第 6 条 · 村居委员会职责](条文补录701.lean#L27) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 8 条 · 并列行为核对](条文补录2301.lean#L82) · [第 9 条 · 义务](行为规范001.lean#L320) · [第 10 条 · 义务](行为规范001.lean#L324) · [第 11 条 · 罚款区间](数值规则.lean#L133) · [第 12 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 14 条 · 适用语境与履行义务](条文补录14202.lean#L11) · [第 15 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [16](威海市文明行为促进条例.lean#L11) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L12) · [18](威海市文明行为促进条例.lean#L27) · [第 19 条 · 并列行为核对](条文补录2301.lean#L96) · [第 20 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 21 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 22 条 · 义务与禁止](条文补录601.lean#L105) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L143) · [24](威海市文明行为促进条例.lean#L64) · [25](威海市文明行为促进条例.lean#L80) · [第 26 条 · 并列三项任务](条文补录1101.lean#L221) · [第 27 条 · 鼓励事项](条文补录1501.lean#L194) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 31 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 32 条 · 条件义务](条文补录401.lean#L210) · [33](威海市文明行为促进条例.lean#L94) · [第 34 条 · 鼓励事项](条文补录1501.lean#L208) · [第 35 条 · 加强工作](条文补录1701.lean#L77) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 37 条 · 鼓励事项](条文补录1501.lean#L236) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 40 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 41 条 · 并列两项任务](条文补录1101.lean#L234) · [第 42 条 · 开展活动](条文补录1701.lean#L90) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 44 条 · 义务](行为规范001.lean#L328) · [第 45 条 · 义务](行为规范001.lean#L332) · [46](威海市文明行为促进条例.lean#L110) · [第 47 条 · 并列四项任务](条文补录1101.lean#L247) · [第 48 条 · 义务](行为规范001.lean#L336) · [第 49 条 · 义务](行为规范001.lean#L340) · [第 50 条 · 并列两项任务](条文补录1101.lean#L260) · [第 51 条 · 并列五项任务](条文补录1101.lean#L273) · [第 52 条 · 义务](行为规范001.lean#L344) · [第 53 条 · 加强工作](条文补录1701.lean#L103) · [第 54 条 · 指导职责核对](条文补录2801.lean#L91) · [第 55 条 · 分句条件义务](条文补录601.lean#L118) · [第 56 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 57 条 · 条件权利行使](条文补录901.lean#L51) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 59 条 · 责任转致核对](条文补录3301.lean#L82) · [第 60 条 · 何时开始施行](条文补录001.lean#L289) |
| [威海市森林防火规定](原文/威海市森林防火规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L110) · [3](威海市森林防火规定.lean#L11) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 5 条 · 义务](行为规范001.lean#L390) · [第 6 条 · 并列三项任务](条文补录1101.lean#L377) · [第 7 条 · 义务](行为规范001.lean#L394) · [8](威海市森林防火规定.lean#L26) · [9](威海市森林防火规定.lean#L41) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 11 条 · 义务](行为规范001.lean#L398) · [第 12 条 · 义务](行为规范001.lean#L402) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L77) · [14](威海市森林防火规定.lean#L56) · [第 15 条 · 两项禁止](条文补录601.lean#L131) · [16](威海市森林防火规定.lean#L76) · [第 17 条 · 逐年办理](条文补录1201.lean#L104) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 19 条 · 两项禁止](条文补录601.lean#L144) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 22 条 · 条件许可行为](条文补录901.lean#L64) · [第 23 条 · 普遍禁止](条文补录701.lean#L53) · [24](威海市森林防火规定.lean#L91) · [第 25 条 · 及时办理](条文补录1201.lean#L117) · [第 26 条 · 罚款区间](条文补录001.lean#L315) · [第 27 条 · 罚款区间](条文补录001.lean#L328) · [第 28 条 · 罚款区间](数值规则.lean#L172) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 30 条 · 主体许可行为](条文补录901.lean#L77) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 32 条 · 何时开始施行](条文补录001.lean#L341) |
| [威海市气瓶安全管理条例](原文/威海市气瓶安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3) | 41 | [1](威海市气瓶安全管理条例.lean#L11) · [2](威海市气瓶安全管理条例.lean#L24) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 5 条 · 义务](行为规范001.lean#L409) · [第 6 条 · 义务](行为规范001.lean#L413) · [7](威海市气瓶安全管理条例.lean#L38) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 9 条 · 主体权利行使](条文补录901.lean#L90) · [第 10 条 · 义务](行为规范001.lean#L417) · [第 11 条 · 义务](行为规范001.lean#L421) · [第 12 条 · 义务](行为规范001.lean#L425) · [第 13 条 · 任一情形](条文补录001.lean#L354) · [第 14 条 · 义务](行为规范001.lean#L429) · [第 15 条 · 义务](行为规范001.lean#L433) · [第 16 条 · 义务](行为规范001.lean#L437) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 18 条 · 义务](行为规范001.lean#L441) · [第 19 条 · 标准规范核对](条文补录1401.lean#L130) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 21 条 · 条件禁止](条文补录401.lean#L223) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 23 条 · 禁止](行为规范001.lean#L445) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 25 条 · 分项义务](条文补录301.lean#L153) · [第 26 条 · 分项义务](条文补录301.lean#L171) · [第 27 条 · 禁止行为](条文补录001.lean#L377) · [28](威海市气瓶安全管理条例.lean#L52) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 30 条 · 直接负责事项](条文补录801.lean#L116) · [第 31 条 · 义务](行为规范001.lean#L449) · [第 32 条 · 义务](行为规范001.lean#L453) · [第 33 条 · 义务](行为规范001.lean#L457) · [第 34 条 · 阶段义务](条文补录501.lean#L54) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 36 条 · 履职行为处分核对](条文补录3401.lean#L54) · [37](威海市气瓶安全管理条例.lean#L72) · [第 38 条 · 罚款区间](数值规则.lean#L185) · [第 39 条 · 责令事项核对](条文补录2601.lean#L26) · [第 40 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 41 条 · 何时开始施行](条文补录001.lean#L396) |
| [威海市海上交通安全条例](原文/威海市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 办理程度核对](条文补录2501.lean#L117) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 9 条 · 义务](行为规范001.lean#L464) · [第 10 条 · 主体权利行使](条文补录901.lean#L103) · [第 11 条 · 阶段义务](条文补录501.lean#L67) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 14 条 · 列举情形之一](条文补录301.lean#L191) · [第 15 条 · 办理程度核对](条文补录2501.lean#L130) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 17 条 · 任一情形](条文补录001.lean#L409) · [第 18 条 · 任一情形](条文补录001.lean#L428) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 20 条 · 全部条件](条文补录001.lean#L448) · [21](威海市海上交通安全条例.lean#L11) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 27 条 · 义务](行为规范001.lean#L468) · [第 28 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 29 条 · 并列义务](条文补录401.lean#L236) · [第 30 条 · 条件义务](条文补录401.lean#L249) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 32 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 34 条 · 分项义务](条文补录301.lean#L211) · [第 35 条 · 分项义务](条文补录301.lean#L233) · [第 36 条 · 阶段义务](条文补录501.lean#L80) · [第 37 条 · 列举情形之一](条文补录301.lean#L254) · [第 38 条 · 义务](行为规范001.lean#L472) · [第 39 条 · 并列两项任务](条文补录1101.lean#L390) · [第 40 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 41 条 · 阶段义务](条文补录501.lean#L93) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 43 条 · 及时办理](条文补录1201.lean#L143) · [第 44 条 · 任一情形](条文补录001.lean#L466) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 46 条 · 普遍禁止](条文补录701.lean#L66) · [第 47 条 · 鼓励事项](条文补录1501.lean#L292) · [第 48 条 · 责任转致核对](条文补录3301.lean#L124) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 50 条 · 罚款区间](条文补录001.lean#L485) · [第 51 条 · 罚款区间](条文补录001.lean#L498) · [第 52 条 · 罚款区间](条文补录001.lean#L511) · [第 53 条 · 罚款上限](条文补录101.lean#L157) · [第 54 条 · 罚款区间](条文补录001.lean#L524) · [第 55 条 · 同版引条前件](条文补录10201.lean#L48) · [第 56 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L47) · [第 57 条 · 罚款区间](数值规则.lean#L198) · [第 58 条 · 罚款区间](条文补录001.lean#L539) · [59](威海市海上交通安全条例.lean#L25) · [第 60 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [61](威海市海上交通安全条例.lean#L41) · [第 62 条 · 何时开始施行](条文补录14201.lean#L93) |
| [威海市海洋牧场管理条例](原文/威海市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [7](威海市海洋牧场管理条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L494) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 11 条 · 加强工作](条文补录1701.lean#L142) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L116) · [14](威海市海洋牧场管理条例.lean#L26) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L447) · [17](威海市海洋牧场管理条例.lean#L45) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 19 条 · 条件义务](条文补录401.lean#L262) · [20](威海市海洋牧场管理条例.lean#L67) · [21](威海市海洋牧场管理条例.lean#L89) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 23 条 · 符合要求核对](条文补录3801.lean#L40) · [第 24 条 · 分项义务](条文补录301.lean#L273) · [第 25 条 · 责任转致核对](条文补录3301.lean#L166) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 27 条 · 罚款区间](条文补录001.lean#L584) · [第 28 条 · 罚款区间](数值规则.lean#L224) · [第 29 条 · 罚款区间](条文补录001.lean#L597) · [第 30 条 · 罚款区间](条文补录001.lean#L610) · [31](威海市海洋牧场管理条例.lean#L108) · [第 32 条 · 何时开始施行](条文补录001.lean#L623) |
| [威海市精致城市建设条例](原文/威海市精致城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb) | 87 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L331) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 鼓励事项](条文补录1501.lean#L306) · [第 7 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 11 条 · 并列行为核对](条文补录2301.lean#L124) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 15 条 · 规定要求核对](条文补录1401.lean#L221) · [第 16 条 · 多项原则分项复核](条文补录5901.lean#L86) · [17](威海市精致城市建设条例.lean#L11) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 19 条 · 义务](行为规范001.lean#L512) · [第 20 条 · 编制文件](条文补录1601.lean#L298) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 22 条 · 制定文件](条文补录1601.lean#L311) · [第 23 条 · 协调关系核对](条文补录2701.lean#L142) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 26 条 · 行动优先性核对](条文补录2501.lean#L169) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 28 条 · 组织职责核对](条文补录2801.lean#L130) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 30 条 · 并列原则核对](条文补录1401.lean#L234) · [第 31 条 · 普遍义务](条文补录701.lean#L92) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 33 条 · 可选办理方式](条文补录3101.lean#L166) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 37 条 · 条件禁止](条文补录401.lean#L301) · [第 38 条 · 制定编制主体](条文补录2201.lean#L64) · [第 39 条 · 义务](行为规范001.lean#L516) · [第 40 条 · 鼓励事项](条文补录1501.lean#L320) · [第 41 条 · 两项禁止](条文补录601.lean#L235) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 43 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 44 条 · 制定文件](条文补录1601.lean#L337) · [第 45 条 · 标准规范核对](条文补录1401.lean#L247) · [第 46 条 · 禁止行为与对象同案核对](条文补录7601.lean#L332) · [第 47 条 · 并列两项任务](条文补录1101.lean#L468) · [第 48 条 · 适用语境与选择办理](条文补录13801.lean#L79) · [第 49 条 · 义务](行为规范001.lean#L520) · [第 50 条 · 条件义务](条文补录401.lean#L314) · [第 51 条 · 鼓励事项](条文补录1501.lean#L334) · [第 52 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 54 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 55 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 56 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 57 条 · 加强工作](条文补录1701.lean#L181) · [58](威海市精致城市建设条例.lean#L42) · [第 59 条 · 并列三项任务](条文补录1101.lean#L481) · [第 60 条 · 另有规定转致核对](条文补录3301.lean#L194) · [第 61 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 62 条 · 制定文件](条文补录1601.lean#L350) · [第 63 条 · 鼓励事项](条文补录1501.lean#L348) · [第 64 条 · 鼓励事项](条文补录1501.lean#L362) · [第 65 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 66 条 · 免费办理](条文补录1201.lean#L182) · [67](威海市精致城市建设条例.lean#L63) · [第 68 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 69 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 70 条 · 办理程度核对](条文补录2501.lean#L182) · [第 71 条 · 并列两项任务](条文补录1101.lean#L494) · [第 72 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 73 条 · 条件义务](条文补录401.lean#L327) · [第 74 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 75 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 76 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 77 条 · 义务](行为规范001.lean#L524) · [第 78 条 · 责任转致核对](条文补录3301.lean#L208) · [第 79 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 80 条 · 罚款区间](数值规则.lean#L237) · [第 81 条 · 罚款上限](条文补录101.lean#L205) · [第 82 条 · 周期办理](条文补录1201.lean#L195) · [第 83 条 · 罚款区间](条文补录001.lean#L649) · [第 84 条 · 罚款区间](条文补录001.lean#L663) · [第 85 条 · 罚款区间](条文补录001.lean#L677) · [第 86 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 87 条 · 何时开始施行](条文补录001.lean#L692) |
| [威海市刘公岛保护条例](原文/威海市刘公岛保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 义务](行为规范001.lean#L87) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L91) · [第 8 条 · 协调关系核对](条文补录2701.lean#L25) · [第 9 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L95) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L99) · [第 14 条 · 义务](行为规范001.lean#L103) · [第 15 条 · 义务](行为规范001.lean#L107) · [第 16 条 · 义务](行为规范001.lean#L111) · [第 17 条 · 义务](行为规范001.lean#L115) · [第 18 条 · 义务](行为规范001.lean#L119) · [第 19 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 22 条 · 并列义务](条文补录401.lean#L41) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 25 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L123) · [第 27 条 · 禁止行为](条文补录001.lean#L155) · [第 28 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L127) · [第 30 条 · 义务](行为规范001.lean#L131) · [第 31 条 · 办理程度核对](条文补录2501.lean#L13) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 34 条 · 义务](行为规范001.lean#L135) · [第 35 条 · 义务](行为规范001.lean#L139) · [第 36 条 · 义务](行为规范001.lean#L143) · [第 37 条 · 责任转致核对](条文补录3301.lean#L40) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 39 条 · 罚款区间](数值规则.lean#L36) · [第 40 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 41 条 · 同版引款前件](条文补录10201.lean#L12) · [第 42 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 43 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 44 条 · 何时开始施行](条文补录14201.lean#L14) |
| [威海市城市风貌保护条例](原文/威海市城市风貌保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 义务](行为规范001.lean#L207) · [第 6 条 · 职责分工事项](条文补录801.lean#L56) · [第 7 条 · 制定编制主体](条文补录2201.lean#L38) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 9 条 · 并列义务](条文补录401.lean#L158) · [第 10 条 · 并列两项任务](条文补录1101.lean#L195) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 14 条 · 日数余量](条文补录001.lean#L229) · [第 15 条 · 期限余量](数值规则.lean#L78) · [第 16 条 · 义务](行为规范001.lean#L211) · [第 17 条 · 义务](行为规范001.lean#L215) · [第 18 条 · 条件义务](条文补录401.lean#L171) · [第 19 条 · 义务](行为规范001.lean#L219) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 21 条 · 义务](行为规范001.lean#L223) · [第 22 条 · 义务](行为规范001.lean#L227) · [第 23 条 · 会同办理](条文补录1201.lean#L26) · [第 24 条 · 义务](行为规范001.lean#L231) · [第 25 条 · 符合要求核对](条文补录3801.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L235) · [第 27 条 · 直接禁止行为](条文补录14803.lean#L13) · [第 28 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 30 条 · 义务](行为规范001.lean#L239) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 32 条 · 数量下限](条文补录101.lean#L68) · [第 33 条 · 义务](行为规范001.lean#L243) · [第 34 条 · 义务](行为规范001.lean#L247) · [第 35 条 · 数量上限](条文补录101.lean#L79) · [第 36 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 37 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 38 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 39 条 · 数量上限](条文补录101.lean#L93) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 41 条 · 义务](行为规范001.lean#L251) · [第 42 条 · 征求职责核对](条文补录2801.lean#L78) · [第 43 条 · 可选办理方式](条文补录3101.lean#L152) · [第 44 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 48 条 · 义务](行为规范001.lean#L255) · [第 49 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 51 条 · 同版引条前件](条文补录10201.lean#L30) · [第 52 条 · 责令事项核对](条文补录2601.lean#L12) · [第 53 条 · 何时开始施行](条文补录14201.lean#L62) |
| [威海市文登西洋参保护和发展条例](原文/威海市文登西洋参保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 并列三项任务](条文补录1101.lean#L286) · [第 5 条 · 义务](行为规范001.lean#L351) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 并列三项任务](条文补录1101.lean#L299) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 9 条 · 义务](行为规范001.lean#L355) · [第 10 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 11 条 · 并列三项任务](条文补录1101.lean#L312) · [第 12 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 13 条 · 数量下限](条文补录101.lean#L145) · [第 14 条 · 分项义务](条文补录301.lean#L134) · [第 15 条 · 会同办理](条文补录1201.lean#L91) · [第 16 条 · 支持事项](条文补录1501.lean#L250) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 19 条 · 义务](行为规范001.lean#L359) · [第 20 条 · 义务](行为规范001.lean#L363) · [第 21 条 · 义务](行为规范001.lean#L367) · [第 22 条 · 支持事项](条文补录1501.lean#L264) · [第 23 条 · 并列两项任务](条文补录1101.lean#L325) · [第 24 条 · 鼓励事项](条文补录1501.lean#L278) · [第 25 条 · 义务](行为规范001.lean#L371) · [第 26 条 · 义务](行为规范001.lean#L375) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 28 条 · 义务](行为规范001.lean#L379) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 30 条 · 并列三项任务](条文补录1101.lean#L338) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 33 条 · 义务](行为规范001.lean#L383) · [第 34 条 · 并列两项任务](条文补录1101.lean#L351) · [第 35 条 · 并列三项任务](条文补录1101.lean#L364) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 37 条 · 普遍禁止](条文补录701.lean#L40) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 39 条 · 责任转致核对](条文补录3301.lean#L96) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 41 条 · 罚款区间](数值规则.lean#L159) · [第 42 条 · 何时开始施行](条文补录001.lean#L302) |
| [威海市海岸带保护条例](原文/威海市海岸带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L138) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 并列原则核对](条文补录1401.lean#L143) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 8 条 · 加强工作](条文补录1701.lean#L116) · [第 9 条 · 主体权利行使](条文补录901.lean#L116) · [第 10 条 · 义务](行为规范001.lean#L479) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 17 条 · 必经手续要求](条文补录3501.lean#L27) · [第 18 条 · 比例下限](条文补录101.lean#L168) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 20 条 · 禁止事项明示除外核对](条文补录8601.lean#L47) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 22 条 · 义务](行为规范001.lean#L483) · [第 23 条 · 并列三项任务](条文补录1101.lean#L403) · [第 24 条 · 禁止行为](条文补录001.lean#L552) · [第 25 条 · 普遍禁止](条文补录701.lean#L79) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 27 条 · 义务](行为规范001.lean#L487) · [第 28 条 · 数量下限](条文补录101.lean#L181) · [第 29 条 · 办理程度核对](条文补录2501.lean#L143) · [第 30 条 · 前件合读与禁止行为](条文补录15301.lean#L173) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 33 条 · 分句条件义务](条文补录601.lean#L183) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 35 条 · 明示途径核对](条文补录2701.lean#L103) · [第 36 条 · 责任转致核对](条文补录3301.lean#L152) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 38 条 · 罚款上限](条文补录101.lean#L194) · [第 39 条 · 罚款区间](数值规则.lean#L211) · [第 40 条 · 罚款区间](条文补录001.lean#L571) · [第 41 条 · 术语与末尾属类同一对象核对](条文补录15001.lean#L11) · [第 42 条 · 何时开始施行](条文补录14201.lean#L107) |
| [威海市温泉资源保护条例](原文/威海市温泉资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L294) · [第 3 条 · 直接禁止行为](条文补录14803.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L169) · [第 5 条 · 加强工作](条文补录1701.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 8 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 10 条 · 规划方案核对](条文补录1401.lean#L182) · [第 11 条 · 规划方案核对](条文补录1401.lean#L195) · [第 12 条 · 分句条件义务](条文补录601.lean#L196) · [第 13 条 · 规定要求核对](条文补录1401.lean#L208) · [第 14 条 · 义务](行为规范001.lean#L501) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 17 条 · 条件禁止](条文补录401.lean#L275) · [第 18 条 · 义务](行为规范001.lean#L505) · [第 19 条 · 条件义务](条文补录401.lean#L288) · [第 20 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 22 条 · 并列两项任务](条文补录1101.lean#L416) · [第 23 条 · 组织职责核对](条文补录2801.lean#L104) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 26 条 · 周期办理](条文补录1201.lean#L169) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 29 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 31 条 · 何时开始施行](条文补录001.lean#L636) |
| [威海市生活垃圾资源化利用规定](原文/威海市生活垃圾资源化利用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L180) · [第 3 条 · 并列两项任务](条文补录1101.lean#L429) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 6 条 · 制定文件](条文补录1601.lean#L285) · [第 7 条 · 义务](行为规范001.lean#L27) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 9 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 10 条 · 并列两项任务](条文补录1101.lean#L442) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 15 条 · 并列行为核对](条文补录2301.lean#L110) · [第 16 条 · 分项义务](条文补录301.lean#L311) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 18 条 · 并列两项任务](条文补录1101.lean#L455) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 20 条 · 同版引条前件](条文补录10201.lean#L66) · [第 21 条 · 何时开始施行](条文补录14201.lean#L121) |
| [威海市节约用水条例](原文/威海市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L348) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 统筹职责核对](条文补录2801.lean#L143) · [第 7 条 · 义务](行为规范001.lean#L531) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 明确事项核对](条文补录3001.lean#L38) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 12 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 13 条 · 任一情形](条文补录001.lean#L705) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 15 条 · 义务](行为规范001.lean#L535) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 17 条 · 两项禁止](条文补录601.lean#L248) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 20 条 · 义务](行为规范001.lean#L539) · [第 21 条 · 义务](行为规范001.lean#L543) · [第 22 条 · 制定文件](条文补录1601.lean#L415) · [第 23 条 · 行动优先性核对](条文补录2501.lean#L195) · [第 24 条 · 行动优先性核对](条文补录2501.lean#L208) · [第 25 条 · 办理程度核对](条文补录2501.lean#L221) · [第 26 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 27 条 · 并列两项任务](条文补录1101.lean#L507) · [第 28 条 · 义务](行为规范001.lean#L547) · [第 29 条 · 条件义务](条文补录401.lean#L340) · [第 30 条 · 可选办理方式](条文补录3101.lean#L180) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 34 条 · 义务](行为规范001.lean#L551) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 36 条 · 并列两项任务](条文补录1101.lean#L520) · [第 37 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 38 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 39 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 40 条 · 加强工作](条文补录1701.lean#L194) · [第 41 条 · 并列两项任务](条文补录1101.lean#L533) · [第 42 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 43 条 · 并列两项任务](条文补录1101.lean#L546) · [第 44 条 · 加强工作](条文补录1701.lean#L207) · [第 45 条 · 阶段义务](条文补录501.lean#L106) · [第 46 条 · 责任转致核对](条文补录3301.lean#L222) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 48 条 · 罚款区间](数值规则.lean#L250) · [第 49 条 · 何时开始施行](条文补录001.lean#L721) |
| [威海市饮用水水源地保护条例](原文/威海市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L364) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 4 条 · 并列原则核对](条文补录1401.lean#L260) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 8 条 · 并列三项任务](条文补录1101.lean#L559) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 10 条 · 并列公开核对](条文补录2301.lean#L138) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 12 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 13 条 · 并列义务](条文补录401.lean#L353) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 15 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 17 条 · 并列义务](条文补录401.lean#L366) · [第 18 条 · 明示途径核对](条文补录2701.lean#L168) · [第 19 条 · 义务](行为规范001.lean#L34) · [第 20 条 · 义务](行为规范001.lean#L38) · [第 21 条 · 义务](行为规范001.lean#L42) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 24 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 25 条 · 加强工作](条文补录1701.lean#L220) · [第 26 条 · 并列义务](条文补录401.lean#L379) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 28 条 · 并列行为核对](条文补录2301.lean#L152) · [第 29 条 · 并列义务](条文补录401.lean#L392) · [第 30 条 · 并列三项任务](条文补录1101.lean#L572) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 32 条 · 责任转致核对](条文补录3301.lean#L236) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 34 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L11) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 36 条 · 何时开始施行](条文补录14401.lean#L28) |
