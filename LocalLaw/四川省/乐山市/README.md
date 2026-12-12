# 乐山市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **475 条**，0 件条数待核。已开始 13 件，含 156 条规则和 3 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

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
| [乐山市海绵城市建设管理条例](原文/乐山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L156) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 12 条 · 义务](行为规范001.lean#L151) · [第 13 条 · 义务](行为规范001.lean#L155) · [16](乐山市海绵城市建设管理条例.lean#L15) · [第 20 条 · 义务](行为规范001.lean#L159) · [第 22 条 · 罚款区间](条文补录001.lean#L527) · [第 26 条 · 施行日](条文补录001.lean#L540) |
| [乐山大佛世界文化和自然遗产保护条例](原文/乐山大佛世界文化和自然遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e) | 42 | [第 4 条 · 义务](行为规范001.lean#L23) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 19 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 数量下限](条文补录101.lean#L13) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 分项禁止](条文补录301.lean#L14) · [第 30 条 · 义务](行为规范001.lean#L31) · [第 33 条 · 两项禁止](条文补录601.lean#L14) · [第 35 条 · 罚款区间](条文补录001.lean#L14) · [第 36 条 · 罚款区间](条文补录001.lean#L30) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 41 条 · 义务](行为规范001.lean#L35) |
| [乐山市三江岸线保护条例](原文/乐山市三江岸线保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e) | 26 | [第 5 条 · 数量下限](条文补录101.lean#L26) · [第 6 条 · 数量下限](条文补录101.lean#L39) · [第 9 条 · 数量下限](条文补录101.lean#L52) · [第 10 条 · 分项义务](条文补录301.lean#L35) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 19 条 · 禁止行为](条文补录001.lean#L44) · [第 22 条 · 罚款区间](数值规则.lean#L25) · [第 23 条 · 罚款区间](条文补录001.lean#L63) · [第 25 条 · 义务](行为规范001.lean#L42) |
| [乐山市东风堰世界灌溉工程遗产保护条例](原文/乐山市东风堰世界灌溉工程遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79) | 20 | [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 阶段义务](条文补录501.lean#L15) · [第 8 条 · 义务](行为规范001.lean#L49) · [第 10 条 · 义务](行为规范001.lean#L53) · [第 13 条 · 禁止行为](条文补录001.lean#L76) · [第 14 条 · 义务](行为规范001.lean#L57) · [第 15 条 · 义务](行为规范001.lean#L61) · [第 18 条 · 罚款区间](条文补录001.lean#L93) · [20](施行日期.lean#L1) |
| [乐山市中心城区绿心保护条例](原文/乐山市中心城区绿心保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980) | 32 | [第 3 条 · 并列义务](条文补录401.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 9 条 · 并列义务](条文补录401.lean#L54) · [第 13 条 · 义务](行为规范001.lean#L68) · [第 14 条 · 并列义务](条文补录401.lean#L67) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [第 17 条 · 义务](行为规范001.lean#L72) · [第 20 条 · 禁止行为](条文补录001.lean#L106) · [第 23 条 · 罚款区间](条文补录001.lean#L128) · [第 24 条 · 罚款区间](条文补录001.lean#L141) · [第 25 条 · 罚款区间](数值规则.lean#L38) · [第 26 条 · 罚款区间](条文补录001.lean#L155) · [第 27 条 · 罚款区间](条文补录001.lean#L168) |
| [乐山市主城区规划建设管理条例](原文/乐山市主城区规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866) | 28 | [第 4 条 · 义务](行为规范001.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 义务](行为规范001.lean#L83) · [第 14 条 · 分句条件禁止](条文补录601.lean#L40) · [第 15 条 · 任一情形](条文补录001.lean#L183) · [第 19 条 · 义务](行为规范001.lean#L87) · [第 20 条 · 义务](行为规范001.lean#L91) · [第 21 条 · 义务](行为规范001.lean#L95) · [第 23 条 · 义务](行为规范001.lean#L99) · [第 28 条 · 施行日](条文补录001.lean#L201) |
| [乐山市人民代表大会及其常务委员会立法条例](原文/乐山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3) | 64 | [第 4 条 · 义务](行为规范001.lean#L106) · [第 6 条 · 数量下限](条文补录101.lean#L66) · [第 7 条 · 直接负责事项](条文补录801.lean#L56) · [第 15 条 · 列举情形之一](条文补录301.lean#L55) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 20 条 · 条件义务](条文补录401.lean#L119) · [第 28 条 · 过半数](条文补录101.lean#L78) · [第 30 条 · 条件义务](条文补录401.lean#L132) · [第 39 条 · 条件义务](条文补录401.lean#L145) · [第 41 条 · 阶段义务](条文补录501.lean#L41) · [第 43 条 · 数量下限](条文补录101.lean#L91) · [第 48 条 · 过半数](条文补录101.lean#L103) · [第 52 条 · 日数余量](条文补录001.lean#L214) · [第 55 条 · 阶段义务](条文补录501.lean#L54) · [第 56 条 · 期限余量](数值规则.lean#L51) · [第 58 条 · 主体许可行为](条文补录901.lean#L12) · [第 62 条 · 条件义务](条文补录401.lean#L158) · [第 63 条 · 主体许可行为](条文补录901.lean#L25) |
| [乐山市城市管理条例](原文/乐山市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec) | 53 | [第 10 条 · 分句条件义务](条文补录601.lean#L53) · [第 12 条 · 日数余量](条文补录001.lean#L227) · [第 13 条 · 条件义务](条文补录401.lean#L171) · [第 15 条 · 分句条件义务](条文补录601.lean#L66) · [第 16 条 · 禁止行为](条文补录001.lean#L242) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 19 条 · 分项义务](条文补录301.lean#L76) · [第 20 条 · 禁止行为](条文补录001.lean#L260) · [第 23 条 · 数量上限](条文补录101.lean#L116) · [第 27 条 · 禁止行为](条文补录001.lean#L280) · [第 28 条 · 义务](行为规范001.lean#L113) · [第 29 条 · 分项义务](条文补录301.lean#L95) · [第 30 条 · 分项义务](条文补录301.lean#L119) · [第 31 条 · 禁止行为](条文补录001.lean#L298) · [第 42 条 · 罚款区间](条文补录001.lean#L318) · [第 43 条 · 罚款区间](条文补录001.lean#L332) · [第 44 条 · 罚款区间](条文补录001.lean#L346) · [第 45 条 · 罚款区间](条文补录001.lean#L359) · [第 47 条 · 罚款区间](条文补录001.lean#L374) · [第 48 条 · 罚款区间](条文补录001.lean#L389) · [第 49 条 · 罚款区间](条文补录001.lean#L402) · [第 50 条 · 期限余量](数值规则.lean#L65) · [第 52 条 · 义务](行为规范001.lean#L117) |
| [乐山市扬尘污染防治条例](原文/乐山市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b) | 37 | [第 4 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 义务](行为规范001.lean#L124) · [第 9 条 · 义务](行为规范001.lean#L128) · [第 11 条 · 日数余量](条文补录001.lean#L415) · [第 16 条 · 义务](行为规范001.lean#L132) · [第 20 条 · 分句条件义务](条文补录601.lean#L79) · [第 21 条 · 义务](行为规范001.lean#L136) · [第 22 条 · 义务](行为规范001.lean#L140) · [第 24 条 · 主体权利行使](条文补录901.lean#L38) · [第 26 条 · 罚款区间](条文补录001.lean#L431) · [第 27 条 · 罚款区间](条文补录001.lean#L447) · [第 28 条 · 罚款区间](条文补录001.lean#L460) · [第 29 条 · 罚款区间](条文补录001.lean#L473) · [第 30 条 · 罚款区间](条文补录001.lean#L487) · [第 31 条 · 罚款区间](条文补录001.lean#L500) · [第 32 条 · 罚款区间](条文补录001.lean#L514) · [第 33 条 · 罚款区间](数值规则.lean#L80) · [第 36 条 · 义务](行为规范001.lean#L144) |
| [乐山市文明行为促进条例](原文/乐山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L139) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) |
| [乐山市畜禽水产养殖污染防治条例](原文/乐山市畜禽水产养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4) | 24 | [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 15 条 · 义务](行为规范001.lean#L166) · [第 16 条 · 义务](行为规范001.lean#L170) · [第 18 条 · 并列义务](条文补录401.lean#L197) · [第 20 条 · 罚款区间](条文补录001.lean#L553) · [第 21 条 · 罚款区间](条文补录001.lean#L566) · [第 22 条 · 罚款区间](数值规则.lean#L93) |
| [乐山市集中式饮用水水源保护管理条例](原文/乐山市集中式饮用水水源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a) | 37 | [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 9 条 · 条件义务](条文补录401.lean#L210) · [第 13 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 14 条 · 并列义务](条文补录401.lean#L223) · [第 17 条 · 分项禁止](条文补录301.lean#L173) · [第 18 条 · 禁止行为](条文补录001.lean#L579) · [第 27 条 · 直接负责事项](条文补录801.lean#L116) · [第 31 条 · 罚款区间](条文补录001.lean#L598) · [第 32 条 · 罚款区间](条文补录001.lean#L611) · [第 33 条 · 罚款区间](数值规则.lean#L106) · [第 35 条 · 罚款区间](条文补录001.lean#L625) |
| [峨眉山世界文化和自然遗产保护条例](原文/峨眉山世界文化和自然遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c) | 49 | [第 4 条 · 义务](行为规范001.lean#L177) · [第 5 条 · 义务](行为规范001.lean#L181) · [第 13 条 · 义务](行为规范001.lean#L185) · [第 22 条 · 条件义务](条文补录401.lean#L236) · [第 26 条 · 数量下限](条文补录101.lean#L139) · [第 31 条 · 条件义务](条文补录401.lean#L249) · [第 32 条 · 分项禁止](条文补录301.lean#L199) · [第 36 条 · 义务](行为规范001.lean#L189) · [第 37 条 · 义务](行为规范001.lean#L193) · [第 39 条 · 两项禁止](条文补录601.lean#L105) · [第 41 条 · 罚款区间](条文补录001.lean#L638) · [第 42 条 · 罚款区间](条文补录001.lean#L653) · [第 44 条 · 罚款区间](条文补录001.lean#L667) · [第 45 条 · 罚款区间](数值规则.lean#L119) · [第 48 条 · 义务](行为规范001.lean#L197) |
