# 绵阳市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **569 条**，0 件条数待核。已开始 12 件，含 11 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [绵阳市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4)

按索引 2025-04-02 公布版本，2025-04-02 施行。

> 第四十六条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 列入常务委员会会议议程的地方性法规案，常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据实际需要，印发常务委员会会议。

[第 46 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](绵阳市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [绵阳市社区治理促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1)

索引公布日 2026-04-03。

> 第二十八条　本条例自2026年5月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [绵阳市人民代表大会及其常务委员会立法条例](原文/绵阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4) | 65 | [46](绵阳市人民代表大会及其常务委员会立法条例.lean#L13) |
| [绵阳市养犬管理条例](原文/绵阳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80) | 56 | [第 13 条 · 期限余量](数值规则.lean#L11) |
| [绵阳市农村人居环境治理条例](原文/绵阳市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b) | 53 | [第 51 条 · 罚款区间](数值规则.lean#L26) |
| [绵阳市历史建筑和历史文化街区保护条例](原文/绵阳市历史建筑和历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502) | 47 | [第 43 条 · 罚款区间](数值规则.lean#L39) |
| [绵阳市历史文化遗址保护条例](原文/绵阳市历史文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2) | 33 | [第 31 条 · 罚款区间](数值规则.lean#L52) |
| [绵阳市城区停车管理条例](原文/绵阳市城区停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93) | 39 | [第 36 条 · 罚款区间](数值规则.lean#L65) |
| [绵阳市城市市容和环境卫生管理条例](原文/绵阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2) | 70 | [第 45 条 · 罚款区间](数值规则.lean#L78) |
| [绵阳市文明行为促进条例](原文/绵阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc) | 47 | [第 45 条 · 罚款区间](数值规则.lean#L92) |
| [绵阳市水污染防治条例](原文/绵阳市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b) | 51 | [第 48 条 · 罚款区间](数值规则.lean#L105) |
| [绵阳市海绵城市建设管理条例](原文/绵阳市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L118) |
| [绵阳市物业管理条例](原文/绵阳市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79) | 47 | [第 20 条 · 期限余量](数值规则.lean#L131) |
| [绵阳市社区治理促进条例](原文/绵阳市社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1) | 28 | [28](施行日期.lean#L1) |
