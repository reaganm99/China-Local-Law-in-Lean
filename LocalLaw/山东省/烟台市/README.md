# 烟台市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **27 件**。其中 26 件合计 **1,023 条**，1 件条数待核。已开始 26 件，含 273 条规则和 17 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [烟台市停车管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38)

2025年8月25日通过，2025年9月26日山东省人大常委会批准。

> 第三十八条　除交通场站停车场、停车楼、机械式立体停车场等场所外，实行政府定价、政府指导价的公共停车场应当给予机动车不少于三十分钟的免费停放时长。鼓励实行市场调节价的公共停车场参照执行。
> 军车以及执行公务的警车、消防车、救护车、工程抢险车、市政服务车等实行免费停放。

[第 38 条 · 第一款第一句 · 查看 Lean 形式化](烟台市停车管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsFreeParkingMinimum (freeSeconds : Nat) (regulatedPricing exemptSite : Bool) : Prop :=
  regulatedPricing = false ∨ exemptSite = true ∨ 1800 ≤ freeSeconds

theorem short_duration_iff_scope_exception (freeSeconds : Nat) (regulatedPricing exemptSite : Bool)
    (belowMinimum : freeSeconds < 1800) :
    meetsFreeParkingMinimum freeSeconds regulatedPricing exemptSite ↔
      regulatedPricing = false ∨ exemptSite = true := by
  simp [meetsFreeParkingMinimum, Nat.not_le_of_gt belowMinimum]

example : meetsFreeParkingMinimum 1800 true false := by unfold meetsFreeParkingMinimum; decide
example : ¬ meetsFreeParkingMinimum 1799 true false := by unfold meetsFreeParkingMinimum; decide
example : meetsFreeParkingMinimum 1799 true true := by unfold meetsFreeParkingMinimum; decide
example : meetsFreeParkingMinimum 1799 false false := by unfold meetsFreeParkingMinimum; decide
```

</details>

### [烟台市养马岛生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4)

索引公布日 2026-07-24，施行日 2026-08-15。

> 第十三条　养马岛的建设应当对土地资源、水资源以及能源状况进行调查评估，依法进行生态环境影响评价。

[第 13 条 · 养马岛建设的调查评估和环境影响评价 · 查看 Lean 形式化](烟台市养马岛生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养马岛建设的调查评估和环境影响评价。建设应调查评估土地资源、水资源和能源状况，并依法进行生态环境影响评价。 -/
def constructionAssessments (land water energy environmentalImpact : Bool) : Bool :=
  land && water && energy && environmentalImpact

theorem construction_requires_all_assessments (land water energy environmentalImpact : Bool) :
    constructionAssessments land water energy environmentalImpact = true →
    land = true ∧ water = true ∧ energy = true ∧ environmentalImpact = true := by
  cases land <;> cases water <;> cases energy <;> cases environmentalImpact <;> decide

example : constructionAssessments true true true true = true := rfl
example : constructionAssessments true true false true = false := rfl
```

</details>

> 第十九条　建设岛内市政管网，污水集中收集，处理达标后排放；禁止在自然保护地、重要渔业水域、海水浴场、生态保护红线区域及其他需要特别保护的区域，新设工业排污口和城镇污水集中处理设施排污口，禁止污水直接排海；法律、行政法规另有规定的除外。

[第 19 条 · 新设工业和城镇污水集中处理设施排污口及污水直接排海禁令 · 查看 Lean 形式化](烟台市养马岛生态环境保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新设工业和城镇污水集中处理设施排污口及污水直接排海禁令。在特别保护区域新设所列排污口，或将污水直接排海，均受禁止，法律、行政法规另有规定的除外。 -/
inductive SewageOutlet where
  | industrial
  | municipalCentralTreatment
  | other

def listedOutlet : SewageOutlet → Bool
  | .industrial => true
  | .municipalCentralTreatment => true
  | .other => false

def isDischargeProhibited (speciallyProtected newlyEstablished : Bool)
    (outlet : SewageOutlet) (directToSea statutoryException : Bool) : Bool :=
  !statutoryException &&
    (directToSea || (speciallyProtected && newlyEstablished && listedOutlet outlet))

theorem direct_sewage_discharge_prohibited (protectedArea newOutlet : Bool)
    (kind : SewageOutlet) :
    isDischargeProhibited protectedArea newOutlet kind true false = true := rfl

example : isDischargeProhibited true true .industrial false false = true := rfl
example : isDischargeProhibited true true .municipalCentralTreatment true true = false := rfl
example : isDischargeProhibited true false .industrial false false = false := rfl
```

</details>

### [烟台市海上交通安全条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955)

索引公布日 2025-11-21。

> 第五十五条　本条例自2026年1月1日起施行。

[第 55 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [烟台市停车管理条例](原文/烟台市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38) | 49 | [第 10 条 · 义务](行为规范001.lean#L56) · [第 11 条 · 义务](行为规范001.lean#L60) · [第 12 条 · 义务](行为规范001.lean#L64) · [第 13 条 · 任一情形](条文补录001.lean#L27) · [第 21 条 · 全部条件](条文补录001.lean#L48) · [第 22 条 · 义务](行为规范001.lean#L68) · [第 23 条 · 义务](行为规范001.lean#L72) · [第 28 条 · 工作日数余量](条文补录001.lean#L69) · [第 29 条 · 分项义务](条文补录301.lean#L14) · [第 34 条 · 义务](行为规范001.lean#L76) · [第 35 条 · 分项义务](条文补录301.lean#L36) · [第 36 条 · 条件义务](条文补录401.lean#L15) · [38](烟台市停车管理条例.lean#L16) · [第 40 条 · 禁止](行为规范001.lean#L80) · [第 42 条 · 义务](行为规范001.lean#L84) · [第 49 条 · 施行日](条文补录001.lean#L89) |
| [烟台市养马岛生态环境保护条例](原文/烟台市养马岛生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4) | 26 | [13](烟台市养马岛生态环境保护条例.lean#L11) · [19](烟台市养马岛生态环境保护条例.lean#L27) |
| [烟台市优化营商环境条例](原文/烟台市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0) | 23 | [第 6 条 · 义务](行为规范001.lean#L33) · [第 8 条 · 义务](行为规范001.lean#L37) · [第 12 条 · 义务](行为规范001.lean#L41) · [第 14 条 · 义务](行为规范001.lean#L45) · [第 18 条 · 义务](行为规范001.lean#L49) · [第 23 条 · 施行日](条文补录001.lean#L14) |
| [烟台市全民阅读促进条例](原文/烟台市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L59) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 46 条 · 两项禁止](条文补录601.lean#L14) · [第 50 条 · 施行日](条文补录001.lean#L102) |
| [烟台市养犬管理条例](原文/烟台市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08) | 32 | [第 5 条 · 并列义务](条文补录401.lean#L28) · [第 6 条 · 义务](行为规范001.lean#L91) · [第 8 条 · 日数余量](条文补录001.lean#L115) · [第 9 条 · 日数余量](条文补录001.lean#L133) · [第 12 条 · 日数余量](条文补录001.lean#L155) · [第 13 条 · 日数余量](条文补录001.lean#L169) · [第 16 条 · 分项义务](条文补录301.lean#L75) · [第 18 条 · 分项义务](条文补录301.lean#L97) · [第 22 条 · 分项义务](条文补录301.lean#L117) · [第 25 条 · 期限余量](数值规则.lean#L11) · [第 26 条 · 任一情形](条文补录001.lean#L182) · [第 27 条 · 罚款区间](条文补录001.lean#L202) · [第 28 条 · 罚款区间](条文补录001.lean#L215) · [第 32 条 · 施行日](条文补录001.lean#L228) |
| [烟台市养老服务条例](原文/烟台市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3) | 62 | [第 2 条 · 地域和事项](条文补录301.lean#L137) · [第 7 条 · 村居委员会职责](条文补录701.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L98) · [第 10 条 · 分句条件义务](条文补录601.lean#L27) · [第 12 条 · 分句条件义务](条文补录601.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L102) · [第 20 条 · 义务](行为规范001.lean#L106) · [第 25 条 · 义务](行为规范001.lean#L110) · [第 27 条 · 义务](行为规范001.lean#L114) · [第 28 条 · 义务](行为规范001.lean#L118) · [第 29 条 · 义务](行为规范001.lean#L122) · [第 32 条 · 分句条件义务](条文补录601.lean#L53) · [第 34 条 · 义务](行为规范001.lean#L126) · [第 35 条 · 义务](行为规范001.lean#L130) · [第 36 条 · 义务](行为规范001.lean#L134) · [第 37 条 · 义务](行为规范001.lean#L138) · [第 41 条 · 并列义务](条文补录401.lean#L41) · [第 43 条 · 义务](行为规范001.lean#L142) · [第 47 条 · 义务](行为规范001.lean#L146) · [第 48 条 · 并列义务](条文补录401.lean#L54) · [第 52 条 · 义务](行为规范001.lean#L150) · [第 53 条 · 义务](行为规范001.lean#L154) · [第 55 条 · 义务](行为规范001.lean#L158) · [第 57 条 · 期限余量](数值规则.lean#L25) · [第 59 条 · 罚款上限](条文补录101.lean#L13) · [第 62 条 · 施行日](条文补录001.lean#L241) |
| [烟台市制定地方性法规条例](原文/烟台市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3) | 68 | [第 12 条 · 义务](行为规范001.lean#L12) · [第 25 条 · 过半数](条文补录101.lean#L24) · [第 27 条 · 条件义务](条文补录401.lean#L67) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 37 条 · 数量下限](条文补录101.lean#L37) · [第 41 条 · 过半数](条文补录101.lean#L48) · [第 65 条 · 过半数](条文补录101.lean#L63) |
| [烟台市城市供水条例](原文/烟台市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L154) · [第 10 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 义务](行为规范001.lean#L165) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 20 条 · 提前量](条文补录101.lean#L77) · [第 21 条 · 义务](行为规范001.lean#L169) · [第 22 条 · 期限余量](数值规则.lean#L39) · [第 23 条 · 条件义务](条文补录401.lean#L80) · [第 24 条 · 义务](行为规范001.lean#L173) · [第 31 条 · 义务](行为规范001.lean#L177) · [第 32 条 · 并列义务](条文补录401.lean#L93) · [第 36 条 · 阶段义务](条文补录501.lean#L41) · [第 37 条 · 提前量](条文补录101.lean#L90) · [第 38 条 · 义务](行为规范001.lean#L181) · [第 39 条 · 罚款区间](条文补录001.lean#L254) · [第 40 条 · 罚款区间](条文补录001.lean#L272) · [第 41 条 · 罚款区间](条文补录001.lean#L292) |
| [烟台市安全生产监督管理条例](原文/烟台市安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223) | 42 | [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 10 条 · 分句条件禁止](条文补录601.lean#L92) · [第 15 条 · 数量下限](条文补录101.lean#L102) · [第 16 条 · 义务](行为规范001.lean#L188) · [第 18 条 · 义务](行为规范001.lean#L192) · [第 20 条 · 禁止](行为规范001.lean#L196) · [第 21 条 · 义务](行为规范001.lean#L200) · [第 25 条 · 义务](行为规范001.lean#L204) · [第 27 条 · 义务](行为规范001.lean#L208) · [第 29 条 · 分项义务](条文补录301.lean#L170) · [第 30 条 · 阶段义务](条文补录501.lean#L54) · [第 31 条 · 阶段义务](条文补录501.lean#L67) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 35 条 · 罚款区间](条文补录001.lean#L305) · [第 36 条 · 罚款区间](条文补录001.lean#L318) · [第 37 条 · 罚款区间](数值规则.lean#L53) · [第 38 条 · 罚款区间](条文补录001.lean#L331) · [第 42 条 · 施行日](条文补录001.lean#L345) |
| [烟台市客运出租汽车管理若干规定](原文/烟台市客运出租汽车管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019153d5e661040e) | 13 | [第 3 条 · 义务](行为规范001.lean#L215) · [第 4 条 · 分项义务](条文补录301.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L219) · [第 7 条 · 义务](行为规范001.lean#L223) · [第 9 条 · 禁止行为](条文补录001.lean#L358) · [第 10 条 · 禁止](行为规范001.lean#L227) · [第 12 条 · 任一情形](条文补录001.lean#L377) |
| [烟台市山体保护条例](原文/烟台市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L212) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 16 条 · 普遍禁止](条文补录701.lean#L66) · [第 17 条 · 分项禁止](条文补录301.lean#L229) · [第 24 条 · 阶段禁止](条文补录501.lean#L80) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 30 条 · 罚款区间](数值规则.lean#L66) · [第 34 条 · 施行日](条文补录001.lean#L393) |
| [烟台市房屋使用安全管理条例](原文/烟台市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5) | 50 | [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 6 条 · 义务](行为规范001.lean#L234) · [第 10 条 · 义务](行为规范001.lean#L238) · [第 12 条 · 条件义务](条文补录401.lean#L106) · [第 13 条 · 阶段义务](条文补录501.lean#L93) · [第 18 条 · 义务](行为规范001.lean#L242) · [第 19 条 · 列举情形之一](条文补录301.lean#L255) · [第 23 条 · 义务](行为规范001.lean#L246) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 27 条 · 义务](行为规范001.lean#L250) · [第 28 条 · 条件义务](条文补录401.lean#L119) · [第 31 条 · 期限余量](数值规则.lean#L79) · [第 39 条 · 义务](行为规范001.lean#L254) · [第 40 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 41 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 44 条 · 罚款区间](条文补录001.lean#L406) · [第 45 条 · 罚款区间](条文补录001.lean#L419) · [第 50 条 · 施行日](条文补录001.lean#L432) |
| [烟台市数字经济促进条例](原文/烟台市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf) | 62 | [第 4 条 · 义务](行为规范001.lean#L261) · [第 8 条 · 义务](行为规范001.lean#L265) · [第 13 条 · 义务](行为规范001.lean#L269) · [第 14 条 · 义务](行为规范001.lean#L273) · [第 16 条 · 义务](行为规范001.lean#L277) · [第 17 条 · 义务](行为规范001.lean#L281) · [第 18 条 · 义务](行为规范001.lean#L285) · [第 20 条 · 义务](行为规范001.lean#L289) · [第 21 条 · 义务](行为规范001.lean#L293) · [第 26 条 · 义务](行为规范001.lean#L297) · [第 34 条 · 义务](行为规范001.lean#L301) · [第 59 条 · 义务](行为规范001.lean#L305) · [第 62 条 · 施行日](条文补录001.lean#L445) |
| [烟台市文明行为促进条例](原文/烟台市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L278) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 12 条 · 义务](行为规范001.lean#L19) · [第 15 条 · 分句条件义务](条文补录601.lean#L157) |
| [烟台市民营经济促进条例](原文/烟台市民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0) | 30 | [第 2 条 · 地域和事项](条文补录301.lean#L294) · [第 8 条 · 义务与禁止](条文补录601.lean#L170) · [第 9 条 · 阶段禁止](条文补录501.lean#L106) · [第 13 条 · 义务](行为规范001.lean#L312) · [第 21 条 · 条件义务](条文补录401.lean#L132) · [第 25 条 · 普遍禁止](条文补录701.lean#L131) · [第 27 条 · 义务](行为规范001.lean#L316) · [第 28 条 · 分句条件义务](条文补录601.lean#L183) · [第 30 条 · 施行日](条文补录001.lean#L458) |
| [烟台市海上交通安全条例](原文/烟台市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955) | 55 | [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 6 条 · 义务](行为规范001.lean#L323) · [第 8 条 · 义务](行为规范001.lean#L327) · [第 11 条 · 义务](行为规范001.lean#L331) · [第 12 条 · 条件义务](条文补录401.lean#L145) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 16 条 · 禁止](行为规范001.lean#L335) · [第 17 条 · 禁止行为](条文补录001.lean#L471) · [第 22 条 · 阶段义务](条文补录501.lean#L119) · [第 26 条 · 义务](行为规范001.lean#L339) · [第 30 条 · 分项义务](条文补录301.lean#L310) · [第 31 条 · 分项义务](条文补录301.lean#L330) · [第 39 条 · 义务](行为规范001.lean#L343) · [第 42 条 · 义务](行为规范001.lean#L347) · [第 45 条 · 任一情形](条文补录001.lean#L488) · [第 46 条 · 普遍禁止](条文补录701.lean#L157) · [第 49 条 · 罚款区间](条文补录001.lean#L506) · [55](施行日期.lean#L1) |
| [烟台市海岸带保护条例](原文/烟台市海岸带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L349) · [第 10 条 · 义务](行为规范001.lean#L354) · [第 15 条 · 义务](行为规范001.lean#L358) · [第 17 条 · 义务](行为规范001.lean#L362) · [第 19 条 · 禁止](行为规范001.lean#L366) · [第 27 条 · 罚款区间](数值规则.lean#L93) · [第 28 条 · 罚款区间](条文补录001.lean#L519) · [第 29 条 · 倍数罚款](条文补录101.lean#L114) · [第 34 条 · 施行日](条文补录001.lean#L534) |
| [烟台市海洋牧场管理条例](原文/烟台市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8) | 25 | [第 2 条 · 地域和事项](条文补录301.lean#L367) · [第 8 条 · 义务](行为规范001.lean#L373) · [第 9 条 · 条件义务](条文补录401.lean#L158) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 13 条 · 分项义务](条文补录301.lean#L385) · [第 14 条 · 分项义务](条文补录301.lean#L406) · [第 16 条 · 义务](行为规范001.lean#L377) · [第 21 条 · 义务](行为规范001.lean#L381) · [第 23 条 · 罚款区间](条文补录001.lean#L547) · [第 24 条 · 罚款区间](数值规则.lean#L108) · [第 25 条 · 施行日](条文补录001.lean#L561) |
| [烟台市海洋生态环境保护条例](原文/烟台市海洋生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea) | 46 | [第 7 条 · 义务](行为规范001.lean#L388) · [第 9 条 · 义务](行为规范001.lean#L392) · [第 14 条 · 普遍禁止](条文补录701.lean#L170) · [第 15 条 · 义务](行为规范001.lean#L396) · [第 16 条 · 普遍禁止](条文补录701.lean#L183) · [第 17 条 · 条件下的义务与禁止](条文补录601.lean#L222) · [第 23 条 · 期限余量](数值规则.lean#L121) · [第 25 条 · 并列义务](条文补录401.lean#L171) · [第 26 条 · 义务](行为规范001.lean#L400) · [第 27 条 · 义务](行为规范001.lean#L404) · [第 29 条 · 义务](行为规范001.lean#L408) · [第 34 条 · 义务](行为规范001.lean#L412) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 38 条 · 并列义务](条文补录401.lean#L184) · [第 39 条 · 条件义务](条文补录401.lean#L197) · [第 41 条 · 义务](行为规范001.lean#L416) |
| [烟台市海绵城市建设管理条例](原文/烟台市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81) | 27 | [第 2 条 · 地域和事项](条文补录301.lean#L426) · [第 8 条 · 义务](行为规范001.lean#L423) · [第 14 条 · 分句条件义务](条文补录601.lean#L248) · [第 17 条 · 并列义务](条文补录401.lean#L210) · [第 18 条 · 期限余量](数值规则.lean#L137) · [第 22 条 · 禁止](行为规范001.lean#L427) · [第 23 条 · 义务](行为规范001.lean#L431) · [第 27 条 · 施行日](条文补录001.lean#L574) |
| [烟台市燃放烟花爆竹管理条例](原文/烟台市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a71d8ac2662) | 19 | [第 2 条 · 地域和事项](条文补录301.lean#L443) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 14 条 · 分句条件义务](条文补录601.lean#L261) · [第 16 条 · 罚款区间](数值规则.lean#L152) |
| [烟台市科技创新促进条例](原文/烟台市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869) | 70 | [第 2 条 · 地域和事项](条文补录301.lean#L459) · [第 6 条 · 义务](行为规范001.lean#L438) · [第 12 条 · 义务](行为规范001.lean#L442) · [第 20 条 · 并列义务](条文补录401.lean#L223) · [第 29 条 · 义务](行为规范001.lean#L446) · [第 30 条 · 义务](行为规范001.lean#L450) · [第 35 条 · 义务](行为规范001.lean#L454) · [第 38 条 · 义务](行为规范001.lean#L458) · [第 46 条 · 义务](行为规范001.lean#L462) · [第 49 条 · 义务](行为规范001.lean#L466) · [第 59 条 · 义务](行为规范001.lean#L470) · [第 65 条 · 义务](行为规范001.lean#L474) · [第 68 条 · 义务](行为规范001.lean#L478) · [第 70 条 · 施行日](条文补录001.lean#L587) |
| [烟台市节约用水条例](原文/烟台市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L475) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 13 条 · 义务与禁止](条文补录601.lean#L274) · [第 14 条 · 义务](行为规范001.lean#L485) · [第 17 条 · 条件下的义务与禁止](条文补录601.lean#L287) · [第 19 条 · 并列义务](条文补录401.lean#L236) · [第 21 条 · 义务](行为规范001.lean#L489) · [第 24 条 · 义务](行为规范001.lean#L493) · [第 25 条 · 分句条件义务](条文补录601.lean#L300) · [第 27 条 · 义务](行为规范001.lean#L497) · [第 28 条 · 义务](行为规范001.lean#L501) · [第 35 条 · 罚款区间](数值规则.lean#L165) · [第 38 条 · 施行日](条文补录001.lean#L600) |
| [烟台市芝罘岛生态环境保护条例](原文/烟台市芝罘岛生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e) | 25 | [第 17 条 · 义务](行为规范001.lean#L26) |
| [烟台市饮用水水源保护条例](原文/烟台市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6) | 26 | [第 6 条 · 义务](行为规范001.lean#L508) · [第 7 条 · 义务](行为规范001.lean#L512) · [第 9 条 · 义务](行为规范001.lean#L516) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 11 条 · 普遍禁止](条文补录701.lean#L235) · [第 13 条 · 分项禁止](条文补录301.lean#L491) · [第 14 条 · 分项禁止](条文补录301.lean#L519) · [第 19 条 · 罚款区间](条文补录001.lean#L613) · [第 20 条 · 罚款区间](条文补录001.lean#L629) · [第 21 条 · 罚款区间](数值规则.lean#L178) · [第 22 条 · 罚款区间](条文补录001.lean#L642) · [第 23 条 · 罚款区间](条文补录001.lean#L655) |
| [烟台葡萄酒产区保护条例](原文/烟台葡萄酒产区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L539) · [第 4 条 · 义务](行为规范001.lean#L523) · [第 5 条 · 义务](行为规范001.lean#L527) · [第 9 条 · 禁止行为](条文补录001.lean#L668) · [第 12 条 · 禁止行为](条文补录001.lean#L685) · [第 13 条 · 数量下限](条文补录101.lean#L130) · [第 15 条 · 义务与禁止](条文补录601.lean#L313) · [第 16 条 · 义务](行为规范001.lean#L531) · [第 17 条 · 义务](行为规范001.lean#L535) · [第 19 条 · 义务](行为规范001.lean#L539) · [第 21 条 · 分项义务](条文补录301.lean#L558) · [第 22 条 · 分项禁止](条文补录301.lean#L578) · [第 28 条 · 施行日](条文补录001.lean#L702) |
| [烟台市森林防火条例](原文/烟台市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3dca0b91) | 待核 | — |
