# 白银市地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **505 条**，0 件条数待核。已开始 12 件，含 20 条规则和 5 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [白银市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b)

按索引 2024-07-31 公布版本，2024-08-01 施行。

> 第四十三条　列入常务委员会会议议程的法规案，应当在常务委员会第一次审议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](白银市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [白银市黄河文化保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf)

索引公布日 2026-10-14。

> 第五十六条　本条例自2026年12月1日起施行。

[第 56 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [白银市人民代表大会及其常务委员会立法条例](原文/白银市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b) | 60 | [43](白银市人民代表大会及其常务委员会立法条例.lean#L13) |
| [白银市养犬管理条例](原文/白银市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b) | 47 | [第 17 条 · 日数余量](条文补录001.lean#L14) · [第 20 条 · 期限余量](数值规则.lean#L11) · [第 37 条 · 日数余量](条文补录001.lean#L28) · [第 40 条 · 罚款区间](条文补录001.lean#L42) · [第 43 条 · 罚款区间](条文补录001.lean#L63) · [第 44 条 · 任一情形](条文补录001.lean#L78) |
| [白银市农作物秸秆露天禁烧和利用条例](原文/白银市农作物秸秆露天禁烧和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f) | 24 | [第 20 条 · 罚款区间](数值规则.lean#L24) |
| [白银市城市地下综合管廊管理办法](原文/白银市城市地下综合管廊管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4) | 39 | [第 30 条 · 罚款区间](条文补录001.lean#L95) · [第 32 条 · 罚款区间](条文补录001.lean#L108) · [第 33 条 · 罚款区间](数值规则.lean#L37) · [第 34 条 · 罚款区间](条文补录001.lean#L121) |
| [白银市城市管理综合执法条例](原文/白银市城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055) | 45 | [第 31 条 · 期限余量](数值规则.lean#L50) · [第 45 条 · 施行日](条文补录001.lean#L134) |
| [白银市城市绿地管理条例](原文/白银市城市绿地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f) | 35 | [第 24 条 · 禁止行为](条文补录001.lean#L147) · [第 30 条 · 罚款区间](数值规则.lean#L69) · [第 35 条 · 施行日](条文补录001.lean#L165) |
| [白银市城镇再生水利用管理条例](原文/白银市城镇再生水利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79) | 36 | [第 36 条 · 施行日](条文补录001.lean#L178) |
| [白银市民情直通平台诉求办理条例](原文/白银市民情直通平台诉求办理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098) | 33 | [第 23 条 · 任一情形](条文补录001.lean#L191) · [第 33 条 · 施行日](条文补录001.lean#L210) |
| [白银市永泰城址保护条例](原文/白银市永泰城址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc) | 35 | [第 12 条 · 禁止行为](条文补录001.lean#L223) |
| [白银市烟花爆竹燃放管理办法](原文/白银市烟花爆竹燃放管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042667d4a0d9d) | 21 | [第 19 条 · 任一情形](条文补录001.lean#L245) |
| [白银市爱国卫生条例](原文/白银市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0) | 32 | [第 29 条 · 罚款区间](条文补录001.lean#L262) · [第 30 条 · 罚款区间](数值规则.lean#L82) |
| [白银市黄河文化保护条例](原文/白银市黄河文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf) | 56 | [56](施行日期.lean#L1) |
| [白银市祖厉河流域水环境保护条例](原文/白银市祖厉河流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76) | 42 | — |
