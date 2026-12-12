# 无锡市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **76 件**。其中 74 件合计 **3,572 条**，2 件条数待核。已开始 50 件，含 50 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [无锡市轨道交通条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191547.shtml)

2020年8月27日市人大常委会通过修正决定，9月25日省人大常委会批准。

> 第三十七条　轨道交通发生故障或者发现存在影响轨道交通运营安全的隐患时，轨道交通经营单位应当采取相应措施，排除障碍、恢复安全运营。
> 无法及时恢复安全运营的，轨道交通经营单位应当组织乘客疏散和换乘，并向社会公布，同时报告市交通运输部门。乘客有权持有效乘车票证要求轨道交通经营单位按照原票价退还票款。

[第 37 条 · 第一、二款中的退票条件 · 查看 Lean 形式化](无锡市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十七条。按第二款接续第一款两类起因的读法建模。
hazard 限于已发现的影响运营安全的隐患。cannotResume 表示无法及时恢复安全运营，
不擅自给“及时”设置分钟数。只讨论持有效票证要求按原票价退款的权利。 -/
def refundRequest (fault hazard cannotResume validTicket : Prop) : Prop :=
  (fault ∨ hazard) ∧ cannotResume ∧ validTicket

theorem hazardWithoutFault (fault hazard cannotResume validTicket : Prop) (h : ¬ fault) :
    refundRequest fault hazard cannotResume validTicket ↔ hazard ∧ cannotResume ∧ validTicket := by
  simp [refundRequest, h]

example : refundRequest False True True True := by simp [refundRequest]
```

</details>

> 第三十八条　轨道交通经营单位应当建立乘客投诉受理制度，及时受理乘客投诉。对受理的乘客投诉，轨道交通经营单位应当在七个工作日内处理完毕，并将处理结果告知乘客。
> 轨道交通运营主管部门应当建立乘客投诉受理处理制度，及时受理乘客投诉。对乘客投诉自受理之日起十五个工作日内，应当将处理结果告知乘客。

[第 38 条 · 第一、二款中的工作日期限 · 查看 Lean 形式化](无锡市轨道交通条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十八条。分别以各自受理为起点，工作日天数由外部日历和计日规则提供。
只比较经营单位处理投诉和主管部门告知处理结果的时限，不合并为一个期限。 -/
def operatorWindow (workDays : Nat) : Prop := workDays ≤ 7
def regulatorWindow (workDays : Nat) : Prop := workDays ≤ 15

theorem replyWindows (days : Nat) :
    (¬ operatorWindow days ∧ regulatorWindow days) ↔ 8 ≤ days ∧ days ≤ 15 := by
  unfold operatorWindow regulatorWindow
  omega

example : ¬ operatorWindow 8 ∧ regulatorWindow 8 := by simp [operatorWindow, regulatorWindow]
```

</details>

### [无锡市水资源节约利用条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a)

索引公布日 2026-10-20。

> 第三十八条　本条例自2026年12月1日起施行。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [无锡市轨道交通条例](原文/无锡市轨道交通条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191547.shtml) | 63 | [37](无锡市轨道交通条例.lean#L11) · [38](无锡市轨道交通条例.lean#L28) |
| [无锡市不动产登记条例](原文/无锡市不动产登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134) | 71 | [第 17 条 · 期限余量](数值规则.lean#L11) |
| [无锡市产品质量监督管理条例](原文/无锡市产品质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f) | 41 | [第 31 条 · 罚款区间](数值规则.lean#L25) |
| [无锡市企业工资集体协商条例](原文/无锡市企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb) | 51 | [第 26 条 · 期限余量](数值规则.lean#L38) |
| [无锡市优化营商环境条例](原文/无锡市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60) | 87 | [第 42 条 · 期限余量](数值规则.lean#L51) |
| [无锡市体育经营活动管理条例](原文/无锡市体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2) | 25 | [第 11 条 · 期限余量](数值规则.lean#L65) |
| [无锡市供水条例](原文/无锡市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07) | 65 | [第 57 条 · 罚款区间](数值规则.lean#L79) |
| [无锡市促进中小企业转型发展条例](原文/无锡市促进中小企业转型发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81) | 50 | [第 48 条 · 期限余量](数值规则.lean#L92) |
| [无锡市公共交通条例](原文/无锡市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf) | 64 | [第 55 条 · 罚款区间](数值规则.lean#L106) |
| [无锡市公路条例](原文/无锡市公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5) | 67 | [第 62 条 · 罚款区间](数值规则.lean#L119) |
| [无锡市养犬管理条例](原文/无锡市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003) | 45 | [第 15 条 · 期限余量](数值规则.lean#L132) |
| [无锡市出租汽车管理条例](原文/无锡市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2) | 46 | [第 40 条 · 罚款区间](数值规则.lean#L151) |
| [无锡市制定地方性法规条例](原文/无锡市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a) | 63 | [第 50 条 · 期限余量](数值规则.lean#L164) |
| [无锡市发展规划条例](原文/无锡市发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f) | 39 | [第 22 条 · 期限余量](数值规则.lean#L178) |
| [无锡市和美乡村条例](原文/无锡市和美乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7) | 67 | [第 10 条 · 期限余量](数值规则.lean#L192) |
| [无锡市地名管理条例](原文/无锡市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2) | 59 | [第 23 条 · 期限余量](数值规则.lean#L207) |
| [无锡市城市照明条例](原文/无锡市城市照明条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783) | 51 | [第 45 条 · 罚款区间](数值规则.lean#L221) |
| [无锡市城市绿化管理条例](原文/无锡市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389) | 41 | [第 24 条 · 期限余量](数值规则.lean#L234) |
| [无锡市城市道路管理条例](原文/无锡市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90) | 45 | [第 23 条 · 期限余量](数值规则.lean#L247) |
| [无锡市外送快餐卫生管理规定](原文/无锡市外送快餐卫生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L262) |
| [无锡市大运河梁溪河滨水公共空间条例](原文/无锡市大运河梁溪河滨水公共空间条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671) | 50 | [第 46 条 · 罚款区间](数值规则.lean#L281) |
| [无锡市奖励和保护见义勇为人员条例](原文/无锡市奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05) | 60 | [第 18 条 · 期限余量](数值规则.lean#L294) |
| [无锡市安全生产条例](原文/无锡市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693) | 84 | [第 78 条 · 罚款区间](数值规则.lean#L307) |
| [无锡市居家养老服务条例](原文/无锡市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7) | 58 | [第 55 条 · 罚款区间](数值规则.lean#L320) |
| [无锡市市容和环境卫生管理条例](原文/无锡市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9) | 54 | [第 51 条 · 罚款区间](数值规则.lean#L334) |
| [无锡市建筑垃圾管理条例](原文/无锡市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8) | 42 | [第 40 条 · 罚款区间](数值规则.lean#L347) |
| [无锡市建设工程安全生产管理条例](原文/无锡市建设工程安全生产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394) | 55 | [第 52 条 · 罚款区间](数值规则.lean#L361) |
| [无锡市建设工程质量管理条例](原文/无锡市建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31) | 73 | [第 66 条 · 罚款区间](数值规则.lean#L374) |
| [无锡市房屋安全管理条例](原文/无锡市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b) | 53 | [第 26 条 · 期限余量](数值规则.lean#L387) |
| [无锡市排水管理条例](原文/无锡市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7) | 47 | [第 14 条 · 期限余量](数值规则.lean#L401) |
| [无锡市教育督导条例](原文/无锡市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186) | 31 | [第 19 条 · 期限余量](数值规则.lean#L415) |
| [无锡市旅游市场条例](原文/无锡市旅游市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L437) |
| [无锡市档案管理条例](原文/无锡市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab) | 40 | [第 37 条 · 罚款区间](数值规则.lean#L450) |
| [无锡市水土保持规定](原文/无锡市水土保持规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1) | 18 | [第 17 条 · 罚款区间](数值规则.lean#L466) |
| [无锡市水环境保护条例](原文/无锡市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0) | 66 | [第 64 条 · 罚款区间](数值规则.lean#L479) |
| [无锡市水资源节约利用条例](原文/无锡市水资源节约利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a) | 38 | [38](施行日期.lean#L1) |
| [无锡市河道管理条例](原文/无锡市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802) | 50 | [第 48 条 · 罚款区间](数值规则.lean#L492) |
| [无锡市测绘管理条例](原文/无锡市测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc) | 43 | [第 14 条 · 期限余量](数值规则.lean#L505) |
| [无锡市海绵城市建设管理条例](原文/无锡市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7) | 43 | [第 40 条 · 罚款区间](数值规则.lean#L519) |
| [无锡市消防条例](原文/无锡市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53) | 59 | [第 57 条 · 罚款区间](数值规则.lean#L532) |
| [无锡市湿地保护条例](原文/无锡市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a) | 56 | [第 53 条 · 罚款区间](数值规则.lean#L545) |
| [无锡市燃气管理条例](原文/无锡市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139) | 65 | [第 17 条 · 期限余量](数值规则.lean#L558) |
| [无锡市物业管理条例](原文/无锡市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d) | 72 | [第 11 条 · 期限余量](数值规则.lean#L571) |
| [无锡市生态补偿条例](原文/无锡市生态补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784) | 26 | [第 16 条 · 期限余量](数值规则.lean#L585) |
| [无锡市生活垃圾分类管理条例](原文/无锡市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1) | 63 | [第 58 条 · 罚款区间](数值规则.lean#L600) |
| [无锡市电梯安全管理条例](原文/无锡市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661) | 65 | [第 22 条 · 期限余量](数值规则.lean#L613) |
| [无锡市社区戒毒康复条例](原文/无锡市社区戒毒康复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b) | 39 | [第 17 条 · 期限余量](数值规则.lean#L627) |
| [无锡市禁止燃放烟花爆竹条例](原文/无锡市禁止燃放烟花爆竹条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5) | 16 | [第 12 条 · 罚款区间](数值规则.lean#L641) |
| [无锡市蔬菜基地条例](原文/无锡市蔬菜基地条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L654) |
| [无锡市蠡湖景区条例](原文/无锡市蠡湖景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4) | 37 | [第 31 条 · 罚款区间](数值规则.lean#L667) |
| [无锡市义务教育均衡发展条例](原文/无锡市义务教育均衡发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51) | 41 | — |
| [无锡市低空经济发展促进条例](原文/无锡市低空经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f) | 54 | — |
| [无锡市促进行业协会发展条例](原文/无锡市促进行业协会发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab) | 24 | — |
| [无锡市养老机构条例](原文/无锡市养老机构条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b8ce7c006f) | 待核 | — |
| [无锡市历史文化遗产保护条例](原文/无锡市历史文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4416e0524) | 待核 | — |
| [无锡市各级人民代表大会常务委员会监督司法工作条例](原文/无锡市各级人民代表大会常务委员会监督司法工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e) | 24 | — |
| [无锡市宜兴紫砂保护条例](原文/无锡市宜兴紫砂保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3) | 30 | — |
| [无锡市实施《中华人民共和国集会游行示威法》办法](原文/无锡市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502) | 25 | — |
| [无锡市工会劳动法律监督条例](原文/无锡市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b) | 27 | — |
| [无锡市开发区人大工作条例](原文/无锡市开发区人大工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4) | 24 | — |
| [无锡市数字化转型促进条例](原文/无锡市数字化转型促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677) | 55 | — |
| [无锡市数据条例](原文/无锡市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24) | 49 | — |
| [无锡市文明行为促进条例](原文/无锡市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303) | 52 | — |
| [无锡市旅游业促进条例](原文/无锡市旅游业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777) | 48 | — |
| [无锡市检察举报条例](原文/无锡市检察举报条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab) | 32 | — |
| [无锡市残疾人保护条例](原文/无锡市残疾人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985) | 61 | — |
| [无锡市献血条例](原文/无锡市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd) | 46 | — |
| [无锡市知识产权促进和保护条例](原文/无锡市知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e) | 45 | — |
| [无锡市社会医疗机构管理条例](原文/无锡市社会医疗机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2) | 38 | — |
| [无锡市社会治理促进条例](原文/无锡市社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b) | 75 | — |
| [无锡市科技创新促进条例](原文/无锡市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0) | 74 | — |
| [无锡市精神卫生条例](原文/无锡市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596) | 45 | — |
| [无锡市职业教育条例](原文/无锡市职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9) | 48 | — |
| [无锡市车联网发展促进条例](原文/无锡市车联网发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7) | 55 | — |
| [无锡市锡剧保护传承条例](原文/无锡市锡剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0) | 25 | — |
| [无锡市预防职务犯罪条例](原文/无锡市预防职务犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758) | 28 | — |
