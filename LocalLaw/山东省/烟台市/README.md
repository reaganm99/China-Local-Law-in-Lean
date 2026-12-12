# 烟台市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **27 件**。其中 26 件合计 **1,023 条**，1 件条数待核。已开始 22 件，含 45 条规则和 17 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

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
| [烟台市停车管理条例](原文/烟台市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38) | 49 | [第 13 条 · 任一情形](条文补录001.lean#L27) · [第 21 条 · 全部条件](条文补录001.lean#L48) · [第 28 条 · 工作日数余量](条文补录001.lean#L69) · [38](烟台市停车管理条例.lean#L16) · [第 49 条 · 施行日](条文补录001.lean#L89) |
| [烟台市优化营商环境条例](原文/烟台市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0) | 23 | [第 23 条 · 施行日](条文补录001.lean#L14) |
| [烟台市全民阅读促进条例](原文/烟台市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e) | 50 | [第 50 条 · 施行日](条文补录001.lean#L102) |
| [烟台市养犬管理条例](原文/烟台市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08) | 32 | [第 8 条 · 日数余量](条文补录001.lean#L115) · [第 9 条 · 日数余量](条文补录001.lean#L133) · [第 12 条 · 日数余量](条文补录001.lean#L155) · [第 13 条 · 日数余量](条文补录001.lean#L169) · [第 25 条 · 期限余量](数值规则.lean#L11) · [第 26 条 · 任一情形](条文补录001.lean#L182) · [第 27 条 · 罚款区间](条文补录001.lean#L202) · [第 28 条 · 罚款区间](条文补录001.lean#L215) · [第 32 条 · 施行日](条文补录001.lean#L228) |
| [烟台市养老服务条例](原文/烟台市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3) | 62 | [第 57 条 · 期限余量](数值规则.lean#L25) · [第 62 条 · 施行日](条文补录001.lean#L241) |
| [烟台市城市供水条例](原文/烟台市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22) | 44 | [第 22 条 · 期限余量](数值规则.lean#L39) · [第 39 条 · 罚款区间](条文补录001.lean#L254) · [第 40 条 · 罚款区间](条文补录001.lean#L272) · [第 41 条 · 罚款区间](条文补录001.lean#L292) |
| [烟台市安全生产监督管理条例](原文/烟台市安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223) | 42 | [第 35 条 · 罚款区间](条文补录001.lean#L305) · [第 36 条 · 罚款区间](条文补录001.lean#L318) · [第 37 条 · 罚款区间](数值规则.lean#L53) · [第 38 条 · 罚款区间](条文补录001.lean#L331) · [第 42 条 · 施行日](条文补录001.lean#L345) |
| [烟台市客运出租汽车管理若干规定](原文/烟台市客运出租汽车管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019153d5e661040e) | 13 | [第 9 条 · 禁止行为](条文补录001.lean#L358) · [第 12 条 · 任一情形](条文补录001.lean#L377) |
| [烟台市山体保护条例](原文/烟台市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L66) · [第 34 条 · 施行日](条文补录001.lean#L393) |
| [烟台市房屋使用安全管理条例](原文/烟台市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5) | 50 | [第 31 条 · 期限余量](数值规则.lean#L79) · [第 44 条 · 罚款区间](条文补录001.lean#L406) · [第 45 条 · 罚款区间](条文补录001.lean#L419) · [第 50 条 · 施行日](条文补录001.lean#L432) |
| [烟台市数字经济促进条例](原文/烟台市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf) | 62 | [第 62 条 · 施行日](条文补录001.lean#L445) |
| [烟台市民营经济促进条例](原文/烟台市民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0) | 30 | [第 30 条 · 施行日](条文补录001.lean#L458) |
| [烟台市海上交通安全条例](原文/烟台市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955) | 55 | [第 17 条 · 禁止行为](条文补录001.lean#L471) · [第 45 条 · 任一情形](条文补录001.lean#L488) · [第 49 条 · 罚款区间](条文补录001.lean#L506) · [55](施行日期.lean#L1) |
| [烟台市海岸带保护条例](原文/烟台市海岸带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339) | 34 | [第 27 条 · 罚款区间](数值规则.lean#L93) · [第 28 条 · 罚款区间](条文补录001.lean#L519) · [第 34 条 · 施行日](条文补录001.lean#L534) |
| [烟台市海洋牧场管理条例](原文/烟台市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8) | 25 | [第 23 条 · 罚款区间](条文补录001.lean#L547) · [第 24 条 · 罚款区间](数值规则.lean#L108) · [第 25 条 · 施行日](条文补录001.lean#L561) |
| [烟台市海洋生态环境保护条例](原文/烟台市海洋生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea) | 46 | [第 23 条 · 期限余量](数值规则.lean#L121) |
| [烟台市海绵城市建设管理条例](原文/烟台市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81) | 27 | [第 18 条 · 期限余量](数值规则.lean#L137) · [第 27 条 · 施行日](条文补录001.lean#L574) |
| [烟台市燃放烟花爆竹管理条例](原文/烟台市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a71d8ac2662) | 19 | [第 16 条 · 罚款区间](数值规则.lean#L152) |
| [烟台市科技创新促进条例](原文/烟台市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869) | 70 | [第 70 条 · 施行日](条文补录001.lean#L587) |
| [烟台市节约用水条例](原文/烟台市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3) | 38 | [第 35 条 · 罚款区间](数值规则.lean#L165) · [第 38 条 · 施行日](条文补录001.lean#L600) |
| [烟台市饮用水水源保护条例](原文/烟台市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6) | 26 | [第 19 条 · 罚款区间](条文补录001.lean#L613) · [第 20 条 · 罚款区间](条文补录001.lean#L629) · [第 21 条 · 罚款区间](数值规则.lean#L178) · [第 22 条 · 罚款区间](条文补录001.lean#L642) · [第 23 条 · 罚款区间](条文补录001.lean#L655) |
| [烟台葡萄酒产区保护条例](原文/烟台葡萄酒产区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b) | 28 | [第 9 条 · 禁止行为](条文补录001.lean#L668) · [第 12 条 · 禁止行为](条文补录001.lean#L685) · [第 28 条 · 施行日](条文补录001.lean#L702) |
| [烟台市养马岛生态环境保护条例](原文/烟台市养马岛生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4) | 26 | — |
| [烟台市制定地方性法规条例](原文/烟台市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3) | 68 | — |
| [烟台市文明行为促进条例](原文/烟台市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2) | 45 | — |
| [烟台市森林防火条例](原文/烟台市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3dca0b91) | 待核 | — |
| [烟台市芝罘岛生态环境保护条例](原文/烟台市芝罘岛生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e) | 25 | — |
