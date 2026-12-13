# 鄂州市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **420 条**，0 件条数待核。已开始 10 件，含 384 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [鄂州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c)

索引公布日 2022-06-17，施行日 2022-09-01。

> 第四条　本市按照重点管理区和一般管理区实行分区域养犬管理。
> 重点管理区是指本市中心城区以及由市公安机关划定并报市人民政府批准的区域。市人民政府应当将重点管理区的具体范围向社会公布。
> 一般管理区是指重点管理区以外的区域。

[第 4 条 · 养犬管理分区 · 查看 Lean 形式化](鄂州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬管理分区。中心城区直接列入重点管理区，其他区域须由市公安机关划定并报市政府批准。 -/
def keyDogZone (central municipalPoliceDesignated cityApproved : Bool) : Bool :=
  central || (municipalPoliceDesignated && cityApproved)

def generalDogZone (central municipalPoliceDesignated cityApproved : Bool) : Bool :=
  !(keyDogZone central municipalPoliceDesignated cityApproved)

theorem generalZone_iff_notKey (central designated approved : Bool) :
    generalDogZone central designated approved = true ↔
      keyDogZone central designated approved = false := by
  cases h : keyDogZone central designated approved <;> simp [generalDogZone, h]

example : keyDogZone true false false = true := by decide
example : keyDogZone false true true = true := by decide
example : keyDogZone false true false = false := by decide
```

</details>

> 第三十六条　违反本条例第十八条规定，携带犬只进入犬只禁入区域或者场所的，由公安机关责令改正；拒不改正的，处500元以上1千元以下罚款。

[第 36 条 · 犬只禁入场所的罚款 · 查看 Lean 形式化](鄂州市养犬管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只禁入场所的罚款。对违反第十八条携犬进入禁入区域或场所并拒不改正的行为，处五百元以上一千元以下罚款。 -/
def prohibitedEntryFine (contraryToArticle18 refusesCorrection : Bool) (yuan : Nat) : Prop :=
  contraryToArticle18 = true ∧ refusesCorrection = true ∧ 500 ≤ yuan ∧ yuan ≤ 1000

theorem entryFine_iff (entry refusal : Bool) (yuan : Nat) :
    prohibitedEntryFine entry refusal yuan ↔
      entry = true ∧ refusal = true ∧ 500 ≤ yuan ∧ yuan ≤ 1000 := by
  rfl
example : prohibitedEntryFine true true 500 := by unfold prohibitedEntryFine; decide
example : ¬ prohibitedEntryFine true false 500 := by unfold prohibitedEntryFine; decide
example : ¬ prohibitedEntryFine true true 1001 := by unfold prohibitedEntryFine; decide
```

</details>

### [鄂州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac)

索引公布日 2017-10-17，施行日 2017-12-20。

> 第二十九条　实施不文明行为，拒不执行处罚决定的，除依法强制执行外，作出处罚决定的执法部门应当将处罚决定告知行为人所在单位或者村（居）民委员会，并可以依法录入社会信用信息平台。

[第 29 条 · 拒不执行不文明行为处罚决定 · 查看 Lean 形式化](鄂州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不执行不文明行为处罚决定。行为人实施不文明行为并拒不执行处罚决定时，原处罚部门须告知行为人所在单位或村（居）民委员会。 -/
def noticeRequired (uncivil refusal : Bool) : Bool := uncivil && refusal

def decisionNoticeComplies (uncivil refusal toldUnit toldCommittee : Bool) : Prop :=
  noticeRequired uncivil refusal = true → toldUnit = true ∨ toldCommittee = true

theorem noticeToEitherRecipient (uncivil refusal : Bool) :
    decisionNoticeComplies uncivil refusal false true := by
  intro _
  exact Or.inr rfl

example : decisionNoticeComplies true true true false := by
  unfold decisionNoticeComplies noticeRequired
  decide
example : ¬ decisionNoticeComplies true true false false := by
  unfold decisionNoticeComplies noticeRequired
  decide
```

</details>

> 第三十五条　应当受到罚款处罚的，违法行为人可以向相关行政主管部门自愿申请参加社会服务。违法行为人完成相应的社会服务，经相关行政主管部门认定，可以依法从轻、减轻或者不予罚款处罚。

[第 35 条 · 完成社会服务后的罚款裁量 · 查看 Lean 形式化](鄂州市文明行为促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 完成社会服务后的罚款裁量。原应受罚款者可自愿申请参加社会服务。完成相应服务并获有关主管部门认定后，依法可以从轻、减轻或不予罚款。 -/
def serviceFineReliefAvailable (fineDue completed recognized : Bool) : Bool :=
  fineDue && completed && recognized

theorem serviceRelief_requiresRecognition (fineDue completed recognized : Bool)
    (h : serviceFineReliefAvailable fineDue completed recognized = true) :
    recognized = true := by
  simpa [serviceFineReliefAvailable] using (Bool.and_eq_true_iff.mp h).2

example : serviceFineReliefAvailable true true true = true := by decide
example : serviceFineReliefAvailable true true false = false := by decide
example : serviceFineReliefAvailable true false true = false := by decide
```

</details>

### [鄂州市湖泊保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十五条　湖泊保护区和湖泊控制区内已有的不符合湖泊保护规划的建筑物、构筑物和设施，不得改建和扩建，市、区人民政府应当建立逐步退出机制；影响湖泊保护的，由市、区人民政府责成有关部门依照有关法律法规予以处理；属违法建设的，依法予以拆除。

[第 15 条 · 湖泊保护区与控制区既有设施 · 查看 Lean 形式化](鄂州市湖泊保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湖泊保护区与控制区既有设施。两类区域内已有的不符合湖泊保护规划的建筑物、构筑物和设施均不得改建、扩建。 -/
def lakeAlterationBarred
    (inProtection inControl existingCoveredWork conformsToPlan : Bool) : Bool :=
  (inProtection || inControl) && existingCoveredWork && !conformsToPlan

theorem protectionZone_noExpansion (inControl : Bool) :
    lakeAlterationBarred true inControl true false = true := by
  simp [lakeAlterationBarred]

example : lakeAlterationBarred false true true false = true := by decide
example : lakeAlterationBarred true false true true = false := by decide
example : lakeAlterationBarred false false true false = false := by decide
```

</details>

### [鄂州市现代物流业发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698)

索引公布日 2025-10-13，施行日 2025-12-20。

> 第二十二条　有关部门应当支持物流企业绿色发展：
> （一）邮政管理等部门指导物流等企业建立和完善包装物回收再利用体系；
> （二）商务部门支持发展共同仓储、共同配送，降低配送成本，提高配送效率；
> （三）交通运输部门鼓励企业使用符合标准的低碳环保运输车辆、港口以及船舶设施设备；
> （四）科学技术部门支持物流企业开展绿色物流技术的研发与应用。

[第 22 条 · 物流企业绿色发展部门分工 · 查看 Lean 形式化](鄂州市现代物流业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物流企业绿色发展部门分工。列出邮政管理、商务、交通运输、科技部门在绿色物流支持方面的法定分工。 -/
inductive GreenLogisticsOffice where
  | postal | commerce | transport | science
  deriving DecidableEq

inductive GreenLogisticsMeasure where
  | packagingReuse | jointWarehousing | jointDelivery
  | compliantLowCarbonTransport | greenTechnologyResearch | greenTechnologyUse
  deriving DecidableEq

def leadsListedMeasure (office : GreenLogisticsOffice) (measure : GreenLogisticsMeasure) : Prop :=
  office = match measure with
    | .packagingReuse => .postal
    | .jointWarehousing | .jointDelivery => .commerce
    | .compliantLowCarbonTransport => .transport
    | .greenTechnologyResearch | .greenTechnologyUse => .science

theorem commerce_jointWarehousingAndDelivery :
    leadsListedMeasure .commerce .jointWarehousing ∧ leadsListedMeasure .commerce .jointDelivery :=
  ⟨rfl, rfl⟩

example : leadsListedMeasure .transport .compliantLowCarbonTransport := rfl
example : ¬ leadsListedMeasure .commerce .packagingReuse := by
  unfold leadsListedMeasure
  decide
```

</details>

> 第三十五条　本条例自2025年12月20日起施行。

[第 35 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251220 day

theorem boundary : ¬ started 20251219 ∧ started 20251220 := by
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
| [鄂州市养犬管理条例](原文/鄂州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [4](鄂州市养犬管理条例.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 7 条 · 主体许可行为](条文补录901.lean#L38) · [第 8 条 · 各级职责](条文补录701.lean#L27) · [第 9 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 11 条 · 日数余量](条文补录001.lean#L53) · [第 12 条 · 全部条件](条文补录001.lean#L68) · [第 13 条 · 全部条件](条文补录001.lean#L86) · [第 14 条 · 及时办理](条文补录1201.lean#L52) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 分项义务](条文补录301.lean#L14) · [第 19 条 · 日数余量](条文补录001.lean#L106) · [第 20 条 · 及时办理](条文补录1201.lean#L65) · [第 21 条 · 条件义务](条文补录401.lean#L54) · [第 22 条 · 分项义务](条文补录301.lean#L36) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 25 条 · 加强工作](条文补录1701.lean#L12) · [第 26 条 · 期限余量](数值规则.lean#L24) · [第 27 条 · 并列行为核对](条文补录2301.lean#L26) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 30 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 33 条 · 罚款区间](条文补录001.lean#L123) · [第 35 条 · 罚款区间](条文补录001.lean#L136) · [36](鄂州市养犬管理条例.lean#L33) · [第 37 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L12) · [第 39 条 · 施行日](条文补录001.lean#L151) |
| [鄂州市文明行为促进条例](原文/鄂州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L166) · [第 3 条 · 并列两项任务](条文补录1101.lean#L39) · [第 4 条 · 分项义务](条文补录301.lean#L182) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 19 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L108) · [第 21 条 · 并列两项任务](条文补录1101.lean#L52) · [第 22 条 · 义务](行为规范001.lean#L112) · [第 23 条 · 并列四项任务](条文补录1101.lean#L65) · [第 24 条 · 加强工作](条文补录1701.lean#L25) · [第 25 条 · 义务](行为规范001.lean#L116) · [第 26 条 · 并列义务](条文补录401.lean#L93) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 28 条 · 履行时间限定核对](条文补录6201.lean#L26) · [29](鄂州市文明行为促进条例.lean#L11) · [第 30 条 · 办理程度核对](条文补录2501.lean#L52) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 32 条 · 罚款区间](条文补录001.lean#L412) · [第 33 条 · 罚款区间](数值规则.lean#L77) · [35](鄂州市文明行为促进条例.lean#L33) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 37 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 38 条 · 施行日](条文补录001.lean#L426) |
| [鄂州市湖泊保护条例](原文/鄂州市湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L204) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 分项义务](条文补录301.lean#L220) · [第 7 条 · 编制文件](条文补录1601.lean#L64) · [第 8 条 · 义务](行为规范001.lean#L123) · [第 9 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 10 条 · 普遍禁止](条文补录701.lean#L66) · [第 11 条 · 公告发布主体](条文补录2201.lean#L51) · [第 12 条 · 数量下限](条文补录101.lean#L119) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L26) · [15](鄂州市湖泊保护条例.lean#L11) · [第 16 条 · 会同办理](条文补录1201.lean#L143) · [第 17 条 · 层级履行核对](条文补录4701.lean#L13) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 并列行为核对](条文补录2301.lean#L54) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 23 条 · 义务](行为规范001.lean#L127) · [第 24 条 · 制定文件](条文补录1601.lean#L77) · [第 25 条 · 义务](行为规范001.lean#L131) · [第 26 条 · 义务](行为规范001.lean#L135) · [第 27 条 · 层级履行核对](条文补录4701.lean#L28) · [第 28 条 · 加强工作](条文补录1701.lean#L38) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 32 条 · 并列行为核对](条文补录2301.lean#L68) · [第 33 条 · 义务](行为规范001.lean#L139) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 35 条 · 及时办理](条文补录1201.lean#L156) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 37 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 38 条 · 公示公开要求](条文补录2401.lean#L63) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 40 条 · 办理程度核对](条文补录2501.lean#L78) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 42 条 · 任一情形](条文补录001.lean#L439) · [第 43 条 · 及时办理](条文补录1201.lean#L169) · [第 44 条 · 组织活动](条文补录1701.lean#L51) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 46 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 47 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 48 条 · 罚款区间](数值规则.lean#L90) · [第 49 条 · 罚款区间](条文补录001.lean#L459) · [第 50 条 · 罚款区间](条文补录001.lean#L472) · [第 51 条 · 罚款区间](条文补录001.lean#L486) · [第 52 条 · 罚款区间](条文补录001.lean#L499) · [第 53 条 · 施行日](条文补录14401.lean#L14) |
| [鄂州市现代物流业发展促进条例](原文/鄂州市现代物流业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L241) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L146) · [第 8 条 · 义务](行为规范001.lean#L150) · [第 9 条 · 义务](行为规范001.lean#L154) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 11 条 · 并列两项任务](条文补录1101.lean#L78) · [第 12 条 · 义务](行为规范001.lean#L158) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 14 条 · 层级履行核对](条文补录4701.lean#L43) · [第 15 条 · 加强工作](条文补录1701.lean#L64) · [第 16 条 · 鼓励事项](条文补录1501.lean#L54) · [第 17 条 · 并列两项任务](条文补录1101.lean#L91) · [第 18 条 · 并列四项任务](条文补录1101.lean#L104) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 21 条 · 义务](行为规范001.lean#L162) · [22](鄂州市现代物流业发展促进条例.lean#L11) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 24 条 · 义务](行为规范001.lean#L166) · [第 25 条 · 支持事项](条文补录1501.lean#L68) · [第 26 条 · 义务](行为规范001.lean#L170) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 28 条 · 义务](行为规范001.lean#L174) · [第 29 条 · 义务](行为规范001.lean#L178) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 32 条 · 罚款区间](条文补录001.lean#L512) · [第 33 条 · 罚款区间](条文补录001.lean#L525) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L65) · [35](施行日期.lean#L1) |
| [鄂州市人民代表大会及其常务委员会立法条例](原文/鄂州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 6 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 8 条 · 报告报送要求](条文补录2401.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 主体许可行为](条文补录901.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L24) · [第 15 条 · 及时办理](条文补录1201.lean#L13) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L28) · [第 18 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 19 条 · 报告报送要求](条文补录2401.lean#L24) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 22 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L13) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 29 条 · 过半数](条文补录101.lean#L13) · [第 30 条 · 日数余量](条文补录001.lean#L14) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 33 条 · 提前量](条文补录101.lean#L26) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 派员职责核对](条文补录2801.lean#L26) · [第 36 条 · 主体许可行为](条文补录901.lean#L25) · [第 37 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 38 条 · 条件义务](条文补录401.lean#L15) · [第 39 条 · 阶段义务](条文补录501.lean#L15) · [第 40 条 · 报告报送要求](条文补录2401.lean#L37) · [第 41 条 · 数量下限](条文补录101.lean#L38) · [第 42 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 45 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 46 条 · 组织职责核对](条文补录2801.lean#L52) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 48 条 · 过半数](条文补录101.lean#L51) · [第 49 条 · 可选决策程序](条文补录3101.lean#L54) · [第 50 条 · 期限余量](数值规则.lean#L11) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 53 条 · 决定审批主体](条文补录2201.lean#L12) · [第 54 条 · 日数余量](条文补录001.lean#L27) · [第 55 条 · 并列行为核对](条文补录2301.lean#L12) · [第 56 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 57 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 58 条 · 数量下限](条文补录101.lean#L65) · [第 59 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 60 条 · 及时办理](条文补录1201.lean#L26) · [第 61 条 · 条件义务](条文补录401.lean#L28) · [第 62 条 · 报告报送要求](条文补录2401.lean#L50) · [第 63 条 · 条件义务](条文补录401.lean#L41) · [第 64 条 · 日数余量](条文补录001.lean#L40) · [第 65 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 66 条 · 义务](行为规范001.lean#L32) · [第 67 条 · 及时办理](条文补录1201.lean#L39) · [第 68 条 · 施行日](条文补录14201.lean#L14) |
| [鄂州市建筑垃圾管理条例](原文/鄂州市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L58) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列行为核对](条文补录2301.lean#L40) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 普遍禁止](条文补录701.lean#L40) · [第 7 条 · 及时办理](条文补录1201.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L39) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L43) · [第 12 条 · 义务](行为规范001.lean#L47) · [第 13 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 14 条 · 日数余量](条文补录001.lean#L164) · [第 15 条 · 义务](行为规范001.lean#L51) · [第 16 条 · 办理管理主体](条文补录2201.lean#L25) · [第 17 条 · 分项义务](条文补录301.lean#L75) · [第 18 条 · 义务](行为规范001.lean#L55) · [第 19 条 · 条件义务](条文补录401.lean#L67) · [第 20 条 · 义务](行为规范001.lean#L59) · [第 21 条 · 普遍禁止](条文补录701.lean#L53) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 24 条 · 会同办理](条文补录1201.lean#L91) · [第 25 条 · 分项义务](条文补录301.lean#L95) · [第 26 条 · 禁止](行为规范001.lean#L63) · [第 27 条 · 义务](行为规范001.lean#L67) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 29 条 · 并列两项任务](条文补录1101.lean#L13) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 31 条 · 义务](行为规范001.lean#L71) · [第 32 条 · 义务与禁止](条文补录601.lean#L27) · [第 33 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 34 条 · 限期指令核对](条文补录2601.lean#L12) · [第 35 条 · 限期指令核对](条文补录2601.lean#L26) · [第 36 条 · 责令事项核对](条文补录2601.lean#L40) · [第 37 条 · 罚款区间](数值规则.lean#L38) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 39 条 · 施行日](条文补录14201.lean#L28) |
| [鄂州市户外广告和招牌设置管理条例](原文/鄂州市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800) | 43 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L114) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 标准规范核对](条文补录1401.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 7 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 8 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 10 条 · 分项义务](条文补录301.lean#L130) · [第 11 条 · 任一情形](条文补录001.lean#L179) · [第 12 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L28) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 15 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 16 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 17 条 · 工作日数余量](条文补录001.lean#L202) · [第 18 条 · 数量上限](条文补录101.lean#L80) · [第 19 条 · 提前量](条文补录101.lean#L94) · [第 20 条 · 工作日数余量](条文补录001.lean#L219) · [第 21 条 · 条件义务](条文补录401.lean#L80) · [第 22 条 · 比例下限](条文补录101.lean#L105) · [第 23 条 · 及时办理](条文补录1201.lean#L104) · [第 24 条 · 日数余量](条文补录001.lean#L233) · [第 25 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L78) · [第 27 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 28 条 · 工作日数余量](条文补录001.lean#L247) · [第 29 条 · 及时办理](条文补录1201.lean#L117) · [第 30 条 · 期限余量](数值规则.lean#L51) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 32 条 · 罚款区间](条文补录001.lean#L261) · [第 33 条 · 罚款区间](条文补录001.lean#L275) · [第 34 条 · 罚款区间](条文补录001.lean#L288) · [第 35 条 · 罚款区间](条文补录001.lean#L301) · [第 36 条 · 罚款区间](条文补录001.lean#L314) · [第 37 条 · 罚款区间](条文补录001.lean#L327) · [第 38 条 · 任一情形](条文补录001.lean#L340) · [第 39 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 40 条 · 条件许可行为](条文补录901.lean#L51) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 42 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 43 条 · 施行日](条文补录001.lean#L356) |
| [鄂州市扬尘污染防治条例](原文/鄂州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L149) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L85) · [第 7 条 · 义务](行为规范001.lean#L89) · [第 8 条 · 义务](行为规范001.lean#L93) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 10 条 · 分句条件义务](条文补录601.lean#L40) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 16 条 · 清单义务适用](条文补录2001.lean#L41) · [第 17 条 · 分句条件义务](条文补录601.lean#L53) · [第 18 条 · 清单义务适用](条文补录2001.lean#L55) · [第 19 条 · 办理管理主体](条文补录2201.lean#L38) · [第 20 条 · 并列两项任务](条文补录1101.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L97) · [第 22 条 · 及时办理](条文补录1201.lean#L130) · [第 23 条 · 义务](行为规范001.lean#L101) · [第 24 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 25 条 · 罚款区间](条文补录001.lean#L369) · [第 26 条 · 罚款区间](条文补录001.lean#L383) · [第 27 条 · 罚款区间](条文补录001.lean#L399) · [第 28 条 · 罚款区间](数值规则.lean#L64) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 30 条 · 施行日](条文补录14201.lean#L42) |
| [鄂州市长港河保护条例](原文/鄂州市长港河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L185) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 办理管理主体](条文补录2201.lean#L64) · [第 7 条 · 组织开展活动](条文补录1701.lean#L77) · [第 8 条 · 明确事项核对](条文补录3001.lean#L12) · [第 9 条 · 规划方案核对](条文补录1401.lean#L39) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 规划方案核对](条文补录1401.lean#L52) · [第 13 条 · 阶段义务](条文补录501.lean#L41) · [第 14 条 · 制定文件](条文补录1601.lean#L116) · [第 15 条 · 义务](行为规范001.lean#L189) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 17 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 18 条 · 禁止行为](条文补录001.lean#L539) · [第 19 条 · 禁止行为](条文补录001.lean#L562) · [第 20 条 · 禁止行为](条文补录001.lean#L579) · [第 21 条 · 规划方案核对](条文补录1401.lean#L65) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 23 条 · 义务](行为规范001.lean#L193) · [第 24 条 · 义务](行为规范001.lean#L197) · [第 25 条 · 条件义务](条文补录401.lean#L106) · [第 26 条 · 义务](行为规范001.lean#L201) · [第 27 条 · 并列四项任务](条文补录1101.lean#L117) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 29 条 · 层级履行核对](条文补录4701.lean#L58) · [第 30 条 · 条件许可行为](条文补录901.lean#L64) · [第 31 条 · 并列两项任务](条文补录1101.lean#L130) · [第 32 条 · 组织活动](条文补录1701.lean#L90) · [第 33 条 · 并列义务](条文补录401.lean#L119) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 35 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 36 条 · 罚款区间](条文补录001.lean#L598) · [第 37 条 · 罚款区间](数值规则.lean#L103) · [第 38 条 · 罚款区间](条文补录001.lean#L611) · [第 39 条 · 限期指令核对](条文补录2601.lean#L54) · [第 40 条 · 罚款区间](条文补录001.lean#L624) · [第 41 条 · 罚款区间](条文补录001.lean#L637) · [第 42 条 · 罚款区间](条文补录001.lean#L650) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 45 条 · 施行日](条文补录14201.lean#L56) |
| [鄂州市餐饮服务业油烟污染防治条例](原文/鄂州市餐饮服务业油烟污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L257) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 规定要求核对](条文补录1401.lean#L78) · [第 6 条 · 义务](行为规范001.lean#L208) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L212) · [第 9 条 · 职责分工事项](条文补录801.lean#L101) · [第 10 条 · 义务](行为规范001.lean#L216) · [第 11 条 · 周期办理](条文补录1201.lean#L182) · [第 12 条 · 条件义务](条文补录401.lean#L132) · [第 13 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L220) · [第 17 条 · 鼓励事项](条文补录1501.lean#L82) · [第 18 条 · 义务](行为规范001.lean#L224) · [第 19 条 · 义务与禁止](条文补录601.lean#L92) · [第 20 条 · 层级履行核对](条文补录4701.lean#L73) · [第 21 条 · 义务](行为规范001.lean#L228) · [第 22 条 · 义务](行为规范001.lean#L232) · [第 23 条 · 已有规定转致核对](条文补录3301.lean#L138) · [第 24 条 · 罚款区间](数值规则.lean#L116) · [第 25 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L663) · [第 27 条 · 责令事项核对](条文补录2601.lean#L68) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 29 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 30 条 · 施行日](条文补录14201.lean#L70) |
