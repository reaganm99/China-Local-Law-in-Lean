# 南昌市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **70 件**。其中 67 件合计 **2,796 条**，3 件条数待核。已开始 45 件，含 44 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [南昌市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076)

2024年12月30日通过，2025年3月26日江西省人大常委会批准。

> 第三十一条　电梯检验、检测机构应当自受理之日起二十个工作日内完成检验、检测；经本机构负责人批准，可以延长十个工作日。检验、检测工作完成后五个工作日内，出具检验、检测报告。
> 电梯经检验、检测发现问题需要整改的，电梯使用管理人应当按照国家安全技术规范进行整改；整改期限不计入检验、检测期限。

[第 31 条 · 第一款第一句及第二款第二分句 · 查看 Lean 形式化](南昌市电梯安全管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def timelyCompletion (countedWorkdays : Nat) (extensionApproved : Bool) : Prop :=
  countedWorkdays ≤ (if extensionApproved then 30 else 20)

theorem completion_after_twenty_iff_approved (countedWorkdays : Nat)
    (extensionApproved : Bool) (afterBase : 20 < countedWorkdays) (withinExtended : countedWorkdays ≤ 30) :
    timelyCompletion countedWorkdays extensionApproved ↔ extensionApproved = true := by
  cases extensionApproved <;> simp [timelyCompletion, withinExtended] <;> omega

example : timelyCompletion 20 false := by unfold timelyCompletion; decide
example : ¬ timelyCompletion 21 false := by unfold timelyCompletion; decide
example : timelyCompletion 30 true := by unfold timelyCompletion; decide
example : ¬ timelyCompletion 31 true := by unfold timelyCompletion; decide
```

</details>

### [南昌市城市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef)

索引公布日 2026-04-03。

> 第五十五条　本条例自2026年7月1日起施行。

[第 55 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [南昌市电梯安全管理条例](原文/南昌市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076) | 47 | [31](南昌市电梯安全管理条例.lean#L16) |
| [南昌市中心城区农贸市场管理条例](原文/南昌市中心城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8) | 62 | [第 54 条 · 罚款区间](数值规则.lean#L11) |
| [南昌市人民代表大会常务委员会规范性文件备案审查规定](原文/南昌市人民代表大会常务委员会规范性文件备案审查规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3) | 22 | [第 10 条 · 期限余量](数值规则.lean#L24) |
| [南昌市人民代表大会常务委员会议事规则](原文/南昌市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498) | 48 | [第 47 条 · 期限余量](数值规则.lean#L37) |
| [南昌市低碳发展促进条例](原文/南昌市低碳发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a) | 63 | [第 58 条 · 罚款区间](数值规则.lean#L51) |
| [南昌市住房公积金管理条例](原文/南昌市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615) | 46 | [第 13 条 · 期限余量](数值规则.lean#L64) |
| [南昌市公园条例](原文/南昌市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L77) |
| [南昌市养犬管理条例](原文/南昌市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4) | 54 | [第 38 条 · 期限余量](数值规则.lean#L92) |
| [南昌市军山湖保护条例](原文/南昌市军山湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7) | 39 | [第 31 条 · 罚款区间](数值规则.lean#L105) |
| [南昌市历史文化名城保护条例](原文/南昌市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8) | 45 | [第 41 条 · 罚款区间](数值规则.lean#L118) |
| [南昌市城乡建设档案管理条例](原文/南昌市城乡建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L131) |
| [南昌市城乡规划管理规定](原文/南昌市城乡规划管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4) | 47 | [第 14 条 · 期限余量](数值规则.lean#L144) |
| [南昌市城市供水和节约用水管理条例](原文/南昌市城市供水和节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e) | 61 | [第 28 条 · 期限余量](数值规则.lean#L158) |
| [南昌市城市公共汽车电车客运管理条例](原文/南昌市城市公共汽车电车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749) | 46 | [第 37 条 · 罚款区间](数值规则.lean#L174) |
| [南昌市城市地下管线管理条例](原文/南昌市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef) | 55 | [55](施行日期.lean#L1) |
| [南昌市城市市容和环境卫生管理条例](原文/南昌市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1) | 50 | [第 20 条 · 期限余量](数值规则.lean#L187) |
| [南昌市城市建筑垃圾管理条例](原文/南昌市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2) | 45 | [第 14 条 · 期限余量](数值规则.lean#L200) |
| [南昌市城市房屋租赁管理条例](原文/南昌市城市房屋租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142) | 16 | [第 10 条 · 期限余量](数值规则.lean#L215) |
| [南昌市城市水土保持条例](原文/南昌市城市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61) | 32 | [第 14 条 · 期限余量](数值规则.lean#L228) |
| [南昌市城市管理条例](原文/南昌市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e) | 69 | [第 51 条 · 期限余量](数值规则.lean#L243) |
| [南昌市城市绿化管理规定](原文/南昌市城市绿化管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66) | 47 | [第 41 条 · 罚款区间](数值规则.lean#L258) |
| [南昌市城市道路管理条例](原文/南昌市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2) | 56 | [第 50 条 · 罚款区间](数值规则.lean#L278) |
| [南昌市城市防洪条例](原文/南昌市城市防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e) | 58 | [第 50 条 · 罚款区间](数值规则.lean#L291) |
| [南昌市娱乐场所治安管理条例](原文/南昌市娱乐场所治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea) | 31 | [第 19 条 · 期限余量](数值规则.lean#L304) |
| [南昌市安全生产条例](原文/南昌市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f) | 45 | [第 38 条 · 罚款区间](数值规则.lean#L328) |
| [南昌市实施《中华人民共和国集会游行示威法》若干规定](原文/南昌市实施《中华人民共和国集会游行示威法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e) | 23 | [第 13 条 · 期限余量](数值规则.lean#L341) |
| [南昌市居家养老服务条例](原文/南昌市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f) | 48 | [第 43 条 · 罚款区间](数值规则.lean#L355) |
| [南昌市工业节约能源监察条例](原文/南昌市工业节约能源监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8) | 31 | [第 22 条 · 期限余量](数值规则.lean#L368) |
| [南昌市工会劳动法律监督条例](原文/南昌市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f) | 33 | [第 20 条 · 期限余量](数值规则.lean#L381) |
| [南昌市建筑市场管理规定](原文/南昌市建筑市场管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44) | 41 | [第 22 条 · 期限余量](数值规则.lean#L395) |
| [南昌市房屋使用安全管理条例](原文/南昌市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d) | 50 | [第 29 条 · 期限余量](数值规则.lean#L408) |
| [南昌市拥军优属条例](原文/南昌市拥军优属条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d) | 40 | [第 38 条 · 罚款区间](数值规则.lean#L423) |
| [南昌市散装水泥应用管理条例](原文/南昌市散装水泥应用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886) | 31 | [第 21 条 · 期限余量](数值规则.lean#L436) |
| [南昌市水资源条例](原文/南昌市水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f) | 46 | [第 42 条 · 罚款区间](数值规则.lean#L451) |
| [南昌市消防条例](原文/南昌市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25) | 54 | [第 51 条 · 罚款区间](数值规则.lean#L464) |
| [南昌市涉及国家安全事项建设项目管理条例](原文/南昌市涉及国家安全事项建设项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b) | 25 | [第 24 条 · 期限余量](数值规则.lean#L477) |
| [南昌市燃气管理条例](原文/南昌市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886) | 60 | [第 11 条 · 期限余量](数值规则.lean#L490) |
| [南昌市电动自行车管理条例](原文/南昌市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2) | 49 | [第 14 条 · 期限余量](数值规则.lean#L504) |
| [南昌市禁止燃放烟花爆竹规定](原文/南昌市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c) | 18 | [第 14 条 · 罚款区间](数值规则.lean#L521) |
| [南昌市粉煤灰综合利用管理条例](原文/南昌市粉煤灰综合利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L534) |
| [南昌市职业教育条例](原文/南昌市职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c) | 47 | [第 43 条 · 罚款区间](数值规则.lean#L554) |
| [南昌市见义勇为人员奖励和保护条例](原文/南昌市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79) | 36 | [第 10 条 · 期限余量](数值规则.lean#L567) |
| [南昌市轨道交通条例](原文/南昌市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890) | 60 | [第 37 条 · 期限余量](数值规则.lean#L580) |
| [南昌市青山湖保护条例](原文/南昌市青山湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3) | 27 | [第 20 条 · 罚款区间](数值规则.lean#L594) |
| [南昌市饮用水水源保护条例](原文/南昌市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43) | 44 | [第 20 条 · 期限余量](数值规则.lean#L612) |
| [南昌市人民代表大会议事规则](原文/南昌市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a) | 70 | — |
| [南昌市人民防空设施管理规定](原文/南昌市人民防空设施管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a854b5b82) | 20 | — |
| [南昌市优化投资环境条例](原文/南昌市优化投资环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e) | 75 | — |
| [南昌市促进发展新型墙体材料条例](原文/南昌市促进发展新型墙体材料条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5) | 20 | — |
| [南昌市公益林保护条例](原文/南昌市公益林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beacd5d01) | 待核 | — |
| [南昌市制定地方性法规条例](原文/南昌市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06) | 69 | — |
| [南昌市国有企业法定代表人任期经济责任审计条例](原文/南昌市国有企业法定代表人任期经济责任审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128094dc14b36) | 32 | — |
| [南昌市国民经济和社会发展计划审查监督条例](原文/南昌市国民经济和社会发展计划审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907) | 23 | — |
| [南昌市城市中小学校用地保护规定](原文/南昌市城市中小学校用地保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c) | 21 | — |
| [南昌市城市出租汽车管理条例](原文/南昌市城市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9) | 47 | — |
| [南昌市城市湖泊保护条例](原文/南昌市城市湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a1d7036ef) | 待核 | — |
| [南昌市工业园区环境保护管理条例](原文/南昌市工业园区环境保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d) | 26 | — |
| [南昌市市政工程设施管理条例](原文/南昌市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377) | 48 | — |
| [南昌市数字经济促进条例](原文/南昌市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99) | 69 | — |
| [南昌市文明行为促进条例](原文/南昌市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0) | 46 | — |
| [南昌市机动车和非道路移动机械排放污染防治若干规定](原文/南昌市机动车和非道路移动机械排放污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981) | 18 | — |
| [南昌市森林公园管理条例](原文/南昌市森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74) | 27 | — |
| [南昌市殡葬管理条例](原文/南昌市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb) | 51 | — |
| [南昌市滕王阁名胜区保护条例](原文/南昌市滕王阁名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d) | 24 | — |
| [南昌市爱国卫生工作条例](原文/南昌市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779) | 40 | — |
| [南昌市科学技术投入条例](原文/南昌市科学技术投入条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea) | 35 | — |
| [南昌市荣誉市民条例](原文/南昌市荣誉市民条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec) | 16 | — |
| [南昌市防雷减灾条例](原文/南昌市防雷减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452ca76a310bc) | 待核 | — |
| [南昌经济技术开发区条例](原文/南昌经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96) | 27 | — |
| [南昌高新技术产业开发区条例](原文/南昌高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d) | 57 | — |
