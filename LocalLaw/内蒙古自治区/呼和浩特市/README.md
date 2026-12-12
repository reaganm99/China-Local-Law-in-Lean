# 呼和浩特市地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **65 件**。其中 63 件合计 **2,483 条**，2 件条数待核。已开始 40 件，含 39 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [呼和浩特市养犬管理规定](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2)

2020年7月23日内蒙古自治区人大常委会批准修正。

> 第十六条　重点养犬管理区内，每户限养一只犬，不得饲养烈性犬和有攻击性的大型犬，具体品种由市公安机关确定并公布。

[第 16 条 · 全文 · 查看 Lean 形式化](呼和浩特市养犬管理规定.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsKeepingRule (dogs : Nat) (keepsProhibitedBreed : Bool) : Prop :=
  dogs ≤ 1 ∧ keepsProhibitedBreed = false

theorem one_dog_iff (keepsProhibitedBreed : Bool) :
    meetsKeepingRule 1 keepsProhibitedBreed ↔ keepsProhibitedBreed = false := by
  simp [meetsKeepingRule]

example : meetsKeepingRule 1 false := by
  unfold meetsKeepingRule
  decide

example : ¬ meetsKeepingRule 2 false := by
  unfold meetsKeepingRule
  decide

example : ¬ meetsKeepingRule 1 true := by
  unfold meetsKeepingRule
  decide
```

</details>

### [呼和浩特市生物制造产业创新发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98)

索引公布日 2026-09-21。

> 第三十条　本条例自2026年10月15日起施行。

[第 30 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261015 day

theorem boundary : ¬ started 20261014 ∧ started 20261015 := by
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
| [呼和浩特市养犬管理规定](原文/呼和浩特市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2) | 31 | [16](呼和浩特市养犬管理规定.lean#L15) |
| [呼和浩特市中心城区环城水带保护条例](原文/呼和浩特市中心城区环城水带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6) | 27 | [第 23 条 · 罚款区间](数值规则.lean#L11) |
| [呼和浩特市住宅小区物业管理条例](原文/呼和浩特市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a) | 53 | [第 24 条 · 期限余量](数值规则.lean#L26) |
| [呼和浩特市公路路政管理条例](原文/呼和浩特市公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L39) |
| [呼和浩特市再生水利用管理条例](原文/呼和浩特市再生水利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d) | 27 | [第 23 条 · 罚款区间](数值规则.lean#L52) |
| [呼和浩特市古树名木保护条例](原文/呼和浩特市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297) | 29 | [第 24 条 · 期限余量](数值规则.lean#L65) |
| [呼和浩特市地名管理条例](原文/呼和浩特市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7) | 37 | [第 12 条 · 期限余量](数值规则.lean#L78) |
| [呼和浩特市城乡规划条例](原文/呼和浩特市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc) | 76 | [第 72 条 · 罚款区间](数值规则.lean#L92) |
| [呼和浩特市城市供水用水条例](原文/呼和浩特市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887) | 69 | [第 61 条 · 罚款区间](数值规则.lean#L105) |
| [呼和浩特市城市供热管理条例](原文/呼和浩特市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409) | 51 | [第 41 条 · 期限余量](数值规则.lean#L118) |
| [呼和浩特市城市公共汽车客运管理条例](原文/呼和浩特市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826) | 38 | [第 20 条 · 期限余量](数值规则.lean#L132) |
| [呼和浩特市城市房地产交易管理条例](原文/呼和浩特市城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a) | 36 | [第 26 条 · 期限余量](数值规则.lean#L146) |
| [呼和浩特市城市排水管理条例](原文/呼和浩特市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L160) |
| [呼和浩特市城市绿化条例](原文/呼和浩特市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4) | 60 | [第 26 条 · 期限余量](数值规则.lean#L173) |
| [呼和浩特市城市道路设施管理条例](原文/呼和浩特市城市道路设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea) | 43 | [第 34 条 · 罚款区间](数值规则.lean#L188) |
| [呼和浩特市基本菜田保护条例](原文/呼和浩特市基本菜田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L201) |
| [呼和浩特市大气污染防治条例](原文/呼和浩特市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327) | 42 | [第 40 条 · 罚款区间](数值规则.lean#L214) |
| [呼和浩特市大青山前坡生态保护条例](原文/呼和浩特市大青山前坡生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L227) |
| [呼和浩特市大黑河郊野公园生态保护条例](原文/呼和浩特市大黑河郊野公园生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L240) |
| [呼和浩特市客运出租汽车管理条例](原文/呼和浩特市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15) | 50 | [第 44 条 · 罚款区间](数值规则.lean#L253) |
| [呼和浩特市废弃食用油脂管理条例](原文/呼和浩特市废弃食用油脂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3) | 15 | [第 12 条 · 罚款区间](数值规则.lean#L266) |
| [呼和浩特市建设工程招标投标管理条例](原文/呼和浩特市建设工程招标投标管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259) | 50 | [第 40 条 · 期限余量](数值规则.lean#L283) |
| [呼和浩特市房屋使用安全管理条例](原文/呼和浩特市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740) | 50 | [第 22 条 · 期限余量](数值规则.lean#L298) |
| [呼和浩特市旅游管理条例](原文/呼和浩特市旅游管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b) | 43 | [第 39 条 · 罚款区间](数值规则.lean#L312) |
| [呼和浩特市殡葬管理条例](原文/呼和浩特市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6) | 55 | [第 14 条 · 期限余量](数值规则.lean#L325) |
| [呼和浩特市气象条例](原文/呼和浩特市气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L340) |
| [呼和浩特市水土保持条例](原文/呼和浩特市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889) | 30 | [第 25 条 · 期限余量](数值规则.lean#L355) |
| [呼和浩特市水资源管理条例](原文/呼和浩特市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd) | 51 | [第 47 条 · 罚款区间](数值规则.lean#L372) |
| [呼和浩特市海绵城市建设管理条例](原文/呼和浩特市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17) | 33 | [第 31 条 · 罚款区间](数值规则.lean#L385) |
| [呼和浩特市烟花爆竹安全管理条例](原文/呼和浩特市烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L398) |
| [呼和浩特市燃气管理条例](原文/呼和浩特市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35) | 59 | [第 47 条 · 期限余量](数值规则.lean#L411) |
| [呼和浩特市爱国卫生工作条例](原文/呼和浩特市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189) | 47 | [第 27 条 · 期限余量](数值规则.lean#L424) |
| [呼和浩特市生物制造产业创新发展促进条例](原文/呼和浩特市生物制造产业创新发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98) | 30 | [30](施行日期.lean#L1) |
| [呼和浩特市电动自行车消防安全管理条例](原文/呼和浩特市电动自行车消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68) | 31 | [第 27 条 · 罚款区间](数值规则.lean#L438) |
| [呼和浩特市社会治安综合治理条例](原文/呼和浩特市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7) | 34 | [第 32 条 · 期限余量](数值规则.lean#L451) |
| [呼和浩特市耕地污染防治办法](原文/呼和浩特市耕地污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L464) |
| [呼和浩特市节约用水管理条例](原文/呼和浩特市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f) | 40 | [第 37 条 · 罚款区间](数值规则.lean#L477) |
| [呼和浩特市草原丝绸之路公园文化轴带保护条例](原文/呼和浩特市草原丝绸之路公园文化轴带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L492) |
| [呼和浩特市长城保护条例](原文/呼和浩特市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L505) |
| [呼和浩特市院前医疗急救服务条例](原文/呼和浩特市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b) | 40 | [第 35 条 · 罚款区间](数值规则.lean#L518) |
| [呼和浩特市人民代表大会代表工作条例](原文/呼和浩特市人民代表大会代表工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c) | 45 | — |
| [呼和浩特市人民代表大会及其常务委员会立法条例](原文/呼和浩特市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3) | 68 | — |
| [呼和浩特市人民代表大会常务委员会工作条例](原文/呼和浩特市人民代表大会常务委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94) | 57 | — |
| [呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定](原文/呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee) | 15 | — |
| [呼和浩特市人民代表大会常务委员会议事规则](原文/呼和浩特市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062) | 39 | — |
| [呼和浩特市人民代表大会议事规则](原文/呼和浩特市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258) | 67 | — |
| [呼和浩特市促进中医药发展办法](原文/呼和浩特市促进中医药发展办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a) | 21 | — |
| [呼和浩特市全民义务植树条例](原文/呼和浩特市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a) | 23 | — |
| [呼和浩特市博物馆发展促进条例](原文/呼和浩特市博物馆发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448) | 45 | — |
| [呼和浩特市国防教育条例](原文/呼和浩特市国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e5c4671be) | 26 | — |
| [呼和浩特市城市中小学幼儿园规划建设条例](原文/呼和浩特市城市中小学幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557) | 25 | — |
| [呼和浩特市实施《中华人民共和国工会法》办法](原文/呼和浩特市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b) | 32 | — |
| [呼和浩特市实施《中华人民共和国集会游行示威法》规定](原文/呼和浩特市实施《中华人民共和国集会游行示威法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287de74c38c1) | 待核 | — |
| [呼和浩特市就业促进条例](原文/呼和浩特市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5) | 57 | — |
| [呼和浩特市接诉即办工作条例](原文/呼和浩特市接诉即办工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0) | 37 | — |
| [呼和浩特市文明行为促进条例](原文/呼和浩特市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb) | 36 | — |
| [呼和浩特市村庄集镇规划建设管理条例](原文/呼和浩特市村庄集镇规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888) | 41 | — |
| [呼和浩特市残疾人保障条例](原文/呼和浩特市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a) | 31 | — |
| [呼和浩特市民办教育促进条例](原文/呼和浩特市民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db83cb56c5594) | 待核 | — |
| [呼和浩特市湿地保护条例](原文/呼和浩特市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c) | 24 | — |
| [呼和浩特市社会治理促进条例](原文/呼和浩特市社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1) | 63 | — |
| [呼和浩特市科学技术进步促进条例](原文/呼和浩特市科学技术进步促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185) | 31 | — |
| [呼和浩特市网络虚假信息治理办法](原文/呼和浩特市网络虚假信息治理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7) | 26 | — |
| [呼和浩特市街道办事处工作条例](原文/呼和浩特市街道办事处工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b) | 49 | — |
| [呼和浩特经济技术开发区条例](原文/呼和浩特经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1) | 49 | — |
