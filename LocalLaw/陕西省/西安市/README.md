# 西安市地方性法规

[返回陕西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **85 件**。其中 85 件合计 **4,186 条**，0 件条数待核。已开始 68 件，含 67 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [西安市公共汽车客运条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05)

2024年8月14日市人大常委会通过修改决定，9月27日省人大常委会批准，10月30日公布第二次修正文本。

> 第六十条　交通运输主管部门和运营企业应当建立投诉受理制度，公布受理方式。受理投诉、举报后，应当及时调查、处理，并在接到投诉、举报之日起十个工作日内将处理结果告知投诉、举报人。对不属于职责范围内的事项，及时移送有关部门，并将移交情况告知投诉、举报人。

[第 60 条 · 第二句 · 查看 Lean 形式化](西安市公共汽车客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 只考虑属于本单位职责且已受理的事项。起点是接到投诉或举报之日。
lag 和 afterAcceptance 分别为接到至受理、受理至告知所用的工作日，
由外部按同一日历和计日规则拆分，分界日不重复计入。未判断调查处理是否及时。 -/
def withinNoticeLimit (lag afterAcceptance : Nat) : Prop :=
  lag + afterAcceptance ≤ 10

theorem remainingWindow (lag afterAcceptance : Nat) (h : lag ≤ 10) :
    withinNoticeLimit lag afterAcceptance ↔ afterAcceptance ≤ 10 - lag := by
  unfold withinNoticeLimit
  omega

example : withinNoticeLimit 3 7 ∧ ¬ withinNoticeLimit 3 8 := by
  simp [withinNoticeLimit]
```

</details>

### [西安市知识产权保护和促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce)

索引公布日 2026-10-19。

> 第三十一条　本条例自2026年12月1日起施行。

[第 31 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [西安市公共汽车客运条例](原文/西安市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05) | 73 | [60](西安市公共汽车客运条例.lean#L11) |
| [西安历史文化名城保护条例](原文/西安历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612) | 82 | [第 23 条 · 期限余量](数值规则.lean#L11) |
| [西安城墙保护条例](原文/西安城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b) | 31 | [第 26 条 · 罚款区间](数值规则.lean#L26) |
| [西安市不可移动文物保护条例](原文/西安市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65) | 56 | [第 50 条 · 罚款区间](数值规则.lean#L39) |
| [西安市中小学生人身伤害事故预防与处理条例](原文/西安市中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55) | 40 | [第 35 条 · 罚款区间](数值规则.lean#L52) |
| [西安市企业民主管理条例](原文/西安市企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46) | 55 | [第 48 条 · 罚款区间](数值规则.lean#L66) |
| [西安市住房公积金管理条例](原文/西安市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9) | 51 | [第 15 条 · 期限余量](数值规则.lean#L79) |
| [西安市体育经营活动管理条例](原文/西安市体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3) | 28 | [第 23 条 · 罚款区间](数值规则.lean#L92) |
| [西安市保护消费者合法权益条例](原文/西安市保护消费者合法权益条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f) | 45 | [第 33 条 · 期限余量](数值规则.lean#L105) |
| [西安市公园条例](原文/西安市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c) | 65 | [第 55 条 · 罚款区间](数值规则.lean#L118) |
| [西安市养老服务促进条例](原文/西安市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78) | 76 | [第 70 条 · 罚款区间](数值规则.lean#L131) |
| [西安市出租汽车管理条例](原文/西安市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283) | 62 | [第 16 条 · 期限余量](数值规则.lean#L152) |
| [西安市反餐饮浪费条例](原文/西安市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61) | 37 | [第 31 条 · 罚款区间](数值规则.lean#L166) |
| [西安市古树名木保护条例](原文/西安市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09) | 32 | [第 27 条 · 罚款区间](数值规则.lean#L180) |
| [西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例](原文/西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4) | 30 | [第 23 条 · 罚款区间](数值规则.lean#L193) |
| [西安市土地储备条例](原文/西安市土地储备条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e) | 24 | [第 20 条 · 罚款区间](数值规则.lean#L206) |
| [西安市地方立法条例](原文/西安市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f) | 88 | [第 78 条 · 期限余量](数值规则.lean#L219) |
| [西安市城乡建设档案管理条例](原文/西安市城乡建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263) | 49 | [第 41 条 · 罚款区间](数值规则.lean#L232) |
| [西安市城乡规划条例](原文/西安市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301) | 80 | [第 22 条 · 期限余量](数值规则.lean#L245) |
| [西安市城市供水用水条例](原文/西安市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03) | 56 | [第 48 条 · 罚款区间](数值规则.lean#L265) |
| [西安市城市地下综合管廊条例](原文/西安市城市地下综合管廊条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c) | 40 | [第 19 条 · 期限余量](数值规则.lean#L278) |
| [西安市城市市容和环境卫生管理条例](原文/西安市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87) | 64 | [第 52 条 · 罚款区间](数值规则.lean#L292) |
| [西安市城市房屋使用安全管理条例](原文/西安市城市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c) | 59 | [第 31 条 · 期限余量](数值规则.lean#L305) |
| [西安市城市房屋租赁条例](原文/西安市城市房屋租赁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da) | 41 | [第 9 条 · 期限余量](数值规则.lean#L318) |
| [西安市城市污水处理和再生水利用条例](原文/西安市城市污水处理和再生水利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997) | 49 | [第 42 条 · 罚款区间](数值规则.lean#L331) |
| [西安市城市管理综合行政执法条例](原文/西安市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041) | 42 | [第 33 条 · 期限余量](数值规则.lean#L344) |
| [西安市城市绿化条例](原文/西安市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db) | 52 | [第 43 条 · 罚款区间](数值规则.lean#L357) |
| [西安市城市轨道交通条例](原文/西安市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554) | 72 | [第 47 条 · 期限余量](数值规则.lean#L370) |
| [西安市城市饮用水源污染防治管理条例](原文/西安市城市饮用水源污染防治管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b) | 42 | [第 34 条 · 罚款区间](数值规则.lean#L384) |
| [西安市大气污染防治条例](原文/西安市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b) | 82 | [第 71 条 · 罚款区间](数值规则.lean#L397) |
| [西安市居民住宅区消防安全规定](原文/西安市居民住宅区消防安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be) | 31 | [第 26 条 · 罚款区间](数值规则.lean#L410) |
| [西安市工业节能条例](原文/西安市工业节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6) | 50 | [第 47 条 · 罚款区间](数值规则.lean#L423) |
| [西安市市政工程设施管理条例](原文/西安市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760) | 66 | [第 59 条 · 罚款区间](数值规则.lean#L436) |
| [西安市建筑垃圾管理条例](原文/西安市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa) | 68 | [第 38 条 · 期限余量](数值规则.lean#L449) |
| [西安市建筑装饰装修条例](原文/西安市建筑装饰装修条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e) | 65 | [第 28 条 · 期限余量](数值规则.lean#L462) |
| [西安市建设工程勘察设计管理条例](原文/西安市建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d) | 44 | [第 39 条 · 罚款区间](数值规则.lean#L477) |
| [西安市开发区条例](原文/西安市开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395) | 29 | [第 14 条 · 期限余量](数值规则.lean#L490) |
| [西安市户外广告设置管理条例](原文/西安市户外广告设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d) | 61 | [第 32 条 · 期限余量](数值规则.lean#L504) |
| [西安市扬尘污染防治条例](原文/西安市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf) | 53 | [第 50 条 · 罚款区间](数值规则.lean#L518) |
| [西安市授予荣誉市民称号规定](原文/西安市授予荣誉市民称号规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a98dc352fd) | 10 | [第 5 条 · 期限余量](数值规则.lean#L531) |
| [西安市散装水泥管理条例](原文/西安市散装水泥管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b) | 25 | [第 18 条 · 罚款区间](数值规则.lean#L549) |
| [西安市旅游条例](原文/西安市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb) | 78 | [第 75 条 · 罚款区间](数值规则.lean#L562) |
| [西安市机动车停车条例](原文/西安市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9) | 68 | [第 36 条 · 期限余量](数值规则.lean#L575) |
| [西安市机动车和非道路移动机械排气污染防治条例](原文/西安市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7) | 62 | [第 29 条 · 期限余量](数值规则.lean#L588) |
| [西安市村镇建设条例](原文/西安市村镇建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a) | 56 | [第 23 条 · 期限余量](数值规则.lean#L601) |
| [西安市查处摩托车和非机动车非法载客若干规定](原文/西安市查处摩托车和非机动车非法载客若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176096748fa3b07) | 10 | [第 4 条 · 罚款区间](数值规则.lean#L615) |
| [西安市民用建筑节能条例](原文/西安市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e) | 62 | [第 56 条 · 罚款区间](数值规则.lean#L633) |
| [西安市气象灾害防御条例](原文/西安市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c) | 37 | [第 29 条 · 罚款区间](数值规则.lean#L646) |
| [西安市水环境保护条例](原文/西安市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e) | 74 | [第 63 条 · 罚款区间](数值规则.lean#L659) |
| [西安市流动人口计划生育条例](原文/西安市流动人口计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a) | 36 | [第 17 条 · 期限余量](数值规则.lean#L674) |
| [西安市涉案物品价格鉴证条例](原文/西安市涉案物品价格鉴证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e) | 25 | [第 15 条 · 期限余量](数值规则.lean#L687) |
| [西安市湿地保护条例](原文/西安市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d) | 60 | [第 51 条 · 罚款区间](数值规则.lean#L700) |
| [西安市燃气管理条例](原文/西安市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c) | 65 | [第 20 条 · 期限余量](数值规则.lean#L713) |
| [西安市物业管理条例](原文/西安市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c) | 116 | [第 24 条 · 期限余量](数值规则.lean#L726) |
| [西安市特种行业治安管理条例](原文/西安市特种行业治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e) | 44 | [第 13 条 · 期限余量](数值规则.lean#L740) |
| [西安市环境噪声污染防治条例](原文/西安市环境噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8) | 57 | [第 52 条 · 罚款区间](数值规则.lean#L753) |
| [西安市生活垃圾分类管理条例](原文/西安市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd) | 81 | [第 66 条 · 罚款区间](数值规则.lean#L766) |
| [西安市知识产权保护和促进条例](原文/西安市知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce) | 31 | [31](施行日期.lean#L1) |
| [西安市秦岭生态环境保护条例](原文/西安市秦岭生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281) | 99 | [第 92 条 · 罚款区间](数值规则.lean#L779) |
| [西安市经纪人条例](原文/西安市经纪人条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9) | 26 | [第 21 条 · 罚款区间](数值规则.lean#L792) |
| [西安市统计管理条例](原文/西安市统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685) | 42 | [第 36 条 · 罚款区间](数值规则.lean#L809) |
| [西安市节约用水条例](原文/西安市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e) | 49 | [第 43 条 · 罚款区间](数值规则.lean#L823) |
| [西安市道路交通安全条例](原文/西安市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a) | 67 | [第 21 条 · 期限余量](数值规则.lean#L836) |
| [西安市销售燃放烟花爆竹安全管理条例](原文/西安市销售燃放烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284916dd081a) | 20 | [第 16 条 · 罚款区间](数值规则.lean#L850) |
| [西安市限制养犬条例](原文/西安市限制养犬条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58) | 62 | [第 39 条 · 期限余量](数值规则.lean#L863) |
| [西安市集中供热条例](原文/西安市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8) | 80 | [第 67 条 · 罚款区间](数值规则.lean#L876) |
| [西安市预算审查监督条例](原文/西安市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9) | 35 | [第 30 条 · 期限余量](数值规则.lean#L889) |
| [西安市黑河引水系统保护条例](原文/西安市黑河引水系统保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6) | 37 | [第 28 条 · 罚款区间](数值规则.lean#L902) |
| [西安市中等职业技术教育条例](原文/西安市中等职业技术教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00) | 41 | — |
| [西安市会展业促进条例](原文/西安市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a) | 47 | — |
| [西安市地下水条例](原文/西安市地下水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b) | 35 | — |
| [西安市外商投资企业和私人投资企业工会条例](原文/西安市外商投资企业和私人投资企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1) | 39 | — |
| [西安市改革创新促进条例](原文/西安市改革创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9) | 29 | — |
| [西安市敬老优待规定](原文/西安市敬老优待规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa) | 17 | — |
| [西安市文明行为促进条例](原文/西安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04) | 56 | — |
| [西安市档案管理条例](原文/西安市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93) | 45 | — |
| [西安市灞河重点区域风貌管控条例](原文/西安市灞河重点区域风貌管控条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c) | 24 | — |
| [西安市献血条例](原文/西安市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3) | 28 | — |
| [西安市社会急救医疗条例](原文/西安市社会急救医疗条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d) | 31 | — |
| [西安市科技创新促进条例](原文/西安市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9) | 64 | — |
| [西安市税收保障条例](原文/西安市税收保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110) | 32 | — |
| [西安市股份合作制企业条例](原文/西安市股份合作制企业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c) | 45 | — |
| [西安市蔬菜基地管理条例](原文/西安市蔬菜基地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58) | 28 | — |
| [西安市行政审批中介服务规定](原文/西安市行政审批中介服务规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd) | 18 | — |
| [西安市预防和制止家庭暴力条例](原文/西安市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49) | 23 | — |
