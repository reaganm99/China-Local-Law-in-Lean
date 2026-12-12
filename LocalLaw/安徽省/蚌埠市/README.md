# 蚌埠市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **21 件**。其中 21 件合计 **728 条**，0 件条数待核。已开始 20 件，含 19 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [蚌埠市电动自行车管理规定](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7)

2023年8月31日通过，2023年9月22日安徽省人大常委会批准，2023年10月9日公布。

> 第十四条　电动自行车集中充电设施经营者收取充电综合服务费应当明码标价。
> 住宅小区内电动自行车集中充电设施用电，执行居民生活合表电价并实行峰谷分时电价；住宅小区以外电动自行车集中充电设施用电，按其所在场所执行相应分类电价。物业服务企业或者其他管理人不得额外向电动自行车集中充电设施经营者加价收取电费。
> 鼓励电动自行车集中充电设施经营者降低充电服务费，或者在充电综合服务费不变的情况下延长充电时间，引导居民使用集中充电设施。鼓励物业服务企业或者其他管理人不向电动自行车集中充电设施经营者收取管理费用或者少收管理费用。

[第 14 条 · 全文 · 查看 Lean 形式化](蚌埠市电动自行车管理规定.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsMandatoryChargingRequirements (inResidentialCommunity chargesServiceFee priceDisclosed
    residentialTariff timeOfUseTariff siteTariff managerAddsElectricityMarkup : Bool) : Prop :=
  (chargesServiceFee = true → priceDisclosed = true) ∧
    (if inResidentialCommunity then residentialTariff = true ∧ timeOfUseTariff = true
     else siteTariff = true) ∧
    managerAddsElectricityMarkup = false

theorem manager_electricity_markup_precludes_compliance (inResidentialCommunity chargesServiceFee
    priceDisclosed residentialTariff timeOfUseTariff siteTariff : Bool) :
    ¬ meetsMandatoryChargingRequirements inResidentialCommunity chargesServiceFee priceDisclosed
      residentialTariff timeOfUseTariff siteTariff true := by
  intro meets
  cases meets.2.2

example : meetsMandatoryChargingRequirements true true true true true false false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements true true true true false false false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : meetsMandatoryChargingRequirements false false false false false true false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements false true false false false true false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements false true true false false true true := by
  unfold meetsMandatoryChargingRequirements
  decide
```

</details>

### [蚌埠市促进智能传感产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d)

索引公布日 2026-01-08。

> 第二十条　本条例自2026年3月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [蚌埠市电动自行车管理规定](原文/蚌埠市电动自行车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7) | 19 | [14](蚌埠市电动自行车管理规定.lean#L16) |
| [蚌埠市人民代表大会及其常务委员会立法程序规定](原文/蚌埠市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413) | 35 | [第 27 条 · 期限余量](数值规则.lean#L11) |
| [蚌埠市优化营商环境条例](原文/蚌埠市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704) | 32 | [第 10 条 · 期限余量](数值规则.lean#L24) |
| [蚌埠市住宅物业管理条例](原文/蚌埠市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e) | 52 | [第 49 条 · 罚款区间](数值规则.lean#L38) |
| [蚌埠市促进智能传感产业发展条例](原文/蚌埠市促进智能传感产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d) | 20 | [20](施行日期.lean#L1) |
| [蚌埠市停车管理条例](原文/蚌埠市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39) | 33 | [第 22 条 · 期限余量](数值规则.lean#L51) |
| [蚌埠市公共资源交易监督管理条例](原文/蚌埠市公共资源交易监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3) | 24 | [第 14 条 · 期限余量](数值规则.lean#L72) |
| [蚌埠市养犬管理条例](原文/蚌埠市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573) | 36 | [第 13 条 · 期限余量](数值规则.lean#L86) |
| [蚌埠市农药包装废弃物回收处置条例](原文/蚌埠市农药包装废弃物回收处置条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44) | 24 | [第 20 条 · 罚款区间](数值规则.lean#L100) |
| [蚌埠市医疗废物管理条例](原文/蚌埠市医疗废物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d) | 27 | [第 23 条 · 罚款区间](数值规则.lean#L113) |
| [蚌埠市城市生活垃圾管理条例](原文/蚌埠市城市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2) | 46 | [第 37 条 · 罚款区间](数值规则.lean#L131) |
| [蚌埠市城市管理执法条例](原文/蚌埠市城市管理执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016) | 32 | [第 21 条 · 期限余量](数值规则.lean#L144) |
| [蚌埠市城市管理条例](原文/蚌埠市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f) | 49 | [第 32 条 · 罚款区间](数值规则.lean#L162) |
| [蚌埠市城镇绿化条例](原文/蚌埠市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713) | 42 | [第 35 条 · 罚款区间](数值规则.lean#L176) |
| [蚌埠市大遗址保护条例](原文/蚌埠市大遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012) | 27 | [第 25 条 · 罚款区间](数值规则.lean#L197) |
| [蚌埠市居家养老服务条例](原文/蚌埠市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2) | 34 | [第 29 条 · 罚款区间](数值规则.lean#L210) |
| [蚌埠市院前医疗急救条例](原文/蚌埠市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe) | 45 | [第 42 条 · 罚款区间](数值规则.lean#L225) |
| [蚌埠市非物质文化遗产条例](原文/蚌埠市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258) | 32 | [第 8 条 · 期限余量](数值规则.lean#L238) |
| [蚌埠市龙子湖景区条例](原文/蚌埠市龙子湖景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d) | 43 | [第 32 条 · 罚款区间](数值规则.lean#L258) |
| [（已记录）蚌埠市电梯安全管理条例](原文/（已记录）蚌埠市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771) | 36 | [第 17 条 · 期限余量](数值规则.lean#L272) |
| [蚌埠市文明行为促进条例](原文/蚌埠市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80) | 40 | — |
