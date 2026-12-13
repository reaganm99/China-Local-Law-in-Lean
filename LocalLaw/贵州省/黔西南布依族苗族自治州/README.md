# 黔西南布依族苗族自治州地方性法规

[返回贵州省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **6 件**。其中 6 件合计 **171 条**，0 件条数待核。已开始 6 件，含 151 条规则和 6 条施行日。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [黔西南布依族苗族自治州万峰湖保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第三条　万峰湖保护区域按照保护与发展需要划分为保护区和控制区。保护区是指万峰湖最高蓄水位以下的区域。控制区是指保护区以外至分水岭之间根据自然环境、污染物排放、环境风险等因素划定的区域。具体范围由黔西南州人民政府划定并设立标识，向社会公布。

[第 3 条 · 万峰湖保护区域具体范围 · 查看 Lean 形式化](黔西南布依族苗族自治州万峰湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 万峰湖保护区域具体范围。州人民政府划定具体范围，设立标识并向社会公布。 -/
def boundaryAdministration (delimited marked published : Bool) : Bool :=
  delimited && marked && published

theorem boundaryAdministrationRequiresPublication (delimited marked published : Bool)
    (h : boundaryAdministration delimited marked published = true) : published = true := by
  cases delimited <;> cases marked <;> cases published <;> simp_all [boundaryAdministration]

example : boundaryAdministration true true true = true := rfl
example : boundaryAdministration true true false = false := rfl
```

</details>

> 第七条　黔西南州人民政府和万峰湖保护区域县级人民政府根据依法批准的珠江流域水生态环境保护规划和万峰湖保护实际需要，可以组织编制万峰湖生态环境保护与发展规划。
> 万峰湖生态环境保护与发展规划应当与国土空间规划、风景名胜区规划、水资源综合规划、岸线保护与利用规划等相互衔接。

[第 7 条 · 万峰湖生态环境保护与发展规划 · 查看 Lean 形式化](黔西南布依族苗族自治州万峰湖保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 万峰湖生态环境保护与发展规划。规划须与条文明列的国土空间、风景名胜区、水资源综合及岸线保护与利用规划相互衔接。 -/
def alignsWithListedPlans (spatial scenic water shoreline : Bool) : Bool :=
  spatial && scenic && water && shoreline

theorem listedPlansRequireShorelineAlignment (spatial scenic water shoreline : Bool)
    (h : alignsWithListedPlans spatial scenic water shoreline = true) : shoreline = true := by
  cases spatial <;> cases scenic <;> cases water <;> cases shoreline <;>
    simp_all [alignsWithListedPlans]

example : alignsWithListedPlans true true true true = true := rfl
example : alignsWithListedPlans true true false true = false := rfl
```

</details>

### [黔西南布依族苗族自治州人民防空工程维护管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf13eba7a047d)

索引公布日 2023-12-14，施行日 2024-01-01。

> 第七条　人民防空工程的所有权归属，依照《中华人民共和国民法典》等法律的规定确定。人民防空工程可以依法办理不动产登记，不动产登记机构应当在不动产登记簿和附栏注明人民防空工程。

[第 7 条 · 不动产登记 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不动产登记。适用登记注明义务时，登记簿和附栏均须注明。 -/
def designationRecorded (register annex : Bool) : Bool :=
  register && annex

theorem annotation_requires_annex (register : Bool) :
    designationRecorded register false = false := by
  cases register <;> rfl

example : designationRecorded true true = true := rfl
example : designationRecorded false true = false := rfl
```

</details>

> 第十五条　违反本条例第十一条第一项至第四项规定的，由县级以上人民政府人民防空主管部门给予警告，责令限期改正，对个人并可处以1000元以上5000元以下罚款，对单位并可处以1万元以上5万元以下罚款；造成损失的，应当依法赔偿。

[第 15 条 · 行政罚款数额 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政罚款数额。如决定并处罚款，个人和单位分别适用各自的含端点金额区间。 -/
def fineWithinRange (isEntity : Bool) (yuan : Nat) : Bool :=
  if isEntity then decide (10000 ≤ yuan ∧ yuan ≤ 50000)
  else decide (1000 ≤ yuan ∧ yuan ≤ 5000)

theorem individual_ceiling_excludes_entity :
    fineWithinRange false 5000 = true ∧ fineWithinRange true 5000 = false := by
  decide

example : fineWithinRange true 50000 = true := rfl
example : fineWithinRange false 999 = false := rfl
```

</details>

### [黔西南布依族苗族自治州农民工人身损害救助服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0)

索引公布日 2024-11-29，施行日 2025-01-01。

> 第七条　实行农民工人身损害救助服务申请首问负责制。各级人民政府及有关部门和单位直接收到申请人救助服务申请的，应当予以登记，并按照下列规定作出处理：
> （一）属于本部门、本单位救助服务职责范围的，应当及时受理并组织开展救助服务；
> （二）属于其他有关部门、单位职责范围的，应当移送人力资源和社会保障部门，人力资源和社会保障部门应当在5个工作日内受理、分流、转办。

[第 7 条 · 直接收到申请时的登记和分流 · 查看 Lean 形式化](黔西南布依族苗族自治州农民工人身损害救助服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接收到申请时的登记和分流。按职责归属区分受理与移送，移送后人社部门有五个工作日办理 -/
def directApplicationCompliant
    (registered ownDuty timelyService referred routed : Bool)
    (routingWorkdays : Nat) : Prop :=
  registered = true ∧
    (if ownDuty then timelyService = true
     else referred = true ∧ routed = true ∧ routingWorkdays ≤ 5)

theorem transferWithinFive (registered timelyService referred routed : Bool) (days : Nat)
    (h : directApplicationCompliant registered false timelyService referred routed days) :
    days ≤ 5 := h.2.2.2

example : directApplicationCompliant true false false true true 5 := by
  unfold directApplicationCompliant
  decide

example : ¬ directApplicationCompliant true false false true true 6 := by
  unfold directApplicationCompliant
  decide
```

</details>

> 第八条　接到分流承办救助服务申请的部门、单位，对属于本部门、本单位职责范围的，应当在30日内或者在有关法律法规规定的期限内组织开展救助服务，并向转办的人力资源和社会保障部门书面报送情况；对不属于本部门、本单位职责范围的，应当自收到申请之日起3个工作日内提出异议，并说明理由。由转办的人力资源和社会保障部门报请县级以上人民政府明确办理单位。

[第 8 条 · 分流承办后的期限与反馈 · 查看 Lean 形式化](黔西南布依族苗族自治州农民工人身损害救助服务条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分流承办后的期限与反馈。职责范围内按适用期限开展并书面反馈，职责范围外三工作日内说明异议理由 -/
def routedApplicationCompliant (ownDuty : Bool) (statutoryDays : Option Nat)
    (serviceDays objectionWorkdays : Nat)
    (writtenReport objected explained referredForDesignation : Bool) : Prop :=
  if ownDuty then serviceDays ≤ statutoryDays.getD 30 ∧ writtenReport = true
  else objectionWorkdays ≤ 3 ∧ objected = true ∧ explained = true ∧
    referredForDesignation = true

theorem defaultServiceDeadline (days objectionDays : Nat)
    (reported objected explained referred : Bool)
    (h : routedApplicationCompliant true none days objectionDays
      reported objected explained referred) :
    days ≤ 30 ∧ reported = true := h

example : routedApplicationCompliant true (some 40) 38 0 true false false false := by
  unfold routedApplicationCompliant
  decide

example : ¬ routedApplicationCompliant false none 0 4 false true true true := by
  unfold routedApplicationCompliant
  decide
```

</details>

### [黔西南布依族苗族自治州反餐饮浪费条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500)

索引公布日 2025-08-18，施行日 2025-10-01。

> 第十七条　违反本条例第八条第一款第三项规定，餐饮服务经营者未主动对消费者进行防止食品浪费提示提醒的，由市场监督管理部门或者县级以上人民政府指定的部门责令改正，给予警告。
> 违反本条例第八条第二款规定，餐饮服务经营者诱导、误导消费者超量点餐造成明显浪费的，由市场监督管理部门或者县级以上人民政府指定的部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。

[第 17 条 · 第二款 · 查看 Lean 形式化](黔西南布依族苗族自治州反餐饮浪费条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。经营者诱导或误导消费者超量点餐并造成明显浪费时责令改正、给予警告；拒不改正时另处罚款。 -/
def article17Fine (induced misled excessive obviousWaste refused : Bool) (yuan : Nat) : Prop :=
  (induced || misled) = true ∧ excessive = true ∧ obviousWaste = true ∧
    refused = true ∧ 1000 ≤ yuan ∧ yuan ≤ 10000

theorem article17FineEndpoints (induced misled : Bool) (h : (induced || misled) = true) :
    article17Fine induced misled true true true 1000 ∧
    article17Fine induced misled true true true 10000 := by
  exact ⟨⟨h, rfl, rfl, rfl, by decide, by decide⟩,
    ⟨h, rfl, rfl, rfl, by decide, by decide⟩⟩

example : article17Fine false true true true true 5000 := by
  unfold article17Fine
  decide

example : ¬ article17Fine true false true true false 5000 := by
  unfold article17Fine
  decide
```

</details>

> 第十八条　违反本条例第十条规定，设有食堂的单位未制定或者未实施防止食品浪费措施的，由县级以上人民政府指定的部门责令改正，给予警告。

[第 18 条 · 全文 · 查看 Lean 形式化](黔西南布依族苗族自治州反餐饮浪费条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。设有食堂的单位未制定或未实施防浪费措施，由指定部门责令改正并给予警告。 -/
def article18CorrectionAndWarning (hasCanteen formulated implemented : Bool) : Bool :=
  hasCanteen && (!formulated || !implemented)

theorem article18FailureToImplement (formulated : Bool) :
    article18CorrectionAndWarning true formulated false = true := by
  cases formulated <;> rfl

example : article18CorrectionAndWarning true false true = true := rfl
example : article18CorrectionAndWarning true true true = false := rfl
```

</details>

> 第二十一条　本条例自2025年10月1日起施行。

[第 21 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [黔西南布依族苗族自治州古茶树资源保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e)

索引公布日 2017-10-13，施行日 2017-12-01。

> 第十条　符合下列条件的单位和个人，由县级以上人民政府给予奖励：
> （一）对古茶树资源保护做出突出贡献的；
> （二）研究和合理开发利用古茶树资源取得显著成绩的；
> （三）对破坏古茶树资源的行为依法制止、检举，经查证属实的，或者协助有关部门查处破坏古茶树资源行为有功的。

[第 10 条 · 古茶树资源保护奖励 · 查看 Lean 形式化](黔西南布依族苗族自治州古茶树资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古茶树资源保护奖励。突出保护贡献、研究和合理开发利用显著成绩、经查证属实的依法制止或检举、协助查处有功均可触发奖励。 -/
def qualifiesForReward
    (outstandingProtection significantResearchAndUse lawfulInterventionOrReport
      verified meritoriousAssistance : Bool) : Bool :=
  outstandingProtection || significantResearchAndUse ||
    (lawfulInterventionOrReport && verified) || meritoriousAssistance

theorem reward_requires_verification_without_other_grounds (reported verified : Bool) :
    qualifiesForReward false false reported verified false = (reported && verified) := by
  cases reported <;> cases verified <;> rfl

example : qualifiesForReward false false true true false = true := rfl
example : qualifiesForReward false false true false false = false := rfl
```

</details>

> 第十一条　县级人民政府应当在古茶树集中分布区域和濒危古茶树分布点划定保护范围，确定保护对象，设立保护标志。
> 集体林内古茶树由所在乡（镇）人民政府、街道办事处设立保护标志。
> 上述土地范围外的古茶树由县级林业主管部门设立保护标志。

[第 11 条 · 保护标志设立 · 查看 Lean 形式化](黔西南布依族苗族自治州古茶树资源保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护标志设立。按古茶树是否位于集体林确定设立保护标志的机关，并按集中分布或濒危分布确定县级人民政府的划定职责。 -/
inductive SignAuthority where
  | townshipOrSubdistrict
  | countyForestry

def signAuthority (collectiveForest : Bool) : SignAuthority :=
  if collectiveForest then .townshipOrSubdistrict else .countyForestry

def countyMustDesignate (concentrated endangeredSite : Bool) : Bool :=
  concentrated || endangeredSite

theorem endangered_site_requires_designation (concentrated : Bool) :
    countyMustDesignate concentrated true = true := by
  cases concentrated <;> rfl

example : countyMustDesignate false false = false := rfl
example : countyMustDesignate false true = true := rfl
example : signAuthority true = .townshipOrSubdistrict := rfl
example : signAuthority false = .countyForestry := rfl
```

</details>

### [黔西南布依族苗族自治州立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd)

按索引 2025-04-23 公布版本，2025-05-01 施行。

> 第二十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后，将地方性法规草案及其说明等向社会公布、征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 25 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](黔西南布依族苗族自治州立法条例.lean#L13)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [黔西南布依族苗族自治州万峰湖保护条例](原文/黔西南布依族苗族自治州万峰湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14007.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14009.lean#L12) · [3](黔西南布依族苗族自治州万峰湖保护条例.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 5 条 · 适用语境与履行义务](条文补录14021.lean#L11) · [第 6 条 · 机构身份与应办事项记录](条文补录14012.lean#L10) · [7](黔西南布依族苗族自治州万峰湖保护条例.lean#L26) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 9 条 · 限定方式与选择办理](条文补录14021.lean#L28) · [第 10 条 · 适用语境与履行义务](条文补录14021.lean#L45) · [第 11 条 · 机构身份与应办事项记录](条文补录14012.lean#L28) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 13 条 · 机构身份与应办事项记录](条文补录14012.lean#L46) · [第 14 条 · 适用语境与履行义务](条文补录14021.lean#L62) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 16 条 · 机构身份与应办事项记录](条文补录14012.lean#L64) · [第 17 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 19 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 20 条 · 责令事项及前提核对](条文补录14005.lean#L11) · [第 21 条 · 责令事项及前提核对](条文补录14005.lean#L29) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 23 条 · 处理依据转引核对](条文补录14005.lean#L47) · [第 24 条 · 施行日](条文补录14201.lean#L14) |
| [黔西南布依族苗族自治州人民防空工程维护管理条例](原文/黔西南布依族苗族自治州人民防空工程维护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf13eba7a047d) | 18 | [7](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L11) · [15](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L26) · [第 16 条 · 处理依据转引核对](条文补录14005.lean#L65) · [第 17 条 · 转引依据与办理记录](条文补录14010.lean#L10) · [第 18 条 · 施行日](条文补录14201.lean#L28) |
| [黔西南布依族苗族自治州农民工人身损害救助服务条例](原文/黔西南布依族苗族自治州农民工人身损害救助服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14007.lean#L29) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14009.lean#L30) · [第 3 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14012.lean#L82) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 6 条 · 适用语境与履行义务](条文补录14021.lean#L79) · [7](黔西南布依族苗族自治州农民工人身损害救助服务条例.lean#L11) · [8](黔西南布依族苗族自治州农民工人身损害救助服务条例.lean#L37) · [第 9 条 · 完整前件与指定办理分支](条文补录14004.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录14012.lean#L100) · [第 11 条 · 机构身份与可选事项记录](条文补录14012.lean#L118) · [第 12 条 · 转引依据与办理记录](条文补录14010.lean#L26) · [第 13 条 · 适用语境与履行义务](条文补录14021.lean#L96) · [第 14 条 · 正向行为及其限定核对](条文补录14018.lean#L12) · [第 15 条 · 同句分段核对权利与权利](条文补录14015.lean#L12) · [第 16 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 18 条 · 适用语境与履行义务](条文补录14021.lean#L113) · [第 19 条 · 完整前件与可选分支](条文补录14004.lean#L28) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 21 条 · 适用语境与履行义务](条文补录14021.lean#L130) · [第 22 条 · 列举情形择一核对](条文补录14002.lean#L11) · [第 23 条 · 参照依据与可比性记录](条文补录14010.lean#L42) · [第 24 条 · 处理依据转引核对](条文补录14005.lean#L83) · [第 25 条 · 施行日](条文补录14201.lean#L42) |
| [黔西南布依族苗族自治州反餐饮浪费条例](原文/黔西南布依族苗族自治州反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14007.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14020.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14012.lean#L136) · [第 5 条 · 机构身份与应办事项记录](条文补录14012.lean#L154) · [第 6 条 · 机构身份与应办事项记录](条文补录14012.lean#L172) · [第 7 条 · 指定主体实际经办的核对](条文补录14011.lean#L10) · [第 8 条 · 机构身份与禁止事项记录](条文补录14012.lean#L190) · [第 9 条 · 完整前件与应办分支](条文补录14004.lean#L45) · [第 10 条 · 机构身份与应办事项记录](条文补录14012.lean#L208) · [第 11 条 · 机构身份与应办事项记录](条文补录14012.lean#L226) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 13 条 · 适用语境与履行义务](条文补录14021.lean#L147) · [第 14 条 · 机构身份与应办事项记录](条文补录14012.lean#L244) · [第 15 条 · 直接禁止行为](条文补录14019.lean#L13) · [第 16 条 · 同句分段核对权利与义务](条文补录14015.lean#L30) · [17](黔西南布依族苗族自治州反餐饮浪费条例.lean#L11) · [18](黔西南布依族苗族自治州反餐饮浪费条例.lean#L35) · [第 19 条 · 责令改正事项核对](条文补录14006.lean#L11) · [第 20 条 · 处理依据转引核对](条文补录14005.lean#L101) · [21](施行日期.lean#L1) |
| [黔西南布依族苗族自治州古茶树资源保护条例](原文/黔西南布依族苗族自治州古茶树资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e) | 26 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14020.lean#L26) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 并列工作原则逐项记录](条文补录14016.lean#L12) · [第 5 条 · 机构身份与职责记录](条文补录14012.lean#L262) · [第 6 条 · 机构身份与应办事项记录](条文补录14012.lean#L280) · [第 7 条 · 适用语境与履行义务](条文补录14021.lean#L164) · [第 8 条 · 指定主体实际经办的核对](条文补录14011.lean#L27) · [第 9 条 · 机构身份与应办事项记录](条文补录14012.lean#L298) · [10](黔西南布依族苗族自治州古茶树资源保护条例.lean#L11) · [11](黔西南布依族苗族自治州古茶树资源保护条例.lean#L32) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 15 条 · 明示办理依据和办理记录](条文补录14003.lean#L12) · [第 16 条 · 可选行为记录](条文补录14013.lean#L12) · [第 17 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 18 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 20 条 · 列举前两项禁止核对](条文补录14008.lean#L11) · [第 21 条 · 禁令中的两个并列分支](条文补录14014.lean#L12) · [第 22 条 · 义务限定核对·时机与频次](条文补录14017.lean#L12) · [第 23 条 · 责令停止事项核对](条文补录14006.lean#L26) · [第 24 条 · 处分对象及认定核对](条文补录14005.lean#L119) · [第 25 条 · 处理依据转引核对](条文补录14005.lean#L137) · [第 26 条 · 施行日](条文补录14201.lean#L56) |
| [黔西南布依族苗族自治州立法条例](原文/黔西南布依族苗族自治州立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 清单义务适用](条文补录2001.lean#L13) · [第 4 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 5 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 6 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 8 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 9 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 10 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 11 条 · 派员职责核对](条文补录2801.lean#L13) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 13 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 14 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 15 条 · 登记备案要求](条文补录2401.lean#L11) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 并列行为核对](条文补录2301.lean#L12) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 24 条 · 条件许可行为](条文补录901.lean#L12) · [25](黔西南布依族苗族自治州立法条例.lean#L13) · [第 26 条 · 分句条件义务](条文补录601.lean#L14) · [第 27 条 · 条件义务](条文补录401.lean#L41) · [第 28 条 · 报告报送要求](条文补录2401.lean#L24) · [第 29 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 30 条 · 可选办理方式](条文补录3101.lean#L26) · [第 31 条 · 过半数](条文补录101.lean#L26) · [第 32 条 · 可选决策程序](条文补录3101.lean#L40) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 34 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 35 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 36 条 · 报告报送要求](条文补录2401.lean#L37) · [第 37 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 38 条 · 报告报送要求](条文补录2401.lean#L50) · [第 39 条 · 日数余量](条文补录001.lean#L14) · [第 40 条 · 日数余量](条文补录001.lean#L27) · [第 41 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 42 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 43 条 · 主体许可行为](条文补录901.lean#L25) · [第 44 条 · 过半数](条文补录101.lean#L42) · [第 45 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 46 条 · 会同分工核对](条文补录4401.lean#L12) · [第 47 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 48 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 50 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 51 条 · 日数余量](条文补录001.lean#L43) · [第 52 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 53 条 · 日数余量](条文补录001.lean#L56) · [第 54 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 55 条 · 通知告知要求](条文补录2401.lean#L63) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 57 条 · 施行日](条文补录14201.lean#L70) |
