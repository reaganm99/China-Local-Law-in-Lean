# 遂宁市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **461 条**，0 件条数待核。已开始 11 件，含 41 条规则和 3 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [遂宁市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8)

按索引 2024-08-05 公布版本，2024-08-05 施行。

> 第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](遂宁市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [遂宁市养老机构管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c)

索引公布日 2026-07-31。

> 第二十六条　本条例自2026年10月1日起施行。

[第 26 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [遂宁市人民代表大会及其常务委员会立法条例](原文/遂宁市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8) | 70 | [43](遂宁市人民代表大会及其常务委员会立法条例.lean#L13) · [第 52 条 · 日数余量](条文补录001.lean#L14) |
| [遂宁市养老机构管理条例](原文/遂宁市养老机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c) | 26 | [第 24 条 · 罚款区间](条文补录001.lean#L27) · [26](施行日期.lean#L1) |
| [遂宁市城区农贸市场管理条例](原文/遂宁市城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L11) · [第 30 条 · 罚款区间](条文补录001.lean#L40) |
| [遂宁市城区机动车公共停车场管理条例](原文/遂宁市城区机动车公共停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536) | 24 | [第 15 条 · 期限余量](数值规则.lean#L24) · [第 17 条 · 任一情形](条文补录001.lean#L53) · [第 21 条 · 罚款区间](条文补录001.lean#L69) · [第 22 条 · 罚款区间](条文补录001.lean#L82) · [第 24 条 · 施行日](条文补录001.lean#L96) |
| [遂宁市城市生活垃圾分类管理条例](原文/遂宁市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a) | 40 | [第 36 条 · 罚款区间](条文补录001.lean#L109) · [第 37 条 · 罚款区间](数值规则.lean#L45) · [第 38 条 · 罚款区间](条文补录001.lean#L122) |
| [遂宁市城市管理条例](原文/遂宁市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481) | 77 | [第 16 条 · 禁止行为](条文补录001.lean#L138) · [第 36 条 · 工作日数余量](条文补录001.lean#L155) · [第 39 条 · 禁止行为](条文补录001.lean#L170) · [第 47 条 · 期限余量](数值规则.lean#L58) · [第 55 条 · 禁止行为](条文补录001.lean#L190) · [第 68 条 · 罚款区间](条文补录001.lean#L212) · [第 69 条 · 罚款区间](条文补录001.lean#L225) · [第 70 条 · 罚款区间](条文补录001.lean#L238) · [第 71 条 · 罚款区间](条文补录001.lean#L251) · [第 73 条 · 罚款区间](条文补录001.lean#L264) · [第 74 条 · 罚款区间](条文补录001.lean#L277) |
| [遂宁市文明行为促进条例](原文/遂宁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c) | 39 | [第 34 条 · 罚款区间](条文补录001.lean#L290) · [第 35 条 · 罚款区间](条文补录001.lean#L304) · [第 36 条 · 罚款区间](条文补录001.lean#L319) · [第 37 条 · 罚款区间](数值规则.lean#L74) |
| [遂宁市海绵城市建设管理条例](原文/遂宁市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5) | 37 | [第 29 条 · 罚款区间](数值规则.lean#L87) |
| [遂宁市物业管理条例](原文/遂宁市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f) | 48 | [第 11 条 · 期限余量](数值规则.lean#L103) · [第 12 条 · 工作日数余量](条文补录001.lean#L333) · [第 15 条 · 日数余量](条文补录001.lean#L347) · [第 19 条 · 日数余量](条文补录001.lean#L362) · [第 22 条 · 日数余量](条文补录001.lean#L377) · [第 24 条 · 日数余量](条文补录001.lean#L396) · [第 26 条 · 日数余量](条文补录001.lean#L410) · [第 45 条 · 罚款区间](条文补录001.lean#L425) · [第 46 条 · 罚款区间](条文补录001.lean#L440) · [第 47 条 · 罚款区间](条文补录001.lean#L458) · [第 48 条 · 施行日](条文补录001.lean#L474) |
| [遂宁市观音湖保护条例](原文/遂宁市观音湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2) | 31 | [第 25 条 · 禁止行为](条文补录001.lean#L487) |
| [遂宁市集中式饮用水水源保护条例](原文/遂宁市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L117) · [第 33 条 · 罚款区间](条文补录001.lean#L506) |
