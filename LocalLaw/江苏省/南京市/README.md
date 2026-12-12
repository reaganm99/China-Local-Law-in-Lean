# 南京市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **93 件**。其中 92 件合计 **4,406 条**，1 件条数待核。已开始 73 件，含 74 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [南京市轨道交通条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202504/t20250407_1191870.shtml)

2025年2月26日市人大常委会修订，3月27日省人大常委会批准，7月1日起施行。

> 第四十一条　列车因故延误或者需要调整首末班车时间，应当通过车站、列车广播系统或者媒体等有效手段及时告知乘客和公众。
> 轨道交通运行过程中发生故障影响运行的，轨道交通经营单位应当组织力量及时排除故障，恢复运行。暂时无法恢复运行的，轨道交通经营单位应当组织乘客疏散和换乘，并及时向市交通运输行政主管部门报告。轨道交通因故障不能正常运行十五分钟以上的，乘客可以要求轨道交通经营单位出具延误证明。

[第 41 条 · 第二款末句 · 查看 Lean 形式化](南京市轨道交通条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第四十一条第二款末句所列的要求出具延误证明条件。 -/
def certificate (faultStop : Prop) (seconds : Nat) : Prop :=
  faultStop ∧ 15 * 60 ≤ seconds

theorem certificateBoundary (seconds : Nat) :
    (¬ certificate True seconds ∧ certificate True (seconds + 1)) ↔ seconds = 899 := by
  simp only [certificate, true_and]
  omega

example : certificate True 900 := ⟨trivial, by decide⟩
```

</details>

> 第四十三条　轨道交通经营单位应当合理设置自动售票设施、具备人工售票功能的客服中心。
> 乘客应当持有效车票或者有效证件乘车，不得无票、持无效车票或者无效证件、冒用他人乘车证件或者持伪造证件乘车，并接受轨道交通经营单位的票务稽查。持单程票的乘客在出站时应当将车票交还。乘客越站乘车的，应当补交超过部分的票款。
> 轨道交通因故障不能正常运行的，轨道交通经营单位应当按照原票价退还票款。

[第 43 条 · 第三款 · 查看 Lean 形式化](南京市轨道交通条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第四十三条第三款所列的按原票价退款义务。 -/
def refund (faultStop : Prop) : Prop := faultStop

theorem refundWithoutCertificate (faultStop : Prop) (seconds : Nat) :
    (refund faultStop ∧ ¬ certificate faultStop seconds) ↔ faultStop ∧ seconds < 900 := by
  by_cases h : faultStop <;> simp [refund, certificate, h]

example : refund True ∧ ¬ certificate True 899 := by simp [refund, certificate]
```

</details>

> 第六十三条　违反本条例第四十三条第二款规定，乘客无票、持无效车票或者无效证件乘车的，轨道交通经营单位可以按照乘客实际乘车站点补收票款，乘客无法证实起始站点的，可以按照线网最高票价补收票款；乘客冒用他人乘车证件乘坐列车的，轨道交通经营单位可以加收线网最高票价二倍以上十倍以下票款；乘客持伪造证件乘坐列车的，轨道交通经营单位应当向公安机关报告，并可以加收线网最高票价五倍以上十倍以下票款。
> 乘客有冒用他人证件、使用伪造证件乘车和其他逃票行为三次以上的，逃票信息可以依法计入个人信用记录。

[第 63 条 · 第一款后段 · 查看 Lean 形式化](南京市轨道交通条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六十三条第一款。只比较自愿选择行使加收权时的加收幅度，金额单位为分。
不含一般补收票款与伪造证件分支中另有的报告义务。 -/
def borrowed (fare extra : Nat) : Prop := 2 * fare ≤ extra ∧ extra ≤ 10 * fare
def forged (fare extra : Nat) : Prop := 5 * fare ≤ extra ∧ extra ≤ 10 * fare

theorem commonSurcharge (fare extra : Nat) :
    (borrowed fare extra ∧ forged fare extra) ↔ 5 * fare ≤ extra ∧ extra ≤ 10 * fare := by
  unfold borrowed forged
  omega

example : borrowed 800 1600 ∧ ¬ forged 800 1600 := by simp [borrowed, forged]
```

</details>

### [南京市家政服务条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb)

索引公布日 2026-04-10。

> 第三十八条　本条例自2026年7月1日起施行。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [南京市轨道交通条例](原文/南京市轨道交通条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202504/t20250407_1191870.shtml) | 69 | [41](南京市轨道交通条例.lean#L15) · [43](南京市轨道交通条例.lean#L31) · [63](南京市轨道交通条例.lean#L46) |
| [南京历史文化名城保护条例](原文/南京历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f) | 56 | [第 51 条 · 罚款区间](数值规则.lean#L11) |
| [南京城墙保护条例](原文/南京城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e) | 40 | [第 35 条 · 罚款区间](数值规则.lean#L24) |
| [南京市中小学幼儿园用地保护条例](原文/南京市中小学幼儿园用地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781) | 29 | [第 23 条 · 期限余量](数值规则.lean#L37) |
| [南京市中山陵园风景区保护和管理条例](原文/南京市中山陵园风景区保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff) | 31 | [第 27 条 · 罚款区间](数值规则.lean#L50) |
| [南京市人民代表大会常务委员会讨论决定重大事项的规定](原文/南京市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65) | 18 | [第 9 条 · 期限余量](数值规则.lean#L65) |
| [南京市住宅物业管理条例](原文/南京市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37) | 89 | [第 25 条 · 期限余量](数值规则.lean#L78) |
| [南京市住房公积金管理条例](原文/南京市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5) | 50 | [第 13 条 · 期限余量](数值规则.lean#L93) |
| [南京市体育经营活动管理条例](原文/南京市体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe) | 20 | [第 12 条 · 期限余量](数值规则.lean#L106) |
| [南京市供水和节约用水管理条例](原文/南京市供水和节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd) | 56 | [第 50 条 · 罚款区间](数值规则.lean#L122) |
| [南京市促进技术转移条例](原文/南京市促进技术转移条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db) | 60 | [第 57 条 · 罚款区间](数值规则.lean#L135) |
| [南京市公共客运管理条例](原文/南京市公共客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9) | 72 | [第 28 条 · 期限余量](数值规则.lean#L148) |
| [南京市公路路政管理条例](原文/南京市公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f) | 37 | [第 28 条 · 罚款区间](数值规则.lean#L161) |
| [南京市养犬管理条例](原文/南京市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779) | 53 | [第 13 条 · 期限余量](数值规则.lean#L174) |
| [南京市养老服务条例](原文/南京市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499) | 74 | [第 72 条 · 罚款区间](数值规则.lean#L187) |
| [南京市农村公路条例](原文/南京市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11) | 41 | [第 40 条 · 罚款区间](数值规则.lean#L203) |
| [南京市农田水利条例](原文/南京市农田水利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L216) |
| [南京市制定地方性法规条例](原文/南京市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3) | 79 | [第 60 条 · 期限余量](数值规则.lean#L229) |
| [南京市动物重大疫病免疫条例](原文/南京市动物重大疫病免疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L244) |
| [南京市南朝陵墓石刻保护条例](原文/南京市南朝陵墓石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L257) |
| [南京市商品交易市场管理条例](原文/南京市商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971) | 49 | [第 44 条 · 罚款区间](数值规则.lean#L271) |
| [南京市固体废物污染环境防治条例](原文/南京市固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df) | 61 | [第 57 条 · 罚款区间](数值规则.lean#L284) |
| [南京市地下文物保护条例](原文/南京市地下文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289) | 38 | [第 33 条 · 罚款区间](数值规则.lean#L297) |
| [南京市地名管理条例](原文/南京市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a) | 45 | [第 16 条 · 期限余量](数值规则.lean#L310) |
| [南京市城乡居民最低生活保障条例](原文/南京市城乡居民最低生活保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77) | 36 | [第 21 条 · 期限余量](数值规则.lean#L323) |
| [南京市城市治理条例](原文/南京市城市治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9) | 86 | [第 70 条 · 期限余量](数值规则.lean#L337) |
| [南京市城市绿化条例](原文/南京市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e) | 59 | [第 44 条 · 期限余量](数值规则.lean#L351) |
| [南京市城市道路设施管理条例](原文/南京市城市道路设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456) | 37 | [第 29 条 · 罚款区间](数值规则.lean#L370) |
| [南京市大气污染防治条例](原文/南京市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6) | 60 | [第 55 条 · 罚款区间](数值规则.lean#L383) |
| [南京市夫子庙秦淮风光带风景名胜区条例](原文/南京市夫子庙秦淮风光带风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a) | 64 | [第 42 条 · 期限余量](数值规则.lean#L396) |
| [南京市奖励和保护见义勇为人员条例](原文/南京市奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f) | 47 | [第 14 条 · 期限余量](数值规则.lean#L415) |
| [南京市安全生产条例](原文/南京市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4) | 64 | [第 56 条 · 罚款区间](数值规则.lean#L429) |
| [南京市家政服务条例](原文/南京市家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb) | 38 | [38](施行日期.lean#L1) |
| [南京市律师社会责任与执业保障条例](原文/南京市律师社会责任与执业保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365) | 47 | [第 30 条 · 期限余量](数值规则.lean#L442) |
| [南京市房屋使用安全管理条例](原文/南京市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f) | 74 | [第 26 条 · 期限余量](数值规则.lean#L457) |
| [南京市技术市场促进条例](原文/南京市技术市场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c) | 36 | [第 30 条 · 期限余量](数值规则.lean#L471) |
| [南京市排水条例](原文/南京市排水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e) | 55 | [第 21 条 · 期限余量](数值规则.lean#L485) |
| [南京市政府投资建设项目审计监督条例](原文/南京市政府投资建设项目审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe) | 28 | [第 23 条 · 罚款区间](数值规则.lean#L500) |
| [南京市教育督导条例](原文/南京市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22) | 35 | [第 23 条 · 期限余量](数值规则.lean#L513) |
| [南京市旅游市场管理条例](原文/南京市旅游市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L534) |
| [南京市旅游条例](原文/南京市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38) | 64 | [第 60 条 · 罚款区间](数值规则.lean#L547) |
| [南京市未成年人保护条例](原文/南京市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0) | 67 | [第 50 条 · 期限余量](数值规则.lean#L560) |
| [南京市档案条例](原文/南京市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4) | 31 | [第 18 条 · 期限余量](数值规则.lean#L575) |
| [南京市森林消防条例](原文/南京市森林消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L588) |
| [南京市残疾人保障条例](原文/南京市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8) | 59 | [第 55 条 · 罚款区间](数值规则.lean#L605) |
| [南京市民用建筑节能条例](原文/南京市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7) | 51 | [第 20 条 · 期限余量](数值规则.lean#L619) |
| [南京市水库保护条例](原文/南京市水库保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134) | 48 | [第 44 条 · 罚款区间](数值规则.lean#L633) |
| [南京市水环境保护条例](原文/南京市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2) | 47 | [第 45 条 · 罚款区间](数值规则.lean#L646) |
| [南京市汤山旅游资源保护条例](原文/南京市汤山旅游资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7) | 45 | [第 39 条 · 罚款区间](数值规则.lean#L660) |
| [南京市流动人口服务管理条例](原文/南京市流动人口服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f) | 45 | [第 16 条 · 期限余量](数值规则.lean#L675) |
| [南京市消防条例](原文/南京市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc) | 76 | [第 63 条 · 期限余量](数值规则.lean#L688) |
| [南京市渔业资源保护条例](原文/南京市渔业资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1) | 37 | [第 35 条 · 罚款区间](数值规则.lean#L702) |
| [南京市湿地保护条例](原文/南京市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6) | 47 | [第 44 条 · 罚款区间](数值规则.lean#L715) |
| [南京市燃气管理条例](原文/南京市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098) | 52 | [第 30 条 · 期限余量](数值规则.lean#L728) |
| [南京市献血条例](原文/南京市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7) | 40 | [第 35 条 · 罚款区间](数值规则.lean#L745) |
| [南京市玄武湖景区保护条例](原文/南京市玄武湖景区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac) | 40 | [第 29 条 · 期限余量](数值规则.lean#L758) |
| [南京市生活垃圾管理条例](原文/南京市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d) | 55 | [第 49 条 · 罚款区间](数值规则.lean#L777) |
| [南京市电梯安全条例](原文/南京市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c) | 64 | [第 43 条 · 期限余量](数值规则.lean#L790) |
| [南京市社会信用条例](原文/南京市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424) | 76 | [第 73 条 · 罚款区间](数值规则.lean#L804) |
| [南京市管线管理条例](原文/南京市管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83) | 60 | [第 32 条 · 期限余量](数值规则.lean#L817) |
| [南京市红色文化资源保护利用条例](原文/南京市红色文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590) | 46 | [第 40 条 · 罚款区间](数值规则.lean#L831) |
| [南京市老山景区保护条例](原文/南京市老山景区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b) | 41 | [第 39 条 · 罚款区间](数值规则.lean#L844) |
| [南京市航道管理条例](原文/南京市航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866) | 52 | [第 47 条 · 罚款区间](数值规则.lean#L859) |
| [南京市道路交通安全条例](原文/南京市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc) | 77 | [第 72 条 · 罚款区间](数值规则.lean#L872) |
| [南京市遗体和器官捐献条例](原文/南京市遗体和器官捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587) | 38 | [第 32 条 · 罚款区间](数值规则.lean#L885) |
| [南京市邮政条例](原文/南京市邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95) | 50 | [第 33 条 · 期限余量](数值规则.lean#L898) |
| [南京市长江桥梁隧道条例](原文/南京市长江桥梁隧道条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec) | 61 | [第 58 条 · 罚款区间](数值规则.lean#L914) |
| [南京市防洪堤保护管理条例](原文/南京市防洪堤保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L927) |
| [南京市院前医疗急救条例](原文/南京市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd) | 51 | [第 42 条 · 罚款区间](数值规则.lean#L940) |
| [南京市雨花台烈士陵园保护条例](原文/南京市雨花台烈士陵园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30) | 44 | [第 39 条 · 罚款区间](数值规则.lean#L953) |
| [南京市非物质文化遗产保护条例](原文/南京市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19) | 33 | [第 31 条 · 罚款区间](数值规则.lean#L968) |
| [南京市预防职务犯罪条例](原文/南京市预防职务犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3) | 30 | [第 22 条 · 期限余量](数值规则.lean#L981) |
| [南京市鼓励和保护台湾同胞投资条例](原文/南京市鼓励和保护台湾同胞投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0) | 45 | [第 11 条 · 期限余量](数值规则.lean#L994) |
| [南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定](原文/南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991) | 35 | — |
| [南京市人民代表大会常务委员会关于南京江北新区行政管理事项的决定](原文/南京市人民代表大会常务委员会关于南京江北新区行政管理事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282997936c71) | 待核 | — |
| [南京市人民代表大会议事规则](原文/南京市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380) | 68 | — |
| [南京市企业国有资产监督管理条例](原文/南京市企业国有资产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b) | 25 | — |
| [南京市促进中医药传承创新发展条例](原文/南京市促进中医药传承创新发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57) | 47 | — |
| [南京市关于禁止燃放烟花爆竹的规定](原文/南京市关于禁止燃放烟花爆竹的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904) | 15 | — |
| [南京市华侨权益保护条例](原文/南京市华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013) | 24 | — |
| [南京市国土空间规划条例](原文/南京市国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d) | 64 | — |
| [南京市国家公祭保障条例](原文/南京市国家公祭保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7) | 45 | — |
| [南京市城市数字治理若干规定](原文/南京市城市数字治理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475) | 27 | — |
| [南京市妇女权益保障条例](原文/南京市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1) | 55 | — |
| [南京市志愿服务条例](原文/南京市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15) | 32 | — |
| [南京市授予荣誉市民称号条例](原文/南京市授予荣誉市民称号条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24) | 15 | — |
| [南京市文明行为促进条例](原文/南京市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c) | 50 | — |
| [南京市知识产权促进和保护条例](原文/南京市知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767) | 54 | — |
| [南京市社会治理促进条例](原文/南京市社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db) | 66 | — |
| [南京市科学技术协会条例](原文/南京市科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995) | 16 | — |
| [南京市科学技术普及条例](原文/南京市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c) | 44 | — |
| [南京市科学技术进步条例](原文/南京市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07) | 74 | — |
| [南京市长江岸线保护条例](原文/南京市长江岸线保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226) | 56 | — |
