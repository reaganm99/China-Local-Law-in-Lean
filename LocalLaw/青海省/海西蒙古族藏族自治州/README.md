# 海西蒙古族藏族自治州地方性法规

[返回青海省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **364 条**，0 件条数待核。已开始 10 件，含 303 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [海西蒙古族藏族自治州农牧区人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f)

索引公布日 2024-09-10，施行日 2024-10-01。

> 第十四条　政府建设的农牧区人居环境治理基础设施可以选择以下运营维护方式：
> （一）由乡镇人民政府、街道办事处运营维护；
> （二）委托所在村民委员会运营维护；
> （三）通过招投标、竞争性谈判等公平竞争方式确定符合条件的单位运营维护。
> 村民自筹自建的农牧区人居环境治理基础设施，可以由所有权人自行管理或者参照前款规定的方式运营维护。

[第 14 条 · 两款 · 查看 Lean 形式化](海西蒙古族藏族自治州农牧区人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款。政府建设的设施可由乡镇政府或街道办事处、受委托的所在村委会或经公平竞争确定的合格单位运营维护；村民自筹自建的设施还可由所有权人自行管理。 -/
inductive MaintenanceMode where
  | townshipOrSubdistrict
  | delegatedLocalCommittee
  | qualifiedUnitSelectedFairly
  | ownerManaged

def maintenanceAllowed (residentBuiltAndFunded : Bool) (mode : MaintenanceMode) : Bool :=
  match mode with
  | .ownerManaged => residentBuiltAndFunded
  | _ => true

theorem ownerManagementForResidentBuilt :
    maintenanceAllowed true .ownerManaged = true ∧
    maintenanceAllowed false .ownerManaged = false := ⟨rfl, rfl⟩

example : maintenanceAllowed false .qualifiedUnitSelectedFairly = true := by decide
example : maintenanceAllowed false .ownerManaged = false := by decide
```

</details>

> 第四十条　违反本条例第三十八条规定的，由县级以上人民政府相关职能部门给予警告，并责令限期改正；逾期不改正的，处五百元以下罚款。

[第 40 条 · 罚款部分 · 查看 Lean 形式化](海西蒙古族藏族自治州农牧区人居环境治理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款部分。违反第三十八条并经责令限期改正后逾期不改正的，适用五百元以下罚款。 -/
def fineWithinArticle (article38Violation orderedToCorrect overdueUncorrected : Bool)
    (yuan : Nat) : Bool :=
  article38Violation && orderedToCorrect && overdueUncorrected &&
    decide (0 < yuan ∧ yuan ≤ 500)

theorem fineLimitAtFiveHundred :
    fineWithinArticle true true true 500 = true ∧
    fineWithinArticle true true true 501 = false := by decide

example : fineWithinArticle true true true 350 = true := by decide
example : fineWithinArticle true true false 350 = false := by decide
```

</details>

### [海西蒙古族藏族自治州冷湖天文观测环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed)

索引公布日 2022-10-13，施行日 2023-01-01。

> 第九条　冷湖天文观测环境暗夜保护核心区内，严格控制光源种类和亮度，所有户外固定夜间照明设施的照射方向应当低于水平线向下30度。
> 冷湖天文观测环境暗夜保护缓冲区内，所有户外固定夜间照明设施的照射方向应当控制在水平线以下。

[第 9 条 · 暗夜保护核心区及缓冲区的户外固定夜间照明 · 查看 Lean 形式化](海西蒙古族藏族自治州冷湖天文观测环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暗夜保护核心区及缓冲区的户外固定夜间照明。以千分之一度为计量单位，水平线为零且向下为正，核心区照射方向须向下超过30度，缓冲区须向下超过0度。 -/
inductive DarkSkyLightingZone where
  | core | buffer

def fixedNightLightDirectionComplies
    (zone : DarkSkyLightingZone) (downwardMillidegrees : Int) : Prop :=
  match zone with
  | .core => 30000 < downwardMillidegrees
  | .buffer => 0 < downwardMillidegrees

theorem coreLightDirectionMeetsBufferThreshold (angle : Int)
    (h : fixedNightLightDirectionComplies .core angle) :
    fixedNightLightDirectionComplies .buffer angle := by
  change (30000 : Int) < angle at h
  change (0 : Int) < angle
  omega

example : fixedNightLightDirectionComplies .core 30001 := by
  unfold fixedNightLightDirectionComplies
  decide

example : ¬ fixedNightLightDirectionComplies .core 30000 := by
  unfold fixedNightLightDirectionComplies
  decide

example : ¬ fixedNightLightDirectionComplies .buffer 0 := by
  unfold fixedNightLightDirectionComplies
  decide
```

</details>

> 第十条　冷湖天文观测环境暗夜保护核心区内拟规划建设项目应当由项目建设单位组织开展天文观测环境影响专项评价，评价报告应当经自治州科学技术主管部门审批；暗夜保护缓冲区内拟规划建设项目，应当向自治州科学技术主管部门备案。
> 冷湖天文观测环境暗夜保护核心区内禁止规划建设对当地天文观测环境产生影响的项目，禁止开展影响天文观测环境的活动。

[第 10 条 · 暗夜保护核心区及缓冲区拟规划建设项目 · 查看 Lean 形式化](海西蒙古族藏族自治州冷湖天文观测环境保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暗夜保护核心区及缓冲区拟规划建设项目。核心区项目由建设单位组织专项评价并取得州科技主管部门对报告的审批，且禁止规划建设影响当地天文观测环境的项目。缓冲区项目须备案。 -/
inductive DarkSkyProjectZone where
  | core | buffer

def meetsObservatoryProjectRequirements
    (zone : DarkSkyProjectZone)
    (assessmentOrganized reportApproved filed affectsObservations : Bool) : Prop :=
  match zone with
  | .core =>
    assessmentOrganized = true ∧ reportApproved = true ∧ affectsObservations = false
  | .buffer => filed = true

theorem approvedCoreProjectFailsIfItAffectsObservations (filed : Bool) :
    ¬ meetsObservatoryProjectRequirements .core true true filed true := by
  simp [meetsObservatoryProjectRequirements]

example : meetsObservatoryProjectRequirements .core true true false false := by
  unfold meetsObservatoryProjectRequirements
  decide

example : meetsObservatoryProjectRequirements .buffer false false true false := by
  unfold meetsObservatoryProjectRequirements
  decide

example : ¬ meetsObservatoryProjectRequirements .buffer true true false false := by
  unfold meetsObservatoryProjectRequirements
  decide
```

</details>

### [海西蒙古族藏族自治州城镇管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08)

索引公布日 2017-10-11，施行日 2017-12-01。

> 第二十三条　城镇公共设施在验收合格后应当按合同约定的时间或者规定的时间办理移交接管手续。未完成移交的，由建设单位负责养护管理；已完成移交的，由城镇管理主管部门直接负责管理或者通过招标等方式确定的管理单位负责管理。

[第 23 条 · 公共设施移交及养护管理 · 查看 Lean 形式化](海西蒙古族藏族自治州城镇管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施移交及养护管理。验收合格后按合同约定或规定时间办理移交接管。未移交由建设单位养护管理，已移交由主管部门或依法确定的管理单位管理。 -/
inductive Article23Manager where
  | builder
  | authority
  | selectedOperator
  deriving DecidableEq

def facilityHandoverDue (accepted deadlineReached : Bool) : Bool :=
  accepted && deadlineReached

def facilityManagerAllowed (handedOver : Bool) (manager : Article23Manager) : Bool :=
  if handedOver then
    decide (manager = .authority ∨ manager = .selectedOperator)
  else
    decide (manager = .builder)

theorem builderMaintainsBeforeHandover (manager : Article23Manager) :
    facilityManagerAllowed false manager = true ↔ manager = .builder := by
  cases manager <;> decide

example : facilityManagerAllowed true .selectedOperator = true := by decide
example : facilityManagerAllowed true .builder = false := by decide
```

</details>

> 第三十四条　市、县人民政府、行委应当建立养犬检疫、免疫和登记制度。
> 饲养犬只不得影响公共环境卫生和他人生活；携带犬只外出应当束犬绳。
> 禁止携带犬只进入学校、医院、博物馆、图书馆、体育馆、商场以及县级以上人民政府确定的其他公共场所，但盲人携带导盲犬或者肢体重残人携带辅助犬的除外。公共场所的管理者或者经营者应当明确提示并劝阻携犬进入。

[第 34 条 · 第三款携犬进入公共场所禁令及例外 · 查看 Lean 形式化](海西蒙古族藏族自治州城镇管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款携犬进入公共场所禁令及例外。所列及依法确定的公共场所一般禁止携犬进入，盲人携带导盲犬和肢体重残人携带辅助犬除外。 -/
def dogEntryProhibited
    (coveredPlace blind handlerHasGuideDog severePhysicalDisability handlerHasAssistanceDog : Bool) : Bool :=
  coveredPlace && !((blind && handlerHasGuideDog) ||
    (severePhysicalDisability && handlerHasAssistanceDog))

theorem guideDogException (coveredPlace severePhysicalDisability handlerHasAssistanceDog : Bool) :
    dogEntryProhibited coveredPlace true true severePhysicalDisability handlerHasAssistanceDog = false := by
  cases coveredPlace <;> rfl

example : dogEntryProhibited true false false true true = false := by decide
example : dogEntryProhibited true false true false false = true := by decide
```

</details>

### [海西蒙古族藏族自治州木里矿区生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde)

索引公布日 2023-08-28，施行日 2023-10-01。

> 第四条　自治州、天峻县人民政府应当将木里矿区生态环境保护纳入国民经济和社会发展规划，制定木里矿区年度生态环境保护工作计划，将木里矿区生态环境保护工作经费纳入本级财政预算，建立常态化、长效化保护和修复工作机制。
> 自治州人民政府应当将木里矿区生态环境保护目标完成情况纳入本级人民政府负有生态环境保护监督管理职责的部门、天峻县人民政府和州木里煤田生态环境保护局年度目标责任考核的内容。

[第 4 条 · 自治州、天峻县人民政府的规划和经费职责 · 查看 Lean 形式化](海西蒙古族藏族自治州木里矿区生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州、天峻县人民政府的规划和经费职责。生态环境保护须纳入发展规划，同时制定年度计划、列入同级财政预算并建立长效保护和修复机制 -/
def protectionPlanningCompliance (developmentPlan annualPlan fiscalBudget longTermMechanism : Bool) : Bool :=
  developmentPlan && annualPlan && fiscalBudget && longTermMechanism

theorem planningRequiresAnnualPlanAndBudget {development annual budget mechanism : Bool}
    (h : protectionPlanningCompliance development annual budget mechanism = true) :
    annual = true ∧ budget = true := by
  cases annual <;> cases budget <;> simp_all [protectionPlanningCompliance]

example : protectionPlanningCompliance true true true true = true := by decide
example : protectionPlanningCompliance true true false true = false := by decide
```

</details>

> 第十二条　自治州、天峻县人民政府自然资源、生态环境、林业和草原、水利、气象等部门及州木里煤田生态环境保护局应当建立健全生态环境监测、信息传输、预警服务、技术保障、评价服务系统，对木里矿区生态保护修复与利用实行专项监测。

[第 12 条 · 有关部门和州木里煤田生态环境保护局的监测职责 · 查看 Lean 形式化](海西蒙古族藏族自治州木里矿区生态环境保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门和州木里煤田生态环境保护局的监测职责。须建全五项服务保障系统并对生态保护修复与利用实行专项监测 -/
def ecologicalMonitoringCompliance (monitoring transmission warning technical evaluation specialMonitoring : Bool) : Bool :=
  monitoring && transmission && warning && technical && evaluation && specialMonitoring

theorem systemsAloneDoNotMeetMonitoringRule (monitoring transmission warning technical evaluation : Bool) :
    ecologicalMonitoringCompliance monitoring transmission warning technical evaluation false = false := by
  simp [ecologicalMonitoringCompliance]

example : ecologicalMonitoringCompliance true true true true true true = true := by decide
example : ecologicalMonitoringCompliance true true true true true false = false := by decide
```

</details>

### [海西蒙古族藏族自治州餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43)

索引公布日 2025-10-16，施行日 2026-01-01。

> 第十条　餐厨垃圾产生者和收集、运输、处置单位应当建立餐厨垃圾管理台账，真实、完整记录餐厨垃圾的种类、数量、去向、用途等情况，并按月向当地餐厨垃圾管理主管部门报备。台账资料应当至少保存两年，以备核查。

[第 10 条 · 餐厨垃圾管理台账的记录、报备和保存 · 查看 Lean 形式化](海西蒙古族藏族自治州餐厨垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨垃圾管理台账的记录、报备和保存。适用主体应建立台账并如实完整记录，按月报备，台账资料至少保存两年。 -/
def wasteLedgerComplies (accurateComplete monthlyReport : Bool) (yearsRetained : Nat) : Prop :=
  accurateComplete = true ∧ monthlyReport = true ∧ 2 ≤ yearsRetained

theorem shortRetentionFailsWasteLedger (accurateComplete monthlyReport : Bool)
    (yearsRetained : Nat) (short : yearsRetained < 2) :
    ¬ wasteLedgerComplies accurateComplete monthlyReport yearsRetained := by
  intro compliance
  exact Nat.not_lt_of_ge compliance.2.2 short

example : wasteLedgerComplies true true 2 := by
  unfold wasteLedgerComplies
  decide

example : ¬ wasteLedgerComplies true false 3 := by
  unfold wasteLedgerComplies
  decide
```

</details>

> 第十八条　餐厨垃圾收集、运输、处置单位不得擅自停业、歇业。确需停业、歇业的，应当提前六个月向当地餐厨垃圾管理主管部门报告，经同意后方可停业或者歇业。

[第 18 条 · 餐厨垃圾收集、运输、处置单位停业或歇业 · 查看 Lean 形式化](海西蒙古族藏族自治州餐厨垃圾管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨垃圾收集、运输、处置单位停业或歇业。确需停业或歇业的，应提前六个月向当地主管部门报告并获得同意。 -/
def wasteClosureAllowed (necessary approved : Bool) (noticeMonths : Nat) : Prop :=
  necessary = true ∧ 6 ≤ noticeMonths ∧ approved = true

theorem closureAtSixMonthsRequiresApproval (approved : Bool) :
    wasteClosureAllowed true approved 6 ↔ approved = true := by
  constructor
  · intro permission
    exact permission.2.2
  · intro consent
    exact ⟨rfl, Nat.le_refl 6, consent⟩

example : wasteClosureAllowed true true 6 := by
  unfold wasteClosureAllowed
  decide

example : ¬ wasteClosureAllowed true true 5 := by
  unfold wasteClosureAllowed
  decide
```

</details>

### [海西蒙古族藏族自治州消防条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555)

索引公布日 2026-04-10。

> 第二十七条　本条例自2026年6月1日起施行。

[第 27 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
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
| [海西蒙古族藏族自治州农牧区人居环境治理条例](原文/海西蒙古族藏族自治州农牧区人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14035.lean#L11) · [第 3 条 · 并列工作原则逐项记录](条文补录14032.lean#L12) · [第 4 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 5 条 · 同一义务下的连续要求记录](条文补录14001.lean#L28) · [第 6 条 · 同一义务下的连续要求记录](条文补录14001.lean#L45) · [第 7 条 · 机构身份与职责记录](条文补录14027.lean#L10) · [第 8 条 · 同一义务下的连续要求记录](条文补录14001.lean#L62) · [第 10 条 · 转引依据与办理记录](条文补录14020.lean#L10) · [第 11 条 · 同一义务下的连续要求记录](条文补录14001.lean#L79) · [第 12 条 · 适用语境与履行义务](条文补录14036.lean#L11) · [第 13 条 · 同一义务下的连续要求记录](条文补录14001.lean#L96) · [14](海西蒙古族藏族自治州农牧区人居环境治理条例.lean#L11) · [第 15 条 · 机构身份与应办事项记录](条文补录14027.lean#L28) · [第 16 条 · 列举事项的分项归属](条文补录14013.lean#L12) · [第 17 条 · 适用语境与履行义务](条文补录14036.lean#L28) · [第 18 条 · 同一义务下的连续要求记录](条文补录14001.lean#L113) · [第 20 条 · 同一义务下的连续要求记录](条文补录14001.lean#L130) · [第 21 条 · 适用语境与履行义务](条文补录14036.lean#L45) · [第 22 条 · 主语或事项与履行记录](条文补录14011.lean#L12) · [第 23 条 · 同一义务下的连续要求记录](条文补录14001.lean#L147) · [第 24 条 · 分工和事项分别核对](条文补录14010.lean#L10) · [第 25 条 · 同一义务下的连续要求记录](条文补录14001.lean#L164) · [第 26 条 · 列举禁令的行为命中](条文补录14013.lean#L29) · [第 27 条 · 两项措施逐项核对](条文补录14031.lean#L12) · [第 30 条 · 同一义务下的连续要求记录](条文补录14001.lean#L181) · [第 31 条 · 主语或事项与履行记录](条文补录14011.lean#L30) · [第 33 条 · 同一义务下的连续要求记录](条文补录14001.lean#L198) · [第 34 条 · 逐项要求的履行记录](条文补录14013.lean#L46) · [第 35 条 · 指定主体实际经办的核对](条文补录14025.lean#L10) · [第 36 条 · 同一义务下的连续要求记录](条文补录14001.lean#L215) · [第 37 条 · 主语或事项与履行记录](条文补录14011.lean#L48) · [第 38 条 · 列举前两项禁止核对](条文补录14016.lean#L11) · [第 39 条 · 处理依据转引核对](条文补录14009.lean#L11) · [40](海西蒙古族藏族自治州农牧区人居环境治理条例.lean#L38) · [第 41 条 · 处分对象及认定核对](条文补录14009.lean#L29) · [第 42 条 · 参照依据与可比性记录](条文补录14020.lean#L26) · [第 43 条 · 施行日](条文补录14201.lean#L28) |
| [海西蒙古族藏族自治州冷湖天文观测环境保护条例](原文/海西蒙古族藏族自治州冷湖天文观测环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed) | 22 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L29) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14019.lean#L12) · [第 4 条 · 同版术语与属类核对](条文补录14038.lean#L12) · [第 5 条 · 并列工作原则逐项记录](条文补录14032.lean#L29) · [第 6 条 · 适用语境与履行义务](条文补录14036.lean#L62) · [第 7 条 · 指定主体实际经办的核对](条文补录14025.lean#L27) · [9](海西蒙古族藏族自治州冷湖天文观测环境保护条例.lean#L11) · [10](海西蒙古族藏族自治州冷湖天文观测环境保护条例.lean#L45) · [第 11 条 · 指定主体实际经办的核对](条文补录14025.lean#L44) · [第 14 条 · 适用语境与履行义务](条文补录14036.lean#L79) · [第 15 条 · 同一义务下的连续要求记录](条文补录14001.lean#L232) · [第 16 条 · 机构身份与应办事项记录](条文补录14027.lean#L46) · [第 17 条 · 指定主体实际经办的核对](条文补录14025.lean#L61) · [第 18 条 · 处理依据转引核对](条文补录14009.lean#L47) · [第 19 条 · 责令事项及前提核对](条文补录14009.lean#L65) · [第 20 条 · 责令事项及前提核对](条文补录14009.lean#L83) · [第 21 条 · 处分对象及认定核对](条文补录14009.lean#L101) · [第 22 条 · 施行日](条文补录14201.lean#L42) |
| [海西蒙古族藏族自治州城镇管理条例](原文/海西蒙古族藏族自治州城镇管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08) | 69 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 同一义务下的连续要求记录](条文补录14001.lean#L249) · [第 4 条 · 适用语境与履行义务](条文补录14036.lean#L96) · [第 6 条 · 同一义务下的连续要求记录](条文补录14001.lean#L266) · [第 7 条 · 机构身份与应办事项记录](条文补录14027.lean#L64) · [第 8 条 · 适用语境与履行义务](条文补录14802.lean#L11) · [第 9 条 · 主语或事项与履行记录](条文补录14011.lean#L66) · [第 10 条 · 职责清单中适用项目的记录](条文补录14013.lean#L63) · [第 12 条 · 职责清单中适用项目的记录](条文补录14013.lean#L80) · [第 13 条 · 正向行为及其限定核对](条文补录14033.lean#L12) · [第 14 条 · 适用语境与履行义务](条文补录14036.lean#L113) · [第 15 条 · 明示承办与办理环节](条文补录14801.lean#L10) · [第 16 条 · 适用语境与履行义务](条文补录14036.lean#L130) · [第 17 条 · 同句分段核对义务与义务](条文补录14029.lean#L12) · [第 18 条 · 正向行为及其限定核对](条文补录14033.lean#L28) · [第 19 条 · 适用语境与履行义务](条文补录14036.lean#L147) · [第 20 条 · 加强工作力度核对](条文补录14030.lean#L13) · [第 21 条 · 义务中的两项关联记录](条文补录14018.lean#L12) · [第 22 条 · 同一义务下的连续要求记录](条文补录14001.lean#L283) · [23](海西蒙古族藏族自治州城镇管理条例.lean#L11) · [第 24 条 · 指定主体实际经办的核对](条文补录14025.lean#L78) · [第 25 条 · 逐项履行和适用性核对](条文补录14026.lean#L12) · [第 26 条 · 条件与规范方向核对](条文补录14014.lean#L11) · [第 27 条 · 义务和禁令分句分别核对](条文补录14037.lean#L12) · [第 28 条 · 分句条件禁止](条文补录14004.lean#L14) · [第 33 条 · 同句分段核对义务与义务](条文补录14029.lean#L30) · [34](海西蒙古族藏族自治州城镇管理条例.lean#L38) · [第 35 条 · 适用语境与履行义务](条文补录14036.lean#L164) · [第 36 条 · 触发事实下的义务记录](条文补录14015.lean#L13) · [第 37 条 · 适用语境与禁止行为](条文补录14036.lean#L181) · [第 38 条 · 禁令中的两个并列分支](条文补录14028.lean#L12) · [第 43 条 · 可选办理事项与权限核对](条文补录14022.lean#L12) · [第 44 条 · 计量要求的包含式下限](条文补录14024.lean#L11) · [第 45 条 · 禁止行为与对象同案核对](条文补录14033.lean#L44) · [第 46 条 · 适用语境与行使权利](条文补录14036.lean#L198) · [第 47 条 · 完整前件与应办分支](条文补录14008.lean#L11) · [第 48 条 · 机构身份与应办事项记录](条文补录14027.lean#L82) · [第 50 条 · 完整前件与应办分支](条文补录14008.lean#L28) · [第 51 条 · 公示公开要求](条文补录14006.lean#L11) · [第 52 条 · 制度建立和完善分项核对](条文补录14021.lean#L11) · [第 53 条 · 指定主体实际经办的核对](条文补录14025.lean#L95) · [第 54 条 · 机构身份与可选事项记录](条文补录14027.lean#L100) · [第 55 条 · 机构身份与可选事项记录](条文补录14027.lean#L118) · [第 56 条 · 加强工作力度核对](条文补录14030.lean#L26) · [第 58 条 · 处理依据转引核对](条文补录14009.lean#L119) · [第 61 条 · 同版引条前件](条文补录14005.lean#L12) · [第 62 条 · 同版引条前件](条文补录14005.lean#L30) · [第 66 条 · 后续条件和初始情形分开核对](条文补录14007.lean#L12) · [第 68 条 · 指定主体实际经办的核对](条文补录14025.lean#L112) · [第 69 条 · 施行日](条文补录14201.lean#L56) |
| [海西蒙古族藏族自治州木里矿区生态环境保护条例](原文/海西蒙古族藏族自治州木里矿区生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde) | 17 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录14003.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录14001.lean#L300) · [4](海西蒙古族藏族自治州木里矿区生态环境保护条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14025.lean#L129) · [第 6 条 · 适用语境与履行义务](条文补录14036.lean#L215) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14036.lean#L232) · [第 9 条 · 适用语境与履行义务](条文补录14036.lean#L249) · [第 10 条 · 按项核对明列禁止](条文补录14017.lean#L12) · [12](海西蒙古族藏族自治州木里矿区生态环境保护条例.lean#L28) · [第 13 条 · 指定主体实际经办的核对](条文补录14025.lean#L146) · [第 14 条 · 处罚条件及认定核对](条文补录14009.lean#L137) · [第 16 条 · 处理依据转引核对](条文补录14009.lean#L155) · [第 17 条 · 施行日](条文补录14201.lean#L70) |
| [海西蒙古族藏族自治州餐厨垃圾管理条例](原文/海西蒙古族藏族自治州餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14035.lean#L26) · [第 4 条 · 适用语境与履行义务](条文补录14036.lean#L266) · [第 5 条 · 机构身份与应办事项记录](条文补录14027.lean#L136) · [第 6 条 · 机构身份与应办事项记录](条文补录14027.lean#L154) · [第 7 条 · 职责分工事项](条文补录14023.lean#L11) · [第 8 条 · 同一义务下的连续要求记录](条文补录14001.lean#L317) · [第 9 条 · 机构身份与应办事项记录](条文补录14027.lean#L172) · [10](海西蒙古族藏族自治州餐厨垃圾管理条例.lean#L11) · [第 12 条 · 机构身份与应办事项记录](条文补录14027.lean#L190) · [第 13 条 · 逐项履行和适用性核对](条文补录14026.lean#L30) · [第 14 条 · 逐项要求的履行记录](条文补录14013.lean#L97) · [第 15 条 · 机构身份与应办事项记录](条文补录14027.lean#L208) · [第 16 条 · 完整前件与应办分支](条文补录14008.lean#L45) · [第 17 条 · 同句分段核对义务与禁止](条文补录14029.lean#L48) · [18](海西蒙古族藏族自治州餐厨垃圾管理条例.lean#L33) · [第 19 条 · 机构身份与应办事项记录](条文补录14027.lean#L226) · [第 20 条 · 机构身份与应办事项记录](条文补录14027.lean#L244) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 22 条 · 责令事项核对](条文补录14034.lean#L12) · [第 23 条 · 责令事项及前提核对](条文补录14009.lean#L173) · [第 24 条 · 责令事项及前提核对](条文补录14009.lean#L191) · [第 25 条 · 责令事项核对](条文补录14034.lean#L26) · [第 26 条 · 责令事项及前提核对](条文补录14009.lean#L209) · [第 27 条 · 列举行为择一核对](条文补录14002.lean#L11) · [第 28 条 · 处理依据转引核对](条文补录14009.lean#L227) · [第 29 条 · 施行日](条文补录14201.lean#L84) |
| [海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例](原文/海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 行使条件与依据](条文补录2101.lean#L12) · [第 6 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 11 条 · 明示途径核对](条文补录2701.lean#L12) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 18 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L13) · [第 20 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 22 条 · 报告报送要求](条文补录2401.lean#L11) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 条件许可行为](条文补录901.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L15) · [第 28 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 29 条 · 征求职责核对](条文补录2801.lean#L26) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 32 条 · 阶段义务](条文补录501.lean#L15) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 34 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 35 条 · 条件义务](条文补录401.lean#L28) · [第 36 条 · 报告报送要求](条文补录2401.lean#L24) · [第 37 条 · 数量下限](条文补录101.lean#L26) · [第 38 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 40 条 · 过半数](条文补录101.lean#L37) · [第 41 条 · 可选办理方式](条文补录3101.lean#L40) · [第 42 条 · 可选决策程序](条文补录3101.lean#L54) · [第 43 条 · 分句条件义务](条文补录601.lean#L14) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 45 条 · 过半数](条文补录101.lean#L52) · [第 46 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 47 条 · 条件义务](条文补录401.lean#L41) · [第 48 条 · 前件与履行记录](条文补录10701.lean#L12) · [第 49 条 · 条件义务](条文补录401.lean#L54) · [第 50 条 · 主体许可行为](条文补录901.lean#L25) · [第 52 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 53 条 · 加强工作](条文补录1701.lean#L12) · [第 54 条 · 义务](行为规范001.lean#L12) · [第 55 条 · 义务](行为规范001.lean#L16) · [第 56 条 · 期限余量](数值规则.lean#L11) · [第 57 条 · 日数余量](条文补录001.lean#L14) · [第 58 条 · 施行日](条文补录14201.lean#L14) |
| [海西蒙古族藏族自治州水资源管理条例](原文/海西蒙古族藏族自治州水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 8 条 · 适应关系核对](条文补录2701.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L23) · [第 10 条 · 登记备案要求](条文补录2401.lean#L37) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 12 条 · 规划方案核对](条文补录1401.lean#L26) · [第 13 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L27) · [第 15 条 · 制定文件](条文补录1601.lean#L25) · [第 16 条 · 加强工作](条文补录1701.lean#L25) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 18 条 · 鼓励事项](条文补录1501.lean#L12) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 20 条 · 义务](行为规范001.lean#L31) · [第 21 条 · 规划方案核对](条文补录1401.lean#L39) · [第 22 条 · 明示途径核对](条文补录2701.lean#L51) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 25 条 · 并列时效核对](条文补录2301.lean#L40) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 27 条 · 并列义务](条文补录401.lean#L67) · [第 28 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 29 条 · 罚款区间](条文补录001.lean#L28) · [第 30 条 · 罚款区间](数值规则.lean#L24) · [第 31 条 · 施行日](条文补录001.lean#L41) |
| [海西蒙古族藏族自治州消防条例](原文/海西蒙古族藏族自治州消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L35) · [第 3 条 · 鼓励事项](条文补录1501.lean#L26) · [第 4 条 · 分项义务](条文补录301.lean#L51) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 6 条 · 条件义务](条文补录401.lean#L80) · [第 9 条 · 数量下限](条文补录101.lean#L66) · [第 11 条 · 条件义务](条文补录401.lean#L93) · [第 12 条 · 分句条件义务](条文补录601.lean#L27) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L38) · [第 16 条 · 条件义务](条文补录401.lean#L106) · [第 17 条 · 义务](行为规范001.lean#L42) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 19 条 · 标准规范核对](条文补录1401.lean#L52) · [第 20 条 · 分项禁止](条文补录301.lean#L71) · [第 21 条 · 普遍禁止](条文补录701.lean#L14) · [第 22 条 · 规划方案核对](条文补录1401.lean#L65) · [第 23 条 · 罚款区间](条文补录001.lean#L54) · [第 24 条 · 罚款区间](条文补录001.lean#L67) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 26 条 · 处罚转致核对](条文补录3301.lean#L26) · [27](施行日期.lean#L1) |
| [海西蒙古族藏族自治州生态旅游高质量发展促进条例](原文/海西蒙古族藏族自治州生态旅游高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456) | 47 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 明示途径核对](条文补录2701.lean#L64) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 10 条 · 及时办理](条文补录1201.lean#L13) · [第 11 条 · 办理程度核对](条文补录2501.lean#L26) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 14 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 15 条 · 衔接关系核对](条文补录2701.lean#L77) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 19 条 · 鼓励职责核对](条文补录2801.lean#L91) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L121) · [第 22 条 · 引导职责核对](条文补录2801.lean#L104) · [第 23 条 · 阶段义务](条文补录501.lean#L28) · [第 24 条 · 引导职责核对](条文补录2801.lean#L117) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 28 条 · 推动职责核对](条文补录2801.lean#L143) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 32 条 · 推动职责核对](条文补录2801.lean#L156) · [第 34 条 · 并列义务](条文补录401.lean#L119) · [第 36 条 · 义务](行为规范001.lean#L49) · [第 38 条 · 加强工作](条文补录1701.lean#L38) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 40 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 43 条 · 责任转致核对](条文补录3301.lean#L40) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 45 条 · 罚款区间](数值规则.lean#L37) · [第 47 条 · 施行日](条文补录001.lean#L80) |
| [海西蒙古族藏族自治州移风易俗促进条例](原文/海西蒙古族藏族自治州移风易俗促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280) | 21 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 指导职责核对](条文补录2801.lean#L182) · [第 5 条 · 阶段义务](条文补录501.lean#L41) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 明示途径核对](条文补录2701.lean#L90) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 11 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 13 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 19 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 20 条 · 可选行为记录](条文补录9901.lean#L12) · [第 21 条 · 施行日](条文补录001.lean#L93) |
