# 怒江傈僳族自治州地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **5 件**。其中 5 件合计 **192 条**，0 件条数待核。已开始 3 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [怒江傈僳族自治州非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11)

国家库镜像公布日 2020-10-29，施行日 2021-01-01。

> 第三十七条　州、县（市）人民政府要履行非物质文化遗产代表性项目和代表性传承人的保护和管理职责。
> 州人民政府应当补助州级非物质文化遗产代表性项目的代表性传承人传承经费每人每年不低于省级代表性传承人补助经费的60%。对因生活确有困难而无法正常开展传承活动的代表性传承人，适当给予生活补助。
> 县（市）级代表性传承人的传承补助标准由本级人民政府参照执行。
> 非物质文化遗产代表性项目的代表性传承人因年老、疾病等而丧失传承能力，难以履行传承义务者，经文化行政主管部门核实后，重新认定该项目的代表性传承人，原代表性传承人继续保留有关待遇。

[第 37 条 · 传承经费补助比例 · 查看 Lean 形式化](怒江傈僳族自治州非物质文化遗产保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- reference 为省级补助金额。不对资格、经费核定方法或生活补助作判断。 -/
def meetsShare (reference paid : Nat) : Prop := reference * 60 ≤ paid * 100

theorem minimum_rounded_up (reference paid : Nat) :
    meetsShare reference paid ↔ (reference * 60 + 99) / 100 ≤ paid := by
  unfold meetsShare
  omega

example : meetsShare 100 60 := by unfold meetsShare; decide
example : ¬ meetsShare 101 60 := by unfold meetsShare; decide
example : meetsShare 101 61 := by unfold meetsShare; decide
```

</details>

### [怒江傈僳族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15)

索引公布日 2023-12-04。

> 第三十二条　本条例自2024年1月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20240101 day

theorem boundary : ¬ started 20231231 ∧ started 20240101 := by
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
| [怒江傈僳族自治州非物质文化遗产保护条例](原文/怒江傈僳族自治州非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11) | 46 | [37](怒江傈僳族自治州非物质文化遗产保护条例.lean#L12) |
| [怒江傈僳族自治州人民代表大会及其常务委员会立法条例](原文/怒江傈僳族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196606570240e02) | 57 | [第 7 条 · 义务](行为规范001.lean#L12) · [第 22 条 · 过半数](条文补录101.lean#L13) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 过半数](条文补录101.lean#L26) · [第 41 条 · 期限余量](数值规则.lean#L11) · [第 43 条 · 日数余量](条文补录001.lean#L14) · [第 44 条 · 日数余量](条文补录001.lean#L28) · [第 47 条 · 条件义务](条文补录401.lean#L28) · [第 48 条 · 数量下限](条文补录101.lean#L39) · [第 54 条 · 义务](行为规范001.lean#L16) · [第 55 条 · 义务](行为规范001.lean#L20) |
| [怒江傈僳族自治州文明行为促进条例](原文/怒江傈僳族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15) | 32 | [32](施行日期.lean#L1) |
| [怒江傈僳族自治州城乡环境卫生管理条例](原文/怒江傈僳族自治州城乡环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d) | 37 | — |
| [怒江傈僳族自治州怒江美丽公路路域环境管理条例](原文/怒江傈僳族自治州怒江美丽公路路域环境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7) | 20 | — |
