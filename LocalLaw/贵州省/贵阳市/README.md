# 贵阳市地方性法规

[返回贵州省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **71 件**。其中 70 件合计 **2,349 条**，1 件条数待核。已开始 51 件，含 50 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [贵阳市停车场条例](https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774)

2022年12月9日通过，2023年3月25日贵州省人大常委会批准。

> 第十七条　有下列情形之一的，免收机动车停放服务费：
> （一）在道路停车泊位停放不超过15分钟的；
> （二）在道路停车泊位以外的其他停车场停放不超过30分钟的；
> （三）执行任务的军车、制式警车、消防车、抢险救灾车，执行紧急服务的救护车、市政设施维护维修车和殡葬车。
> 超过免费停放时长的，按照实际停放时长计费。
> 法律、法规对免收机动车停放服务费有其他规定的，从其规定。

[第 17 条 · 第一款第一、二项 · 查看 Lean 形式化](贵阳市停车场条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def durationExempt (onRoad : Bool) (seconds : Nat) : Prop :=
  seconds ≤ (if onRoad then 900 else 1800)

theorem over_fifteen_iff (onRoad : Bool) (seconds : Nat)
    (longer : 900 < seconds) (within : seconds ≤ 1800) :
    durationExempt onRoad seconds ↔ onRoad = false := by
  cases onRoad <;> simp [durationExempt, longer, within]

example : durationExempt true 900 := by unfold durationExempt; decide
example : ¬ durationExempt true 901 := by unfold durationExempt; decide
example : durationExempt false 1800 := by unfold durationExempt; decide
example : ¬ durationExempt false 1801 := by unfold durationExempt; decide
```

</details>

### [贵阳市数字经济促进条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e)

索引公布日 2026-10-09。

> 第五十条　本条例自2026年12月1日起施行。

[第 50 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [贵阳市停车场条例](原文/贵阳市停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774) | 32 | [17](贵阳市停车场条例.lean#L15) |
| [贵阳市人民代表大会常务委员会讨论决定重大事项规定](原文/贵阳市人民代表大会常务委员会讨论决定重大事项规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173) | 20 | [第 11 条 · 期限余量](数值规则.lean#L11) |
| [贵阳市人民防空工程建设管理办法](原文/贵阳市人民防空工程建设管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970) | 37 | [第 31 条 · 罚款区间](数值规则.lean#L33) |
| [贵阳市住房租赁管理条例](原文/贵阳市住房租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410) | 38 | [第 13 条 · 期限余量](数值规则.lean#L51) |
| [贵阳市公园和绿化广场管理办法](原文/贵阳市公园和绿化广场管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85) | 29 | [第 23 条 · 罚款区间](数值规则.lean#L65) |
| [贵阳市农村公路养护管理条例](原文/贵阳市农村公路养护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L78) |
| [贵阳市农村村民住宅建设管理条例](原文/贵阳市农村村民住宅建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef) | 33 | [第 20 条 · 期限余量](数值规则.lean#L92) |
| [贵阳市农村生活垃圾治理条例](原文/贵阳市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L107) |
| [贵阳市劳动保障监察条例](原文/贵阳市劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L120) |
| [贵阳市医疗急救条例](原文/贵阳市医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320) | 43 | [第 39 条 · 罚款区间](数值规则.lean#L133) |
| [贵阳市南明河保护规定](原文/贵阳市南明河保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L146) |
| [贵阳市地方立法条例](原文/贵阳市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279) | 61 | [第 54 条 · 期限余量](数值规则.lean#L162) |
| [贵阳市城乡规划条例](原文/贵阳市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2) | 46 | [第 29 条 · 期限余量](数值规则.lean#L175) |
| [贵阳市城市供水用水规定](原文/贵阳市城市供水用水规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166) | 28 | [第 16 条 · 期限余量](数值规则.lean#L189) |
| [贵阳市城市公共客运管理条例](原文/贵阳市城市公共客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132) | 35 | [第 21 条 · 期限余量](数值规则.lean#L202) |
| [贵阳市城市市容和环境卫生管理办法](原文/贵阳市城市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2) | 34 | [第 25 条 · 期限余量](数值规则.lean#L218) |
| [贵阳市城市节约用水管理条例](原文/贵阳市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64) | 30 | [第 25 条 · 罚款区间](数值规则.lean#L235) |
| [贵阳市城市轨道交通条例](原文/贵阳市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba) | 57 | [第 37 条 · 期限余量](数值规则.lean#L255) |
| [贵阳市城镇养犬管理条例](原文/贵阳市城镇养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01) | 49 | [第 24 条 · 期限余量](数值规则.lean#L269) |
| [贵阳市城镇生活垃圾分类管理条例](原文/贵阳市城镇生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626) | 51 | [第 44 条 · 罚款区间](数值规则.lean#L282) |
| [贵阳市大数据安全管理条例](原文/贵阳市大数据安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L295) |
| [贵阳市大气污染防治办法](原文/贵阳市大气污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615) | 46 | [第 35 条 · 罚款区间](数值规则.lean#L308) |
| [贵阳市市政设施管理办法](原文/贵阳市市政设施管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103) | 41 | [第 15 条 · 期限余量](数值规则.lean#L321) |
| [贵阳市建设工程安全生产管理规定](原文/贵阳市建设工程安全生产管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e) | 31 | [第 18 条 · 期限余量](数值规则.lean#L336) |
| [贵阳市建设工程抗震管理办法](原文/贵阳市建设工程抗震管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178) | 31 | [第 24 条 · 罚款区间](数值规则.lean#L352) |
| [贵阳市建设生态文明城市条例](原文/贵阳市建设生态文明城市条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f) | 48 | [第 46 条 · 罚款区间](数值规则.lean#L365) |
| [贵阳市房屋专项维修资金管理条例](原文/贵阳市房屋专项维修资金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522) | 39 | [第 26 条 · 期限余量](数值规则.lean#L378) |
| [贵阳市捐献遗体和角膜办法](原文/贵阳市捐献遗体和角膜办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642) | 17 | [第 14 条 · 罚款区间](数值规则.lean#L393) |
| [贵阳市推进全民健身规定](原文/贵阳市推进全民健身规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777) | 17 | [第 3 条 · 期限余量](数值规则.lean#L406) |
| [贵阳市政府投资项目管理条例](原文/贵阳市政府投资项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c) | 33 | [第 21 条 · 期限余量](数值规则.lean#L422) |
| [贵阳市政府数据共享开放条例](原文/贵阳市政府数据共享开放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2) | 33 | [第 15 条 · 期限余量](数值规则.lean#L435) |
| [贵阳市数字经济促进条例](原文/贵阳市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e) | 50 | [50](施行日期.lean#L1) |
| [贵阳市档案管理规定](原文/贵阳市档案管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c) | 18 | [第 9 条 · 期限余量](数值规则.lean#L450) |
| [贵阳市残疾人保障规定](原文/贵阳市残疾人保障规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L465) |
| [贵阳市殡葬管理办法](原文/贵阳市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed) | 39 | [第 32 条 · 罚款区间](数值规则.lean#L479) |
| [贵阳市民用建筑节能条例](原文/贵阳市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f) | 44 | [第 40 条 · 罚款区间](数值规则.lean#L492) |
| [贵阳市水库管理办法](原文/贵阳市水库管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L505) |
| [贵阳市消防条例](原文/贵阳市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283) | 47 | [第 23 条 · 期限余量](数值规则.lean#L518) |
| [贵阳市湿地公园保护管理规定](原文/贵阳市湿地公园保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L532) |
| [贵阳市烟花爆竹安全管理办法](原文/贵阳市烟花爆竹安全管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1) | 27 | [第 23 条 · 罚款区间](数值规则.lean#L545) |
| [贵阳市燃气管理条例](原文/贵阳市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2) | 49 | [第 17 条 · 期限余量](数值规则.lean#L558) |
| [贵阳市物业管理规定](原文/贵阳市物业管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020) | 19 | [第 11 条 · 期限余量](数值规则.lean#L571) |
| [贵阳市社区戒毒康复条例](原文/贵阳市社区戒毒康复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e) | 50 | [第 37 条 · 期限余量](数值规则.lean#L586) |
| [贵阳市禁止选择性终止妊娠规定](原文/贵阳市禁止选择性终止妊娠规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93) | 18 | [第 12 条 · 罚款区间](数值规则.lean#L602) |
| [贵阳市统计监督管理规定](原文/贵阳市统计监督管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692) | 17 | [第 15 条 · 罚款区间](数值规则.lean#L615) |
| [贵阳市绿化条例](原文/贵阳市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8) | 38 | [第 27 条 · 期限余量](数值规则.lean#L632) |
| [贵阳市违法建设查处规定](原文/贵阳市违法建设查处规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed) | 23 | [第 19 条 · 罚款区间](数值规则.lean#L646) |
| [贵阳市道路交通安全条例](原文/贵阳市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f) | 63 | [第 22 条 · 期限余量](数值规则.lean#L661) |
| [贵阳市阿哈水库水资源环境保护条例](原文/贵阳市阿哈水库水资源环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9) | 36 | [第 30 条 · 罚款区间](数值规则.lean#L686) |
| [贵阳市青岩古镇保护条例](原文/贵阳市青岩古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0) | 45 | [第 13 条 · 期限余量](数值规则.lean#L699) |
| [贵阳高新技术产业开发区条例](原文/贵阳高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d) | 28 | [第 25 条 · 期限余量](数值规则.lean#L714) |
| [贵阳市产业工人队伍服务促进条例](原文/贵阳市产业工人队伍服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189) | 24 | — |
| [贵阳市人民调解条例](原文/贵阳市人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f) | 33 | — |
| [贵阳市促进旅游业发展办法](原文/贵阳市促进旅游业发展办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661) | 20 | — |
| [贵阳市保护中学小学教育用地规定](原文/贵阳市保护中学小学教育用地规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a) | 13 | — |
| [贵阳市健康医疗大数据应用发展条例](原文/贵阳市健康医疗大数据应用发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0) | 31 | — |
| [贵阳市地下空间开发利用条例](原文/贵阳市地下空间开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4) | 36 | — |
| [贵阳市城镇居住区配套养老服务设施建设管理规定](原文/贵阳市城镇居住区配套养老服务设施建设管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75) | 15 | — |
| [贵阳市实施《中华人民共和国国家通用语言文字法》办法](原文/贵阳市实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b) | 17 | — |
| [贵阳市志愿服务保障规定](原文/贵阳市志愿服务保障规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe) | 18 | — |
| [贵阳市房屋使用安全管理条例](原文/贵阳市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add20177188d4d871e0f) | 待核 | — |
| [贵阳市推进文明城市建设规定](原文/贵阳市推进文明城市建设规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406) | 23 | — |
| [贵阳市环城林带建设保护办法](原文/贵阳市环城林带建设保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f) | 19 | — |
| [贵阳市生态公益林补偿办法](原文/贵阳市生态公益林补偿办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659) | 17 | — |
| [贵阳市社区工作条例](原文/贵阳市社区工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f) | 47 | — |
| [贵阳市科学技术普及条例](原文/贵阳市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163) | 33 | — |
| [贵阳市科技创新促进条例](原文/贵阳市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208) | 46 | — |
| [贵阳市算力产业促进条例](原文/贵阳市算力产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0) | 32 | — |
| [贵阳市街道办事处工作条例](原文/贵阳市街道办事处工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1) | 51 | — |
| [贵阳市非公有制经济组织工会规定](原文/贵阳市非公有制经济组织工会规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a) | 15 | — |
| [贵阳综合保税区管理条例](原文/贵阳综合保税区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b) | 33 | — |
