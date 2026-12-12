# 南充市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 13 件合计 **581 条**，1 件条数待核。已开始 13 件，含 40 条规则和 9 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [南充市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e)

按索引 2025-04-07 公布版本，2025-04-07 施行。

> 第五十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](南充市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [南充市朱德纪念地保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89)

索引公布日 2026-09-29。

> 第二十六条　本条例自2026年12月1日起施行。

[第 26 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [南充市人民代表大会及其常务委员会立法条例](原文/南充市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e) | 80 | [53](南充市人民代表大会及其常务委员会立法条例.lean#L13) · [第 61 条 · 日数余量](条文补录001.lean#L35) · [第 64 条 · 日数余量](条文补录001.lean#L49) · [第 74 条 · 日数余量](条文补录001.lean#L62) |
| [南充市《四川省嘉陵江流域生态环境保护条例》实施办法](原文/南充市《四川省嘉陵江流域生态环境保护条例》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95) | 33 | [第 24 条 · 禁止行为](条文补录001.lean#L14) · [第 31 条 · 罚款区间](数值规则.lean#L11) |
| [南充市传统地方戏剧保护条例](原文/南充市传统地方戏剧保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc) | 38 | [第 36 条 · 罚款区间](数值规则.lean#L24) · [第 38 条 · 施行日](条文补录001.lean#L75) |
| [南充市城市园林绿化条例](原文/南充市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c) | 38 | [第 22 条 · 工作日数余量](条文补录001.lean#L88) · [第 25 条 · 禁止行为](条文补录001.lean#L102) · [第 28 条 · 罚款区间](条文补录001.lean#L126) · [第 29 条 · 罚款区间](条文补录001.lean#L139) · [第 30 条 · 罚款区间](数值规则.lean#L37) · [第 32 条 · 罚款区间](条文补录001.lean#L152) |
| [南充市城市景观风貌保护条例](原文/南充市城市景观风貌保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd) | 67 | [第 22 条 · 禁止行为](条文补录001.lean#L170) · [第 27 条 · 禁止行为](条文补录001.lean#L188) · [第 36 条 · 禁止行为](条文补录001.lean#L210) · [第 45 条 · 禁止行为](条文补录001.lean#L228) · [第 57 条 · 罚款区间](数值规则.lean#L50) · [第 60 条 · 罚款区间](条文补录001.lean#L246) · [第 61 条 · 罚款区间](条文补录001.lean#L263) · [第 67 条 · 施行日](条文补录001.lean#L276) |
| [南充市城市道路车辆通行管理条例](原文/南充市城市道路车辆通行管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a) | 39 | [第 30 条 · 罚款区间](数值规则.lean#L63) · [第 34 条 · 罚款区间](条文补录001.lean#L289) · [第 39 条 · 施行日](条文补录001.lean#L303) |
| [南充市城镇环境卫生管理条例](原文/南充市城镇环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b) | 52 | [第 14 条 · 禁止行为](条文补录001.lean#L316) · [第 44 条 · 罚款区间](条文补录001.lean#L336) · [第 45 条 · 罚款区间](条文补录001.lean#L350) · [第 46 条 · 罚款区间](条文补录001.lean#L363) · [第 47 条 · 罚款区间](条文补录001.lean#L376) · [第 48 条 · 罚款区间](数值规则.lean#L78) |
| [南充市文明行为促进条例](原文/南充市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03) | 38 | [第 38 条 · 施行日](条文补录001.lean#L389) |
| [南充市朱德纪念地保护条例](原文/南充市朱德纪念地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89) | 26 | [第 19 条 · 禁止行为](条文补录001.lean#L402) · [26](施行日期.lean#L1) |
| [南充市海绵城市建设管理条例](原文/南充市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123) | 38 | [第 21 条 · 期限余量](数值规则.lean#L91) · [第 36 条 · 罚款区间](条文补录001.lean#L421) · [第 38 条 · 施行日](条文补录001.lean#L438) |
| [南充市物业管理条例](原文/南充市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003) | 44 | [第 22 条 · 日数余量](条文补录001.lean#L451) · [第 40 条 · 罚款区间](数值规则.lean#L104) · [第 41 条 · 任一情形](条文补录001.lean#L465) · [第 42 条 · 任一情形](条文补录001.lean#L481) · [第 44 条 · 施行日](条文补录001.lean#L496) |
| [南充市生活垃圾管理条例](原文/南充市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a) | 46 | [第 41 条 · 罚款区间](条文补录001.lean#L509) · [第 42 条 · 罚款区间](数值规则.lean#L119) · [第 43 条 · 罚款区间](条文补录001.lean#L522) · [第 44 条 · 罚款区间](条文补录001.lean#L538) · [第 46 条 · 施行日](条文补录001.lean#L554) |
| [南充市红色资源保护传承条例](原文/南充市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L132) · [第 42 条 · 施行日](条文补录001.lean#L567) |
| [南充市乡村污水处理条例](原文/南充市乡村污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda91ed431dee) | 待核 | — |
