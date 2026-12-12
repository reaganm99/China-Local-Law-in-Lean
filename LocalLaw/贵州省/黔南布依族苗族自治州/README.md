# 黔南布依族苗族自治州地方性法规

[返回贵州省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **8 件**。其中 7 件合计 **266 条**，1 件条数待核。已开始 2 件，含 11 条规则和 2 条施行日。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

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

### [黔南布依族苗族自治州校外托管机构管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1)

索引公布日 2026-10-16。

> 第二十六条　本条例自2026年11月1日起施行。

[第 26 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [黔南布依族苗族自治州立法条例](原文/黔南布依族苗族自治州立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5) | 57 | [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [25](黔南布依族苗族自治州立法条例.lean#L13) · [第 26 条 · 分句条件义务](条文补录601.lean#L14) · [第 27 条 · 条件义务](条文补录401.lean#L41) · [第 31 条 · 过半数](条文补录101.lean#L26) · [第 39 条 · 日数余量](条文补录001.lean#L14) · [第 40 条 · 日数余量](条文补录001.lean#L27) · [第 44 条 · 过半数](条文补录101.lean#L42) · [第 51 条 · 日数余量](条文补录001.lean#L43) · [第 57 条 · 施行日](条文补录001.lean#L56) |
| [黔南布依族苗族自治州校外托管机构管理条例](原文/黔南布依族苗族自治州校外托管机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1) | 26 | [26](施行日期.lean#L1) |
| [黔南布依族苗族自治州500米口径球面射电望远镜电磁波宁静区环境保护条例](原文/黔南布依族苗族自治州500米口径球面射电望远镜电磁波宁静区环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13cf58665771) | 待核 | — |
| [黔南布依族苗族自治州天然林保护条例](原文/黔南布依族苗族自治州天然林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba) | 27 | — |
| [黔南布依族苗族自治州幼儿园规划建设条例](原文/黔南布依族苗族自治州幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55) | 39 | — |
| [黔南布依族苗族自治州樟江流域保护条例](原文/黔南布依族苗族自治州樟江流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b) | 41 | — |
| [黔南布依族苗族自治州水书文化保护条例](原文/黔南布依族苗族自治州水书文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b) | 32 | — |
| [黔南布依族苗族自治州涟江流域保护条例](原文/黔南布依族苗族自治州涟江流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac) | 44 | — |
