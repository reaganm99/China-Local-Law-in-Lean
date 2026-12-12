# 锦州市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **324 条**，0 件条数待核。已开始 12 件，含 32 条规则和 2 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [锦州市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306)

2024年第二次修正，2024年10月29日公布，2025年2月1日施行。

> 第十八条　违反本条例第十二条第二项规定，在道路上行驶的电动自行车的驾驶人、乘车人不规范佩戴安全头盔的，由公安机关交通管理部门责令改正，给予教育；拒不改正的，处二十元罚款。
> 违反第十二条第九项规定，在道路上驾驶电动自行车以手持方式使用电话的，由公安机关交通管理部门处三十元罚款。

[第 18 条 · 第一款 · 查看 Lean 形式化](锦州市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对象为电动自行车驾驶人或乘车人。这里只判断第一款的处理分支。 -/
inductive HelmetOutcome where
  | noHelmetMeasure
  | correctionAndEducation
  | fine (yuan : Nat)
  deriving DecidableEq

def helmetOutcome (onRoad properlyWorn refusedCorrection : Bool) : HelmetOutcome :=
  if onRoad && !properlyWorn then
    if refusedCorrection then .fine 20 else .correctionAndEducation
  else
    .noHelmetMeasure

theorem fine_twenty_iff (onRoad properlyWorn refusedCorrection : Bool) :
    helmetOutcome onRoad properlyWorn refusedCorrection = .fine 20 ↔
      onRoad = true ∧ properlyWorn = false ∧ refusedCorrection = true := by
  cases onRoad <;> cases properlyWorn <;> cases refusedCorrection <;> decide

example : helmetOutcome true false false = .correctionAndEducation := by decide
example : helmetOutcome true false true = .fine 20 := by decide
example : helmetOutcome true true false = .noHelmetMeasure := by decide
example : helmetOutcome false false true = .noHelmetMeasure := by decide
```

</details>

### [锦州市森林防火条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda)

索引公布日 2024-12-19。

> 第二十四条　本条例自2025年2月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250201 day

theorem boundary : ¬ started 20250131 ∧ started 20250201 := by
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
| [锦州市电动自行车管理条例](原文/锦州市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306) | 23 | [第 5 条 · 义务](行为规范001.lean#L49) · [第 8 条 · 禁止行为](条文补录001.lean#L57) · [第 15 条 · 罚款区间](条文补录001.lean#L75) · [18](锦州市电动自行车管理条例.lean#L11) |
| [锦州市人民代表大会及其常务委员会立法条例](原文/锦州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7) | 74 | [第 15 条 · 任一情形](条文补录001.lean#L14) · [第 33 条 · 过半数](条文补录101.lean#L13) · [第 49 条 · 数量下限](条文补录101.lean#L26) · [第 53 条 · 过半数](条文补录101.lean#L37) · [第 61 条 · 过半数](条文补录101.lean#L52) |
| [锦州市城市公园管理条例](原文/锦州市城市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9) | 23 | [第 9 条 · 义务](行为规范001.lean#L12) |
| [锦州市城市市容和环境卫生管理条例](原文/锦州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697) | 22 | [第 4 条 · 义务](行为规范001.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L42) · [第 16 条 · 罚款区间](数值规则.lean#L11) |
| [锦州市文明行为促进条例](原文/锦州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db) | 20 | [第 5 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 义务](行为规范001.lean#L23) · [第 11 条 · 义务](行为规范001.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L31) |
| [锦州市森林防火条例](原文/锦州市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda) | 24 | [第 20 条 · 罚款区间](条文补录001.lean#L31) · [第 21 条 · 罚款区间](条文补录001.lean#L44) · [24](施行日期.lean#L1) |
| [锦州市海岸带保护与利用管理条例](原文/锦州市海岸带保护与利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db) | 21 | [第 17 条 · 罚款区间](数值规则.lean#L30) |
| [锦州市生活垃圾分类管理条例](原文/锦州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b) | 15 | [第 13 条 · 罚款区间](数值规则.lean#L44) |
| [锦州市畜禽养殖污染防治条例](原文/锦州市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc) | 21 | [第 18 条 · 罚款区间](数值规则.lean#L57) |
| [锦州市红色资源保护与传承条例](原文/锦州市红色资源保护与传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f) | 31 | [第 10 条 · 数量下限](条文补录101.lean#L67) · [第 15 条 · 期限余量](数值规则.lean#L71) · [第 16 条 · 义务](行为规范001.lean#L56) · [第 31 条 · 施行日](条文补录001.lean#L88) |
| [锦州市违法建设治理规定](原文/锦州市违法建设治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36578a3635a7) | 9 | [第 5 条 · 期限余量](数值规则.lean#L86) |
| [锦州市锦凌水库饮用水水源保护条例](原文/锦州市锦凌水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e) | 21 | [第 4 条 · 义务](行为规范001.lean#L63) · [第 6 条 · 义务](行为规范001.lean#L67) · [第 7 条 · 义务](行为规范001.lean#L71) · [第 11 条 · 义务](行为规范001.lean#L75) · [第 12 条 · 义务](行为规范001.lean#L79) · [第 17 条 · 罚款区间](数值规则.lean#L104) |
| [锦州市大气污染防治条例](原文/锦州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb) | 20 | — |
