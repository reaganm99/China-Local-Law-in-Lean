# 亳州市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **374 条**，0 件条数待核。已开始 8 件，含 7 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [亳州市住宅电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75)

国家库镜像公布日 2025-07-22，施行日 2025-10-01。

> 第九条　住宅电梯维护保养单位应当对其维护保养电梯的安全性能负责，遵守下列规定：
> （一）按照法律法规和电梯安全技术规范规定的相关要求制定住宅电梯维护保养方案，实施住宅电梯维护保养，真实填写维护保养记录；
> （二）进行现场作业时，持证作业人员不得少于一人，并采取必要的安全防护措施；
> （三）发现住宅电梯存在安全隐患且不能当场排除的，应当及时告知电梯使用单位暂停使用电梯，并提出处理建议；发现严重事故隐患的，及时向市场监督管理部门报告；
> （四）制定应急救援预案，应急救援电话保持二十四小时实时有效应答，接到电梯困人报告或者调度指令后，应当立即派出维护保养人员赶赴现场实施救援，除不可抗力外，城市建成区抵达时间不得超过三十分钟，其他区域不得超过一小时；
> （五）法律、法规和安全技术规范规定的其他规定。

[第 9 条 · 维护保养人员到场时限 · 查看 Lean 形式化](亳州市住宅电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) (forceMajeure : Bool) : Option Nat :=
  if forceMajeure then none else
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true false = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true false = some 1800 := by decide
example : deadline false false = some 3600 := by decide
example : deadline true true = none := by decide
```

</details>

### [亳州市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0)

索引公布日 2026-06-05。

> 第三十八条　本条例自2026年10月1日起施行。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [亳州市住宅电梯安全管理条例](原文/亳州市住宅电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75) | 17 | [9](亳州市住宅电梯安全管理条例.lean#L13) |
| [亳州国家历史文化名城保护条例](原文/亳州国家历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L11) |
| [亳州市人民代表大会及其常务委员会立法程序规定](原文/亳州市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c) | 31 | [第 23 条 · 期限余量](数值规则.lean#L24) |
| [亳州市住宅小区物业管理条例](原文/亳州市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0) | 38 | [38](施行日期.lean#L1) |
| [亳州市城市市容和环境卫生管理条例](原文/亳州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4) | 41 | [第 39 条 · 罚款区间](数值规则.lean#L37) |
| [亳州市城市绿化条例](原文/亳州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L50) |
| [亳州市爱国卫生条例](原文/亳州市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee) | 19 | [第 17 条 · 罚款区间](数值规则.lean#L69) |
| [亳州市餐饮业油烟污染防治规定](原文/亳州市餐饮业油烟污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81f461867d4) | 14 | [第 10 条 · 罚款区间](数值规则.lean#L82) |
| [亳州市城市道路交通秩序管理条例](原文/亳州市城市道路交通秩序管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f) | 33 | — |
| [亳州市居家养老服务条例](原文/亳州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c) | 26 | — |
| [亳州市文明行为促进条例](原文/亳州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3) | 27 | — |
| [亳州市旅游促进条例](原文/亳州市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad) | 33 | — |
| [亳州市湿地保护条例](原文/亳州市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791) | 20 | — |
