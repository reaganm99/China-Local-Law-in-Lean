# 宁波市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **104 件**。其中 102 件合计 **4,128 条**，2 件条数待核。已开始 81 件，含 81 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [宁波市轨道交通运营管理条例](https://www.nbrd.gov.cn/art/2021/10/9/art_1229578104_28178.html)

2020年6月29日市人大常委会通过修正决定，7月31日省人大常委会批准。

> 第二十一条　对运行中发生设备设施故障而影响轨道交通运营的，运营单位应当及时排除。暂时无法恢复运行的，应当及时组织乘客换乘或者疏散，并向市交通运输主管部门报告。
> 轨道交通因设备设施故障不能正常运行十五分钟以上的，运营单位应当免收票款或者向乘客退还票款。乘客可以要求运营单位书面出具延误证明。

[第 21 条 · 第二款首句 · 查看 Lean 形式化](宁波市轨道交通运营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条第二款首句。equipmentStop 表示设备设施故障已经导致不能正常运行，
seconds 为该状态持续的完整秒数。只检验免收或退还票款这一项义务的触发条件。
不满足本款不能排除其他依据下的退票，也不能据此判定实际退票方式。 -/
def fareRelief (equipmentStop : Prop) (seconds : Nat) : Prop :=
  equipmentStop ∧ 15 * 60 ≤ seconds

theorem waiverBoundary (seconds : Nat) :
    (¬ fareRelief True seconds ∧ fareRelief True (seconds + 1)) ↔ seconds = 899 := by
  simp only [fareRelief, true_and]
  omega

theorem stillEligible (fault : Prop) (s t : Nat)
    (h : fareRelief fault s) (le : s ≤ t) : fareRelief fault t :=
  ⟨h.1, Nat.le_trans h.2 le⟩

example : ¬ fareRelief True 899 ∧ fareRelief True 900 := by simp [fareRelief]
example : ¬ fareRelief False 1000 := by simp [fareRelief]
```

</details>

> 第二十三条　运营单位应当建立投诉受理、建议收集制度，公开投诉、建议受理方式，方便乘客投诉、建议。
> 运营单位对乘客投诉应当及时予以答复，需要调查的，运营单位应当自受理投诉之日起五日内予以答复。对运营单位未作出答复或者对答复有异议的，乘客可以向运营管理机构申诉。
> 运营管理机构应当自受理乘客申诉之日起十日内作出答复。

[第 23 条 · 第二、三款中的期限 · 查看 Lean 形式化](宁波市轨道交通运营管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条第二、三款。第一种限于需要调查的投诉，第二种限于已受理的申诉。
分别从各自起点按适用计日规则获得天数，未将两段期限拼成统一的十五日期限。 -/
def investigatedReply (days : Nat) : Prop := days ≤ 5
def appealReply (days : Nat) : Prop := days ≤ 10

theorem differentWindows (days : Nat) :
    (¬ investigatedReply days ∧ appealReply days) ↔ 6 ≤ days ∧ days ≤ 10 := by
  unfold investigatedReply appealReply
  omega

example : ¬ investigatedReply 6 ∧ appealReply 6 := by simp [investigatedReply, appealReply]
```

</details>

### [宁波市城市更新条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3)

索引公布日 2026-06-12。

> 第五十五条　本条例自2026年10月1日起施行。

[第 55 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [宁波市轨道交通运营管理条例](原文/宁波市轨道交通运营管理条例.md) | [法源](https://www.nbrd.gov.cn/art/2021/10/9/art_1229578104_28178.html) | 50 | [21](宁波市轨道交通运营管理条例.lean#L11) · [23](宁波市轨道交通运营管理条例.lean#L34) |
| [宁波保税区条例](原文/宁波保税区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5) | 20 | [第 9 条 · 期限余量](数值规则.lean#L11) |
| [宁波市专利管理条例](原文/宁波市专利管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5) | 30 | [第 11 条 · 期限余量](数值规则.lean#L26) |
| [宁波市人民代表大会代表建议、批评和意见办理条例](原文/宁波市人民代表大会代表建议、批评和意见办理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2) | 36 | [第 15 条 · 期限余量](数值规则.lean#L41) |
| [宁波市人民调解条例](原文/宁波市人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68) | 36 | [第 13 条 · 期限余量](数值规则.lean#L54) |
| [宁波市企业工资集体协商条例](原文/宁波市企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2) | 45 | [第 35 条 · 期限余量](数值规则.lean#L69) |
| [宁波市住宅小区物业管理条例](原文/宁波市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b) | 98 | [第 26 条 · 期限余量](数值规则.lean#L83) |
| [宁波市余姚江水污染防治条例](原文/宁波市余姚江水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L96) |
| [宁波市供水和节约用水条例](原文/宁波市供水和节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b) | 50 | [第 43 条 · 罚款区间](数值规则.lean#L111) |
| [宁波市信息化条例](原文/宁波市信息化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6) | 43 | [第 26 条 · 期限余量](数值规则.lean#L124) |
| [宁波市停车场规划建设和管理条例](原文/宁波市停车场规划建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e) | 47 | [第 43 条 · 罚款区间](数值规则.lean#L138) |
| [宁波市全民健身条例](原文/宁波市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76) | 47 | [第 42 条 · 罚款区间](数值规则.lean#L151) |
| [宁波市公共汽车客运条例](原文/宁波市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22) | 45 | [第 30 条 · 期限余量](数值规则.lean#L166) |
| [宁波市公安机关警务辅助人员管理规定](原文/宁波市公安机关警务辅助人员管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4) | 26 | [第 24 条 · 罚款区间](数值规则.lean#L180) |
| [宁波市公筷使用规定](原文/宁波市公筷使用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f31c72731250) | 9 | [第 8 条 · 罚款区间](数值规则.lean#L193) |
| [宁波市养犬管理条例](原文/宁波市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760) | 53 | [第 19 条 · 期限余量](数值规则.lean#L206) |
| [宁波市再生资源回收利用管理条例](原文/宁波市再生资源回收利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5) | 38 | [第 35 条 · 罚款区间](数值规则.lean#L222) |
| [宁波市农业机械管理条例](原文/宁波市农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86) | 33 | [第 22 条 · 期限余量](数值规则.lean#L237) |
| [宁波市农村绿化条例](原文/宁波市农村绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16) | 38 | [第 31 条 · 罚款区间](数值规则.lean#L255) |
| [宁波市出租房安全管理条例](原文/宁波市出租房安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff) | 47 | [第 43 条 · 罚款区间](数值规则.lean#L268) |
| [宁波市出租汽车客运管理条例](原文/宁波市出租汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a) | 47 | [第 34 条 · 期限余量](数值规则.lean#L281) |
| [宁波市制定地方性法规条例](原文/宁波市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5) | 65 | [第 52 条 · 期限余量](数值规则.lean#L296) |
| [宁波市医疗纠纷预防与处置条例](原文/宁波市医疗纠纷预防与处置条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e) | 45 | [第 34 条 · 期限余量](数值规则.lean#L309) |
| [宁波市历史文化名城名镇名村保护条例](原文/宁波市历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df) | 62 | [第 37 条 · 期限余量](数值规则.lean#L322) |
| [宁波市古树名木保护规定](原文/宁波市古树名木保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L336) |
| [宁波市台湾同胞投资保障条例](原文/宁波市台湾同胞投资保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4) | 30 | [第 27 条 · 期限余量](数值规则.lean#L355) |
| [宁波市国土空间规划条例](原文/宁波市国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697) | 72 | [第 69 条 · 罚款区间](数值规则.lean#L374) |
| [宁波市地名管理条例](原文/宁波市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792) | 44 | [第 22 条 · 期限余量](数值规则.lean#L387) |
| [宁波市地理信息资源管理条例](原文/宁波市地理信息资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a) | 31 | [第 11 条 · 期限余量](数值规则.lean#L403) |
| [宁波市城市房屋使用安全管理条例](原文/宁波市城市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a) | 62 | [第 53 条 · 罚款区间](数值规则.lean#L419) |
| [宁波市城市排水和再生水利用条例](原文/宁波市城市排水和再生水利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e) | 50 | [第 46 条 · 罚款区间](数值规则.lean#L432) |
| [宁波市城市更新条例](原文/宁波市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3) | 55 | [55](施行日期.lean#L1) |
| [宁波市城市绿化条例](原文/宁波市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040) | 50 | [第 34 条 · 期限余量](数值规则.lean#L445) |
| [宁波市大气污染防治条例](原文/宁波市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046) | 65 | [第 55 条 · 罚款区间](数值规则.lean#L460) |
| [宁波市学前教育促进条例](原文/宁波市学前教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5) | 50 | [第 13 条 · 期限余量](数值规则.lean#L473) |
| [宁波市学校安全条例](原文/宁波市学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43) | 48 | [第 38 条 · 期限余量](数值规则.lean#L488) |
| [宁波市宗教活动场所管理办法](原文/宁波市宗教活动场所管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L502) |
| [宁波市居家养老服务条例](原文/宁波市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec) | 47 | [第 41 条 · 罚款区间](数值规则.lean#L515) |
| [宁波市工会劳动保障法律监督条例](原文/宁波市工会劳动保障法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded) | 30 | [第 18 条 · 期限余量](数值规则.lean#L528) |
| [宁波市市容和环境卫生管理条例](原文/宁波市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c) | 74 | [第 65 条 · 罚款区间](数值规则.lean#L542) |
| [宁波市市政设施管理条例](原文/宁波市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e) | 55 | [第 49 条 · 罚款区间](数值规则.lean#L555) |
| [宁波市广播电视管理条例](原文/宁波市广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L568) |
| [宁波市建筑垃圾管理条例](原文/宁波市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd) | 58 | [第 17 条 · 期限余量](数值规则.lean#L581) |
| [宁波市征收集体所有土地房屋补偿条例](原文/宁波市征收集体所有土地房屋补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d) | 54 | [第 16 条 · 期限余量](数值规则.lean#L596) |
| [宁波市慈善事业促进条例](原文/宁波市慈善事业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff) | 36 | [第 17 条 · 期限余量](数值规则.lean#L610) |
| [宁波市慈城古县城保护条例](原文/宁波市慈城古县城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8) | 40 | [第 35 条 · 罚款区间](数值规则.lean#L624) |
| [宁波市房地产中介服务条例](原文/宁波市房地产中介服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c) | 23 | [第 12 条 · 期限余量](数值规则.lean#L637) |
| [宁波市教育督导条例](原文/宁波市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d) | 24 | [第 16 条 · 期限余量](数值规则.lean#L651) |
| [宁波市文明行为促进条例](原文/宁波市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b) | 43 | [第 36 条 · 罚款区间](数值规则.lean#L666) |
| [宁波市文物保护点保护条例](原文/宁波市文物保护点保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade) | 29 | [第 14 条 · 期限余量](数值规则.lean#L679) |
| [宁波市文物保护管理条例](原文/宁波市文物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9) | 30 | [第 20 条 · 期限余量](数值规则.lean#L695) |
| [宁波市施工噪声污染防治规定](原文/宁波市施工噪声污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999) | 14 | [第 13 条 · 罚款区间](数值规则.lean#L712) |
| [宁波市旅游景区条例](原文/宁波市旅游景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L728) |
| [宁波市无居民海岛管理条例](原文/宁波市无居民海岛管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0) | 32 | [第 27 条 · 罚款区间](数值规则.lean#L745) |
| [宁波市档案工作条例](原文/宁波市档案工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff) | 45 | [第 20 条 · 期限余量](数值规则.lean#L758) |
| [宁波市殡葬管理条例](原文/宁波市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd) | 33 | [第 28 条 · 罚款区间](数值规则.lean#L777) |
| [宁波市气候资源开发利用和保护条例](原文/宁波市气候资源开发利用和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1) | 38 | [第 35 条 · 罚款区间](数值规则.lean#L790) |
| [宁波市气象灾害防御条例](原文/宁波市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba) | 35 | [第 33 条 · 罚款区间](数值规则.lean#L803) |
| [宁波市水资源管理条例](原文/宁波市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80) | 38 | [第 35 条 · 罚款区间](数值规则.lean#L819) |
| [宁波市河道管理条例](原文/宁波市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe) | 40 | [第 38 条 · 罚款区间](数值规则.lean#L832) |
| [宁波市法治乡村建设促进条例](原文/宁波市法治乡村建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a) | 34 | [第 16 条 · 期限余量](数值规则.lean#L845) |
| [宁波市燃气管理条例](原文/宁波市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895) | 61 | [第 16 条 · 期限余量](数值规则.lean#L859) |
| [宁波市爱国卫生条例](原文/宁波市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L872) |
| [宁波市环境污染防治规定](原文/宁波市环境污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2) | 37 | [第 28 条 · 罚款区间](数值规则.lean#L885) |
| [宁波市生产经营单位安全生产主体责任规定](原文/宁波市生产经营单位安全生产主体责任规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98) | 33 | [第 28 条 · 罚款区间](数值规则.lean#L898) |
| [宁波市生活垃圾分类管理条例](原文/宁波市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f) | 60 | [第 54 条 · 罚款区间](数值规则.lean#L911) |
| [宁波市甬江奉化江余姚江河道管理条例](原文/宁波市甬江奉化江余姚江河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L925) |
| [宁波市电动自行车充电安全管理规定](原文/宁波市电动自行车充电安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3) | 11 | [第 9 条 · 罚款区间](数值规则.lean#L938) |
| [宁波市电梯安全条例](原文/宁波市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c) | 47 | [第 25 条 · 期限余量](数值规则.lean#L954) |
| [宁波市社会信用条例](原文/宁波市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4) | 43 | [第 31 条 · 期限余量](数值规则.lean#L967) |
| [宁波市精神卫生条例](原文/宁波市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25) | 50 | [第 45 条 · 罚款区间](数值规则.lean#L981) |
| [宁波市经营燃放烟花爆竹安全管理规定](原文/宁波市经营燃放烟花爆竹安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4) | 18 | [第 14 条 · 罚款区间](数值规则.lean#L994) |
| [宁波市职业技能培训条例](原文/宁波市职业技能培训条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275) | 41 | [第 39 条 · 罚款区间](数值规则.lean#L1009) |
| [宁波市节约能源条例](原文/宁波市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe) | 49 | [第 41 条 · 罚款区间](数值规则.lean#L1024) |
| [宁波市菜市场管理条例](原文/宁波市菜市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c) | 39 | [第 31 条 · 罚款区间](数值规则.lean#L1037) |
| [宁波市象山港海洋环境和渔业资源保护条例](原文/宁波市象山港海洋环境和渔业资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94) | 54 | [第 42 条 · 罚款区间](数值规则.lean#L1050) |
| [宁波市遗体捐献条例](原文/宁波市遗体捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5) | 23 | [第 18 条 · 罚款区间](数值规则.lean#L1063) |
| [宁波市防洪条例](原文/宁波市防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L1076) |
| [宁波市院前医疗急救服务条例](原文/宁波市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0) | 49 | [第 45 条 · 罚款区间](数值规则.lean#L1089) |
| [宁波市非机动车管理条例](原文/宁波市非机动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515) | 42 | [第 36 条 · 罚款区间](数值规则.lean#L1102) |
| [宁波市韭山列岛海洋生态自然保护区条例](原文/宁波市韭山列岛海洋生态自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e) | 23 | [第 18 条 · 罚款区间](数值规则.lean#L1115) |
| [宁波东钱湖旅游度假区条例](原文/宁波东钱湖旅游度假区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6) | 24 | — |
| [宁波国家高新技术产业开发区条例](原文/宁波国家高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8) | 40 | — |
| [宁波大榭开发区条例](原文/宁波大榭开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e) | 29 | — |
| [宁波市中等职业教育条例](原文/宁波市中等职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c) | 41 | — |
| [宁波市企业技术秘密保护条例](原文/宁波市企业技术秘密保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79) | 20 | — |
| [宁波市全民阅读促进条例](原文/宁波市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18) | 38 | — |
| [宁波市公路养护管理条例](原文/宁波市公路养护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cdb58b740947) | 待核 | — |
| [宁波市城乡网格化服务管理条例](原文/宁波市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce) | 29 | — |
| [宁波市基层公共卫生服务条例](原文/宁波市基层公共卫生服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37) | 46 | — |
| [宁波市志愿服务条例](原文/宁波市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca) | 45 | — |
| [宁波市数据应用促进条例](原文/宁波市数据应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95) | 47 | — |
| [宁波市机动车维修业管理条例](原文/宁波市机动车维修业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0470757ed0) | 待核 | — |
| [宁波市民办教育促进条例](原文/宁波市民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5) | 40 | — |
| [宁波市法制宣传教育条例](原文/宁波市法制宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26) | 29 | — |
| [宁波市献血条例](原文/宁波市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1) | 33 | — |
| [宁波市矛盾纠纷多元化解条例](原文/宁波市矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c) | 42 | — |
| [宁波市科学技术普及条例](原文/宁波市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56) | 43 | — |
| [宁波市科技创新条例](原文/宁波市科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c) | 65 | — |
| [宁波市终身教育促进条例](原文/宁波市终身教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44) | 33 | — |
| [宁波市职业教育校企合作促进条例](原文/宁波市职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad) | 27 | — |
| [宁波市非物质文化遗产保护条例](原文/宁波市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b) | 26 | — |
| [宁波市预防和制止家庭暴力条例](原文/宁波市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8) | 37 | — |
| [宁波杭州湾新区条例](原文/宁波杭州湾新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c) | 32 | — |
