# 唐山市地方性法规

[返回河北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **45 件**。其中 41 件合计 **1,743 条**，4 件条数待核。已开始 32 件，含 31 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [唐山市城市供水用水管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1)

2020年6月7日通过，2020年9月24日河北省人大常委会批准，2020年9月28日公布。

> 第十二条　新建、改建、扩建的城市供水设施，在投入使用或者与城市公共供水管网系统连接通水前，应当进行清洗消毒，并经具有相应资质的水质检测机构检测合格后，方可投入使用。

[第 12 条 · 全文 · 查看 Lean 形式化](唐山市城市供水用水管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsPrerequisites (cleanedAndDisinfected qualifiedTestPassed : Bool) : Prop :=
  cleanedAndDisinfected = true ∧ qualifiedTestPassed = true

theorem missing_qualified_pass_precludes_readiness (cleanedAndDisinfected : Bool) :
    ¬ meetsPrerequisites cleanedAndDisinfected false := by
  intro meets
  cases meets.2

example : meetsPrerequisites true true := by unfold meetsPrerequisites; decide
example : ¬ meetsPrerequisites false true := by unfold meetsPrerequisites; decide
example : ¬ meetsPrerequisites true false := by unfold meetsPrerequisites; decide
```

</details>

### [唐山市出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0)

索引公布日 2026-07-24。

> 第五十条　本条例自2026年11月1日起施行。

[第 50 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [唐山市城市供水用水管理条例](原文/唐山市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1) | 61 | [12](唐山市城市供水用水管理条例.lean#L15) |
| [唐山市12345政务服务便民热线条例](原文/唐山市12345政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185) | 51 | [第 33 条 · 期限余量](数值规则.lean#L11) |
| [唐山市优化营商环境若干规定](原文/唐山市优化营商环境若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754) | 29 | [第 5 条 · 期限余量](数值规则.lean#L24) |
| [唐山市促进企业科技进步条例](原文/唐山市促进企业科技进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L38) |
| [唐山市全域旅游促进条例](原文/唐山市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b) | 66 | [第 46 条 · 期限余量](数值规则.lean#L51) |
| [唐山市养犬管理条例](原文/唐山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6) | 43 | [第 24 条 · 期限余量](数值规则.lean#L66) |
| [唐山市农村集体资产管理条例](原文/唐山市农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L80) |
| [唐山市出租汽车管理条例](原文/唐山市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0) | 50 | [50](施行日期.lean#L1) |
| [唐山市地名管理条例](原文/唐山市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232) | 27 | [第 12 条 · 期限余量](数值规则.lean#L100) |
| [唐山市地方立法条例](原文/唐山市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32) | 60 | [第 44 条 · 期限余量](数值规则.lean#L114) |
| [唐山市城乡规划条例](原文/唐山市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2) | 85 | [第 42 条 · 期限余量](数值规则.lean#L128) |
| [唐山市城市市容和环境卫生条例](原文/唐山市城市市容和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788) | 42 | [第 15 条 · 罚款区间](数值规则.lean#L142) |
| [唐山市城市绿化管理条例](原文/唐山市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1) | 44 | [第 30 条 · 期限余量](数值规则.lean#L155) |
| [唐山市大气污染防治若干规定](原文/唐山市大气污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e) | 20 | [第 13 条 · 罚款区间](数值规则.lean#L169) |
| [唐山市工业遗产保护与利用条例](原文/唐山市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee) | 36 | [第 34 条 · 罚款区间](数值规则.lean#L182) |
| [唐山市市政工程设施管理条例](原文/唐山市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782) | 49 | [第 45 条 · 罚款区间](数值规则.lean#L195) |
| [唐山市截瘫疗养院保护利用条例](原文/唐山市截瘫疗养院保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001) | 21 | [第 19 条 · 罚款区间](数值规则.lean#L208) |
| [唐山市房地产交易管理条例](原文/唐山市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538) | 60 | [第 55 条 · 罚款区间](数值规则.lean#L221) |
| [唐山市文明行为促进条例](原文/唐山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9) | 49 | [第 45 条 · 罚款区间](数值规则.lean#L234) |
| [唐山市水利工程管理办法](原文/唐山市水利工程管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647) | 32 | [第 25 条 · 罚款区间](数值规则.lean#L247) |
| [唐山市消防车通道管理规定](原文/唐山市消防车通道管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b) | 14 | [第 10 条 · 罚款区间](数值规则.lean#L260) |
| [唐山市港口条例](原文/唐山市港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L279) |
| [唐山市爱国卫生与健康促进条例](原文/唐山市爱国卫生与健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L292) |
| [唐山市物业管理条例](原文/唐山市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4) | 89 | [第 74 条 · 期限余量](数值规则.lean#L305) |
| [唐山市献血用血条例](原文/唐山市献血用血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d) | 37 | [第 28 条 · 罚款区间](数值规则.lean#L318) |
| [唐山市生态环境保护条例](原文/唐山市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d) | 54 | [第 49 条 · 罚款区间](数值规则.lean#L331) |
| [唐山市社会信用建设促进条例](原文/唐山市社会信用建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74) | 55 | [第 47 条 · 期限余量](数值规则.lean#L344) |
| [唐山市职工工资集体协商条例](原文/唐山市职工工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d) | 45 | [第 39 条 · 期限余量](数值规则.lean#L359) |
| [唐山市节约用水若干规定](原文/唐山市节约用水若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214) | 20 | [第 12 条 · 罚款区间](数值规则.lean#L372) |
| [唐山市邮政条例](原文/唐山市邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40) | 41 | [第 8 条 · 期限余量](数值规则.lean#L386) |
| [唐山市防震减灾条例](原文/唐山市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917) | 53 | [第 49 条 · 罚款区间](数值规则.lean#L399) |
| [唐山市集中式饮用水水源地保护管理条例](原文/唐山市集中式饮用水水源地保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903) | 37 | [第 35 条 · 罚款区间](数值规则.lean#L417) |
| [唐山市中国北方瓷都振兴促进条例](原文/唐山市中国北方瓷都振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb) | 37 | — |
| [唐山市人民代表大会常务委员会关于修改部分地方性法规的决定](原文/唐山市人民代表大会常务委员会关于修改部分地方性法规的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c86aa3820) | 待核 | — |
| [唐山市人民代表大会常务委员会关于修改部分法规的决定](原文/唐山市人民代表大会常务委员会关于修改部分法规的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c90503824) | 待核 | — |
| [唐山市人民代表大会常务委员会关于废止地方性法规中若干行政许可规定的决定](原文/唐山市人民代表大会常务委员会关于废止地方性法规中若干行政许可规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f64e53fba49e6) | 待核 | — |
| [唐山市人民代表大会常务委员会关于第二批废止地方性法规中若干行政许可规定的决定](原文/唐山市人民代表大会常务委员会关于第二批废止地方性法规中若干行政许可规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f64c4cd034974) | 待核 | — |
| [唐山市全民健身条例](原文/唐山市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb) | 35 | — |
| [唐山市农村公路条例](原文/唐山市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605) | 40 | — |
| [唐山市志愿服务条例](原文/唐山市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f) | 37 | — |
| [唐山市文物保护管理办法](原文/唐山市文物保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294) | 23 | — |
| [唐山市档案工作管理办法](原文/唐山市档案工作管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18) | 29 | — |
| [唐山市防灾减灾救灾条例](原文/唐山市防灾减灾救灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31) | 51 | — |
| [唐山市预防未成年人犯罪条例](原文/唐山市预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f) | 51 | — |
| [清东陵保护管理办法](原文/清东陵保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c) | 19 | — |
