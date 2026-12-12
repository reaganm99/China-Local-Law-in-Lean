# 昆明市地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **74 件**。其中 71 件合计 **2,827 条**，3 件条数待核。已开始 53 件，含 52 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [昆明市学校食品安全管理条例](https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=104270)

2025年10月31日市人大常委会通过，2025年11月26日省人大常委会批准。

> 第二十九条　学校食堂、供餐单位应当对每餐次食品成品进行留样，按照品种将留样食品分别盛放于清洗消毒后的专用密闭容器内，在专用冷藏设备中存放48小时以上。每个品种留样量应当满足检验检测需要，并符合国家要求。

[第 29 条 · 首句中的留样时长 · 查看 Lean 形式化](昆明市学校食品安全管理条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def keptLongEnough (start finish : Nat) : Prop :=
  start + 48 * 60 * 60 ≤ finish

theorem laterStartControls (a b finish : Nat) :
    (keptLongEnough a finish ∧ keptLongEnough b finish) ↔
      max a b + 172800 ≤ finish := by
  unfold keptLongEnough
  omega

example : keptLongEnough 0 172800 ∧ ¬ keptLongEnough 1 172800 := by
  unfold keptLongEnough
  omega

example : keptLongEnough 0 172801 ∧ keptLongEnough 1 172801 := by
  unfold keptLongEnough
  omega
```

</details>

### [昆明市地下水保护条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188)

索引公布日 2026-04-02。

> 第四十条　本条例自2026年5月1日起施行。

[第 40 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [昆明市学校食品安全管理条例](原文/昆明市学校食品安全管理条例.md) | [法源](https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=104270) | 42 | [29](昆明市学校食品安全管理条例.lean#L14) |
| [昆明市中小学幼儿园场地校舍建设保护条例](原文/昆明市中小学幼儿园场地校舍建设保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219) | 30 | [第 13 条 · 期限余量](数值规则.lean#L11) |
| [昆明市人民代表大会及其常务委员会立法条例](原文/昆明市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f) | 59 | [第 45 条 · 期限余量](数值规则.lean#L27) |
| [昆明市公共汽车客运条例](原文/昆明市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd) | 52 | [第 33 条 · 期限余量](数值规则.lean#L41) |
| [昆明市公园条例](原文/昆明市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2) | 25 | [第 20 条 · 罚款区间](数值规则.lean#L55) |
| [昆明市养犬管理条例](原文/昆明市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de) | 40 | [第 33 条 · 罚款区间](数值规则.lean#L68) |
| [昆明市养老服务促进条例](原文/昆明市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e) | 57 | [第 46 条 · 期限余量](数值规则.lean#L81) |
| [昆明市再生资源回收管理条例](原文/昆明市再生资源回收管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L95) |
| [昆明市历史文化名城保护条例](原文/昆明市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d) | 46 | [第 40 条 · 罚款区间](数值规则.lean#L108) |
| [昆明市发展规划条例](原文/昆明市发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3) | 31 | [第 21 条 · 期限余量](数值规则.lean#L121) |
| [昆明市地下水保护条例](原文/昆明市地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188) | 40 | [40](施行日期.lean#L1) |
| [昆明市城乡规划条例](原文/昆明市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a) | 65 | [第 25 条 · 期限余量](数值规则.lean#L134) |
| [昆明市城市供水用水管理条例](原文/昆明市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b) | 49 | [第 41 条 · 罚款区间](数值规则.lean#L148) |
| [昆明市城市地下管线管理条例](原文/昆明市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828) | 41 | [第 37 条 · 罚款区间](数值规则.lean#L161) |
| [昆明市城市市容和环境卫生管理条例](原文/昆明市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7) | 46 | [第 15 条 · 罚款区间](数值规则.lean#L174) |
| [昆明市城市管理综合行政执法条例](原文/昆明市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b) | 39 | [第 27 条 · 期限余量](数值规则.lean#L188) |
| [昆明市城市节约用水管理条例](原文/昆明市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322) | 54 | [第 22 条 · 期限余量](数值规则.lean#L202) |
| [昆明市城市轨道交通管理条例](原文/昆明市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583) | 62 | [第 37 条 · 期限余量](数值规则.lean#L216) |
| [昆明市城市道路管理条例](原文/昆明市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L229) |
| [昆明市城镇排水与污水处理条例](原文/昆明市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77) | 57 | [第 13 条 · 期限余量](数值规则.lean#L246) |
| [昆明市城镇绿化条例](原文/昆明市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c) | 47 | [第 44 条 · 罚款区间](数值规则.lean#L259) |
| [昆明市大气污染防治条例](原文/昆明市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7) | 59 | [第 54 条 · 罚款区间](数值规则.lean#L273) |
| [昆明市客运出租汽车管理条例](原文/昆明市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f) | 52 | [第 14 条 · 期限余量](数值规则.lean#L286) |
| [昆明市工会劳动法律监督条例](原文/昆明市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8) | 26 | [第 19 条 · 期限余量](数值规则.lean#L299) |
| [昆明市工资支付条例](原文/昆明市工资支付条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763) | 49 | [第 13 条 · 期限余量](数值规则.lean#L317) |
| [昆明市户外广告管理条例](原文/昆明市户外广告管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L330) |
| [昆明市文明观赏红嘴鸥规定](原文/昆明市文明观赏红嘴鸥规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b81b1fb350069) | 7 | [第 5 条 · 罚款区间](数值规则.lean#L343) |
| [昆明市文物保护条例](原文/昆明市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103) | 41 | [第 39 条 · 罚款区间](数值规则.lean#L357) |
| [昆明市旅游业监察条例](原文/昆明市旅游业监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26) | 39 | [第 14 条 · 期限余量](数值规则.lean#L370) |
| [昆明市机动车客运行业治安管理条例](原文/昆明市机动车客运行业治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d) | 22 | [第 6 条 · 期限余量](数值规则.lean#L383) |
| [昆明市村务公开条例](原文/昆明市村务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500) | 24 | [第 18 条 · 期限余量](数值规则.lean#L398) |
| [昆明市松华坝水库保护条例](原文/昆明市松华坝水库保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6) | 39 | [第 33 条 · 罚款区间](数值规则.lean#L413) |
| [昆明市档案条例](原文/昆明市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c) | 45 | [第 39 条 · 期限余量](数值规则.lean#L426) |
| [昆明市殡葬管理条例](原文/昆明市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793) | 37 | [第 30 条 · 罚款区间](数值规则.lean#L440) |
| [昆明市流动人口服务管理条例](原文/昆明市流动人口服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017) | 27 | [第 22 条 · 期限余量](数值规则.lean#L453) |
| [昆明市消防条例](原文/昆明市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e) | 66 | [第 51 条 · 罚款区间](数值规则.lean#L466) |
| [昆明市清水海保护条例](原文/昆明市清水海保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8) | 35 | [第 29 条 · 罚款区间](数值规则.lean#L479) |
| [昆明市清真食品管理条例](原文/昆明市清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f) | 33 | [第 12 条 · 期限余量](数值规则.lean#L492) |
| [昆明市燃气管理条例](原文/昆明市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757) | 48 | [第 46 条 · 罚款区间](数值规则.lean#L505) |
| [昆明市爱国卫生工作条例](原文/昆明市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17) | 46 | [第 42 条 · 罚款区间](数值规则.lean#L518) |
| [昆明市物业管理条例](原文/昆明市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0) | 56 | [第 16 条 · 期限余量](数值规则.lean#L531) |
| [昆明市特种行业和公共场所治安管理条例](原文/昆明市特种行业和公共场所治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee) | 25 | [第 22 条 · 罚款区间](数值规则.lean#L544) |
| [昆明市献血条例](原文/昆明市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L557) |
| [昆明市生活垃圾管理条例](原文/昆明市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52) | 47 | [第 37 条 · 罚款区间](数值规则.lean#L573) |
| [昆明市生猪屠宰管理条例](原文/昆明市生猪屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136) | 41 | [第 15 条 · 期限余量](数值规则.lean#L586) |
| [昆明市知识产权促进与保护条例](原文/昆明市知识产权促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd) | 43 | [第 39 条 · 罚款区间](数值规则.lean#L600) |
| [昆明市石林风景名胜区保护条例](原文/昆明市石林风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c) | 38 | [第 34 条 · 罚款区间](数值规则.lean#L613) |
| [昆明市老年人权益保障条例](原文/昆明市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367) | 60 | [第 53 条 · 期限余量](数值规则.lean#L626) |
| [昆明市节约能源条例](原文/昆明市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258) | 46 | [第 38 条 · 罚款区间](数值规则.lean#L643) |
| [昆明市道路交通安全条例](原文/昆明市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c) | 88 | [第 82 条 · 罚款区间](数值规则.lean#L656) |
| [昆明市非物质文化遗产保护条例](原文/昆明市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L669) |
| [昆明市预防职务犯罪工作条例](原文/昆明市预防职务犯罪工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af) | 26 | [第 20 条 · 期限余量](数值规则.lean#L682) |
| [昆明高新技术产业开发区条例](原文/昆明高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a) | 33 | [第 16 条 · 期限余量](数值规则.lean#L697) |
| [昆明市中小学生体质健康促进条例](原文/昆明市中小学生体质健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81) | 39 | — |
| [昆明市人民代表大会代表议案处理程序的规定](原文/昆明市人民代表大会代表议案处理程序的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40) | 20 | — |
| [昆明市人民代表大会议事规则](原文/昆明市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c) | 79 | — |
| [昆明市人民防空工程管理条例](原文/昆明市人民防空工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf) | 27 | — |
| [昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例](原文/昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4) | 16 | — |
| [昆明市城市房地产交易管理条例](原文/昆明市城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da4da21935) | 待核 | — |
| [昆明市学校安全条例](原文/昆明市学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4) | 22 | — |
| [昆明市安全生产条例](原文/昆明市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864) | 24 | — |
| [昆明市建设区域性国际中心城市促进条例](原文/昆明市建设区域性国际中心城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec) | 31 | — |
| [昆明市志愿服务条例](原文/昆明市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9) | 37 | — |
| [昆明市文明行为促进条例](原文/昆明市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4) | 37 | — |
| [昆明市森林防火条例](原文/昆明市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4cae113d1) | 待核 | — |
| [昆明市残疾人保障条例](原文/昆明市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a) | 23 | — |
| [昆明市民办教育促进条例](原文/昆明市民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e) | 22 | — |
| [昆明市民营经济发展促进条例](原文/昆明市民营经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761) | 30 | — |
| [昆明市气象灾害防御条例](原文/昆明市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d28d6705e) | 待核 | — |
| [昆明市石寨山大遗址保护条例](原文/昆明市石寨山大遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c) | 25 | — |
| [昆明市社会医疗保险条例](原文/昆明市社会医疗保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945) | 47 | — |
| [昆明市科学技术进步与创新条例](原文/昆明市科学技术进步与创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7) | 51 | — |
| [昆明滇池国家旅游度假区条例](原文/昆明滇池国家旅游度假区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873) | 24 | — |
| [昆明经济技术开发区条例](原文/昆明经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da) | 29 | — |
