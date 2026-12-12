# 蚌埠市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **21 件**。其中 21 件合计 **728 条**，0 件条数待核。已开始 21 件，含 171 条规则和 8 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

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
| [蚌埠市电动自行车管理规定](原文/蚌埠市电动自行车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7) | 19 | [14](蚌埠市电动自行车管理规定.lean#L16) · [第 19 条 · 施行日](条文补录001.lean#L891) |
| [蚌埠市人民代表大会及其常务委员会立法程序规定](原文/蚌埠市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413) | 35 | [第 16 条 · 过半数](条文补录101.lean#L13) · [第 20 条 · 过半数](条文补录101.lean#L26) · [第 27 条 · 期限余量](数值规则.lean#L11) · [第 28 条 · 日数余量](条文补录001.lean#L14) · [第 32 条 · 过半数](条文补录101.lean#L42) · [第 35 条 · 施行日](条文补录001.lean#L28) |
| [蚌埠市优化营商环境条例](原文/蚌埠市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704) | 32 | [第 3 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 22 条 · 义务](行为规范001.lean#L20) · [第 27 条 · 义务](行为规范001.lean#L24) · [第 32 条 · 施行日](条文补录001.lean#L41) |
| [蚌埠市住宅物业管理条例](原文/蚌埠市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e) | 52 | [第 10 条 · 义务](行为规范001.lean#L31) · [第 17 条 · 数量下限](条文补录101.lean#L55) · [第 20 条 · 数量上限](条文补录101.lean#L76) · [第 22 条 · 数量上限](条文补录101.lean#L88) · [第 23 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 24 条 · 义务](行为规范001.lean#L35) · [第 33 条 · 义务](行为规范001.lean#L39) · [第 48 条 · 罚款上限](条文补录101.lean#L105) · [第 49 条 · 罚款区间](数值规则.lean#L38) · [第 50 条 · 罚款区间](条文补录001.lean#L54) · [第 52 条 · 施行日](条文补录001.lean#L67) |
| [蚌埠市促进智能传感产业发展条例](原文/蚌埠市促进智能传感产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d) | 20 | [第 4 条 · 义务](行为规范001.lean#L46) · [第 15 条 · 义务](行为规范001.lean#L50) · [20](施行日期.lean#L1) |
| [蚌埠市停车管理条例](原文/蚌埠市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39) | 33 | [第 22 条 · 期限余量](数值规则.lean#L51) · [第 23 条 · 罚款区间](条文补录001.lean#L80) · [第 24 条 · 罚款区间](条文补录001.lean#L95) · [第 28 条 · 数量上限](条文补录101.lean#L116) |
| [蚌埠市公共资源交易监督管理条例](原文/蚌埠市公共资源交易监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3) | 24 | [第 8 条 · 禁止行为](条文补录001.lean#L117) · [第 9 条 · 禁止行为](条文补录001.lean#L139) · [第 11 条 · 禁止行为](条文补录001.lean#L157) · [第 14 条 · 期限余量](数值规则.lean#L72) · [第 23 条 · 义务](行为规范001.lean#L57) · [第 24 条 · 施行日](条文补录001.lean#L178) |
| [蚌埠市养犬管理条例](原文/蚌埠市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573) | 36 | [第 9 条 · 工作日数余量](条文补录001.lean#L191) · [第 12 条 · 全部条件](条文补录001.lean#L206) · [第 13 条 · 期限余量](数值规则.lean#L86) · [第 14 条 · 工作日数余量](条文补录001.lean#L223) · [第 15 条 · 任一情形](条文补录001.lean#L240) · [第 20 条 · 禁止行为](条文补录001.lean#L259) · [第 24 条 · 数量下限](条文补录101.lean#L128) · [第 31 条 · 罚款区间](条文补录001.lean#L276) · [第 32 条 · 罚款区间](条文补录001.lean#L297) · [第 33 条 · 任一情形](条文补录001.lean#L315) · [第 35 条 · 日数余量](条文补录001.lean#L332) |
| [蚌埠市农药包装废弃物回收处置条例](原文/蚌埠市农药包装废弃物回收处置条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44) | 24 | [第 10 条 · 义务](行为规范001.lean#L64) · [第 12 条 · 数量上限](条文补录101.lean#L146) · [第 17 条 · 义务](行为规范001.lean#L68) · [第 19 条 · 罚款区间](条文补录001.lean#L345) · [第 20 条 · 罚款区间](数值规则.lean#L100) |
| [蚌埠市医疗废物管理条例](原文/蚌埠市医疗废物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d) | 27 | [第 4 条 · 义务](行为规范001.lean#L75) · [第 6 条 · 义务](行为规范001.lean#L79) · [第 8 条 · 义务](行为规范001.lean#L83) · [第 10 条 · 义务](行为规范001.lean#L87) · [第 13 条 · 义务](行为规范001.lean#L91) · [第 14 条 · 义务](行为规范001.lean#L95) · [第 15 条 · 义务](行为规范001.lean#L99) · [第 17 条 · 义务](行为规范001.lean#L103) · [第 23 条 · 罚款区间](数值规则.lean#L113) · [第 26 条 · 义务](行为规范001.lean#L107) |
| [蚌埠市城市生活垃圾管理条例](原文/蚌埠市城市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2) | 46 | [第 8 条 · 义务](行为规范001.lean#L114) · [第 13 条 · 禁止](行为规范001.lean#L118) · [第 19 条 · 义务](行为规范001.lean#L122) · [第 27 条 · 数量上限](条文补录101.lean#L159) · [第 30 条 · 提前量](条文补录101.lean#L173) · [第 33 条 · 义务](行为规范001.lean#L126) · [第 34 条 · 义务](行为规范001.lean#L130) · [第 35 条 · 义务](行为规范001.lean#L134) · [第 37 条 · 罚款区间](数值规则.lean#L131) · [第 38 条 · 罚款区间](条文补录001.lean#L359) · [第 40 条 · 任一情形](条文补录001.lean#L372) · [第 41 条 · 任一情形](条文补录001.lean#L389) · [第 42 条 · 罚款区间](条文补录001.lean#L406) · [第 43 条 · 任一情形](条文补录001.lean#L419) |
| [蚌埠市城市管理执法条例](原文/蚌埠市城市管理执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016) | 32 | [第 10 条 · 义务](行为规范001.lean#L141) · [第 21 条 · 期限余量](数值规则.lean#L144) · [第 22 条 · 义务](行为规范001.lean#L145) |
| [蚌埠市城市管理条例](原文/蚌埠市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f) | 49 | [第 10 条 · 罚款区间](条文补录001.lean#L436) · [第 11 条 · 罚款区间](条文补录001.lean#L453) · [第 13 条 · 罚款区间](条文补录001.lean#L471) · [第 17 条 · 罚款区间](条文补录001.lean#L486) · [第 20 条 · 罚款区间](条文补录001.lean#L505) · [第 22 条 · 罚款区间](条文补录001.lean#L525) · [第 27 条 · 罚款区间](条文补录001.lean#L544) · [第 28 条 · 罚款区间](条文补录001.lean#L562) · [第 29 条 · 罚款区间](条文补录001.lean#L577) · [第 30 条 · 罚款区间](条文补录001.lean#L592) · [第 31 条 · 罚款区间](条文补录001.lean#L606) · [第 32 条 · 罚款区间](数值规则.lean#L162) · [第 35 条 · 罚款区间](条文补录001.lean#L621) · [第 36 条 · 罚款区间](条文补录001.lean#L637) · [第 37 条 · 罚款区间](条文补录001.lean#L655) · [第 46 条 · 义务](行为规范001.lean#L152) · [第 47 条 · 任一情形](条文补录001.lean#L672) |
| [蚌埠市城镇绿化条例](原文/蚌埠市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713) | 42 | [第 12 条 · 义务](行为规范001.lean#L159) · [第 13 条 · 数量下限](条文补录101.lean#L185) · [第 15 条 · 比例下限](条文补录101.lean#L203) · [第 16 条 · 数量上限](条文补录101.lean#L218) · [第 19 条 · 比例下限](条文补录101.lean#L234) · [第 22 条 · 工作日数余量](条文补录001.lean#L691) · [第 26 条 · 禁止](行为规范001.lean#L163) · [第 28 条 · 禁止](行为规范001.lean#L167) · [第 30 条 · 义务](行为规范001.lean#L171) · [第 31 条 · 禁止行为](条文补录001.lean#L705) · [第 35 条 · 罚款区间](数值规则.lean#L176) · [第 41 条 · 义务](行为规范001.lean#L175) |
| [蚌埠市大遗址保护条例](原文/蚌埠市大遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012) | 27 | [第 11 条 · 日数余量](条文补录001.lean#L726) · [第 12 条 · 义务](行为规范001.lean#L182) · [第 15 条 · 义务](行为规范001.lean#L186) · [第 19 条 · 义务](行为规范001.lean#L190) · [第 24 条 · 任一情形](条文补录001.lean#L740) · [第 25 条 · 罚款区间](数值规则.lean#L197) |
| [蚌埠市居家养老服务条例](原文/蚌埠市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2) | 34 | [第 23 条 · 义务](行为规范001.lean#L197) · [第 28 条 · 义务](行为规范001.lean#L201) · [第 29 条 · 罚款区间](数值规则.lean#L210) · [第 30 条 · 倍数罚款](条文补录101.lean#L250) · [第 33 条 · 义务](行为规范001.lean#L205) · [第 34 条 · 施行日](条文补录001.lean#L756) |
| [蚌埠市文明行为促进条例](原文/蚌埠市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80) | 40 | [第 10 条 · 禁止行为](条文补录001.lean#L769) · [第 11 条 · 禁止行为](条文补录001.lean#L787) · [第 12 条 · 禁止行为](条文补录001.lean#L809) · [第 13 条 · 禁止行为](条文补录001.lean#L833) · [第 14 条 · 禁止行为](条文补录001.lean#L854) · [第 15 条 · 禁止行为](条文补录001.lean#L872) · [第 16 条 · 义务](行为规范001.lean#L212) · [第 21 条 · 义务](行为规范001.lean#L216) · [第 22 条 · 义务](行为规范001.lean#L220) · [第 23 条 · 义务](行为规范001.lean#L224) · [第 24 条 · 义务](行为规范001.lean#L228) · [第 25 条 · 义务](行为规范001.lean#L232) · [第 26 条 · 义务](行为规范001.lean#L236) · [第 27 条 · 义务](行为规范001.lean#L240) · [第 34 条 · 义务](行为规范001.lean#L244) |
| [蚌埠市院前医疗急救条例](原文/蚌埠市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe) | 45 | [第 7 条 · 义务](行为规范001.lean#L251) · [第 8 条 · 义务](行为规范001.lean#L255) · [第 12 条 · 义务](行为规范001.lean#L259) · [第 19 条 · 义务](行为规范001.lean#L263) · [第 24 条 · 任一情形](条文补录001.lean#L904) · [第 27 条 · 义务](行为规范001.lean#L267) · [第 28 条 · 义务](行为规范001.lean#L271) · [第 31 条 · 义务](行为规范001.lean#L275) · [第 39 条 · 义务](行为规范001.lean#L279) · [第 41 条 · 罚款区间](条文补录001.lean#L922) · [第 42 条 · 罚款区间](数值规则.lean#L225) · [第 43 条 · 罚款区间](条文补录001.lean#L935) · [第 45 条 · 施行日](条文补录001.lean#L948) |
| [蚌埠市非物质文化遗产条例](原文/蚌埠市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258) | 32 | [第 8 条 · 期限余量](数值规则.lean#L238) · [第 27 条 · 任一情形](条文补录001.lean#L961) |
| [蚌埠市龙子湖景区条例](原文/蚌埠市龙子湖景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d) | 43 | [第 4 条 · 义务](行为规范001.lean#L286) · [第 10 条 · 义务](行为规范001.lean#L290) · [第 13 条 · 义务](行为规范001.lean#L294) · [第 14 条 · 义务](行为规范001.lean#L298) · [第 15 条 · 义务](行为规范001.lean#L302) · [第 23 条 · 义务](行为规范001.lean#L306) · [第 24 条 · 义务](行为规范001.lean#L310) · [第 25 条 · 义务](行为规范001.lean#L314) · [第 29 条 · 义务](行为规范001.lean#L318) · [第 32 条 · 罚款区间](数值规则.lean#L258) · [第 33 条 · 罚款区间](条文补录001.lean#L979) · [第 34 条 · 罚款区间](条文补录001.lean#L992) · [第 35 条 · 罚款区间](条文补录001.lean#L1008) · [第 36 条 · 罚款区间](条文补录001.lean#L1021) · [第 37 条 · 罚款区间](条文补录001.lean#L1039) · [第 38 条 · 罚款区间](条文补录001.lean#L1066) |
| [（已记录）蚌埠市电梯安全管理条例](原文/（已记录）蚌埠市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771) | 36 | [第 6 条 · 义务](行为规范001.lean#L325) · [第 7 条 · 义务](行为规范001.lean#L329) · [第 14 条 · 日数余量](条文补录001.lean#L1079) · [第 15 条 · 日数余量](条文补录001.lean#L1103) · [第 17 条 · 期限余量](数值规则.lean#L272) · [第 18 条 · 数量下限](条文补录101.lean#L264) · [第 20 条 · 工作日数余量](条文补录001.lean#L1120) · [第 29 条 · 罚款区间](条文补录001.lean#L1138) · [第 30 条 · 罚款区间](条文补录001.lean#L1154) · [第 32 条 · 罚款区间](条文补录001.lean#L1167) · [第 33 条 · 罚款区间](条文补录001.lean#L1183) |
