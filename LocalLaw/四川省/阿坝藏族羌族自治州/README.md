# 阿坝藏族羌族自治州地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **6 件**。其中 6 件合计 **269 条**，0 件条数待核。已开始 3 件，含 19 条规则和 2 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [阿坝藏族羌族自治州藏语言文字条例](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834)

国家库索引 2018-08-06 公布，2018-09-01 施行。

> 第十三条　自治州自治条例、单行条例、地方性法规、规章以及重要文告、决议、决定、命令等的发布，应当同时规范使用藏文和国家通用文字。

[第 13 条 · 全条 · 查看 Lean 形式化](阿坝藏族羌族自治州藏语言文字条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 输入为第十三条所列文件在条例适用范围内的一次发布。第二条规定，藏语言文字
的使用、管理在自治州辖区内适用，茂县和民族乡除外。两个输入分别表示此次发布
是否规范使用相应文字。 -/
def meetsArticle13 (standardTibetan standardNationalScript : Bool) : Bool :=
  standardTibetan && standardNationalScript

theorem both_required (standardTibetan standardNationalScript : Bool) :
    meetsArticle13 standardTibetan standardNationalScript = true ↔
      standardTibetan = true ∧ standardNationalScript = true := by
  simp [meetsArticle13]

example : meetsArticle13 true false = false := by decide
example : meetsArticle13 false true = false := by decide
example : meetsArticle13 true true = true := by decide
```

</details>

### [阿坝藏族羌族自治州红色资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0)

索引公布日 2023-04-03。

> 第四十七条　本条例自2023年6月1日起施行。

[第 47 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20230601 day

theorem boundary : ¬ started 20230531 ∧ started 20230601 := by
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
| [阿坝藏族羌族自治州藏语言文字条例](原文/阿坝藏族羌族自治州藏语言文字条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834) | 40 | [第 5 条 · 阶段义务](条文补录501.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 11 条 · 直接负责事项](条文补录801.lean#L11) · [13](阿坝藏族羌族自治州藏语言文字条例.lean#L12) · [第 31 条 · 义务](行为规范001.lean#L23) · [第 34 条 · 阶段义务](条文补录501.lean#L41) |
| [阿坝藏族羌族自治州立法条例](原文/阿坝藏族羌族自治州立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff) | 61 | [第 7 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 条件义务](条文补录401.lean#L28) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 28 条 · 条件义务](条文补录401.lean#L54) · [第 36 条 · 条件义务](条文补录401.lean#L67) · [第 37 条 · 阶段义务](条文补录501.lean#L15) · [第 39 条 · 数量下限](条文补录101.lean#L26) · [第 50 条 · 条件义务](条文补录401.lean#L80) · [第 51 条 · 期限余量](数值规则.lean#L11) · [第 52 条 · 分句条件义务](条文补录601.lean#L14) · [第 53 条 · 任一情形](条文补录001.lean#L14) · [第 61 条 · 施行日](条文补录001.lean#L33) |
| [阿坝藏族羌族自治州红色资源保护传承条例](原文/阿坝藏族羌族自治州红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0) | 47 | [47](施行日期.lean#L1) |
| [阿坝藏族羌族自治州文明行为促进条例](原文/阿坝藏族羌族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3) | 36 | — |
| [阿坝藏族羌族自治州文物保护条例](原文/阿坝藏族羌族自治州文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e) | 33 | — |
| [阿坝藏族羌族自治州森林草原防灭火条例](原文/阿坝藏族羌族自治州森林草原防灭火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526) | 52 | — |
