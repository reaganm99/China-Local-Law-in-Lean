# 德宏傣族景颇族自治州地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **319 条**，0 件条数待核。已开始 3 件，含 15 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [德宏傣族景颇族自治州非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0)

国家库镜像公布日 2022-04-02，施行日 2022-05-01。

> 第三十条　自治州、县（市）人民政府应当补助本级非物质文化遗产代表性传承人传承经费每人每年不低于上一级代表性传承人补助经费的50%；对因生活确有困难而无法正常开展传承活动的代表性传承人，适当给予生活补助。
> 非物质文化遗产代表性传承人因年老、疾病等丧失传承能力，难以履行传承义务者，经文化和旅游行政主管部门核实后，继续保留相关待遇。

[第 30 条 · 传承经费补助比例 · 查看 Lean 形式化](德宏傣族景颇族自治州非物质文化遗产保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- reference 为上一级补助金额。不对资格、经费核定方法或生活补助作判断。 -/
def meetsShare (reference paid : Nat) : Prop := reference * 50 ≤ paid * 100

theorem minimum_rounded_up (reference paid : Nat) :
    meetsShare reference paid ↔ (reference * 50 + 99) / 100 ≤ paid := by
  unfold meetsShare
  omega

example : meetsShare 100 50 := by unfold meetsShare; decide
example : ¬ meetsShare 101 50 := by unfold meetsShare; decide
example : meetsShare 101 51 := by unfold meetsShare; decide
```

</details>

### [德宏傣族景颇族自治州法治乡村条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d)

索引公布日 2025-11-29。

> 第三十七条　本条例自2026年1月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [德宏傣族景颇族自治州非物质文化遗产保护条例](原文/德宏傣族景颇族自治州非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0) | 37 | [30](德宏傣族景颇族自治州非物质文化遗产保护条例.lean#L12) |
| [德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例](原文/德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42) | 61 | [第 7 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 24 条 · 过半数](条文补录101.lean#L13) · [第 34 条 · 阶段义务](条文补录501.lean#L28) · [第 35 条 · 条件义务](条文补录401.lean#L15) · [第 42 条 · 过半数](条文补录101.lean#L26) · [第 43 条 · 期限余量](数值规则.lean#L11) · [第 45 条 · 日数余量](条文补录001.lean#L14) · [第 46 条 · 日数余量](条文补录001.lean#L28) · [第 50 条 · 条件义务](条文补录401.lean#L28) · [第 51 条 · 数量下限](条文补录101.lean#L39) · [第 58 条 · 义务](行为规范001.lean#L16) · [第 59 条 · 义务](行为规范001.lean#L20) · [第 60 条 · 义务](行为规范001.lean#L24) |
| [德宏傣族景颇族自治州法治乡村条例](原文/德宏傣族景颇族自治州法治乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d) | 37 | [37](施行日期.lean#L1) |
| [德宏傣族景颇族自治州乡村清洁条例](原文/德宏傣族景颇族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce) | 31 | — |
| [德宏傣族景颇族自治州乡村绿化条例](原文/德宏傣族景颇族自治州乡村绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d) | 24 | — |
| [德宏傣族景颇族自治州养犬管理条例](原文/德宏傣族景颇族自治州养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9) | 24 | — |
| [德宏傣族景颇族自治州城乡网格化服务管理条例](原文/德宏傣族景颇族自治州城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143) | 32 | — |
| [德宏傣族景颇族自治州文明行为促进条例](原文/德宏傣族景颇族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510) | 32 | — |
| [德宏傣族景颇族自治州芒市城中田园保护条例](原文/德宏傣族景颇族自治州芒市城中田园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86) | 22 | — |
| [德宏傣族景颇族自治州野生鸟类保护条例](原文/德宏傣族景颇族自治州野生鸟类保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54) | 19 | — |
