# 大同市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **69 件**。其中 66 件合计 **2,394 条**，3 件条数待核。已开始 45 件，含 44 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [大同市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812)

2025年10月30日通过，2025年11月26日批准，2026年8月26日修正，2026年9月24日批准，国家库索引公布日2026年10月8日。

> 第二十七条　生活垃圾转运设施的运营单位应当遵守下列规定：
> （一）按照规定和技术标准分类接收、存放、转运生活垃圾，生活垃圾存放时间不得超过二十四小时；
> （二）按照规定配备相应的环保设施设备，规范处理生活垃圾转运过程中产生的废气、废渣、噪音、粉尘、污水、渗滤液等，各类污染物排放达到国家、省和本市有关标准；
> （三）法律、法规的其他规定。

[第 27 条 · 全文 · 查看 Lean 形式化](大同市生活垃圾分类管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsStorageLimit (seconds : Nat) : Prop :=
  seconds ≤ 86400

theorem storage_over_limit (seconds : Nat) (h : 86400 < seconds) :
    ¬ meetsStorageLimit seconds := by
  intro meets
  exact Nat.not_lt_of_ge meets h

example : meetsStorageLimit 86400 := by unfold meetsStorageLimit; decide
example : ¬ meetsStorageLimit 86401 := by unfold meetsStorageLimit; decide
```

</details>

### [大同市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412)

索引公布日 2026-04-21。

> 第三十六条　本条例自2026年5月1日起施行。

[第 36 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [大同市生活垃圾分类管理条例](原文/大同市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812) | 37 | [27](大同市生活垃圾分类管理条例.lean#L15) |
| [云冈石窟保护条例](原文/云冈石窟保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d) | 46 | [第 39 条 · 罚款区间](数值规则.lean#L11) |
| [大同土林保护条例](原文/大同土林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L24) |
| [大同市人民代表大会常务委员会监督工作条例](原文/大同市人民代表大会常务委员会监督工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa) | 82 | [第 40 条 · 期限余量](数值规则.lean#L37) |
| [大同市人民代表大会常务委员会讨论决定重大事项的规定](原文/大同市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711) | 18 | [第 15 条 · 期限余量](数值规则.lean#L50) |
| [大同市人民代表大会常务委员会议事规则](原文/大同市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917) | 39 | [第 38 条 · 期限余量](数值规则.lean#L63) |
| [大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法](原文/大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b) | 47 | [第 37 条 · 期限余量](数值规则.lean#L76) |
| [大同市人民防空工程建设和管理条例](原文/大同市人民防空工程建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00) | 32 | [第 16 条 · 期限余量](数值规则.lean#L90) |
| [大同市企业集体合同条例](原文/大同市企业集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9) | 26 | [第 16 条 · 期限余量](数值规则.lean#L104) |
| [大同市企务公开条例](原文/大同市企务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55) | 16 | [第 10 条 · 期限余量](数值规则.lean#L117) |
| [大同市促进博物馆发展条例](原文/大同市促进博物馆发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e) | 29 | [第 14 条 · 期限余量](数值规则.lean#L131) |
| [大同市再生资源回收利用管理条例](原文/大同市再生资源回收利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L145) |
| [大同市地方立法条例](原文/大同市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709) | 63 | [第 37 条 · 期限余量](数值规则.lean#L160) |
| [大同市城乡规划条例](原文/大同市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c) | 91 | [第 86 条 · 罚款区间](数值规则.lean#L173) |
| [大同市城市供水条例](原文/大同市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2) | 49 | [第 25 条 · 期限余量](数值规则.lean#L186) |
| [大同市城市供热条例](原文/大同市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808) | 56 | [第 28 条 · 期限余量](数值规则.lean#L200) |
| [大同市城市养犬管理条例](原文/大同市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9) | 45 | [第 17 条 · 期限余量](数值规则.lean#L213) |
| [大同市城市市容和环境卫生管理办法](原文/大同市城市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L226) |
| [大同市城市绿化条例](原文/大同市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778) | 42 | [第 37 条 · 罚款区间](数值规则.lean#L239) |
| [大同市城市节约用水管理条例](原文/大同市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444) | 41 | [第 35 条 · 罚款区间](数值规则.lean#L252) |
| [大同市市政设施管理条例](原文/大同市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913) | 49 | [第 38 条 · 期限余量](数值规则.lean#L265) |
| [大同市建筑安全生产监督管理条例](原文/大同市建筑安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea) | 38 | [第 10 条 · 期限余量](数值规则.lean#L278) |
| [大同市建筑节能条例](原文/大同市建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446) | 40 | [第 36 条 · 罚款区间](数值规则.lean#L292) |
| [大同市御河流域生态保护条例](原文/大同市御河流域生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f) | 31 | [第 29 条 · 罚款区间](数值规则.lean#L305) |
| [大同市户外广告管理规定](原文/大同市户外广告管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66) | 29 | [第 10 条 · 期限余量](数值规则.lean#L320) |
| [大同市散装水泥和预拌混凝土管理条例](原文/大同市散装水泥和预拌混凝土管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408) | 27 | [第 22 条 · 罚款区间](数值规则.lean#L333) |
| [大同市文瀛湖保护条例](原文/大同市文瀛湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8) | 23 | [第 20 条 · 罚款区间](数值规则.lean#L346) |
| [大同市旅游条例](原文/大同市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc) | 52 | [第 49 条 · 罚款区间](数值规则.lean#L363) |
| [大同市机动车排气污染防治条例](原文/大同市机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d) | 24 | [第 18 条 · 罚款区间](数值规则.lean#L377) |
| [大同市村务公开条例](原文/大同市村务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453) | 21 | [第 18 条 · 期限余量](数值规则.lean#L390) |
| [大同市殡葬管理办法](原文/大同市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd) | 21 | [第 15 条 · 罚款区间](数值规则.lean#L404) |
| [大同市气象设施和探测环境保护条例](原文/大同市气象设施和探测环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69) | 27 | [第 26 条 · 罚款区间](数值规则.lean#L422) |
| [大同市水土保持条例](原文/大同市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L436) |
| [大同市河道管理条例](原文/大同市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d) | 29 | [第 25 条 · 罚款区间](数值规则.lean#L449) |
| [大同市海绵城市建设管理条例](原文/大同市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404) | 34 | [第 31 条 · 罚款区间](数值规则.lean#L462) |
| [大同市消防条例](原文/大同市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412) | 36 | [36](施行日期.lean#L1) |
| [大同市煤炭资源保护办法](原文/大同市煤炭资源保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735) | 49 | [第 45 条 · 罚款区间](数值规则.lean#L477) |
| [大同市燃煤污染防治条例](原文/大同市燃煤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e) | 22 | [第 20 条 · 罚款区间](数值规则.lean#L493) |
| [大同市物业管理条例](原文/大同市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1) | 61 | [第 11 条 · 期限余量](数值规则.lean#L506) |
| [大同市电动车管理条例](原文/大同市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59) | 34 | [第 13 条 · 期限余量](数值规则.lean#L521) |
| [大同市电梯安全条例](原文/大同市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01) | 43 | [第 23 条 · 期限余量](数值规则.lean#L534) |
| [大同市行政执法责任制条例](原文/大同市行政执法责任制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f) | 41 | [第 38 条 · 期限余量](数值规则.lean#L547) |
| [大同市餐厨废弃物管理条例](原文/大同市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837) | 29 | [第 11 条 · 期限余量](数值规则.lean#L560) |
| [大同市饮用水水源保护条例](原文/大同市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L573) |
| [恒山风景名胜区保护条例](原文/恒山风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L586) |
| [大同古城保护条例](原文/大同古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768e51dc020f35) | 待核 | — |
| [大同市乡镇人民代表大会工作条例](原文/大同市乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d) | 52 | — |
| [大同市人民代表大会常务委员会人事任免办法](原文/大同市人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3) | 38 | — |
| [大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法](原文/大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39) | 16 | — |
| [大同市人民代表大会议事规则](原文/大同市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663) | 72 | — |
| [大同市农村公路养护管理条例](原文/大同市农村公路养护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06) | 42 | — |
| [大同市农村自建房屋质量管理条例](原文/大同市农村自建房屋质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25) | 22 | — |
| [大同市地下空间规划管理条例](原文/大同市地下空间规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93) | 28 | — |
| [大同市城镇排水与污水处理条例](原文/大同市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b) | 33 | — |
| [大同市大气污染防治条例](原文/大同市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037) | 33 | — |
| [大同市大清河流域生态修复与保护条例](原文/大同市大清河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1) | 26 | — |
| [大同市学校校园和周边环境保护条例](原文/大同市学校校园和周边环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0) | 38 | — |
| [大同市文明行为条例](原文/大同市文明行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf) | 31 | — |
| [大同市智慧城市促进条例](原文/大同市智慧城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3) | 45 | — |
| [大同市村民讨论决定重大事项条例](原文/大同市村民讨论决定重大事项条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827) | 16 | — |
| [大同市桑干河流域生态修复与保护条例](原文/大同市桑干河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500188289a460d1ef4) | 待核 | — |
| [大同市档案条例](原文/大同市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8) | 32 | — |
| [大同市水污染防治条例](原文/大同市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8) | 38 | — |
| [大同市水资源管理条例](原文/大同市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e) | 26 | — |
| [大同市泉域水资源保护条例](原文/大同市泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88) | 22 | — |
| [大同市湿地保护条例](原文/大同市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f) | 20 | — |
| [大同市长城保护条例](原文/大同市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701852d3aea997199) | 待核 | — |
| [大同市预防和制止家庭暴力条例](原文/大同市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928) | 29 | — |
| [大同火山群保护条例](原文/大同火山群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c) | 18 | — |
