# 长沙市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **53 件**。其中 51 件合计 **1,932 条**，2 件条数待核。已开始 35 件，含 34 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [长沙市轨道交通条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3)

2026年4月28日市人大常委会通过修改决定，5月29日省人大常委会批准，6月11日公布修正文本。

> 第五十三条　轨道交通运营单位应当在轨道交通车站、列车内的明显位置公布市交通运输行政主管部门及本单位的投诉受理电话、通信地址和电子邮件信箱，方便乘客投诉和社会监督。
> 轨道交通运营单位对乘客投诉应当及时答复；需要调查的，轨道交通运营单位应当自受理投诉之日起十个工作日内作出答复。乘客对答复有异议的，可以向市交通运输行政主管部门申诉。
> 市交通运输行政主管部门应当自受理乘客投诉或者申诉之日起十个工作日内作出答复。
> 轨道交通运营单位应当将乘客投诉及处理情况汇总，并定期向市交通运输行政主管部门报告。

[第 53 条 · 第二、三款 · 查看 Lean 形式化](长沙市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 假定投诉需要调查，且乘客对运营单位的答复有异议，申诉也已受理。
两个工作日数由各自受理起点算至各自答复之日，不含乘客考虑是否申诉的时间。
本模型只检验明确写出的天数，不把一般的“及时答复”统一换算为十个工作日。 -/
def complaintOnTime (workdays : Nat) : Prop := workdays ≤ 10
def appealOnTime (workdays : Nat) : Prop := workdays ≤ 10

theorem bothReplies (complaint appeal : Nat) :
    complaintOnTime complaint ∧ appealOnTime appeal ↔ max complaint appeal ≤ 10 := by
  unfold complaintOnTime appealOnTime
  omega

example : complaintOnTime 10 ∧ appealOnTime 10 := by
  simp [complaintOnTime, appealOnTime]
example : ¬ (complaintOnTime 9 ∧ appealOnTime 11) := by
  simp [complaintOnTime, appealOnTime]
```

</details>

### [长沙市会展业促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5)

索引公布日 2026-08-17。

> 第二十九条　本条例自2026年9月28日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260928 day

theorem boundary : ¬ started 20260927 ∧ started 20260928 := by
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
| [长沙市轨道交通条例](原文/长沙市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3) | 77 | [53](长沙市轨道交通条例.lean#L11) |
| [岳麓山风景名胜区保护条例](原文/岳麓山风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5) | 32 | [第 27 条 · 罚款区间](数值规则.lean#L11) |
| [长沙市人民代表大会及其常务委员会制定地方性法规条例](原文/长沙市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67) | 60 | [第 42 条 · 期限余量](数值规则.lean#L24) |
| [长沙市会展业促进条例](原文/长沙市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5) | 29 | [29](施行日期.lean#L1) |
| [长沙市住房公积金管理条例](原文/长沙市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc) | 55 | [第 16 条 · 期限余量](数值规则.lean#L37) |
| [长沙市关于集会游行示威的规定](原文/长沙市关于集会游行示威的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3) | 23 | [第 8 条 · 期限余量](数值规则.lean#L50) |
| [长沙市养犬管理条例](原文/长沙市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc) | 53 | [第 52 条 · 期限余量](数值规则.lean#L63) |
| [长沙市农村村民住宅建设管理条例](原文/长沙市农村村民住宅建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a) | 44 | [第 18 条 · 期限余量](数值规则.lean#L76) |
| [长沙市历史文化名城保护条例](原文/长沙市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L91) |
| [长沙市城乡建设档案管理条例](原文/长沙市城乡建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L104) |
| [长沙市城市供水用水管理条例](原文/长沙市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c) | 54 | [第 27 条 · 期限余量](数值规则.lean#L117) |
| [长沙市城市公共客运条例](原文/长沙市城市公共客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6) | 67 | [第 59 条 · 罚款区间](数值规则.lean#L134) |
| [长沙市城市地下管线工程档案管理条例](原文/长沙市城市地下管线工程档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380) | 28 | [第 23 条 · 罚款区间](数值规则.lean#L150) |
| [长沙市城市地下管线管理条例](原文/长沙市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b) | 50 | [第 46 条 · 罚款区间](数值规则.lean#L163) |
| [长沙市城市市容和环境卫生管理办法](原文/长沙市城市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20) | 54 | [第 44 条 · 罚款区间](数值规则.lean#L176) |
| [长沙市城市桥梁隧道安全管理条例](原文/长沙市城市桥梁隧道安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe) | 33 | [第 27 条 · 罚款区间](数值规则.lean#L189) |
| [长沙市城市管理条例](原文/长沙市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da) | 47 | [第 36 条 · 期限余量](数值规则.lean#L202) |
| [长沙市城市绿化条例](原文/长沙市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85) | 51 | [第 47 条 · 罚款区间](数值规则.lean#L215) |
| [长沙市城市道路车辆通行若干规定](原文/长沙市城市道路车辆通行若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939) | 25 | [第 19 条 · 罚款区间](数值规则.lean#L230) |
| [长沙市文明行为促进条例](原文/长沙市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd) | 41 | [第 34 条 · 罚款区间](数值规则.lean#L249) |
| [长沙市机动车和非道路移动机械排放污染防治条例](原文/长沙市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L262) |
| [长沙市殡葬管理条例](原文/长沙市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4) | 42 | [第 24 条 · 期限余量](数值规则.lean#L275) |
| [长沙市水资源管理条例](原文/长沙市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26) | 47 | [第 43 条 · 罚款区间](数值规则.lean#L291) |
| [长沙市沩山风景名胜区条例](原文/长沙市沩山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15) | 43 | [第 39 条 · 罚款区间](数值规则.lean#L304) |
| [长沙市湘江流域水污染防治条例](原文/长沙市湘江流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55) | 46 | [第 44 条 · 罚款区间](数值规则.lean#L317) |
| [长沙市湿地保护条例](原文/长沙市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad) | 27 | [第 25 条 · 罚款区间](数值规则.lean#L331) |
| [长沙市灰汤地热资源保护条例](原文/长沙市灰汤地热资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f) | 36 | [第 31 条 · 罚款区间](数值规则.lean#L344) |
| [长沙市炭河里遗址保护条例](原文/长沙市炭河里遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L357) |
| [长沙市烟花爆竹安全生产与产业引导条例](原文/长沙市烟花爆竹安全生产与产业引导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db) | 47 | [第 45 条 · 罚款区间](数值规则.lean#L370) |
| [长沙市燃气管理条例](原文/长沙市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205) | 48 | [第 28 条 · 期限余量](数值规则.lean#L383) |
| [长沙市生活垃圾管理条例](原文/长沙市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d) | 64 | [第 59 条 · 罚款区间](数值规则.lean#L396) |
| [长沙市知识产权保护若干规定](原文/长沙市知识产权保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530) | 15 | [第 14 条 · 期限余量](数值规则.lean#L409) |
| [长沙市行政执法监督条例](原文/长沙市行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc) | 18 | [第 10 条 · 期限余量](数值规则.lean#L424) |
| [长沙市院前医疗急救管理条例](原文/长沙市院前医疗急救管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907) | 39 | [第 32 条 · 罚款区间](数值规则.lean#L439) |
| [长沙市餐饮业油烟污染防治若干规定](原文/长沙市餐饮业油烟污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec3a5f5e) | 11 | [第 9 条 · 罚款区间](数值规则.lean#L452) |
| [浏阳河管理条例](原文/浏阳河管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d) | 22 | — |
| [长沙市人民代表大会常务委员会立法听证办法](原文/长沙市人民代表大会常务委员会立法听证办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926) | 30 | — |
| [长沙市促进工程机械产业发展条例](原文/长沙市促进工程机械产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51) | 17 | — |
| [长沙市公路管理规定](原文/长沙市公路管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1) | 28 | — |
| [长沙市城市中小学校幼儿园规划建设管理条例](原文/长沙市城市中小学校幼儿园规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02) | 22 | — |
| [长沙市大围山区域生态和人文资源保护条例](原文/长沙市大围山区域生态和人文资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1) | 55 | — |
| [长沙市居家养老服务条例](原文/长沙市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2) | 48 | — |
| [长沙市平安建设条例](原文/长沙市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644) | 52 | — |
| [长沙市征地补偿安置若干规定](原文/长沙市征地补偿安置若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650) | 15 | — |
| [长沙市慈善事业促进条例](原文/长沙市慈善事业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90) | 28 | — |
| [长沙市房屋安全管理条例](原文/长沙市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820739d6212) | 待核 | — |
| [长沙市株树桥水库饮用水水源保护条例](原文/长沙市株树桥水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe) | 29 | — |
| [长沙市档案管理若干规定](原文/长沙市档案管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44) | 16 | — |
| [长沙市爱国卫生工作若干规定](原文/长沙市爱国卫生工作若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56) | 14 | — |
| [长沙市自动驾驶汽车发展条例](原文/长沙市自动驾驶汽车发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4) | 36 | — |
| [长沙市蔬菜基地管理条例](原文/长沙市蔬菜基地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877) | 31 | — |
| [长沙铜官窑遗址保护条例](原文/长沙铜官窑遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684) | 36 | — |
| [长沙高新技术产业开发区条例](原文/长沙高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827d0126a97) | 待核 | — |
