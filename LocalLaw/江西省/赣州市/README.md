# 赣州市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **768 条**，0 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [赣州市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830)

按索引 2017-04-06 公布版本，2017-04-06 施行。

> 第四十三条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在《赣南日报》和赣州人大网站等媒体上向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](赣州市立法条例.lean#L13)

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

### [赣州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791)

索引公布日 2026-08-04。

> 第三十三条　本条例自2026年12月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [赣州市立法条例](原文/赣州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830) | 63 | [43](赣州市立法条例.lean#L13) |
| [赣南客家围屋保护条例](原文/赣南客家围屋保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c) | 45 | [第 11 条 · 期限余量](数值规则.lean#L11) |
| [赣南脐橙保护条例](原文/赣南脐橙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L27) |
| [赣州市养犬管理条例](原文/赣州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791) | 33 | [33](施行日期.lean#L1) |
| [赣州市农村住房建设管理条例](原文/赣州市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235) | 40 | [第 23 条 · 期限余量](数值规则.lean#L40) |
| [赣州市城市机动车停车管理条例](原文/赣州市城市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271) | 20 | [第 17 条 · 罚款区间](数值规则.lean#L54) |
| [赣州市城市管理条例](原文/赣州市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026) | 81 | [第 29 条 · 期限余量](数值规则.lean#L74) |
| [赣州市城市道路车辆通行管理规定](原文/赣州市城市道路车辆通行管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09) | 53 | [第 12 条 · 期限余量](数值规则.lean#L87) |
| [赣州市扬尘污染防治条例](原文/赣州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L106) |
| [赣州市水土保持条例](原文/赣州市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa) | 39 | [第 36 条 · 罚款区间](数值规则.lean#L119) |
| [赣州市燃气管理条例](原文/赣州市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8) | 43 | [第 15 条 · 期限余量](数值规则.lean#L132) |
| [赣州市矛盾纠纷多元化解条例](原文/赣州市矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1) | 48 | [第 39 条 · 期限余量](数值规则.lean#L146) |
| [赣州市饮用水水源保护条例](原文/赣州市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a) | 45 | [第 12 条 · 期限余量](数值规则.lean#L160) |
| [赣州市人民代表大会议事规则](原文/赣州市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e) | 74 | — |
| [赣州市文明行为促进条例](原文/赣州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d) | 45 | — |
| [赣州市献血条例](原文/赣州市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f) | 21 | — |
| [赣州市科技创新促进条例](原文/赣州市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20) | 35 | — |
