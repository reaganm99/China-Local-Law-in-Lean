# 孝感市地方性法规

[返回湖北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 604 / 604 个可计条号，其中 590 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [孝感市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc)

索引公布日 2025-12-04，施行日 2025-12-04。

> 第五十二条　向市人民代表大会或者常务委员会提出的法规案，在列入会议议程前，提案人有权撤回，但应当以书面形式提出。

[第 52 条 · 法规案撤回 · 查看 Lean 形式化](孝感市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规案撤回。向市人民代表大会或其常务委员会提出的法规案，提案人可在列入会议议程前以书面形式撤回。 -/
inductive Recipient
  | municipalCongress
  | standingCommittee
  | other

def withdrawalPermitted (recipient : Recipient)
    (byProposer alreadyOnAgenda written : Bool) : Bool :=
  match recipient with
  | .municipalCongress | .standingCommittee => byProposer && !alreadyOnAgenda && written
  | .other => false

theorem agendaEntryPrecludesWithdrawalUnderArticle
    (recipient : Recipient) (byProposer written : Bool) :
    withdrawalPermitted recipient byProposer true written = false := by
  cases recipient <;> simp [withdrawalPermitted]

example : withdrawalPermitted .standingCommittee true false true = true := by decide
example : withdrawalPermitted .municipalCongress true false false = false := by decide
```

</details>

### [孝感市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681)

索引公布日 2021-04-29，施行日 2021-04-29。

> 第十九条　建立全市统一的物业服务招投标平台，为建设单位或者业主大会选聘物业服务企业提供服务和指导。

[第 19 条 · 全市统一平台的服务对象 · 查看 Lean 形式化](孝感市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全市统一平台的服务对象。全市统一物业服务招投标平台为建设单位或业主大会选聘物业服务企业提供服务和指导。 -/
def propertyTenderPlatformRule (developer ownersAssembly selectingProvider : Bool) : Bool := (developer || ownersAssembly) && selectingProvider

theorem propertyTenderPlatform : propertyTenderPlatformRule false true true = true := by
  decide

example : propertyTenderPlatformRule true false true = true := by decide
example : propertyTenderPlatformRule false true false = false := by decide
```

</details>

> 第二十六条　物业服务企业应当按照物业服务合同约定提供相应服务，并遵守下列规定：
> （一）符合国家有关标准和技术规范；
> （二）及时向业主、物业使用人告知安全合理使用物业的注意事项；
> （三）定期听取业主、物业使用人的意见和建议，改进和完善服务；
> （四）未经本人同意或者非因法定事由，不得向其他单位和个人透露业主、物业使用人信息；
> （五）做好门卫、巡逻、车辆停放、房屋装饰装修、安防监控、消防控制值守等秩序维护和安全防范工作；
> （六）配合供水、供电、供气、通信、有线电视等专业经营单位开展服务；
> （七）配合做好社区管理、社区服务的相关工作;
> （八）执行政府依法实施的应急处置措施和其他管理措施，积极配合开展相关工作；
> （九）法律、法规规定和物业服务合同约定的其他义务。

[第 26 条 · 第三项定期听取意见及改进服务 · 查看 Lean 形式化](孝感市住宅小区物业管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项定期听取意见及改进服务。物业服务企业应定期听取业主、物业使用人的意见和建议，并改进和完善服务。 -/
def propertyFeedbackRule (regularlyListens improvesServices : Bool) : Bool := regularlyListens && improvesServices

theorem propertyFeedback : propertyFeedbackRule true false = false := by
  decide

example : propertyFeedbackRule true true = true := by decide
example : propertyFeedbackRule false true = false := by decide
```

</details>

> 第二十七条　物业服务企业可以将住宅小区内的专项服务业务委托给专业性服务企业，但不得将该区域内的全部物业服务一并委托给他人。
> 电梯、安防监控、消防等涉及人身、财产安全以及其他有特定要求的设施设备，物业服务企业应当委托专业机构进行维修、养护。

[第 27 条 · 第一款专项委托和全部服务委托的界限 · 查看 Lean 形式化](孝感市住宅小区物业管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款专项委托和全部服务委托的界限。可以将专项服务委托给专业性服务企业，不得一并委托区域内全部物业服务。 -/
def specializedPropertyDelegationRule (specializedService professionalProvider allServices : Bool) : Bool := specializedService && professionalProvider && !allServices

theorem specializedPropertyDelegation : specializedPropertyDelegationRule true true true = false := by
  decide

example : specializedPropertyDelegationRule true true false = true := by decide
example : specializedPropertyDelegationRule true false false = false := by decide
```

</details>

### [孝感市停车场建设和管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6)

索引公布日 2025-10-14，施行日 2025-10-14。

> 第十七条　停车供需矛盾突出的居住区，其周边道路具备夜间、法定节假日等时段性临时停车条件的，由城市管理执法部门会同公安机关交通管理部门设置时段性道路停车泊位，明示允许免费停放时段、停放范围、违法停放处理等内容。

[第 17 条 · 时段性道路停车 · 查看 Lean 形式化](孝感市停车场建设和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 时段性道路停车。供需矛盾突出且道路适合临时停放时应设置泊位 -/
def requiresTimedSpaces (shortage suitableRoad : Bool) : Bool :=
  shortage && suitableRoad

theorem timedSpacesRequired : requiresTimedSpaces true true = true := by decide
example : requiresTimedSpaces true false = false := by decide
example : requiresTimedSpaces false true = false := by decide
```

</details>

> 第三十条　下列车辆，应当免收机动车停车服务费：
> （一）停车时间不足三十分钟的车辆；
> （二）在市人民政府批准的免费时段和场所停放的车辆；
> （三）执行任务的军车、警车、消防车、救护车、救灾抢险车、邮递车、环卫车、市政设施维护维修车、殡葬车、救助管理车等；
> （四）根据有关法律、法规规定，应当免收停车服务费的其他车辆。

[第 30 条 · 停车服务费 · 查看 Lean 形式化](孝感市停车场建设和管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车服务费。不足三十分钟或符合其他法定免收费条件时免收 -/
def parkingFeeExempt (minutes : Nat)
    (approvedTime approvedPlace onDutyCovered otherLegalExemption : Bool) : Bool :=
  decide (minutes < 30) || (approvedTime && approvedPlace) ||
    onDutyCovered || otherLegalExemption

theorem exemptionAtThirty (time place duty other : Bool) :
    parkingFeeExempt 30 time place duty other = ((time && place) || duty || other) := rfl
example : parkingFeeExempt 29 false false false false = true := by decide
example : parkingFeeExempt 30 true false false false = false := by decide
```

</details>

### [孝感市城市综合管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c)

索引公布日 2026-08-13，施行日 2026-08-13。

> 第三十三条　建设工程施工现场管理应当符合下列要求：
> （一）施工现场应当规范设置硬质实体围挡，主要路段围挡高度不低于2.5米，一般路段围挡高度不低于1.8米；
> （二）施工现场出入口及场内通行道路应当硬化，并设置车辆冲洗设施对驶出车辆进行冲洗保洁；
> （三）拆除、爆破等工程作业，应当制定并实施防止扬尘污染的施工方案；
> （四）砂石、灰浆、土方等易产生扬尘污染的物料，应当实行密闭化运输；
> （五）裸露的场地和集中堆放的泥土、砂石、土方等，应当采取拦挡、覆盖、固化等防尘降尘措施。

[第 33 条 · 施工现场围挡高度 · 查看 Lean 形式化](孝感市城市综合管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工现场围挡高度。主要路段最低二百五十厘米，一般路段最低一百八十厘米 -/
def minimumFenceHeightCm (mainRoad : Bool) : Nat :=
  if mainRoad then 250 else 180

def meetsFenceHeight (mainRoad : Bool) (heightCm : Nat) : Prop :=
  minimumFenceHeightCm mainRoad ≤ heightCm

theorem mainRoadHeightMeetsOrdinary {heightCm : Nat} (h : meetsFenceHeight true heightCm) :
    meetsFenceHeight false heightCm :=
  Nat.le_trans (show 180 ≤ 250 by decide) h

example : meetsFenceHeight true 250 := by unfold meetsFenceHeight minimumFenceHeightCm; decide
example : ¬ meetsFenceHeight true 249 := by unfold meetsFenceHeight minimumFenceHeightCm; decide
```

</details>

> 第四十九条　城市管理主管部门行使城市管理相对集中行政处罚权、实行城市管理综合执法的具体事项范围包括：
> （一）住房城乡建设领域法律法规规章规定的行政处罚权；
> （二）生态环境保护方面社会生活噪声污染、建筑施工噪声污染、建筑施工扬尘污染、餐饮服务业油烟污染、露天烧烤污染、城市焚烧沥青塑料垃圾等烟尘和恶臭污染、露天焚烧秸秆落叶等烟尘污染、燃放烟花爆竹污染等的行政处罚权；
> （三）市场监督管理方面户外公共场所无照经营、违规设置户外广告的行政处罚权；
> （四）水务管理方面向城市河道倾倒废弃物和垃圾及违规取土、城市河道违法建筑物拆除等的行政处罚权；
> （五）食品药品监管方面户外公共场所食品销售和餐饮摊点无证经营，以及违法回收贩卖药品等的行政处罚权。
> 前款规定范围以外需要集中行使的具体行政处罚权，由市、县（市、区）人民政府按照有关规定和程序报省人民政府审批。

[第 49 条 · 集中行使范围外处罚权 · 查看 Lean 形式化](孝感市城市综合管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中行使范围外处罚权。范围外确需集中行使的事项须报省政府审批 -/
def requiresProvincialApproval (withinListedScope needsCentralization : Bool) : Bool :=
  !withinListedScope && needsCentralization

theorem outsideScopeRequiresApproval : requiresProvincialApproval false true = true := by decide
example : requiresProvincialApproval true true = false := by decide
example : requiresProvincialApproval false false = false := by decide
```

</details>

### [孝感市府澴河流域保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e)

索引公布日 2024-12-19，施行日 2025-03-01。

> 第二十五条　市、县（市、区）人民政府农业农村主管部门应当指导农业生产经营者科学合理使用农药、化肥等农业投入品，推进测土配方施肥和农作物病虫害绿色防控，推广使用有机肥和高效低毒低残留农药，开展农业废弃物回收利用和集中处理，控制农业面源污染。

[第 25 条 · 农业废弃物管理职责 · 查看 Lean 形式化](孝感市府澴河流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业废弃物管理职责。市、县（市、区）人民政府农业农村主管部门应开展农业废弃物回收利用和集中处理，控制农业面源污染。 -/
inductive Department
  | municipalAgriculture
  | countyLevelAgriculture
  | other

def wasteManagementDutiesMet
    (department : Department) (recoveryAndReuse centralizedTreatment : Bool) : Bool :=
  match department with
  | .municipalAgriculture | .countyLevelAgriculture =>
      recoveryAndReuse && centralizedTreatment
  | .other => true

theorem recoveryAloneLeavesWasteDutiesIncomplete :
    wasteManagementDutiesMet .municipalAgriculture true false = false ∧
      wasteManagementDutiesMet .countyLevelAgriculture true false = false := by
  decide

example : wasteManagementDutiesMet .countyLevelAgriculture true true = true := by decide
example : wasteManagementDutiesMet .municipalAgriculture false true = false := by decide
```

</details>

### [孝感市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7)

索引公布日 2023-12-12，施行日 2024-03-01。

> 第十条　公民应当维护公共环境卫生，遵守下列行为规范：
> （一）按照规定分类投放垃圾，不随意弃置、焚烧；
> （二）不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂等废弃物；
> （三）文明如厕，保持公共厕所卫生清洁；
> （四）不在建筑物、公共设施和地面、树木上刻画、涂写、张贴；
> （五）不在室内公共场所、公共交通工具内、禁止吸烟的室外区域等禁烟场所吸烟；
> （六）咳嗽、打喷嚏时遮掩口鼻，患有传染性呼吸道疾病外出时佩戴口罩；
> （七）不在道路、居民区和其他公共区域焚烧、抛撒丧葬祭品；
> （八）其他公共环境卫生方面的行为规范。

[第 10 条 · 第一项垃圾投放 · 查看 Lean 形式化](孝感市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项垃圾投放。应按规定分类投放垃圾，不得随意弃置或焚烧。 -/
def classifiedWasteRule (classified randomDisposal randomBurning : Bool) : Bool := classified && !randomDisposal && !randomBurning

theorem classifiedWaste : classifiedWasteRule true true false = false := by
  decide

example : classifiedWasteRule true false false = true := by decide
example : classifiedWasteRule false false false = false := by decide
```

</details>

> 第十六条　公民应当文明就医，遵守下列行为规范：
> （一）遵守医疗机构诊疗服务制度，配合医务人员开展诊疗活动；
> （二）尊重他人隐私，保持就诊距离，不影响医务人员为他人诊疗；
> （三）尊重和理解医务人员，通过合法途径处理医疗纠纷，不扰乱医疗机构正常工作秩序；
> （四）其他文明就医方面的行为规范。

[第 16 条 · 第三项合法处理纠纷和机构秩序 · 查看 Lean 形式化](孝感市文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项合法处理纠纷和机构秩序。通过合法途径处理医疗纠纷，且不得扰乱医疗机构工作秩序。 -/
def orderlyDisputeRule (lawfulChannel disruption : Bool) : Bool := lawfulChannel && !disruption

theorem orderlyDispute : orderlyDisputeRule true true = false := by
  decide

example : orderlyDisputeRule true false = true := by decide
example : orderlyDisputeRule false false = false := by decide
```

</details>

> 第十九条　提倡助人为乐、守望相助，弘扬社会正气，倡导和鼓励下列行为：
> （一）参加抢险救灾救人、依法制止违法犯罪等见义勇为行为；
> （二）无偿献血，捐献造血干细胞、人体组织（器官）、遗体等行为；
> （三）参加扶老、助残、救孤、济困、助学、赈灾、医疗救助等慈善公益、志愿服务活动；
> （四）其他弘扬社会正气的行为。

[第 19 条 · 第三项中扶老、助残、助学志愿服务 · 查看 Lean 形式化](孝感市文明行为促进条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项中扶老、助残、助学志愿服务。参加扶老、助残或助学等公益志愿服务属于本条倡导事项。 -/
def volunteeringEncouragedRule (elderCare disabilitySupport educationSupport : Bool) : Bool := elderCare || disabilitySupport || educationSupport

theorem volunteeringEncouraged : volunteeringEncouragedRule false false true = true := by
  decide

example : volunteeringEncouragedRule true false false = true := by decide
example : volunteeringEncouragedRule false false false = false := by decide
```

</details>

### [孝感市既有住宅加装电梯条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75)

索引公布日 2025-08-15，施行日 2025-11-01。

> 第六条　既有住宅加装电梯以住宅单元为单位，一户申请即可启动所在住宅单元加装电梯意愿征询工作。

[第 6 条 · 加装意愿征询 · 查看 Lean 形式化](孝感市既有住宅加装电梯条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 加装意愿征询。所在单元一户申请即可启动本单元意愿征询 -/
def canStartConsultation (applicationsInUnit : Nat) : Bool :=
  decide (1 ≤ applicationsInUnit)

theorem oneHouseholdSuffices (additional : Nat) :
    canStartConsultation (additional + 1) = true := by
  unfold canStartConsultation
  simp

example : canStartConsultation 1 = true := by decide
example : canStartConsultation 0 = false := by decide
```

</details>

> 第十条　初步审查意见认为既有住宅可以加装电梯的，加装人应当就加装电梯的配置、资金筹集、设计施工、竣工验收、使用管理、维护保养和费用分摊等相关事宜协商一致，签订书面协议。

[第 10 条 · 加装书面协议 · 查看 Lean 形式化](孝感市既有住宅加装电梯条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 加装书面协议。初步审查意见认为可以加装时要求协商一致并签订书面协议 -/
def meetsAgreementDuty (favorableReview consensus writtenAgreement : Bool) : Bool :=
  !favorableReview || (consensus && writtenAgreement)

theorem agreementAloneInsufficient (writtenAgreement : Bool) :
    meetsAgreementDuty true false writtenAgreement = false := rfl

example : meetsAgreementDuty true true true = true := by decide
example : meetsAgreementDuty true true false = false := by decide
```

</details>

### [孝感市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069)

索引公布日 2023-10-16，施行日 2024-01-01。

> 第二十一条　海绵城市设施运行维护责任人应当履行下列维护管理责任：
> （一）建立海绵城市设施维护管理制度和操作规程；
> （二）明确运行维护人员，对海绵城市设施定期巡查，及时养护和维修；
> （三）建立海绵城市设施运行维护台账，及时将相关信息接入海绵城市管理信息系统。

[第 21 条 · 设施运行维护责任 · 查看 Lean 形式化](孝感市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施运行维护责任。责任人建立制度和操作规程，明确人员并巡查、养护和维修，建立台账并及时接入信息系统。 -/
def maintenanceDutiesMet
    (managementRules operatingProcedures assignedStaff regularInspections
      timelyCare timelyRepairs maintenanceLog timelySystemEntry : Bool) : Bool :=
  managementRules && operatingProcedures && assignedStaff && regularInspections &&
    timelyCare && timelyRepairs && maintenanceLog && timelySystemEntry

theorem lateSystemEntryFailsMaintenance
    (rules procedures staff inspections care repairs log : Bool) :
    maintenanceDutiesMet rules procedures staff inspections care repairs log false = false := by
  simp [maintenanceDutiesMet]

example : maintenanceDutiesMet true true true true true true true true = true := by decide
example : maintenanceDutiesMet true true false true true true true true = false := by decide
```

</details>

> 第二十九条　建设项目的建设、设计、施工、监理和施工图审查等单位违反本条例规定的行为，按照有关规定记入本市建筑市场信用监管系统。

[第 29 条 · 建筑市场信用监管系统记入条件 · 查看 Lean 形式化](孝感市海绵城市建设管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑市场信用监管系统记入条件。建设、设计、施工、监理、施工图审查等建设项目单位的条例违规行为，按照有关规定记入本市建筑市场信用监管系统。 -/
def creditRecordingRequired
    (projectEntity ordinanceViolation relevantRecordingRulesMet : Bool) : Bool :=
  projectEntity && ordinanceViolation && relevantRecordingRulesMet

theorem noViolationPreventsCreditRecording (entity rulesMet : Bool) :
    creditRecordingRequired entity false rulesMet = false := by
  simp [creditRecordingRequired]

example : creditRecordingRequired true true true = true := by decide
example : creditRecordingRequired true true false = false := by decide
```

</details>

### [孝感市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e)

索引公布日 2021-10-20，施行日 2022-01-01。

> 第十四条　公安机关交通管理部门应当将电动自行车登记的条件、程序、示范文本和需要提供的材料等向社会公布，并可以采取设立登记代办点、推行带牌销售等方式，为办理电动自行车登记提供便利。
> 办理电动自行车登记时，应当通过发放安全驾驶宣传资料、播放安全宣传视频等方式，对驾驶人进行相关法律、法规和安全常识教育。

[第 14 条 · 电动自行车登记信息 · 查看 Lean 形式化](孝感市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车登记信息。登记条件、程序、示范文本和所需材料须向社会公布 -/
def registrationDisclosureComplete (conditions procedure templates materials : Bool) : Bool :=
  conditions && procedure && templates && materials

theorem missingTemplatesIncomplete (conditions procedure materials : Bool) :
    registrationDisclosureComplete conditions procedure false materials = false := by
  simp [registrationDisclosureComplete]

example : registrationDisclosureComplete true true true true = true := by decide
example : registrationDisclosureComplete true false true true = false := by decide
```

</details>

> 第二十七条　违反本条例第十五条第一款规定，驾驶过渡期满后不符合强制性国家标准的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处二百元罚款。

[第 27 条 · 过渡期满后的电动自行车 · 查看 Lean 形式化](孝感市电动自行车管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 过渡期满后的电动自行车。在道路上驾驶过渡期已满且不符合强制性国家标准的电动自行车，责令改正并罚款二百元 -/
def transitionViolation (onRoad expired meetsStandard : Bool) : Bool :=
  onRoad && expired && !meetsStandard

def transitionPenalty (onRoad expired meetsStandard : Bool) : Option (Bool × Nat) :=
  if transitionViolation onRoad expired meetsStandard then some (true, 200) else none

theorem transitionExpiredRoadUse (meetsStandard : Bool) :
    transitionViolation true true meetsStandard = !meetsStandard := rfl

example : transitionPenalty true true false = some (true, 200) := by decide
example : transitionPenalty true false false = none := by decide
```

</details>

### [孝感市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9)

索引公布日 2026-08-13，施行日 2026-08-13。

> 第十八条　在饮用水水源二级保护区内，除本条例第十七条禁止的行为外，还禁止下列行为：
> （一）设置排污口；
> （二）新建、改建、扩建排放污染物的建设项目；
> （三）堆放、贮存、填埋工业固体废物、生活垃圾和其他污染物；
> （四）设立装卸垃圾、粪便、油类和其他有毒有害物品的码头；
> （五）从事规模化畜禽养殖；
> （六）从事采砂、取土、采石或者其他开采活动；
> （七）使用农药或者丢弃农药、农药包装物；
> （八）修建墓地；
> （九）丢弃、掩埋动物尸体或者含病原体的其他废物；
> （十）法律、法规规定的其他禁止行为。
> 已建成的排放污染物的建设项目，由市、县（市、区）人民政府责令拆除或者关闭。

[第 18 条 · 二级保护区内已建成排污项目的处置 · 查看 Lean 形式化](孝感市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二级保护区内已建成排污项目的处置。市或县（市、区）人民政府应当责令拆除或者关闭二级保护区内已建成的排污项目。 -/
def completedPollutingProjectRule (secondaryZone completed dischargesPollutants : Bool) : Bool := secondaryZone && completed && dischargesPollutants

theorem completedPollutingProject : completedPollutingProjectRule true true true = true := by
  decide

example : completedPollutingProjectRule true true true = true := by decide
example : completedPollutingProjectRule true true false = false := by decide
```

</details>

> 第三十一条　违反本条例规定，在饮用水水源准保护区和保护区内有下列行为的，按照下列规定处理：
> （一）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者在水体清洗装贮过油类、有毒有害物品的车辆、容器的，由生态环境主管部门依照《中华人民共和国生态环境法典》的有关规定予以处罚。
> （二）违法使用农药的，由农业农村主管部门依照《农药管理条例》的有关规定予以处罚。

[第 31 条 · 两项处罚的主管部门 · 查看 Lean 形式化](孝感市饮用水水源保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两项处罚的主管部门。在准保护区或保护区内，第一项水体排放、倾倒废弃物等行为由生态环境主管部门处罚，第二项违法使用农药由农业农村主管部门处罚。 -/
inductive WaterEnforcementAgency where
  | ecologyAndEnvironment
  | agricultureAndRuralAffairs
  deriving DecidableEq

def waterEnforcementAgency (inProtectedOrBufferZone : Bool)
    (item : Nat) : Option WaterEnforcementAgency :=
  match inProtectedOrBufferZone, item with
  | true, 1 => some .ecologyAndEnvironment
  | true, 2 => some .agricultureAndRuralAffairs
  | _, _ => none

theorem agriculturalEnforcement :
    waterEnforcementAgency true 2 = some .agricultureAndRuralAffairs := by
  decide

example : waterEnforcementAgency true 1 = some .ecologyAndEnvironment := by decide
example : waterEnforcementAgency false 2 = none := by decide
```

</details>

> 第三十二条　违反本条例规定，在饮用水水源保护区内有下列行为的，按照下列规定处理：
> （一）设立装卸垃圾、粪便、油类和其他有毒有害物品的码头的，由生态环境主管部门责令停止违法行为，限期改正，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
> （二）从事规模化畜禽养殖的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。

[第 32 条 · 两项违法行为的罚款区间 · 查看 Lean 形式化](孝感市饮用水水源保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两项违法行为的罚款区间。两项的罚款金额均为十万元以上五十万元以下。 -/
def waterProtectionFineRule (amount : Nat) : Bool := decide (100000 ≤ amount ∧ amount ≤ 500000)

theorem waterProtectionFine : waterProtectionFineRule 100000 = true ∧ waterProtectionFineRule 500000 = true := by
  decide

example : waterProtectionFineRule 300000 = true := by decide
example : waterProtectionFineRule 500001 = false := by decide
```

</details>

### [孝感麻糖米酒保护和发展条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542)

索引公布日 2025-10-15，施行日 2026-01-01。

> 第八条　孝感麻糖应当以孝感糯米、孝感芝麻、白砂糖为主要原料，以大麦芽为糖化剂，经蒸煮、糖化、熬煮浓缩、揉匀、搓条、切片（块）、成型等工艺制成。
> 孝感米酒（原汁米酒、佬米酒）应当以孝感糯米为主要原料，以孝感蜂窝酒曲为主要糖化发酵剂，经浸泡、蒸煮、冷却、糖化、发酵、调配等工艺制成。

[第 8 条 · 第一款麻糖三项主要原料 · 查看 Lean 形式化](孝感麻糖米酒保护和发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款麻糖三项主要原料。主要原料包括孝感糯米、孝感芝麻和白砂糖。 -/
def missingSugarRule (xiaoganRice xiaoganSesame whiteSugar : Bool) : Bool := xiaoganRice && xiaoganSesame && whiteSugar

theorem missingSugar (rice sesame : Bool) : missingSugarRule rice sesame false = false := by
  cases rice <;> cases sesame <;> decide

example : missingSugarRule true true true = true := by decide
example : missingSugarRule true true false = false := by decide
```

</details>

> 第二十七条　经济和信息化、农业农村、文化和旅游、卫生健康、市场监督管理等部门应当加强执法协作和信息共享，发现有违反本条例规定情形的，应当依法及时作出相应处理。

[第 27 条 · 部门发现违规后的处理义务 · 查看 Lean 形式化](孝感麻糖米酒保护和发展条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门发现违规后的处理义务。相关部门发现违反条例的情形时，应当依法及时作出相应处理。 -/
def detectedViolationRule (detected handledLawfullyAndTimely : Bool) : Bool := !detected || handledLawfullyAndTimely

theorem detectedViolation : detectedViolationRule true false = false := by
  decide

example : detectedViolationRule true true = true := by decide
example : detectedViolationRule true false = false := by decide
```

</details>

> 第二十九条　有本条例第九条第二款第二项至第四项所列行为的，依照《中华人民共和国食品安全法》的规定处罚。

[第 29 条 · 第九条第二款第二至四项的处罚衔接 · 查看 Lean 形式化](孝感麻糖米酒保护和发展条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条第二款第二至四项的处罚衔接。被引用的第二至第四项适用食品安全法处罚。 -/
def foodSafetyReferralRule (item : Nat) : Bool := decide (2 ≤ item ∧ item ≤ 4)

theorem foodSafetyReferral : foodSafetyReferralRule 4 = true ∧ foodSafetyReferralRule 5 = false := by
  decide

example : foodSafetyReferralRule 3 = true := by decide
example : foodSafetyReferralRule 1 = false := by decide
```

</details>

> 第三十条　有本条例第十六条第一项、第二项所列行为的，依照《中华人民共和国商标法》的规定处罚。
> 有本条例第十六条第三项所列行为的，依照《中华人民共和国产品质量法》的规定处罚。

[第 30 条 · 第十六条三个项次的处罚依据 · 查看 Lean 形式化](孝感麻糖米酒保护和发展条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条三个项次的处罚依据。第一、二项适用商标法，第三项适用产品质量法。 -/
inductive PenaltyBasis where
  | trademarkLaw
  | productQualityLaw
  deriving DecidableEq

def penaltyBasis (item : Nat) : Option PenaltyBasis :=
  match item with
  | 1 | 2 => some .trademarkLaw
  | 3 => some .productQualityLaw
  | _ => none

theorem distinctPenaltyBasis :
    penaltyBasis 1 = penaltyBasis 2 ∧ penaltyBasis 3 = some .productQualityLaw := by
  decide

example : penaltyBasis 2 = some .trademarkLaw := by decide
example : penaltyBasis 4 = none := by decide
```

</details>

### [孝感市农村公路养护管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59)

索引公布日 2026-08-13。

> 第三十四条　本条例自2026年11月1日起施行。

[第 34 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [孝感市人民代表大会及其常务委员会立法条例](原文/孝感市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 并列两项任务](条文补录1101.lean#L13) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L20) · [第 12 条 · 并列行为核对](条文补录2301.lean#L12) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 15 条 · 报告报送要求](条文补录2401.lean#L11) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 17 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 18 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L13) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 日数余量](条文补录001.lean#L14) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 29 条 · 提前量](条文补录101.lean#L26) · [第 30 条 · 条件许可行为](条文补录901.lean#L25) · [第 31 条 · 派员职责核对](条文补录2801.lean#L26) · [第 32 条 · 主体许可行为](条文补录901.lean#L38) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 36 条 · 报告报送要求](条文补录2401.lean#L24) · [第 37 条 · 数量下限](条文补录101.lean#L38) · [第 38 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 40 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 41 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 42 条 · 组织职责核对](条文补录2801.lean#L52) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 44 条 · 过半数](条文补录101.lean#L51) · [第 45 条 · 可选决策程序](条文补录3101.lean#L40) · [第 46 条 · 日数余量](条文补录001.lean#L27) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 49 条 · 决定审批主体](条文补录2201.lean#L12) · [第 50 条 · 日数余量](条文补录001.lean#L40) · [第 51 条 · 并列行为核对](条文补录2301.lean#L26) · [52](孝感市人民代表大会及其常务委员会立法条例.lean#L11) · [第 53 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 54 条 · 数量下限](条文补录101.lean#L65) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 56 条 · 并列行为核对](条文补录2301.lean#L40) · [第 57 条 · 条件义务](条文补录401.lean#L28) · [第 58 条 · 报告报送要求](条文补录2401.lean#L37) · [第 59 条 · 条件义务](条文补录401.lean#L41) · [第 60 条 · 期限余量](数值规则.lean#L11) · [第 61 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 62 条 · 义务](行为规范001.lean#L24) · [第 63 条 · 及时办理](条文补录1201.lean#L13) · [第 64 条 · 何时开始施行](条文补录14201.lean#L14) |
| [孝感市住宅小区物业管理条例](原文/孝感市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 6 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 7 条 · 日数余量](条文补录001.lean#L53) · [第 8 条 · 分句条件义务](条文补录601.lean#L27) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 10 条 · 日数余量](条文补录001.lean#L68) · [第 11 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 12 条 · 日数余量](条文补录001.lean#L82) · [第 13 条 · 日数余量](条文补录001.lean#L97) · [第 14 条 · 可选办理方式](条文补录3101.lean#L54) · [第 15 条 · 条件义务](条文补录401.lean#L54) · [第 16 条 · 任一情形](条文补录001.lean#L111) · [第 17 条 · 比例下限](条文补录101.lean#L79) · [第 18 条 · 日数余量](条文补录001.lean#L127) · [19](孝感市住宅小区物业管理条例.lean#L11) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 21 条 · 全部条件](条文补录001.lean#L141) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 23 条 · 期限余量](数值规则.lean#L24) · [第 24 条 · 阶段义务](条文补录501.lean#L28) · [第 25 条 · 日数余量](条文补录001.lean#L161) · [26](孝感市住宅小区物业管理条例.lean#L24) · [27](孝感市住宅小区物业管理条例.lean#L46) · [第 28 条 · 义务](行为规范001.lean#L31) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 30 条 · 日数余量](条文补录001.lean#L177) · [第 31 条 · 义务与禁止](条文补录601.lean#L66) · [第 32 条 · 另有约定例外核对](条文补录8001.lean#L11) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 34 条 · 义务](行为规范001.lean#L35) · [第 35 条 · 并列三项任务](条文补录1101.lean#L26) · [第 36 条 · 分项禁止](条文补录301.lean#L30) · [第 37 条 · 规定要求核对](条文补录1401.lean#L13) · [第 38 条 · 标准规范核对](条文补录1401.lean#L26) · [第 39 条 · 义务](行为规范001.lean#L39) · [第 40 条 · 并列行为核对](条文补录2301.lean#L54) · [第 41 条 · 义务](行为规范001.lean#L43) · [第 42 条 · 条件义务](条文补录401.lean#L67) · [第 43 条 · 可选办理方式](条文补录3101.lean#L82) · [第 44 条 · 办理管理主体](条文补录2201.lean#L25) · [第 45 条 · 阶段义务](条文补录501.lean#L41) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 47 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 48 条 · 罚款区间](条文补录001.lean#L191) · [第 49 条 · 罚款区间](条文补录001.lean#L204) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 51 条 · 何时开始施行](条文补录14201.lean#L31) |
| [孝感市停车场建设和管理条例](原文/孝感市停车场建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 并列两项任务](条文补录1101.lean#L39) · [第 8 条 · 义务](行为规范001.lean#L50) · [第 9 条 · 义务](行为规范001.lean#L54) · [第 10 条 · 义务](行为规范001.lean#L58) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 13 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 14 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 15 条 · 标准规范核对](条文补录1401.lean#L39) · [第 16 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [17](孝感市停车场建设和管理条例.lean#L11) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L62) · [第 20 条 · 阶段禁止](条文补录501.lean#L54) · [第 21 条 · 条件义务](条文补录401.lean#L80) · [第 22 条 · 期限余量](数值规则.lean#L43) · [第 23 条 · 并列两项任务](条文补录1101.lean#L52) · [第 24 条 · 分项义务](条文补录301.lean#L59) · [第 25 条 · 分项义务](条文补录301.lean#L83) · [第 26 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 27 条 · 条件下的义务与禁止](条文补录601.lean#L79) · [第 28 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 29 条 · 清单禁止适用](条文补录2001.lean#L13) · [30](孝感市停车场建设和管理条例.lean#L23) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 32 条 · 限期指令核对](条文补录2601.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L217) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L230) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 37 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 38 条 · 何时开始施行](条文补录14401.lean#L14) |
| [孝感市城市综合管理条例](原文/孝感市城市综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 并列两项任务](条文补录1101.lean#L117) · [第 7 条 · 指定主体实际经办的核对](条文补录14402.lean#L27) · [第 8 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 11 条 · 层级履行核对](条文补录4701.lean#L13) · [第 12 条 · 阶段义务](条文补录501.lean#L106) · [第 13 条 · 条件义务](条文补录401.lean#L145) · [第 14 条 · 阶段义务](条文补录501.lean#L119) · [第 15 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 16 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 17 条 · 禁止行为](条文补录001.lean#L338) · [第 18 条 · 立即办理](条文补录1201.lean#L91) · [第 19 条 · 义务](行为规范001.lean#L100) · [第 20 条 · 义务](行为规范001.lean#L104) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 22 条 · 规定要求核对](条文补录1401.lean#L78) · [第 23 条 · 必经手续要求](条文补录3501.lean#L13) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 25 条 · 义务与禁止](条文补录601.lean#L183) · [第 26 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 29 条 · 层级履行核对](条文补录4701.lean#L28) · [第 30 条 · 禁止](行为规范001.lean#L108) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 32 条 · 禁止行为](条文补录001.lean#L358) · [33](孝感市城市综合管理条例.lean#L11) · [第 34 条 · 条件义务](条文补录401.lean#L158) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 36 条 · 义务](行为规范001.lean#L112) · [第 37 条 · 分项义务](条文补录301.lean#L243) · [第 38 条 · 义务](行为规范001.lean#L116) · [第 39 条 · 条件义务](条文补录401.lean#L171) · [第 40 条 · 两项禁止](条文补录601.lean#L196) · [第 41 条 · 规划方案核对](条文补录1401.lean#L91) · [第 42 条 · 鼓励事项](条文补录1501.lean#L12) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 44 条 · 条件许可行为](条文补录901.lean#L64) · [第 45 条 · 义务](行为规范001.lean#L120) · [第 46 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L10) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 48 条 · 并列四项任务](条文补录1101.lean#L130) · [49](孝感市城市综合管理条例.lean#L34) · [第 50 条 · 直接负责事项](条文补录801.lean#L71) · [第 51 条 · 条件许可行为](条文补录901.lean#L77) · [第 52 条 · 清单许可适用](条文补录2001.lean#L27) · [第 53 条 · 义务](行为规范001.lean#L124) · [第 54 条 · 期限余量](数值规则.lean#L72) · [第 55 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 56 条 · 主体许可行为](条文补录901.lean#L90) · [第 57 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 58 条 · 同版引款前件](条文补录10201.lean#L12) · [第 59 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 60 条 · 何时开始施行](条文补录14401.lean#L28) |
| [孝感市府澴河流域保护条例](原文/孝感市府澴河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 组织实施主体](条文补录2201.lean#L64) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 并列依据核对](条文补录2301.lean#L82) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 条件禁止](条文补录401.lean#L236) · [第 10 条 · 义务](行为规范001.lean#L166) · [第 11 条 · 条件义务](条文补录401.lean#L249) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 16 条 · 义务](行为规范001.lean#L170) · [第 17 条 · 义务](行为规范001.lean#L174) · [第 18 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 19 条 · 组织实施职责核对](条文补录2801.lean#L78) · [第 20 条 · 制定文件](条文补录1601.lean#L129) · [第 21 条 · 标准规范核对](条文补录1401.lean#L130) · [第 22 条 · 并列行为核对](条文补录2301.lean#L96) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 24 条 · 层级履行核对](条文补录4701.lean#L58) · [25](孝感市府澴河流域保护条例.lean#L11) · [第 26 条 · 分句条件义务](条文补录601.lean#L209) · [第 27 条 · 并列三项任务](条文补录1101.lean#L143) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 29 条 · 并列两项任务](条文补录1101.lean#L156) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 31 条 · 并列义务](条文补录401.lean#L262) · [第 32 条 · 并列四项任务](条文补录1101.lean#L169) · [第 33 条 · 组织活动](条文补录1701.lean#L38) · [第 34 条 · 并列行为核对](条文补录2301.lean#L110) · [第 35 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 36 条 · 加强工作](条文补录1701.lean#L51) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 38 条 · 义务](行为规范001.lean#L178) · [第 39 条 · 办理程度核对](条文补录2501.lean#L65) · [第 40 条 · 义务](行为规范001.lean#L182) · [第 41 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 42 条 · 及时办理](条文补录1201.lean#L117) · [第 43 条 · 义务](行为规范001.lean#L186) · [第 44 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 45 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 46 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 47 条 · 罚款区间](条文补录001.lean#L428) · [第 48 条 · 罚款区间](数值规则.lean#L104) · [第 49 条 · 罚款区间](条文补录001.lean#L441) · [第 50 条 · 分句条件义务](条文补录601.lean#L222) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 52 条 · 何时开始施行](条文补录001.lean#L454) |
| [孝感市文明行为促进条例](原文/孝感市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L261) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L278) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 结合特定情况办理](条文补录1801.lean#L77) · [第 7 条 · 义务](行为规范001.lean#L193) · [第 8 条 · 义务](行为规范001.lean#L197) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L12) · [10](孝感市文明行为促进条例.lean#L11) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L92) · [16](孝感市文明行为促进条例.lean#L32) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L63) · [19](孝感市文明行为促进条例.lean#L49) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 21 条 · 层级履行核对](条文补录4701.lean#L73) · [第 22 条 · 制定文件](条文补录1601.lean#L181) · [第 23 条 · 义务](行为规范001.lean#L201) · [第 24 条 · 义务](行为规范001.lean#L205) · [第 25 条 · 义务](行为规范001.lean#L209) · [第 26 条 · 义务](行为规范001.lean#L213) · [第 27 条 · 义务](行为规范001.lean#L217) · [第 28 条 · 鼓励事项](条文补录1501.lean#L26) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 30 条 · 并列两项任务](条文补录1101.lean#L182) · [第 31 条 · 并列义务](条文补录401.lean#L275) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 33 条 · 及时办理](条文补录1201.lean#L130) · [第 34 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 35 条 · 罚款区间](条文补录001.lean#L467) · [第 36 条 · 罚款区间](数值规则.lean#L117) · [第 37 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 39 条 · 条件许可行为](条文补录901.lean#L116) · [第 40 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 41 条 · 何时开始施行](条文补录001.lean#L482) |
| [孝感市既有住宅加装电梯条例](原文/孝感市既有住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [6](孝感市既有住宅加装电梯条例.lean#L11) · [第 7 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 8 条 · 可选行为记录](条文补录9901.lean#L31) · [第 9 条 · 工作日数余量](条文补录001.lean#L495) · [10](孝感市既有住宅加装电梯条例.lean#L27) · [第 11 条 · 按项核对可选方式](条文补录9301.lean#L80) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 13 条 · 数量下限](条文补录101.lean#L120) · [第 14 条 · 并列两项任务](条文补录1101.lean#L195) · [第 15 条 · 工作日数余量](条文补录001.lean#L509) · [第 16 条 · 规定要求核对](条文补录1401.lean#L156) · [第 17 条 · 并列两项任务](条文补录1101.lean#L208) · [第 18 条 · 条件禁止](条文补录401.lean#L288) · [第 19 条 · 分句条件禁止](条文补录601.lean#L235) · [第 20 条 · 期限余量](数值规则.lean#L130) · [第 21 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 22 条 · 并列三项任务](条文补录1101.lean#L221) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 24 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 27 条 · 并列三项任务](条文补录1101.lean#L234) · [第 28 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 30 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 31 条 · 何时开始施行](条文补录001.lean#L523) |
| [孝感市海绵城市建设管理条例](原文/孝感市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L299) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 层级履行核对](条文补录4701.lean#L88) · [第 7 条 · 层级履行核对](条文补录4701.lean#L103) · [第 8 条 · 义务](行为规范001.lean#L224) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 11 条 · 义务](行为规范001.lean#L228) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 14 条 · 清单义务适用](条文补录2001.lean#L55) · [第 15 条 · 义务](行为规范001.lean#L232) · [第 16 条 · 义务](行为规范001.lean#L236) · [第 17 条 · 义务](行为规范001.lean#L240) · [第 18 条 · 条件禁止](条文补录401.lean#L301) · [第 19 条 · 义务](行为规范001.lean#L244) · [第 20 条 · 及时办理](条文补录1201.lean#L143) · [21](孝感市海绵城市建设管理条例.lean#L11) · [第 22 条 · 普遍禁止](条文补录701.lean#L27) · [第 23 条 · 禁止](行为规范001.lean#L248) · [第 24 条 · 权利行使逐份记录核对](条文补录9101.lean#L30) · [第 25 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 26 条 · 并列三项任务](条文补录1101.lean#L247) · [第 27 条 · 义务](行为规范001.lean#L252) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L207) · [29](孝感市海绵城市建设管理条例.lean#L33) · [第 30 条 · 已有规定转致核对](条文补录3301.lean#L138) · [第 31 条 · 罚款区间](条文补录001.lean#L536) · [第 32 条 · 罚款区间](数值规则.lean#L143) · [第 33 条 · 罚款区间](条文补录001.lean#L549) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 35 条 · 何时开始施行](条文补录001.lean#L562) |
| [孝感市电动自行车管理条例](原文/孝感市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L316) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 6 条 · 逐项履行和适用性核对](条文补录7901.lean#L48) · [第 7 条 · 标准规范核对](条文补录1401.lean#L169) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 9 条 · 分项禁止](条文补录301.lean#L333) · [第 10 条 · 鼓励事项](条文补录1501.lean#L40) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 期限余量](数值规则.lean#L156) · [第 13 条 · 分句条件义务](条文补录601.lean#L261) · [14](孝感市电动自行车管理条例.lean#L11) · [第 15 条 · 可选行为记录](条文补录9901.lean#L50) · [第 16 条 · 加强工作](条文补录1701.lean#L64) · [第 17 条 · 两项禁止](条文补录601.lean#L274) · [第 18 条 · 年满周岁](条文补录101.lean#L131) · [第 19 条 · 分项义务](条文补录301.lean#L353) · [第 20 条 · 鼓励事项](条文补录1501.lean#L54) · [第 21 条 · 分句条件义务](条文补录601.lean#L287) · [第 22 条 · 义务](行为规范001.lean#L259) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 24 条 · 决定审批主体](条文补录2201.lean#L77) · [第 25 条 · 处罚转致核对](条文补录3301.lean#L152) · [第 26 条 · 罚款区间](条文补录001.lean#L575) · [27](孝感市电动自行车管理条例.lean#L27) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 32 条 · 何时开始施行](条文补录001.lean#L589) |
| [孝感市饮用水水源保护条例](原文/孝感市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L376) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 并列两项任务](条文补录1101.lean#L260) · [第 7 条 · 义务](行为规范001.lean#L266) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 层级履行核对](条文补录4701.lean#L118) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 12 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 14 条 · 普遍禁止](条文补录701.lean#L66) · [第 15 条 · 会同职责核对](条文补录2801.lean#L130) · [第 16 条 · 规定要求核对](条文补录1401.lean#L195) · [第 17 条 · 分项禁止](条文补录301.lean#L393) · [18](孝感市饮用水水源保护条例.lean#L11) · [第 19 条 · 分项禁止](条文补录301.lean#L417) · [第 20 条 · 分项义务](条文补录301.lean#L438) · [第 21 条 · 并列两项任务](条文补录1101.lean#L273) · [第 22 条 · 义务](行为规范001.lean#L270) · [第 23 条 · 并列两项任务](条文补录1101.lean#L286) · [第 24 条 · 并列两项任务](条文补录1101.lean#L299) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 26 条 · 并列行为核对](条文补录2301.lean#L124) · [第 27 条 · 分句条件义务](条文补录601.lean#L300) · [第 28 条 · 层级履行核对](条文补录4701.lean#L133) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L166) · [第 30 条 · 罚款区间](条文补录001.lean#L602) · [31](孝感市饮用水水源保护条例.lean#L35) · [32](孝感市饮用水水源保护条例.lean#L61) · [第 33 条 · 罚款区间](数值规则.lean#L170) · [第 34 条 · 罚款区间](条文补录001.lean#L615) · [第 35 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 36 条 · 何时开始施行](条文补录14201.lean#L73) |
| [孝感麻糖米酒保护和发展条例](原文/孝感麻糖米酒保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 4 条 · 职责分工事项](条文补录801.lean#L176) · [第 5 条 · 义务](行为规范001.lean#L277) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 7 条 · 办理程度核对](条文补录2501.lean#L104) · [8](孝感麻糖米酒保护和发展条例.lean#L11) · [第 9 条 · 禁止行为](条文补录001.lean#L628) · [第 10 条 · 义务](行为规范001.lean#L281) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 12 条 · 义务](行为规范001.lean#L285) · [第 13 条 · 会同办理](条文补录1201.lean#L156) · [第 14 条 · 义务](行为规范001.lean#L289) · [第 15 条 · 社会公开](条文补录1201.lean#L169) · [第 16 条 · 禁止行为](条文补录001.lean#L647) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 18 条 · 义务](行为规范001.lean#L293) · [第 19 条 · 义务](行为规范001.lean#L297) · [第 20 条 · 义务](行为规范001.lean#L301) · [第 21 条 · 义务](行为规范001.lean#L305) · [第 22 条 · 并列两项任务](条文补录1101.lean#L312) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 24 条 · 义务](行为规范001.lean#L309) · [第 25 条 · 义务](行为规范001.lean#L313) · [第 26 条 · 义务](行为规范001.lean#L317) · [27](孝感麻糖米酒保护和发展条例.lean#L25) · [第 28 条 · 已有规定转致核对](条文补录3301.lean#L180) · [29](孝感麻糖米酒保护和发展条例.lean#L38) · [30](孝感麻糖米酒保护和发展条例.lean#L51) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 32 条 · 何时开始施行](条文补录001.lean#L664) |
| [孝感市农村公路养护管理条例](原文/孝感市农村公路养护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L106) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 并列两项任务](条文补录1101.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 开展活动](条文补录1701.lean#L25) · [第 7 条 · 同句分段核对义务与权利](条文补录13001.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 并列义务](条文补录401.lean#L93) · [第 10 条 · 并列义务](条文补录401.lean#L106) · [第 11 条 · 组织实施主体](条文补录2201.lean#L38) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 13 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 14 条 · 条件许可行为](条文补录901.lean#L51) · [第 15 条 · 分句条件义务](条文补录601.lean#L92) · [第 16 条 · 阶段义务](条文补录501.lean#L67) · [第 17 条 · 分句条件义务](条文补录601.lean#L105) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 20 条 · 并列三项任务](条文补录1101.lean#L78) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 22 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 23 条 · 并列两项任务](条文补录1101.lean#L91) · [第 24 条 · 分句条件义务](条文补录601.lean#L118) · [第 25 条 · 及时办理](条文补录1201.lean#L39) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 28 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 30 条 · 并列行为核对](条文补录2301.lean#L68) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 32 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L39) · [34](施行日期.lean#L1) |
| [孝感市城乡规划条例](原文/孝感市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L123) · [第 3 条 · 编制文件](条文补录1601.lean#L38) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 及时办理](条文补录1201.lean#L52) · [第 6 条 · 义务](行为规范001.lean#L69) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L73) · [第 10 条 · 标准规范核对](条文补录1401.lean#L65) · [第 11 条 · 同句分段核对禁止与义务](条文补录13001.lean#L30) · [第 12 条 · 义务](行为规范001.lean#L77) · [第 13 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 17 条 · 义务](行为规范001.lean#L81) · [第 18 条 · 阶段义务](条文补录501.lean#L93) · [第 19 条 · 数量下限](条文补录101.lean#L94) · [第 20 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 21 条 · 分项义务](条文补录301.lean#L141) · [第 22 条 · 分项义务](条文补录301.lean#L161) · [第 23 条 · 列举情形之一](条文补录301.lean#L181) · [第 24 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 25 条 · 分项义务](条文补录301.lean#L201) · [第 26 条 · 期限余量](数值规则.lean#L58) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 29 条 · 禁止](行为规范001.lean#L85) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 31 条 · 日数余量](条文补录001.lean#L243) · [第 32 条 · 分项义务](条文补录301.lean#L221) · [第 33 条 · 日数余量](条文补录001.lean#L257) · [第 34 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 35 条 · 分句条件义务](条文补录601.lean#L131) · [第 36 条 · 条件禁止](条文补录401.lean#L119) · [第 37 条 · 逐项履行和适用性核对](条文补录7901.lean#L32) · [第 38 条 · 及时办理](条文补录1201.lean#L65) · [第 39 条 · 明确事项核对](条文补录3001.lean#L12) · [第 40 条 · 两项禁止](条文补录601.lean#L144) · [第 41 条 · 制定编制主体](条文补录2201.lean#L51) · [第 42 条 · 条件义务](条文补录401.lean#L132) · [第 43 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 44 条 · 条件下的两项禁止](条文补录601.lean#L157) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 46 条 · 日数余量](条文补录001.lean#L274) · [第 47 条 · 日数余量](条文补录001.lean#L292) · [第 48 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 50 条 · 义务](行为规范001.lean#L89) · [第 51 条 · 并列三项任务](条文补录1101.lean#L104) · [第 52 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 53 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 54 条 · 义务](行为规范001.lean#L93) · [第 55 条 · 法律法规转致](条文补录1001.lean#L52) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 57 条 · 倍数罚款](条文补录101.lean#L106) · [第 58 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 59 条 · 分句条件义务](条文补录601.lean#L170) · [第 60 条 · 日数余量](条文补录001.lean#L311) · [第 61 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 62 条 · 罚款区间](条文补录001.lean#L325) · [第 63 条 · 责令事项核对](条文补录2601.lean#L26) · [第 64 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 65 条 · 何时开始施行](条文补录14201.lean#L45) |
| [孝感市城市绿化条例](原文/孝感市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 规划方案核对](条文补录1401.lean#L104) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 主体许可行为](条文补录901.lean#L103) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [第 8 条 · 会同职责核对](条文补录2801.lean#L65) · [第 9 条 · 义务](行为规范001.lean#L131) · [第 10 条 · 禁止](行为规范001.lean#L135) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 12 条 · 清单义务适用](条文补录2001.lean#L41) · [第 13 条 · 条件禁止](条文补录401.lean#L184) · [第 14 条 · 阶段义务](条文补录501.lean#L132) · [第 15 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 16 条 · 禁止](行为规范001.lean#L139) · [第 17 条 · 禁止](行为规范001.lean#L143) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 19 条 · 条件义务](条文补录401.lean#L197) · [第 20 条 · 条件义务](条文补录401.lean#L210) · [第 21 条 · 禁止](行为规范001.lean#L147) · [第 22 条 · 条件义务](条文补录401.lean#L223) · [第 23 条 · 日数余量](条文补录001.lean#L374) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 26 条 · 禁止行为](条文补录001.lean#L387) · [第 27 条 · 义务](行为规范001.lean#L151) · [第 28 条 · 义务](行为规范001.lean#L155) · [第 29 条 · 义务](行为规范001.lean#L159) · [第 30 条 · 期限余量](数值规则.lean#L85) · [第 31 条 · 罚款区间](条文补录001.lean#L409) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 33 条 · 何时开始施行](条文补录14201.lean#L59) |
