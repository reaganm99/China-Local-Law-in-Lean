# 德阳市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **408 条**，0 件条数待核。已开始 11 件，含 29 条规则和 5 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [德阳市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0)

按索引 2025-04-22 公布版本，2025-04-22 施行。

> 第四十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议审议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](德阳市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [德阳市孝文化资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d)

索引公布日 2026-09-28。

> 第二十四条　本条例自2026年12月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [德阳市人民代表大会及其常务委员会立法条例](原文/德阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0) | 70 | [47](德阳市人民代表大会及其常务委员会立法条例.lean#L13) · [第 55 条 · 日数余量](条文补录001.lean#L14) · [第 58 条 · 日数余量](条文补录001.lean#L28) |
| [德阳市优化营商环境条例](原文/德阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b) | 52 | [第 52 条 · 施行日](条文补录001.lean#L43) |
| [德阳市华强沟水库饮用水水源保护条例](原文/德阳市华强沟水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac) | 20 | [第 15 条 · 罚款区间](条文补录001.lean#L56) · [第 16 条 · 罚款区间](条文补录001.lean#L69) · [第 17 条 · 罚款区间](数值规则.lean#L11) · [第 18 条 · 罚款区间](条文补录001.lean#L82) · [第 19 条 · 任一情形](条文补录001.lean#L95) |
| [德阳市城市管理条例](原文/德阳市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257) | 42 | [第 20 条 · 禁止行为](条文补录001.lean#L115) · [第 23 条 · 禁止行为](条文补录001.lean#L133) · [第 27 条 · 工作日数余量](条文补录001.lean#L151) · [第 29 条 · 期限余量](数值规则.lean#L24) · [第 32 条 · 罚款区间](条文补录001.lean#L165) · [第 34 条 · 罚款区间](条文补录001.lean#L178) · [第 35 条 · 罚款区间](条文补录001.lean#L193) · [第 36 条 · 罚款区间](条文补录001.lean#L207) · [第 37 条 · 罚款区间](条文补录001.lean#L222) · [第 39 条 · 罚款区间](条文补录001.lean#L235) |
| [德阳市大气污染防治条例](原文/德阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48) | 48 | [第 44 条 · 罚款区间](数值规则.lean#L38) · [第 45 条 · 罚款区间](条文补录001.lean#L248) · [第 46 条 · 罚款区间](条文补录001.lean#L262) |
| [德阳市孝文化资源保护传承条例](原文/德阳市孝文化资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d) | 24 | [第 22 条 · 罚款区间](条文补录001.lean#L280) · [24](施行日期.lean#L1) |
| [德阳市文明行为促进条例](原文/德阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4) | 44 | [第 43 条 · 任一情形](条文补录001.lean#L295) |
| [德阳市海绵城市建设管理条例](原文/德阳市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5) | 28 | [第 28 条 · 施行日](条文补录001.lean#L313) |
| [德阳市物业管理条例](原文/德阳市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e) | 30 | [第 13 条 · 日数余量](条文补录001.lean#L326) · [第 17 条 · 任一情形](条文补录001.lean#L341) · [第 21 条 · 期限余量](数值规则.lean#L51) · [第 29 条 · 罚款区间](条文补录001.lean#L358) · [第 30 条 · 施行日](条文补录001.lean#L373) |
| [德阳市社区治理条例](原文/德阳市社区治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d) | 22 | [第 22 条 · 施行日](条文补录001.lean#L386) |
| [德阳市绵竹年画保护条例](原文/德阳市绵竹年画保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L66) · [第 26 条 · 任一情形](条文补录001.lean#L399) |
