# 荆州市地方性法规

[返回湖北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 451 / 451 个可计条号，其中 440 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [荆州古城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十七条　古城消防设施、消防通道，易燃易爆危险品的管理，应当按照消防法律法规的规定执行。古城范围内的单位和个人应当做好消防安全工作，按照要求配备必要的消防设施和器材，确保消防、救护等应急通道畅通。

[第 27 条 · 第二句中保持消防、救护应急通道畅通的义务 · 查看 Lean 形式化](荆州古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句中保持消防、救护应急通道畅通的义务。古城范围内的单位和个人均须保持所列应急通道畅通。本模型把地点、主体类型及两类通道的畅通状态作为已知事实，仅判定所列通道义务是否存在缺项 -/
inductive AccessDutySubject where
  | organization
  | individual
  | other
  deriving DecidableEq

def meetsEmergencyAccessDuty (inAncientCity : Bool) (subject : AccessDutySubject)
    (fireAccessClear ambulanceAccessClear : Bool) : Bool :=
  !(inAncientCity && (subject == .organization || subject == .individual)) ||
    (fireAccessClear && ambulanceAccessClear)

theorem blockedAccessViolatesDuty (subject : AccessDutySubject)
    (covered : subject = .organization ∨ subject = .individual)
    (fireAccessClear ambulanceAccessClear : Bool)
    (blocked : fireAccessClear = false ∨ ambulanceAccessClear = false) :
    meetsEmergencyAccessDuty true subject fireAccessClear ambulanceAccessClear = false := by
  rcases covered with h | h <;> subst subject <;>
    rcases blocked with h | h <;> simp [meetsEmergencyAccessDuty, h]

example : meetsEmergencyAccessDuty true .organization true true = true := by decide
example : meetsEmergencyAccessDuty true .individual true false = false := by decide
example : meetsEmergencyAccessDuty false .organization false false = true := by decide
```

</details>

### [荆州市中心城区机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614)

2021年10月27日荆州市人大常委会通过，2021年11月26日湖北省人大常委会批准，2022年1月1日公布，2022年3月1日施行。

> 第二十五条　有下列情形之一的，应当免收机动车停车服务费：
> （一）停车时间不足三十分钟的车辆；
> （二）执行任务的军车、警车、消防车、救护车、救灾抢险车、邮递车、环卫车、市政设施维护维修车、殡葬车、救助管理车等；
> （三）在市人民政府批准的免费时段和场所停放的车辆；
> （四）根据有关法律、法规规定，应当免收停车服务费的车辆。

[第 25 条 · 全条 · 查看 Lean 形式化](荆州市中心城区机动车停车条例.lean#L9)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
namespace LocalLaw.«湖北省».«荆州市».«机动车停车»

/- 假定停车位于中心城区且属于本条例适用范围。时长按秒比较，
   避免将不足三十分钟与恰满三十分钟混同。其余免收事由由事实输入给出。 -/
def mustWaiveFee (durationSeconds : Nat) (qualifyingVehicleOnDuty
    governmentApprovedFreeTimeAndPlace otherwiseExemptByLaw : Bool) : Bool :=
  decide (durationSeconds < 30 * 60) || qualifyingVehicleOnDuty ||
    governmentApprovedFreeTimeAndPlace || otherwiseExemptByLaw

theorem exemptionWithoutOtherGrounds (durationSeconds : Nat) :
    mustWaiveFee durationSeconds false false false = true ↔
      durationSeconds < 30 * 60 := by
  simp [mustWaiveFee]

example : mustWaiveFee 1799 false false false = true := by decide
example : mustWaiveFee 1800 false false false = false := by decide
example : mustWaiveFee 1800 true false false = true := by decide
```

</details>

> 第四十条　本条例所称中心城区由市人民政府根据荆州市国土空间规划等确定具体区域。

[第 40 条 · 本条例所称中心城区具体区域的确定 · 查看 Lean 形式化](荆州市中心城区机动车停车条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条例所称中心城区具体区域的确定。由荆州市人民政府根据荆州市国土空间规划等确定具体区域。 -/
inductive DefiningAuthority where
  | municipalPeopleGovernment
  | other
  deriving DecidableEq

def validAreaDetermination (authority : DefiningAuthority) (basedOnSpatialPlanningAndRelatedGrounds : Bool) : Bool :=
  decide (authority = .municipalPeopleGovernment) && basedOnSpatialPlanningAndRelatedGrounds

theorem otherAuthorityInsufficient (grounds : Bool) :
    validAreaDetermination .other grounds = false := by
  cases grounds <;> decide

example : validAreaDetermination .municipalPeopleGovernment true = true := by decide
example : validAreaDetermination .municipalPeopleGovernment false = false := by decide
```

</details>

### [荆州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第五十五条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出法规案，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。

[第 55 条 · 表决未通过的法规案重新提出、议程决定与审议机关 · 查看 Lean 形式化](荆州市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决未通过的法规案重新提出、议程决定与审议机关。法规案交付全体会议表决未获通过，且提案人认为必须制定该法规的，可以按本条例规定的程序重新提出；由主席团或主任会议决定是否列入会议议程。未获市人民代表大会通过的，应当提请市人民代表大会审议决定。 -/
inductive Article55Meeting where
  | congress
  | standingCommittee
  deriving DecidableEq

inductive Article55AgendaDecisionMaker where
  | presidium
  | chairsMeeting
  | other
  deriving DecidableEq

def article55MayReintroduce
    (failedAtPlenaryVote proposerConsidersNecessary followsPrescribedProcedure : Bool) : Bool :=
  failedAtPlenaryVote && proposerConsidersNecessary && followsPrescribedProcedure

def article55MayDecideAgenda (decisionMaker : Article55AgendaDecisionMaker) : Bool :=
  decide (decisionMaker = .presidium) || decide (decisionMaker = .chairsMeeting)

def article55ReviewRequirementMet (priorMeeting reviewMeeting : Article55Meeting) : Bool :=
  !decide (priorMeeting = .congress) || decide (reviewMeeting = .congress)

def article55ResubmissionMeetsRequirements
    (failedAtPlenaryVote proposerConsidersNecessary followsPrescribedProcedure : Bool)
    (decisionMaker : Article55AgendaDecisionMaker)
    (priorMeeting reviewMeeting : Article55Meeting) : Bool :=
  article55MayReintroduce failedAtPlenaryVote proposerConsidersNecessary followsPrescribedProcedure &&
    article55MayDecideAgenda decisionMaker &&
    article55ReviewRequirementMet priorMeeting reviewMeeting

theorem article55CongressRejectionRequiresCongressReview
    (failed necessary follows : Bool) (decisionMaker : Article55AgendaDecisionMaker) :
    article55ResubmissionMeetsRequirements failed necessary follows decisionMaker
      .congress .standingCommittee = false := by
  simp [article55ResubmissionMeetsRequirements, article55ReviewRequirementMet]

example : article55ResubmissionMeetsRequirements true true true .presidium
    .congress .congress = true := by decide

example : article55ResubmissionMeetsRequirements true false true .chairsMeeting
    .standingCommittee .standingCommittee = false := by decide

example : article55ResubmissionMeetsRequirements true true true .other
    .congress .congress = false := by decide
```

</details>

### [荆州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第九条　任何单位和个人有权对违法违规养犬行为进行劝阻，可以通过12345政务服务便民热线或者直接向有关部门投诉、举报。相关部门接到投诉、举报后应当及时处理，并对投诉人、举报人的相关信息予以保密。

[第 9 条 · 相关部门接到投诉、举报后的义务 · 查看 Lean 形式化](荆州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关部门接到投诉、举报后的义务。投诉与举报任一被接收即触发及时处理和信息保密义务。 -/
def handlingAndConfidentialityRequired (complaint report : Bool) : Bool :=
  complaint || report

theorem reportTriggersDuties (complaint : Bool) :
    handlingAndConfidentialityRequired complaint true = true := by
  cases complaint <;> decide

example : handlingAndConfidentialityRequired true false = true := by decide
example : handlingAndConfidentialityRequired false false = false := by decide
```

</details>

> 第二十一条　一般管理区内饲养的犬只，因免疫、诊疗等原因确需进入重点管理区的，养犬人应当为犬只束犬链（绳）、戴嘴套或者将其装入犬袋（笼），并遵守重点管理区内的养犬行为规范。

[第 21 条 · 一般管理区内饲养且确需进入重点管理区的犬只 · 查看 Lean 形式化](荆州市养犬管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般管理区内饲养且确需进入重点管理区的犬只。在原文规定的必要进入情形中，养犬人须采取条文规定的控犬措施并遵守重点管理区的养犬行为规范。 -/
def entryRequirementsMet (keptInGeneralArea needsEntry leash muzzle carrier followsLocalRules : Bool) : Bool :=
  !(keptInGeneralArea && needsEntry) || (((leash && muzzle) || carrier) && followsLocalRules)

theorem localRulesRequired (leash muzzle carrier : Bool) :
    entryRequirementsMet true true leash muzzle carrier false = false := by
  cases leash <;> cases muzzle <;> cases carrier <;> decide

example : entryRequirementsMet true true false false true true = true := by decide
example : entryRequirementsMet true true true false false true = false := by decide
```

</details>

> 第三十二条　养犬人因违反本条例规定受到两次以上行政处罚或者未采取安全措施造成饲养犬只伤害他人的，对违法行为人五年内不予办理养犬登记。

[第 32 条 · 五年内不予办理养犬登记的事由 · 查看 Lean 形式化](荆州市养犬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 五年内不予办理养犬登记的事由。计算因违反条例而受罚的次数，并考虑未采取安全措施致犬伤人的独立事由。 -/
def fiveYearRegistrationBar (penalties : Nat) (omittedPrecautions injuryResulted : Bool) : Bool :=
  decide (2 ≤ penalties) || (omittedPrecautions && injuryResulted)

theorem twoPenaltiesTriggerBar (omittedPrecautions injuryResulted : Bool) :
    fiveYearRegistrationBar 2 omittedPrecautions injuryResulted = true := rfl

example : fiveYearRegistrationBar 1 true true = true := by decide
example : fiveYearRegistrationBar 1 true false = false := by decide
```

</details>

### [荆州市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十二条　工程施工应当符合下列扬尘污染防治一般要求：
> （一）施工工地周围按照规范要求设置硬质、连续的封闭围挡，城区主要路段、景观区域、繁华区域的施工围挡高度不小于二百五十厘米，一般路段的施工围挡高度不小于一百八十厘米；
> （二）施工工地主要道路、围挡、房屋建筑主体结构外围及其他产生扬尘污染的部位均匀安设喷雾、喷淋设施，喷雾能有效覆盖防尘区域；
> （三）实施土方、基础施工、拆除、爆破、机械剔凿作业、材料切割以及装卸、搬移物料等易产生扬尘的作业时，采取持续加压喷淋或者其他措施抑制扬尘产生；
> （四）在工地内堆放砂石、土方、建筑垃圾及其他易产生扬尘的物料，采取定期洒水等措施，四十八小时内不使用或者不清运的，采用防尘网、防尘布等措施完全覆盖；
> （五）因施工作业裸露的地面按时洒水，超过四十八小时不作业的，采取覆盖等防尘措施，超过三个月不施工的，进行绿化、铺装或者遮盖；
> （六）施工工地的出入口内侧，配备冲洗设备，有基坑开挖和土方外运的项目，设置车辆冲洗池，车辆冲洗干净后方可驶出施工工地；
> （七）施工工地的出入口、车行道路、材料加工和堆放区的地面按照规定作硬化处理，并进行洒水和清扫；
> （八）施工工地使用预拌混凝土、预拌级配碎石和预拌水稳混合料，不得在城市建成区内的施工工地现场搅拌砂浆；
> （九）法律法规规定的其他措施。

[第 12 条 · 第一项围挡高度 · 查看 Lean 形式化](荆州市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项围挡高度。城区主要路段、景观区域和繁华区域至少二百五十厘米，一般路段至少一百八十厘米。 -/
def meetsFenceHeight (specialArea : Bool) (centimeters : Nat) : Bool :=
  decide ((if specialArea then 250 else 180) ≤ centimeters)

theorem special_area_accepts_250 : meetsFenceHeight true 250 = true := by decide

example : meetsFenceHeight false 180 = true := by decide
example : meetsFenceHeight true 249 = false := by decide
example : meetsFenceHeight false 179 = false := by decide
```

</details>

> 第十四条　城市道路、地下管线等市政基础设施工程施工除符合本条例第十二条规定外，还应当采取分段开挖、分段回填的方式施工，已回填的沟槽，采取覆盖或者洒水等防尘措施。

[第 14 条 · 市政基础设施施工 · 查看 Lean 形式化](荆州市扬尘污染防治条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政基础设施施工。市政基础设施施工须满足第十二条，并分段开挖和回填，对已回填沟槽采取防尘措施。 -/
def municipalDustControls (generalControls : Bool) (segmentedExcavation : Bool) (segmentedBackfill : Bool) (hasBackfilledTrench : Bool) (trenchDustControl : Bool) : Bool :=
  generalControls && segmentedExcavation && segmentedBackfill && (!hasBackfilledTrench || trenchDustControl)

theorem municipalDustControls_with_required_conditions : municipalDustControls true true true true true = true := by decide

example : municipalDustControls true true true true true = true := by decide
example : municipalDustControls true true true true false = false := by decide
```

</details>

> 第十五条　建（构）筑物拆除工程施工除符合本条例第十二条规定外，已拆除完工的待建工地暂时不能开工建设的，应当及时覆盖，并设置硬质围墙或者围挡及醒目警示标志。

[第 15 条 · 拆除完工后暂不能开工的工地 · 查看 Lean 形式化](荆州市扬尘污染防治条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除完工后暂不能开工的工地。拆除施工符合第十二条，拆除完工后暂不能开工的工地须及时覆盖并设置硬质围墙或围挡和醒目警示标志。 -/
def demolitionSiteControls (generalControls : Bool) (completedAndDelayed : Bool) (promptCover : Bool) (hardWallOrFence : Bool) (visibleWarning : Bool) : Bool :=
  generalControls && (!completedAndDelayed || (promptCover && hardWallOrFence && visibleWarning))

theorem demolitionSiteControls_with_required_conditions : demolitionSiteControls true true true true true = true := by decide

example : demolitionSiteControls true true true true true = true := by decide
example : demolitionSiteControls true true true true false = false := by decide
```

</details>

### [荆州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第八条　公民应当维护公共环境卫生、爱护公共设施：
> （一）不随地吐痰，不随地大小便，不乱扔果皮纸屑等废弃物，不乱发小广告；
> （二）不在树木、地面、建筑物、构筑物等公共设施和文物古迹上刻画、涂写、张贴；
> （三）开展广场舞等户外活动应当合理使用场地、器材和音响设施，不噪声扰民；
> （四）不攀折花木，不占用、不毁坏公共绿地；
> （五）不高空抛物。

[第 8 条 · 第三项户外活动规范 · 查看 Lean 形式化](荆州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项户外活动规范。户外活动应合理使用场地、器材、音响设施，且不得噪声扰民。 -/
def outdoorActivityCompliant (venue equipment audio disturbingNoise : Bool) : Bool :=
  venue && equipment && audio && !disturbingNoise

theorem disturbingNoiseFails :
    outdoorActivityCompliant true true true true = false := rfl

example : outdoorActivityCompliant true true true false = true := by decide
example : outdoorActivityCompliant true false true false = false := by decide
```

</details>

> 第十三条　鼓励公民无偿献血，捐献造血干细胞、遗体和人体器官。

[第 13 条 · 鼓励事项 · 查看 Lean 形式化](荆州市文明行为促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励事项。鼓励公民无偿献血及捐献造血干细胞、遗体、人体器官。 -/
inductive JingzhouDonationKind where
  | blood | hematopoieticStemCells | body | humanOrgans | other
def jingzhouEncouragesDonation (citizen unpaidBlood : Bool) (kind : JingzhouDonationKind) : Bool :=
  citizen && match kind with
  | .blood => unpaidBlood
  | .hematopoieticStemCells | .body | .humanOrgans => true
  | .other => false
theorem jingzhouUnpaidBloodDonationIff (citizen unpaidBlood : Bool) :
    jingzhouEncouragesDonation citizen unpaidBlood .blood = true ↔ citizen = true ∧ unpaidBlood = true := by
  simp [jingzhouEncouragesDonation, Bool.and_eq_true]
example : jingzhouEncouragesDonation true true .blood = true := by decide
example : jingzhouEncouragesDonation true false .blood = false := by decide
```

</details>

> 第三十三条　对公民无偿献血、捐献造血干细胞、遗体和人体器官的，其本人和配偶、子女、父母在临床用血、人体组织及器官移植等方面，应当获得优先、优惠待遇。

[第 33 条 · 优先优惠主体及事项 · 查看 Lean 形式化](荆州市文明行为促进条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优先优惠主体及事项。规定捐献者本人、配偶、子女、父母在临床用血、人体组织及器官移植等方面应获得优先和优惠待遇。 -/
inductive JingzhouDonorRelation where
  | donor | spouse | child | parent | other
  deriving DecidableEq
inductive JingzhouPreferenceDomain where
  | clinicalBloodUse | humanTissueTransplant | organTransplant | similarMatter | unrelated
  deriving DecidableEq
def jingzhouDonationPriority (qualifyingDonation : Bool) (relation : JingzhouDonorRelation)
    (domain : JingzhouPreferenceDomain) : Bool :=
  qualifyingDonation && (relation != .other) && (domain != .unrelated)
theorem jingzhouDonorFamilyPriority (qualifyingDonation : Bool) :
    jingzhouDonationPriority qualifyingDonation .child .clinicalBloodUse = true ↔ qualifyingDonation = true := by
  cases qualifyingDonation <;> decide
example : jingzhouDonationPriority true .parent .organTransplant = true := by decide
example : jingzhouDonationPriority true .other .organTransplant = false := by decide
```

</details>

> 第三十九条　违反本条例规定，应当受到罚款行政处罚的，行为人可以向相关执法部门申请参加社会服务，经执法部门同意并完成相应社会服务的，可以依法从轻、减轻或者免除处罚。

[第 39 条 · 社会服务后的裁量条件 · 查看 Lean 形式化](荆州市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会服务后的裁量条件。对依法应受罚款的行为，经申请、执法部门同意并完成相应社会服务时，可以依法从轻、减轻或者免除处罚。 -/
def socialServiceReliefAvailable (fineApplicable applied approved completed : Bool) : Bool :=
  fineApplicable && applied && approved && completed

theorem approvalNeededForRelief (completed : Bool) :
    socialServiceReliefAvailable true true false completed = false := rfl

example : socialServiceReliefAvailable true true true true = true := by decide
example : socialServiceReliefAvailable true true true false = false := by decide
```

</details>

### [荆州市沮漳河流域保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十六条　市、区人民政府农业农村主管部门应当推行农药、化肥等农业投入品减量化使用和农业废弃物资源化利用，开展测土配方施肥，推广有机肥、高效低毒低残留农药的使用，推广生物防治、物理防治等绿色防控技术；开展废旧农用薄膜、农药包装废弃物等的回收和无害化处理，防治农业面源污染。

[第 26 条 · 农业废弃物回收处理 · 查看 Lean 形式化](荆州市沮漳河流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业废弃物回收处理。市、区农业农村主管部门开展废旧农膜、农药包装废弃物等的回收和无害化处理。 -/
def farmWasteManagement (collection : Bool) (harmlessTreatment : Bool) : Bool :=
  collection && harmlessTreatment

theorem farmWasteManagement_with_required_conditions : farmWasteManagement true true = true := by decide

example : farmWasteManagement true true = true := by decide
example : farmWasteManagement true false = false := by decide
```

</details>

> 第三十六条　市、区人民政府及其有关部门应当制定并组织实施生物多样性保护方案，在水生生物产卵场、索饵场、越冬场、洄游通道等重要栖息地采取生态环境保护修复措施。
> 加强对外来入侵物种的监测、预警和评估，根据外来入侵物种种类、危害对象、危害程度、扩散趋势等因素采取有效措施，防控外来物种入侵。
> 禁止在沮漳河流域开放水域养殖、投放外来物种或者其他非本地物种种质资源。

[第 36 条 · 生物多样性保护方案 · 查看 Lean 形式化](荆州市沮漳河流域保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生物多样性保护方案。市、区人民政府及有关部门制定并组织实施生物多样性保护方案。 -/
def biodiversityPlanDuties (planAdopted : Bool) (implementationOrganized : Bool) : Bool :=
  planAdopted && implementationOrganized

theorem biodiversityPlanDuties_with_required_conditions : biodiversityPlanDuties true true = true := by decide

example : biodiversityPlanDuties true true = true := by decide
example : biodiversityPlanDuties true false = false := by decide
```

</details>

> 第四十条　人民检察院或者法律规定的社会组织对污染沮漳河流域水环境、破坏沮漳河水生态，损害社会公共利益的行为，依法提起环境公益诉讼。

[第 40 条 · 环境公益诉讼 · 查看 Lean 形式化](荆州市沮漳河流域保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境公益诉讼。检察机关或法律规定的社会组织就污染水环境或破坏水生态并损害公共利益的行为依法提起诉讼。 -/
def riverPublicInterestSuit (eligiblePlaintiff : Bool) (waterEnvironmentalMisconduct : Bool) (publicInterestHarm : Bool) (lawfulFiling : Bool) : Bool :=
  eligiblePlaintiff && waterEnvironmentalMisconduct && publicInterestHarm && lawfulFiling

theorem riverPublicInterestSuit_with_required_conditions : riverPublicInterestSuit true true true true = true := by decide

example : riverPublicInterestSuit true true true true = true := by decide
example : riverPublicInterestSuit false true true true = false := by decide
```

</details>

### [荆州市湘鄂西苏区革命遗存保护条例](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048)

索引公布日 2021-01-01，施行日 2021-04-01。

> 第十四条　保护名录内尚未被公布为文物的革命遗存，市、县两级人民政府可以根据其历史价值和保护现状，认定或者申报相应级别的文物保护单位。

[第 14 条 · 认定或申报文物保护单位的对象 · 查看 Lean 形式化](荆州市湘鄂西苏区革命遗存保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 认定或申报文物保护单位的对象。保护名录内尚未公布为文物的革命遗存符合本条的对象条件。 -/
def eligibleSiteForRecognition (listed publishedAsRelic : Bool) : Bool :=
  listed && !publishedAsRelic

theorem publishedSiteOutsideScope (listed : Bool) :
    eligibleSiteForRecognition listed true = false := by cases listed <;> decide

example : eligibleSiteForRecognition true false = true := by decide
example : eligibleSiteForRecognition false false = false := by decide
```

</details>

> 第十九条　革命遗存应当按照权属类型确定保护管理责任人：
> （一）革命遗存属于国有的，使用权人为保护管理责任人；
> （二）革命遗存为非国有的，产权所有人为保护管理责任人；
> （三）革命遗存产权不明，且暂无使用权人的，由所在地县级文化和旅游部门指定保护管理责任人。

[第 19 条 · 第三项指定保护管理责任人 · 查看 Lean 形式化](荆州市湘鄂西苏区革命遗存保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项指定保护管理责任人。产权不明且暂无使用权人时，由所在地县级文化和旅游部门指定保护管理责任人。 -/
def countyDesignationRequired (ownershipUnclear existingUser : Bool) : Bool :=
  ownershipUnclear && !existingUser

theorem existingUserBarsDesignation (ownershipUnclear : Bool) :
    countyDesignationRequired ownershipUnclear true = false := by
  cases ownershipUnclear <;> decide

example : countyDesignationRequired true false = true := by decide
example : countyDesignationRequired false false = false := by decide
```

</details>

> 第二十三条　未被公布为文物和烈士纪念设施的革命遗存的修缮、保养，应当在所在地县级文化和旅游部门的指导下进行，尊重历史，注重保持原貌。

[第 23 条 · 受县级文化和旅游部门指导的修缮保养 · 查看 Lean 形式化](荆州市湘鄂西苏区革命遗存保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受县级文化和旅游部门指导的修缮保养。革命遗存未公布为文物或烈士纪念设施时，其修缮保养应在所在地县级文化和旅游部门指导下进行。 -/
def countyGuidanceRequired (maintenance publishedRelic publishedMemorial : Bool) : Bool :=
  maintenance && !publishedRelic && !publishedMemorial

theorem publishedMemorialOutsideScope :
    countyGuidanceRequired true false true = false := rfl

example : countyGuidanceRequired true false false = true := by decide
example : countyGuidanceRequired false false false = false := by decide
```

</details>

### [荆州市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216)

索引公布日 2022-12-20，施行日 2023-03-01。

> 第十四条　电动自行车实行登记管理制度，未经公安机关交通管理部门登记上牌，不得上道路行驶。

[第 14 条 · 未经登记上牌的道路行驶限制 · 查看 Lean 形式化](荆州市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经登记上牌的道路行驶限制。登记或上牌欠缺时，电动自行车不得上道路行驶。 -/
def roadUseBarredByRegistration (registered plated : Bool) : Bool :=
  !(registered && plated)

theorem registrationAloneInsufficient :
    roadUseBarredByRegistration true false = true := rfl

example : roadUseBarredByRegistration false false = true := by decide
example : roadUseBarredByRegistration true true = false := by decide
```

</details>

> 第十八条　已登记的电动自行车发生登记内容变更、所有权转移或者因遗失、灭失等原因不再上道路行驶的，应当及时向公安机关交通管理部门申请办理变更登记、转移登记或者注销登记。

[第 18 条 · 已登记车辆的三类手续 · 查看 Lean 形式化](荆州市电动自行车管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已登记车辆的三类手续。登记内容变更、所有权转移、因遗失或灭失等不再上道路分别触发对应手续。 -/
def registrationTriggers (registered detailsChanged ownershipTransferred noLongerOnRoad : Bool) :
    Bool × Bool × Bool :=
  (registered && detailsChanged, registered && ownershipTransferred, registered && noLongerOnRoad)

theorem changesAndTransferTriggers (noLongerOnRoad : Bool) :
    registrationTriggers true true true noLongerOnRoad = (true, true, noLongerOnRoad) := rfl

example : registrationTriggers true false false true = (false, false, true) := by decide
example : registrationTriggers false true true true = (false, false, false) := by decide
```

</details>

> 第三十一条　违反本条例第二十二条第二项、第五项、第六项、第七项规定，未佩戴安全头盔、逆向行驶、遇红灯时未在规定区域依次等候或者在未设置非机动车道的道路上行驶最高时速超过二十五公里的，由公安机关交通管理部门责令改正，处警告或者二十元罚款。
> 违反本条例第二十二条第四项规定，驾驶电动自行车不按照交通信号灯通行的，由公安机关交通管理部门责令改正，处警告或者五十元罚款。

[第 31 条 · 第一款时速情形 · 查看 Lean 形式化](荆州市电动自行车管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款时速情形。在未设置非机动车道的道路上驾驶电动自行车，最高时速须超过二十五公里才触发该款时速事由。 -/
def speedGroundForCorrectionAndWarningOrFine (hasNonMotorLane : Bool) (topSpeed : Nat) : Bool :=
  !hasNonMotorLane && decide (25 < topSpeed)

theorem thresholdSpeedDoesNotTrigger :
    speedGroundForCorrectionAndWarningOrFine false 25 = false := rfl

example : speedGroundForCorrectionAndWarningOrFine false 26 = true := by decide
example : speedGroundForCorrectionAndWarningOrFine true 26 = false := by decide
```

</details>

> 第三十四条　电动自行车驾驶人违反本条例关于道路通行的规定，自愿接受交通安全学习教育、协助维护交通秩序或者参加其他社会服务的，可以依法减轻或者免除罚款处罚。

[第 34 条 · 道路通行罚款减免的裁量条件 · 查看 Lean 形式化](荆州市电动自行车管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路通行罚款减免的裁量条件。违反本条例道路通行规定且自愿接受交通安全学习教育、协助维护交通秩序或参加其他社会服务时，可以依法减免罚款。 -/
def discretionaryFineRelief (roadViolation voluntary education trafficHelp otherService : Bool) : Bool :=
  roadViolation && voluntary && (education || trafficHelp || otherService)

theorem otherServiceQualifies (education trafficHelp : Bool) :
    discretionaryFineRelief true true education trafficHelp true = true := by
  cases education <;> cases trafficHelp <;> decide

example : discretionaryFineRelief true true false true false = true := by decide
example : discretionaryFineRelief true false false true false = false := by decide
```

</details>

> 第三十六条　本条例自2023年3月1日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20230301 day

theorem boundary : ¬ started 20230228 ∧ started 20230301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [荆州市长湖保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第六条　长湖流域保护实行河湖长制。长湖流域各级河湖长负责长湖流域保护和发展相关工作，组织协调解决有关重大问题，对长湖流域保护目标任务完成情况进行督导和考核。

[第 6 条 · 河湖长履职 · 查看 Lean 形式化](荆州市长湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖长履职。河湖长负责流域保护和发展，协调解决重大问题并督导考核目标任务。 -/
def lakeChiefDuties (protectionAndDevelopment : Bool) (coordinatesMajorIssues : Bool) (supervises : Bool) (evaluates : Bool) : Bool :=
  protectionAndDevelopment && coordinatesMajorIssues && supervises && evaluates

theorem lakeChiefDuties_with_required_conditions : lakeChiefDuties true true true true = true := by decide

example : lakeChiefDuties true true true true = true := by decide
example : lakeChiefDuties true true true false = false := by decide
```

</details>

> 第十条　人民检察院或者法律规定的社会组织对污染长湖流域水环境、破坏长湖流域水生态等损害社会公共利益的行为，依法提起诉讼。
> 人民检察院对在长湖流域生态环境和资源保护领域负有监督管理职责的行政机关和法律、法规授权的其他组织违法行使职权或者不作为，致使社会公共利益受到侵害的，依法提出检察建议、提起诉讼。

[第 10 条 · 第一款的公益诉讼 · 查看 Lean 形式化](荆州市长湖保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的公益诉讼。针对污染水环境或破坏水生态等损害公共利益的行为，由人民检察院或法律规定的社会组织依法起诉。 -/
def lakePublicInterestSuit (eligiblePlaintiff : Bool) (waterEnvironmentalMisconduct : Bool) (publicInterestHarm : Bool) (lawfulFiling : Bool) : Bool :=
  eligiblePlaintiff && waterEnvironmentalMisconduct && publicInterestHarm && lawfulFiling

theorem lakePublicInterestSuit_with_required_conditions : lakePublicInterestSuit true true true true = true := by decide

example : lakePublicInterestSuit true true true true = true := by decide
example : lakePublicInterestSuit true true false true = false := by decide
```

</details>

> 第十九条　长湖及其主要入湖河道的水体水质根据水功能区划要求，按照不低于国家《地表水环境质量标准》Ⅱ类标准的目标采取保护和污染防治措施。

[第 19 条 · 水质保护目标 · 查看 Lean 形式化](荆州市长湖保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水质保护目标。在水功能区划要求下，保护和污染防治措施的目标不得低于地表水Ⅱ类标准。 -/
def meetsWaterQualityFloor (classNumber : Nat) : Bool :=
  decide (1 ≤ classNumber ∧ classNumber ≤ 2)

theorem class_two_meets_floor : meetsWaterQualityFloor 2 = true := by decide

example : meetsWaterQualityFloor 1 = true := by decide
example : meetsWaterQualityFloor 3 = false := by decide
```

</details>

> 第三十三条　市农业农村主管部门应当会同市长湖生态管理机构定期开展长湖流域渔业资源调查、监测，坚持自然增殖和人工放流相结合的原则，保护鲌类鱼等水产种质资源。
> 长湖设立禁渔区，确定禁渔期。在长湖禁渔区内和禁渔期间，任何单位和个人不得进行捕捞和爆破等水下作业，不得销售非法捕捞的渔获物。国家、省对以特定资源利用、科研调查、苗种繁育和增殖渔业等为目的的捕捞有规定的除外。

[第 33 条 · 渔业资源调查和监测 · 查看 Lean 形式化](荆州市长湖保护条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 渔业资源调查和监测。市农业农村主管部门会同市长湖生态管理机构定期开展渔业资源调查和监测。 -/
def fisherySurveyDuties (jointWork : Bool) (regularWork : Bool) (surveys : Bool) (monitors : Bool) : Bool :=
  jointWork && regularWork && surveys && monitors

theorem fisherySurveyDuties_with_required_conditions : fisherySurveyDuties true true true true = true := by decide

example : fisherySurveyDuties true true true true = true := by decide
example : fisherySurveyDuties false true true true = false := by decide
```

</details>

> 第四十二条　违反本条例，在长湖保护范围内，由市长湖生态管理机构予以处罚；在长湖保护范围以外的区域，由市、区人民政府相关主管部门按照各自职责予以处罚。

[第 42 条 · 处罚管辖 · 查看 Lean 形式化](荆州市长湖保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚管辖。保护范围内由市长湖生态管理机构处罚，范围外由市、区有关主管部门依职责处罚。 -/
inductive PenaltyAuthority where
  | lakeManagement
  | competentDepartments
  deriving DecidableEq

def penaltyAuthority (withinProtectionArea : Bool) : PenaltyAuthority :=
  if withinProtectionArea then .lakeManagement else .competentDepartments

theorem penalty_inside_assigned_to_lake_agency :
    penaltyAuthority true = .lakeManagement := by decide

example : penaltyAuthority false = .competentDepartments := by decide
example : penaltyAuthority true ≠ .competentDepartments := by decide
```

</details>

### [荆州市餐饮服务业油烟污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第八条　出售、出租、出借本条例第七条规定建筑物的，应当明确告知不得用于开设产生油烟的餐饮服务项目。
> 物业服务人对违反本条例第七条规定的行为应当劝阻、制止，劝阻、制止无效的，及时向乡镇人民政府、街道办事处或者城市管理部门等报告并协助处理。

[第 8 条 · 出租等环节的告知 · 查看 Lean 形式化](荆州市餐饮服务业油烟污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租等环节的告知。出售、出租、出借第七条规定建筑物时，应当明确告知不得开设产生油烟的餐饮服务项目。 -/
def cookingFumeNotice (coveredBuilding : Bool) (coveredTransfer : Bool) (explicitNotice : Bool) : Bool :=
  !(coveredBuilding && coveredTransfer) || explicitNotice

theorem cookingFumeNotice_with_required_conditions : cookingFumeNotice true true true = true := by decide

example : cookingFumeNotice true true true = true := by decide
example : cookingFumeNotice true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [荆州古城保护条例](原文/荆州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 主体权利行使](条文补录901.lean#L12) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 12 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 13 条 · 协调关系核对](条文补录2701.lean#L12) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 15 条 · 决定审批主体](条文补录2201.lean#L12) · [第 16 条 · 周期办理](条文补录1201.lean#L13) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 18 条 · 禁止行为](条文补录001.lean#L14) · [第 19 条 · 加强工作](条文补录1701.lean#L12) · [第 20 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 21 条 · 普遍禁止](条文补录701.lean#L14) · [第 22 条 · 义务](行为规范001.lean#L16) · [第 23 条 · 普遍禁止](条文补录701.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L20) · [第 25 条 · 义务与禁止](条文补录601.lean#L27) · [第 26 条 · 义务](行为规范001.lean#L24) · [27](荆州古城保护条例.lean#L11) · [第 28 条 · 规划方案核对](条文补录1401.lean#L13) · [第 29 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 30 条 · 并列两项任务](条文补录1101.lean#L13) · [第 31 条 · 义务](行为规范001.lean#L28) · [第 32 条 · 鼓励事项](条文补录1501.lean#L12) · [第 33 条 · 并列两项任务](条文补录1101.lean#L26) · [第 34 条 · 基金或专项资金的设立记录](条文补录12001.lean#L27) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 36 条 · 罚款区间](条文补录001.lean#L33) · [第 37 条 · 罚款区间](数值规则.lean#L11) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 39 条 · 何时开始施行](条文补录14201.lean#L14) |
| [荆州市中心城区机动车停车条例](原文/荆州市中心城区机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L35) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L39) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L43) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 13 条 · 支持职责核对](条文补录2801.lean#L13) · [第 14 条 · 条件义务](条文补录401.lean#L15) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 17 条 · 条件下的两项禁止](条文补录601.lean#L40) · [第 18 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 20 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 21 条 · 并列行为核对](条文补录2301.lean#L12) · [第 22 条 · 免费办理](条文补录1201.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L47) · [第 24 条 · 分句条件义务](条文补录601.lean#L66) · [25](荆州市中心城区机动车停车条例.lean#L9) · [第 26 条 · 分项义务](条文补录301.lean#L14) · [第 27 条 · 条件许可行为](条文补录901.lean#L25) · [第 28 条 · 条件义务](条文补录401.lean#L28) · [第 29 条 · 分项义务](条文补录301.lean#L34) · [第 30 条 · 分句条件义务](条文补录601.lean#L79) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 32 条 · 法律法规转致](条文补录1001.lean#L39) · [第 33 条 · 罚款区间](条文补录001.lean#L47) · [第 34 条 · 罚款区间](条文补录001.lean#L60) · [第 35 条 · 罚款区间](条文补录001.lean#L73) · [第 36 条 · 罚款区间](条文补录001.lean#L86) · [第 37 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 38 条 · 罚款区间](条文补录001.lean#L102) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L52) · [40](荆州市中心城区机动车停车条例.lean#L45) · [第 41 条 · 何时开始施行](条文补录001.lean#L119) |
| [荆州市人民代表大会及其常务委员会立法条例](原文/荆州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 并列原则核对](条文补录1401.lean#L39) · [第 6 条 · 报告报送要求](条文补录2401.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L54) · [第 8 条 · 并列两项任务](条文补录1101.lean#L39) · [第 9 条 · 配合职责核对](条文补录2801.lean#L26) · [第 10 条 · 并列行为核对](条文补录2301.lean#L26) · [第 11 条 · 主体许可行为](条文补录901.lean#L38) · [第 12 条 · 义务](行为规范001.lean#L58) · [第 13 条 · 并列行为核对](条文补录2301.lean#L40) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L62) · [第 16 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 17 条 · 报告报送要求](条文补录2401.lean#L24) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 19 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L39) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 28 条 · 日数余量](条文补录001.lean#L132) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 31 条 · 提前量](条文补录101.lean#L26) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 33 条 · 派员职责核对](条文补录2801.lean#L52) · [第 34 条 · 主体许可行为](条文补录901.lean#L51) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 阶段义务](条文补录501.lean#L15) · [第 38 条 · 报告报送要求](条文补录2401.lean#L37) · [第 39 条 · 数量下限](条文补录101.lean#L38) · [第 40 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 42 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 43 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 44 条 · 组织职责核对](条文补录2801.lean#L78) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 46 条 · 过半数](条文补录101.lean#L51) · [第 47 条 · 可选决策程序](条文补录3101.lean#L54) · [第 48 条 · 日数余量](条文补录001.lean#L145) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 50 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 51 条 · 决定审批主体](条文补录2201.lean#L25) · [第 52 条 · 日数余量](条文补录001.lean#L158) · [第 53 条 · 并列行为核对](条文补录2301.lean#L54) · [第 54 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [55](荆州市人民代表大会及其常务委员会立法条例.lean#L11) · [第 56 条 · 数量下限](条文补录101.lean#L65) · [第 57 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 58 条 · 日数余量](条文补录001.lean#L171) · [第 59 条 · 条件义务](条文补录401.lean#L54) · [第 60 条 · 报告报送要求](条文补录2401.lean#L50) · [第 61 条 · 条件义务](条文补录401.lean#L67) · [第 62 条 · 期限余量](数值规则.lean#L24) · [第 63 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 64 条 · 义务](行为规范001.lean#L66) · [第 65 条 · 及时办理](条文补录1201.lean#L39) · [第 66 条 · 何时开始施行](条文补录14201.lean#L28) |
| [荆州市养犬管理条例](原文/荆州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 4 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 协助职责核对](条文补录2801.lean#L91) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [9](荆州市养犬管理条例.lean#L11) · [第 10 条 · 日数余量](条文补录001.lean#L186) · [第 11 条 · 日数余量](条文补录001.lean#L199) · [第 12 条 · 日数余量](条文补录001.lean#L214) · [第 13 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 14 条 · 期限余量](数值规则.lean#L37) · [第 15 条 · 清单义务适用](条文补录2001.lean#L13) · [第 16 条 · 工作日数余量](条文补录001.lean#L232) · [第 17 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L73) · [第 19 条 · 分项义务](条文补录301.lean#L54) · [第 20 条 · 分项义务](条文补录301.lean#L74) · [21](荆州市养犬管理条例.lean#L50) · [第 22 条 · 立即办理](条文补录1201.lean#L52) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 24 条 · 日数余量](条文补录001.lean#L247) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 26 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 27 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 28 条 · 法律法规转致](条文补录1001.lean#L65) · [第 29 条 · 罚款区间](条文补录001.lean#L261) · [第 30 条 · 罚款区间](条文补录001.lean#L282) · [第 31 条 · 罚款区间](条文补录001.lean#L295) · [32](荆州市养犬管理条例.lean#L26) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 34 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 35 条 · 何时开始施行](条文补录14401.lean#L14) |
| [荆州市扬尘污染防治条例](原文/荆州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L100) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 分项义务](条文补录301.lean#L116) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L80) · [第 10 条 · 义务](行为规范001.lean#L84) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L105) · [12](荆州市扬尘污染防治条例.lean#L11) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [14](荆州市扬尘污染防治条例.lean#L34) · [15](荆州市扬尘污染防治条例.lean#L47) · [第 16 条 · 清单义务适用](条文补录2001.lean#L41) · [第 17 条 · 清单义务适用](条文补录2001.lean#L55) · [第 18 条 · 清单义务适用](条文补录2001.lean#L69) · [第 19 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L88) · [第 22 条 · 办理依据核对](条文补录3801.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L92) · [第 24 条 · 义务](行为规范001.lean#L96) · [第 25 条 · 义务](行为规范001.lean#L100) · [第 26 条 · 义务](行为规范001.lean#L104) · [第 27 条 · 义务](行为规范001.lean#L108) · [第 28 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 29 条 · 罚款区间](条文补录001.lean#L308) · [第 30 条 · 罚款区间](条文补录001.lean#L325) · [第 31 条 · 罚款区间](数值规则.lean#L50) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 33 条 · 何时开始施行](条文补录14201.lean#L45) |
| [荆州市文明行为促进条例](原文/荆州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L139) · [第 3 条 · 分项义务](条文补录301.lean#L155) · [第 4 条 · 结合特定情况办理](条文补录1801.lean#L25) · [第 5 条 · 义务](行为规范001.lean#L115) · [第 6 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 7 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [8](荆州市文明行为促进条例.lean#L11) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L119) · [第 11 条 · 义务](行为规范001.lean#L123) · [第 12 条 · 鼓励事项](条文补录1501.lean#L26) · [13](荆州市文明行为促进条例.lean#L54) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 17 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 18 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L127) · [第 21 条 · 义务](行为规范001.lean#L131) · [第 22 条 · 义务](行为规范001.lean#L135) · [第 23 条 · 义务](行为规范001.lean#L139) · [第 24 条 · 义务](行为规范001.lean#L143) · [第 25 条 · 组织活动](条文补录1701.lean#L25) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 27 条 · 制定文件](条文补录1601.lean#L38) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 29 条 · 义务](行为规范001.lean#L147) · [第 30 条 · 义务](行为规范001.lean#L151) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [33](荆州市文明行为促进条例.lean#L72) · [第 34 条 · 鼓励事项](条文补录1501.lean#L40) · [第 35 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 36 条 · 罚款上限](条文补录101.lean#L80) · [第 37 条 · 任一情形](条文补录001.lean#L338) · [第 38 条 · 任一情形](条文补录001.lean#L356) · [39](荆州市文明行为促进条例.lean#L30) · [第 40 条 · 条件义务](条文补录401.lean#L80) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 42 条 · 何时开始施行](条文补录14401.lean#L28) |
| [荆州市沮漳河流域保护条例](原文/荆州市沮漳河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L158) · [第 8 条 · 义务](行为规范001.lean#L162) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 10 条 · 条件禁止](条文补录401.lean#L93) · [第 11 条 · 义务](行为规范001.lean#L166) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 15 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 16 条 · 并列五项任务](条文补录1101.lean#L52) · [第 17 条 · 并列四项任务](条文补录1101.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L170) · [第 19 条 · 并列义务](条文补录401.lean#L106) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 22 条 · 会同办理](条文补录1201.lean#L65) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 24 条 · 并列三项任务](条文补录1101.lean#L78) · [第 25 条 · 层级履行核对](条文补录4701.lean#L13) · [26](荆州市沮漳河流域保护条例.lean#L11) · [第 27 条 · 加强工作](条文补录1701.lean#L38) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 31 条 · 加强工作](条文补录1701.lean#L51) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 34 条 · 加强工作](条文补录1701.lean#L64) · [第 35 条 · 并列两项任务](条文补录1101.lean#L91) · [36](荆州市沮漳河流域保护条例.lean#L24) · [第 37 条 · 并列两项任务](条文补录1101.lean#L104) · [第 38 条 · 并列两项任务](条文补录1101.lean#L117) · [第 39 条 · 行使条件与完整事项](条文补录2101.lean#L51) · [40](荆州市沮漳河流域保护条例.lean#L39) · [第 41 条 · 周期办理](条文补录1201.lean#L78) · [第 42 条 · 义务](行为规范001.lean#L174) · [第 43 条 · 义务](行为规范001.lean#L178) · [第 44 条 · 分句条件义务](条文补录601.lean#L131) · [第 45 条 · 义务](行为规范001.lean#L182) · [第 46 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [第 47 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 48 条 · 法律法规转致](条文补录1001.lean#L104) · [第 49 条 · 罚款区间](条文补录001.lean#L374) · [第 50 条 · 罚款区间](数值规则.lean#L63) · [第 51 条 · 罚款区间](条文补录001.lean#L387) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 53 条 · 何时开始施行](条文补录14201.lean#L59) |
| [荆州市湘鄂西苏区革命遗存保护条例](原文/荆州市湘鄂西苏区革命遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048) | 36 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L189) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 9 条 · 特定人义务与承担记录](条文补录21401.lean#L9) · [第 10 条 · 义务](行为规范001.lean#L193) · [第 11 条 · 并列两项任务](条文补录1101.lean#L130) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 13 条 · 期限余量](数值规则.lean#L76) · [14](荆州市湘鄂西苏区革命遗存保护条例.lean#L11) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 18 条 · 禁止行为](条文补录001.lean#L400) · [19](荆州市湘鄂西苏区革命遗存保护条例.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L197) · [第 21 条 · 分项义务](条文补录301.lean#L177) · [第 22 条 · 条件义务](条文补录401.lean#L132) · [23](荆州市湘鄂西苏区革命遗存保护条例.lean#L43) · [第 24 条 · 会同办理](条文补录1201.lean#L91) · [第 25 条 · 义务](行为规范001.lean#L201) · [第 26 条 · 义务](行为规范001.lean#L205) · [第 27 条 · 义务](行为规范001.lean#L209) · [第 28 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 29 条 · 义务](行为规范001.lean#L213) · [第 30 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 31 条 · 罚款区间](条文补录001.lean#L418) · [第 32 条 · 罚款区间](条文补录001.lean#L431) · [第 33 条 · 罚款区间](条文补录001.lean#L444) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 36 条 · 何时开始施行](条文补录001.lean#L460) |
| [荆州市电动自行车管理条例](原文/荆州市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216) | 36 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L196) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 义务](行为规范001.lean#L220) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 义务](行为规范001.lean#L224) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 10 条 · 标准规范核对](条文补录1401.lean#L78) · [第 11 条 · 社会公开](条文补录1201.lean#L104) · [第 12 条 · 分项禁止](条文补录301.lean#L212) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [14](荆州市电动自行车管理条例.lean#L11) · [第 15 条 · 日数余量](条文补录001.lean#L473) · [第 16 条 · 分句条件禁止](条文补录601.lean#L144) · [第 17 条 · 阶段义务](条文补录501.lean#L41) · [18](荆州市电动自行车管理条例.lean#L25) · [第 19 条 · 普遍禁止](条文补录701.lean#L66) · [第 20 条 · 鼓励事项](条文补录1501.lean#L54) · [第 21 条 · 义务](行为规范001.lean#L228) · [第 22 条 · 年满周岁](条文补录101.lean#L91) · [第 23 条 · 义务](行为规范001.lean#L232) · [第 24 条 · 义务](行为规范001.lean#L236) · [第 25 条 · 条件义务](条文补录401.lean#L145) · [第 26 条 · 分句条件义务](条文补录601.lean#L157) · [第 27 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 28 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 30 条 · 罚款区间](条文补录001.lean#L487) · [31](荆州市电动自行车管理条例.lean#L40) · [第 32 条 · 责令事项核对](条文补录2601.lean#L12) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [34](荆州市电动自行车管理条例.lean#L55) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L143) · [36](施行日期.lean#L1) |
| [荆州市长湖保护条例](原文/荆州市长湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L243) · [第 5 条 · 分项义务](条文补录301.lean#L234) · [6](荆州市长湖保护条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L247) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L117) · [10](荆州市长湖保护条例.lean#L24) · [第 11 条 · 义务](行为规范001.lean#L251) · [第 12 条 · 数量下限](条文补录101.lean#L113) · [第 13 条 · 义务](行为规范001.lean#L255) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 18 条 · 规划方案核对](条文补录1401.lean#L91) · [19](荆州市长湖保护条例.lean#L38) · [第 20 条 · 实施事项](条文补录1701.lean#L77) · [第 21 条 · 义务](行为规范001.lean#L259) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 25 条 · 义务](行为规范001.lean#L263) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 27 条 · 标准规范核对](条文补录1401.lean#L104) · [第 28 条 · 义务](行为规范001.lean#L267) · [第 29 条 · 禁止行为](条文补录001.lean#L500) · [第 30 条 · 阶段义务](条文补录501.lean#L54) · [第 31 条 · 明示途径核对](条文补录2701.lean#L51) · [第 32 条 · 并列三项任务](条文补录1101.lean#L143) · [33](荆州市长湖保护条例.lean#L51) · [第 34 条 · 周期办理](条文补录1201.lean#L130) · [第 35 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 36 条 · 义务](行为规范001.lean#L271) · [第 37 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 38 条 · 义务](行为规范001.lean#L275) · [第 39 条 · 义务](行为规范001.lean#L279) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 41 条 · 已有规定转致核对](条文补录3301.lean#L68) · [42](荆州市长湖保护条例.lean#L65) · [第 43 条 · 罚款区间](数值规则.lean#L91) · [第 44 条 · 罚款区间](条文补录001.lean#L519) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 46 条 · 何时开始施行](条文补录14201.lean#L73) |
| [荆州市餐饮服务业油烟污染防治条例](原文/荆州市餐饮服务业油烟污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L255) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 规定要求核对](条文补录1401.lean#L117) · [第 6 条 · 义务](行为规范001.lean#L286) · [第 7 条 · 按项核对明列禁止](条文补录9301.lean#L29) · [8](荆州市餐饮服务业油烟污染防治条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L290) · [第 10 条 · 义务](行为规范001.lean#L294) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 12 条 · 义务](行为规范001.lean#L298) · [第 13 条 · 义务](行为规范001.lean#L302) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 15 条 · 义务](行为规范001.lean#L306) · [第 16 条 · 层级履行核对](条文补录4701.lean#L28) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 18 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 19 条 · 罚款区间](条文补录001.lean#L534) · [第 20 条 · 罚款区间](数值规则.lean#L106) · [第 21 条 · 罚款区间](条文补录001.lean#L547) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 23 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 24 条 · 何时开始施行](条文补录14201.lean#L87) |
