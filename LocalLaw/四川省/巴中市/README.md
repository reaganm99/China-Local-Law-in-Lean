# 巴中市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **487 条**，0 件条数待核。已开始 11 件，含 54 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [巴中市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124)

按索引 2025-04-01 公布版本，2025-04-01 施行。

> 第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 49 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](巴中市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [巴中市优化涉企服务若干规定](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402)

索引公布日 2025-10-10。

> 第二十六条　本规定自2025年11月1日起施行。

[第 26 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251101 day

theorem boundary : ¬ started 20251031 ∧ started 20251101 := by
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
| [巴中市人民代表大会及其常务委员会立法条例](原文/巴中市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124) | 71 | [49](巴中市人民代表大会及其常务委员会立法条例.lean#L13) · [第 59 条 · 日数余量](条文补录001.lean#L14) · [第 63 条 · 日数余量](条文补录001.lean#L27) |
| [巴中市乡村清洁条例](原文/巴中市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735) | 41 | [第 39 条 · 罚款区间](数值规则.lean#L11) |
| [巴中市优化涉企服务若干规定](原文/巴中市优化涉企服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402) | 26 | [第 7 条 · 日数余量](条文补录001.lean#L40) · [26](施行日期.lean#L1) |
| [巴中市城乡污水处理条例](原文/巴中市城乡污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797) | 53 | [第 44 条 · 任一情形](条文补录001.lean#L53) · [第 45 条 · 罚款区间](数值规则.lean#L24) · [第 46 条 · 罚款区间](条文补录001.lean#L72) · [第 47 条 · 罚款区间](条文补录001.lean#L85) · [第 48 条 · 罚款区间](条文补录001.lean#L98) · [第 49 条 · 罚款区间](条文补录001.lean#L111) · [第 50 条 · 罚款区间](条文补录001.lean#L124) · [第 51 条 · 罚款区间](条文补录001.lean#L137) · [第 52 条 · 罚款区间](条文补录001.lean#L150) |
| [巴中市城市道路交通秩序管理条例](原文/巴中市城市道路交通秩序管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07) | 61 | [第 30 条 · 禁止行为](条文补录001.lean#L163) · [第 32 条 · 禁止行为](条文补录001.lean#L180) · [第 47 条 · 工作日数余量](条文补录001.lean#L198) · [第 53 条 · 任一情形](条文补录001.lean#L212) · [第 55 条 · 罚款区间](数值规则.lean#L37) |
| [巴中市城市饮用水水源保护条例](原文/巴中市城市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3) | 40 | [第 38 条 · 罚款区间](数值规则.lean#L53) · [第 39 条 · 任一情形](条文补录001.lean#L229) |
| [巴中市扬尘污染防治条例](原文/巴中市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729) | 45 | [第 15 条 · 工作日数余量](条文补录001.lean#L248) · [第 36 条 · 罚款区间](条文补录001.lean#L263) · [第 37 条 · 罚款区间](条文补录001.lean#L277) · [第 38 条 · 罚款区间](条文补录001.lean#L290) · [第 39 条 · 罚款区间](条文补录001.lean#L303) · [第 40 条 · 罚款区间](条文补录001.lean#L321) · [第 41 条 · 罚款区间](数值规则.lean#L66) · [第 42 条 · 罚款区间](条文补录001.lean#L338) · [第 43 条 · 罚款区间](条文补录001.lean#L351) · [第 44 条 · 罚款区间](条文补录001.lean#L364) |
| [巴中市文明行为促进条例](原文/巴中市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8) | 37 | [第 35 条 · 罚款区间](数值规则.lean#L79) |
| [巴中市烟花爆竹燃放管理条例](原文/巴中市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731) | 19 | [第 13 条 · 罚款区间](条文补录001.lean#L379) · [第 14 条 · 罚款区间](数值规则.lean#L97) · [第 15 条 · 罚款区间](条文补录001.lean#L392) |
| [巴中市石窟保护条例](原文/巴中市石窟保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f) | 40 | [第 9 条 · 期限余量](数值规则.lean#L110) · [第 10 条 · 工作日数余量](条文补录001.lean#L406) · [第 16 条 · 禁止行为](条文补录001.lean#L420) · [第 17 条 · 禁止行为](条文补录001.lean#L437) · [第 31 条 · 罚款区间](条文补录001.lean#L460) · [第 32 条 · 罚款区间](条文补录001.lean#L473) · [第 34 条 · 罚款区间](条文补录001.lean#L486) · [第 35 条 · 罚款区间](条文补录001.lean#L499) · [第 36 条 · 罚款区间](条文补录001.lean#L512) · [第 37 条 · 罚款区间](条文补录001.lean#L525) · [第 38 条 · 罚款区间](条文补录001.lean#L538) |
| [巴中市红军文物保护条例](原文/巴中市红军文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62) | 54 | [第 17 条 · 禁止行为](条文补录001.lean#L551) · [第 18 条 · 禁止行为](条文补录001.lean#L567) · [第 29 条 · 日数余量](条文补录001.lean#L588) · [第 49 条 · 罚款区间](条文补录001.lean#L602) · [第 50 条 · 罚款区间](条文补录001.lean#L618) · [第 51 条 · 罚款区间](数值规则.lean#L123) · [第 52 条 · 罚款区间](条文补录001.lean#L634) · [第 53 条 · 任一情形](条文补录001.lean#L647) |
