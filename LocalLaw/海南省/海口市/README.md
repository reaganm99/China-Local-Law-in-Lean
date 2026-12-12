# 海口市地方性法规

[返回海南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **53 件**。其中 52 件合计 **2,073 条**，1 件条数待核。已开始 41 件，含 40 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [海口市公园条例](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a)

2013年8月30日通过，2013年9月25日批准，依2021年6月1日批准的修改决定修正，国家库索引公布日2021年6月11日。

> 第十三条　综合公园、专类公园出入口周围五十米范围内禁止设置商业服务设施和摊点。

[第 13 条 · 全文 · 查看 Lean 形式化](海口市公园条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def prohibitedPlacement (coveredPark coveredPlacement : Bool) (distanceCm : Nat) : Prop :=
  coveredPark = true ∧ coveredPlacement = true ∧ distanceCm ≤ 5000

theorem fifty_meters_is_within_prohibition :
    prohibitedPlacement true true 5000 := by
  unfold prohibitedPlacement
  decide

example : prohibitedPlacement true true 4999 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement true true 5001 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement false true 4999 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement true false 4999 := by unfold prohibitedPlacement; decide
```

</details>

### [海口市促进会展业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48)

索引公布日 2026-04-09。

> 第三十二条　本条例自2026年6月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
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
| [海口市公园条例](原文/海口市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a) | 56 | [13](海口市公园条例.lean#L15) |
| [海口市万绿园保护管理规定](原文/海口市万绿园保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142) | 13 | [第 7 条 · 罚款区间](数值规则.lean#L11) |
| [海口市人民代表大会代表建议、批评和意见办理规定](原文/海口市人民代表大会代表建议、批评和意见办理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e) | 30 | [第 9 条 · 期限余量](数值规则.lean#L25) |
| [海口市传统村落保护规定](原文/海口市传统村落保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3) | 25 | [第 22 条 · 罚款区间](数值规则.lean#L39) |
| [海口市促进会展业发展条例](原文/海口市促进会展业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48) | 32 | [32](施行日期.lean#L1) |
| [海口市养犬管理条例](原文/海口市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748) | 54 | [第 25 条 · 期限余量](数值规则.lean#L52) |
| [海口市农村人居环境整治规定](原文/海口市农村人居环境整治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca) | 26 | [第 24 条 · 罚款区间](数值规则.lean#L65) |
| [海口市出租汽车客运管理条例](原文/海口市出租汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba) | 50 | [第 16 条 · 期限余量](数值规则.lean#L78) |
| [海口市制定地方性法规条例](原文/海口市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4) | 62 | [第 45 条 · 期限余量](数值规则.lean#L93) |
| [海口市历史文化名城保护条例](原文/海口市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3) | 61 | [第 56 条 · 罚款区间](数值规则.lean#L106) |
| [海口市古树名木保护管理规定](原文/海口市古树名木保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1) | 33 | [第 28 条 · 罚款区间](数值规则.lean#L119) |
| [海口市噪声污染防治办法](原文/海口市噪声污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7) | 29 | [第 21 条 · 罚款区间](数值规则.lean#L132) |
| [海口市城乡规划条例](原文/海口市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f) | 88 | [第 83 条 · 期限余量](数值规则.lean#L147) |
| [海口市城市公共交通客运管理条例](原文/海口市城市公共交通客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e) | 56 | [第 53 条 · 罚款区间](数值规则.lean#L160) |
| [海口市城市容貌管理若干规定](原文/海口市城市容貌管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c) | 41 | [第 6 条 · 期限余量](数值规则.lean#L173) |
| [海口市城市管理综合行政执法条例](原文/海口市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3) | 47 | [第 32 条 · 期限余量](数值规则.lean#L187) |
| [海口市城市绿线管理办法](原文/海口市城市绿线管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042) | 27 | [第 6 条 · 期限余量](数值规则.lean#L203) |
| [海口市城市黄线管理办法](原文/海口市城市黄线管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80) | 22 | [第 6 条 · 期限余量](数值规则.lean#L216) |
| [海口市城镇园林绿化条例](原文/海口市城镇园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093) | 54 | [第 40 条 · 罚款区间](数值规则.lean#L231) |
| [海口市市政设施管理条例](原文/海口市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1) | 60 | [第 43 条 · 期限余量](数值规则.lean#L244) |
| [海口市房地产中介服务管理办法](原文/海口市房地产中介服务管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7) | 37 | [第 10 条 · 期限余量](数值规则.lean#L265) |
| [海口市房屋安全管理条例](原文/海口市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18) | 68 | [第 27 条 · 期限余量](数值规则.lean#L278) |
| [海口市房屋租赁管理条例](原文/海口市房屋租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb) | 37 | [第 17 条 · 期限余量](数值规则.lean#L292) |
| [海口市扬尘污染防治办法](原文/海口市扬尘污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23) | 39 | [第 31 条 · 罚款区间](数值规则.lean#L308) |
| [海口市民办教育促进和管理办法](原文/海口市民办教育促进和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5) | 38 | [第 9 条 · 期限余量](数值规则.lean#L321) |
| [海口市江东新区生态环境保护条例](原文/海口市江东新区生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65) | 29 | [第 24 条 · 罚款区间](数值规则.lean#L335) |
| [海口市法律援助若干规定](原文/海口市法律援助若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e) | 14 | [第 8 条 · 期限余量](数值规则.lean#L348) |
| [海口市消防条例](原文/海口市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L361) |
| [海口市湿地保护若干规定](原文/海口市湿地保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L376) |
| [海口市烟花爆竹管理若干规定](原文/海口市烟花爆竹管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3) | 24 | [第 17 条 · 罚款区间](数值规则.lean#L389) |
| [海口市燃气管理条例](原文/海口市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5) | 35 | [第 18 条 · 期限余量](数值规则.lean#L402) |
| [海口市爱国卫生管理办法](原文/海口市爱国卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d) | 55 | [第 46 条 · 罚款区间](数值规则.lean#L415) |
| [海口市生活垃圾分类管理办法](原文/海口市生活垃圾分类管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3) | 41 | [第 34 条 · 罚款区间](数值规则.lean#L428) |
| [海口市电动自行车管理办法](原文/海口市电动自行车管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe) | 60 | [第 17 条 · 期限余量](数值规则.lean#L441) |
| [海口市电梯安全管理若干规定](原文/海口市电梯安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693) | 37 | [第 17 条 · 期限余量](数值规则.lean#L456) |
| [海口市病媒生物预防控制管理办法](原文/海口市病媒生物预防控制管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9) | 40 | [第 25 条 · 期限余量](数值规则.lean#L469) |
| [海口市科技创新促进条例](原文/海口市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c) | 33 | [第 18 条 · 期限余量](数值规则.lean#L482) |
| [海口市美舍河保护管理规定](原文/海口市美舍河保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22) | 25 | [第 21 条 · 罚款区间](数值规则.lean#L497) |
| [海口市防控和处置违法建筑若干规定](原文/海口市防控和处置违法建筑若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63) | 30 | [第 11 条 · 期限余量](数值规则.lean#L516) |
| [海口市革命历史文化保护传承条例](原文/海口市革命历史文化保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a) | 27 | [第 8 条 · 期限余量](数值规则.lean#L533) |
| [海口市龙塘饮用水水源保护规定](原文/海口市龙塘饮用水水源保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696) | 33 | [第 26 条 · 罚款区间](数值规则.lean#L546) |
| [海口市人民代表大会常务委员会讨论决定重大事项办法](原文/海口市人民代表大会常务委员会讨论决定重大事项办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d) | 18 | — |
| [海口市人民代表大会议事规则](原文/海口市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85) | 67 | — |
| [海口市城市供水排水节约用水管理条例](原文/海口市城市供水排水节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb) | 86 | — |
| [海口市城市环境卫生管理办法](原文/海口市城市环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401682cfd8b66060f) | 29 | — |
| [海口市居家养老服务条例](原文/海口市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319) | 25 | — |
| [海口市志愿服务条例](原文/海口市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e) | 44 | — |
| [海口市智慧城市促进条例](原文/海口市智慧城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2) | 42 | — |
| [海口市湾长制规定](原文/海口市湾长制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f) | 25 | — |
| [海口市社会医疗机构管理办法](原文/海口市社会医疗机构管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c59cb4cd9) | 待核 | — |
| [海口市社区居民委员会服务场所建设保障办法](原文/海口市社区居民委员会服务场所建设保障办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2) | 23 | — |
| [海口市科学技术普及条例](原文/海口市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba) | 50 | — |
| [海口市非物质文化遗产保护规定](原文/海口市非物质文化遗产保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82) | 27 | — |
