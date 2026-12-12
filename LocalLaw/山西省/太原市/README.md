# 太原市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **87 件**。其中 83 件合计 **3,342 条**，4 件条数待核。已开始 56 件，含 55 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [太原市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01)

按索引 2024-08-09 公布版本，2024-08-09 施行。

> 第四十四条　列入常务委员会会议议程的法规案，经常务委员会会议审议后，应当将法规草案及其起草、修改的说明向社会公布，征求意见。但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见情况应当向社会通报。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](太原市立法条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [太原市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b)

索引公布日 2025-12-02。

> 第五十三条　本条例自2026年5月1日起施行。

[第 53 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [太原市立法条例](原文/太原市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01) | 78 | [44](太原市立法条例.lean#L13) |
| [太原市东西山绿化条例](原文/太原市东西山绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L11) |
| [太原市中小学校幼儿园规划建设条例](原文/太原市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14) | 44 | [第 39 条 · 罚款区间](数值规则.lean#L29) |
| [太原市中小学校教学用地保护办法](原文/太原市中小学校教学用地保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac) | 18 | [第 16 条 · 罚款区间](数值规则.lean#L42) |
| [太原市人民代表大会常务委员会讨论决定重大事项的规定](原文/太原市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5) | 13 | [第 11 条 · 期限余量](数值规则.lean#L55) |
| [太原市住房公积金管理条例](原文/太原市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417) | 43 | [第 19 条 · 期限余量](数值规则.lean#L68) |
| [太原市体育发展条例](原文/太原市体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137) | 58 | [第 53 条 · 期限余量](数值规则.lean#L81) |
| [太原市体育设施建设和管理办法](原文/太原市体育设施建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363) | 26 | [第 22 条 · 期限余量](数值规则.lean#L95) |
| [太原市保护中小学教育环境办法](原文/太原市保护中小学教育环境办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L109) |
| [太原市公园条例](原文/太原市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592) | 51 | [第 45 条 · 罚款区间](数值规则.lean#L122) |
| [太原市兰村泉域水资源保护条例](原文/太原市兰村泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555) | 27 | [第 23 条 · 罚款区间](数值规则.lean#L138) |
| [太原市关于集会游行示威的若干规定](原文/太原市关于集会游行示威的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608) | 27 | [第 12 条 · 期限余量](数值规则.lean#L151) |
| [太原市养犬管理条例](原文/太原市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31) | 63 | [第 38 条 · 期限余量](数值规则.lean#L164) |
| [太原市养老机构条例](原文/太原市养老机构条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07) | 67 | [第 21 条 · 期限余量](数值规则.lean#L178) |
| [太原市农村自建房管理服务条例](原文/太原市农村自建房管理服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61) | 63 | [第 19 条 · 期限余量](数值规则.lean#L191) |
| [太原市医疗急救服务条例](原文/太原市医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6) | 55 | [第 49 条 · 罚款区间](数值规则.lean#L206) |
| [太原市历史文化名城保护条例](原文/太原市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749) | 51 | [第 18 条 · 期限余量](数值规则.lean#L221) |
| [太原市发展新型墙体材料条例](原文/太原市发展新型墙体材料条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204) | 42 | [第 22 条 · 期限余量](数值规则.lean#L237) |
| [太原市古树名木保护条例](原文/太原市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2) | 33 | [第 27 条 · 罚款区间](数值规则.lean#L250) |
| [太原市商业网点管理办法](原文/太原市商业网点管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611) | 25 | [第 18 条 · 罚款区间](数值规则.lean#L263) |
| [太原市城乡建设档案管理条例](原文/太原市城乡建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14) | 32 | [第 16 条 · 期限余量](数值规则.lean#L276) |
| [太原市城乡环境卫生设施管理条例](原文/太原市城乡环境卫生设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5) | 32 | [第 28 条 · 罚款区间](数值规则.lean#L289) |
| [太原市城市供水管理办法](原文/太原市城市供水管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc) | 49 | [第 46 条 · 罚款区间](数值规则.lean#L302) |
| [太原市城市供热管理条例](原文/太原市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef) | 47 | [第 44 条 · 罚款区间](数值规则.lean#L317) |
| [太原市城市地下管网条例](原文/太原市城市地下管网条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03) | 73 | [第 68 条 · 罚款区间](数值规则.lean#L334) |
| [太原市城市房地产交易管理条例](原文/太原市城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b) | 56 | [第 21 条 · 期限余量](数值规则.lean#L347) |
| [太原市城市排水管理条例](原文/太原市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56) | 53 | [第 34 条 · 期限余量](数值规则.lean#L361) |
| [太原市城市桥梁管理条例](原文/太原市城市桥梁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae) | 44 | [第 38 条 · 罚款区间](数值规则.lean#L375) |
| [太原市城市绿化条例](原文/太原市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217) | 55 | [第 20 条 · 期限余量](数值规则.lean#L388) |
| [太原市城市节约用水条例](原文/太原市城市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37) | 31 | [第 29 条 · 罚款区间](数值规则.lean#L402) |
| [太原市城市道路管理条例](原文/太原市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54) | 32 | [第 28 条 · 罚款区间](数值规则.lean#L415) |
| [太原市大气污染防治条例](原文/太原市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538) | 40 | [第 38 条 · 罚款区间](数值规则.lean#L433) |
| [太原市客运出租汽车服务管理条例](原文/太原市客运出租汽车服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530) | 48 | [第 20 条 · 期限余量](数值规则.lean#L446) |
| [太原市市容和环境卫生管理办法](原文/太原市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686) | 62 | [第 53 条 · 罚款区间](数值规则.lean#L459) |
| [太原市户外广告设施设置管理办法](原文/太原市户外广告设施设置管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae) | 37 | [第 32 条 · 罚款区间](数值规则.lean#L472) |
| [太原市文明行为促进条例](原文/太原市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095) | 45 | [第 37 条 · 罚款区间](数值规则.lean#L488) |
| [太原市文物保护和管理办法](原文/太原市文物保护和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc) | 30 | [第 23 条 · 期限余量](数值规则.lean#L501) |
| [太原市晋祠保护条例](原文/太原市晋祠保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae) | 23 | [第 20 条 · 罚款区间](数值规则.lean#L514) |
| [太原市晋祠泉域水资源保护条例](原文/太原市晋祠泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610) | 28 | [第 24 条 · 罚款区间](数值规则.lean#L527) |
| [太原市晋阳湖生态保护与修复条例](原文/太原市晋阳湖生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405) | 37 | [第 35 条 · 罚款区间](数值规则.lean#L540) |
| [太原市机动车和非道路移动机械排气污染防治办法](原文/太原市机动车和非道路移动机械排气污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61) | 42 | [第 35 条 · 罚款区间](数值规则.lean#L553) |
| [太原市森林防火条例](原文/太原市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc) | 50 | [第 41 条 · 罚款区间](数值规则.lean#L566) |
| [太原市殡葬管理办法](原文/太原市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d) | 34 | [第 25 条 · 罚款区间](数值规则.lean#L579) |
| [太原市法律援助条例](原文/太原市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83) | 41 | [第 22 条 · 期限余量](数值规则.lean#L597) |
| [太原市流动人口服务管理条例](原文/太原市流动人口服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221) | 42 | [第 16 条 · 期限余量](数值规则.lean#L611) |
| [太原市物业管理条例](原文/太原市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57) | 66 | [第 22 条 · 期限余量](数值规则.lean#L624) |
| [太原市献血条例](原文/太原市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52) | 50 | [第 45 条 · 罚款区间](数值规则.lean#L644) |
| [太原市生活垃圾分类管理条例](原文/太原市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560) | 45 | [第 43 条 · 罚款区间](数值规则.lean#L657) |
| [太原市电动自行车管理条例](原文/太原市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb) | 46 | [第 15 条 · 期限余量](数值规则.lean#L672) |
| [太原市电梯安全管理条例](原文/太原市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b) | 53 | [53](施行日期.lean#L1) |
| [太原市禁止燃放烟花爆竹的规定](原文/太原市禁止燃放烟花爆竹的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e) | 12 | [第 6 条 · 罚款区间](数值规则.lean#L689) |
| [太原市绿色转型促进条例](原文/太原市绿色转型促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3) | 56 | [第 43 条 · 期限余量](数值规则.lean#L705) |
| [太原市艾滋病性病防治条例](原文/太原市艾滋病性病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60) | 47 | [第 45 条 · 罚款区间](数值规则.lean#L718) |
| [太原市财政投资评审管理条例](原文/太原市财政投资评审管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab) | 17 | [第 10 条 · 期限余量](数值规则.lean#L731) |
| [太原市道路交通安全管理条例](原文/太原市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817) | 77 | [第 68 条 · 罚款区间](数值规则.lean#L750) |
| [太原市雷电灾害防御条例](原文/太原市雷电灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L773) |
| [太原市人民防空工程管理条例](原文/太原市人民防空工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5) | 26 | — |
| [太原市企务公开办法](原文/太原市企务公开办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b) | 11 | — |
| [太原市促进专利转化办法](原文/太原市促进专利转化办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd) | 23 | — |
| [太原市促进文化产业发展条例](原文/太原市促进文化产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0) | 47 | — |
| [太原市促进科技服务业发展办法](原文/太原市促进科技服务业发展办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52) | 22 | — |
| [太原市农业资源综合管理条例](原文/太原市农业资源综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369) | 23 | — |
| [太原市农民专业合作社条例](原文/太原市农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6) | 38 | — |
| [太原市动物和动物产品检疫条例](原文/太原市动物和动物产品检疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd) | 41 | — |
| [太原市区（市）人民代表大会常务委员会街道工作委员会工作条例](原文/太原市区（市）人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405) | 9 | — |
| [太原市博物馆促进条例](原文/太原市博物馆促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d) | 37 | — |
| [太原市城乡社区治理促进条例](原文/太原市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856) | 53 | — |
| [太原市城市更新条例](原文/太原市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c38ea9973fe9) | 待核 | — |
| [太原市城市规划条例](原文/太原市城市规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb) | 51 | — |
| [太原市大数据发展促进条例](原文/太原市大数据发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8) | 32 | — |
| [太原市天然林保护条例](原文/太原市天然林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7) | 29 | — |
| [太原市奖励和保护见义勇为人员条例](原文/太原市奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8) | 24 | — |
| [太原市学前教育管理条例](原文/太原市学前教育管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f) | 41 | — |
| [太原市学校安全条例](原文/太原市学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4) | 57 | — |
| [太原市崛山围山景区建设和管理办法](原文/太原市崛山围山景区建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9) | 31 | — |
| [太原市拥军优属规定](原文/太原市拥军优属规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04) | 29 | — |
| [太原市旅游条例](原文/太原市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc14d0f266643) | 待核 | — |
| [太原市晋阳古城遗址保护管理条例](原文/太原市晋阳古城遗址保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31) | 29 | — |
| [太原市残疾人保障条例](原文/太原市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32) | 55 | — |
| [太原市海绵城市建设管理条例](原文/太原市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b) | 39 | — |
| [太原市生态环境保护条例](原文/太原市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a258ef1565) | 待核 | — |
| [太原市科学技术经费投入和管理条例](原文/太原市科学技术经费投入和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000) | 44 | — |
| [太原市科技资源开放共享条例](原文/太原市科技资源开放共享条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b) | 19 | — |
| [太原市科技风险投资促进条例](原文/太原市科技风险投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d) | 45 | — |
| [太原市终身教育促进条例](原文/太原市终身教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9) | 35 | — |
| [太原市老年人权益保障办法](原文/太原市老年人权益保障办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853) | 41 | — |
| [太原市餐厨废弃物管理条例](原文/太原市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809a976615dd) | 待核 | — |
