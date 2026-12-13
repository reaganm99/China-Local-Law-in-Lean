# 扬州市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 27 件**　共归档 27 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,175 / 1,175 个可计条号，其中 1,148 条涉及具体规则，另有 27 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [扬州古城保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22)

索引公布日 2016-12-10。

> 第六条　广陵区人民政府、邗江区人民政府和蜀冈-瘦西湖风景名胜区管理委员会，负责本区域的扬州古城保护工作。

[第 6 条 · 古城保护属地职责 · 查看 Lean 形式化](扬州古城保护条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城保护属地职责。广陵区政府、邗江区政府和景区管委会分别负责本区域的扬州古城保护。 -/
inductive ProtectionAuthority where
  | guanglingGovernment | hanjiangGovernment | scenicAreaCommittee | other

inductive ProtectionArea where
  | guangling | hanjiang | scenicArea | other

def oldCityProtectionResponsibility (authority : ProtectionAuthority)
    (area : ProtectionArea) : Bool :=
  match authority, area with
  | .guanglingGovernment, .guangling => true
  | .hanjiangGovernment, .hanjiang => true
  | .scenicAreaCommittee, .scenicArea => true
  | _, _ => false

theorem scenicCommitteeResponsibleWithinArea :
    oldCityProtectionResponsibility .scenicAreaCommittee .scenicArea = true := rfl

example : oldCityProtectionResponsibility .hanjiangGovernment .hanjiang = true := rfl
example : oldCityProtectionResponsibility .guanglingGovernment .hanjiang = false := rfl
```

</details>

> 第十八条　依法批准的规划，应当严格实施，不得擅自修改。确需修改的，规划的组织编制机关应当向原审批机关报告，经同意后方可修改。修改后的规划，应当按照原审批程序报送审批。

[第 18 条 · 依法批准的扬州古城保护规划的实施和修改 · 查看 Lean 形式化](扬州古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法批准的扬州古城保护规划的实施和修改。严格实施依法批准的规划。确需修改时，组织编制机关先向原审批机关报告并取得同意。修改后的规划按原审批程序报送审批 -/
def approvedPlanCompliant
    (implemented modified necessary reported consentedBefore resubmitted : Prop) : Prop :=
  implemented ∧ (modified → necessary ∧ reported ∧ consentedBefore ∧ resubmitted)

theorem modifiedPlan_requires_original_approval_procedure
    {implemented modified necessary reported consentedBefore resubmitted : Prop}
    (h : approvedPlanCompliant implemented modified necessary reported consentedBefore resubmitted)
    (hModified : modified) : necessary ∧ reported ∧ consentedBefore ∧ resubmitted :=
  h.2 hModified

example : approvedPlanCompliant True False False False False False :=
  ⟨trivial, False.elim⟩

example : ¬ approvedPlanCompliant True True True True True False := by
  intro h
  exact (modifiedPlan_requires_original_approval_procedure h trivial).2.2.2
```

</details>

> 第三十三条　扬州古城街巷道路因公共基础设施建设需要挖掘的，建设单位应当提出开挖和修复方案，经相关部门批准后方可实施。
> 扬州古城内的供水、排水、燃气、电力、通讯等地下管网和有线电视等线网设施新建、改造应当与道路改造统一规划、同步实施、入地埋设。入地埋设确有困难的，架空线路及其附属设施应当规范有序。

[第 33 条 · 扬州古城街巷道路因公共基础设施建设需要挖掘的审批 · 查看 Lean 形式化](扬州古城保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬州古城街巷道路因公共基础设施建设需要挖掘的审批。建设单位应提出开挖和修复方案，取得相关部门批准之后方可实施 -/
def roadExcavationCompliant
    (publicInfrastructure requiresExcavation excavationPlan restorationPlan priorApproval started : Prop) :
    Prop :=
  (publicInfrastructure ∧ requiresExcavation → excavationPlan ∧ restorationPlan) ∧
  (publicInfrastructure ∧ requiresExcavation ∧ started → priorApproval)

theorem roadExcavation_requires_both_plans_and_prior_approval
    {publicInfrastructure requiresExcavation excavationPlan restorationPlan priorApproval started : Prop}
    (h : roadExcavationCompliant publicInfrastructure requiresExcavation excavationPlan
      restorationPlan priorApproval started)
    (hApplicable : publicInfrastructure ∧ requiresExcavation) (hStarted : started) :
    excavationPlan ∧ restorationPlan ∧ priorApproval :=
  ⟨(h.1 hApplicable).1, (h.1 hApplicable).2, h.2 ⟨hApplicable.1, hApplicable.2, hStarted⟩⟩

example : roadExcavationCompliant True True True True False False :=
  ⟨fun _ => ⟨trivial, trivial⟩, fun h => h.2.2⟩

example : ¬ roadExcavationCompliant True True True False True True := by
  intro h
  exact (roadExcavation_requires_both_plans_and_prior_approval h ⟨trivial, trivial⟩ trivial).2.1
```

</details>

### [扬州市产业科创促进条例](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a)

索引公布日 2024-01-24，施行日 2024-03-01。

> 第三十条　市、县（市、区）人民政府应当建立健全产业科创资源共享机制，为产业科创活动提供大型科学仪器设施、科技文献、科学数据等开放共享和增值服务。发挥科技创新券在科技资源共享中的促进、引导作用。
> 利用财政性资金购置、建设的科技资源，除有保密要求和特殊规定外，资源管理单位应当在保证自身使用需求的前提下，面向社会开放共享。鼓励以社会资金购置、建设的科技资源向社会开放共享。

[第 30 条 · 第二款第一句，财政性资金购建科技资源的社会开放共享 · 查看 Lean 形式化](扬州市产业科创促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款第一句，财政性资金购建科技资源的社会开放共享。财政购建的科技资源在满足单位自身使用需求且无保密要求或特殊规定时，资源管理单位承担面向社会开放共享义务 -/
def fiscalSharingRequired (fiscalFunding ownNeedsMet confidential specialRule : Bool) : Bool :=
  fiscalFunding && ownNeedsMet && !confidential && !specialRule

theorem fiscalSharingExceptions (fiscalFunding ownNeedsMet : Bool) :
    fiscalSharingRequired fiscalFunding ownNeedsMet true false = false ∧
    fiscalSharingRequired fiscalFunding ownNeedsMet false true = false := by
  cases fiscalFunding <;> cases ownNeedsMet <;> decide

example : fiscalSharingRequired true true false false = true := by decide
example : fiscalSharingRequired true false false false = false := by decide
```

</details>

> 第三十五条　市、县（市、区）人民政府科学技术、财政等行政主管部门应当对科技计划项目申报、评审、立项、执行和验收进行监督，加强对财政性科技资金统筹，健全科技计划项目信用和经费管理机制，强化项目绩效评价，提高资金配置效率和使用效益。资金管理和使用情况应当接受审计、财政等行政主管部门的监督检查。
> 监察、财政、审计、科技等主管部门加强监察监督、财会监督、审计监督与日常监督的贯通协调，实行监督检查信息共享、结果互认。

[第 35 条 · 第一款第一句，科技计划项目监督的环节范围 · 查看 Lean 形式化](扬州市产业科创促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第一句，科技计划项目监督的环节范围。市、县（市、区）人民政府科学技术、财政等行政主管部门对申报、评审、立项、执行、验收实施监督 -/
def projectOversightComplete (application review approval execution acceptance : Bool) : Bool :=
  application && review && approval && execution && acceptance

theorem acceptanceNeededForProjectOversight (acceptance : Bool) :
    projectOversightComplete true true true true acceptance = acceptance := by
  rfl

example : projectOversightComplete true true true true true = true := by decide
example : projectOversightComplete true false true true true = false := by decide
```

</details>

### [扬州市产教融合促进条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e)

索引公布日 2026-01-28，施行日 2026-05-01。

> 第九条　教育、人力资源和社会保障部门应当按照各自职责，建立专业与产业需求匹配制度，把产教融合成效作为评价职业学校办学质量的重要内容。
> 支持职业学校围绕本市主导产业集群、新兴产业链条布局和行业发展、民生领域，加强高水平专业（群）和特色专业（群）建设，培养技术技能人才。
> 支持职业学校在核定的专业设置数、专业大类范围内按照规定自主设置、调整专业。

[第 9 条 · 职业学校自主设置、调整专业 · 查看 Lean 形式化](扬州市产教融合促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业学校自主设置、调整专业。须符合核定的专业设置数与专业大类范围，并按照规定办理 -/
def supportedMajorChange (proposedCount approvedCount : Nat) (withinCategory followsRules : Bool) : Bool :=
  decide (proposedCount ≤ approvedCount) && withinCategory && followsRules

theorem outsideApprovedCategoryBlocksSupport (proposedCount approvedCount : Nat) (followsRules : Bool) :
    supportedMajorChange proposedCount approvedCount false followsRules = false := by
  simp [supportedMajorChange]

example : supportedMajorChange 6 6 true true = true := by decide
example : supportedMajorChange 7 6 true true = false := by decide
example : supportedMajorChange 5 6 true false = false := by decide
```

</details>

> 第十六条　教育、人力资源和社会保障部门应当支持、指导职业学校、行业组织、公共就业服务机构、实习实训基地和企业等主体开展职业技能培训。
> 职业学校应当坚持职业教育与职业培训并重，强化社会培训服务职能。

[第 16 条 · 职业学校的职业培训职能 · 查看 Lean 形式化](扬州市产教融合促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业学校的职业培训职能。职业学校应坚持职业教育与职业培训并重，并强化社会培训服务职能 -/
def schoolTrainingRequirements (equalEmphasis strengthensSocialService : Bool) : Bool :=
  equalEmphasis && strengthensSocialService

theorem missingSocialTrainingFails (equalEmphasis : Bool) :
    schoolTrainingRequirements equalEmphasis false = false := by
  simp [schoolTrainingRequirements]

example : schoolTrainingRequirements true true = true := by decide
example : schoolTrainingRequirements false true = false := by decide
```

</details>

### [扬州市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8)

索引公布日 2024-12-12，施行日 2025-03-01。

> 第九条　规范招商引资行为，积极构建高水平招商引资新模式，建设公开透明的咨询对接平台，打造“投资好地方”招商引资品牌。

[第 9 条 · 招商引资建设职责 · 查看 Lean 形式化](扬州市优化营商环境条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招商引资建设职责。本条要求规范招商行为、构建招商新模式、建设公开透明的咨询对接平台及打造指定品牌。 -/
def investmentPromotionDutiesMet (regulatedConduct newModel consultationPlatform
    publicPlatform transparentPlatform designatedBrand : Bool) : Bool :=
  regulatedConduct && newModel && consultationPlatform && publicPlatform &&
    transparentPlatform && designatedBrand

theorem investmentPlatformMustBeTransparent :
    investmentPromotionDutiesMet true true true true false true = false := rfl

example : investmentPromotionDutiesMet true true true true true true = true := rfl
example : investmentPromotionDutiesMet true true true true true false = false := rfl
```

</details>

> 第二十条　市、县（市、区）人民政府和有关部门应当建立完善惠企政策直达机制，动态梳理、及时公布、精准推送各类惠企政策。
> 优化惠企政策兑现流程，符合条件的企业免予申报、直接享受惠企政策；确需企业提出申请的惠企政策，应当合理设置并公开申请条件，简化申报手续，实现一次申报、全程网办、快速兑现。

[第 20 条 · 第二十条第二款 · 查看 Lean 形式化](扬州市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条第二款。区分惠企政策免申报兑现与依申请办理，对后者核对申请条件公开及办理流程。 -/
def enterprisePolicyDelivery (eligible applicationRequired conditionReasonable conditionPublished
    simplified singleFiling onlineThroughout promptPayment : Bool) : Bool :=
  if applicationRequired then
    conditionReasonable && conditionPublished && simplified && singleFiling &&
      onlineThroughout && promptPayment
  else eligible

theorem enterprisePolicyDeliveryCases (eligible reasonable published simplified single online prompt : Bool) :
    enterprisePolicyDelivery eligible false reasonable published simplified single online prompt = eligible ∧
    enterprisePolicyDelivery eligible true reasonable false simplified single online prompt = false := by
  simp [enterprisePolicyDelivery]

example : enterprisePolicyDelivery true false false false false false false false = true := by decide
example : enterprisePolicyDelivery true true true true true true false true = false := by decide
```

</details>

> 第二十九条　政务服务事项应当按照国家和省有关规定纳入一体化政务服务平台办理，实行“一网通办”，法律、法规另有规定的除外。
> 有多个办理渠道的政务服务事项，市场主体有权自主选择，除法律、法规另有规定外，不得限定办理渠道。
> 推动“高效办成一件事”，编制事项办理标准化工作规程和办事指南，线下设置综合受理窗口，线上依托政务服务平台设置网上办事入口。

[第 29 条 · 第二十九条第二款 · 查看 Lean 形式化](扬州市优化营商环境条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十九条第二款。核对多渠道政务服务中限定办理渠道的禁止范围。 -/
def channelRestrictionViolatesRule (channels : Nat) (statutoryException restrictsChoice : Bool) : Bool :=
  decide (2 ≤ channels) && !statutoryException && restrictsChoice

theorem channelRestrictionRequiresException (channels : Nat) (multiple : 2 ≤ channels) :
    channelRestrictionViolatesRule channels false true = true ∧
    channelRestrictionViolatesRule channels true true = false := by
  simp [channelRestrictionViolatesRule, multiple]

example : channelRestrictionViolatesRule 2 false true = true := by decide
example : channelRestrictionViolatesRule 3 true true = false := by decide
```

</details>

### [扬州市住宅小区电动自行车充电安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a)

索引公布日 2024-08-06，施行日 2024-10-01。

> 第九条　机关、团体、企业、事业等单位按照标准设置电动自行车充电设施，为职工提供充电便利。

[第 9 条 · 单位为职工提供充电便利 · 查看 Lean 形式化](扬州市住宅小区电动自行车充电安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位为职工提供充电便利。对单位设置充电设施的标准及服务对象作合取检查 -/
def employeeCharging (meetsStandard servesEmployees : Bool) : Bool :=
  meetsStandard && servesEmployees

theorem employeeChargingFromBoth (standard employees : Bool)
    (hs : standard = true) (he : employees = true) :
    employeeCharging standard employees = true := by
  simp [employeeCharging, hs, he]

example : employeeCharging true true = true := by decide
example : employeeCharging false true = false := by decide
example : employeeCharging true false = false := by decide
```

</details>

> 第十一条　扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈—瘦西湖风景名胜区管理委员会等各类功能区管理机构按照其职责，做好管理区域内的住宅小区电动自行车充电安全相关工作。
> 电动摩托车、电动三轮车的充电行为及其监督管理，参照本规定执行。
> 居住人员集中的集体宿舍、公寓等场所的电动自行车充电行为及其监督管理，参照本规定执行。

[第 11 条 · 第二、三款，充电行为参照执行 · 查看 Lean 形式化](扬州市住宅小区电动自行车充电安全管理规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款，充电行为参照执行。电动摩托车、电动三轮车以及人员集中居住场所的电动自行车进入参照范围 -/
inductive ChargingVehicle where
  | electricMotorcycle | electricTricycle | electricBicycle | other

def appliesByReference (vehicle : ChargingVehicle) (concentratedResidence : Bool) : Bool :=
  match vehicle with
  | .electricMotorcycle | .electricTricycle => true
  | .electricBicycle => concentratedResidence
  | .other => false

theorem motorcycleReferenceIndependentOfVenue (venue : Bool) :
    appliesByReference .electricMotorcycle venue = true := rfl

example : appliesByReference .electricBicycle true = true := by decide
example : appliesByReference .electricBicycle false = false := by decide
```

</details>

### [扬州市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a)

索引公布日 2025-10-13，施行日 2025-10-13。

> 第六条　房屋所有权人为业主。
> 业主应当依照法律、法规和管理规约行使权利，履行义务。
> 业主对建筑物专有部分享有所有权，对专有部分以外的共有部分享有共有和共同管理的权利；业主行使权利不得危及建筑物的安全，不得损害其他业主的合法权益。
> 业主对建筑物专有部分以外的共有部分，享有权利，承担义务；不得以放弃权利为由不履行义务。

[第 6 条 · 业主共有部分义务及行使权利的边界 · 查看 Lean 形式化](扬州市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主共有部分义务及行使权利的边界。行使权利不得危及建筑物安全或损害其他业主合法权益，放弃共有权利不能免除义务 -/
def compliesWithOwnerLimits (endangersBuilding harmsOtherOwners _waivesRights fulfillsCommonDuties : Bool) : Bool :=
  !endangersBuilding && !harmsOtherOwners && fulfillsCommonDuties

theorem waiver_preserves_common_duties (danger harm duties : Bool)
    (h : compliesWithOwnerLimits danger harm true duties = true) : duties = true := by
  cases duties <;> simp_all [compliesWithOwnerLimits]

example : compliesWithOwnerLimits false false true true = true := by decide
example : compliesWithOwnerLimits false false true false = false := by decide
example : compliesWithOwnerLimits true false false true = false := by decide
```

</details>

> 第六十四条　违反本条例第三十六条第一款规定，给他人造成损害的，依法承担民事责任；违反行政管理规定的，由县级以上地方人民政府住房与城乡建设、城市管理、公安、生态环境、消防救援等有关行政机关按照各自职责依法查处。

[第 64 条 · 第三十六条第一款违法损害与行政查处 · 查看 Lean 形式化](扬州市住宅物业管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十六条第一款违法损害与行政查处。违反第三十六条第一款并造成损害触发民事责任；违反行政管理规定触发按职责依法查处 -/
def article64Consequences (violatesArticle36 causesHarm violatesAdministrativeRules : Bool) : Bool × Bool :=
  (violatesArticle36 && causesHarm, violatesAdministrativeRules)

theorem civil_and_administrative_consequences (violatesArticle36 causesHarm : Bool) :
    article64Consequences violatesArticle36 causesHarm true = (true, true) ↔
      violatesArticle36 = true ∧ causesHarm = true := by
  cases violatesArticle36 <;> cases causesHarm <;> decide

example : article64Consequences true true true = (true, true) := by decide
example : article64Consequences true false true = (false, true) := by decide
example : article64Consequences true true false = (true, false) := by decide
```

</details>

### [扬州市住宅电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c)

索引公布日 2024-01-24，施行日 2024-05-01。

> 第二条　本市行政区域内住宅电梯的选型配置、制造安装、使用管理、维护保养、检验、检测、应急处置与监督管理等活动，适用本条例。
> 本条例所称住宅电梯（以下简称电梯），是指住宅楼（含商住楼内的住宅）安装使用的公用电梯。
> 单一家庭自用电梯的安全管理不适用本条例，但是改作公共使用的，按照本条例执行。

[第 2 条 · 住宅电梯适用范围 · 查看 Lean 形式化](扬州市住宅电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅电梯适用范围。以本市行政区域内的相关活动为前提，纳入住宅楼公用电梯及已改作公共使用的单一家庭自用电梯。 -/
inductive ResidentialElevatorKind where
  | sharedInResidentialBuilding
  | singleHousehold (convertedToShared : Bool)
  | other

def regulationApplies (withinCity coveredActivity : Bool)
    (kind : ResidentialElevatorKind) : Bool :=
  withinCity && coveredActivity &&
    (match kind with
     | .sharedInResidentialBuilding => true
     | .singleHousehold converted => converted
     | .other => false)

theorem converted_home_elevator_coverage (withinCity coveredActivity converted : Bool) :
    regulationApplies withinCity coveredActivity (.singleHousehold converted) = true ↔
      withinCity = true ∧ coveredActivity = true ∧ converted = true := by
  cases withinCity <;> cases coveredActivity <;> cases converted <;> decide

example : regulationApplies true true (.singleHousehold true) = true := by decide
example : regulationApplies true true (.singleHousehold false) = false := by decide
```

</details>

> 第十四条　电梯的安装、改造、修理，应当由电梯制造单位或者其委托的依法取得相应许可的单位进行。原电梯制造单位已经注销或者不再具有相应资质的，由依法取得相应许可的单位进行改造、修理。
> 依照前款规定接受委托的单位，不得转委托或者变相转委托安装、改造、修理业务。

[第 14 条 · 安装、改造、修理单位资格 · 查看 Lean 形式化](扬州市住宅电梯安全管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安装、改造、修理单位资格。将原制造单位注销或不再具备相应资质时的相应许可例外限于改造、修理，并排除受托单位转委托或变相转委托。 -/
inductive ElevatorWork where
  | installation
  | modification
  | repair
  deriving DecidableEq

def authorizedElevatorWork (work : ElevatorWork)
    (manufacturerPerforming commissioned licensed manufacturerUnavailable
      redelegated : Bool) : Bool :=
  !redelegated &&
    (manufacturerPerforming || (licensed &&
      (commissioned || (manufacturerUnavailable && decide (work ≠ .installation)))))

theorem manufacturer_exception_excludes_installation :
    authorizedElevatorWork .installation false false true true false = false ∧
    authorizedElevatorWork .modification false false true true false = true ∧
    authorizedElevatorWork .repair false false true true false = true := by
  decide

example : authorizedElevatorWork .installation false true true false false = true := by decide
example : authorizedElevatorWork .installation false true true false true = false := by decide
```

</details>

> 第十八条　业主是住宅电梯的所有权人，依法承担电梯安全运行的相应义务。

[第 18 条 · 产权主体的运行义务 · 查看 Lean 形式化](扬州市住宅电梯安全管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产权主体的运行义务。作为住宅电梯所有权人的业主依法承担相应安全运行义务 -/
def residentialElevatorOwnerDuty (propertyOwner elevatorServesResidentialProperty : Bool) : Bool :=
  propertyOwner && elevatorServesResidentialProperty

theorem residentialElevatorOwnerDutyBoundary :
    residentialElevatorOwnerDuty true true = true ∧ residentialElevatorOwnerDuty true false = false := by decide

example : residentialElevatorOwnerDuty true true = true := by decide
example : residentialElevatorOwnerDuty true false = false := by decide
```

</details>

### [扬州市儿童友好城市建设促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08)

索引公布日 2025-01-28，施行日 2025-03-01。

> 第三条　儿童友好城市建设应当坚持儿童优先、普惠共享、开放包容的理念，坚持政府主导、属地管理、部门协同、多元参与的工作原则。

[第 3 条 · 儿童友好城市建设的工作原则 · 查看 Lean 形式化](扬州市儿童友好城市建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 儿童友好城市建设的工作原则。形式化政府主导、属地管理、部门协同和多元参与四项工作原则 -/
def workingPrinciples (governmentLed territorialManagement departmentalCoordination broadParticipation : Bool) : Prop :=
  governmentLed = true ∧ territorialManagement = true ∧
    departmentalCoordination = true ∧ broadParticipation = true

theorem requiredCoordinationAndParticipation
    (governmentLed territorialManagement departmentalCoordination broadParticipation : Bool)
    (h : workingPrinciples governmentLed territorialManagement departmentalCoordination broadParticipation) :
    departmentalCoordination = true ∧ broadParticipation = true :=
  h.2.2

example : workingPrinciples true true true true := by
  unfold workingPrinciples
  decide

example : ¬ workingPrinciples true true true false := by
  unfold workingPrinciples
  decide
```

</details>

> 第四条　处理涉及儿童的事项，应当坚持最有利于儿童的原则，并且符合下列要求：
> （一）给予儿童特殊、优先保护；
> （二）尊重儿童人格尊严；
> （三）保护儿童隐私权和个人信息；
> （四）适应儿童身心健康发展的规律和特点；
> （五）听取儿童的意见；
> （六）保护与教育相结合。

[第 4 条 · 处理涉及儿童的事项 · 查看 Lean 形式化](扬州市儿童友好城市建设促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理涉及儿童的事项。落实最有利于儿童原则，同时满足条文列出的六项要求 -/
def childMatterRequirements (bestInterests priorityProtection dignity privacy development hearing educationAndProtection : Bool) : Prop :=
  bestInterests = true ∧ priorityProtection = true ∧ dignity = true ∧
    privacy = true ∧ development = true ∧ hearing = true ∧ educationAndProtection = true

theorem privacyDoesNotReplaceHearing
    (bestInterests priorityProtection dignity privacy development educationAndProtection : Bool) :
    ¬ childMatterRequirements bestInterests priorityProtection dignity privacy development false educationAndProtection := by
  intro h
  cases h.2.2.2.2.2.1

example : childMatterRequirements true true true true true true true := by
  unfold childMatterRequirements
  decide

example : ¬ childMatterRequirements true true true true true false true := by
  unfold childMatterRequirements
  decide
```

</details>

### [扬州市公园条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第二条　公园是指具备良好绿化环境和较完善设施，向公众开放的，以休憩、健身、游览、娱乐为主要功能的公共场所，包括开放式管理公园和封闭式管理公园。

[第 2 条 · 公园定义 · 查看 Lean 形式化](扬州市公园条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园定义。良好绿化、较完善设施、向公众开放和主要功能共同限定公共场所，两种管理方式均纳入。 -/
inductive ParkManagement where
  | openPark | enclosed

def parkQualifies (publicPlace goodGreening adequateFacilities publicAccess
    recreation fitness sightseeing entertainment : Bool) (_management : ParkManagement) : Bool :=
  publicPlace && goodGreening && adequateFacilities && publicAccess &&
    (recreation || fitness || sightseeing || entertainment)

theorem qualifyingParkUnderEitherManagement (management : ParkManagement) :
    parkQualifies true true true true false true false false management = true := rfl

example : parkQualifies true true true true false false true false .enclosed = true := rfl
example : parkQualifies true true true false true false false false .openPark = false := rfl
```

</details>

> 第十七条　社区公园照明和亮化设施的建设、维护，纳入市政路灯系统统一管理。

[第 17 条 · 社区公园照明设施管理 · 查看 Lean 形式化](扬州市公园条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区公园照明设施管理。社区公园照明和亮化设施的建设、维护纳入市政路灯系统。 -/
inductive LightingFacility where
  | illumination | decorative | other

inductive FacilityWork where
  | construction | maintenance | other

def municipalStreetlightManagement (communityPark : Bool)
    (facility : LightingFacility) (work : FacilityWork) : Bool :=
  communityPark && (match facility with
    | .illumination | .decorative => true
    | .other => false) && (match work with
    | .construction | .maintenance => true
    | .other => false)

theorem communityParkLightingWorkCovered :
    municipalStreetlightManagement true .illumination .construction = true ∧
    municipalStreetlightManagement true .decorative .maintenance = true := ⟨rfl, rfl⟩

example : municipalStreetlightManagement true .decorative .construction = true := rfl
example : municipalStreetlightManagement false .illumination .maintenance = false := rfl
```

</details>

> 第三十五条　综合公园和有条件的社区公园应当配套建设健身步道、健身区、儿童户外活动场所，设置老年人休憩区、母婴室。

[第 35 条 · 综合公园和有条件社区公园的配套设施 · 查看 Lean 形式化](扬州市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合公园和有条件社区公园的配套设施。综合公园和有条件的社区公园均需配齐健身步道、健身区、儿童户外活动场所、老年人休憩区和母婴室。 -/
def article35Complies (generalPark communityPark hasConditions fitnessTrail fitnessArea
    outdoorChildrenArea seniorRestArea nursingRoom : Bool) : Bool :=
  !(generalPark || (communityPark && hasConditions)) ||
    (fitnessTrail && fitnessArea && outdoorChildrenArea && seniorRestArea && nursingRoom)

theorem article35CommunityParkNursingRoom (nursingRoom : Bool) :
    article35Complies false true true true true true true nursingRoom = nursingRoom := by rfl

example : article35Complies true false false true true true true true = true := by decide
example : article35Complies false true true true true true true false = false := by decide
example : article35Complies false true false false false false false false = true := by decide
```

</details>

> 第三十九条　公园管护单位可以禁止携带犬类等动物进入公园，残疾人需要携带导盲犬、扶助犬的除外。
> 禁止携带犬类等动物进入的公园，应当在公园入口处等显著位置设置禁止标志。未禁止的，动物携带者应当遵守公园管理规定，自行管理好动物，备好处置袋并及时清除动物的排泄物。

[第 39 条 · 公园动物禁入及辅助犬例外 · 查看 Lean 形式化](扬州市公园条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园动物禁入及辅助犬例外。公园管护单位可以实施动物禁入，残疾人需要携带导盲犬、扶助犬的除外。 -/
inductive Article39Animal where
  | guideDog
  | assistanceDog
  | other

def article39CanEnter (animalBan disabledPerson needsAnimal : Bool)
    (animal : Article39Animal) : Bool :=
  !animalBan || (disabledPerson && needsAnimal &&
    match animal with
    | .guideDog | .assistanceDog => true
    | .other => false)

theorem article39AssistanceDogException :
    article39CanEnter true true true .guideDog = true ∧
    article39CanEnter true true true .assistanceDog = true := by decide

example : article39CanEnter true true true .assistanceDog = true := by decide
example : article39CanEnter true true true .other = false := by decide
example : article39CanEnter true true false .guideDog = false := by decide
```

</details>

### [扬州市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738)

索引公布日 2023-08-10，施行日 2023-08-10。

> 第七条　本市推进农贸市场禁止家畜家禽活体交易工作，鼓励建设畜禽集中屠宰加工场所。

[第 7 条 · 市场管理政策 · 查看 Lean 形式化](扬州市农贸市场管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场管理政策。本市推进农贸市场禁止家畜家禽活体交易工作，并鼓励建设集中屠宰加工场所。 -/
inductive MarketPolicySubject where
  | prohibitLiveLivestockAndPoultryTrade | buildCentralizedProcessingSites | other

inductive MarketPolicyMeasure where
  | advance | encourage
deriving DecidableEq

def marketPolicyMeasure (subject : MarketPolicySubject) : Option MarketPolicyMeasure :=
  match subject with
  | .prohibitLiveLivestockAndPoultryTrade => some .advance
  | .buildCentralizedProcessingSites => some .encourage
  | .other => none

theorem marketPoliciesUseDistinctMeasures :
    marketPolicyMeasure .prohibitLiveLivestockAndPoultryTrade = some .advance ∧
    marketPolicyMeasure .buildCentralizedProcessingSites = some .encourage := ⟨rfl, rfl⟩

example : marketPolicyMeasure .buildCentralizedProcessingSites = some .encourage := rfl
example : marketPolicyMeasure .other ≠ some .advance := by decide
```

</details>

> 第十条　农贸市场开办者应当设置适当的经营区域，用于本地农民临时销售自产食用农产品。

[第 10 条 · 农贸市场开办者为本地农民设置经营区域 · 查看 Lean 形式化](扬州市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场开办者为本地农民设置经营区域。设置适当经营区域，供本地农民临时销售自产食用农产品。 -/
def designatedMarketAreaMeetsDuty
    (appropriate forLocalFarmers forTemporarySales forSelfProducedEdibleProducts : Bool) :
    Bool :=
  appropriate && forLocalFarmers && forTemporarySales && forSelfProducedEdibleProducts

theorem market_area_must_serve_temporary_sales
    (appropriate forLocalFarmers forSelfProducedEdibleProducts : Bool) :
    designatedMarketAreaMeetsDuty appropriate forLocalFarmers false
      forSelfProducedEdibleProducts = false := by
  cases appropriate <;> cases forLocalFarmers <;> rfl

example : designatedMarketAreaMeetsDuty true true true true = true := rfl
example : designatedMarketAreaMeetsDuty true true true false = false := rfl
```

</details>

> 第十二条　农贸市场开办者应当按照下列要求，履行公共安全责任：
> （一）按照标准配置消防设施、器材，设置消防安全标志，并保持完好有效；
> （二）确定消防安全管理人，组织实施消防安全管理工作；
> （三）做好农贸市场建筑物、构筑物、特种设备等安全管理工作；
> （四）定期进行生产安全事故隐患排查治理，如实记录事故隐患排查治理情况，向从业人员通报并在农贸市场内公布；
> （五）制定生产安全事故应急救援预案，定期组织开展应急培训和应急演练，保障应急疏散通道畅通；
> （六）按照规定安装符合技术标准的视频安防监控设施，并确保正常运行；
> （七）法律、法规规定的其他公共安全责任。

[第 12 条 · 市场开办者公共安全行政职责 · 查看 Lean 形式化](扬州市农贸市场管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场开办者公共安全行政职责。建模管理人确定，以及事故隐患排查治理情况的如实记录、通报和公布。 -/
def hasFireSafetyManager (marketOrganizer managerDesignated : Bool) : Bool :=
  marketOrganizer && managerDesignated

def hazardInformationDutiesMet (marketOrganizer accurateRecord workerNotice
    marketPublication : Bool) : Bool :=
  marketOrganizer && accurateRecord && workerNotice && marketPublication

theorem workerNoticeDoesNotCompleteDisclosure :
    hazardInformationDutiesMet true true true false = false := rfl

example : hazardInformationDutiesMet true true true true = true := rfl
example : hasFireSafetyManager true false = false := rfl
```

</details>

> 第十三条　农贸市场开办者应当按照下列要求，履行市容和环境卫生、传染病和动植物疫病预防控制责任：
> （一）落实市容环境卫生责任人的有关规定，及时清扫场地，保持场内整洁有序；
> （二）设置符合标准的垃圾分类收集容器，开展垃圾分类宣传，指导、督促场内经营者分类投放垃圾，按照要求对垃圾进行分类和处理；
> （三）对超出店（摊）范围经营、乱泼乱倒、乱搭乱建等损害市容环境卫生的行为予以劝阻、制止；
> （四）设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作，确保市场内病媒生物密度控制在国家规定的范围内；
> （五）按照要求落实预防、控制和消除传染病发生与流行的相关措施；
> （六）法律、法规规定的其他市容和环境卫生、疫病预防控制责任。

[第 13 条 · 市场开办者市容环卫职责 · 查看 Lean 形式化](扬州市农贸市场管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场开办者市容环卫职责。建模前三项的清扫、垃圾分类管理以及对损害市容环境卫生行为的劝阻和制止。 -/
def sanitationDutiesMet (marketOrganizer sanitationRulesMet timelyCleaning orderlyMarket
    compliantBins classificationPromotion vendorGuidance vendorSupervision
    compliantSorting compliantDisposal harmfulConduct discouraged stopped : Bool) : Bool :=
  marketOrganizer && sanitationRulesMet && timelyCleaning && orderlyMarket &&
    compliantBins && classificationPromotion && vendorGuidance && vendorSupervision &&
    compliantSorting && compliantDisposal && (!harmfulConduct || (discouraged && stopped))

theorem misconductRequiresDiscouragementAndIntervention :
    sanitationDutiesMet true true true true true true true true true true true true false =
      false := rfl

example :
    sanitationDutiesMet true true true true true true true true true true false false false =
      true := rfl
example :
    sanitationDutiesMet true true true true false true true true true true true true true =
      false := rfl
```

</details>

> 第十六条　在农贸市场内临时销售自产食用农产品的农民，应当服从农贸市场管理，保证食用农产品质量安全，遵守市场经营秩序。

[第 16 条 · 在农贸市场内临时销售自产食用农产品的农民 · 查看 Lean 形式化](扬州市农贸市场管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在农贸市场内临时销售自产食用农产品的农民。须服从市场管理，保证食用农产品质量安全，并遵守市场经营秩序。 -/
def temporarySellerMeetsDuties (followsMarketManagement ensuresFoodSafety keepsOrder : Bool) :
    Bool :=
  followsMarketManagement && ensuresFoodSafety && keepsOrder

theorem temporary_seller_requires_food_quality_safety (ensuresFoodSafety : Bool) :
    temporarySellerMeetsDuties true ensuresFoodSafety true = ensuresFoodSafety := by
  cases ensuresFoodSafety <;> rfl

example : temporarySellerMeetsDuties true true true = true := rfl
example : temporarySellerMeetsDuties true false true = false := rfl
```

</details>

### [扬州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a)

索引公布日 2024-04-07，施行日 2024-04-15。

> 第三十八条　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将法规草案及其说明、必要的参阅资料发给常务委员会组成人员。
> 常务委员会组成人员应当听取人民群众的意见和建议，参加统一组织的调研等活动，认真研究法规草案，做好审议发言准备。
> 常务委员会会议审议地方性法规案时，应当安排必要的时间，保证常务委员会组成人员充分发表意见。

[第 38 条 · 第三十八条第一款，列入常委会会议议程的法规案材料发送 · 查看 Lean 形式化](扬州市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十八条第一款，列入常委会会议议程的法规案材料发送。除特殊情况外，应至少提前七日向常委会组成人员发送法规草案、说明及必要参阅资料。 -/
def circulationComplies
    (onAgenda specialCircumstances allRequiredMaterialsSent : Bool) (daysBeforeMeeting : Nat) : Prop :=
  onAgenda = true → specialCircumstances = false →
    allRequiredMaterialsSent = true ∧ 7 ≤ daysBeforeMeeting

theorem sixDaysIsTooLate :
    ¬ circulationComplies true false true 6 := by
  unfold circulationComplies
  decide

example : circulationComplies true false true 7 := by unfold circulationComplies; decide
example : ¬ circulationComplies true false false 8 := by unfold circulationComplies; decide
example : circulationComplies true true false 6 := by unfold circulationComplies; decide
```

</details>

> 第五十二条　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该地方性法规案的审议即行终止。

[第 52 条 · 第五十二条，常委会会议法规案的撤回与审议终止 · 查看 Lean 形式化](扬州市制定地方性法规条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五十二条，常委会会议法规案的撤回与审议终止。列入议程的法规案在交付表决前由提案人要求撤回，经说明理由、主任会议同意并向常委会报告后，审议即行终止。 -/
def withdrawalTerminatesDeliberation
    (onAgenda beforeSubmissionToVote sponsorRequestsWithdrawal reasonExplained
      directorsMeetingAgrees reportedToStandingCommittee : Bool) : Bool :=
  onAgenda && beforeSubmissionToVote && sponsorRequestsWithdrawal && reasonExplained &&
    directorsMeetingAgrees && reportedToStandingCommittee

theorem approvalNecessaryForTermination (onAgenda beforeSubmissionToVote
    sponsorRequestsWithdrawal reasonExplained reportedToStandingCommittee : Bool) :
    withdrawalTerminatesDeliberation onAgenda beforeSubmissionToVote
      sponsorRequestsWithdrawal reasonExplained false reportedToStandingCommittee = false := by
  simp [withdrawalTerminatesDeliberation]

example : withdrawalTerminatesDeliberation true true true true true true = true := rfl
example : withdrawalTerminatesDeliberation true true true true true false = false := rfl
example : withdrawalTerminatesDeliberation true false true true true true = false := rfl
```

</details>

### [扬州市城市书房条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202210/t20221010_1191660.shtml)

2022年8月30日通过，2022年9月29日江苏省人大常委会批准。

> 第二十六条　城市书房应当按照公示的开放时间免费开放。城市书房内人员数量达到额定人数时，应当采取合理的限流措施。
> 城市书房因故变更开放时间、暂停部分服务或者暂停开放的，应当经市、县（市）文化行政主管部门同意，并提前向社会公告。

[第 26 条 · 第二款 · 查看 Lean 形式化](扬州市城市书房条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
structure Change where
  hours : Bool
  someServices : Bool
  closed : Bool

def affected (c : Change) : Prop :=
  c.hours = true ∨ c.someServices = true ∨ c.closed = true

def meets (c : Change) (consent notice : Bool) : Prop :=
  affected c → consent = true ∧ notice = true

theorem change_iff (c : Change) (consent notice : Bool) (h : affected c) :
    ¬ meets c consent notice ↔ consent = false ∨ notice = false := by
  cases consent <;> cases notice <;> simp [meets, h]

example : ¬ meets ⟨false, true, false⟩ true false := by
  simp [meets, affected]
example : ¬ meets ⟨true, false, false⟩ false true := by
  simp [meets, affected]
example : meets ⟨false, false, true⟩ true true := by
  simp [meets]
```

</details>

### [扬州市大运河文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0)

索引公布日 2023-04-12，施行日 2023-06-22。

> 第十五条　大运河文化遗产保护实行专家咨询制度，具体办法由市文化广电和旅游（文物）部门制定，报市人民政府批准后实施。
> 编制和调整保护名录，开展建设项目遗产影响评估，以及决定涉及大运河文化遗产的其他重要事项，应当征求专家意见。

[第 15 条 · 第二款专家咨询事项 · 查看 Lean 形式化](扬州市大运河文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款专家咨询事项。编制或调整保护名录、建设项目遗产影响评估、其他涉及大运河文化遗产的重要决定均须征求专家意见。 -/
def expertOpinionRequired
    (listsPreparedOrRevised heritageAssessment otherImportantDecision : Bool) : Bool :=
  listsPreparedOrRevised || heritageAssessment || otherImportantDecision

theorem assessment_requires_expert_opinion (listsPreparedOrRevised otherImportantDecision : Bool) :
    expertOpinionRequired listsPreparedOrRevised true otherImportantDecision = true := by
  cases listsPreparedOrRevised <;> cases otherImportantDecision <;> decide

example : expertOpinionRequired false false true = true := by decide
example : expertOpinionRequired false false false = false := by decide
```

</details>

> 第二十三条　市、县（市、区）人民政府应当统筹推进大运河非物质文化遗产保护，设立文化生态保护区，对非物质文化遗产资源丰富和代表性项目集中、形式和内涵完整、自然生态和人文环境较好的大运河沿线村镇、街区或者特定区域实行整体保护。

[第 23 条 · 大运河沿线区域整体保护 · 查看 Lean 形式化](扬州市大运河文化遗产保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大运河沿线区域整体保护。沿线村镇、街区或特定区域须同时具备资源丰富、代表性项目集中、形式和内涵完整以及自然生态和人文环境较好的条件。 -/
def wholeAreaProtectionRequired
    (qualifyingCanalArea abundantResources concentratedProjects
      intactFormAndContent favorableNaturalAndHumanEnvironment : Bool) : Bool :=
  qualifyingCanalArea && abundantResources && concentratedProjects &&
    intactFormAndContent && favorableNaturalAndHumanEnvironment

theorem whole_area_protection_requires_representative_project_concentration
    (qualifyingCanalArea abundantResources intactFormAndContent favorableEnvironment : Bool) :
    wholeAreaProtectionRequired qualifyingCanalArea abundantResources false
      intactFormAndContent favorableEnvironment = false := by
  simp [wholeAreaProtectionRequired]

example : wholeAreaProtectionRequired true true true true true = true := by decide
example : wholeAreaProtectionRequired true true true true false = false := by decide
```

</details>

### [扬州市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f)

索引公布日 2021-06-08，施行日 2021-09-01。

> 第二十五条　新建住宅区的社区养老服务用房等设施应当与住宅项目同步规划、同步建设、同步验收、同步交付使用。土地出让合同中约定产权属于乡镇人民政府、街道办事处的，竣工验收后移交给设施所在地的乡镇人民政府、街道办事处，并依法办理不动产权属登记。

[第 25 条 · 新建住宅区社区养老设施的进度要求 · 查看 Lean 形式化](扬州市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建住宅区社区养老设施的进度要求。社区养老服务用房等设施与住宅项目同步规划、建设、验收和交付使用 -/
def communityFacilitySynchronized (planning construction acceptance delivery : Bool) : Bool :=
  planning && construction && acceptance && delivery

theorem asynchronousDeliveryFails (planning construction acceptance : Bool) :
    communityFacilitySynchronized planning construction acceptance false = false := by
  simp [communityFacilitySynchronized]

example : communityFacilitySynchronized true true true true = true := by decide
example : communityFacilitySynchronized true true true false = false := by decide
```

</details>

> 第三十一条　社会福利彩票公益金的百分之六十以上应当用于支持发展养老服务。

[第 31 条 · 社会福利彩票公益金用于养老服务的比例 · 查看 Lean 形式化](扬州市居家养老服务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会福利彩票公益金用于养老服务的比例。用于支持发展养老服务的金额至少占社会福利彩票公益金的百分之六十，金额按同一最小单位计 -/
def elderlyServiceAllocationMeetsThreshold (allocated total : Nat) : Prop :=
  3 * total ≤ 5 * allocated

theorem threeFifthsMeetsAllocationThreshold (unit : Nat) :
    elderlyServiceAllocationMeetsThreshold (3 * unit) (5 * unit) := by
  unfold elderlyServiceAllocationMeetsThreshold
  rw [← Nat.mul_assoc, ← Nat.mul_assoc]
  exact Nat.le_refl _

example : elderlyServiceAllocationMeetsThreshold 60 100 := by
  unfold elderlyServiceAllocationMeetsThreshold
  decide

example : ¬ elderlyServiceAllocationMeetsThreshold 59 100 := by
  unfold elderlyServiceAllocationMeetsThreshold
  decide
```

</details>

### [扬州市市区停车场建设和管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2)

索引公布日 2023-08-10，施行日 2023-08-10。

> 第九条　市自然资源和规划主管部门会同市公安机关、住房和城乡建设、城市管理、交通运输等主管部门，根据国土空间规划和交通发展需要组织编制停车场专项规划，经市人民政府批准后公布实施。
> 经批准的停车场专项规划，应当纳入国土空间控制性详细规划，任何单位和个人不得擅自变更。确需变更的，应当依照原审批程序报批，但不得减少停车泊位总量。

[第 9 条 · 经批准的停车场专项规划变更 · 查看 Lean 形式化](扬州市市区停车场建设和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准的停车场专项规划变更。规划确需变更时应依原审批程序报批并维持停车泊位总量。 -/
def planChangeMeetsRequirements (necessary reportedThroughOriginalProcedure : Bool)
    (beforeSpaces afterSpaces : Nat) : Prop :=
  necessary = true ∧ reportedThroughOriginalProcedure = true ∧ beforeSpaces ≤ afterSpaces

theorem fewerSpacesPrecludePlanChange (beforeSpaces afterSpaces : Nat)
    (decreased : afterSpaces < beforeSpaces) :
    ¬ planChangeMeetsRequirements true true beforeSpaces afterSpaces := by
  intro meetsRequirements
  exact (Nat.not_le_of_lt decreased) meetsRequirements.2.2

example : planChangeMeetsRequirements true true 80 80 := by
  unfold planChangeMeetsRequirements
  decide

example : ¬ planChangeMeetsRequirements true false 80 100 := by
  unfold planChangeMeetsRequirements
  decide
```

</details>

> 第十九条　老旧住宅区等停车供需矛盾突出区域，区人民政府、市功能区管理委员会应当结合住宅区停车需求等因素制定片区停车综合改善方案。
> 规划改造老旧住宅区，可以利用住宅区以及周边存量土地建设停车场，但应当征得土地所有权人或者使用权人同意且不得违反规划要求。

[第 19 条 · 利用存量土地改造老旧住宅区停车设施 · 查看 Lean 形式化](扬州市市区停车场建设和管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用存量土地改造老旧住宅区停车设施。利用住宅区或周边存量土地建设停车场须征得土地所有权人或者使用权人同意，并满足规划要求。 -/
def mayBuildOnExistingLand (ownerConsent useRightHolderConsent planningCompliant : Bool) : Bool :=
  (ownerConsent || useRightHolderConsent) && planningCompliant

theorem consentDoesNotOverridePlanningRequirements (ownerConsent useRightHolderConsent : Bool) :
    mayBuildOnExistingLand ownerConsent useRightHolderConsent false = false := by
  cases ownerConsent <;> cases useRightHolderConsent <;> decide

example : mayBuildOnExistingLand false true true = true := by decide
example : mayBuildOnExistingLand false false true = false := by decide
```

</details>

### [扬州市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十一条　工程施工单位应当承担扬尘污染防治直接责任，采取下列防治措施：
> （一）制定具体的施工扬尘污染防治实施方案。从事房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等施工单位，报负有扬尘污染防治监督管理职责的主管部门备案；
> （二）根据施工扬尘污染防治实施方案，落实扬尘污染防治措施；
> （三）扬尘污染防治费用专款专用，不得挪作他用；
> （四）在施工工地出入口等显著位置公示扬尘污染防治措施、负责人、监督管理部门等信息。

[第 11 条 · 第一项备案要求 · 查看 Lean 形式化](扬州市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项备案要求。已知从事所列施工类别之一即触发施工扬尘污染防治实施方案备案要求 -/
def listedPlanFilingRequired (building municipalInfrastructure riverWork demolition : Bool) : Bool :=
  building || municipalInfrastructure || riverWork || demolition

theorem river_work_requires_plan_filing (building municipalInfrastructure demolition : Bool) :
    listedPlanFilingRequired building municipalInfrastructure true demolition = true := by
  simp [listedPlanFilingRequired]

example : listedPlanFilingRequired false false true false = true := by decide
example : listedPlanFilingRequired false false false false = false := by decide
```

</details>

> 第三十八条　企业事业单位和其他生产经营者违反本条例规定，未对建筑施工或者贮存易产生扬尘的物料采取有效措施防治扬尘污染，受到罚款处罚，被责令改正的，依法作出处罚决定的行政机关应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。

[第 38 条 · 按日连续处罚条件 · 查看 Lean 形式化](扬州市扬尘污染防治条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按日连续处罚条件。对条文所指生产经营者，经罚款并责令改正后，继续违法、拒不改正、拒绝复查或阻挠复查任一情形触发按日连续处罚的适用条件 -/
def dailyFineEligible (qualifyingDustViolation fined orderedToCorrect continued refusedCorrection
    refusedInspection obstructedInspection : Bool) : Bool :=
  qualifyingDustViolation && fined && orderedToCorrect &&
    (continued || refusedCorrection || refusedInspection || obstructedInspection)

theorem daily_fine_requires_correction_order
    (violation fined continued refusedCorrection refusedInspection obstructedInspection : Bool) :
    dailyFineEligible violation fined false continued refusedCorrection
      refusedInspection obstructedInspection = false := by
  simp [dailyFineEligible]

example : dailyFineEligible true true true false false false true = true := by decide
example : dailyFineEligible true true true false false false false = false := by decide
```

</details>

### [扬州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb)

索引公布日 2023-06-12，施行日 2023-06-12。

> 第十九条　公民应当文明经营，自觉遵守下列规范：
> （一）诚实守信，履行法定和约定义务；
> （二）不设定不公平、不合理的交易条件，不强制交易；
> （三）不作虚假或者引人误解的宣传；
> （四）不销售假冒伪劣商品，不侵害消费者合法权益；
> （五）不违反规定摆摊设点、出店经营，保持门前整洁卫生；
> （六）不采用发出高噪声的方法招揽顾客。

[第 19 条 · 文明经营规范中交易条件、交易方式和宣传的要求 · 查看 Lean 形式化](扬州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明经营规范中交易条件、交易方式和宣传的要求。不得设定不公平或不合理的交易条件，不得强制交易，不得作虚假或引人误解的宣传。 -/
def compliesWithTradingAndPromotionRules (unfairTerms unreasonableTerms forcedTransaction
    falsePromotion misleadingPromotion : Bool) : Bool :=
  !(unfairTerms || unreasonableTerms || forcedTransaction || falsePromotion || misleadingPromotion)

theorem misleadingPromotionViolatesCivilBusinessRules :
    compliesWithTradingAndPromotionRules false false false false true = false := by
  decide

example : compliesWithTradingAndPromotionRules false false false false false = true := by decide
example : compliesWithTradingAndPromotionRules false true false false false = false := by decide
```

</details>

> 第四十一条　违反本条例规定受到行政处罚，拒不履行处罚决定的，作出处罚决定的行政执法部门除依法进行处理外，应当将处罚决定作为当事人个人信用信息予以记录。

[第 41 条 · 行政处罚决定的个人信用信息记录 · 查看 Lean 形式化](扬州市文明行为促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚决定的个人信用信息记录。违反本条例受到行政处罚且拒不履行处罚决定的，作出处罚决定的行政执法部门应当按规定记录该决定。 -/
def creditRecordingRequired (violatesThisRegulation receivedAdministrativePenalty
    refusesToComplyWithDecision : Bool) : Bool :=
  violatesThisRegulation && receivedAdministrativePenalty && refusesToComplyWithDecision

theorem noRefusalDoesNotTriggerCreditRecording :
    creditRecordingRequired true true false = false := by
  decide

example : creditRecordingRequired true true true = true := by decide
example : creditRecordingRequired false true true = false := by decide
```

</details>

### [扬州市旅游促进条例](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e)

索引公布日 2020-11-27，施行日 2021-01-01。

> 第三十一条　市、县（市、区）人民政府应当组织制定、实施旅游国际化行动计划，与境外城市建立旅游协作机制。
> 旅游经营者应当在显著位置设置规范的公共信息图形符号。公共信息图形符号有文字说明的，除中文外，还应当标注英文以及本地主要客源国文字。
> 推进扬州泰州机场增开国际航线，扩大入境旅游客源规模。

[第 31 条 · 第二款有文字说明的公共信息图形符号 · 查看 Lean 形式化](扬州市旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款有文字说明的公共信息图形符号。有文字说明时，须同时标注中文、英文以及本地主要客源国文字 -/
def symbolTextComplies (hasText chinese english mainVisitorLanguages : Bool) : Bool :=
  !hasText || (chinese && english && mainVisitorLanguages)

theorem mainVisitorLanguagesRequired (chinese english : Bool) :
    symbolTextComplies true chinese english false = false := by
  simp [symbolTextComplies]

example : symbolTextComplies true true true true = true := by decide
example : symbolTextComplies true true false true = false := by decide
example : symbolTextComplies false false false false = true := by decide
```

</details>

> 第四十六条　行业协会、俱乐部、车友会、教育培训机构以及其他召集旅游者的单位和个人，未取得旅行社业务经营许可的，不得从事旅行社经营业务。

[第 46 条 · 召集旅游者的单位和个人从事旅行社经营业务 · 查看 Lean 形式化](扬州市旅游促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 召集旅游者的单位和个人从事旅行社经营业务。条文所列行业协会等及其他召集旅游者的单位和个人从事旅行社经营业务须取得旅行社业务经营许可 -/
def violatesTravelBusinessRestriction (covered operates licensed : Bool) : Bool :=
  covered && operates && !licensed

theorem coveredOrganizerNeedsLicense (licensed : Bool) :
    violatesTravelBusinessRestriction true true licensed = false ↔ licensed = true := by
  cases licensed <;> decide

example : violatesTravelBusinessRestriction true true false = true := by decide
example : violatesTravelBusinessRestriction true false false = false := by decide
```

</details>

### [扬州市河道管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349)

索引公布日 2022-12-08，施行日 2022-12-08。

> 第二十五条　建设项目经批准后，建设单位应当将施工方案报送水行政主管部门，并接受检查监督。确需跨汛期施工的，施工方案中应当包含度汛方案。施工围堰或者临时阻水堤坝影响防汛安全的，建设单位应当按照防汛指挥机构的决定落实处置措施。
> 市管河道建设项目批准后，除由市水行政主管部门直接监督管理的外，按照属地管理原则，由县（市、区）水行政主管部门、管理委员会负责监督管理。

[第 25 条 · 第二十五条第一款施工方案与防汛措施 · 查看 Lean 形式化](扬州市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十五条第一款施工方案与防汛措施。建设项目获批后应报送施工方案并接受监督；确需跨汛期施工时应纳入度汛方案，临时设施影响防汛安全时应按防汛指挥机构决定落实处置 -/
def approvedProjectConstructionCompliant
    (submittedPlan acceptsOversight crossesFloodSeason includesFloodPlan
      impairsFloodSafety followsResponseDecision : Bool) : Bool :=
  submittedPlan && acceptsOversight &&
    (!crossesFloodSeason || includesFloodPlan) &&
    (!impairsFloodSafety || followsResponseDecision)

theorem crossSeasonRequiresFloodPlan
    (submittedPlan acceptsOversight impairsFloodSafety followsResponseDecision : Bool) :
    approvedProjectConstructionCompliant submittedPlan acceptsOversight true false
      impairsFloodSafety followsResponseDecision = false := by
  simp [approvedProjectConstructionCompliant]

example : approvedProjectConstructionCompliant true true true true true true = true := by decide
example : approvedProjectConstructionCompliant true true false false true false = false := by decide
```

</details>

> 第三十一条　违反本条例第二十四条第二款、第三款规定，由水行政主管部门责令停止违法行为，限期补办手续；逾期不补办或者补办未被批准的，责令限期拆除；逾期不拆除的，强行拆除，并处一万元以上十万元以下罚款。
> 虽经水行政主管部门同意，但未按照要求修建建设项目的，由水行政主管部门依据职权，责令限期改正，按照情节轻重，处一万元以上十万元以下罚款。

[第 31 条 · 第三十一条第一款强行拆除及罚款 · 查看 Lean 形式化](扬州市河道管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十一条第一款强行拆除及罚款。违反第二十四条第二、三款相关规定的案件，经限期补办仍逾期未补或补办未获批准，进而逾期不拆除的，适用强行拆除并处一万元以上十万元以下罚款 -/
def forcedRemovalWithFineFits
    (lateFiling filingDenied lateRemoval : Bool) (fineYuan : Nat) : Bool :=
  (lateFiling || filingDenied) && lateRemoval &&
    decide (10000 ≤ fineYuan ∧ fineYuan ≤ 100000)

theorem lateFilingAndRemovalAllowBothEndpoints (filingDenied : Bool) :
    forcedRemovalWithFineFits true filingDenied true 10000 = true ∧
      forcedRemovalWithFineFits true filingDenied true 100000 = true := by
  cases filingDenied <;> decide

example : forcedRemovalWithFineFits false true true 50000 = true := by decide
example : forcedRemovalWithFineFits true false true 100001 = false := by decide
example : forcedRemovalWithFineFits true false false 50000 = false := by decide
```

</details>

> 第四十条　本条例所称市中心城区以扬州市国土空间规划确定的范围为准。

[第 40 条 · 中心城区空间范围 · 查看 Lean 形式化](扬州市河道管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中心城区空间范围。条例所用市中心城区以扬州国土空间规划确定的范围为准 -/
def cityCenterPlanningReference (yangzhouSpatialPlan indicatesCentralUrbanArea : Bool) : Bool :=
  yangzhouSpatialPlan && indicatesCentralUrbanArea

theorem cityCenterPlanningReferenceBoundary :
    cityCenterPlanningReference true true = true ∧ cityCenterPlanningReference true false = false := by decide

example : cityCenterPlanningReference true true = true := by decide
example : cityCenterPlanningReference true false = false := by decide
```

</details>

### [扬州市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a)

索引公布日 2025-10-13，施行日 2025-12-01。

> 第十一条　市、县（市、区）人民政府应当结合本地实际对海绵城市建设项目实行分类管控，下列建设项目可以在建设审批环节对其海绵城市建设管控指标不作强制性要求，因地制宜实施海绵城市建设：
> （一）位于地质灾害易发区、特殊污染区的建设项目；
> （二）桥梁、隧道、清淤工程等类型的建设项目；
> （三）文物保护、抢险救灾、临时性建筑等建设项目；
> （四）其他经主管部门认定的建设项目。
> 其他经主管部门认定的建设项目，由住房和城乡建设主管部门会同相关部门组织专家论证后公布实施。

[第 11 条 · 第十一条建设审批分类管控 · 查看 Lean 形式化](扬州市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条建设审批分类管控。列举区域和工程类别可不强制要求指标；其他项目须经认定并由主管部门会同相关部门组织专家论证后公布实施 -/
def mayWaiveMandatoryIndicators
    (listedArea listedWork listedPurpose recognized expertReviewed published : Bool) : Bool :=
  listedArea || listedWork || listedPurpose || (recognized && expertReviewed && published)

theorem unlistedProjectWithoutExpertReview (recognized published : Bool) :
    mayWaiveMandatoryIndicators false false false recognized false published = false := by
  cases recognized <;> rfl

example : mayWaiveMandatoryIndicators true false false false false false = true := rfl
example : mayWaiveMandatoryIndicators false false false true true true = true := rfl
example : mayWaiveMandatoryIndicators false false false true true false = false := rfl
```

</details>

> 第二十三条　违反本条例规定，危害公共安全，损害国家利益、社会公共利益的，检察机关可以依法提起公益诉讼。

[第 23 条 · 第二十三条检察机关公益诉讼 · 查看 Lean 形式化](扬州市海绵城市建设管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条检察机关公益诉讼。将违反本条例、危害公共安全以及条文所述公益损害作为触发要件 -/
def prosecutionGround (violatesRegulation threatensPublicSafety harmsProtectedInterests : Bool) :
    Bool :=
  violatesRegulation && threatensPublicSafety && harmsProtectedInterests

theorem publicInterestHarmRequired (violatesRegulation threatensPublicSafety : Bool) :
    prosecutionGround violatesRegulation threatensPublicSafety false = false := by
  cases violatesRegulation <;> cases threatensPublicSafety <;> rfl

example : prosecutionGround true true true = true := rfl
example : prosecutionGround true false true = false := rfl
```

</details>

### [扬州市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3)

索引公布日 2026-01-28，施行日 2026-05-01。

> 第十八条　物业服务企业在物业管理区域内应当遵守下列消防安全管理规定：
> （一）承接物业项目时，对共用消防设施、器材和疏散通道、安全出口、消防车通道、消防车登高操作场地完好状况等进行查验，做好查验、交接记录，并及时将物业承接查验情况在物业管理区域内醒目位置公示；
> （二）为消防车通道、消防车登高操作场地等设置醒目的标线，并定期组织检查、维护，确保完好有效；
> （三）制定并落实消防安全制度、操作规程，实行岗位消防安全责任制，组织对所属员工进行消防安全培训、消防疏散逃生演练；
> （四）定期对共用部位、设施开展防火巡查、检查，发现火灾隐患的及时处理，无法处理的及时向有关部门或者单位报告；
> （五）对共用消防设施、器材以及消防安全标志定期组织检查、维护保养，需要动用专项维修资金进行维修、更新的，按照规定及时向有关部门或者单位报告；
> （六）制定灭火和应急疏散预案，落实消防控制室管理制度，发现火灾及时处置并报警，积极协助组织扑救并保护火灾现场，配合火灾事故调查；
> （七）及时将建（构）筑物局部改造或者内部装修中的消防注意事项告知业主或者物业使用人；
> （八）对违反消防法律、法规、规章规定的行为，及时采取合理措施制止，向有关部门或者单位报告并协助处理；
> （九）开展经常性的消防安全宣传教育；
> （十）配合乡镇人民政府（街道办事处）、村（居）民委员会开展消防工作；
> （十一）法律、法规、规章规定的其他消防安全职责。

[第 18 条 · 物业巡查与无法处理时报告 · 查看 Lean 形式化](扬州市消防条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业巡查与无法处理时报告。物业企业定期检查共用部位设施，发现无法处理的火灾隐患及时向有关部门或单位报告 -/
def propertyFireHazardReporting (propertyServiceEnterprise commonAreaOrFacility hazardFound cannotHandle : Bool) : Bool :=
  propertyServiceEnterprise && commonAreaOrFacility && hazardFound && cannotHandle

theorem propertyFireHazardReportingBoundary :
    propertyFireHazardReporting true true true true = true ∧ propertyFireHazardReporting true true true false = false := by decide

example : propertyFireHazardReporting true true true true = true := by decide
example : propertyFireHazardReporting true true true false = false := by decide
```

</details>

> 第二十八条　扬州古城内道路沿线应当按照消防技术规范要求设置市政消火栓，其建设和维护管理由供水单位负责，所需资金由属地人民政府承担。
> 市政消火栓附近应当设置装有消火栓扳手、水枪、水带和手抬机动泵等消防器材的应急消防器材箱。

[第 28 条 · 扬州古城内道路沿线市政消火栓的建设维护及经费责任 · 查看 Lean 形式化](扬州市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬州古城内道路沿线市政消火栓的建设维护及经费责任。供水单位负责建设和维护管理，属地人民政府承担所需资金 -/
inductive HydrantActor where
  | waterSupplier | territorialGovernment | other
  deriving BEq

def article28Allocation (construction maintenance funding : HydrantActor) : Bool :=
  construction == .waterSupplier && maintenance == .waterSupplier &&
    funding == .territorialGovernment

theorem hydrantAllocationRequiresBothActors
    (construction maintenance funding : HydrantActor)
    (valid : article28Allocation construction maintenance funding = true) :
    construction = .waterSupplier ∧ maintenance = .waterSupplier ∧ funding = .territorialGovernment := by
  cases construction <;> cases maintenance <;> cases funding <;>
    first | exact ⟨rfl, rfl, rfl⟩ | cases valid

example : article28Allocation .waterSupplier .waterSupplier .territorialGovernment = true := by decide
example : article28Allocation .waterSupplier .territorialGovernment .waterSupplier = false := by decide
```

</details>

> 第三十二条　明清历史城区内应当按照规定设置应急避难场所，疏散通道应当设置应急导向标识系统，在街区主要出入口附近或者行人需要选择行进方向的主要路口附近设置街区导向图和避难场所导向图。

[第 32 条 · 明清历史城区内街区导向图和避难场所导向图设置地点 · 查看 Lean 形式化](扬州市消防条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明清历史城区内街区导向图和避难场所导向图设置地点。该款要求在街区主要出入口附近或需要选择行进方向的主要路口附近设置两种导向图 -/
def article32MapPosting (nearMainEntrance nearDecisionJunction streetMap refugeMap : Bool) : Bool :=
  (nearMainEntrance || nearDecisionJunction) && streetMap && refugeMap

theorem mapPostingRequiresBothMaps
    (entrance junction streetMap refugeMap : Bool)
    (posting : article32MapPosting entrance junction streetMap refugeMap = true) :
    streetMap = true ∧ refugeMap = true := by
  simp [article32MapPosting] at posting
  exact ⟨posting.1.2, posting.2⟩

example : article32MapPosting false true true true = true := by decide
example : article32MapPosting true false true false = false := by decide
```

</details>

> 第四十条　大型商业综合体和生产、经营、储存易燃易爆危险品场所的集中区域，可以组建消防安全区域联防互助组织，负责建立完善区域联防制度和通讯联络、应急响应机制，共同开展消防安全检查、火灾隐患整改等活动，火灾发生后及时启动灭火和应急疏散预案，组织自防自救，实施初起火灾扑救。

[第 40 条 · 区域联防组织的组建许可 · 查看 Lean 形式化](扬州市消防条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域联防组织的组建许可。大型商业综合体和集中分布的易燃易爆危险品场所区域可组建区域联防互助组织 -/
def jointSupportOrganizationAllowed (largeCommercialComplex hazardousGoodsSites concentratedArea : Bool) : Bool :=
  largeCommercialComplex || (hazardousGoodsSites && concentratedArea)

theorem jointSupportOrganizationAllowedBoundary :
    jointSupportOrganizationAllowed true true true = true ∧ jointSupportOrganizationAllowed false true false = false := by decide

example : jointSupportOrganizationAllowed true true true = true := by decide
example : jointSupportOrganizationAllowed false true false = false := by decide
```

</details>

> 第四十九条　本条例自2026年5月1日起施行。

[第 49 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [扬州市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第二十二条　县（市、区）城市管理部门应当在分类、定点投放的基础上，按照循序渐进、因地制宜的原则，逐步推行定时投放，合理制定生活垃圾定时定点投放实施方案，经公开征求意见后组织实施。

[第 22 条 · 生活垃圾定时定点投放实施方案的形成和实施 · 查看 Lean 形式化](扬州市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾定时定点投放实施方案的形成和实施。县（市、区）城市管理部门在分类及定点投放的基础上制定方案，组织实施前应公开征求意见。 -/
def timedPlanRequirementsMet
    (separateDisposal fixedDisposalPoints planFormulated publiclyConsultedBeforeImplementation : Bool) :
    Bool :=
  separateDisposal && fixedDisposalPoints && planFormulated && publiclyConsultedBeforeImplementation

theorem consultationStillRequiredWithSeparateFixedPointDisposal (consulted : Bool)
    (h : timedPlanRequirementsMet true true true consulted = true) :
    consulted = true := by
  simpa [timedPlanRequirementsMet] using h

example : timedPlanRequirementsMet true true true true = true := rfl
example : timedPlanRequirementsMet true true true false = false := rfl
```

</details>

> 第二十九条　生活垃圾应当按照下列规定分类处置：
> （一）可回收物采用资源化利用方式处置；
> （二）有害垃圾、厨余垃圾、其他垃圾分别交由具备相应条件的单位进行处置。

[第 29 条 · 分类处置方式 · 查看 Lean 形式化](扬州市生活垃圾分类管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类处置方式。可回收物采用资源化方式处置，有害垃圾、厨余垃圾及其他垃圾分别交由具备相应条件的单位处置。 -/
inductive HouseholdWasteStream where
  | recyclable
  | hazardous
  | kitchen
  | residual

def classifiedDisposalRequirementsMet (stream : HouseholdWasteStream)
    (resourceRecovery transferredToQualifiedUnitForStream : Bool) : Bool :=
  match stream with
  | .recyclable => resourceRecovery
  | .hazardous | .kitchen | .residual => transferredToQualifiedUnitForStream

theorem otherWasteStreamsRequireCorrespondinglyQualifiedUnit (stream : HouseholdWasteStream)
    (h : stream ≠ .recyclable) (recovery qualifiedTransfer : Bool) :
    classifiedDisposalRequirementsMet stream recovery qualifiedTransfer = qualifiedTransfer := by
  cases stream with
  | recyclable => exact False.elim (h rfl)
  | hazardous | kitchen | residual => rfl

example : classifiedDisposalRequirementsMet .recyclable true false = true := rfl
example : classifiedDisposalRequirementsMet .kitchen true false = false := rfl
example : classifiedDisposalRequirementsMet .hazardous false true = true := rfl
```

</details>

### [扬州市畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705)

索引公布日 2023-12-11，施行日 2024-03-01。

> 第八条　任何单位和个人对违反畜禽养殖污染防治规定、污染和破坏环境的行为有权举报，生态环境等有关部门接到举报后应当及时调查处理。

[第 8 条 · 违反污染防治规定、污染和破坏环境行为的举报 · 查看 Lean 形式化](扬州市畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反污染防治规定、污染和破坏环境行为的举报。单位或个人均享有举报权；有关部门收到该类举报后应当及时调查处理。 -/
inductive Reporter where
  | organization
  | individual

def mayReport (reporter : Reporter) (coveredConduct : Bool) : Bool :=
  match reporter with
  | .organization | .individual => coveredConduct

def handlingComplete (investigated handled timely : Bool) : Bool :=
  investigated && handled && timely

def timelyInvestigationAndHandlingRequired (coveredConduct received : Bool) : Bool :=
  coveredConduct && received

theorem equalReportingRights (reporter : Reporter) (coveredConduct received : Bool) :
    mayReport reporter coveredConduct = mayReport .individual coveredConduct ∧
    (timelyInvestigationAndHandlingRequired coveredConduct received = true ↔
      mayReport reporter coveredConduct = true ∧ received = true) := by
  cases reporter <;> cases coveredConduct <;> cases received <;> decide

theorem handlingRequiresBothSteps (investigated handled timely : Bool) :
    handlingComplete investigated handled timely = true ↔
    investigated = true ∧ handled = true ∧ timely = true := by
  simp [handlingComplete, and_assoc]

example : handlingComplete true true true = true := by decide
example : handlingComplete true false true = false := by decide
example : handlingComplete true true false = false := by decide
example : timelyInvestigationAndHandlingRequired true true = true := by decide
example : timelyInvestigationAndHandlingRequired true false = false := by decide
```

</details>

> 第十四条　畜禽养殖禁止区域内，禁止建设畜禽养殖场（小区）、新增畜禽养殖户；已有的畜禽养殖场（小区）、畜禽养殖户，由县（市、区）人民政府以及功能区管委会制定计划依法关闭或者搬迁，并依法补偿其经济损失。

[第 14 条 · 禁养区域内既有养殖场（小区）及养殖户的行政处置 · 查看 Lean 形式化](扬州市畜禽养殖污染防治条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁养区域内既有养殖场（小区）及养殖户的行政处置。对禁养区域内的既有养殖场（小区）和养殖户，县（市、区）政府以及功能区管委会制定计划依法关闭或搬迁，并依法补偿经济损失。 -/
def needsClosureOrRelocationPlan (inProhibitedZone existingOperation : Bool) : Bool :=
  inProhibitedZone && existingOperation

def economicLossCompensationRequired
    (inProhibitedZone existingOperation economicLoss : Bool) : Bool :=
  needsClosureOrRelocationPlan inProhibitedZone existingOperation && economicLoss

theorem existingOperationDisposition (inProhibitedZone existingOperation economicLoss : Bool) :
    economicLossCompensationRequired inProhibitedZone existingOperation economicLoss = true ↔
      inProhibitedZone = true ∧ existingOperation = true ∧ economicLoss = true := by
  cases inProhibitedZone <;> cases existingOperation <;> cases economicLoss <;> decide

example : economicLossCompensationRequired true true true = true := by decide
example : economicLossCompensationRequired true false true = false := by decide
example : economicLossCompensationRequired true true false = false := by decide
```

</details>

### [扬州市老年人优待条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38)

索引公布日 2024-10-08，施行日 2025-01-01。

> 第九条　本市户籍八十周岁以上的老年人享受高龄津贴和政府购买意外伤害保险服务，本市户籍计划生育特殊家庭老年人享受特别扶助金。
> 本市户籍无劳动能力、无生活来源又无赡养人和扶养人，或者其赡养人和扶养人确无赡养扶养能力的老年人，由政府按照有关规定实施救助供养。
> 本市户籍享受最低生活保障的七十周岁以上的老年人，由政府按照有关规定增发保障金。

[第 9 条 · 第三款增发最低生活保障金 · 查看 Lean 形式化](扬州市老年人优待条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款增发最低生活保障金。本市户籍且享受最低生活保障的七十周岁以上老人按规定增发保障金 -/
def additionalMinimumAllowance (age : Nat) (localHukou receivesMinimumAllowance : Bool) :
    Bool :=
  localHukou && receivesMinimumAllowance && decide (70 ≤ age)

theorem minimumAllowance_atSeventy (localHukou : Bool) :
    additionalMinimumAllowance 70 localHukou true = localHukou := by
  cases localHukou <;> decide

example : additionalMinimumAllowance 70 true true = true := by decide
example : additionalMinimumAllowance 69 true true = false := by decide
example : additionalMinimumAllowance 75 true false = false := by decide
```

</details>

> 第三十五条　公证机构对八十周岁以上老年人首次办理遗嘱公证的，免收公证服务费。对七十周岁以上老年人首次办理遗嘱公证的，减半收取公证服务费。
> 对属于法律援助受援人的老年人办理公证的，按照有关规定减免公证服务费。

[第 35 条 · 第一款首次办理遗嘱公证的年龄优待 · 查看 Lean 形式化](扬州市老年人优待条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款首次办理遗嘱公证的年龄优待。年满八十周岁免收服务费，七十至七十九周岁减半 -/
inductive FirstWillFeeRelief where
  | noAgeRelief
  | halfFee
  | exempt
  deriving DecidableEq

def firstWillFeeRelief (age : Nat) (firstWillNotarization : Bool) : FirstWillFeeRelief :=
  if !firstWillNotarization then .noAgeRelief
  else if 80 ≤ age then .exempt
  else if 70 ≤ age then .halfFee
  else .noAgeRelief

theorem firstWillNotarization_freeAtEighty (age : Nat) (eligible : 80 ≤ age) :
    firstWillFeeRelief age true = .exempt := by
  simp [firstWillFeeRelief, eligible]

example : firstWillFeeRelief 80 true = .exempt := by decide
example : firstWillFeeRelief 79 true = .halfFee := by decide
example : firstWillFeeRelief 69 true = .noAgeRelief := by decide
example : firstWillFeeRelief 80 false = .noAgeRelief := by decide
```

</details>

### [扬州市蜀冈-瘦西湖风景名胜区保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0)

索引公布日 2025-12-10，施行日 2026-02-01。

> 第八条　风景名胜区规划包括总体规划和详细规划，是风景名胜区进行保护、建设、利用、管理的依据。
> 风景名胜区规划依据国土空间总体规划，按照国务院《风景名胜区条例》的规定，结合瘦西湖景区、蜀冈景区、唐子城景区、宋夹城景区、绿杨村景区不同的保护要求编制，并依法报送审批。
> 风景名胜区总体规划和详细规划报送审批前，应当经市人民代表大会常务委员会审议，审议意见交由市人民政府研究处理，有关研究处理情况应当及时向市人民代表大会常务委员会报告。

[第 8 条 · 风景名胜区总体规划、详细规划报批前的审议 · 查看 Lean 形式化](扬州市蜀冈-瘦西湖风景名胜区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景名胜区总体规划、详细规划报批前的审议。风景名胜区总体规划和详细规划报送审批前均应经市人大常委会审议。 -/
inductive ScenicPlanningKind where
  | overall
  | detailed
  | other
  deriving DecidableEq

def satisfiesPriorDeliberation (kind : ScenicPlanningKind) (deliberatedBeforeSubmission : Bool) : Bool :=
  match kind with
  | .overall | .detailed => deliberatedBeforeSubmission
  | .other => true

theorem coveredPlanningSubmissionNeedsPriorDeliberation
    (kind : ScenicPlanningKind) (deliberated : Bool)
    (covered : kind = .overall ∨ kind = .detailed) :
    satisfiesPriorDeliberation kind deliberated = true ↔ deliberated = true := by
  rcases covered with rfl | rfl <;> rfl

example : satisfiesPriorDeliberation .overall true = true := by decide
example : satisfiesPriorDeliberation .detailed false = false := by decide
```

</details>

> 第二十二条　瘦西湖及其相关水系的水位应当维持在合理范围内。风景名胜区管委会应当与水利部门建立即时对接机制，水位不足或者超出范围时，水利部门应当在保证防汛抗旱安全的前提下及时进行水位调节。

[第 22 条 · 瘦西湖及相关水系水位调节 · 查看 Lean 形式化](扬州市蜀冈-瘦西湖风景名胜区保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 瘦西湖及相关水系水位调节。水位不足或超出合理范围时，水利部门应在保证防汛抗旱安全的前提下及时调节。模型以合理上下限表示水位范围。 -/
def timelyWaterLevelAdjustmentRequired (lower upper level : Int)
    (floodAndDroughtSafety : Prop) : Prop :=
  floodAndDroughtSafety ∧ (level < lower ∨ upper < level)

theorem adjustmentAtBelowRangeIffFloodAndDroughtSafety (lower upper level : Int)
    (safety : Prop) (below : level < lower) :
    timelyWaterLevelAdjustmentRequired lower upper level safety ↔ safety := by
  constructor
  · exact fun obligation => obligation.1
  · exact fun safe => ⟨safe, Or.inl below⟩

example : timelyWaterLevelAdjustmentRequired 10 15 16 True := by
  unfold timelyWaterLevelAdjustmentRequired
  decide
example : ¬ timelyWaterLevelAdjustmentRequired 10 15 9 False := by
  unfold timelyWaterLevelAdjustmentRequired
  decide
example : ¬ timelyWaterLevelAdjustmentRequired 10 15 15 True := by
  unfold timelyWaterLevelAdjustmentRequired
  decide
```

</details>

### [扬州市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff)

索引公布日 2018-11-29，施行日 2019-01-01。

> 第十一条　对中国雕版印刷技艺（扬州雕版印刷技艺）、古琴艺术（广陵琴派）、中国剪纸（扬州剪纸）等列入联合国教科文组织“人类非物质文化遗产代表作名录”的项目，严格按照我国加入的相关国际条约的要求实行保护。
> 对扬州刺绣、扬州“三把刀”等列入国家级、省级非物质文化遗产代表性项目名录的项目，实行重点保护。保护单位应当设立开展传承、展示活动的场所，为代表性传承人开展传承、展示活动提供便利条件。

[第 11 条 · 国家级、省级代表性项目的重点保护 · 查看 Lean 形式化](扬州市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家级、省级代表性项目的重点保护。对列入国家级或省级名录的项目，保护单位应当设立传承、展示活动场所并为代表性传承人开展相关活动提供便利。 -/
def meetsVenueDuty (nationalListing provincialListing venue facilitation : Bool) : Bool :=
  !(nationalListing || provincialListing) || (venue && facilitation)

theorem provincialListingRequiresAccess (facilitation : Bool) :
    meetsVenueDuty false true true facilitation = facilitation := rfl

example : meetsVenueDuty false true true true = true := by decide
example : meetsVenueDuty true false true false = false := by decide
example : meetsVenueDuty false true false true = false := by decide
```

</details>

> 第十二条　文化主管部门应当会同有关部门，根据非物质文化遗产代表性项目的属性、特点以及存续状况，实行分类保护：
> （一）对丧失传承人、客观存续条件已经消失或者基本消失的代表性项目，应当列入记忆性项目保护名录，通过开展调查、建立档案、记录保存等方式，实行记忆性保护；
> （二）对濒临消失、活态传承困难的代表性项目，应当列入濒危项目保护名录，通过制定抢救保护方案，对传承人给予重点扶持、安排或者招募人员学艺、提供和改善传承条件、记录并保存传承人技艺和项目技艺流程，实行抢救性保护；
> （三）对传承条件较好，原材料、实物或者场所以及其他元素能够集中体现的代表性项目，应当建立集成性项目保护目录，通过设立集聚区、文化产业园、戏曲园等方式，实行集成性保护；
> （四）对存续状态较好，能够转化为文化产品和文化服务的代表性项目，应当建立生产性项目保护目录，通过培育和开发市场、完善和创新产品或者服务等方式，实行生产性保护；
> （五）对非物质文化遗产资源丰富和代表性项目集中、形式和内涵完整、自然生态和人文环境较好的村镇、街区或者特定区域，实行区域性整体保护。

[第 12 条 · 文化主管部门会同有关部门实行记忆性、抢救性分类保护 · 查看 Lean 形式化](扬州市非物质文化遗产保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化主管部门会同有关部门实行记忆性、抢救性分类保护。已丧失传承人且客观存续条件消失或基本消失的，列入记忆性项目保护名录。濒临消失且活态传承困难的，列入濒危项目保护名录。 -/
def memoryListingRequired (noInheritor conditionsLost conditionsNearlyLost : Bool) : Bool :=
  noInheritor && (conditionsLost || conditionsNearlyLost)

def endangeredListingRequired (nearDisappearance livingTransmissionDifficult : Bool) : Bool :=
  nearDisappearance && livingTransmissionDifficult

theorem nearLossQualifiesWithNoInheritor (conditionsLost : Bool) :
    memoryListingRequired true conditionsLost true = true := by
  cases conditionsLost <;> rfl

example : memoryListingRequired true false true = true := by decide
example : memoryListingRequired false true true = false := by decide
example : endangeredListingRequired true true = true := by decide
example : endangeredListingRequired true false = false := by decide
```

</details>

### [扬州市高技能人才发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7)

索引公布日 2025-06-09，施行日 2025-07-15。

> 第二条　本市高技能人才培养、引进、使用、评价、激励、保障等工作，适用本条例。
> 本条例所称高技能人才，是指熟练掌握专门知识和操作技能，取得高级工以上职业技能等级（职业资格）或者具有相应技能水平的人员。

[第 2 条 · 高技能人才定义 · 查看 Lean 形式化](扬州市高技能人才发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高技能人才定义。熟练掌握专门知识和操作技能，并取得高级工以上职业技能等级或职业资格，或者具有相应技能水平 -/
def highSkilledTalent (specializedKnowledge operationalSkill
    seniorOrHigherCredential equivalentSkill : Bool) : Bool :=
  specializedKnowledge && operationalSkill &&
    (seniorOrHigherCredential || equivalentSkill)

theorem equivalentSkillCanSubstituteForCredential :
    highSkilledTalent true true false true = true := by decide

example : highSkilledTalent true true true false = true := by decide
example : highSkilledTalent true true false false = false := by decide
example : highSkilledTalent true false true true = false := by decide
```

</details>

> 第十九条　市、县（市、区）人民政府应当动态发布高技能人才薪酬价位信息，引导企业建立健全基于岗位价值、能力素质和业绩贡献的技能人才薪酬分配制度。
> 发挥国有企业或者国有控股企业在工资分配方面向高技能人才倾斜的示范引领作用。鼓励企业依法在工资结构中设置体现技术技能价值的工资单元，或者对高技能人才实施年薪制、协议工资制、项目工资制等分配形式，对有特殊贡献的高技能人才实行特岗特酬。
> 职业学校的教师在不影响本职工作的情况下，可以跨区域参与或者组建技术技能攻关团队，依法获取报酬。

[第 19 条 · 第三款职业学校教师跨区域技术技能攻关 · 查看 Lean 形式化](扬州市高技能人才发展促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款职业学校教师跨区域技术技能攻关。职业学校教师在不影响本职工作时可以跨区域参与或者组建技术技能攻关团队 -/
inductive TeamActivity where
  | participate | form | other

def eligibleTeamActivity : TeamActivity → Bool
  | .participate | .form => true
  | .other => false

def crossRegionTeamPermission (vocationalSchoolTeacher affectsPrimaryWork : Bool)
    (activity : TeamActivity) : Bool :=
  vocationalSchoolTeacher && !affectsPrimaryWork && eligibleTeamActivity activity

theorem interferencePrecludesPermission (teacher : Bool) (activity : TeamActivity) :
    crossRegionTeamPermission teacher true activity = false := by
  simp [crossRegionTeamPermission]

example : crossRegionTeamPermission true false .participate = true := by decide
example : crossRegionTeamPermission true false .form = true := by decide
example : crossRegionTeamPermission false false .form = false := by decide
example : crossRegionTeamPermission true true .participate = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [扬州古城保护条例](原文/扬州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 层级职责核对](条文补录4701.lean#L13) · [6](扬州古城保护条例.lean#L70) · [第 7 条 · 制定文件](条文补录1601.lean#L12) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 加强工作](条文补录1701.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L43) · [第 12 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 13 条 · 分项义务](条文补录301.lean#L14) · [第 14 条 · 分项义务](条文补录301.lean#L39) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 16 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 17 条 · 报告报送要求](条文补录2401.lean#L11) · [18](扬州古城保护条例.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L47) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 21 条 · 职责分工事项](条文补录801.lean#L11) · [第 22 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 23 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 24 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 25 条 · 禁止行为](条文补录001.lean#L14) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 27 条 · 依规办理核对](条文补录3801.lean#L12) · [第 28 条 · 分项义务](条文补录301.lean#L59) · [第 29 条 · 分项义务](条文补录301.lean#L78) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 阶段义务](条文补录501.lean#L28) · [第 32 条 · 可选办理方式](条文补录3101.lean#L12) · [33](扬州古城保护条例.lean#L33) · [第 34 条 · 制定编制主体](条文补录2201.lean#L12) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 37 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 38 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 39 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 41 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 42 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 44 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 45 条 · 罚款区间](数值规则.lean#L11) · [第 46 条 · 同版引条前件](条文补录10201.lean#L12) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 48 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 49 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 50 条 · 何时开始施行](条文补录14201.lean#L14) |
| [扬州市产业科创促进条例](原文/扬州市产业科创促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 7 条 · 比例下限](条文补录101.lean#L13) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 13 条 · 并列三项任务](条文补录1101.lean#L13) · [第 14 条 · 并列两项任务](条文补录1101.lean#L26) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 16 条 · 制定文件](条文补录1601.lean#L25) · [第 17 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 22 条 · 并列六项任务](条文补录1101.lean#L39) · [第 23 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 24 条 · 并列三项任务](条文补录1101.lean#L52) · [第 25 条 · 层级履行核对](条文补录4701.lean#L43) · [第 26 条 · 并列三项任务](条文补录1101.lean#L65) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 28 条 · 清单义务适用](条文补录2001.lean#L13) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [30](扬州市产业科创促进条例.lean#L11) · [第 31 条 · 办理程度核对](条文补录2501.lean#L13) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 33 条 · 支持事项](条文补录1501.lean#L12) · [第 34 条 · 并列三项任务](条文补录1101.lean#L78) · [35](扬州市产业科创促进条例.lean#L28) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 37 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L11) · [第 38 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 39 条 · 何时开始施行](条文补录001.lean#L33) |
| [扬州市产教融合促进条例](原文/扬州市产教融合促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L96) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 并列两项任务](条文补录1101.lean#L91) · [第 7 条 · 支持职责核对](条文补录2801.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L54) · [9](扬州市产教融合促进条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L58) · [第 11 条 · 并列两项任务](条文补录1101.lean#L104) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 14 条 · 数量下限](条文补录101.lean#L28) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L125) · [16](扬州市产教融合促进条例.lean#L29) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 19 条 · 义务](行为规范001.lean#L62) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 21 条 · 鼓励事项](条文补录1501.lean#L26) · [第 22 条 · 支持事项](条文补录1501.lean#L40) · [第 23 条 · 义务](行为规范001.lean#L66) · [第 24 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 25 条 · 法律法规转致](条文补录1001.lean#L26) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 27 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 28 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 29 条 · 职责分工事项](条文补录801.lean#L56) · [第 30 条 · 何时开始施行](条文补录001.lean#L46) |
| [扬州市优化营商环境条例](原文/扬州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L113) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L73) · [第 5 条 · 义务](行为规范001.lean#L77) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 7 条 · 明示途径核对](条文补录2701.lean#L12) · [第 8 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [9](扬州市优化营商环境条例.lean#L60) · [第 10 条 · 工作日数余量](条文补录001.lean#L59) · [第 11 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 12 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 14 条 · 鼓励事项](条文补录1501.lean#L54) · [第 15 条 · 并列三项任务](条文补录1101.lean#L117) · [第 16 条 · 各级职责](条文补录701.lean#L14) · [第 17 条 · 并列两项任务](条文补录1101.lean#L130) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 19 条 · 办理程度核对](条文补录2501.lean#L26) · [20](扬州市优化营商环境条例.lean#L11) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 24 条 · 可选行为记录](条文补录9901.lean#L12) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 26 条 · 义务](行为规范001.lean#L81) · [第 27 条 · 并列公开核对](条文补录2301.lean#L12) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L77) · [29](扬州市优化营商环境条例.lean#L32) · [第 30 条 · 义务](行为规范001.lean#L85) · [第 31 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 32 条 · 明示承办与办理环节](条文补录14803.lean#L10) · [第 33 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 34 条 · 义务](行为规范001.lean#L89) · [第 35 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 36 条 · 义务](行为规范001.lean#L93) · [第 37 条 · 期限余量](数值规则.lean#L24) · [第 38 条 · 并列义务](条文补录401.lean#L15) · [第 39 条 · 并列行为核对](条文补录2301.lean#L26) · [第 40 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 41 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 42 条 · 分句条件义务](条文补录601.lean#L27) · [第 43 条 · 义务](行为规范001.lean#L97) · [第 44 条 · 义务](行为规范001.lean#L101) · [第 45 条 · 同案两步履行核对](条文补录15001.lean#L10) · [第 46 条 · 鼓励事项](条文补录1501.lean#L68) · [第 47 条 · 组织实施主体](条文补录2201.lean#L25) · [第 48 条 · 分句条件禁止](条文补录601.lean#L40) · [第 49 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 50 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 51 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 52 条 · 并列两项任务](条文补录1101.lean#L143) · [第 53 条 · 义务](行为规范001.lean#L105) · [第 54 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 55 条 · 义务](行为规范001.lean#L109) · [第 56 条 · 义务与禁止](条文补录601.lean#L53) · [第 57 条 · 义务](行为规范001.lean#L113) · [第 58 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 59 条 · 义务](行为规范001.lean#L117) · [第 60 条 · 义务](行为规范001.lean#L121) · [第 61 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 63 条 · 职责分工事项](条文补录801.lean#L71) · [第 64 条 · 何时开始施行](条文补录001.lean#L73) |
| [扬州市住宅小区电动自行车充电安全管理规定](原文/扬州市住宅小区电动自行车充电安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a) | 12 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 禁止行为](条文补录001.lean#L86) · [第 5 条 · 立即办理](条文补录1201.lean#L13) · [第 6 条 · 条件许可行为](条文补录901.lean#L12) · [第 7 条 · 分句条件义务](条文补录601.lean#L66) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L181) · [9](扬州市住宅小区电动自行车充电安全管理规定.lean#L11) · [第 10 条 · 罚款区间](数值规则.lean#L38) · [11](扬州市住宅小区电动自行车充电安全管理规定.lean#L28) · [第 12 条 · 何时开始施行](条文补录001.lean#L107) |
| [扬州市住宅物业管理条例](原文/扬州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L129) · [第 3 条 · 职责分工事项](条文补录801.lean#L86) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [6](扬州市住宅物业管理条例.lean#L11) · [第 7 条 · 日数余量](条文补录001.lean#L120) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 9 条 · 条件许可行为](条文补录901.lean#L25) · [第 10 条 · 列举情形之一](条文补录301.lean#L146) · [第 11 条 · 日数余量](条文补录001.lean#L135) · [第 12 条 · 义务](行为规范001.lean#L128) · [第 13 条 · 数量下限](条文补录101.lean#L41) · [第 14 条 · 禁止行为](条文补录001.lean#L151) · [第 15 条 · 日数余量](条文补录001.lean#L170) · [第 16 条 · 日数余量](条文补录001.lean#L187) · [第 17 条 · 列举情形之一](条文补录301.lean#L168) · [第 18 条 · 分句条件义务](条文补录601.lean#L79) · [第 19 条 · 日数余量](条文补录001.lean#L202) · [第 20 条 · 日数余量](条文补录001.lean#L216) · [第 21 条 · 日数余量](条文补录001.lean#L231) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 23 条 · 并列义务](条文补录401.lean#L28) · [第 24 条 · 义务](行为规范001.lean#L132) · [第 25 条 · 阶段义务](条文补录501.lean#L41) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 27 条 · 日数余量](条文补录001.lean#L245) · [第 28 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 29 条 · 制定编制主体](条文补录2201.lean#L38) · [第 30 条 · 期限余量](数值规则.lean#L53) · [第 31 条 · 条件义务](条文补录401.lean#L41) · [第 32 条 · 数量下限](条文补录101.lean#L62) · [第 33 条 · 禁止行为](条文补录001.lean#L259) · [第 34 条 · 主体许可行为](条文补录901.lean#L38) · [第 35 条 · 阶段禁止](条文补录501.lean#L54) · [第 36 条 · 分项禁止](条文补录301.lean#L187) · [第 37 条 · 并列义务](条文补录401.lean#L54) · [第 38 条 · 条件义务](条文补录401.lean#L67) · [第 39 条 · 鼓励事项](条文补录1501.lean#L82) · [第 40 条 · 义务](行为规范001.lean#L136) · [第 41 条 · 工作日数余量](条文补录001.lean#L278) · [第 42 条 · 条件义务](条文补录401.lean#L80) · [第 43 条 · 数量下限](条文补录101.lean#L82) · [第 44 条 · 并列行为核对](条文补录2301.lean#L40) · [第 45 条 · 制定编制主体](条文补录2201.lean#L51) · [第 46 条 · 鼓励事项](条文补录1501.lean#L96) · [第 47 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 48 条 · 并列义务](条文补录401.lean#L93) · [第 49 条 · 条件禁止](条文补录401.lean#L106) · [第 50 条 · 义务](行为规范001.lean#L140) · [第 51 条 · 分句条件义务](条文补录601.lean#L105) · [第 52 条 · 数量下限](条文补录101.lean#L96) · [第 53 条 · 并列三项任务](条文补录1101.lean#L156) · [第 54 条 · 分项义务](条文补录301.lean#L219) · [第 55 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 56 条 · 分项义务](条文补录301.lean#L241) · [第 57 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 58 条 · 并列义务](条文补录401.lean#L119) · [第 59 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 60 条 · 并列两项任务](条文补录1101.lean#L169) · [第 61 条 · 任一情形](条文补录001.lean#L301) · [第 62 条 · 罚款区间](条文补录001.lean#L316) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L52) · [64](扬州市住宅物业管理条例.lean#L30) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 66 条 · 法律法规转致](条文补录1001.lean#L78) · [第 67 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 68 条 · 何时开始施行](条文补录14201.lean#L28) |
| [扬州市住宅电梯安全管理条例](原文/扬州市住宅电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](扬州市住宅电梯安全管理条例.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L147) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 7 条 · 鼓励事项](条文补录1501.lean#L110) · [第 8 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L151) · [第 10 条 · 标准规范核对](条文补录1401.lean#L13) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 数量下限](条文补录101.lean#L109) · [14](扬州市住宅电梯安全管理条例.lean#L39) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 日数余量](条文补录001.lean#L335) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L38) · [18](扬州市住宅电梯安全管理条例.lean#L77) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 20 条 · 清单义务适用](条文补录2001.lean#L41) · [第 21 条 · 日数余量](条文补录001.lean#L348) · [第 22 条 · 列举情形之一](条文补录301.lean#L262) · [第 23 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 24 条 · 分项禁止](条文补录301.lean#L285) · [第 25 条 · 数量下限](条文补录101.lean#L120) · [第 26 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L28) · [第 27 条 · 期限余量](数值规则.lean#L68) · [第 28 条 · 分项义务](条文补录301.lean#L310) · [第 29 条 · 任一情形](条文补录001.lean#L365) · [第 30 条 · 可选办理方式](条文补录3101.lean#L26) · [第 31 条 · 义务](行为规范001.lean#L155) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 33 条 · 工作日数余量](条文补录001.lean#L382) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 36 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 37 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 38 条 · 义务](行为规范001.lean#L159) · [第 39 条 · 制定文件](条文补录1601.lean#L103) · [第 40 条 · 义务](行为规范001.lean#L163) · [第 41 条 · 及时办理](条文补录1201.lean#L26) · [第 42 条 · 义务](行为规范001.lean#L167) · [第 43 条 · 职责分工事项](条文补录801.lean#L116) · [第 44 条 · 法律法规转致](条文补录1001.lean#L91) · [第 45 条 · 罚款区间](条文补录001.lean#L397) · [第 46 条 · 罚款区间](条文补录001.lean#L410) · [第 47 条 · 罚款区间](条文补录001.lean#L426) · [第 48 条 · 罚款区间](条文补录001.lean#L441) · [第 49 条 · 罚款区间](条文补录001.lean#L455) · [第 50 条 · 罚款区间](条文补录001.lean#L468) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 52 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 53 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 54 条 · 何时开始施行](条文补录001.lean#L481) |
| [扬州市儿童友好城市建设促进条例](原文/扬州市儿童友好城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L336) · [3](扬州市儿童友好城市建设促进条例.lean#L11) · [4](扬州市儿童友好城市建设促进条例.lean#L34) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 8 条 · 并列三项任务](条文补录1101.lean#L182) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 12 条 · 并列四项任务](条文补录1101.lean#L195) · [第 13 条 · 并列三项任务](条文补录1101.lean#L208) · [第 14 条 · 各级职责](条文补录701.lean#L66) · [第 15 条 · 办理程度核对](条文补录2501.lean#L65) · [第 16 条 · 并列三项任务](条文补录1101.lean#L221) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 18 条 · 数量下限](条文补录101.lean#L132) · [第 19 条 · 义务](行为规范001.lean#L174) · [第 20 条 · 工作措施与目标分列核对](条文补录14804.lean#L12) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 23 条 · 组织开展活动](条文补录1701.lean#L64) · [第 24 条 · 鼓励事项](条文补录1501.lean#L152) · [第 25 条 · 清单义务适用](条文补录2001.lean#L55) · [第 26 条 · 立即办理](条文补录1201.lean#L39) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 29 条 · 何时开始施行](条文补录001.lean#L494) |
| [扬州市公园条例](原文/扬州市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](扬州市公园条例.lean#L64) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 决定审批主体](条文补录2201.lean#L64) · [第 6 条 · 义务](行为规范001.lean#L181) · [第 7 条 · 义务](行为规范001.lean#L185) · [第 8 条 · 分句条件禁止](条文补录601.lean#L131) · [第 9 条 · 禁止](行为规范001.lean#L189) · [第 10 条 · 条件义务](条文补录401.lean#L132) · [第 11 条 · 义务](行为规范001.lean#L193) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 13 条 · 标准规范核对](条文补录1401.lean#L39) · [第 14 条 · 分句条件义务](条文补录601.lean#L144) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 标准规范核对](条文补录1401.lean#L52) · [17](扬州市公园条例.lean#L83) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 19 条 · 职责分工事项](条文补录801.lean#L131) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L197) · [第 22 条 · 分项义务](条文补录301.lean#L353) · [第 23 条 · 义务](行为规范001.lean#L201) · [第 24 条 · 义务](行为规范001.lean#L205) · [第 25 条 · 义务](行为规范001.lean#L209) · [第 26 条 · 立即办理](条文补录1201.lean#L52) · [第 27 条 · 义务](行为规范001.lean#L213) · [第 28 条 · 条件义务](条文补录401.lean#L145) · [第 29 条 · 分句条件义务](条文补录601.lean#L157) · [第 30 条 · 数量下限](条文补录101.lean#L151) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 32 条 · 义务](行为规范001.lean#L217) · [第 33 条 · 并列行为核对](条文补录2301.lean#L54) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [35](扬州市公园条例.lean#L11) · [第 36 条 · 规定要求核对](条文补录1401.lean#L65) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 38 条 · 条件义务](条文补录401.lean#L158) · [39](扬州市公园条例.lean#L28) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 41 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 42 条 · 禁止行为](条文补录001.lean#L507) · [第 43 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 44 条 · 任一情形](条文补录001.lean#L531) · [第 45 条 · 罚款区间](条文补录001.lean#L547) · [第 46 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 47 条 · 罚款区间](数值规则.lean#L82) · [第 48 条 · 罚款区间](条文补录001.lean#L560) · [第 49 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 51 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 52 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 53 条 · 何时开始施行](条文补录14201.lean#L42) |
| [扬州市农贸市场管理条例](原文/扬州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 6 条 · 会同办理](条文补录1201.lean#L65) · [7](扬州市农贸市场管理条例.lean#L56) · [第 8 条 · 并列两项任务](条文补录1101.lean#L234) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [10](扬州市农贸市场管理条例.lean#L11) · [第 11 条 · 数量下限](条文补录101.lean#L163) · [12](扬州市农贸市场管理条例.lean#L81) · [13](扬州市农贸市场管理条例.lean#L106) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 15 条 · 数量下限](条文补录101.lean#L183) · [16](扬州市农贸市场管理条例.lean#L30) · [第 17 条 · 义务](行为规范001.lean#L224) · [第 18 条 · 义务](行为规范001.lean#L228) · [第 19 条 · 义务](行为规范001.lean#L232) · [第 20 条 · 义务](行为规范001.lean#L236) · [第 21 条 · 义务](行为规范001.lean#L240) · [第 22 条 · 义务](行为规范001.lean#L244) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 24 条 · 义务](行为规范001.lean#L248) · [第 25 条 · 义务](行为规范001.lean#L252) · [第 26 条 · 义务](行为规范001.lean#L256) · [第 27 条 · 义务](行为规范001.lean#L260) · [第 28 条 · 及时办理](条文补录1201.lean#L78) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 30 条 · 罚款区间](条文补录001.lean#L577) · [第 31 条 · 罚款区间](条文补录001.lean#L595) · [第 32 条 · 罚款区间](数值规则.lean#L95) · [第 33 条 · 罚款区间](条文补录001.lean#L611) · [第 34 条 · 罚款区间](条文补录001.lean#L628) · [第 35 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 36 条 · 法律法规转致](条文补录1001.lean#L130) · [第 37 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 38 条 · 何时开始施行](条文补录14201.lean#L56) |
| [扬州市制定地方性法规条例](原文/扬州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 12 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 13 条 · 分句条件义务](条文补录601.lean#L170) · [第 14 条 · 协调关系核对](条文补录2701.lean#L38) · [第 15 条 · 条件义务](条文补录401.lean#L171) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 17 条 · 可选行为记录](条文补录9901.lean#L31) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 19 条 · 同一记录办理事项核对](条文补录14802.lean#L11) · [第 20 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 21 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 22 条 · 按项核对地方立法事项](条文补录9301.lean#L80) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 25 条 · 数量下限](条文补录101.lean#L207) · [第 26 条 · 派员职责核对](条文补录2801.lean#L26) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 30 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 32 条 · 过半数](条文补录101.lean#L222) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 35 条 · 条件许可行为](条文补录901.lean#L51) · [第 36 条 · 条件义务](条文补录401.lean#L184) · [第 37 条 · 决定审批主体](条文补录2201.lean#L77) · [38](扬州市制定地方性法规条例.lean#L11) · [第 39 条 · 阶段义务](条文补录501.lean#L93) · [第 40 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 41 条 · 制定编制主体](条文补录2201.lean#L90) · [第 42 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 43 条 · 派员职责核对](条文补录2801.lean#L39) · [第 44 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 45 条 · 条件义务](条文补录401.lean#L197) · [第 46 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 47 条 · 报告报送要求](条文补录2401.lean#L24) · [第 48 条 · 数量下限](条文补录101.lean#L235) · [第 49 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 50 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 51 条 · 会议议程入口核对](条文补录5101.lean#L40) · [52](扬州市制定地方性法规条例.lean#L32) · [第 53 条 · 暂缓表决记录](条文补录9901.lean#L50) · [第 54 条 · 过半数](条文补录101.lean#L250) · [第 55 条 · 可选决策程序](条文补录3101.lean#L96) · [第 56 条 · 可选决策程序](条文补录3101.lean#L110) · [第 57 条 · 日数余量](条文补录001.lean#L646) · [第 58 条 · 经指定机关办理的程序前提](条文补录29201.lean#L26) · [第 59 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 60 条 · 期限余量](数值规则.lean#L111) · [第 61 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 62 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 63 条 · 决定审批主体](条文补录2201.lean#L103) · [第 64 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 65 条 · 日数余量](条文补录001.lean#L659) · [第 66 条 · 数量下限](条文补录101.lean#L263) · [第 67 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 68 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 69 条 · 条件义务](条文补录401.lean#L210) · [第 70 条 · 报告报送要求](条文补录2401.lean#L37) · [第 71 条 · 阶段义务](条文补录501.lean#L106) · [第 72 条 · 主体许可行为](条文补录901.lean#L64) · [第 73 条 · 及时办理](条文补录1201.lean#L91) · [第 74 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 75 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 76 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 77 条 · 加强工作](条文补录1701.lean#L77) · [第 78 条 · 何时开始施行](条文补录14201.lean#L70) |
| [扬州市城市书房条例](原文/扬州市城市书房条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202210/t20221010_1191660.shtml) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录48101.lean#L39) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录48101.lean#L68) · [第 3 条 · 正向行为及其限定核对](条文补录48101.lean#L97) · [第 4 条 · 各级职责](条文补录48101.lean#L142) · [第 5 条 · 直接负责事项](条文补录48101.lean#L165) · [第 6 条 · 许可条件与完整事项](条文补录48101.lean#L191) · [第 7 条 · 对字限定与同案行为核对](条文补录48101.lean#L214) · [第 8 条 · 遵照依据核对](条文补录48101.lean#L240) · [第 9 条 · 分句条件禁止](条文补录48101.lean#L279) · [第 10 条 · 依明示要求办理](条文补录48101.lean#L303) · [第 11 条 · 分工和事项分别核对](条文补录48101.lean#L325) · [第 12 条 · 单项政策用词核对](条文补录48101.lean#L349) · [第 13 条 · 按引导语核对前两项的归属](条文补录48101.lean#L378) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录48101.lean#L406) · [第 15 条 · 分项义务](条文补录48101.lean#L453) · [第 16 条 · 逐项禁止与行为发生核对](条文补录48101.lean#L532) · [第 17 条 · 并列原则分项复核](条文补录48101.lean#L558) · [第 18 条 · 办理管理主体](条文补录48101.lean#L584) · [第 19 条 · 分项义务](条文补录48101.lean#L477) · [第 20 条 · 同一记录办理事项核对](条文补录48101.lean#L607) · [第 21 条 · 决定审批主体](条文补录48101.lean#L634) · [第 22 条 · 按项核对办理要求](条文补录48101.lean#L658) · [第 23 条 · 遵照依据核对](条文补录48101.lean#L253) · [第 24 条 · 明示应办分句的履行与缺失](条文补录48101.lean#L683) · [第 25 条 · 分项核对（监督对象）](条文补录48101.lean#L712) · [26](扬州市城市书房条例.lean#L16) · [第 27 条 · 制定文件](条文补录48101.lean#L740) · [第 28 条 · 任一情形](条文补录48101.lean#L765) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录48101.lean#L423) · [第 30 条 · 分项义务](条文补录48101.lean#L499) · [第 31 条 · 同一办理主体的机构身份与职责记录](条文补录48101.lean#L792) · [第 32 条 · 正向行为及其限定核对](条文补录48101.lean#L113) · [第 33 条 · 义务限定核对·行为方式](条文补录48101.lean#L821) · [第 34 条 · 鼓励事项](条文补录48101.lean#L853) · [第 35 条 · 分项禁止](条文补录48101.lean#L880) · [第 36 条 · 依法履行事项核对](条文补录48101.lean#L915) · [第 37 条 · 何时开始施行](条文补录48101.lean#L941) |
| [扬州市大运河文化遗产保护条例](原文/扬州市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 6 条 · 层级履行核对](条文补录4701.lean#L58) · [第 7 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 8 条 · 并列义务](条文补录401.lean#L223) · [第 9 条 · 义务](行为规范001.lean#L267) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 义务](行为规范001.lean#L271) · [第 12 条 · 层级履行核对](条文补录4701.lean#L73) · [第 13 条 · 层级履行核对](条文补录4701.lean#L88) · [第 14 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [15](扬州市大运河文化遗产保护条例.lean#L11) · [第 16 条 · 期限余量](数值规则.lean#L124) · [第 17 条 · 条件义务](条文补录401.lean#L236) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 19 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 21 条 · 层级履行核对](条文补录4701.lean#L103) · [第 22 条 · 义务](行为规范001.lean#L275) · [23](扬州市大运河文化遗产保护条例.lean#L28) · [第 24 条 · 条件义务](条文补录401.lean#L249) · [第 25 条 · 禁止行为](条文补录001.lean#L672) · [第 26 条 · 并列四项任务](条文补录1101.lean#L247) · [第 27 条 · 会同职责核对](条文补录2801.lean#L52) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 29 条 · 并列两项任务](条文补录1101.lean#L260) · [第 30 条 · 层级履行核对](条文补录4701.lean#L118) · [第 31 条 · 支持事项](条文补录1501.lean#L166) · [第 32 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 34 条 · 层级履行核对](条文补录4701.lean#L133) · [第 35 条 · 义务](行为规范001.lean#L279) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 37 条 · 义务](行为规范001.lean#L283) · [第 38 条 · 义务](行为规范001.lean#L287) · [第 39 条 · 并列四项任务](条文补录1101.lean#L273) · [第 40 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 41 条 · 依法许可事项核对](条文补录5501.lean#L26) · [第 42 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 43 条 · 罚款区间](条文补录001.lean#L692) · [第 44 条 · 罚款区间](条文补录001.lean#L705) · [第 45 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 46 条 · 法律法规转致](条文补录1001.lean#L143) · [第 47 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 48 条 · 何时开始施行](条文补录14201.lean#L84) |
| [扬州市居家养老服务条例](原文/扬州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L374) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 5 条 · 分项义务](条文补录301.lean#L391) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 8 条 · 义务](行为规范001.lean#L294) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 10 条 · 并列三项任务](条文补录1101.lean#L286) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 15 条 · 鼓励事项](条文补录1501.lean#L180) · [第 16 条 · 义务](行为规范001.lean#L298) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 18 条 · 义务](行为规范001.lean#L302) · [第 19 条 · 义务](行为规范001.lean#L306) · [第 20 条 · 会同办理](条文补录1201.lean#L104) · [第 21 条 · 义务](行为规范001.lean#L310) · [第 22 条 · 义务](行为规范001.lean#L314) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [25](扬州市居家养老服务条例.lean#L11) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 27 条 · 禁止](行为规范001.lean#L318) · [第 28 条 · 条件义务](条文补录401.lean#L262) · [第 29 条 · 并列两项任务](条文补录1101.lean#L299) · [第 30 条 · 并列三项任务](条文补录1101.lean#L312) · [31](扬州市居家养老服务条例.lean#L26) · [第 32 条 · 并列两项任务](条文补录1101.lean#L325) · [第 33 条 · 条件义务](条文补录401.lean#L275) · [第 34 条 · 并列两项任务](条文补录1101.lean#L338) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 36 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 37 条 · 义务](行为规范001.lean#L322) · [第 38 条 · 义务](行为规范001.lean#L326) · [第 39 条 · 义务](行为规范001.lean#L330) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 41 条 · 罚款区间](条文补录001.lean#L718) · [第 42 条 · 罚款区间](数值规则.lean#L139) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 44 条 · 法律法规转致](条文补录1001.lean#L182) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 46 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 47 条 · 何时开始施行](条文补录14201.lean#L98) |
| [扬州市市区停车场建设和管理条例](原文/扬州市市区停车场建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L337) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 分项义务](条文补录301.lean#L414) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L126) · [9](扬州市市区停车场建设和管理条例.lean#L11) · [第 10 条 · 适应关系核对](条文补录2701.lean#L64) · [第 11 条 · 限定方式与履行义务](条文补录13801.lean#L45) · [第 12 条 · 标准规范核对](条文补录1401.lean#L78) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 14 条 · 普遍禁止](条文补录701.lean#L118) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 16 条 · 可选办理方式](条文补录3101.lean#L138) · [第 17 条 · 条件义务](条文补录401.lean#L288) · [第 18 条 · 条件义务](条文补录401.lean#L301) · [19](扬州市市区停车场建设和管理条例.lean#L35) · [第 20 条 · 明示主体的整句选择办理](条文补录14901.lean#L28) · [第 21 条 · 加强工作](条文补录1701.lean#L90) · [第 22 条 · 期限余量](数值规则.lean#L152) · [第 23 条 · 分项义务](条文补录301.lean#L437) · [第 24 条 · 分项义务](条文补录301.lean#L458) · [第 25 条 · 制定编制主体](条文补录2201.lean#L116) · [第 26 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 27 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 28 条 · 社会公开](条文补录1201.lean#L117) · [第 29 条 · 义务](行为规范001.lean#L341) · [第 30 条 · 条件义务](条文补录401.lean#L314) · [第 31 条 · 制定编制主体](条文补录2201.lean#L129) · [第 32 条 · 分项义务](条文补录301.lean#L479) · [第 33 条 · 禁止行为](条文补录001.lean#L731) · [第 34 条 · 统筹职责核对](条文补录2801.lean#L65) · [第 35 条 · 义务](行为规范001.lean#L345) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 38 条 · 义务](行为规范001.lean#L349) · [第 39 条 · 义务](行为规范001.lean#L353) · [第 40 条 · 义务](行为规范001.lean#L357) · [第 41 条 · 并列三项任务](条文补录1101.lean#L351) · [第 42 条 · 义务](行为规范001.lean#L361) · [第 43 条 · 义务](行为规范001.lean#L365) · [第 44 条 · 条件许可行为](条文补录901.lean#L77) · [第 45 条 · 同版引款前件](条文补录10201.lean#L30) · [第 46 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L47) · [第 47 条 · 罚款区间](条文补录001.lean#L750) · [第 48 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L65) · [第 49 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 50 条 · 罚款区间](条文补录001.lean#L767) · [第 51 条 · 任一情形](条文补录001.lean#L780) · [第 52 条 · 法律法规转致](条文补录1001.lean#L195) · [第 53 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 54 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 55 条 · 何时开始施行](条文补录14201.lean#L112) |
| [扬州市扬尘污染防治条例](原文/扬州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L500) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 层级职责核对](条文补录4701.lean#L148) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 义务](行为规范001.lean#L372) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L28) · [11](扬州市扬尘污染防治条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L376) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 14 条 · 分句条件义务](条文补录601.lean#L183) · [第 15 条 · 清单义务适用](条文补录2001.lean#L83) · [第 16 条 · 清单义务适用](条文补录2001.lean#L97) · [第 17 条 · 清单义务适用](条文补录2001.lean#L111) · [第 18 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 19 条 · 清单义务适用](条文补录2001.lean#L125) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 22 条 · 清单义务适用](条文补录2001.lean#L139) · [第 23 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 25 条 · 并列两项任务](条文补录1101.lean#L364) · [第 26 条 · 及时办理](条文补录1201.lean#L130) · [第 27 条 · 组织职责核对](条文补录2801.lean#L78) · [第 28 条 · 义务](行为规范001.lean#L380) · [第 29 条 · 义务](行为规范001.lean#L384) · [第 30 条 · 并列义务](条文补录401.lean#L327) · [第 31 条 · 罚款区间](条文补录001.lean#L799) · [第 32 条 · 罚款区间](条文补录001.lean#L812) · [第 33 条 · 罚款区间](数值规则.lean#L173) · [第 34 条 · 罚款区间](条文补录001.lean#L827) · [第 35 条 · 罚款区间](条文补录001.lean#L840) · [第 36 条 · 罚款区间](条文补录001.lean#L856) · [第 37 条 · 罚款区间](条文补录001.lean#L873) · [38](扬州市扬尘污染防治条例.lean#L30) · [第 39 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 41 条 · 法律法规转致](条文补录1001.lean#L221) · [第 42 条 · 何时开始施行](条文补录14201.lean#L126) |
| [扬州市文明行为促进条例](原文/扬州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 并列义务](条文补录401.lean#L340) · [第 7 条 · 义务](行为规范001.lean#L391) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 9 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 11 条 · 鼓励事项](条文补录1501.lean#L194) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 13 条 · 单项政策用词核对](条文补录14805.lean#L10) · [第 14 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L143) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L130) · [第 18 条 · 分句条件义务](条文补录601.lean#L196) · [19](扬州市文明行为促进条例.lean#L11) · [第 20 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 25 条 · 义务](行为规范001.lean#L395) · [第 26 条 · 并列公开核对](条文补录2301.lean#L68) · [第 27 条 · 义务](行为规范001.lean#L399) · [第 28 条 · 加强工作](条文补录1701.lean#L103) · [第 29 条 · 义务](行为规范001.lean#L403) · [第 30 条 · 按引导语核对前两项义务](条文补录16301.lean#L147) · [第 31 条 · 及时办理](条文补录1201.lean#L143) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 33 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 35 条 · 义务](行为规范001.lean#L407) · [第 36 条 · 鼓励事项](条文补录1501.lean#L208) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 38 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 39 条 · 罚款区间](数值规则.lean#L186) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [41](扬州市文明行为促进条例.lean#L33) · [第 42 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 43 条 · 何时开始施行](条文补录14201.lean#L140) |
| [扬州市旅游促进条例](原文/扬州市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L516) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 4 条 · 并列两项任务](条文补录1101.lean#L377) · [第 5 条 · 主体许可行为](条文补录901.lean#L90) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 明确事项核对](条文补录3001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L414) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L77) · [第 10 条 · 阶段义务](条文补录501.lean#L119) · [第 11 条 · 义务](行为规范001.lean#L418) · [第 12 条 · 阶段义务](条文补录501.lean#L132) · [第 13 条 · 加强工作](条文补录1701.lean#L116) · [第 14 条 · 义务](行为规范001.lean#L422) · [第 15 条 · 并列两项任务](条文补录1101.lean#L390) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 22 条 · 鼓励事项](条文补录1501.lean#L236) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 24 条 · 职责分工事项](条文补录801.lean#L221) · [第 25 条 · 鼓励事项](条文补录1501.lean#L250) · [第 26 条 · 层级履行核对](条文补录4701.lean#L163) · [第 27 条 · 并列两项任务](条文补录1101.lean#L403) · [第 28 条 · 并列两项任务](条文补录1101.lean#L416) · [第 29 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 30 条 · 制定文件](条文补录1601.lean#L220) · [31](扬州市旅游促进条例.lean#L11) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 33 条 · 层级职责核对](条文补录4701.lean#L178) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 35 条 · 义务](行为规范001.lean#L426) · [第 36 条 · 条件义务](条文补录401.lean#L353) · [第 37 条 · 鼓励事项](条文补录1501.lean#L264) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 40 条 · 会同办理](条文补录1201.lean#L156) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 42 条 · 义务](行为规范001.lean#L430) · [第 43 条 · 并列两项任务](条文补录1101.lean#L429) · [第 44 条 · 并列三项任务](条文补录1101.lean#L442) · [第 45 条 · 条件下的两项禁止](条文补录601.lean#L209) · [46](扬州市旅游促进条例.lean#L29) · [第 47 条 · 法律法规转致](条文补录1001.lean#L234) · [第 48 条 · 责令事项核对](条文补录2601.lean#L12) · [第 49 条 · 责令事项核对](条文补录2601.lean#L26) · [第 50 条 · 罚款区间](数值规则.lean#L202) · [第 51 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 52 条 · 何时开始施行](条文补录14201.lean#L154) |
| [扬州市河道管理条例](原文/扬州市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349) | 41 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 义务](行为规范001.lean#L437) · [第 6 条 · 职责分工事项](条文补录801.lean#L236) · [第 7 条 · 义务](行为规范001.lean#L441) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 11 条 · 组织实施主体](条文补录2201.lean#L142) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 14 条 · 并列两项任务](条文补录1101.lean#L455) · [第 15 条 · 普遍禁止](条文补录701.lean#L131) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 17 条 · 分句条件义务](条文补录601.lean#L222) · [第 18 条 · 组织实施主体](条文补录2201.lean#L155) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 20 条 · 会同办理](条文补录1201.lean#L169) · [第 21 条 · 组织活动](条文补录1701.lean#L142) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 23 条 · 规定要求核对](条文补录1401.lean#L91) · [第 24 条 · 标准规范核对](条文补录1401.lean#L104) · [25](扬州市河道管理条例.lean#L11) · [第 26 条 · 阶段义务](条文补录501.lean#L145) · [第 27 条 · 分句条件义务](条文补录601.lean#L235) · [第 28 条 · 禁止行为](条文补录001.lean#L886) · [第 29 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 30 条 · 罚款区间](数值规则.lean#L215) · [31](扬州市河道管理条例.lean#L33) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 33 条 · 任一情形](条文补录001.lean#L907) · [第 34 条 · 责令事项核对](条文补录2601.lean#L40) · [第 35 条 · 分句条件义务](条文补录601.lean#L248) · [第 36 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 38 条 · 法律法规转致](条文补录1001.lean#L247) · [第 39 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [40](扬州市河道管理条例.lean#L63) · [第 41 条 · 何时开始施行](条文补录14201.lean#L168) |
| [扬州市海绵城市建设管理条例](原文/扬州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L532) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 5 条 · 职责分工事项](条文补录801.lean#L251) · [第 6 条 · 主体权利行使](条文补录901.lean#L103) · [第 7 条 · 分句条件义务](条文补录601.lean#L261) · [第 8 条 · 义务](行为规范001.lean#L448) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 10 条 · 分句条件义务](条文补录601.lean#L274) · [11](扬州市海绵城市建设管理条例.lean#L11) · [第 12 条 · 阶段义务](条文补录501.lean#L158) · [第 13 条 · 义务](行为规范001.lean#L452) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 16 条 · 条件禁止](条文补录401.lean#L366) · [第 17 条 · 分句条件义务](条文补录601.lean#L287) · [第 18 条 · 义务](行为规范001.lean#L456) · [第 19 条 · 层级履行核对](条文补录4701.lean#L193) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L164) · [第 21 条 · 法律法规转致](条文补录1001.lean#L260) · [第 22 条 · 罚款区间](数值规则.lean#L228) · [23](扬州市海绵城市建设管理条例.lean#L33) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 25 条 · 职责分工事项](条文补录801.lean#L266) · [第 26 条 · 何时开始施行](条文补录001.lean#L924) |
| [扬州市消防条例](原文/扬州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L550) · [第 3 条 · 明示工作方针与协调关系](条文补录25101.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L25) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 7 条 · 并列四项任务](条文补录1101.lean#L468) · [第 8 条 · 义务](行为规范001.lean#L463) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 10 条 · 列举情形之一](条文补录301.lean#L566) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 12 条 · 条件义务](条文补录401.lean#L379) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 14 条 · 鼓励事项](条文补录1501.lean#L278) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 16 条 · 村居委员会职责](条文补录701.lean#L144) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [18](扬州市消防条例.lean#L63) · [第 19 条 · 义务](行为规范001.lean#L467) · [第 20 条 · 数量下限](条文补录101.lean#L276) · [第 21 条 · 义务](行为规范001.lean#L471) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 26 条 · 依规办理核对](条文补录3801.lean#L40) · [第 27 条 · 办理程度核对](条文补录2501.lean#L91) · [28](扬州市消防条例.lean#L11) · [第 29 条 · 条件下的义务与禁止](条文补录601.lean#L300) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 31 条 · 并列行为核对](条文补录2301.lean#L82) · [32](扬州市消防条例.lean#L35) · [第 33 条 · 规定要求核对](条文补录1401.lean#L117) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 35 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 36 条 · 并列义务](条文补录401.lean#L392) · [第 37 条 · 义务](行为规范001.lean#L475) · [第 38 条 · 并列三项任务](条文补录1101.lean#L481) · [第 39 条 · 提前量](条文补录101.lean#L287) · [40](扬州市消防条例.lean#L88) · [第 41 条 · 义务](行为规范001.lean#L479) · [第 42 条 · 义务](行为规范001.lean#L483) · [第 43 条 · 法律法规转致](条文补录1001.lean#L286) · [第 44 条 · 罚款区间](条文补录001.lean#L937) · [第 45 条 · 罚款区间](条文补录001.lean#L954) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 47 条 · 职责分工事项](条文补录801.lean#L281) · [第 48 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [49](施行日期.lean#L1) |
| [扬州市生活垃圾分类管理条例](原文/扬州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L587) · [第 3 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 6 条 · 分项义务](条文补录301.lean#L604) · [第 7 条 · 村居委员会职责](条文补录701.lean#L170) · [第 8 条 · 义务](行为规范001.lean#L490) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 11 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L494) · [第 13 条 · 分句条件义务](条文补录601.lean#L326) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 15 条 · 禁止](行为规范001.lean#L498) · [第 16 条 · 规定要求核对](条文补录1401.lean#L130) · [第 17 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 18 条 · 加强工作](条文补录1701.lean#L155) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 21 条 · 普遍义务](条文补录701.lean#L183) · [22](扬州市生活垃圾分类管理条例.lean#L11) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 24 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 25 条 · 分项义务](条文补录301.lean#L626) · [第 26 条 · 主体许可行为](条文补录901.lean#L116) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 28 条 · 分项义务](条文补录301.lean#L644) · [29](扬州市生活垃圾分类管理条例.lean#L29) · [第 30 条 · 分项义务](条文补录301.lean#L664) · [第 31 条 · 许可条件与方式](条文补录2101.lean#L90) · [第 32 条 · 鼓励事项](条文补录1501.lean#L292) · [第 33 条 · 并列原则分项复核](条文补录5901.lean#L101) · [第 34 条 · 条件义务](条文补录401.lean#L405) · [第 35 条 · 许可条件与方式](条文补录2101.lean#L103) · [第 36 条 · 义务](行为规范001.lean#L502) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 38 条 · 并列三项任务](条文补录1101.lean#L494) · [第 39 条 · 并列两项任务](条文补录1101.lean#L507) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 41 条 · 义务](行为规范001.lean#L506) · [第 42 条 · 社会公开](条文补录1201.lean#L182) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 44 条 · 罚款区间](条文补录001.lean#L967) · [第 45 条 · 罚款区间](数值规则.lean#L241) · [第 46 条 · 罚款区间](条文补录001.lean#L982) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 48 条 · 法律法规转致](条文补录1001.lean#L325) · [第 49 条 · 职责分工事项](条文补录801.lean#L296) · [第 50 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 51 条 · 何时开始施行](条文补录14201.lean#L182) |
| [扬州市畜禽养殖污染防治条例](原文/扬州市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 7 条 · 并列依据核对](条文补录2301.lean#L96) · [8](扬州市畜禽养殖污染防治条例.lean#L11) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 会同职责核对](条文补录2801.lean#L117) · [第 11 条 · 义务](行为规范001.lean#L513) · [第 12 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L80) · [第 13 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [14](扬州市畜禽养殖污染防治条例.lean#L47) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 17 条 · 鼓励支持职责核对](条文补录2801.lean#L130) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 19 条 · 符合要求核对](条文补录3801.lean#L54) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 21 条 · 标准规范核对](条文补录1401.lean#L143) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 23 条 · 法律法规转致](条文补录1001.lean#L338) · [第 24 条 · 罚款区间](条文补录001.lean#L998) · [第 25 条 · 罚款区间](数值规则.lean#L255) · [第 26 条 · 罚款区间](条文补录001.lean#L1012) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 28 条 · 罚款区间](条文补录001.lean#L1025) · [第 29 条 · 罚款区间](条文补录001.lean#L1039) · [第 30 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 31 条 · 何时开始施行](条文补录001.lean#L1052) |
| [扬州市老年人优待条例](原文/扬州市老年人优待条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38) | 46 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 4 条 · 村居委员会职责](条文补录701.lean#L196) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 7 条 · 鼓励事项](条文补录1501.lean#L306) · [第 8 条 · 分句条件义务](条文补录601.lean#L339) · [9](扬州市老年人优待条例.lean#L11) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 12 条 · 支持事项](条文补录1501.lean#L320) · [第 13 条 · 义务](行为规范001.lean#L520) · [第 14 条 · 义务](行为规范001.lean#L524) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 16 条 · 会同办理](条文补录1201.lean#L195) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L198) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 19 条 · 义务](行为规范001.lean#L528) · [第 20 条 · 并列两项任务](条文补录1101.lean#L520) · [第 21 条 · 并列两项任务](条文补录1101.lean#L533) · [第 22 条 · 主体许可行为](条文补录901.lean#L129) · [第 23 条 · 数量下限](条文补录101.lean#L304) · [第 24 条 · 未满周岁](条文补录101.lean#L316) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 26 条 · 鼓励事项](条文补录1501.lean#L334) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 28 条 · 明示途径核对](条文补录2701.lean#L129) · [第 29 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 30 条 · 义务](行为规范001.lean#L532) · [第 31 条 · 阶段义务](条文补录501.lean#L171) · [第 32 条 · 标准规范核对](条文补录1401.lean#L156) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [35](扬州市老年人优待条例.lean#L30) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 37 条 · 阶段义务](条文补录501.lean#L184) · [第 38 条 · 主体许可行为](条文补录901.lean#L142) · [第 39 条 · 鼓励事项](条文补录1501.lean#L348) · [第 40 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 42 条 · 法律法规转致](条文补录1001.lean#L351) · [第 43 条 · 责令事项核对](条文补录2601.lean#L54) · [第 44 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 45 条 · 职责分工事项](条文补录801.lean#L326) · [第 46 条 · 何时开始施行](条文补录001.lean#L1065) |
| [扬州市蜀冈-瘦西湖风景名胜区保护条例](原文/扬州市蜀冈-瘦西湖风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 义务](行为规范001.lean#L539) · [第 5 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L543) · [第 7 条 · 主体许可行为](条文补录901.lean#L155) · [8](扬州市蜀冈-瘦西湖风景名胜区保护条例.lean#L11) · [第 9 条 · 分句条件义务](条文补录601.lean#L352) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 12 条 · 层级履行核对](条文补录4701.lean#L208) · [第 13 条 · 义务](行为规范001.lean#L547) · [第 14 条 · 普遍禁止](条文补录701.lean#L235) · [第 15 条 · 前件和对应事项之事后办理](条文补录19501.lean#L80) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 17 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 18 条 · 办理程度核对](条文补录2501.lean#L104) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 20 条 · 义务](行为规范001.lean#L551) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [22](扬州市蜀冈-瘦西湖风景名胜区保护条例.lean#L38) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 24 条 · 标准规范核对](条文补录1401.lean#L169) · [第 25 条 · 义务](行为规范001.lean#L555) · [第 26 条 · 公告发布主体](条文补录2201.lean#L168) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 29 条 · 禁止行为](条文补录001.lean#L1078) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 33 条 · 周期办理](条文补录1201.lean#L208) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 35 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 37 条 · 规定要求核对](条文补录1401.lean#L182) · [第 38 条 · 禁止行为](条文补录001.lean#L1100) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 40 条 · 法律法规转致](条文补录1001.lean#L364) · [第 41 条 · 罚款区间](条文补录001.lean#L1121) · [第 42 条 · 罚款区间](条文补录001.lean#L1134) · [第 43 条 · 罚款区间](条文补录001.lean#L1147) · [第 44 条 · 罚款区间](数值规则.lean#L268) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 46 条 · 何时开始施行](条文补录001.lean#L1160) |
| [扬州市非物质文化遗产保护条例](原文/扬州市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L685) · [第 3 条 · 加强工作](条文补录1701.lean#L168) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L248) · [第 5 条 · 组织活动](条文补录1701.lean#L181) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 义务](行为规范001.lean#L24) · [11](扬州市非物质文化遗产保护条例.lean#L11) · [12](扬州市非物质文化遗产保护条例.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L28) · [第 14 条 · 条件义务](条文补录401.lean#L418) · [第 15 条 · 支持职责核对](条文补录2801.lean#L156) · [第 16 条 · 义务](行为规范001.lean#L32) · [第 17 条 · 义务](行为规范001.lean#L36) · [第 18 条 · 并列两项任务](条文补录1101.lean#L546) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 20 条 · 鼓励事项](条文补录1501.lean#L362) · [第 21 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 22 条 · 何时开始施行](条文补录14201.lean#L196) |
| [扬州市高技能人才发展促进条例](原文/扬州市高技能人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [2](扬州市高技能人才发展促进条例.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 7 条 · 支持事项](条文补录1501.lean#L376) · [第 8 条 · 支持事项](条文补录1501.lean#L390) · [第 9 条 · 支持事项](条文补录1501.lean#L404) · [第 10 条 · 主体许可行为](条文补录901.lean#L168) · [第 11 条 · 支持事项](条文补录1501.lean#L418) · [第 12 条 · 主体许可行为](条文补录901.lean#L181) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [第 15 条 · 鼓励事项](条文补录1501.lean#L446) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 17 条 · 鼓励事项](条文补录1501.lean#L460) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L545) · [19](扬州市高技能人才发展促进条例.lean#L29) · [第 20 条 · 主体许可行为](条文补录901.lean#L194) · [第 21 条 · 明示途径核对](条文补录2701.lean#L168) · [第 22 条 · 加强工作](条文补录1701.lean#L194) · [第 23 条 · 职责分工事项](条文补录801.lean#L356) · [第 24 条 · 何时开始施行](条文补录001.lean#L1173) |
