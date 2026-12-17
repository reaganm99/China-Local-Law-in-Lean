# 黔南布依族苗族自治州地方性法规

[返回贵州省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 8 件**　共归档 8 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 266 / 266 个可计条号，其中 259 条涉及具体规则，另有 7 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

### [黔南布依族苗族自治州天然林保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba)

索引公布日 2018-05-18，施行日 2018-06-01。

> 第五条　县级以上人民政府应当将天然林保护管理和利用纳入国民经济和社会发展规划。
> 天然林保护经费纳入本级财政预算，天然林保护经费应当专门用于天然林的保护和管理、植被恢复及其基础设施建设，任何单位和个人不得挪用、挤占。

[第 5 条 · 天然林保护经费管理 · 查看 Lean 形式化](黔南布依族苗族自治州天然林保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 天然林保护经费管理。将经费列入本级预算，支出限于法定用途。 -/
def forestFunding (inBudget protectionOrManagement vegetationRestoration infrastructure : Bool) : Bool :=
  inBudget && (protectionOrManagement || vegetationRestoration || infrastructure)

theorem forestFunding_requiresBudget (p r i : Bool) :
    forestFunding false p r i = false := by rfl

example : forestFunding true false true false = true := by decide
example : forestFunding true false false false = false := by decide
```

</details>

> 第十二条　天然林管理工作经费按照每年每亩不低于1元，由自治州、县两级人民政府按2:8比例纳入同级财政预算。
> 县级以上人民政府应当全面落实生态补偿政策，足额配套生态补偿资金。
> 鼓励多渠道筹集天然林保护资金，引导社会资金参与天然林保护。

[第 12 条 · 天然林管理工作经费的预算标准 · 查看 Lean 形式化](黔南布依族苗族自治州天然林保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 天然林管理工作经费的预算标准。每年每亩经费至少一元，自治州、县预算份额为二比八。 -/
def annualForestBudget (areaMu stateCents countyCents : Nat) : Bool :=
  decide (areaMu * 100 ≤ stateCents + countyCents ∧ countyCents = 4 * stateCents)

theorem equalFundingShares_requireZero (area share : Nat)
    (compliant : annualForestBudget area share share = true) : share = 0 := by
  unfold annualForestBudget at compliant
  have ratio := (of_decide_eq_true compliant).2
  omega

example : annualForestBudget 100 2000 8000 = true := by decide
example : annualForestBudget 100 2500 7500 = false := by decide
example : annualForestBudget 100 1980 7920 = false := by decide
```

</details>

### [黔南布依族苗族自治州幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55)

索引公布日 2021-10-29，施行日 2021-12-01。

> 第九条　县（市）人民政府应当按照国家、省、自治州有关规定，结合实际合理规划布局农村幼儿园，完善农村学前教育公共服务体系。
> 每个乡（镇）应当至少设置一所公办中心幼儿园，常住人口3万人以上的乡（镇）原则上建设2所以上公办幼儿园。
> 常住人口2000人以上且有实际需求的村，应当优先利用村级小学富余校舍等资源建设村级公办幼儿园；居住集中的可以独立建园，人口较少或者居住分散的可以建设分园或者联合建园。

[第 9 条 · 乡镇公办中心幼儿园及公办园数量 · 查看 Lean 形式化](黔南布依族苗族自治州幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇公办中心幼儿园及公办园数量。每个乡镇至少一所公办中心园，常住人口达到三万的乡镇原则上至少两所公办园。 -/
def townKindergartenDefault (residents publicCenters publicOthers : Nat) : Bool :=
  decide (1 ≤ publicCenters) &&
    (decide (residents < 30000) || decide (2 ≤ publicCenters + publicOthers))

theorem townAtThresholdWithOnePublicKindergartenFailsDefault :
    townKindergartenDefault 30000 1 0 = false := by decide

example : townKindergartenDefault 30000 1 1 = true := by decide
example : townKindergartenDefault 29999 0 2 = false := by decide
example : townKindergartenDefault 29999 1 0 = true := by decide
```

</details>

> 第十条　教育行政部门组织编制幼儿园布局专项规划，应当综合考虑本行政区域规划居住的人口规模、分布以及交通、环境和城镇化进程等因素，按照国家和省有关规定，科学确定幼儿园的服务半径、建设数量及规模。
> 编制幼儿园布局专项规划，应当向社会公开征求意见和建议，征求意见和建议的公示时间不得少于30日。

[第 10 条 · 幼儿园布局专项规划征求意见 · 查看 Lean 形式化](黔南布依族苗族自治州幼儿园规划建设条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 幼儿园布局专项规划征求意见。编制专项规划须向社会公开征求意见和建议，公示不少于三十日。 -/
def planConsultation (publicConsultation : Bool) (noticeDays : Nat) : Bool :=
  publicConsultation && decide (30 ≤ noticeDays)

theorem consultationBelowThirtyDaysFails (days : Nat) (short : days < 30) :
    planConsultation true days = false := by
  simp [planConsultation, Nat.not_le_of_lt short]

example : planConsultation true 30 = true := by decide
example : planConsultation false 40 = false := by decide
```

</details>

### [黔南布依族苗族自治州校外托管机构管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1)

索引公布日 2026-10-16，施行日 2026-11-01。

> 第九条　设立营利性校外托管机构的，由具有登记管辖权限的市场监督管理部门办理营业执照。设立非营利性校外托管机构的，依法办理民办非企业单位登记。
> 校外托管机构的登记事项需要变更的，应当依法到原登记机关办理相应的变更事项；需要注销登记的，在办理注销登记前，在不损害托管学生利益的前提下，完成相关清算工作，并进行公告，公告结束后，依法到原登记机关办理注销手续。

[第 9 条 · 托管机构注销登记 · 查看 Lean 形式化](黔南布依族苗族自治州校外托管机构管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 托管机构注销登记。注销登记前须在不损害托管学生利益的前提下完成清算并公告，公告结束后到原登记机关办理。 -/
def CancellationProcedure (studentInterestsPreserved liquidated announced noticeEnded originalOffice : Bool) : Prop :=
  studentInterestsPreserved = true ∧ liquidated = true ∧ announced = true ∧
    noticeEnded = true ∧ originalOffice = true

theorem cancellation_blocked_before_notice_ends (interestsPreserved liquidated announced originalOffice : Bool) :
    ¬ CancellationProcedure interestsPreserved liquidated announced false originalOffice := by
  intro h
  cases h.2.2.2.1

example : CancellationProcedure true true true true true := by
  unfold CancellationProcedure
  decide

example : ¬ CancellationProcedure true true true true false := by
  unfold CancellationProcedure
  decide
```

</details>

> 第十三条　校外托管机构应当按照每二十名学生不低于一名工作人员的比例配备工作人员。有女学生的，应当配备女性工作人员。
> 中小学在职教师及其他工作人员不得设立校外托管机构，也不得在校外托管机构兼职和取得报酬，不得利用职务之便为托管机构提供生源和经营便利。

[第 13 条 · 托管机构工作人员配置 · 查看 Lean 形式化](黔南布依族苗族自治州校外托管机构管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 托管机构工作人员配置。每二十名学生不低于一名工作人员，有女学生的还须配备女性工作人员。 -/
def StaffingCompliant (students workers : Nat) (hasFemaleStudent hasFemaleWorker : Bool) : Prop :=
  students ≤ 20 * workers ∧ (hasFemaleStudent = true → hasFemaleWorker = true)

theorem female_worker_required_when_enrolled (students workers : Nat) :
    ¬ StaffingCompliant students workers true false := by
  intro h
  cases h.2 rfl

example : StaffingCompliant 21 2 true true := by
  unfold StaffingCompliant
  decide

example : ¬ StaffingCompliant 21 1 false false := by
  unfold StaffingCompliant
  decide
```

</details>

> 第二十六条　本条例自2026年11月1日起施行。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [黔南布依族苗族自治州樟江流域保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十条　樟江流域内禁止发展下列产业：
> （一）不符合国家产业政策的；
> （二）不符合环境保护要求的；
> （三）不符合樟江流域保护综合规划的。

[第 10 条 · 樟江流域内产业发展 · 查看 Lean 形式化](黔南布依族苗族自治州樟江流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 樟江流域内产业发展。三项符合性中任一欠缺即触发禁止 -/
def industryProhibited (inBasin policy environment plan : Bool) : Bool :=
  inBasin && !(policy && environment && plan)

theorem industryProhibitedDespitePolicyCompliance (environment plan : Bool)
    (failure : environment = false ∨ plan = false) :
    industryProhibited true true environment plan = true := by
  cases failure with
  | inl h => simp [industryProhibited, h]
  | inr h => simp [industryProhibited, h]

example : industryProhibited true true false true = true := by decide
example : industryProhibited true true true true = false := by decide
```

</details>

> 第二十条　樟江流域保护综合规划划定的河道管理范围内不得新建、改建、扩建建筑物，但是符合樟江流域保护综合规划要求的公共基础设施、旅游配套设施以及原有民居在原址上依法依规拆建的除外。

[第 20 条 · 综合规划划定的河道管理范围内建筑物建设 · 查看 Lean 形式化](黔南布依族苗族自治州樟江流域保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合规划划定的河道管理范围内建筑物建设。新建、改建、扩建受禁止，符合规划的公共基础设施和旅游配套设施、原有民居在原址依法依规拆建除外 -/
inductive RiverConstructionKind where
  | infrastructure | tourismFacility | existingDwelling | other

def riverConstructionException (kind : RiverConstructionKind)
    (planCompliant originalSite lawfulDemolitionAndRebuild : Bool) : Bool :=
  match kind with
  | .infrastructure | .tourismFacility => planCompliant
  | .existingDwelling => originalSite && lawfulDemolitionAndRebuild
  | .other => false

def riverConstructionProhibited (inManagedArea newAlteredOrExpanded : Bool)
    (kind : RiverConstructionKind) (planCompliant originalSite lawfulDemolitionAndRebuild : Bool) : Bool :=
  inManagedArea && newAlteredOrExpanded &&
    !(riverConstructionException kind planCompliant originalSite lawfulDemolitionAndRebuild)

theorem offsiteDwellingRebuildProhibited (planCompliant lawfulDemolitionAndRebuild : Bool) :
    riverConstructionProhibited true true .existingDwelling planCompliant false lawfulDemolitionAndRebuild = true := by
  rfl

example : riverConstructionProhibited true true .tourismFacility false false false = true := by decide
example : riverConstructionProhibited true true .infrastructure true false false = false := by decide
```

</details>

> 第二十八条　樟江流域内县级人民政府农业农村主管部门应当推广标准化水产养殖技术，预防、控制和减少水产养殖造成的水体污染。

[第 28 条 · 行政责任 · 查看 Lean 形式化](黔南布依族苗族自治州樟江流域保护条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政责任。樟江流域县级农业农村部门负责推广标准化养殖，预防、控制、减少养殖水污染。 -/
def aquacultureWaterDuty28 (countyAgricultureDepartment zhangjiangBasin aquaculturePollution standardizedPromotion : Bool) : Bool := countyAgricultureDepartment && zhangjiangBasin && aquaculturePollution && standardizedPromotion
theorem aquacultureWaterDuty28Positive : aquacultureWaterDuty28 true true true true = true := rfl
example : aquacultureWaterDuty28 true true true true = true := rfl
example : aquacultureWaterDuty28 true false true true = false := rfl
```

</details>

### [黔南布依族苗族自治州水书文化保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b)

索引公布日 2018-11-09，施行日 2019-01-01。

> 第十一条　自治州和相关的县级人民政府档案管理部门对于集体、个人所有的水书文献典籍原件损毁严重或者濒临灭失的，有权采取代为保管等确保其完整和安全的措施；必要时，可以收购或者征购。

[第 11 条 · 集体或个人所有的水书文献典籍原件 · 查看 Lean 形式化](黔南布依族苗族自治州水书文化保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体或个人所有的水书文献典籍原件。损毁严重或濒临灭失时，档案管理部门可采取保护措施，必要时可收购或征购。 -/
def mayProtect (collectiveOrPrivate severelyDamaged atRisk : Bool) : Bool :=
  collectiveOrPrivate && (severelyDamaged || atRisk)

def mayAcquire (collectiveOrPrivate severelyDamaged atRisk necessary : Bool) : Bool :=
  mayProtect collectiveOrPrivate severelyDamaged atRisk && necessary

theorem acquisition_requires_necessity (owner damaged risk : Bool) :
    mayAcquire owner damaged risk false = false := by
  simp [mayAcquire]

example : mayAcquire true false true true = true := by decide
example : mayAcquire true false false true = false := by decide
```

</details>

> 第十三条　每年六月国家规定的文化和自然遗产日后的第一周为水书文化保护宣传周。

[第 13 条 · 全文 · 查看 Lean 形式化](黔南布依族苗族自治州水书文化保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。文化和自然遗产日后第一周为水书文化保护宣传周。 -/
def shuishuPromotionWeek13 (nationalHeritageDate day : Nat) : Bool :=
  decide (nationalHeritageDate < day ∧ day ≤ nationalHeritageDate + 7)
theorem heritageWeek13 : shuishuPromotionWeek13 100 101 = true := by decide
example : shuishuPromotionWeek13 100 107 = true := by decide
example : shuishuPromotionWeek13 100 100 = false := by decide
example : shuishuPromotionWeek13 100 108 = false := by decide
```

</details>

> 第二十条　水书文化代表性项目的代表性传承人依法享受人民政府规定的文化传承补贴。

[第 20 条 · 全文 · 查看 Lean 形式化](黔南布依族苗族自治州水书文化保护条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。水书文化代表性项目的代表性传承人依法享受政府文化传承补贴。 -/
def heritageSubsidy20 (shuishu representativeProject representativeInheritor governmentSubsidy lawfulConditions : Bool) : Bool := shuishu && representativeProject && representativeInheritor && governmentSubsidy && lawfulConditions
theorem heritageSubsidy20Positive : heritageSubsidy20 true true true true true = true := rfl
example : heritageSubsidy20 true true true true true = true := rfl
example : heritageSubsidy20 true true false true true = false := rfl
```

</details>

> 第二十八条　违反本条例第二十五条第二款规定，尚不构成犯罪的，由自治州、相关县文化主管部门责令改正；有违法所得的，没收违法所得，处以5000元以上2万元以下罚款。

[第 28 条 · 违反第二十五条第二款且尚不构成犯罪的处理 · 查看 Lean 形式化](黔南布依族苗族自治州水书文化保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第二十五条第二款且尚不构成犯罪的处理。责令改正，有违法所得的还没收违法所得并处五千元至二万元罚款。 -/
def correctionRequired (unauthorizedExport constitutesCrime : Bool) : Prop :=
  unauthorizedExport = true ∧ constitutesCrime = false

def confiscationAndFine (unauthorizedExport constitutesCrime illicitGain : Bool)
    (fineYuan : Nat) : Prop :=
  correctionRequired unauthorizedExport constitutesCrime ∧ illicitGain = true ∧
    5000 ≤ fineYuan ∧ fineYuan ≤ 20000

theorem fine_endpoints_allowed :
    confiscationAndFine true false true 5000 ∧
    confiscationAndFine true false true 20000 := by
  unfold confiscationAndFine correctionRequired
  decide

example : confiscationAndFine true false true 10000 := by
  unfold confiscationAndFine correctionRequired
  decide
example : ¬ confiscationAndFine true false false 10000 := by
  unfold confiscationAndFine correctionRequired
  decide
```

</details>

### [黔南布依族苗族自治州涟江流域保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第三条　本条例所称涟江流域是指自治州境内降雨汇入涟江干流及其支流的水域和陆域，包括地下水。
> 涟江干流是指自惠水县濛江街道办事处山河村与贵阳市花溪区青岩镇思潜村交界断面至罗甸县边阳镇交砚社区涟江汇入濛江断面之间的河段。
> 涟江主要支流是指流域内集水面积在二十平方公里以上的一级、二级支流。一级支流包括龙滩河、翁吟河、冷水河、鱼梁河、威远河、水源河、芦山河、长安河；二级支流包括猛簸河、长顺河、冗雷河及王佑河。

[第 3 条 · 第三款主要支流的认定 · 查看 Lean 形式化](黔南布依族苗族自治州涟江流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款主要支流的认定。流域内一级、二级支流的集水面积须达到二十平方公里。 -/
def majorTributary (inBasin : Bool) (order areaKm2 : Nat) : Bool :=
  inBasin && (order == 1 || order == 2) && decide (20 ≤ areaKm2)

theorem firstOrderAtThreshold (inBasin : Bool) :
    majorTributary inBasin 1 20 = inBasin := by
  cases inBasin <;> decide

example : majorTributary true 2 21 = true := by decide
example : majorTributary true 1 19 = false := by decide
example : majorTributary true 3 50 = false := by decide
```

</details>

> 第三十五条　涟江流域内县级人民政府农业农村行政主管部门应当推广生物农药、生物防治等绿色防控技术，控制农药的过量使用，防止农业面源污染。

[第 35 条 · 行政责任 · 查看 Lean 形式化](黔南布依族苗族自治州涟江流域保护条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政责任。涟江流域县级农业农村主管部门负责绿色防控推广、控制过量农药使用及预防面源污染。 -/
def lianjiangOversight35 (countyAgricultureAuthority lianjiangBasin greenPreventionPromotion pesticideOveruseControl diffusePollutionPrevention : Bool) : Bool := countyAgricultureAuthority && lianjiangBasin && greenPreventionPromotion && pesticideOveruseControl && diffusePollutionPrevention
theorem lianjiangOversight35Positive : lianjiangOversight35 true true true true true = true := rfl
example : lianjiangOversight35 true true true true true = true := rfl
example : lianjiangOversight35 true false true true true = false := rfl
```

</details>

> 第三十九条　违反本条例第三十二条第二款规定，蓄水工程管理单位未对库区范围内的垃圾进行清理的，由县级人民政府水行政主管部门责令限期改正，采取补救措施，处二千元以上一万元以下罚款。

[第 39 条 · 蓄水工程管理单位未清理库区垃圾的罚款 · 查看 Lean 形式化](黔南布依族苗族自治州涟江流域保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蓄水工程管理单位未清理库区垃圾的罚款。适用该条的罚款金额须在二千元至一万元之间，含两端。 -/
def reservoirFineInRange (art39Applies : Bool) (amount : Nat) : Bool :=
  art39Applies && decide (2000 ≤ amount ∧ amount ≤ 10000)

theorem reservoirFineEndpoints :
    reservoirFineInRange true 2000 = true ∧
    reservoirFineInRange true 10000 = true := by decide

example : reservoirFineInRange true 5000 = true := by decide
example : reservoirFineInRange true 10001 = false := by decide
example : reservoirFineInRange false 5000 = false := by decide
```

</details>

### [黔南布依族苗族自治州立法条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5)

按索引 2026-04-11 公布版本，2026-05-01 施行。

> 第二十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后，将地方性法规草案及其说明等向社会公布、征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 25 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](黔南布依族苗族自治州立法条例.lean#L13)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [黔南布依族苗族自治州天然林保护条例](原文/黔南布依族苗族自治州天然林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba) | 27 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14033.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14017.lean#L12) · [第 4 条 · 并列工作原则逐项记录](条文补录14026.lean#L12) · [5](黔南布依族苗族自治州天然林保护条例.lean#L11) · [第 6 条 · 直接负责事项](条文补录14020.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14022.lean#L10) · [第 8 条 · 机构身份与应办事项记录](条文补录14022.lean#L28) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 10 条 · 机构身份与应办事项记录](条文补录14022.lean#L46) · [第 11 条 · 机构身份与应办事项记录](条文补录14022.lean#L64) · [12](黔南布依族苗族自治州天然林保护条例.lean#L26) · [第 13 条 · 机构身份与应办事项记录](条文补录14022.lean#L82) · [第 14 条 · 适用语境与履行义务](条文补录14034.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14034.lean#L28) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 17 条 · 直接禁止行为](条文补录14032.lean#L13) · [第 18 条 · 机构身份与应办事项记录](条文补录14022.lean#L100) · [第 19 条 · 工作措施与目标分列核对](条文补录14025.lean#L12) · [第 20 条 · 后续条件和初始情形分开核对](条文补录14005.lean#L12) · [第 21 条 · 处罚条件及认定核对](条文补录14007.lean#L11) · [第 22 条 · 责令事项及前提核对](条文补录14007.lean#L29) · [第 23 条 · 责令事项及前提核对](条文补录14007.lean#L47) · [第 24 条 · 处分对象及认定核对](条文补录14007.lean#L65) · [第 25 条 · 处理依据转引核对](条文补录14007.lean#L83) · [第 26 条 · 参照依据与可比性记录](条文补录14018.lean#L10) · [第 27 条 · 何时开始施行](条文补录14201.lean#L14) |
| [黔南布依族苗族自治州幼儿园规划建设条例](原文/黔南布依族苗族自治州幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14033.lean#L26) · [第 3 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录14034.lean#L45) · [第 5 条 · 适用语境与履行义务](条文补录14034.lean#L62) · [第 6 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 7 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 8 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [9](黔南布依族苗族自治州幼儿园规划建设条例.lean#L11) · [10](黔南布依族苗族自治州幼儿园规划建设条例.lean#L29) · [第 11 条 · 适用语境与履行义务](条文补录14034.lean#L79) · [第 12 条 · 限定方式与禁止行为](条文补录14034.lean#L96) · [第 13 条 · 机构身份与应办事项记录](条文补录14022.lean#L118) · [第 14 条 · 适用语境与履行义务](条文补录14034.lean#L113) · [第 15 条 · 适用语境与履行义务](条文补录14034.lean#L130) · [第 16 条 · 同句分段核对禁止与禁止](条文补录14023.lean#L12) · [第 17 条 · 完整前件与应办分支](条文补录14006.lean#L11) · [第 18 条 · 完整前件与应办分支](条文补录14006.lean#L28) · [第 19 条 · 同一义务下的连续要求记录](条文补录14001.lean#L28) · [第 20 条 · 报请批准或通过与结果记录](条文补录14031.lean#L13) · [第 21 条 · 同句分段核对义务与义务](条文补录14801.lean#L12) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 23 条 · 同一记录办理事项核对](条文补录14002.lean#L11) · [第 24 条 · 两处明示条件及对应事项核对](条文补录14005.lean#L30) · [第 25 条 · 后续时点下的义务记录](条文补录14012.lean#L13) · [第 26 条 · 两项措施逐项核对](条文补录14025.lean#L31) · [第 27 条 · 适用语境与履行义务](条文补录14034.lean#L147) · [第 28 条 · 同一义务下的连续要求记录](条文补录14001.lean#L45) · [第 29 条 · 适用语境与履行义务](条文补录14034.lean#L164) · [第 30 条 · 机构身份与应办事项记录](条文补录14022.lean#L136) · [第 31 条 · 同版引款前件](条文补录14004.lean#L12) · [第 32 条 · 责令限期改正事项核对](条文补录14008.lean#L11) · [第 33 条 · 按项核对择一事由](条文补录14015.lean#L12) · [第 34 条 · 处罚条件及认定核对](条文补录14007.lean#L101) · [第 35 条 · 责令事项及前提核对](条文补录14007.lean#L119) · [第 36 条 · 处理依据转引核对](条文补录14007.lean#L137) · [第 37 条 · 参照依据与可比性记录](条文补录14018.lean#L26) · [第 38 条 · 转引依据与办理记录](条文补录14018.lean#L42) · [第 39 条 · 何时开始施行](条文补录14201.lean#L28) |
| [黔南布依族苗族自治州校外托管机构管理条例](原文/黔南布依族苗族自治州校外托管机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1) | 26 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14033.lean#L41) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14017.lean#L30) · [第 4 条 · 制度建设动作核对](条文补录14019.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 7 条 · 适用语境与履行义务](条文补录14034.lean#L181) · [第 8 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [9](黔南布依族苗族自治州校外托管机构管理条例.lean#L11) · [第 10 条 · 单项政策用词核对](条文补录14802.lean#L10) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 12 条 · 正向行为及其限定核对](条文补录14028.lean#L12) · [13](黔南布依族苗族自治州校外托管机构管理条例.lean#L34) · [第 14 条 · 机构身份与应办事项记录](条文补录14022.lean#L154) · [第 15 条 · 限定方式与履行义务](条文补录14034.lean#L198) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 17 条 · 机构身份与应办事项记录](条文补录14022.lean#L172) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 19 条 · 同句分段核对权利与义务](条文补录14023.lean#L30) · [第 20 条 · 完整前件与指定办理分支](条文补录14006.lean#L45) · [第 21 条 · 责令改正事项核对](条文补录14008.lean#L26) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 23 条 · 责令事项及前提核对](条文补录14007.lean#L155) · [第 24 条 · 依法办理主体核对](条文补录14014.lean#L12) · [第 25 条 · 处理依据转引核对](条文补录14007.lean#L173) · [26](施行日期.lean#L1) |
| [黔南布依族苗族自治州樟江流域保护条例](原文/黔南布依族苗族自治州樟江流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L29) · [第 2 条 · 主语或事项与履行记录](条文补录14009.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14017.lean#L48) · [第 4 条 · 并列工作原则逐项记录](条文补录14026.lean#L29) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 6 条 · 同一义务下的连续要求记录](条文补录14001.lean#L62) · [第 7 条 · 指定主体实际经办的核对](条文补录14021.lean#L10) · [第 8 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [第 9 条 · 主语或事项与履行记录](条文补录14009.lean#L30) · [10](黔南布依族苗族自治州樟江流域保护条例.lean#L11) · [第 11 条 · 机构身份与应办事项记录](条文补录14022.lean#L190) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 13 条 · 机构身份与应办事项记录](条文补录14022.lean#L208) · [第 14 条 · 机构身份与应办事项记录](条文补录14022.lean#L226) · [第 15 条 · 机构身份与应办事项记录](条文补录14022.lean#L244) · [第 16 条 · 赔偿和致损归属核对](条文补录14007.lean#L191) · [第 17 条 · 报请批准或通过与结果记录](条文补录14031.lean#L30) · [第 18 条 · 主语或事项与履行记录](条文补录14009.lean#L48) · [第 19 条 · 指定主体共同办理的核对](条文补录14021.lean#L27) · [20](黔南布依族苗族自治州樟江流域保护条例.lean#L32) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 23 条 · 同一义务下的连续要求记录](条文补录14001.lean#L79) · [第 24 条 · 适用语境与履行义务](条文补录14034.lean#L215) · [第 25 条 · 同句分段核对义务与义务](条文补录14023.lean#L48) · [第 26 条 · 机构身份与应办事项记录](条文补录14022.lean#L262) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [28](黔南布依族苗族自治州樟江流域保护条例.lean#L69) · [第 29 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 31 条 · 适用语境与履行义务](条文补录14034.lean#L232) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 33 条 · 责令事项及前提核对](条文补录14007.lean#L209) · [第 34 条 · 条件许可行为](条文补录14024.lean#L12) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 36 条 · 责令限期改正事项核对](条文补录14008.lean#L41) · [第 37 条 · 责令事项及前提核对](条文补录14007.lean#L227) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 39 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L29) · [第 40 条 · 处理依据转引核对](条文补录14007.lean#L245) · [第 41 条 · 何时开始施行](条文补录27401.lean#L14) |
| [黔南布依族苗族自治州水书文化保护条例](原文/黔南布依族苗族自治州水书文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 列举事项的分项归属](条文补录14011.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14034.lean#L249) · [第 5 条 · 适用语境与履行义务](条文补录14034.lean#L266) · [第 6 条 · 指定主体实际经办的核对](条文补录14021.lean#L44) · [第 7 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 9 条 · 适用语境与履行义务](条文补录14034.lean#L283) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [11](黔南布依族苗族自治州水书文化保护条例.lean#L11) · [第 12 条 · 同句分段核对义务与禁止](条文补录14023.lean#L66) · [13](黔南布依族苗族自治州水书文化保护条例.lean#L65) · [第 14 条 · 工作措施与目标分列核对](条文补录14025.lean#L50) · [第 15 条 · 适用语境与履行义务](条文补录14034.lean#L300) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 17 条 · 指定主体实际经办的核对](条文补录14021.lean#L61) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 19 条 · 完整前件与指定办理分支](条文补录14006.lean#L62) · [20](黔南布依族苗族自治州水书文化保护条例.lean#L77) · [第 21 条 · 工作措施与目标分列核对](条文补录14025.lean#L69) · [第 22 条 · 同一义务下的连续要求记录](条文补录14001.lean#L96) · [第 23 条 · 指定主体实际经办的核对](条文补录14021.lean#L78) · [第 24 条 · 工作措施与目标分列核对](条文补录14025.lean#L88) · [第 25 条 · 适用语境与履行义务](条文补录14034.lean#L317) · [第 26 条 · 转引依据与办理记录](条文补录14018.lean#L58) · [第 27 条 · 适用语境与履行义务](条文补录14034.lean#L334) · [28](黔南布依族苗族自治州水书文化保护条例.lean#L29) · [第 29 条 · 处分对象及认定核对](条文补录14007.lean#L263) · [第 30 条 · 处理依据转引核对](条文补录14007.lean#L281) · [第 31 条 · 本法规术语与完整定义的双向比对](条文补录14017.lean#L66) · [第 32 条 · 何时开始施行](条文补录14201.lean#L42) |
| [黔南布依族苗族自治州涟江流域保护条例](原文/黔南布依族苗族自治州涟江流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L65) · [第 2 条 · 主语或事项与履行记录](条文补录14009.lean#L66) · [3](黔南布依族苗族自治州涟江流域保护条例.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14022.lean#L280) · [第 5 条 · 机构身份与应办事项记录](条文补录14022.lean#L298) · [第 6 条 · 授权范围和办理记录](条文补录14003.lean#L12) · [第 7 条 · 机构身份与应办事项记录](条文补录14022.lean#L316) · [第 8 条 · 机构身份与应办事项记录](条文补录14022.lean#L334) · [第 9 条 · 指定主体实际经办的核对](条文补录14021.lean#L95) · [第 10 条 · 主语或事项与履行记录](条文补录14009.lean#L84) · [第 11 条 · 指定事件之后的办理记录](条文补录14013.lean#L10) · [第 12 条 · 主语或事项与履行记录](条文补录14009.lean#L102) · [第 13 条 · 义务履行逐份记录核对](条文补录14029.lean#L12) · [第 14 条 · 机构身份与应办事项记录](条文补录14022.lean#L352) · [第 15 条 · 机构身份与应办事项记录](条文补录14022.lean#L370) · [第 16 条 · 同一义务下的连续要求记录](条文补录14001.lean#L113) · [第 17 条 · 触发事实下的义务记录](条文补录14012.lean#L30) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 19 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L147) · [第 20 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 21 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 22 条 · 指定主体实际经办的核对](条文补录14021.lean#L112) · [第 23 条 · 机构身份与应办事项记录](条文补录14022.lean#L388) · [第 24 条 · 机构身份与应办事项记录](条文补录14022.lean#L406) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 26 条 · 并列四项任务](条文补录14016.lean#L13) · [第 27 条 · 同一义务下的连续要求记录](条文补录14001.lean#L130) · [第 28 条 · 适用语境与履行义务](条文补录14034.lean#L351) · [第 29 条 · 转引依据与办理记录](条文补录14018.lean#L74) · [第 30 条 · 机构身份与应办事项记录](条文补录14022.lean#L424) · [第 31 条 · 机构身份与应办事项记录](条文补录14022.lean#L442) · [第 32 条 · 适用语境与履行义务](条文补录14034.lean#L368) · [第 33 条 · 义务和义务分句分别核对](条文补录14035.lean#L12) · [第 34 条 · 并列主体的禁止行为](条文补录14027.lean#L11) · [35](黔南布依族苗族自治州涟江流域保护条例.lean#L55) · [第 36 条 · 前件合读与禁止行为](条文补录15301.lean#L119) · [第 37 条 · 责令事项及前提核对](条文补录14007.lean#L299) · [第 38 条 · 责令事项核对](条文补录14030.lean#L12) · [39](黔南布依族苗族自治州涟江流域保护条例.lean#L29) · [第 40 条 · 责令事项及前提核对](条文补录14007.lean#L317) · [第 41 条 · 责令事项及前提核对](条文补录14007.lean#L335) · [第 42 条 · 处分对象及认定核对](条文补录14007.lean#L353) · [第 43 条 · 处理依据转引核对](条文补录14007.lean#L371) · [第 44 条 · 何时开始施行](条文补录14201.lean#L56) |
| [黔南布依族苗族自治州立法条例](原文/黔南布依族苗族自治州立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 清单义务适用](条文补录2001.lean#L13) · [第 4 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 5 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 6 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 8 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 9 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 10 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 11 条 · 派员职责核对](条文补录2801.lean#L13) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 13 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 14 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 15 条 · 登记备案要求](条文补录2401.lean#L11) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 并列行为核对](条文补录2301.lean#L12) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 24 条 · 条件许可行为](条文补录901.lean#L12) · [25](黔南布依族苗族自治州立法条例.lean#L13) · [第 26 条 · 分句条件义务](条文补录601.lean#L14) · [第 27 条 · 条件义务](条文补录401.lean#L41) · [第 28 条 · 报告报送要求](条文补录2401.lean#L24) · [第 29 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 30 条 · 可选办理方式](条文补录3101.lean#L26) · [第 31 条 · 过半数](条文补录101.lean#L26) · [第 32 条 · 可选决策程序](条文补录3101.lean#L40) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 34 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 35 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 36 条 · 报告报送要求](条文补录2401.lean#L37) · [第 37 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 38 条 · 征求职责核对](条文补录2801.lean#L26) · [第 39 条 · 日数余量](条文补录001.lean#L14) · [第 40 条 · 日数余量](条文补录001.lean#L27) · [第 41 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 42 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 43 条 · 主体许可行为](条文补录901.lean#L25) · [第 44 条 · 过半数](条文补录101.lean#L42) · [第 45 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 46 条 · 会同分工核对](条文补录4401.lean#L12) · [第 47 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 48 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 50 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 51 条 · 日数余量](条文补录001.lean#L43) · [第 52 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 53 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 54 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 55 条 · 通知告知要求](条文补录2401.lean#L50) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 57 条 · 何时开始施行](条文补录001.lean#L56) |
| [黔南布依族苗族自治州500米口径球面射电望远镜电磁波宁静区环境保护条例](原文/黔南布依族苗族自治州500米口径球面射电望远镜电磁波宁静区环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13cf58665771) | 待核 | [原文第 84 行](原文/黔南布依族苗族自治州500米口径球面射电望远镜电磁波宁静区环境保护条例.md?plain=1#L84) · [节选 · 第八条用语替换的匹配条件](条文节选.lean#L8) |
