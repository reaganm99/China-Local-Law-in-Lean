# 铜陵市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **501 条**，0 件条数待核。已开始 16 件，含 445 条规则和 14 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [铜陵市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f)

施行日 2016-07-01。

> 第二十条　常务委员会分组审议法规案时，应全文宣读法规草案或者法规草案修改文本；提交常务委员会表决的法规草案表决稿，在表决前应在全体会议上全文宣读。

[第 20 条 · 常委会审议和表决前的全文宣读 · 查看 Lean 形式化](铜陵市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会审议和表决前的全文宣读。分组审议时全文宣读草案或者草案修改文本；提交表决的表决稿在表决前于全体会议全文宣读。 -/
structure FullReadings where
  draftOrRevisedDraftDuringGroupReview : Bool
  votingDraftInPlenaryBeforeVote : Bool

def requiredFullReadings (groupReview submittedForVote : Bool) : FullReadings :=
  ⟨groupReview, submittedForVote⟩

theorem groupReviewAndSubmissionRequireBothReadings (groupReview submittedForVote : Bool)
    (review : groupReview = true) (submission : submittedForVote = true) :
    requiredFullReadings groupReview submittedForVote = ⟨true, true⟩ := by
  simp [requiredFullReadings, review, submission]

example : (requiredFullReadings true false).draftOrRevisedDraftDuringGroupReview = true := by decide
example : (requiredFullReadings true false).votingDraftInPlenaryBeforeVote = false := by decide
```

</details>

### [铜陵市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0)

索引公布日 2023-06-12，施行日 2023-07-01。

> 第十二条　制定涉及市场主体生产经营活动的地方性法规、政府规章、行政规范性文件和其他政策措施，除依法需要保密的外，应当坚持公开、透明的原则，广泛征求市场主体、行业协会商会等方面的意见，并建立健全意见采纳反馈机制。
> 涉企政策应当保持连续性和相对稳定性。因情势变更或者公共利益确需调整的，应当合理设置过渡期，为市场主体预留必要的适应调整时间。

[第 12 条 · 制定有关市场主体生产经营的文件和措施 · 查看 Lean 形式化](铜陵市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定有关市场主体生产经营的文件和措施。除依法需要保密外，适用公开透明、广泛征求意见和建立健全意见采纳反馈机制的要求。 -/
structure DraftingDuties where
  publicAndTransparent : Bool
  broadConsultation : Bool
  feedbackMechanism : Bool

def draftingDuties (coveredDrafting legallySecret : Bool) : DraftingDuties :=
  let applies := coveredDrafting && !legallySecret
  ⟨applies, applies, applies⟩

theorem coveredNonSecretDraftingRequiresParticipation (coveredDrafting legallySecret : Bool)
    (covered : coveredDrafting = true) (nonSecret : legallySecret = false) :
    draftingDuties coveredDrafting legallySecret = ⟨true, true, true⟩ := by
  simp [draftingDuties, covered, nonSecret]

example : (draftingDuties true false).broadConsultation = true := by decide
example : (draftingDuties true true).feedbackMechanism = false := by decide
```

</details>

### [铜陵市住宅电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449)

国家库镜像公布日 2021-10-25，施行日 2021-10-25。

> 第二十条　维护保养单位应当遵守下列规定:
> （一）应当建立区域住宅电梯救援网络，实现快速专业救援；
> （二）维护保养现场作业人员应当至少有一人具有相应资格；
> （三）对住宅电梯应当至少每十五日进行一次清洁、润滑、调整和检查，建立每部住宅电梯的维护保养记录，维护保养记录应当经住宅电梯使用单位安全管理人员签字确认，并归入电梯技术档案，档案至少保存四年；
> （四）发现事故隐患的应当及时采取措施予以消除，难以消除的，应当及时书面通知住宅电梯使用单位暂停使用电梯；发现严重事故隐患的应当同时向特种设备安全监督管理部门报告；
> （五）不得转包、分包或者变相转包、分包维护保养业务；
> （六）接到乘客被困电梯报告后，电梯维护保养单位的作业人员应当迅速赶赴现场实施救援，城市建成区和枞阳县枞阳镇范围内抵达时间不得超过三十分钟；
> （七）法律、法规、安全技术规范的其他规定。

[第 20 条 · 维护保养人员到场时限 · 查看 Lean 形式化](铜陵市住宅电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def within (sec : Nat) : Prop := sec ≤ 30 * 60

theorem last_second (sec : Nat) :
    (within sec ∧ ¬ within (sec + 1)) ↔ sec = 1800 := by
  unfold within
  omega

example : within 1800 := by unfold within; decide
example : ¬ within 1801 := by unfold within; decide

def namedArea (builtUp zongyangTown : Bool) : Bool := builtUp || zongyangTown
example : namedArea false true = true ∧ namedArea false false = false := by decide
```

</details>

### [铜陵市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32)

索引公布日 2022-12-07，施行日 2023-03-01。

> 第十五条　养犬人应当在养犬登记证有效期满前三十日内，持犬只免疫证明和养犬登记证到公安机关指定地点办理养犬登记年检手续。
> 养犬人变更住所、联系方式等信息的，应当在办理养犬登记年检时，同时办理变更手续。
> 犬只转让、赠与他人的，双方应当在转让、赠与之日起三十日内办理变更登记手续。
> 犬只送交收容场所或者走失、死亡的，养犬人应当在三十日内办理注销登记手续。

[第 15 条 · 第三款犬只转让、赠与后的变更登记 · 查看 Lean 形式化](铜陵市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款犬只转让、赠与后的变更登记。犬只转让或赠与触发双方在事件之日起三十日内办理变更登记的义务。以从该事件起算的日数表述期限。 -/
def TransferRegistrationCompliant (transfer gift : Bool) (firstPartyDays secondPartyDays : Nat) : Prop :=
  (transfer = true ∨ gift = true) → firstPartyDays ≤ 30 ∧ secondPartyDays ≤ 30

theorem gift_late_second_party_defeats_compliance (transfer gift : Bool)
    (firstPartyDays secondPartyDays : Nat) (hGift : gift = true) (hLate : 30 < secondPartyDays) :
    ¬ TransferRegistrationCompliant transfer gift firstPartyDays secondPartyDays := by
  intro compliant
  exact Nat.not_lt_of_ge (compliant (Or.inr hGift)).2 hLate

example : TransferRegistrationCompliant false true 10 30 := by
  unfold TransferRegistrationCompliant
  decide

example : ¬ TransferRegistrationCompliant true false 10 31 := by
  unfold TransferRegistrationCompliant
  decide
```

</details>

### [铜陵市城市绿化条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a)

索引公布日 2018-07-02，施行日 2018-07-02。

> 第二十六条　城市规划区范围内的树木，不论其权属，不得擅自移植、砍伐。确需砍伐的，应当经城市绿化行政主管部门批准。
> 因抢险救灾和处理突发事故确需移植、砍伐树木的，有关单位可以先行处置，但是应当及时报告城市绿化行政主管部门和绿地管理单位。
> 在道路两侧及隔离带上种植树木、其他植物等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距的，由公安机关交通管理部门依照《中华人民共和国道路交通安全法》的有关规定处理。

[第 26 条 · 第一、二款城市规划区内树木砍伐的普通审批和应急报告 · 查看 Lean 形式化](铜陵市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款城市规划区内树木砍伐的普通审批和应急报告。普通砍伐确有需要且须经城市绿化行政主管部门批准。有关单位因抢险救灾或处理突发事故确需砍伐时可先行处置，但须及时向城市绿化行政主管部门和绿地管理单位报告。 -/
def FellingCompliant
    (inPlanningArea necessary emergency relevantUnit approved reportedToAuthority reportedToManager : Bool) :
    Prop :=
  inPlanningArea = true →
    necessary = true ∧
      (if emergency && relevantUnit then reportedToAuthority = true ∧ reportedToManager = true
       else approved = true)

theorem emergency_felling_requires_management_report
    (inPlanningArea necessary emergency relevantUnit approved reportedToAuthority reportedToManager : Bool)
    (hArea : inPlanningArea = true) (hEmergency : emergency = true) (hUnit : relevantUnit = true)
    (compliant : FellingCompliant inPlanningArea necessary emergency relevantUnit approved
      reportedToAuthority reportedToManager) :
    reportedToManager = true := by
  have reports := (compliant hArea).2
  simp [hEmergency, hUnit] at reports
  exact reports.2

example : FellingCompliant true true true true false true true := by
  unfold FellingCompliant
  decide

example : ¬ FellingCompliant true true true true false true false := by
  unfold FellingCompliant
  decide

example : FellingCompliant true true false true true false false := by
  unfold FellingCompliant
  decide

example : ¬ FellingCompliant true true false true false true true := by
  unfold FellingCompliant
  decide
```

</details>

### [铜陵市工业遗产保护与利用条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba)

索引公布日 2017-09-29，施行日 2018-01-01。

> 第二十六条　不可移动的工业遗产转让、抵押的，经营管理人和使用人发生变化的，工业遗产所有权人应当报市人民政府文物行政主管部门备案。

[第 26 条 · 不可移动工业遗产备案 · 查看 Lean 形式化](铜陵市工业遗产保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动工业遗产备案。发生转让、抵押或者条文所称经营管理人和使用人变化情形，所有权人应报市人民政府文物行政主管部门备案。 -/
def ownerMustFileWithMunicipalCulturalRelicsDepartment
    (immovableHeritage transferred mortgaged managementAndUseChanged : Bool) : Bool :=
  immovableHeritage && (transferred || mortgaged || managementAndUseChanged)

theorem mortgageTriggersOwnerFiling
    (immovableHeritage transferred mortgaged managementAndUseChanged : Bool)
    (immovable : immovableHeritage = true) (mortgage : mortgaged = true) :
    ownerMustFileWithMunicipalCulturalRelicsDepartment
      immovableHeritage transferred mortgaged managementAndUseChanged = true := by
  simp [ownerMustFileWithMunicipalCulturalRelicsDepartment, immovable, mortgage]

example : ownerMustFileWithMunicipalCulturalRelicsDepartment true false true false = true := by decide
example : ownerMustFileWithMunicipalCulturalRelicsDepartment false true true true = false := by decide
```

</details>

### [铜陵市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第十三条　个体工商户和其他经营者应当自觉文明经营：
> （一）诚信经营、公平竞争，自觉履行法定和约定义务；
> （二）保持门前清洁卫生，不违反规定摆摊设点、出店经营；
> （三）在商业经营活动中不违反规定使用高音喇叭或者通过其他高噪音的方式招揽顾客；
> （四）遵守法律、法规规定的其他文明经营行为规范。

[第 13 条 · 第二项门前卫生、违规设摊及出店经营 · 查看 Lean 形式化](铜陵市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项门前卫生、违规设摊及出店经营。对个体工商户和其他经营者，以门前清洁且无违规设摊或出店经营表述第二项合规。 -/
def StorefrontCompliant (operator clean irregularStall irregularStreetTrading : Bool) : Prop :=
  operator = true → clean = true ∧ irregularStall = false ∧ irregularStreetTrading = false

theorem storefront_stall_defeats_compliance (operator clean irregularStall irregularStreetTrading : Bool)
    (hOperator : operator = true) (hStall : irregularStall = true) :
    ¬ StorefrontCompliant operator clean irregularStall irregularStreetTrading := by
  intro compliant
  have hNoStall := (compliant hOperator).2.1
  rw [hStall] at hNoStall
  contradiction

example : StorefrontCompliant true true false false := by
  unfold StorefrontCompliant
  decide

example : ¬ StorefrontCompliant true true true false := by
  unfold StorefrontCompliant
  decide
```

</details>

> 第三十三条　任何单位和个人有权对文明行为促进工作提出意见和建议，投诉、举报违反本条例的行为以及不履行工作职责的部门和单位。
> 负责处理投诉、举报的部门应当依法及时处理、答复，并为投诉、举报人保密。

[第 33 条 · 第二款投诉举报处理职责 · 查看 Lean 形式化](铜陵市文明行为促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款投诉举报处理职责。负有处理职责的部门对投诉或者举报应依法及时处理、答复，并为投诉举报人保密。 -/
def ComplaintHandlingCompliant
    (responsible complaint report lawfulTimelyHandling lawfulTimelyReply confidential : Bool) : Prop :=
  responsible = true → (complaint = true ∨ report = true) →
    lawfulTimelyHandling = true ∧ lawfulTimelyReply = true ∧ confidential = true

theorem report_requires_confidentiality
    (responsible complaint report lawfulTimelyHandling lawfulTimelyReply confidential : Bool)
    (hResponsible : responsible = true) (hReport : report = true)
    (hCompliant : ComplaintHandlingCompliant responsible complaint report
      lawfulTimelyHandling lawfulTimelyReply confidential) :
    confidential = true :=
  (hCompliant hResponsible (Or.inr hReport)).2.2

example : ComplaintHandlingCompliant true false true true true true := by
  unfold ComplaintHandlingCompliant
  decide

example : ¬ ComplaintHandlingCompliant true false true true true false := by
  unfold ComplaintHandlingCompliant
  decide
```

</details>

### [铜陵市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第二十九条　生活垃圾应当采取下列方式进行分类处置：
> （一）可回收物由再生资源回收利用企业或者资源综合利用企业采用循环利用的方式进行处置；
> （二）有害垃圾由具有危险废物处置资质的单位进行无害化处置；
> （三）厨余垃圾由具有处置资质的单位采用生化处理等方式进行资源化利用、无害化处置；
> （四）其他垃圾由具有处置资质的单位采用焚烧等方式进行无害化处置。

[第 29 条 · 第一项可回收物的处置主体和方式 · 查看 Lean 形式化](铜陵市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项可回收物的处置主体和方式。由再生资源回收利用企业或者资源综合利用企业采用循环利用方式处置。 -/
def recyclableDisposal (recyclingEnterprise integratedUseEnterprise circularUse : Bool) : Bool :=
  (recyclingEnterprise || integratedUseEnterprise) && circularUse

theorem recyclableDisposalByEitherEnterprise
    (recyclingEnterprise integratedUseEnterprise circularUse : Bool)
    (eligible : recyclingEnterprise = true ∨ integratedUseEnterprise = true)
    (usesCircularMethod : circularUse = true) :
    recyclableDisposal recyclingEnterprise integratedUseEnterprise circularUse = true := by
  rcases eligible with first | second
  · simp [recyclableDisposal, first, usesCircularMethod]
  · simp [recyclableDisposal, second, usesCircularMethod]

example : recyclableDisposal false true true = true := by decide
example : recyclableDisposal true false false = false := by decide
example : recyclableDisposal false false true = false := by decide
```

</details>

### [铜陵市机动车和非道路移动机械排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315)

索引公布日 2026-04-14。

> 第二十九条　本条例自2026年8月15日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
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
| [铜陵市人民代表大会及其常务委员会立法程序规定](原文/铜陵市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f) | 32 | [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 15 条 · 过半数](条文补录101.lean#L13) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 过半数](条文补录101.lean#L26) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [20](铜陵市人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 23 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 24 条 · 期限余量](数值规则.lean#L11) · [第 25 条 · 日数余量](条文补录001.lean#L14) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 决定审批主体](条文补录2201.lean#L25) · [第 28 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 29 条 · 过半数](条文补录101.lean#L42) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 32 条 · 施行日](条文补录001.lean#L28) |
| [铜陵市优化营商环境条例](原文/铜陵市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列两项任务](条文补录1101.lean#L13) · [第 4 条 · 可选办理方式](条文补录3101.lean#L40) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 7 条 · 并列三项任务](条文补录1101.lean#L26) · [第 8 条 · 并列三项任务](条文补录1101.lean#L39) · [第 9 条 · 加强工作](条文补录1701.lean#L12) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 11 条 · 义务与禁止](条文补录601.lean#L14) · [12](铜陵市优化营商环境条例.lean#L11) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 14 条 · 条件义务](条文补录401.lean#L41) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L54) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 18 条 · 社会公开](条文补录1201.lean#L13) · [第 19 条 · 机构身份与应办事项记录](条文补录14204.lean#L10) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 21 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 22 条 · 并列三项任务](条文补录1101.lean#L52) · [第 23 条 · 责令事项核对](条文补录2601.lean#L12) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 25 条 · 施行日](条文补录001.lean#L41) |
| [铜陵市住宅电梯安全管理条例](原文/铜陵市住宅电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 义务](行为规范001.lean#L20) · [第 11 条 · 禁止行为逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 13 条 · 支持事项](条文补录1501.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L24) · [第 16 条 · 日数余量](条文补录001.lean#L54) · [第 17 条 · 日数余量](条文补录001.lean#L77) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 19 条 · 社会公开](条文补录1201.lean#L39) · [20](铜陵市住宅电梯安全管理条例.lean#L13) · [第 22 条 · 列举情形之一](条文补录301.lean#L31) · [第 23 条 · 义务](行为规范001.lean#L28) · [第 24 条 · 义务](行为规范001.lean#L32) · [第 25 条 · 义务](行为规范001.lean#L36) · [第 26 条 · 义务](行为规范001.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L44) · [第 28 条 · 责令事项核对](条文补录2601.lean#L26) · [第 29 条 · 罚款区间](条文补录001.lean#L90) · [第 30 条 · 罚款区间](条文补录001.lean#L104) · [第 31 条 · 罚款区间](条文补录001.lean#L121) · [第 32 条 · 罚款区间](条文补录001.lean#L139) · [第 33 条 · 任一情形](条文补录001.lean#L153) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 36 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 37 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 38 条 · 施行日](条文补录14203.lean#L14) |
| [铜陵市养犬管理条例](原文/铜陵市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 3 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 并列三项任务](条文补录1101.lean#L65) · [第 7 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 8 条 · 并列两项任务](条文补录1101.lean#L78) · [第 9 条 · 并列义务](条文补录401.lean#L67) · [第 11 条 · 日数余量](条文补录001.lean#L170) · [第 13 条 · 日数余量](条文补录001.lean#L185) · [第 14 条 · 及时办理](条文补录1201.lean#L52) · [15](铜陵市养犬管理条例.lean#L11) · [第 16 条 · 日数余量](条文补录001.lean#L200) · [第 17 条 · 义务](行为规范001.lean#L51) · [第 18 条 · 及时办理](条文补录1201.lean#L65) · [第 19 条 · 分项义务](条文补录301.lean#L51) · [第 20 条 · 条件义务](条文补录401.lean#L80) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 22 条 · 分句条件义务](条文补录601.lean#L40) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 26 条 · 分句条件义务](条文补录601.lean#L53) · [第 27 条 · 主体许可行为](条文补录901.lean#L12) · [第 28 条 · 条件义务](条文补录401.lean#L93) · [第 29 条 · 罚款区间](条文补录001.lean#L213) · [第 30 条 · 罚款区间](条文补录001.lean#L226) · [第 31 条 · 罚款区间](条文补录001.lean#L240) · [第 32 条 · 罚款区间](条文补录001.lean#L254) · [第 33 条 · 罚款区间](条文补录001.lean#L267) · [第 34 条 · 罚款区间](条文补录001.lean#L280) · [第 35 条 · 罚款区间](数值规则.lean#L24) · [第 36 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 37 条 · 法律法规转致](条文补录1001.lean#L26) · [第 38 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 39 条 · 施行日](条文补录001.lean#L294) |
| [铜陵市城市绿化条例](原文/铜陵市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 4 条 · 机构身份与职责记录](条文补录14801.lean#L10) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 9 条 · 组织职责核对](条文补录2801.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L104) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 12 条 · 比例下限](条文补录101.lean#L66) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 14 条 · 并列义务](条文补录401.lean#L119) · [第 16 条 · 比例下限](条文补录101.lean#L87) · [第 17 条 · 鼓励事项](条文补录1501.lean#L26) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 19 条 · 条件义务](条文补录401.lean#L132) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 21 条 · 数量下限](条文补录101.lean#L102) · [第 22 条 · 阶段义务](条文补录501.lean#L41) · [第 23 条 · 办理管理主体](条文补录2201.lean#L38) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 25 条 · 普遍禁止](条文补录701.lean#L27) · [26](铜陵市城市绿化条例.lean#L11) · [第 27 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 28 条 · 禁止行为](条文补录001.lean#L448) · [第 29 条 · 义务](行为规范001.lean#L108) · [第 30 条 · 义务](行为规范001.lean#L112) · [第 31 条 · 罚款区间](数值规则.lean#L64) · [第 32 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 34 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 35 条 · 施行日](条文补录14203.lean#L28) |
| [铜陵市工业遗产保护与利用条例](原文/铜陵市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 适用语境与履行义务](条文补录14205.lean#L11) · [第 8 条 · 加强工作](条文补录1701.lean#L25) · [第 9 条 · 行使条件与完整事项](条文补录2101.lean#L51) · [第 10 条 · 义务](行为规范001.lean#L119) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L123) · [第 14 条 · 层级职责核对](条文补录4701.lean#L13) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L127) · [第 17 条 · 登记备案要求](条文补录2401.lean#L24) · [第 18 条 · 义务](行为规范001.lean#L131) · [第 19 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 21 条 · 必经手续要求](条文补录3501.lean#L13) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 23 条 · 及时办理](条文补录1201.lean#L143) · [第 24 条 · 禁止行为](条文补录001.lean#L470) · [第 25 条 · 明示途径核对](条文补录2701.lean#L38) · [26](铜陵市工业遗产保护与利用条例.lean#L11) · [第 27 条 · 及时办理](条文补录1201.lean#L156) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 29 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 30 条 · 任一情形](条文补录001.lean#L488) · [第 31 条 · 罚款区间](数值规则.lean#L87) · [第 32 条 · 处罚条件及认定核对](条文补录14202.lean#L11) · [第 33 条 · 责令事项核对](条文补录2601.lean#L40) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 36 条 · 施行日](条文补录14203.lean#L42) |
| [铜陵市文明行为促进条例](原文/铜陵市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L134) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 结合特定情况办理](条文补录1801.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L153) · [第 12 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [13](铜陵市文明行为促进条例.lean#L11) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 17 条 · 鼓励事项](条文补录1501.lean#L40) · [第 18 条 · 鼓励事项](条文补录1501.lean#L54) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 21 条 · 鼓励事项](条文补录1501.lean#L68) · [第 22 条 · 任一情形](条文补录001.lean#L531) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 24 条 · 并列两项任务](条文补录1101.lean#L91) · [第 25 条 · 鼓励事项](条文补录1501.lean#L82) · [第 26 条 · 鼓励事项](条文补录1501.lean#L96) · [第 27 条 · 明示途径核对](条文补录2701.lean#L51) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 29 条 · 推进职责核对](条文补录2801.lean#L39) · [第 30 条 · 主体许可行为](条文补录901.lean#L51) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 32 条 · 可选组织及规划](条文补录3101.lean#L54) · [33](铜陵市文明行为促进条例.lean#L39) · [第 34 条 · 罚款区间](条文补录001.lean#L549) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 36 条 · 罚款区间](数值规则.lean#L113) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 38 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 39 条 · 法律行政法规转致](条文补录1001.lean#L117) · [第 40 条 · 施行日](条文补录14203.lean#L56) |
| [铜陵市生活垃圾分类管理条例](原文/铜陵市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 制定编制主体](条文补录2201.lean#L51) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L167) · [第 7 条 · 直接负责事项](条文补录801.lean#L101) · [第 8 条 · 村居委员会职责](条文补录701.lean#L66) · [第 9 条 · 义务](行为规范001.lean#L171) · [第 10 条 · 义务](行为规范001.lean#L175) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 13 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 15 条 · 义务与禁止](条文补录601.lean#L209) · [第 16 条 · 办理程度核对](条文补录2501.lean#L39) · [第 17 条 · 鼓励事项](条文补录1501.lean#L152) · [第 18 条 · 可选行为记录](条文补录15002.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L179) · [第 20 条 · 清单义务适用](条文补录2001.lean#L27) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 24 条 · 分项义务](条文补录301.lean#L203) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 26 条 · 分项义务](条文补录301.lean#L224) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 28 条 · 分句条件义务](条文补录601.lean#L222) · [29](铜陵市生活垃圾分类管理条例.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L183) · [第 31 条 · 鼓励事项](条文补录1501.lean#L166) · [第 32 条 · 分项义务](条文补录301.lean#L246) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 34 条 · 并列义务](条文补录401.lean#L184) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 36 条 · 公示公开要求](条文补录2401.lean#L37) · [第 37 条 · 及时办理](条文补录1201.lean#L234) · [第 38 条 · 并列义务](条文补录401.lean#L197) · [第 39 条 · 完整前件与指定办理分支](条文补录14201.lean#L11) · [第 40 条 · 罚款区间](数值规则.lean#L152) · [第 41 条 · 罚款区间](条文补录001.lean#L660) · [第 42 条 · 罚款区间](条文补录001.lean#L678) · [第 43 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 44 条 · 施行日](条文补录14203.lean#L70) |
| [铜陵市城市公共汽车客运管理规定](原文/铜陵市城市公共汽车客运管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 3 条 · 分项义务](条文补录301.lean#L72) · [第 4 条 · 义务](行为规范001.lean#L58) · [第 5 条 · 阶段义务](条文补录501.lean#L15) · [第 6 条 · 义务](行为规范001.lean#L62) · [第 7 条 · 及时办理](条文补录1201.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L66) · [第 9 条 · 义务](行为规范001.lean#L70) · [第 10 条 · 义务](行为规范001.lean#L74) · [第 11 条 · 及时办理](条文补录1201.lean#L104) · [第 12 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 15 条 · 分项义务](条文补录301.lean#L94) · [第 17 条 · 分句条件义务](条文补录601.lean#L66) · [第 18 条 · 禁止行为](条文补录001.lean#L307) · [第 19 条 · 禁止行为](条文补录001.lean#L327) · [第 20 条 · 会同办理](条文补录1201.lean#L117) · [第 21 条 · 义务](行为规范001.lean#L78) · [第 22 条 · 义务](行为规范001.lean#L82) · [第 23 条 · 期限余量](数值规则.lean#L37) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 25 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 26 条 · 施行日](条文补录001.lean#L344) |
| [铜陵市城市生活污水排放管理条例](原文/铜陵市城市生活污水排放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 6 条 · 征求职责核对](条文补录2801.lean#L13) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 8 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 9 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L89) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L93) · [第 15 条 · 条件许可行为](条文补录901.lean#L25) · [第 16 条 · 分句条件义务](条文补录601.lean#L92) · [第 17 条 · 义务](行为规范001.lean#L97) · [第 18 条 · 禁止行为](条文补录001.lean#L357) · [第 19 条 · 罚款区间](条文补录001.lean#L378) · [第 20 条 · 同版引款前件](条文补录10201.lean#L12) · [第 21 条 · 罚款上限](条文补录101.lean#L55) · [第 22 条 · 罚款区间](条文补录001.lean#L391) · [第 23 条 · 罚款区间](数值规则.lean#L51) · [第 24 条 · 罚款区间](条文补录001.lean#L404) · [第 25 条 · 罚款区间](条文补录001.lean#L422) · [第 26 条 · 条件义务](条文补录401.lean#L106) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 28 条 · 法律法规转致](条文补录1001.lean#L65) · [第 29 条 · 施行日](条文补录001.lean#L435) |
| [铜陵市扬尘污染防治管理办法](原文/铜陵市扬尘污染防治管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L118) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L138) · [第 8 条 · 主体权利行使](条文补录901.lean#L38) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 11 条 · 事后履责分支核对](条文补录3701.lean#L54) · [第 12 条 · 及时办理](条文补录1201.lean#L169) · [第 13 条 · 义务](行为规范001.lean#L142) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 义务中的两个备选分支](条文补录11801.lean#L12) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 17 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 22 条 · 分句条件义务](条文补录601.lean#L131) · [第 23 条 · 分句条件义务](条文补录601.lean#L144) · [第 25 条 · 分句条件义务](条文补录601.lean#L157) · [第 26 条 · 如实提供](条文补录1201.lean#L182) · [第 27 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L146) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 30 条 · 责令事项核对](条文补录2601.lean#L54) · [第 31 条 · 罚款区间](数值规则.lean#L100) · [第 32 条 · 罚款区间](条文补录001.lean#L505) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 34 条 · 罚款区间](条文补录001.lean#L518) · [第 35 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 36 条 · 法律法规转致](条文补录1001.lean#L91) |
| [铜陵市既有多层住宅加装电梯条例](原文/铜陵市既有多层住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L151) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 并列两项任务](条文补录1101.lean#L104) · [第 8 条 · 并列两项任务](条文补录1101.lean#L117) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 10 条 · 主体许可行为](条文补录901.lean#L64) · [第 11 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 12 条 · 主体许可行为](条文补录901.lean#L77) · [第 13 条 · 工作日数余量](条文补录001.lean#L562) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 按项核对可选方式](条文补录9301.lean#L97) · [第 16 条 · 义务](行为规范001.lean#L160) · [第 17 条 · 分句条件义务](条文补录601.lean#L170) · [第 18 条 · 鼓励事项](条文补录1501.lean#L124) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 20 条 · 清单义务适用](条文补录2001.lean#L13) · [第 21 条 · 组织活动](条文补录1701.lean#L38) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 23 条 · 阶段义务](条文补录501.lean#L54) · [第 24 条 · 日数余量](条文补录001.lean#L575) · [第 25 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 26 条 · 罚款区间](数值规则.lean#L126) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 28 条 · 法律法规转致](条文补录1001.lean#L143) · [第 29 条 · 施行日](条文补录001.lean#L590) |
| [铜陵市机动车和非道路移动机械排气污染防治条例](原文/铜陵市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L168) · [第 3 条 · 加强工作](条文补录1701.lean#L51) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 并列两项任务](条文补录1101.lean#L130) · [第 6 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 8 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 9 条 · 日数余量](条文补录001.lean#L603) · [第 10 条 · 条件义务](条文补录401.lean#L145) · [第 11 条 · 标准规范核对](条文补录1401.lean#L52) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 13 条 · 鼓励事项](条文补录1501.lean#L138) · [第 14 条 · 条件禁止](条文补录401.lean#L158) · [第 15 条 · 主体许可行为](条文补录901.lean#L90) · [第 17 条 · 主体许可行为](条文补录901.lean#L103) · [第 18 条 · 及时办理](条文补录1201.lean#L208) · [第 19 条 · 分项义务](条文补录301.lean#L184) · [第 20 条 · 会同办理](条文补录1201.lean#L221) · [第 21 条 · 罚款区间](条文补录001.lean#L618) · [第 22 条 · 倍数罚款](条文补录101.lean#L116) · [第 23 条 · 责令事项核对](条文补录2601.lean#L68) · [第 25 条 · 责令事项核对](条文补录2601.lean#L82) · [第 26 条 · 罚款区间](条文补录001.lean#L631) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 28 条 · 法律法规转致](条文补录1001.lean#L169) · [29](施行日期.lean#L1) |
| [铜陵市燃放经营烟花爆竹管理规定](原文/铜陵市燃放经营烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a41dc27379d) | 18 | [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [第 14 条 · 罚款区间](数值规则.lean#L139) · [第 15 条 · 罚款区间](条文补录001.lean#L645) · [第 16 条 · 条件义务](条文补录401.lean#L171) |
| [铜陵市非物质文化遗产保护条例](原文/铜陵市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L268) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 分项义务](条文补录301.lean#L292) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 7 条 · 条件禁止](条文补录401.lean#L210) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 10 条 · 义务](行为规范001.lean#L190) · [第 11 条 · 义务](行为规范001.lean#L194) · [第 12 条 · 会同职责核对](条文补录2801.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L223) · [第 14 条 · 鼓励事项](条文补录1501.lean#L194) · [第 15 条 · 明示途径核对](条文补录2701.lean#L64) · [第 16 条 · 义务](行为规范001.lean#L198) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 18 条 · 政策表述与资格](条文补录1901.lean#L111) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 20 条 · 义务](行为规范001.lean#L202) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 22 条 · 法律法规转致](条文补录1001.lean#L195) · [第 23 条 · 施行日](条文补录001.lean#L694) |
| [铜陵市餐厨垃圾管理条例](原文/铜陵市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列四项任务](条文补录1101.lean#L143) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 6 条 · 条件禁止](条文补录401.lean#L236) · [第 7 条 · 义务](行为规范001.lean#L209) · [第 8 条 · 分项义务](条文补录301.lean#L318) · [第 9 条 · 分项义务](条文补录301.lean#L337) · [第 10 条 · 分项义务](条文补录301.lean#L360) · [第 11 条 · 义务](行为规范001.lean#L213) · [第 12 条 · 周期办理](条文补录1201.lean#L247) · [第 13 条 · 提前量](条文补录101.lean#L130) · [第 14 条 · 清单许可适用](条文补录2001.lean#L41) · [第 15 条 · 并列两项任务](条文补录1101.lean#L156) · [第 16 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 17 条 · 罚款区间](条文补录001.lean#L707) · [第 18 条 · 罚款区间](数值规则.lean#L165) · [第 19 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 20 条 · 法律法规转致](条文补录1001.lean#L208) · [第 21 条 · 施行日](条文补录001.lean#L720) |
