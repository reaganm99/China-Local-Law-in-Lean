# 襄阳市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **540 条**，0 件条数待核。已开始 15 件，含 14 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [襄阳市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca)

2021年10月21日襄阳市人大常委会通过，2021年11月26日湖北省人大常委会批准，2021年12月20日公布，2022年5月1日施行。

> 第九条　对列入国家、省、市、县级非物质文化遗产代表性项目名录的项目，制定并落实项目保护专项规划，实行分级保护：
> （一）对国家级、省级非物质文化遗产代表性项目实行重点保护，设立专题展示场所或者博物馆，为代表性传承人设立工作室，并对其授徒传艺给予补贴。
> （二）对市级、县级非物质文化遗产代表性项目，设立综合性或专题类展示场馆，为代表性传承人开展传承、展示活动提供便利条件。

[第 9 条 · 全条 · 查看 Lean 形式化](襄阳市非物质文化遗产保护条例.lean#L9)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
namespace LocalLaw.«湖北省».«襄阳市».«非物质文化遗产保护»

/- 输入为已经列入代表性项目名录的项目级别。展示场所、博物馆与场馆
   分别按条文第（一）项和第（二）项的要求表示。 -/
inductive Level where
  | national | provincial | municipal | county

structure Measures where
  formulateAndImplementProjectPlan : Bool
  provideSpecialVenueOrMuseum : Bool
  establishStudio : Bool
  subsidizeApprenticeTraining : Bool
  provideGeneralOrSpecialVenue : Bool
  facilitateTransmissionAndDisplay : Bool

def requiredMeasures : Level → Measures
  | .national | .provincial => ⟨true, true, true, true, false, false⟩
  | .municipal | .county => ⟨true, false, false, false, true, true⟩

theorem protectionByLevel (level : Level) :
    (requiredMeasures level).formulateAndImplementProjectPlan = true ∧
      (match level with
      | .national | .provincial =>
        (requiredMeasures level).provideSpecialVenueOrMuseum = true ∧
        (requiredMeasures level).establishStudio = true ∧
        (requiredMeasures level).subsidizeApprenticeTraining = true
      | .municipal | .county =>
        (requiredMeasures level).provideGeneralOrSpecialVenue = true ∧
        (requiredMeasures level).facilitateTransmissionAndDisplay = true) := by
  cases level <;> decide

example : (requiredMeasures .provincial).establishStudio = true := by decide
example : (requiredMeasures .municipal).establishStudio = false := by decide
example : (requiredMeasures .county).facilitateTransmissionAndDisplay = true := by decide
```

</details>

### [襄阳市长渠世界灌溉工程遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc)

索引公布日 2026-06-11。

> 第三十二条　本条例自2026年10月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [襄阳市非物质文化遗产保护条例](原文/襄阳市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca) | 19 | [9](襄阳市非物质文化遗产保护条例.lean#L9) |
| [襄阳古城保护条例](原文/襄阳古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L11) |
| [襄阳古城墙保护条例](原文/襄阳古城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33) | 24 | [第 20 条 · 罚款区间](数值规则.lean#L26) |
| [襄阳市人民代表大会及其常务委员会立法条例](原文/襄阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd) | 57 | [第 42 条 · 期限余量](数值规则.lean#L39) |
| [襄阳市农村生活垃圾治理条例](原文/襄阳市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe) | 28 | [第 24 条 · 罚款区间](数值规则.lean#L52) |
| [襄阳市古山寨保护条例](原文/襄阳市古山寨保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51) | 25 | [第 22 条 · 罚款区间](数值规则.lean#L65) |
| [襄阳市城市建筑垃圾治理条例](原文/襄阳市城市建筑垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6) | 41 | [第 36 条 · 罚款区间](数值规则.lean#L78) |
| [襄阳市城市生活垃圾治理条例](原文/襄阳市城市生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd) | 43 | [第 38 条 · 罚款区间](数值规则.lean#L93) |
| [襄阳市文明行为促进条例](原文/襄阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7) | 44 | [第 36 条 · 罚款区间](数值规则.lean#L106) |
| [襄阳市汉江流域水环境保护条例](原文/襄阳市汉江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d) | 47 | [第 40 条 · 罚款区间](数值规则.lean#L120) |
| [襄阳市沮漳河流域保护条例](原文/襄阳市沮漳河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5) | 54 | [第 51 条 · 罚款区间](数值规则.lean#L133) |
| [襄阳市海绵城市建设管理条例](原文/襄阳市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L146) |
| [襄阳市电动自行车管理条例](原文/襄阳市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026) | 37 | [第 9 条 · 期限余量](数值规则.lean#L159) |
| [襄阳市长渠世界灌溉工程遗产保护条例](原文/襄阳市长渠世界灌溉工程遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc) | 32 | [32](施行日期.lean#L1) |
| [襄阳市鱼梁洲生态保护条例](原文/襄阳市鱼梁洲生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5) | 19 | [第 16 条 · 罚款区间](数值规则.lean#L179) |
