# 西宁市地方性法规

[返回青海省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **38 件**。其中 37 件合计 **1,446 条**，1 件条数待核。已开始 32 件，含 31 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [西宁市节约用水条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c)

2023年1月10日修订，2023年6月2日批准，国家库索引公布日2023年6月15日。

> 第十五条　列入国家、省、市级重点监控用水单位名录的取水量达到取水规模以上的用水单位应当按照国家有关规定和监测计量规范，安装用水计量在线监测设备，保存原始监测记录，并保证监测设备正常运行。

[第 15 条 · 全文 · 查看 Lean 形式化](西宁市节约用水条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsMonitoringRequirement (listed scaleReached installed recordsRetained operating : Bool) : Prop :=
  (listed = true ∧ scaleReached = true) →
    installed = true ∧ recordsRetained = true ∧ operating = true

theorem missing_records_preclude_compliance (installed operating : Bool) :
    ¬ meetsMonitoringRequirement true true installed false operating := by
  intro meets
  cases (meets ⟨rfl, rfl⟩).2.1

example : meetsMonitoringRequirement true true true true true := by unfold meetsMonitoringRequirement; decide
example : ¬ meetsMonitoringRequirement true true true false true := by unfold meetsMonitoringRequirement; decide
example : ¬ meetsMonitoringRequirement true true true true false := by unfold meetsMonitoringRequirement; decide
example : meetsMonitoringRequirement false true false false false := by unfold meetsMonitoringRequirement; decide
example : meetsMonitoringRequirement true false false false false := by unfold meetsMonitoringRequirement; decide
```

</details>

### [西宁市噪声污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729)

索引公布日 2026-10-13。

> 第二十五条　本条例自2026年12月1日起施行。

[第 25 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [西宁市节约用水条例](原文/西宁市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c) | 26 | [15](西宁市节约用水条例.lean#L15) |
| [西宁市人民代表大会及其常务委员会立法程序规定](原文/西宁市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f) | 56 | [第 49 条 · 期限余量](数值规则.lean#L11) |
| [西宁市养犬管理条例](原文/西宁市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f) | 45 | [第 33 条 · 期限余量](数值规则.lean#L24) |
| [西宁市出租汽车客运管理条例](原文/西宁市出租汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c) | 27 | [第 10 条 · 期限余量](数值规则.lean#L38) |
| [西宁市南北山绿化管理条例](原文/西宁市南北山绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2) | 37 | [第 35 条 · 罚款区间](数值规则.lean#L53) |
| [西宁市噪声污染防治条例](原文/西宁市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729) | 25 | [25](施行日期.lean#L1) |
| [西宁市城乡规划管理条例](原文/西宁市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1) | 49 | [第 36 条 · 期限余量](数值规则.lean#L66) |
| [西宁市城市供水用水条例](原文/西宁市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330) | 43 | [第 37 条 · 罚款区间](数值规则.lean#L81) |
| [西宁市城市园林绿化条例](原文/西宁市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61) | 50 | [第 46 条 · 罚款区间](数值规则.lean#L99) |
| [西宁市城市地下综合管廊管理条例](原文/西宁市城市地下综合管廊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde) | 33 | [第 13 条 · 期限余量](数值规则.lean#L112) |
| [西宁市城市房地产开发经营管理条例](原文/西宁市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293) | 33 | [第 6 条 · 期限余量](数值规则.lean#L126) |
| [西宁市大气污染防治条例](原文/西宁市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883) | 61 | [第 58 条 · 罚款区间](数值规则.lean#L142) |
| [西宁市安全生产条例](原文/西宁市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L155) |
| [西宁市市容环境卫生管理条例](原文/西宁市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa) | 60 | [第 49 条 · 罚款区间](数值规则.lean#L168) |
| [西宁市市政设施管理条例](原文/西宁市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252) | 51 | [第 49 条 · 罚款区间](数值规则.lean#L181) |
| [西宁市建设工程抗震设防要求和地震安全性评价管理条例](原文/西宁市建设工程抗震设防要求和地震安全性评价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49) | 23 | [第 18 条 · 罚款区间](数值规则.lean#L194) |
| [西宁市建设绿色发展样板城市促进条例](原文/西宁市建设绿色发展样板城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e) | 51 | [第 45 条 · 罚款区间](数值规则.lean#L207) |
| [西宁市技术市场条例](原文/西宁市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505) | 31 | [第 22 条 · 期限余量](数值规则.lean#L221) |
| [西宁市控制吸烟条例](原文/西宁市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71) | 23 | [第 13 条 · 期限余量](数值规则.lean#L235) |
| [西宁市文明行为促进条例](原文/西宁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de) | 62 | [第 50 条 · 罚款区间](数值规则.lean#L248) |
| [西宁市旅游市场管理条例](原文/西宁市旅游市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0) | 45 | [第 43 条 · 罚款区间](数值规则.lean#L261) |
| [西宁市有诉必应马上办工作条例](原文/西宁市有诉必应马上办工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4) | 35 | [第 13 条 · 期限余量](数值规则.lean#L274) |
| [西宁市服务行业环境保护管理条例](原文/西宁市服务行业环境保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4) | 25 | [第 12 条 · 期限余量](数值规则.lean#L293) |
| [西宁市水资源管理条例](原文/西宁市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60) | 26 | [第 14 条 · 期限余量](数值规则.lean#L307) |
| [西宁市消防条例](原文/西宁市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4) | 21 | [第 19 条 · 罚款区间](数值规则.lean#L321) |
| [西宁市湟水流域水生态环境保护条例](原文/西宁市湟水流域水生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d) | 30 | [第 28 条 · 罚款区间](数值规则.lean#L334) |
| [西宁市物业管理条例](原文/西宁市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01) | 73 | [第 26 条 · 期限余量](数值规则.lean#L349) |
| [西宁市生活垃圾分类管理条例](原文/西宁市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3) | 59 | [第 55 条 · 罚款区间](数值规则.lean#L364) |
| [西宁市电梯安全条例](原文/西宁市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb) | 50 | [第 27 条 · 期限余量](数值规则.lean#L377) |
| [西宁市社会治安综合治理条例](原文/西宁市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db) | 39 | [第 33 条 · 期限余量](数值规则.lean#L391) |
| [西宁市防御雷电灾害条例](原文/西宁市防御雷电灾害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7) | 22 | [第 11 条 · 期限余量](数值规则.lean#L404) |
| [西宁市餐厨垃圾管理条例](原文/西宁市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750) | 42 | [第 36 条 · 罚款区间](数值规则.lean#L417) |
| [西宁市全民义务植树条例](原文/西宁市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e) | 20 | — |
| [西宁市城市建设档案管理条例](原文/西宁市城市建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf) | 27 | — |
| [西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例](原文/西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2) | 38 | — |
| [西宁市殡葬管理条例](原文/西宁市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe) | 36 | — |
| [西宁市爱国卫生管理条例](原文/西宁市爱国卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d35f0cc5c3197) | 待核 | — |
| [西宁市生态环境保护条例](原文/西宁市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3) | 48 | — |
