# 中卫市地方性法规

[返回宁夏回族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **7 件**。其中 7 件合计 **275 条**，0 件条数待核。已开始 7 件，含 24 条规则和 5 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [中卫市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06)

按索引 2026-08-06 公布版本，2026-08-06 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议后将法规草案及有关起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](中卫市人民代表大会及其常务委员会立法程序规定.lean#L13)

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

### [中卫市清水河流域协同保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd)

索引公布日 2025-10-09。

> 第二十五条　本条例自2025年11月1日起施行。

[第 25 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [中卫市人民代表大会及其常务委员会立法程序规定](原文/中卫市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06) | 56 | [34](中卫市人民代表大会及其常务委员会立法程序规定.lean#L13) · [第 41 条 · 日数余量](条文补录001.lean#L14) · [第 45 条 · 日数余量](条文补录001.lean#L27) · [第 49 条 · 日数余量](条文补录001.lean#L42) |
| [中卫市停车场管理条例](原文/中卫市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617) | 40 | [第 21 条 · 禁止行为](条文补录001.lean#L56) · [第 22 条 · 日数余量](条文补录001.lean#L73) · [第 37 条 · 罚款区间](数值规则.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L86) · [第 40 条 · 施行日](条文补录001.lean#L99) |
| [中卫市养犬管理条例](原文/中卫市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07) | 34 | [第 12 条 · 期限余量](数值规则.lean#L24) · [第 16 条 · 日数余量](条文补录001.lean#L112) · [第 28 条 · 罚款区间](条文补录001.lean#L127) · [第 29 条 · 罚款区间](条文补录001.lean#L148) · [第 30 条 · 任一情形](条文补录001.lean#L161) · [第 31 条 · 罚款区间](条文补录001.lean#L180) · [第 34 条 · 施行日](条文补录001.lean#L193) |
| [中卫市城乡居民饮用水安全保护条例](原文/中卫市城乡居民饮用水安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7) | 41 | [第 10 条 · 禁止行为](条文补录001.lean#L206) · [第 11 条 · 禁止行为](条文补录001.lean#L226) · [第 12 条 · 禁止行为](条文补录001.lean#L249) · [第 37 条 · 罚款区间](数值规则.lean#L38) · [第 38 条 · 罚款区间](条文补录001.lean#L267) |
| [中卫市文明行为促进条例](原文/中卫市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379) | 47 | [第 40 条 · 罚款区间](条文补录001.lean#L280) · [第 41 条 · 罚款区间](条文补录001.lean#L295) · [第 42 条 · 罚款区间](数值规则.lean#L51) · [第 47 条 · 施行日](条文补录001.lean#L308) |
| [中卫市清水河流域协同保护条例](原文/中卫市清水河流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd) | 25 | [25](施行日期.lean#L1) |
| [中卫市湿地保护条例](原文/中卫市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa) | 32 | [第 23 条 · 禁止行为](条文补录001.lean#L321) · [第 30 条 · 罚款区间](数值规则.lean#L64) · [第 32 条 · 施行日](条文补录001.lean#L341) |
