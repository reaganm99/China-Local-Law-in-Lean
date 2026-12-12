# 南宁市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **57 件**。其中 56 件合计 **2,017 条**，1 件条数待核。已开始 48 件，含 47 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [南宁市公园条例](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf)

2018年7月26日通过，2018年11月28日广西壮族自治区人大常委会批准，2021年7月28日获批修正。

> 第二十九条  除以下车辆外，其他车辆未经公园管理机构准许，不得进入公园：
> （一）老年人、残疾人的非机动轮椅车，婴儿手推车；
> （二）正在执行任务的公安、消防、救护、抢险等特种车辆；
> （三）在设有自行车道的公园，未安装动力驱动装置的自行车。
> 准许进入公园的车辆，应当按照公园管理机构规定的路线行驶，在指定的地点停放。公园内车辆行驶最高时速不得超过十五公里。但执行紧急任务的车辆除外。

[第 29 条 · 第二款第二、三句 · 查看 Lean 形式化](南宁市公园条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsSpeedRule (speedMetersPerHour : Nat) (emergencyDuty : Bool) : Prop :=
  speedMetersPerHour ≤ 15000 ∨ emergencyDuty = true

theorem above_park_limit_iff_emergency (speedMetersPerHour : Nat) (emergencyDuty : Bool)
    (aboveLimit : 15000 < speedMetersPerHour) :
    meetsSpeedRule speedMetersPerHour emergencyDuty ↔ emergencyDuty = true := by
  simp [meetsSpeedRule, Nat.not_le_of_gt aboveLimit]

example : meetsSpeedRule 15000 false := by unfold meetsSpeedRule; decide
example : ¬ meetsSpeedRule 15001 false := by unfold meetsSpeedRule; decide
example : meetsSpeedRule 15001 true := by unfold meetsSpeedRule; decide
```

</details>

### [南宁市宾阳炮龙文化保护规定](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0)

索引公布日 2025-10-14。

> 第二十二条　本规定自2025年11月1日起施行。

[第 22 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251101 day

theorem boundary : ¬ started 20251031 ∧ started 20251101 := by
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
| [南宁市公园条例](原文/南宁市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf) | 44 | [29](南宁市公园条例.lean#L16) |
| [南宁市中小学校幼儿园用地保护条例](原文/南宁市中小学校幼儿园用地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L11) |
| [南宁市五象岭保护条例](原文/南宁市五象岭保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0) | 27 | [第 20 条 · 罚款区间](数值规则.lean#L24) |
| [南宁市会展业促进条例](原文/南宁市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e) | 33 | [第 31 条 · 期限余量](数值规则.lean#L37) |
| [南宁市停车场管理条例](原文/南宁市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9) | 53 | [第 45 条 · 罚款区间](数值规则.lean#L51) |
| [南宁市公益林条例](原文/南宁市公益林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6) | 34 | [第 28 条 · 罚款区间](数值规则.lean#L66) |
| [南宁市养犬管理条例](原文/南宁市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b) | 40 | [第 15 条 · 期限余量](数值规则.lean#L79) |
| [南宁市农贸市场管理条例](原文/南宁市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L92) |
| [南宁市出租汽车客运管理条例](原文/南宁市出租汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f) | 58 | [第 12 条 · 期限余量](数值规则.lean#L105) |
| [南宁市历史文化街区和历史建筑保护条例](原文/南宁市历史文化街区和历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1) | 39 | [第 15 条 · 期限余量](数值规则.lean#L118) |
| [南宁市地下综合管廊管理条例](原文/南宁市地下综合管廊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5) | 42 | [第 33 条 · 罚款区间](数值规则.lean#L133) |
| [南宁市地方性法规制定条例](原文/南宁市地方性法规制定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485) | 70 | [第 52 条 · 期限余量](数值规则.lean#L146) |
| [南宁市城乡容貌和环境卫生管理条例](原文/南宁市城乡容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f) | 54 | [第 34 条 · 罚款区间](数值规则.lean#L160) |
| [南宁市城市供水节水条例](原文/南宁市城市供水节水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b) | 41 | [第 23 条 · 期限余量](数值规则.lean#L173) |
| [南宁市城市内河湖泊保护管理规定](原文/南宁市城市内河湖泊保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d) | 16 | [第 15 条 · 罚款区间](数值规则.lean#L192) |
| [南宁市城市桥梁管理条例](原文/南宁市城市桥梁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050) | 23 | [第 11 条 · 期限余量](数值规则.lean#L206) |
| [南宁市城市轨道交通管理条例](原文/南宁市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1) | 53 | [第 36 条 · 期限余量](数值规则.lean#L225) |
| [南宁市城镇排水与污水处理条例](原文/南宁市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e) | 37 | [第 36 条 · 罚款区间](数值规则.lean#L239) |
| [南宁市大明山保护管理条例](原文/南宁市大明山保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968) | 51 | [第 39 条 · 罚款区间](数值规则.lean#L252) |
| [南宁市大王滩国家湿地公园保护条例](原文/南宁市大王滩国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01) | 46 | [第 41 条 · 罚款区间](数值规则.lean#L265) |
| [南宁市宾阳炮龙文化保护规定](原文/南宁市宾阳炮龙文化保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0) | 22 | [22](施行日期.lean#L1) |
| [南宁市居民生活用水二次供水管理规定](原文/南宁市居民生活用水二次供水管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef) | 19 | [第 17 条 · 罚款区间](数值规则.lean#L278) |
| [南宁市市政设施管理条例](原文/南宁市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf) | 50 | [第 39 条 · 罚款区间](数值规则.lean#L294) |
| [南宁市扬尘污染防治条例](原文/南宁市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521) | 23 | [第 20 条 · 罚款区间](数值规则.lean#L307) |
| [南宁市扬美古镇保护管理条例](原文/南宁市扬美古镇保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2) | 38 | [第 35 条 · 罚款区间](数值规则.lean#L324) |
| [南宁市昆仑关保护管理条例](原文/南宁市昆仑关保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b) | 33 | [第 27 条 · 罚款区间](数值规则.lean#L337) |
| [南宁市机动车和非道路移动机械排气污染防治条例](原文/南宁市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb) | 31 | [第 24 条 · 罚款区间](数值规则.lean#L350) |
| [南宁市殡葬管理条例](原文/南宁市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L363) |
| [南宁市水土保持若干规定](原文/南宁市水土保持若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a) | 18 | [第 17 条 · 罚款区间](数值规则.lean#L381) |
| [南宁市水库管理条例](原文/南宁市水库管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L397) |
| [南宁市消防条例](原文/南宁市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d) | 34 | [第 26 条 · 期限余量](数值规则.lean#L410) |
| [南宁市清真食品管理条例](原文/南宁市清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d) | 24 | [第 17 条 · 期限余量](数值规则.lean#L424) |
| [南宁市燃气管理条例](原文/南宁市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b) | 30 | [第 24 条 · 罚款区间](数值规则.lean#L438) |
| [南宁市爱国卫生条例](原文/南宁市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697) | 48 | [第 44 条 · 罚款区间](数值规则.lean#L451) |
| [南宁市特种行业治安管理规定](原文/南宁市特种行业治安管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6) | 21 | [第 19 条 · 罚款区间](数值规则.lean#L464) |
| [南宁市献血条例](原文/南宁市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f) | 25 | [第 22 条 · 罚款区间](数值规则.lean#L477) |
| [南宁市环境噪声污染防治条例](原文/南宁市环境噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e) | 39 | [第 33 条 · 罚款区间](数值规则.lean#L493) |
| [南宁市生活垃圾分类管理条例](原文/南宁市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357) | 53 | [第 49 条 · 罚款区间](数值规则.lean#L506) |
| [南宁市电动自行车管理条例](原文/南宁市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7) | 46 | [第 13 条 · 期限余量](数值规则.lean#L519) |
| [南宁市社会急救医疗管理条例](原文/南宁市社会急救医疗管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L533) |
| [南宁市西津国家湿地公园保护条例](原文/南宁市西津国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf) | 40 | [第 31 条 · 罚款区间](数值规则.lean#L550) |
| [南宁市违法小广告查处规定](原文/南宁市违法小广告查处规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892) | 16 | [第 12 条 · 罚款区间](数值规则.lean#L563) |
| [南宁市违法建设查处条例](原文/南宁市违法建设查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f) | 29 | [第 20 条 · 期限余量](数值规则.lean#L577) |
| [南宁市道路交通安全条例](原文/南宁市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752) | 65 | [第 44 条 · 期限余量](数值规则.lean#L591) |
| [南宁市邕江滨水区域条例](原文/南宁市邕江滨水区域条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1) | 24 | [第 23 条 · 罚款区间](数值规则.lean#L604) |
| [南宁市郁江流域水污染防治条例](原文/南宁市郁江流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f) | 38 | [第 30 条 · 罚款区间](数值规则.lean#L617) |
| [南宁市饮用水水源保护条例](原文/南宁市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L630) |
| [南宁横州市茉莉花保护发展条例](原文/南宁横州市茉莉花保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb) | 46 | [第 42 条 · 罚款区间](数值规则.lean#L643) |
| [南宁—东盟经济开发区条例](原文/南宁—东盟经济开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893) | 36 | — |
| [南宁市人民代表大会常务委员会关于暂停实施《南宁市出租汽车客运管理条例》第八条第二款的决定](原文/南宁市人民代表大会常务委员会关于暂停实施《南宁市出租汽车客运管理条例》第八条第二款的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e703462627) | 待核 | — |
| [南宁市全域旅游促进条例](原文/南宁市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6) | 43 | — |
| [南宁市奖励和保护见义勇为人员规定](原文/南宁市奖励和保护见义勇为人员规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1) | 14 | — |
| [南宁市居家社区养老服务规定](原文/南宁市居家社区养老服务规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27) | 20 | — |
| [南宁市志愿服务条例](原文/南宁市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b) | 22 | — |
| [南宁市民族教育条例](原文/南宁市民族教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2) | 42 | — |
| [南宁市科技创新促进规定](原文/南宁市科技创新促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814) | 29 | — |
| [南宁经济技术开发区条例](原文/南宁经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365) | 33 | — |
