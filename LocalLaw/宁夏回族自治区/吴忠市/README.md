# 吴忠市地方性法规

[返回宁夏回族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **374 条**，0 件条数待核。已开始 9 件，含 21 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [吴忠市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33)

按索引 2025-08-05 公布版本，2025-08-05 施行。

> 第二十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议初审后将法规草案等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 27 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](吴忠市人民代表大会及其常务委员会立法程序规定.lean#L13)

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

### [吴忠市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85)

索引公布日 2026-05-25。

> 第二十八条　本条例自2026年7月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [吴忠市人民代表大会及其常务委员会立法程序规定](原文/吴忠市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33) | 47 | [27](吴忠市人民代表大会及其常务委员会立法程序规定.lean#L13) |
| [吴忠市停车场条例](原文/吴忠市停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b) | 47 | [第 21 条 · 禁止行为](条文补录001.lean#L14) · [第 22 条 · 日数余量](条文补录001.lean#L32) · [第 41 条 · 罚款区间](条文补录001.lean#L45) · [第 42 条 · 罚款区间](数值规则.lean#L11) · [第 47 条 · 施行日](条文补录001.lean#L58) |
| [吴忠市城乡容貌和环境卫生治理条例](原文/吴忠市城乡容貌和环境卫生治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812) | 56 | [第 26 条 · 禁止行为](条文补录001.lean#L71) · [第 51 条 · 罚款区间](条文补录001.lean#L90) · [第 53 条 · 罚款区间](数值规则.lean#L24) · [第 54 条 · 罚款区间](条文补录001.lean#L103) |
| [吴忠市文明行为促进条例](原文/吴忠市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e) | 49 | [第 43 条 · 罚款区间](条文补录001.lean#L116) · [第 45 条 · 罚款区间](数值规则.lean#L37) · [第 49 条 · 施行日](条文补录001.lean#L129) |
| [吴忠市村庄规划条例](原文/吴忠市村庄规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e) | 64 | [第 26 条 · 任一情形](条文补录001.lean#L142) · [第 38 条 · 日数余量](条文补录001.lean#L161) · [第 39 条 · 日数余量](条文补录001.lean#L178) · [第 40 条 · 期限余量](数值规则.lean#L50) · [第 61 条 · 罚款区间](条文补录001.lean#L193) · [第 64 条 · 施行日](条文补录001.lean#L206) |
| [吴忠市极端天气应对条例](原文/吴忠市极端天气应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175) | 16 | [第 16 条 · 施行日](条文补录001.lean#L219) |
| [吴忠市海绵城市建设管理条例](原文/吴忠市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85) | 28 | [第 24 条 · 罚款区间](条文补录001.lean#L232) · [第 25 条 · 罚款区间](条文补录001.lean#L245) · [28](施行日期.lean#L1) |
| [吴忠市清水河流域协同保护条例](原文/吴忠市清水河流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187) | 25 | [第 25 条 · 施行日](条文补录001.lean#L258) |
| [吴忠市红色文化遗址保护条例](原文/吴忠市红色文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1) | 42 | [第 37 条 · 罚款区间](数值规则.lean#L66) · [第 38 条 · 罚款区间](条文补录001.lean#L271) · [第 39 条 · 罚款区间](条文补录001.lean#L287) · [第 42 条 · 施行日](条文补录001.lean#L304) |
