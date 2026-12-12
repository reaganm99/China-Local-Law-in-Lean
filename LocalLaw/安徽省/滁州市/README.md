# 滁州市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **561 条**，0 件条数待核。已开始 12 件，含 11 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [滁州市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff)

国家库镜像公布日 2024-06-20，施行日 2024-10-01。

> 第二十一条　物业服务人应当在物业管理区域内显著位置公开下列信息：
> （一）物业服务人的营业执照、服务咨询投诉电话，项目负责人基本信息、联系方式；
> （二）物业服务内容和标准，收费项目、标准和方式；
> （三）电梯、消防、二次供水、监控安防等专业设施设备日常维修保养单位的名称、资质、联系方式、维修保养记录和应急处置措施等；
> （四）公共能耗总量、明细及分摊费用情况；
> （五）物业共用部位、共用设施设备、公共车位、共用车库经营所得收益和支出情况；
> （六）专项维修资金使用情况；
> （七）法律、法规规定和物业服务合同约定应当公示的其他信息。
> 前款第一项至第三项应当常年公示并及时更新；第四项至第六项应当每年至少公示一次，公示期不得少于三十天。业主对公示内容有异议的，物业服务人应当予以答复。

[第 21 条 · 年度公示期限 · 查看 Lean 形式化](滁州市住宅小区物业管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 考察适用项目在一个年度中只安排一次公示的情形。none 表示没有公示。 -/
def meetsRequirement (notice : Option Nat) : Bool :=
  match notice with
  | none => false
  | some days => decide (30 ≤ days)

theorem first_sufficient_duration (days : Nat) :
    (meetsRequirement (some days) = false ∧
      meetsRequirement (some (days + 1)) = true) ↔ days + 1 = 30 := by
  simp [meetsRequirement]
  omega

example : meetsRequirement none = false := by decide
example : meetsRequirement (some 29) = false := by decide
example : meetsRequirement (some 30) = true := by decide
```

</details>

### [滁州市高标准农田建设和保护条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc)

索引公布日 2026-01-12。

> 第二十二条　本条例自2026年2月1日起施行。

[第 22 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260201 day

theorem boundary : ¬ started 20260131 ∧ started 20260201 := by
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
| [滁州市住宅小区物业管理条例](原文/滁州市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff) | 41 | [21](滁州市住宅小区物业管理条例.lean#L12) |
| [凤阳明中都城和明皇陵遗址保护条例](原文/凤阳明中都城和明皇陵遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101) | 28 | [第 24 条 · 罚款区间](数值规则.lean#L11) |
| [滁州市人民代表大会及其常务委员会立法程序规定](原文/滁州市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326) | 32 | [第 24 条 · 期限余量](数值规则.lean#L24) |
| [滁州市优化营商环境条例](原文/滁州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842) | 50 | [第 13 条 · 期限余量](数值规则.lean#L37) |
| [滁州市城市绿化条例](原文/滁州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda) | 45 | [第 38 条 · 罚款区间](数值规则.lean#L51) |
| [滁州市市区饮用水水源保护条例](原文/滁州市市区饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L64) |
| [滁州市扬尘污染防治条例](原文/滁州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590) | 39 | [第 34 条 · 罚款区间](数值规则.lean#L77) |
| [滁州市文明行为促进条例](原文/滁州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32) | 33 | [第 28 条 · 罚款区间](数值规则.lean#L90) |
| [滁州市燃放烟花爆竹管理条例](原文/滁州市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473) | 22 | [第 18 条 · 罚款区间](数值规则.lean#L103) |
| [滁州市琅琊山风景名胜区条例](原文/滁州市琅琊山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65) | 41 | [第 35 条 · 罚款区间](数值规则.lean#L116) |
| [滁州市餐厨垃圾管理条例](原文/滁州市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4) | 25 | [第 19 条 · 罚款区间](数值规则.lean#L129) |
| [滁州市高标准农田建设和保护条例](原文/滁州市高标准农田建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc) | 22 | [22](施行日期.lean#L1) |
| [滁州市乡村旅游促进条例](原文/滁州市乡村旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe) | 30 | — |
| [滁州市促进光伏产业高质量发展条例](原文/滁州市促进光伏产业高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7) | 34 | — |
| [滁州市养老服务促进条例](原文/滁州市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f) | 30 | — |
| [滁州市历史文化名城保护条例](原文/滁州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62) | 26 | — |
| [滁州市非物质文化遗产保护条例](原文/滁州市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2) | 33 | — |
