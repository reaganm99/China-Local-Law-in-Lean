# 哈尔滨市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **66 件**。其中 59 件合计 **2,333 条**，7 件条数待核。已开始 47 件，含 46 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [哈尔滨市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab)

2020年6月30日修正，2020年10月22日黑龙江省人大常委会批准。

> 第二十八条  电梯存在无法消除的严重事故隐患，无改造、修理价值，或者达到安全技术规范规定的其他报废条件的，电梯使用管理单位应当按照相关规定予以报废，采取必要措施消除报废电梯及重要零部件的使用功能，并自报废之日起三十日内向原登记部门办理使用登记证书注销手续。

[第 28 条 · 全文 · 查看 Lean 形式化](哈尔滨市电梯安全管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def cancellationMeetsRule (daysSinceScrapping : Nat) (atOriginalAuthority : Bool) : Prop :=
  daysSinceScrapping ≤ 30 ∧ atOriginalAuthority = true

theorem cancellation_at_deadline (atOriginalAuthority : Bool) :
    cancellationMeetsRule 30 atOriginalAuthority ↔ atOriginalAuthority = true := by
  simp [cancellationMeetsRule]

example : cancellationMeetsRule 30 true := by
  unfold cancellationMeetsRule
  decide

example : ¬ cancellationMeetsRule 31 true := by
  unfold cancellationMeetsRule
  decide

example : ¬ cancellationMeetsRule 29 false := by
  unfold cancellationMeetsRule
  decide
```

</details>

### [哈尔滨市高水平开放促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60)

索引公布日 2026-07-31。

> 第十八条　本条例自2026年10月1日起施行。

[第 18 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [哈尔滨市电梯安全管理条例](原文/哈尔滨市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab) | 60 | [28](哈尔滨市电梯安全管理条例.lean#L15) |
| [哈尔滨市人工影响天气管理条例](原文/哈尔滨市人工影响天气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823) | 37 | [第 32 条 · 罚款区间](数值规则.lean#L11) |
| [哈尔滨市人民代表大会及其常务委员会立法条例](原文/哈尔滨市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3) | 82 | [第 65 条 · 期限余量](数值规则.lean#L24) |
| [哈尔滨市侵华日军第七三一部队旧址保护条例](原文/哈尔滨市侵华日军第七三一部队旧址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb) | 32 | [第 28 条 · 罚款区间](数值规则.lean#L39) |
| [哈尔滨市养犬管理条例](原文/哈尔滨市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815) | 67 | [第 28 条 · 期限余量](数值规则.lean#L54) |
| [哈尔滨市农村环境卫生条例](原文/哈尔滨市农村环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296) | 27 | [第 21 条 · 罚款区间](数值规则.lean#L68) |
| [哈尔滨市劳动保障监察条例](原文/哈尔滨市劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd) | 28 | [第 22 条 · 期限余量](数值规则.lean#L83) |
| [哈尔滨市历史文化名城保护条例](原文/哈尔滨市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2) | 71 | [第 17 条 · 期限余量](数值规则.lean#L98) |
| [哈尔滨市城乡容貌和环境卫生条例](原文/哈尔滨市城乡容貌和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05) | 81 | [第 18 条 · 罚款区间](数值规则.lean#L112) |
| [哈尔滨市城乡规划条例](原文/哈尔滨市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833) | 74 | [第 50 条 · 期限余量](数值规则.lean#L126) |
| [哈尔滨市城市供水条例](原文/哈尔滨市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5) | 60 | [第 51 条 · 罚款区间](数值规则.lean#L139) |
| [哈尔滨市城市公共汽车电车轮渡船客运管理条例](原文/哈尔滨市城市公共汽车电车轮渡船客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535) | 69 | [第 21 条 · 期限余量](数值规则.lean#L152) |
| [哈尔滨市城市居民居住环境保护条例](原文/哈尔滨市城市居民居住环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731) | 47 | [第 5 条 · 期限余量](数值规则.lean#L166) |
| [哈尔滨市城市排水与污水处理条例](原文/哈尔滨市城市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a) | 40 | [第 34 条 · 罚款区间](数值规则.lean#L180) |
| [哈尔滨市城市环卫作业人员安全保障条例](原文/哈尔滨市城市环卫作业人员安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5) | 28 | [第 27 条 · 罚款区间](数值规则.lean#L193) |
| [哈尔滨市城市绿化条例](原文/哈尔滨市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62) | 63 | [第 12 条 · 期限余量](数值规则.lean#L210) |
| [哈尔滨市城市轨道交通管理条例](原文/哈尔滨市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e) | 56 | [第 36 条 · 期限余量](数值规则.lean#L225) |
| [哈尔滨市城市道路机动车停车泊位管理规定](原文/哈尔滨市城市道路机动车停车泊位管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b) | 23 | [第 20 条 · 期限余量](数值规则.lean#L239) |
| [哈尔滨市城市道路管理条例](原文/哈尔滨市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81) | 69 | [第 59 条 · 罚款区间](数值规则.lean#L252) |
| [哈尔滨市城市道路限制交通若干规定](原文/哈尔滨市城市道路限制交通若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa) | 17 | [第 13 条 · 期限余量](数值规则.lean#L265) |
| [哈尔滨市妇女权益保障条例](原文/哈尔滨市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb) | 35 | [第 30 条 · 期限余量](数值规则.lean#L278) |
| [哈尔滨市学校食品安全管理规定](原文/哈尔滨市学校食品安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L292) |
| [哈尔滨市客运出租汽车管理条例](原文/哈尔滨市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f) | 56 | [第 25 条 · 期限余量](数值规则.lean#L310) |
| [哈尔滨市应用散装水泥和预拌混凝土管理条例](原文/哈尔滨市应用散装水泥和预拌混凝土管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L324) |
| [哈尔滨市建筑市场管理规定](原文/哈尔滨市建筑市场管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c) | 36 | [第 7 条 · 期限余量](数值规则.lean#L346) |
| [哈尔滨市房地产经纪管理条例](原文/哈尔滨市房地产经纪管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041) | 49 | [第 12 条 · 期限余量](数值规则.lean#L361) |
| [哈尔滨市房屋使用安全管理条例](原文/哈尔滨市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b) | 40 | [第 24 条 · 期限余量](数值规则.lean#L374) |
| [哈尔滨市技术市场条例](原文/哈尔滨市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1) | 35 | [第 33 条 · 罚款区间](数值规则.lean#L388) |
| [哈尔滨市改造后老旧住宅小区物业管理规定](原文/哈尔滨市改造后老旧住宅小区物业管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619) | 19 | [第 15 条 · 期限余量](数值规则.lean#L401) |
| [哈尔滨市机动车停车场管理条例](原文/哈尔滨市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945) | 53 | [第 27 条 · 期限余量](数值规则.lean#L416) |
| [哈尔滨市松花江新发饮用水水源保护条例](原文/哈尔滨市松花江新发饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L429) |
| [哈尔滨市查处假冒巡游出租汽车若干规定](原文/哈尔滨市查处假冒巡游出租汽车若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168273e5ef20132) | 9 | [第 8 条 · 期限余量](数值规则.lean#L442) |
| [哈尔滨市校车安全管理条例](原文/哈尔滨市校车安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803) | 24 | [第 11 条 · 期限余量](数值规则.lean#L456) |
| [哈尔滨市档案管理条例](原文/哈尔滨市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L470) |
| [哈尔滨市殡葬管理条例](原文/哈尔滨市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c) | 37 | [第 31 条 · 罚款区间](数值规则.lean#L483) |
| [哈尔滨市民营企业促进条例](原文/哈尔滨市民营企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797) | 47 | [第 30 条 · 期限余量](数值规则.lean#L496) |
| [哈尔滨市水生态监测条例](原文/哈尔滨市水生态监测条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3) | 34 | [第 29 条 · 罚款区间](数值规则.lean#L512) |
| [哈尔滨市河道管理条例](原文/哈尔滨市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664) | 44 | [第 32 条 · 期限余量](数值规则.lean#L525) |
| [哈尔滨市爱国卫生条例](原文/哈尔滨市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4) | 47 | [第 42 条 · 罚款区间](数值规则.lean#L540) |
| [哈尔滨市生活垃圾分类管理条例](原文/哈尔滨市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde) | 33 | [第 28 条 · 罚款区间](数值规则.lean#L553) |
| [哈尔滨市磨盘山水库饮用水水源保护条例](原文/哈尔滨市磨盘山水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13) | 44 | [第 39 条 · 罚款区间](数值规则.lean#L566) |
| [哈尔滨市社会信用体系建设促进条例](原文/哈尔滨市社会信用体系建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64) | 45 | [第 43 条 · 罚款区间](数值规则.lean#L579) |
| [哈尔滨市立法听证规定](原文/哈尔滨市立法听证规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff) | 51 | [第 36 条 · 期限余量](数值规则.lean#L592) |
| [哈尔滨市违法建设防控和查处条例](原文/哈尔滨市违法建设防控和查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f) | 30 | [第 15 条 · 期限余量](数值规则.lean#L605) |
| [哈尔滨市金上京遗址保护条例](原文/哈尔滨市金上京遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531) | 30 | [第 28 条 · 罚款区间](数值规则.lean#L620) |
| [哈尔滨市雷电灾害防御条例](原文/哈尔滨市雷电灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c) | 26 | [第 22 条 · 罚款区间](数值规则.lean#L639) |
| [哈尔滨市高水平开放促进条例](原文/哈尔滨市高水平开放促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60) | 18 | [18](施行日期.lean#L1) |
| [哈尔滨市东北抗联文化保护传承条例](原文/哈尔滨市东北抗联文化保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48) | 27 | — |
| [哈尔滨市中央大街步行街区条例](原文/哈尔滨市中央大街步行街区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7) | 33 | — |
| [哈尔滨市中小学校用地保护条例](原文/哈尔滨市中小学校用地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c) | 23 | — |
| [哈尔滨市人大常委会关于《哈尔滨市城市规划条例》第七十七条使用问题的解释](原文/哈尔滨市人大常委会关于《哈尔滨市城市规划条例》第七十七条使用问题的解释.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161d00793fa0868) | 待核 | — |
| [哈尔滨市人大常委会关于禁止燃放烟花爆竹的决定](原文/哈尔滨市人大常委会关于禁止燃放烟花爆竹的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9a9530d4784) | 待核 | — |
| [哈尔滨市人民代表大会常务委员会关于机构改革涉及地方性法规规定的行政机关职责调整问题的决定](原文/哈尔滨市人民代表大会常务委员会关于机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b215b0e8c19e4) | 待核 | — |
| [哈尔滨市全民体育健身条例](原文/哈尔滨市全民体育健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597) | 30 | — |
| [哈尔滨市冰雪运动及冰雪运动产业发展促进条例](原文/哈尔滨市冰雪运动及冰雪运动产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872) | 22 | — |
| [哈尔滨市学生身心健康促进条例](原文/哈尔滨市学生身心健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76) | 52 | — |
| [哈尔滨市寒冷季节室外劳动保护规定](原文/哈尔滨市寒冷季节室外劳动保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c210072971559) | 10 | — |
| [哈尔滨市居家养老服务设施条例](原文/哈尔滨市居家养老服务设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4) | 25 | — |
| [哈尔滨市摩托车管理规定](原文/哈尔滨市摩托车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda) | 11 | — |
| [哈尔滨市文明行为促进条例](原文/哈尔滨市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189) | 35 | — |
| [哈尔滨市机动车排气污染防治条例](原文/哈尔滨市机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f14e42b023f) | 待核 | — |
| [哈尔滨市松花江沿江旅游发展促进条例](原文/哈尔滨市松花江沿江旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50) | 43 | — |
| [哈尔滨市燃煤污染防治条例](原文/哈尔滨市燃煤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b6a05d2597e) | 待核 | — |
| [哈尔滨市节约用水条例](原文/哈尔滨市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128850b8d3d01) | 待核 | — |
| [哈尔滨市防止二手烟草烟雾危害条例](原文/哈尔滨市防止二手烟草烟雾危害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b46a82558c2) | 待核 | — |
| [哈尔滨市院前医疗急救条例](原文/哈尔滨市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb) | 28 | — |
