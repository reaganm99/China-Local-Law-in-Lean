# 襄阳市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **540 条**，0 件条数待核。已开始 15 件，含 145 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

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
| [襄阳市非物质文化遗产保护条例](原文/襄阳市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca) | 19 | [9](襄阳市非物质文化遗产保护条例.lean#L9) · [第 11 条 · 义务](行为规范001.lean#L351) · [第 17 条 · 罚款区间](条文补录001.lean#L689) · [第 19 条 · 施行日](条文补录001.lean#L702) |
| [襄阳古城保护条例](原文/襄阳古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3) | 37 | [第 10 条 · 义务](行为规范001.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L16) · [第 16 条 · 义务](行为规范001.lean#L20) · [第 21 条 · 义务](行为规范001.lean#L24) · [第 22 条 · 义务](行为规范001.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L32) · [第 30 条 · 义务](行为规范001.lean#L36) · [第 32 条 · 禁止行为](条文补录001.lean#L14) · [第 34 条 · 罚款区间](数值规则.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L37) |
| [襄阳古城墙保护条例](原文/襄阳古城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33) | 24 | [第 4 条 · 义务](行为规范001.lean#L43) · [第 10 条 · 禁止行为](条文补录001.lean#L50) · [第 13 条 · 义务](行为规范001.lean#L47) · [第 15 条 · 义务](行为规范001.lean#L51) · [第 18 条 · 义务](行为规范001.lean#L55) · [第 19 条 · 罚款区间](条文补录001.lean#L71) · [第 20 条 · 罚款区间](数值规则.lean#L26) · [第 24 条 · 施行日](条文补录001.lean#L90) |
| [襄阳市人民代表大会及其常务委员会立法条例](原文/襄阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd) | 57 | [第 5 条 · 义务](行为规范001.lean#L62) · [第 6 条 · 义务](行为规范001.lean#L66) · [第 21 条 · 过半数](条文补录101.lean#L13) · [第 22 条 · 日数余量](条文补录001.lean#L103) · [第 25 条 · 提前量](条文补录101.lean#L26) · [第 33 条 · 数量下限](条文补录101.lean#L38) · [第 40 条 · 过半数](条文补录101.lean#L51) · [第 42 条 · 期限余量](数值规则.lean#L39) · [第 46 条 · 日数余量](条文补录001.lean#L116) · [第 50 条 · 数量下限](条文补录101.lean#L65) · [第 55 条 · 日数余量](条文补录001.lean#L129) |
| [襄阳市农村生活垃圾治理条例](原文/襄阳市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe) | 28 | [第 6 条 · 义务](行为规范001.lean#L73) · [第 24 条 · 罚款区间](数值规则.lean#L52) · [第 25 条 · 罚款区间](条文补录001.lean#L142) |
| [襄阳市古山寨保护条例](原文/襄阳市古山寨保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51) | 25 | [第 5 条 · 义务](行为规范001.lean#L80) · [第 11 条 · 义务](行为规范001.lean#L84) · [第 17 条 · 禁止行为](条文补录001.lean#L156) · [第 22 条 · 罚款区间](数值规则.lean#L65) · [第 23 条 · 罚款区间](条文补录001.lean#L175) · [第 25 条 · 施行日](条文补录001.lean#L193) |
| [襄阳市城市建筑垃圾治理条例](原文/襄阳市城市建筑垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6) | 41 | [第 11 条 · 义务](行为规范001.lean#L91) · [第 23 条 · 义务](行为规范001.lean#L95) · [第 24 条 · 工作日数余量](条文补录001.lean#L206) · [第 25 条 · 日数余量](条文补录001.lean#L221) · [第 34 条 · 罚款区间](条文补录001.lean#L242) · [第 35 条 · 罚款区间](条文补录001.lean#L256) · [第 36 条 · 罚款区间](数值规则.lean#L78) · [第 37 条 · 任一情形](条文补录001.lean#L273) · [第 38 条 · 罚款区间](条文补录001.lean#L290) |
| [襄阳市城市生活垃圾治理条例](原文/襄阳市城市生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd) | 43 | [第 5 条 · 义务](行为规范001.lean#L102) · [第 9 条 · 义务](行为规范001.lean#L106) · [第 20 条 · 义务](行为规范001.lean#L110) · [第 35 条 · 罚款上限](条文补录101.lean#L79) · [第 36 条 · 罚款区间](条文补录001.lean#L308) · [第 37 条 · 罚款区间](条文补录001.lean#L323) · [第 38 条 · 罚款区间](数值规则.lean#L93) · [第 39 条 · 罚款区间](条文补录001.lean#L336) · [第 40 条 · 罚款区间](条文补录001.lean#L353) |
| [襄阳市文明行为促进条例](原文/襄阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7) | 44 | [第 7 条 · 义务](行为规范001.lean#L117) · [第 15 条 · 义务](行为规范001.lean#L121) · [第 26 条 · 义务](行为规范001.lean#L125) · [第 29 条 · 义务](行为规范001.lean#L129) · [第 36 条 · 罚款区间](数值规则.lean#L106) · [第 38 条 · 罚款区间](条文补录001.lean#L371) · [第 39 条 · 罚款区间](条文补录001.lean#L386) |
| [襄阳市汉江流域水环境保护条例](原文/襄阳市汉江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d) | 47 | [第 14 条 · 义务](行为规范001.lean#L136) · [第 25 条 · 禁止行为](条文补录001.lean#L403) · [第 35 条 · 任一情形](条文补录001.lean#L421) · [第 37 条 · 罚款区间](条文补录001.lean#L437) · [第 38 条 · 罚款区间](条文补录001.lean#L450) · [第 39 条 · 罚款区间](条文补录001.lean#L463) · [第 40 条 · 罚款区间](数值规则.lean#L120) · [第 41 条 · 罚款区间](条文补录001.lean#L476) · [第 42 条 · 罚款区间](条文补录001.lean#L490) · [第 43 条 · 罚款区间](条文补录001.lean#L506) · [第 44 条 · 罚款区间](条文补录001.lean#L523) · [第 45 条 · 罚款区间](条文补录001.lean#L541) · [第 47 条 · 施行日](条文补录001.lean#L555) |
| [襄阳市沮漳河流域保护条例](原文/襄阳市沮漳河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5) | 54 | [第 4 条 · 义务](行为规范001.lean#L143) · [第 7 条 · 义务](行为规范001.lean#L147) · [第 8 条 · 义务](行为规范001.lean#L151) · [第 11 条 · 义务](行为规范001.lean#L155) · [第 12 条 · 义务](行为规范001.lean#L159) · [第 16 条 · 义务](行为规范001.lean#L163) · [第 17 条 · 义务](行为规范001.lean#L167) · [第 18 条 · 义务](行为规范001.lean#L171) · [第 19 条 · 义务](行为规范001.lean#L175) · [第 21 条 · 义务](行为规范001.lean#L179) · [第 24 条 · 义务](行为规范001.lean#L183) · [第 25 条 · 义务](行为规范001.lean#L187) · [第 28 条 · 义务](行为规范001.lean#L191) · [第 29 条 · 义务](行为规范001.lean#L195) · [第 31 条 · 义务](行为规范001.lean#L199) · [第 33 条 · 义务](行为规范001.lean#L203) · [第 35 条 · 义务](行为规范001.lean#L207) · [第 36 条 · 义务](行为规范001.lean#L211) · [第 37 条 · 义务](行为规范001.lean#L215) · [第 40 条 · 义务](行为规范001.lean#L219) · [第 43 条 · 义务](行为规范001.lean#L223) · [第 44 条 · 义务](行为规范001.lean#L227) · [第 46 条 · 义务](行为规范001.lean#L231) · [第 47 条 · 义务](行为规范001.lean#L235) · [第 48 条 · 义务](行为规范001.lean#L239) · [第 50 条 · 罚款区间](条文补录001.lean#L568) · [第 51 条 · 罚款区间](数值规则.lean#L133) · [第 52 条 · 罚款区间](条文补录001.lean#L581) |
| [襄阳市海绵城市建设管理条例](原文/襄阳市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a) | 33 | [第 8 条 · 义务](行为规范001.lean#L246) · [第 10 条 · 义务](行为规范001.lean#L250) · [第 15 条 · 义务](行为规范001.lean#L254) · [第 16 条 · 义务](行为规范001.lean#L258) · [第 18 条 · 义务](行为规范001.lean#L262) · [第 25 条 · 义务](行为规范001.lean#L266) · [第 26 条 · 义务](行为规范001.lean#L270) · [第 30 条 · 罚款区间](数值规则.lean#L146) · [第 31 条 · 罚款区间](条文补录001.lean#L594) · [第 33 条 · 施行日](条文补录001.lean#L607) |
| [襄阳市电动自行车管理条例](原文/襄阳市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026) | 37 | [第 4 条 · 义务](行为规范001.lean#L277) · [第 9 条 · 期限余量](数值规则.lean#L159) · [第 11 条 · 义务](行为规范001.lean#L281) · [第 15 条 · 义务](行为规范001.lean#L285) · [第 19 条 · 年满周岁](条文补录101.lean#L90) · [第 20 条 · 义务](行为规范001.lean#L289) · [第 23 条 · 义务](行为规范001.lean#L293) · [第 25 条 · 义务](行为规范001.lean#L297) · [第 27 条 · 罚款区间](条文补录001.lean#L620) · [第 29 条 · 罚款区间](条文补录001.lean#L633) · [第 37 条 · 施行日](条文补录001.lean#L647) |
| [襄阳市长渠世界灌溉工程遗产保护条例](原文/襄阳市长渠世界灌溉工程遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc) | 32 | [第 4 条 · 义务](行为规范001.lean#L304) · [第 8 条 · 义务](行为规范001.lean#L308) · [第 9 条 · 义务](行为规范001.lean#L312) · [第 13 条 · 义务](行为规范001.lean#L316) · [第 14 条 · 义务](行为规范001.lean#L320) · [第 15 条 · 义务](行为规范001.lean#L324) · [第 17 条 · 义务](行为规范001.lean#L328) · [第 18 条 · 义务](行为规范001.lean#L332) · [第 20 条 · 义务](行为规范001.lean#L336) · [第 21 条 · 义务](行为规范001.lean#L340) · [第 22 条 · 义务](行为规范001.lean#L344) · [第 29 条 · 罚款区间](条文补录001.lean#L660) · [第 30 条 · 罚款区间](条文补录001.lean#L673) · [32](施行日期.lean#L1) |
| [襄阳市鱼梁洲生态保护条例](原文/襄阳市鱼梁洲生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5) | 19 | [第 4 条 · 义务](行为规范001.lean#L358) · [第 6 条 · 义务](行为规范001.lean#L362) · [第 9 条 · 义务](行为规范001.lean#L366) · [第 10 条 · 义务](行为规范001.lean#L370) · [第 11 条 · 义务](行为规范001.lean#L374) · [第 12 条 · 义务](行为规范001.lean#L378) · [第 14 条 · 义务](行为规范001.lean#L382) · [第 15 条 · 义务](行为规范001.lean#L386) · [第 16 条 · 罚款区间](数值规则.lean#L179) |
