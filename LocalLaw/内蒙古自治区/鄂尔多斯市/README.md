# 鄂尔多斯市地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **26 件**。其中 26 件合计 **1,180 条**，0 件条数待核。已开始 26 件，含 298 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [鄂尔多斯市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3)

索引公布日 2025-10-14，施行日 2025-10-14。

> 第十二条　对规划预留的中小学校、幼儿园建设用地，任何组织和个人不得擅自变更用地性质或者改变用途。
> 因国家重点工程建设、公共利益等原因确需调整建设用地性质或者用途的，应当征求教育主管部门同意，并按照不少于原规划中小学校、幼儿园建设用地有效面积的土地予以置换。置换的中小学校、幼儿园建设用地应当符合国家和自治区的相关规定。

[第 12 条 · 预留建设用地调整 · 查看 Lean 形式化](鄂尔多斯市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预留建设用地调整。确需因公共利益等原因调整的，须取得教育主管部门同意，并以符合相关规定且有效面积不少于原规划面积的土地置换 -/
def article12AdjustmentConditions
    (necessaryForPublicReasons educationConsent replacementMeetsRules : Bool)
    (originalEffectiveArea replacementEffectiveArea : Nat) : Bool :=
  necessaryForPublicReasons && educationConsent && replacementMeetsRules &&
    decide (originalEffectiveArea ≤ replacementEffectiveArea)

theorem article12_insufficientReplacementArea
    (needed consent meetsRules : Bool) (original replacement : Nat)
    (h : replacement < original) :
    article12AdjustmentConditions needed consent meetsRules original replacement = false := by
  have hArea : ¬ original ≤ replacement := Nat.not_le_of_gt h
  simp [article12AdjustmentConditions, hArea]

example : article12AdjustmentConditions true true true 100 100 = true := by decide
example : article12AdjustmentConditions true false true 100 110 = false := by decide
example : article12AdjustmentConditions true true true 100 99 = false := by decide
```

</details>

> 第二十一条　新建居民住宅区规划建设的中小学校、幼儿园应当与居民住宅区同步规划、同步设计、同步建设、同步验收、同步交付使用。
> 分期开发建设的居民住宅区规划建设的中小学校、幼儿园应当与首期开发建设的居民住宅区同步规划、同步设计、同步建设、同步验收、同步交付使用。

[第 21 条 · 新建居民住宅区配套学校和幼儿园建设 · 查看 Lean 形式化](鄂尔多斯市中小学校幼儿园规划建设条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建居民住宅区配套学校和幼儿园建设。规划、设计、建设、验收和交付使用五个环节均须同步，分期开发以首期为准 -/
structure Article21Stages where
  planning : Bool
  design : Bool
  construction : Bool
  acceptance : Bool
  delivery : Bool

def article21AllStagesSynchronous (stages : Article21Stages) : Bool :=
  stages.planning && stages.design && stages.construction && stages.acceptance && stages.delivery

def article21Synchronous (phased : Bool) (whole firstPhase : Article21Stages) : Bool :=
  article21AllStagesSynchronous (if phased then firstPhase else whole)

theorem article21_phasedUsesFirstPhase (whole firstPhase : Article21Stages) :
    article21Synchronous true whole firstPhase = article21AllStagesSynchronous firstPhase := by
  rfl

example : article21Synchronous true ⟨true, true, true, true, false⟩
    ⟨true, true, true, true, true⟩ = true := by decide
example : article21Synchronous true ⟨true, true, true, true, true⟩
    ⟨true, true, true, true, false⟩ = false := by decide
```

</details>

> 第二十五条　配套建设的中小学校竣工备案后，合同约定移交教育主管部门管理使用的，应当及时移交。
> 配套建设的幼儿园竣工备案后，应当及时移交教育主管部门管理使用。

[第 25 条 · 配套学校和幼儿园竣工备案后的移交 · 查看 Lean 形式化](鄂尔多斯市中小学校幼儿园规划建设条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套学校和幼儿园竣工备案后的移交。幼儿园备案后须及时移交教育主管部门，学校备案后有合同约定移交时须及时移交 -/
inductive Article25Facility where
  | school
  | kindergarten

def article25TransferRequired (facility : Article25Facility)
    (completionFiled contractRequiresTransfer : Bool) : Bool :=
  completionFiled && (match facility with
    | .school => contractRequiresTransfer
    | .kindergarten => true)

theorem article25_filedKindergartenRequiresTransfer (contractRequiresTransfer : Bool) :
    article25TransferRequired .kindergarten true contractRequiresTransfer = true := by
  rfl

example : article25TransferRequired .school true true = true := by decide
example : article25TransferRequired .school true false = false := by decide
example : article25TransferRequired .kindergarten false true = false := by decide
```

</details>

### [鄂尔多斯市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556)

按索引 2024-06-12 公布版本，2024-06-12 施行。

> 第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](鄂尔多斯市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [鄂尔多斯市库布其沙漠毛乌素沙地治理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26)

索引公布日 2026-06-01。

> 第三十九条　本条例自2026年8月1日起施行。

[第 39 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260801 day

theorem boundary : ¬ started 20260731 ∧ started 20260801 := by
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
| [鄂尔多斯市中小学校幼儿园规划建设条例](原文/鄂尔多斯市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3) | 30 | [第 9 条 · 阶段义务](条文补录501.lean#L28) · [12](鄂尔多斯市中小学校幼儿园规划建设条例.lean#L11) · [第 17 条 · 并列义务](条文补录401.lean#L41) · [21](鄂尔多斯市中小学校幼儿园规划建设条例.lean#L34) · [第 23 条 · 条件义务](条文补录401.lean#L54) · [25](鄂尔多斯市中小学校幼儿园规划建设条例.lean#L62) · [第 27 条 · 条件义务](条文补录401.lean#L67) |
| [鄂尔多斯市人民代表大会及其常务委员会立法条例](原文/鄂尔多斯市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556) | 74 | [第 6 条 · 义务](行为规范001.lean#L98) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 14 条 · 阶段义务](条文补录501.lean#L54) · [第 29 条 · 过半数](条文补录101.lean#L13) · [第 30 条 · 条件义务](条文补录401.lean#L80) · [第 37 条 · 条件义务](条文补录401.lean#L93) · [43](鄂尔多斯市人民代表大会及其常务委员会立法条例.lean#L13) · [第 49 条 · 过半数](条文补录101.lean#L26) · [第 52 条 · 日数余量](条文补录001.lean#L14) · [第 59 条 · 过半数](条文补录101.lean#L42) · [第 64 条 · 义务](行为规范001.lean#L102) · [第 67 条 · 条件义务](条文补录401.lean#L106) |
| [鄂尔多斯市不可移动文物保护条例](原文/鄂尔多斯市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 13 条 · 分项义务](条文补录301.lean#L36) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 20 条 · 条件义务](条文补录401.lean#L28) · [第 21 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 罚款区间](数值规则.lean#L11) |
| [鄂尔多斯市停车场建设管理条例](原文/鄂尔多斯市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333) | 41 | [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 19 条 · 条件义务](条文补录401.lean#L119) · [第 22 条 · 义务](行为规范001.lean#L109) · [第 23 条 · 期限余量](数值规则.lean#L26) · [第 26 条 · 条件义务](条文补录401.lean#L132) · [第 28 条 · 分项义务](条文补录301.lean#L56) · [第 29 条 · 禁止行为](条文补录001.lean#L28) · [第 30 条 · 禁止](行为规范001.lean#L113) · [第 32 条 · 义务](行为规范001.lean#L117) · [第 33 条 · 义务](行为规范001.lean#L121) · [第 36 条 · 罚款区间](条文补录001.lean#L49) · [第 37 条 · 罚款区间](条文补录001.lean#L62) · [第 38 条 · 罚款区间](条文补录001.lean#L80) · [第 39 条 · 罚款区间](条文补录001.lean#L97) · [第 41 条 · 施行日](条文补录001.lean#L111) |
| [鄂尔多斯市养犬管理条例](原文/鄂尔多斯市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df) | 44 | [第 8 条 · 分项义务](条文补录301.lean#L77) · [第 9 条 · 分项义务](条文补录301.lean#L97) · [第 10 条 · 分项义务](条文补录301.lean#L117) · [第 11 条 · 分项义务](条文补录301.lean#L138) · [第 14 条 · 日数余量](条文补录001.lean#L124) · [第 15 条 · 日数余量](条文补录001.lean#L140) · [第 16 条 · 日数余量](条文补录001.lean#L157) · [第 20 条 · 期限余量](数值规则.lean#L40) · [第 21 条 · 日数余量](条文补录001.lean#L173) · [第 23 条 · 分项义务](条文补录301.lean#L157) · [第 24 条 · 分项义务](条文补录301.lean#L181) · [第 25 条 · 条件义务](条文补录401.lean#L145) · [第 29 条 · 义务](行为规范001.lean#L128) · [第 30 条 · 日数余量](条文补录001.lean#L189) · [第 32 条 · 义务](行为规范001.lean#L132) · [第 35 条 · 罚款区间](条文补录001.lean#L203) · [第 36 条 · 罚款区间](条文补录001.lean#L216) · [第 37 条 · 罚款区间](条文补录001.lean#L229) · [第 38 条 · 罚款区间](条文补录001.lean#L242) · [第 39 条 · 罚款区间](条文补录001.lean#L255) · [第 40 条 · 罚款区间](条文补录001.lean#L269) · [第 41 条 · 罚款区间](条文补录001.lean#L282) · [第 42 条 · 罚款区间](条文补录001.lean#L295) · [第 44 条 · 施行日](条文补录001.lean#L308) |
| [鄂尔多斯市养老服务条例](原文/鄂尔多斯市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7) | 63 | [第 2 条 · 地域和事项](条文补录301.lean#L203) · [第 12 条 · 禁止](行为规范001.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L16) · [第 21 条 · 义务](行为规范001.lean#L20) · [第 25 条 · 义务](行为规范001.lean#L24) · [第 27 条 · 义务](行为规范001.lean#L28) · [第 28 条 · 义务](行为规范001.lean#L32) · [第 29 条 · 义务](行为规范001.lean#L36) · [第 30 条 · 义务](行为规范001.lean#L40) · [第 31 条 · 义务](行为规范001.lean#L44) · [第 38 条 · 义务](行为规范001.lean#L48) · [第 41 条 · 比例下限](条文补录101.lean#L55) · [第 47 条 · 义务](行为规范001.lean#L52) · [第 51 条 · 阶段义务](条文补录501.lean#L80) |
| [鄂尔多斯市农村牧区人居环境治理条例](原文/鄂尔多斯市农村牧区人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3) | 51 | [第 5 条 · 义务](行为规范001.lean#L139) · [第 8 条 · 义务](行为规范001.lean#L143) · [第 13 条 · 义务](行为规范001.lean#L147) · [第 15 条 · 义务](行为规范001.lean#L151) · [第 20 条 · 义务](行为规范001.lean#L155) · [第 21 条 · 分项义务](条文补录301.lean#L220) · [第 23 条 · 义务](行为规范001.lean#L159) · [第 24 条 · 义务](行为规范001.lean#L163) · [第 26 条 · 义务](行为规范001.lean#L167) · [第 27 条 · 义务](行为规范001.lean#L171) · [第 30 条 · 义务](行为规范001.lean#L175) · [第 32 条 · 义务](行为规范001.lean#L179) · [第 35 条 · 义务](行为规范001.lean#L183) · [第 41 条 · 义务](行为规范001.lean#L187) · [第 47 条 · 罚款区间](数值规则.lean#L53) · [第 48 条 · 罚款区间](条文补录001.lean#L321) |
| [鄂尔多斯市危险化学品安全管理条例](原文/鄂尔多斯市危险化学品安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81) | 59 | [第 2 条 · 地域和事项](条文补录301.lean#L240) · [第 17 条 · 义务](行为规范001.lean#L194) · [第 19 条 · 义务](行为规范001.lean#L198) · [第 21 条 · 义务](行为规范001.lean#L202) · [第 22 条 · 义务](行为规范001.lean#L206) · [第 34 条 · 义务](行为规范001.lean#L210) · [第 37 条 · 义务](行为规范001.lean#L214) · [第 38 条 · 义务](行为规范001.lean#L218) · [第 41 条 · 并列义务](条文补录401.lean#L158) · [第 47 条 · 数量下限](条文补录101.lean#L70) · [第 48 条 · 条件义务](条文补录401.lean#L171) · [第 52 条 · 义务](行为规范001.lean#L222) · [第 54 条 · 罚款区间](条文补录001.lean#L337) · [第 55 条 · 罚款区间](数值规则.lean#L66) · [第 56 条 · 罚款区间](条文补录001.lean#L350) · [第 57 条 · 罚款区间](条文补录001.lean#L363) · [第 59 条 · 施行日](条文补录001.lean#L376) |
| [鄂尔多斯市城市园林绿化条例](原文/鄂尔多斯市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6) | 42 | [第 12 条 · 禁止](行为规范001.lean#L229) · [第 15 条 · 比例下限](条文补录101.lean#L89) · [第 20 条 · 义务](行为规范001.lean#L233) · [第 21 条 · 日数余量](条文补录001.lean#L389) · [第 22 条 · 义务](行为规范001.lean#L237) · [第 25 条 · 阶段义务](条文补录501.lean#L93) · [第 28 条 · 提前量](条文补录101.lean#L106) · [第 29 条 · 禁止](行为规范001.lean#L241) · [第 30 条 · 禁止](行为规范001.lean#L245) · [第 31 条 · 禁止行为](条文补录001.lean#L402) · [第 36 条 · 罚款区间](数值规则.lean#L79) · [第 37 条 · 任一情形](条文补录001.lean#L425) |
| [鄂尔多斯市大气污染防治条例](原文/鄂尔多斯市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f) | 61 | [第 2 条 · 地域和事项](条文补录301.lean#L258) · [第 7 条 · 义务](行为规范001.lean#L252) · [第 10 条 · 并列义务](条文补录401.lean#L184) · [第 15 条 · 义务](行为规范001.lean#L256) · [第 17 条 · 数量下限](条文补录101.lean#L120) · [第 30 条 · 义务](行为规范001.lean#L260) · [第 31 条 · 条件义务](条文补录401.lean#L197) · [第 40 条 · 义务](行为规范001.lean#L264) · [第 41 条 · 义务](行为规范001.lean#L268) · [第 45 条 · 义务](行为规范001.lean#L272) · [第 48 条 · 义务](行为规范001.lean#L276) · [第 55 条 · 罚款区间](数值规则.lean#L92) · [第 56 条 · 罚款区间](条文补录001.lean#L445) · [第 57 条 · 罚款区间](条文补录001.lean#L458) · [第 58 条 · 罚款区间](条文补录001.lean#L471) · [第 59 条 · 罚款区间](条文补录001.lean#L484) |
| [鄂尔多斯市天然气开发生态环境保护条例](原文/鄂尔多斯市天然气开发生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L274) · [第 4 条 · 义务](行为规范001.lean#L283) · [第 6 条 · 义务](行为规范001.lean#L287) · [第 8 条 · 条件禁止](条文补录401.lean#L210) · [第 12 条 · 义务](行为规范001.lean#L291) · [第 16 条 · 义务](行为规范001.lean#L295) · [第 19 条 · 任一情形](条文补录001.lean#L497) · [第 20 条 · 义务](行为规范001.lean#L299) · [第 21 条 · 义务](行为规范001.lean#L303) · [第 23 条 · 条件义务](条文补录401.lean#L223) · [第 25 条 · 义务](行为规范001.lean#L307) · [第 26 条 · 条件义务](条文补录401.lean#L236) · [第 28 条 · 义务](行为规范001.lean#L311) |
| [鄂尔多斯市居民住宅区消防安全管理条例](原文/鄂尔多斯市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa) | 38 | [第 6 条 · 并列义务](条文补录401.lean#L249) · [第 9 条 · 分项义务](条文补录301.lean#L291) · [第 14 条 · 义务](行为规范001.lean#L318) · [第 19 条 · 条件义务](条文补录401.lean#L262) · [第 24 条 · 数量下限](条文补录101.lean#L131) · [第 26 条 · 条件义务](条文补录401.lean#L275) · [第 27 条 · 条件禁止](条文补录401.lean#L288) · [第 35 条 · 罚款区间](条文补录001.lean#L515) · [第 36 条 · 罚款区间](数值规则.lean#L105) · [第 38 条 · 施行日](条文补录001.lean#L530) |
| [鄂尔多斯市平安建设条例](原文/鄂尔多斯市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L314) · [第 5 条 · 分项义务](条文补录301.lean#L330) · [第 11 条 · 义务](行为规范001.lean#L325) · [第 14 条 · 义务](行为规范001.lean#L329) · [第 15 条 · 义务](行为规范001.lean#L333) · [第 39 条 · 义务](行为规范001.lean#L337) · [第 48 条 · 施行日](条文补录001.lean#L543) |
| [鄂尔多斯市库布其沙漠毛乌素沙地治理条例](原文/鄂尔多斯市库布其沙漠毛乌素沙地治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L351) · [39](施行日期.lean#L1) |
| [鄂尔多斯市政务服务条例](原文/鄂尔多斯市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0) | 45 | [第 8 条 · 义务](行为规范001.lean#L59) · [第 9 条 · 条件义务](条文补录401.lean#L301) · [第 13 条 · 义务](行为规范001.lean#L63) · [第 15 条 · 义务](行为规范001.lean#L67) · [第 18 条 · 义务](行为规范001.lean#L71) · [第 20 条 · 义务](行为规范001.lean#L75) · [第 22 条 · 义务](行为规范001.lean#L79) · [第 26 条 · 义务](行为规范001.lean#L83) · [第 30 条 · 条件禁止](条文补录401.lean#L314) · [第 34 条 · 义务](行为规范001.lean#L87) · [第 40 条 · 分项义务](条文补录301.lean#L367) · [第 41 条 · 分项义务](条文补录301.lean#L388) · [第 42 条 · 义务](行为规范001.lean#L91) |
| [鄂尔多斯市文明行为促进条例](原文/鄂尔多斯市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L408) · [第 8 条 · 义务](行为规范001.lean#L344) · [第 9 条 · 义务](行为规范001.lean#L348) · [第 27 条 · 义务](行为规范001.lean#L352) · [第 31 条 · 义务](行为规范001.lean#L356) · [第 32 条 · 义务](行为规范001.lean#L360) · [第 40 条 · 罚款区间](数值规则.lean#L121) |
| [鄂尔多斯市智能网联汽车发展促进条例](原文/鄂尔多斯市智能网联汽车发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047) | 53 | [第 4 条 · 义务](行为规范001.lean#L367) · [第 8 条 · 义务](行为规范001.lean#L371) · [第 21 条 · 义务](行为规范001.lean#L375) · [第 26 条 · 数量上限](条文补录101.lean#L143) · [第 43 条 · 条件义务](条文补录401.lean#L327) · [第 53 条 · 施行日](条文补录001.lean#L556) |
| [鄂尔多斯市民营经济促进条例](原文/鄂尔多斯市民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L425) · [第 8 条 · 义务](行为规范001.lean#L382) · [第 15 条 · 义务](行为规范001.lean#L386) · [第 32 条 · 任一情形](条文补录001.lean#L569) · [第 33 条 · 罚款区间](数值规则.lean#L138) |
| [鄂尔多斯市水资源管理条例](原文/鄂尔多斯市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f) | 53 | [第 2 条 · 地域和事项](条文补录301.lean#L441) · [第 10 条 · 义务](行为规范001.lean#L393) · [第 12 条 · 条件禁止](条文补录401.lean#L340) · [第 23 条 · 条件禁止](条文补录401.lean#L353) · [第 29 条 · 条件义务](条文补录401.lean#L366) · [第 34 条 · 条件禁止](条文补录401.lean#L379) · [第 37 条 · 义务](行为规范001.lean#L397) · [第 42 条 · 义务](行为规范001.lean#L401) · [第 44 条 · 义务](行为规范001.lean#L405) · [第 49 条 · 任一情形](条文补录001.lean#L588) · [第 51 条 · 罚款区间](数值规则.lean#L151) · [第 53 条 · 施行日](条文补录001.lean#L608) |
| [鄂尔多斯市海绵城市建设管理条例](原文/鄂尔多斯市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L458) · [第 8 条 · 义务](行为规范001.lean#L412) · [第 9 条 · 阶段义务](条文补录501.lean#L106) · [第 15 条 · 条件禁止](条文补录401.lean#L392) · [第 18 条 · 分项义务](条文补录301.lean#L475) · [第 19 条 · 禁止行为](条文补录001.lean#L621) · [第 24 条 · 义务](行为规范001.lean#L416) · [第 29 条 · 施行日](条文补录001.lean#L639) |
| [鄂尔多斯市生态环境保护条例](原文/鄂尔多斯市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa) | 59 | [第 2 条 · 地域和事项](条文补录301.lean#L494) · [第 5 条 · 义务](行为规范001.lean#L423) · [第 8 条 · 义务](行为规范001.lean#L427) · [第 9 条 · 条件义务](条文补录401.lean#L405) · [第 11 条 · 义务](行为规范001.lean#L431) · [第 13 条 · 义务](行为规范001.lean#L435) · [第 16 条 · 义务](行为规范001.lean#L439) · [第 17 条 · 义务](行为规范001.lean#L443) · [第 18 条 · 义务](行为规范001.lean#L447) · [第 24 条 · 义务](行为规范001.lean#L451) · [第 31 条 · 阶段义务](条文补录501.lean#L119) · [第 33 条 · 义务](行为规范001.lean#L455) · [第 35 条 · 义务](行为规范001.lean#L459) · [第 36 条 · 义务](行为规范001.lean#L463) · [第 37 条 · 义务](行为规范001.lean#L467) · [第 44 条 · 义务](行为规范001.lean#L471) · [第 55 条 · 罚款区间](数值规则.lean#L164) · [第 56 条 · 罚款区间](条文补录001.lean#L652) |
| [鄂尔多斯市电梯安全管理条例](原文/鄂尔多斯市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9) | 53 | [第 2 条 · 地域和事项](条文补录301.lean#L510) · [第 5 条 · 义务](行为规范001.lean#L478) · [第 13 条 · 义务](行为规范001.lean#L482) · [第 15 条 · 阶段义务](条文补录501.lean#L132) · [第 19 条 · 任一情形](条文补录001.lean#L665) · [第 22 条 · 列举情形之一](条文补录301.lean#L527) · [第 23 条 · 期限余量](数值规则.lean#L177) · [第 24 条 · 工作日数余量](条文补录001.lean#L682) · [第 33 条 · 并列义务](条文补录401.lean#L418) · [第 34 条 · 任一情形](条文补录001.lean#L701) · [第 40 条 · 阶段义务](条文补录501.lean#L145) · [第 41 条 · 阶段义务](条文补录501.lean#L158) · [第 43 条 · 罚款区间](条文补录001.lean#L718) · [第 44 条 · 罚款区间](条文补录001.lean#L731) · [第 45 条 · 罚款区间](条文补录001.lean#L744) · [第 46 条 · 罚款区间](条文补录001.lean#L757) · [第 47 条 · 罚款区间](条文补录001.lean#L777) · [第 49 条 · 罚款区间](条文补录001.lean#L793) · [第 51 条 · 罚款区间](条文补录001.lean#L810) |
| [鄂尔多斯市绿色矿山建设管理条例](原文/鄂尔多斯市绿色矿山建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc) | 46 | [第 11 条 · 条件义务](条文补录401.lean#L431) · [第 12 条 · 条件义务](条文补录401.lean#L444) · [第 13 条 · 义务](行为规范001.lean#L489) · [第 14 条 · 义务](行为规范001.lean#L493) · [第 17 条 · 义务](行为规范001.lean#L497) · [第 18 条 · 义务](行为规范001.lean#L501) · [第 19 条 · 义务](行为规范001.lean#L505) · [第 24 条 · 义务](行为规范001.lean#L509) · [第 26 条 · 义务](行为规范001.lean#L513) · [第 28 条 · 义务](行为规范001.lean#L517) · [第 29 条 · 义务](行为规范001.lean#L521) · [第 30 条 · 义务](行为规范001.lean#L525) · [第 31 条 · 义务](行为规范001.lean#L529) · [第 32 条 · 义务](行为规范001.lean#L533) · [第 38 条 · 义务](行为规范001.lean#L537) · [第 40 条 · 义务](行为规范001.lean#L541) · [第 43 条 · 罚款区间](数值规则.lean#L190) |
| [鄂尔多斯市阿尔巴斯绒山羊保护条例](原文/鄂尔多斯市阿尔巴斯绒山羊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L548) · [第 11 条 · 并列义务](条文补录401.lean#L457) · [第 19 条 · 并列义务](条文补录401.lean#L470) · [第 30 条 · 罚款区间](数值规则.lean#L203) · [第 32 条 · 施行日](条文补录001.lean#L826) |
| [鄂尔多斯市集中式饮用水水源保护条例](原文/鄂尔多斯市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L566) · [第 7 条 · 并列义务](条文补录401.lean#L483) · [第 11 条 · 条件义务](条文补录401.lean#L496) · [第 12 条 · 义务](行为规范001.lean#L548) · [第 16 条 · 条件义务](条文补录401.lean#L509) · [第 18 条 · 禁止行为](条文补录001.lean#L839) · [第 19 条 · 分项禁止](条文补录301.lean#L583) · [第 20 条 · 分项禁止](条文补录301.lean#L605) · [第 26 条 · 义务](行为规范001.lean#L552) · [第 28 条 · 分项义务](条文补录301.lean#L626) · [第 29 条 · 分项义务](条文补录301.lean#L648) · [第 30 条 · 分项义务](条文补录301.lean#L669) · [第 31 条 · 义务](行为规范001.lean#L556) · [第 33 条 · 罚款区间](数值规则.lean#L216) |
| [鄂尔多斯市黄河河道管理条例](原文/鄂尔多斯市黄河河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b) | 41 | [第 9 条 · 阶段义务](条文补录501.lean#L171) · [第 10 条 · 条件禁止](条文补录401.lean#L522) · [第 11 条 · 条件禁止](条文补录401.lean#L535) · [第 13 条 · 条件义务](条文补录401.lean#L548) · [第 16 条 · 义务](行为规范001.lean#L563) · [第 17 条 · 分项禁止](条文补录301.lean#L692) · [第 22 条 · 义务](行为规范001.lean#L567) · [第 23 条 · 义务](行为规范001.lean#L571) · [第 24 条 · 数量上限](条文补录101.lean#L154) · [第 25 条 · 分项义务](条文补录301.lean#L715) · [第 32 条 · 条件义务](条文补录401.lean#L561) · [第 38 条 · 罚款区间](数值规则.lean#L229) · [第 39 条 · 罚款区间](条文补录001.lean#L858) |
