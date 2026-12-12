# 乐山市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **475 条**，0 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [乐山市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212)

2025年4月28日通过，2025年5月28日四川省人大常委会批准，2025年5月30日公布。

> 第十六条　海绵城市建设内容纳入建设工程竣工验收范围，未经验收或者验收不合格的，不得交付使用。
> 建设单位应当在工程竣工验收合格后，向城市建设档案管理机构移交符合规定的海绵城市建设工程档案资料。

[第 16 条 · 全文 · 查看 Lean 形式化](乐山市海绵城市建设管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Acceptance where
  | pending
  | failed
  | passed
  deriving DecidableEq

def meetsArticleDeliveryCondition (includedInAcceptance : Bool) (result : Acceptance) : Prop :=
  includedInAcceptance = true ∧ result = .passed

def mustTransferArchives (completionAcceptance : Acceptance) : Prop :=
  completionAcceptance = .passed

theorem delivery_requires_inclusion_and_passed_acceptance (includedInAcceptance : Bool)
    (result : Acceptance) (h : meetsArticleDeliveryCondition includedInAcceptance result) :
    includedInAcceptance = true ∧ result = .passed := h

example : meetsArticleDeliveryCondition true .passed := by unfold meetsArticleDeliveryCondition; decide
example : ¬ meetsArticleDeliveryCondition false .passed := by unfold meetsArticleDeliveryCondition; decide
example : ¬ meetsArticleDeliveryCondition true .pending := by unfold meetsArticleDeliveryCondition; decide
example : ¬ meetsArticleDeliveryCondition true .failed := by unfold meetsArticleDeliveryCondition; decide
example : mustTransferArchives .passed := by unfold mustTransferArchives; decide
example : ¬ mustTransferArchives .pending := by unfold mustTransferArchives; decide
```

</details>

### [乐山市东风堰世界灌溉工程遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79)

索引公布日 2026-05-29。

> 第二十条　本条例自2026年8月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260801 day

theorem boundary : ¬ started 20260731 ∧ started 20260801 := by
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
| [乐山市海绵城市建设管理条例](原文/乐山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212) | 26 | [16](乐山市海绵城市建设管理条例.lean#L15) |
| [乐山大佛世界文化和自然遗产保护条例](原文/乐山大佛世界文化和自然遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L11) |
| [乐山市三江岸线保护条例](原文/乐山市三江岸线保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e) | 26 | [第 22 条 · 罚款区间](数值规则.lean#L25) |
| [乐山市东风堰世界灌溉工程遗产保护条例](原文/乐山市东风堰世界灌溉工程遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79) | 20 | [20](施行日期.lean#L1) |
| [乐山市中心城区绿心保护条例](原文/乐山市中心城区绿心保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980) | 32 | [第 25 条 · 罚款区间](数值规则.lean#L38) |
| [乐山市人民代表大会及其常务委员会立法条例](原文/乐山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3) | 64 | [第 56 条 · 期限余量](数值规则.lean#L51) |
| [乐山市城市管理条例](原文/乐山市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec) | 53 | [第 50 条 · 期限余量](数值规则.lean#L65) |
| [乐山市扬尘污染防治条例](原文/乐山市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b) | 37 | [第 33 条 · 罚款区间](数值规则.lean#L80) |
| [乐山市畜禽水产养殖污染防治条例](原文/乐山市畜禽水产养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4) | 24 | [第 22 条 · 罚款区间](数值规则.lean#L93) |
| [乐山市集中式饮用水水源保护管理条例](原文/乐山市集中式饮用水水源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a) | 37 | [第 33 条 · 罚款区间](数值规则.lean#L106) |
| [峨眉山世界文化和自然遗产保护条例](原文/峨眉山世界文化和自然遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c) | 49 | [第 45 条 · 罚款区间](数值规则.lean#L119) |
| [乐山市主城区规划建设管理条例](原文/乐山市主城区规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866) | 28 | — |
| [乐山市文明行为促进条例](原文/乐山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab) | 37 | — |
