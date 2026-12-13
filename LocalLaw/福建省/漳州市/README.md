# 漳州市地方性法规

[返回福建省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **520 条**，0 件条数待核。已开始 17 件，含 456 条规则和 15 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [漳州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a)

按索引 2025-04-01 公布版本，2025-04-01 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当将法规草案在漳州人大网或者本市的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](漳州市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [漳州市城市公共停车管理规定](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第六条　市、县（市）城乡规划主管部门应当会同同级公安机关交通管理、发展和改革、住房和城乡建设、交通运输等部门，根据城市总体规划、城市综合交通规划，结合城市建设发展和道路交通安全管理的需要，编制城市公共停车设施专项规划，经同级人民政府批准后实施。

[第 6 条 · 专项规划的编制和实施条件 · 查看 Lean 形式化](漳州市城市公共停车管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划的编制和实施条件。城乡规划主管部门会同所列同级部门编制专项规划，依据总体规划和综合交通规划并结合城市发展与道路交通安全需要，经同级政府批准后实施。 -/
def parkingPlanReady (jointlyPrepared basedOnPlans addressedNeeds approvedByPeerGovernment : Bool) :
    Prop :=
  jointlyPrepared = true ∧ basedOnPlans = true ∧ addressedNeeds = true ∧
    approvedByPeerGovernment = true

theorem approvalNeededForImplementation (j b n a : Bool)
    (ready : parkingPlanReady j b n a) : a = true := ready.2.2.2

example : parkingPlanReady true true true true := by unfold parkingPlanReady; decide
example : ¬ parkingPlanReady true true true false := by unfold parkingPlanReady; decide
```

</details>

> 第十三条　停车设施经营管理者应当遵守下列规定：
> （一）在停车设施出入口公示机动车停放规则、收费依据、收费标准和监督电话；
> （二）维护停车设施内机动车停放秩序和行驶秩序，保持停车设施环境整洁，秩序良好；
> （三）按照国家标准和设计规范设置消防、监控等相关设备，并确保其完整和正常运行；
> （四）定期清理场内机动车，发现长期停放的或者可疑的机动车，应当及时向公安机关报告，并配合公安机关调查处理;
> （五）法律法规规定的其他职责。

[第 13 条 · 第一项出入口公示义务 · 查看 Lean 形式化](漳州市城市公共停车管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项出入口公示义务。停车设施经营管理者在出入口公示停放规则、收费依据、收费标准和监督电话。 -/
def parkingEntranceDisclosure (atEntrances rules feeBasis feeRates oversightPhone : Bool) : Prop :=
  atEntrances = true ∧ rules = true ∧ feeBasis = true ∧ feeRates = true ∧ oversightPhone = true

theorem missingFeeBasisFails (e r b f p : Bool) (missing : b = false) :
    ¬ parkingEntranceDisclosure e r b f p := by
  intro compliant
  have posted := compliant.2.2.1
  rw [missing] at posted
  cases posted

example : parkingEntranceDisclosure true true true true true := by
  unfold parkingEntranceDisclosure
  decide
example : ¬ parkingEntranceDisclosure true true false true true := by
  unfold parkingEntranceDisclosure
  decide
```

</details>

### [漳州市市容和环境卫生“门前三包”责任区管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十五条　县（区）人民政府确定的城市管理主管部门应当加强对责任人落实市容和环境卫生“门前三包”责任区管理情况的监督检查，及时处置违反市容和环境卫生“门前三包”责任区管理规定的行为。
> 县（区）人民政府确定的城市管理主管部门应当每季度会同街道办事处、镇人民政府，对责任人落实市容和环境卫生“门前三包”责任区管理情况进行监督检查。

[第 15 条 · 第二款季度会同检查 · 查看 Lean 形式化](漳州市市容和环境卫生“门前三包”责任区管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款季度会同检查。县（区）政府确定的城市管理主管部门每季度会同街道办事处、镇人民政府检查责任落实情况。 -/
def quarterlyInspection (withSubdistrict withTown checkedThisQuarter : Bool) : Prop :=
  withSubdistrict = true ∧ withTown = true ∧ checkedThisQuarter = true

theorem jointQuarterlyInspection (s t c : Bool)
    (hs : s = true) (ht : t = true) (hc : c = true) :
    quarterlyInspection s t c := ⟨hs, ht, hc⟩

example : quarterlyInspection true true true := by unfold quarterlyInspection; decide
example : ¬ quarterlyInspection true false true := by unfold quarterlyInspection; decide
```

</details>

> 第十六条　市、县（区）人民政府应当建立市容和环境卫生“门前三包”责任区管理实施情况考评制度，考评结果纳入绩效考核内容，对落实市容和环境卫生“门前三包”责任成绩突出的单位和个人给予奖励。

[第 16 条 · 成绩突出者的奖励 · 查看 Lean 形式化](漳州市市容和环境卫生“门前三包”责任区管理若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成绩突出者的奖励。市、县（区）人民政府对责任落实成绩突出的单位和个人给予奖励。 -/
def rewardRequirement (outstanding rewarded : Bool) : Prop :=
  outstanding = true → rewarded = true

theorem outstandingUnrewarded (outstanding rewarded : Bool)
    (ho : outstanding = true) (hr : rewarded = false) :
    ¬ rewardRequirement outstanding rewarded := by
  intro compliant
  have awarded := compliant ho
  rw [hr] at awarded
  cases awarded

example : rewardRequirement true true := by unfold rewardRequirement; decide
example : ¬ rewardRequirement true false := by unfold rewardRequirement; decide
```

</details>

### [漳州市建筑垃圾管理办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十四条　不需要办理施工许可证的工程产生建筑垃圾，可不申请建筑垃圾处置核准，但应当按照有关规定隔离作业和投放建筑垃圾，并在施工结束后二十四小时内清理完毕，防止建筑垃圾扩散污染周围环境。

[第 14 条 · 免施工许可证工程的处置核准例外 · 查看 Lean 形式化](漳州市建筑垃圾管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免施工许可证工程的处置核准例外。无需办理施工许可证的工程可以免申请处置核准，仍须按规定隔离作业和投放并在完工后二十四小时内清理完毕，防止扩散污染。 -/
def permitFreeDisposal (requiresConstructionPermit : Bool) : Prop :=
  requiresConstructionPermit = false

def permitFreeWorkRequirements (isolated depositedLawfully preventedPollution : Bool)
    (cleanupHours : Nat) : Prop :=
  isolated = true ∧ depositedLawfully = true ∧ preventedPollution = true ∧ cleanupHours ≤ 24

theorem lateCleanupFails (i d p : Bool) (hours : Nat) (late : 24 < hours) :
    ¬ permitFreeWorkRequirements i d p hours :=
  fun compliant => Nat.not_lt_of_ge compliant.2.2.2 late

example : permitFreeDisposal false ∧ permitFreeWorkRequirements true true true 24 := by
  unfold permitFreeDisposal permitFreeWorkRequirements
  decide
example : ¬ permitFreeWorkRequirements true true true 25 := by
  unfold permitFreeWorkRequirements
  decide
```

</details>

> 第十五条　因抢险、救灾等紧急情况需要投放建筑垃圾的，可不申请建筑垃圾处置核准，但建设单位或者施工单位应当在险情、灾情消除后及时将建筑垃圾清理完毕并报市人民政府城市管理主管部门备案。

[第 15 条 · 紧急投放的核准例外及事后义务 · 查看 Lean 形式化](漳州市建筑垃圾管理办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急投放的核准例外及事后义务。因抢险救灾等紧急情况需要投放时可免申请处置核准。险情或灾情消除后，建设单位或施工单位须及时清理完毕并向市城市管理主管部门备案。 -/
def emergencyApprovalExemption (necessaryEmergencyDeposit : Bool) : Prop :=
  necessaryEmergencyDeposit = true

def emergencyAftercare (emergencyEnded clearedPromptly filedWithCityDepartment : Bool) : Prop :=
  emergencyEnded = true → clearedPromptly = true ∧ filedWithCityDepartment = true

theorem cleanupStillRequiresFiling (ended cleared filed : Bool)
    (hend : ended = true) (compliant : emergencyAftercare ended cleared filed) :
    filed = true := (compliant hend).2

example : emergencyApprovalExemption true ∧ emergencyAftercare true true true := by
  unfold emergencyApprovalExemption emergencyAftercare
  decide
example : ¬ emergencyAftercare true true false := by unfold emergencyAftercare; decide
```

</details>

### [漳州市政务服务条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a)

索引公布日 2022-11-29，施行日 2023-01-01。

> 第十六条　乡（镇、街道）便民服务中心提供就近集中办理劳动就业、社会救助、计划生育、社会福利、医疗保障、养老服务、涉农补贴、户籍管理、市场管理、农村村民住宅建设等与群众生产生活密切相关的政务服务事项，具备条件的可以由村（居）便民服务站代办。

[第 16 条 · 第十六条代办规则 · 查看 Lean 形式化](漳州市政务服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条代办规则。代办限于与群众生产生活密切相关且具备代办条件的政务服务事项 -/
def article16_stationMayHandle (closelyRelatedService handlingConditionsMet : Bool) : Bool :=
  closelyRelatedService && handlingConditionsMet

theorem article16_noHandlingWithoutConditions (closelyRelatedService : Bool) :
    article16_stationMayHandle closelyRelatedService false = false := by
  simp [article16_stationMayHandle]

example : article16_stationMayHandle true true = true := by decide
example : article16_stationMayHandle true false = false := by decide
example : article16_stationMayHandle false true = false := by decide
```

</details>

> 第十七条　政务服务中心应当结合实际，为申请人提供以下便利服务：
> （一）为军人、老弱病残孕等群体优先提供绿色通道服务；
> （二）对确实行动不便的群众，提供上门服务；
> （三）合理提供错时、延时、预约和节假日等服务。

[第 17 条 · 第十七条第一、二项 · 查看 Lean 形式化](漳州市政务服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条第一、二项。政务服务中心结合实际对相关群体优先提供绿色通道，对确实行动不便的申请人提供上门服务 -/
def article17_convenienceServices
    (applicant priorityGroup genuinelyMobilityImpaired : Bool) : Bool × Bool :=
  (applicant && priorityGroup, applicant && genuinelyMobilityImpaired)

theorem article17_bothServices (priorityGroup genuinelyMobilityImpaired : Bool)
    (hPriority : priorityGroup = true) (hMobility : genuinelyMobilityImpaired = true) :
    article17_convenienceServices true priorityGroup genuinelyMobilityImpaired = (true, true) := by
  simp [article17_convenienceServices, hPriority, hMobility]

example : article17_convenienceServices true true true = (true, true) := by decide
example : article17_convenienceServices true true false = (true, false) := by decide
example : article17_convenienceServices false true true = (false, false) := by decide
```

</details>

### [漳州市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754)

索引公布日 2024-09-29，施行日 2025-01-01。

> 第二十条　禁止实施下列危害行为：
> （一）向海绵城市设施倾倒生活垃圾、建筑垃圾等易堵塞物；
> （二）向海绵城市设施排放、倾倒有毒有害、易燃易爆、腐蚀性废液和废渣；
> （三）损毁、穿凿或者擅自拆卸、移动、占压海绵城市设施；
> （四）将污水排入雨水管道、城区河道、明沟、暗渠等海绵城市设施；
> （五）破坏或者擅自移动海绵城市设施警示标识；
> （六）其他危害海绵城市设施的行为。

[第 20 条 · 第二十条第三、五项所列设施及标识行为 · 查看 Lean 形式化](漳州市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条第三、五项所列设施及标识行为。禁止损毁、穿凿设施及破坏警示标识，拆卸、移动、占压设施或移动标识则涉及是否擅自实施 -/
inductive Article20FacilityAct where
  | damage
  | pierce
  | dismantle
  | moveFacility
  | occupyFacility
  | damageWarningSign
  | moveWarningSign

def article20_prohibitedFacilityAct (act : Article20FacilityAct) (authorized : Bool) : Bool :=
  match act with
  | .damage | .pierce | .damageWarningSign => true
  | .dismantle | .moveFacility | .occupyFacility | .moveWarningSign => !authorized

theorem article20_damageProhibitedRegardlessOfAuthorization (authorized : Bool) :
    article20_prohibitedFacilityAct .damage authorized = true ∧
    article20_prohibitedFacilityAct .damageWarningSign authorized = true :=
  ⟨rfl, rfl⟩

example : article20_prohibitedFacilityAct .moveWarningSign false = true := by decide
example : article20_prohibitedFacilityAct .moveWarningSign true = false := by decide
example : article20_prohibitedFacilityAct .damage true = true := by decide
```

</details>

### [漳州市城市文明养犬若干规定](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2)

索引公布日 2025-06-04。

> 第十五条　本规定自2025年10月1日起施行。

[第 15 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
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
| [漳州市人民代表大会及其常务委员会立法条例](原文/漳州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 主体许可行为](条文补录901.lean#L25) · [第 9 条 · 报告报送要求](条文补录2401.lean#L11) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 11 条 · 义务](行为规范001.lean#L20) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 13 条 · 条件义务](条文补录401.lean#L15) · [第 14 条 · 条件义务](条文补录401.lean#L28) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 并列行为核对](条文补录2301.lean#L12) · [第 22 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L26) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 30 条 · 条件许可行为](条文补录901.lean#L38) · [第 31 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 33 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 35 条 · 分句条件义务](条文补录601.lean#L27) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 37 条 · 报告报送要求](条文补录2401.lean#L24) · [38](漳州市人民代表大会及其常务委员会立法条例.lean#L13) · [第 39 条 · 并列行为核对](条文补录2301.lean#L26) · [第 40 条 · 条件义务](条文补录401.lean#L54) · [第 41 条 · 报告报送要求](条文补录2401.lean#L37) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 43 条 · 过半数](条文补录101.lean#L26) · [第 44 条 · 可选决策程序](条文补录3101.lean#L54) · [第 45 条 · 可选决策程序](条文补录3101.lean#L68) · [第 46 条 · 可选办理方式](条文补录3101.lean#L82) · [第 48 条 · 日数余量](条文补录001.lean#L78) · [第 49 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 50 条 · 及时办理](条文补录1201.lean#L26) · [第 51 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 53 条 · 日数余量](条文补录001.lean#L91) · [第 54 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 55 条 · 义务](行为规范001.lean#L24) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 57 条 · 日数余量](条文补录001.lean#L106) · [第 58 条 · 直接负责事项](条文补录801.lean#L26) · [第 59 条 · 任一情形](条文补录001.lean#L120) · [第 60 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 61 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 62 条 · 日数余量](条文补录001.lean#L137) · [第 64 条 · 日数余量](条文补录001.lean#L152) · [第 65 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 66 条 · 公告发布主体](条文补录2201.lean#L12) · [第 67 条 · 义务](行为规范001.lean#L28) · [第 68 条 · 条件义务](条文补录401.lean#L67) · [第 69 条 · 加强工作](条文补录1701.lean#L12) · [第 70 条 · 日数余量](条文补录001.lean#L166) · [第 71 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 72 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 73 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 74 条 · 施行日](条文补录14201.lean#L14) |
| [漳州市城市公共停车管理规定](原文/漳州市城市公共停车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 决定审批主体](条文补录2201.lean#L38) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [6](漳州市城市公共停车管理规定.lean#L11) · [第 7 条 · 条件许可行为](条文补录901.lean#L51) · [第 8 条 · 鼓励事项](条文补录1501.lean#L26) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 分句条件义务](条文补录601.lean#L40) · [第 12 条 · 适用语境与选择办理](条文补录13801.lean#L45) · [13](漳州市城市公共停车管理规定.lean#L27) · [第 14 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 16 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 19 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 20 条 · 施行日](条文补录001.lean#L209) |
| [漳州市市容和环境卫生“门前三包”责任区管理若干规定](原文/漳州市市容和环境卫生“门前三包”责任区管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 决定审批主体](条文补录2201.lean#L51) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14202.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L76) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 组织实施主体](条文补录2201.lean#L64) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 8 条 · 条件许可行为](条文补录901.lean#L64) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L49) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L65) · [第 12 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 14 条 · 义务](行为规范001.lean#L80) · [15](漳州市市容和环境卫生“门前三包”责任区管理若干规定.lean#L11) · [16](漳州市市容和环境卫生“门前三包”责任区管理若干规定.lean#L27) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 18 条 · 罚款区间](数值规则.lean#L66) · [第 19 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 23 条 · 义务](行为规范001.lean#L84) · [第 24 条 · 施行日](条文补录14201.lean#L59) |
| [漳州市建筑垃圾管理办法](原文/漳州市建筑垃圾管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 并列四项任务](条文补录1101.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 工作措施与目标分列核对](条文补录14801.lean#L12) · [第 7 条 · 分句条件义务](条文补录601.lean#L79) · [第 9 条 · 日数余量](条文补录001.lean#L345) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 13 条 · 明示途径核对](条文补录2701.lean#L12) · [14](漳州市建筑垃圾管理办法.lean#L11) · [15](漳州市建筑垃圾管理办法.lean#L34) · [第 16 条 · 义务](行为规范001.lean#L91) · [第 17 条 · 两项禁止](条文补录601.lean#L92) · [第 18 条 · 禁止](行为规范001.lean#L95) · [第 19 条 · 分项义务](条文补录301.lean#L62) · [第 20 条 · 义务](行为规范001.lean#L99) · [第 21 条 · 普遍禁止](条文补录701.lean#L53) · [第 22 条 · 分项义务](条文补录301.lean#L81) · [第 23 条 · 分句条件义务](条文补录601.lean#L105) · [第 24 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 25 条 · 鼓励事项](条文补录1501.lean#L54) · [第 26 条 · 指定主体共同办理的核对](条文补录13901.lean#L95) · [第 27 条 · 罚款区间](条文补录001.lean#L360) · [第 28 条 · 罚款区间](条文补录001.lean#L373) · [第 29 条 · 罚款区间](数值规则.lean#L85) · [第 30 条 · 罚款区间](条文补录001.lean#L386) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 32 条 · 罚款区间](条文补录001.lean#L401) · [第 33 条 · 罚款区间](条文补录001.lean#L414) · [第 34 条 · 责任转致核对](条文补录3301.lean#L26) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 37 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 38 条 · 施行日](条文补录14201.lean#L73) |
| [漳州市政务服务条例](原文/漳州市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 分项义务](条文补录301.lean#L120) · [第 6 条 · 义务](行为规范001.lean#L117) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 9 条 · 条件禁止](条文补录401.lean#L132) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 11 条 · 义务](行为规范001.lean#L121) · [第 12 条 · 义务](行为规范001.lean#L125) · [第 13 条 · 并列行为核对](条文补录2301.lean#L54) · [第 14 条 · 编制文件](条文补录1601.lean#L90) · [16](漳州市政务服务条例.lean#L11) · [17](漳州市政务服务条例.lean#L27) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 20 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 21 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 22 条 · 施行日](条文补录001.lean#L587) |
| [漳州市海绵城市建设管理条例](原文/漳州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 5 条 · 层级职责核对](条文补录4701.lean#L88) · [第 6 条 · 职责分工事项](条文补录801.lean#L146) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 10 条 · 并列行为核对](条文补录2301.lean#L68) · [第 11 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 12 条 · 会同办理](条文补录1201.lean#L117) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 14 条 · 义务](行为规范001.lean#L163) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L167) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 18 条 · 分项义务](条文补录301.lean#L166) · [第 19 条 · 并列三项任务](条文补录1101.lean#L78) · [20](漳州市海绵城市建设管理条例.lean#L11) · [第 21 条 · 并列行为核对](条文补录2301.lean#L82) · [第 22 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 23 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 24 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 25 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 26 条 · 责任转致核对](条文补录3301.lean#L40) · [第 27 条 · 罚款区间](数值规则.lean#L124) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 30 条 · 施行日](条文补录001.lean#L600) |
| [“漳州110”发展促进条例](原文/“漳州110”发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197a060495179f4) | 18 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 9 条 · 并列三项任务](条文补录1101.lean#L13) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 18 条 · 施行日](条文补录001.lean#L14) |
| [漳州古城保护条例](原文/漳州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 主体权利行使](条文补录901.lean#L12) · [第 8 条 · 直接负责事项](条文补录801.lean#L11) · [第 9 条 · 听取职责核对](条文补录2801.lean#L13) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 13 条 · 周期办理](条文补录1201.lean#L13) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 15 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 17 条 · 规划方案核对](条文补录1401.lean#L13) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 22 条 · 禁止行为](条文补录001.lean#L27) · [第 23 条 · 禁止行为](条文补录001.lean#L47) · [第 24 条 · 分句条件义务](条文补录601.lean#L14) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 27 条 · 制定文件](条文补录1601.lean#L25) · [第 28 条 · 罚款区间](条文补录001.lean#L65) · [第 29 条 · 罚款区间](数值规则.lean#L11) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 33 条 · 施行日](条文补录14401.lean#L14) |
| [漳州市农用地土壤污染防治办法](原文/漳州市农用地土壤污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 8 条 · 及时办理](条文补录1201.lean#L39) · [第 9 条 · 制定编制主体](条文补录2201.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L35) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 19 条 · 会同办理](条文补录1201.lean#L65) · [第 21 条 · 罚款区间](条文补录001.lean#L180) · [第 22 条 · 罚款区间](数值规则.lean#L24) · [第 23 条 · 罚款区间](条文补录001.lean#L194) · [第 24 条 · 法律法规转致](条文补录1001.lean#L26) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 26 条 · 可选申请及提议](条文补录3101.lean#L96) |
| [漳州市城市文明养犬若干规定](原文/漳州市城市文明养犬若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 5 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 7 条 · 日数余量](条文补录001.lean#L222) · [第 8 条 · 日数余量](条文补录001.lean#L238) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 11 条 · 任一情形](条文补录001.lean#L253) · [第 12 条 · 任一情形](条文补录001.lean#L271) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [15](施行日期.lean#L1) |
| [漳州市大气污染防治条例](原文/漳州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L46) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 规定要求核对](条文补录1401.lean#L39) · [第 6 条 · 加强工作](条文补录1701.lean#L25) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 8 条 · 层级履行核对](条文补录4701.lean#L13) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 10 条 · 义务](行为规范001.lean#L42) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 层级履行核对](条文补录4701.lean#L43) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 18 条 · 义务](行为规范001.lean#L46) · [第 19 条 · 鼓励事项](条文补录1501.lean#L40) · [第 20 条 · 周期办理](条文补录1201.lean#L78) · [第 21 条 · 层级权限核对](条文补录4701.lean#L58) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 24 条 · 制定文件](条文补录1601.lean#L77) · [第 25 条 · 数量下限](条文补录101.lean#L39) · [第 26 条 · 推进职责核对](条文补录2801.lean#L52) · [第 27 条 · 义务](行为规范001.lean#L50) · [第 28 条 · 分句条件义务](条文补录601.lean#L53) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 30 条 · 各级职责](条文补录701.lean#L40) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 32 条 · 罚款区间](条文补录001.lean#L287) · [第 33 条 · 罚款区间](条文补录001.lean#L300) · [第 34 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 35 条 · 罚款区间](条文补录001.lean#L313) · [第 36 条 · 罚款区间](数值规则.lean#L38) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 38 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 40 条 · 施行日](条文补录14201.lean#L31) |
| [漳州市市区内河管理规定](原文/漳州市市区内河管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 明确事项核对](条文补录3001.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L57) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 7 条 · 直接负责事项](条文补录801.lean#L86) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 10 条 · 义务](行为规范001.lean#L61) · [第 11 条 · 义务](行为规范001.lean#L65) · [第 12 条 · 并列三项任务](条文补录1101.lean#L26) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 规划方案核对](条文补录1401.lean#L52) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 16 条 · 数量上限](条文补录101.lean#L52) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L69) · [第 20 条 · 禁止行为](条文补录001.lean#L326) · [第 21 条 · 罚款区间](数值规则.lean#L51) · [第 22 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 24 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 25 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 26 条 · 施行日](条文补录14201.lean#L45) |
| [漳州市户外广告和招牌设置管理办法](原文/漳州市户外广告和招牌设置管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 数量下限](条文补录101.lean#L64) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 8 条 · 标准规范核对](条文补录1401.lean#L91) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 任一情形](条文补录001.lean#L427) · [第 11 条 · 分项义务](条文补录301.lean#L101) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 工作日数余量](条文补录001.lean#L449) · [第 15 条 · 工作日数余量](条文补录001.lean#L465) · [第 16 条 · 数量上限](条文补录101.lean#L76) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 条件义务](条文补录401.lean#L119) · [第 19 条 · 并列行为核对](条文补录2301.lean#L40) · [第 20 条 · 立即办理](条文补录1201.lean#L91) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 22 条 · 及时办理](条文补录1201.lean#L104) · [第 23 条 · 义务](行为规范001.lean#L106) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 25 条 · 义务](行为规范001.lean#L110) · [第 26 条 · 罚款区间](条文补录001.lean#L483) · [第 27 条 · 罚款区间](条文补录001.lean#L496) · [第 28 条 · 罚款区间](条文补录001.lean#L509) · [第 29 条 · 罚款区间](条文补录001.lean#L522) · [第 30 条 · 罚款区间](条文补录001.lean#L535) · [第 31 条 · 罚款区间](数值规则.lean#L98) · [第 32 条 · 罚款区间](条文补录001.lean#L548) · [第 33 条 · 罚款区间](条文补录001.lean#L561) · [第 34 条 · 罚款区间](条文补录001.lean#L574) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 37 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 38 条 · 施行日](条文补录14201.lean#L87) |
| [漳州市海域养殖污染防治办法](原文/漳州市海域养殖污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 并列三项任务](条文补录1101.lean#L52) · [第 7 条 · 义务](行为规范001.lean#L132) · [第 8 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 10 条 · 义务](行为规范001.lean#L136) · [第 12 条 · 义务](行为规范001.lean#L140) · [第 13 条 · 办理程度核对](条文补录2501.lean#L26) · [第 14 条 · 条件义务](条文补录401.lean#L145) · [第 15 条 · 分项义务](条文补录301.lean#L142) · [第 16 条 · 义务](行为规范001.lean#L144) · [第 17 条 · 义务](行为规范001.lean#L148) · [第 18 条 · 义务](行为规范001.lean#L152) · [第 19 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 20 条 · 标准规范核对](条文补录1401.lean#L104) · [第 21 条 · 分句条件义务](条文补录601.lean#L131) · [第 22 条 · 义务](行为规范001.lean#L156) · [第 23 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 24 条 · 罚款区间](数值规则.lean#L111) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 27 条 · 施行日](条文补录14201.lean#L101) |
| [漳州市生活垃圾管理办法](原文/漳州市生活垃圾管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 决定审批主体](条文补录2201.lean#L77) · [第 4 条 · 并列五项任务](条文补录1101.lean#L91) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L104) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 8 条 · 普遍禁止](条文补录701.lean#L66) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 10 条 · 禁令和义务分句分别核对](条文补录10301.lean#L28) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 12 条 · 鼓励事项](条文补录1501.lean#L68) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L174) · [第 17 条 · 清单义务适用](条文补录2001.lean#L41) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 19 条 · 决定审批主体](条文补录2201.lean#L90) · [第 20 条 · 分句条件义务](条文补录601.lean#L144) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 22 条 · 数量上限](条文补录101.lean#L88) · [第 23 条 · 普遍禁止](条文补录701.lean#L79) · [第 24 条 · 分项义务](条文补录301.lean#L187) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 26 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 27 条 · 鼓励事项](条文补录1501.lean#L82) · [第 28 条 · 并列义务](条文补录401.lean#L158) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 30 条 · 罚款区间](条文补录001.lean#L613) · [第 31 条 · 罚款区间](条文补录001.lean#L628) · [第 32 条 · 罚款区间](数值规则.lean#L137) · [第 33 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 36 条 · 责任转致核对](条文补录3301.lean#L54) · [第 37 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) |
| [漳州市饮用水水源保护办法](原文/漳州市饮用水水源保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 公示公开要求](条文补录2401.lean#L50) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 5 条 · 村居委员会职责](条文补录701.lean#L92) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 两项禁止](条文补录601.lean#L157) · [第 8 条 · 分项禁止](条文补录301.lean#L209) · [第 9 条 · 分项禁止](条文补录301.lean#L232) · [第 10 条 · 分项禁止](条文补录301.lean#L259) · [第 11 条 · 分项禁止](条文补录301.lean#L279) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 15 条 · 组织活动](条文补录1701.lean#L64) · [第 16 条 · 罚款区间](条文补录001.lean#L641) · [第 17 条 · 罚款区间](条文补录001.lean#L654) · [第 18 条 · 罚款区间](条文补录001.lean#L667) · [第 19 条 · 罚款上限](条文补录101.lean#L108) · [第 20 条 · 罚款区间](条文补录001.lean#L680) · [第 21 条 · 罚款区间](数值规则.lean#L150) · [第 22 条 · 责任转致核对](条文补录3301.lean#L68) · [第 23 条 · 任一情形](条文补录001.lean#L693) · [第 24 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 25 条 · 施行日](条文补录14201.lean#L115) |
| [漳州水仙花保护管理办法](原文/漳州水仙花保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 义务](行为规范001.lean#L181) · [第 3 条 · 直接负责事项](条文补录801.lean#L176) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 义务](行为规范001.lean#L185) · [第 6 条 · 义务](行为规范001.lean#L189) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 义务](行为规范001.lean#L193) · [第 11 条 · 义务](行为规范001.lean#L197) · [第 12 条 · 义务](行为规范001.lean#L201) · [第 13 条 · 鼓励事项](条文补录1501.lean#L110) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 15 条 · 义务](行为规范001.lean#L205) · [第 16 条 · 分句条件义务](条文补录601.lean#L170) · [第 21 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 22 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 24 条 · 施行日](条文补录001.lean#L710) |
