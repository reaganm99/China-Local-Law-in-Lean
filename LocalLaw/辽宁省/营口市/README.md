# 营口市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **19 件**。其中 17 件合计 **770 条**，2 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [营口市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7)

索引公布日 2026-02-11。

> 第七十六条　本条例自2026年3月1日起施行。

[第 76 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [营口市养老服务促进条例](原文/营口市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7) | 76 | [76](施行日期.lean#L1) |
| [营口市地热水资源管理条例](原文/营口市地热水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33) | 22 | [第 13 条 · 期限余量](数值规则.lean#L11) |
| [营口市城市供水用水管理条例](原文/营口市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d) | 61 | [第 56 条 · 罚款区间](数值规则.lean#L24) |
| [营口市城市供热条例](原文/营口市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f) | 44 | [第 23 条 · 期限余量](数值规则.lean#L39) |
| [营口市城市市容和环境卫生管理条例](原文/营口市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a) | 36 | [第 30 条 · 罚款区间](数值规则.lean#L52) |
| [营口市大气污染防治条例](原文/营口市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4) | 63 | [第 56 条 · 罚款区间](数值规则.lean#L66) |
| [营口市家政服务条例](原文/营口市家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e) | 34 | [第 31 条 · 罚款区间](数值规则.lean#L79) |
| [营口市气象灾害防御条例](原文/营口市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963) | 25 | [第 22 条 · 罚款区间](数值规则.lean#L92) |
| [营口市河流水污染防治条例](原文/营口市河流水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43) | 49 | [第 12 条 · 期限余量](数值规则.lean#L106) |
| [营口市物业管理条例](原文/营口市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc) | 62 | [第 18 条 · 期限余量](数值规则.lean#L121) |
| [营口市辽河老街历史文化街区保护条例](原文/营口市辽河老街历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa) | 40 | [第 38 条 · 罚款区间](数值规则.lean#L135) |
| [营口市人才发展促进条例](原文/营口市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8) | 46 | — |
| [营口市人民代表大会及其常务委员会立法条例](原文/营口市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db) | 83 | — |
| [营口市促进民营经济发展条例](原文/营口市促进民营经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1) | 39 | — |
| [营口市文明行为促进条例](原文/营口市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885) | 42 | — |
| [营口市机动车停车管理条例](原文/营口市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ddcab0cb77f19) | 待核 | — |
| [营口市生活垃圾分类管理条例](原文/营口市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd3f03790d9a) | 待核 | — |
| [营口市非物质文化遗产保护条例](原文/营口市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10) | 20 | — |
| [营口市饮用水水源保护区污染防治条例](原文/营口市饮用水水源保护区污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d) | 28 | — |
