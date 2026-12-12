# 固原市地方性法规

[返回宁夏回族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **359 条**，0 件条数待核。已开始 10 件，含 17 条规则和 9 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [固原市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407)

按索引 2017-04-01 公布版本，2017-04-01 施行。

> 第四十条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要，印发给常务委员会会议，作为审议参阅资料。

[第 40 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](固原市人民代表大会及其常务委员会立法程序规定.lean#L13)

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

### [固原古城遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb)

索引公布日 2026-08-03。

> 第二十四条　本条例自2026年10月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [固原市人民代表大会及其常务委员会立法程序规定](原文/固原市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407) | 62 | [40](固原市人民代表大会及其常务委员会立法程序规定.lean#L13) |
| [固原古城遗址保护条例](原文/固原古城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb) | 24 | [第 13 条 · 禁止行为](条文补录001.lean#L14) · [24](施行日期.lean#L1) |
| [固原市北朝隋唐墓地保护条例](原文/固原市北朝隋唐墓地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb) | 31 | [第 28 条 · 罚款区间](条文补录001.lean#L32) · [第 29 条 · 罚款区间](数值规则.lean#L11) · [第 31 条 · 施行日](条文补录001.lean#L45) |
| [固原市城市市容管理条例](原文/固原市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6) | 30 | [第 12 条 · 禁止行为](条文补录001.lean#L58) · [第 19 条 · 禁止行为](条文补录001.lean#L74) · [第 30 条 · 施行日](条文补录001.lean#L90) |
| [固原市文明行为促进条例](原文/固原市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a) | 25 | [第 12 条 · 禁止行为](条文补录001.lean#L103) · [第 13 条 · 禁止行为](条文补录001.lean#L121) · [第 14 条 · 禁止行为](条文补录001.lean#L138) · [第 15 条 · 禁止行为](条文补录001.lean#L155) · [第 19 条 · 罚款区间](数值规则.lean#L24) · [第 20 条 · 罚款区间](条文补录001.lean#L171) · [第 25 条 · 施行日](条文补录001.lean#L184) |
| [固原市河道管理保护条例](原文/固原市河道管理保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa) | 25 | [第 25 条 · 施行日](条文补录001.lean#L197) |
| [固原市清水河流域协同保护条例](原文/固原市清水河流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150) | 25 | [第 25 条 · 施行日](条文补录001.lean#L210) |
| [固原市烟花爆竹燃放管理条例](原文/固原市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652f0a96d02bc) | 17 | [第 13 条 · 罚款区间](条文补录001.lean#L223) · [第 14 条 · 罚款区间](数值规则.lean#L37) · [第 17 条 · 施行日](条文补录001.lean#L236) |
| [固原市移风易俗促进条例](原文/固原市移风易俗促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81) | 22 | [第 22 条 · 施行日](条文补录001.lean#L249) |
| [固原市红色文化遗址保护条例](原文/固原市红色文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L50) · [第 39 条 · 罚款区间](条文补录001.lean#L262) · [第 40 条 · 罚款区间](条文补录001.lean#L279) · [第 42 条 · 施行日](条文补录001.lean#L296) |
| [固原市城市环境卫生管理条例](原文/固原市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc) | 34 | — |
| [固原市须弥山石窟保护条例](原文/固原市须弥山石窟保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6) | 22 | — |
