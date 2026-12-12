# 合肥市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **66 件**。其中 66 件合计 **2,622 条**，0 件条数待核。已开始 44 件，含 43 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [合肥市全民健身场地设施条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14)

2024年8月28日通过，2024年9月29日安徽省人大常委会批准，2024年10月15日公布。

> 第十三条　公共全民健身场地设施的重建、改建应当按照国家的规定办理报批手续，其配置标准、建筑面积等不得降低。

[第 13 条 · 全文 · 查看 Lean 形式化](合肥市全民健身场地设施条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsNamedRequirements (beforeArea afterArea : Nat)
    (approvalProper configurationMaintained : Bool) : Prop :=
  approvalProper = true ∧ configurationMaintained = true ∧ beforeArea ≤ afterArea

theorem area_decrease_precludes_compliance (beforeArea afterArea : Nat)
    (approvalProper configurationMaintained : Bool) (h : afterArea < beforeArea) :
    ¬ meetsNamedRequirements beforeArea afterArea approvalProper configurationMaintained := by
  intro meets
  exact Nat.not_lt_of_ge meets.2.2 h

example : meetsNamedRequirements 100 100 true true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 99 true true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 100 false true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 100 true false := by unfold meetsNamedRequirements; decide
```

</details>

### [合肥市城市更新条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9)

索引公布日 2026-10-09。

> 第四十五条　本条例自2026年11月1日起施行。

[第 45 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [合肥市全民健身场地设施条例](原文/合肥市全民健身场地设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14) | 26 | [13](合肥市全民健身场地设施条例.lean#L16) |
| [合肥市三河历史文化名镇保护条例](原文/合肥市三河历史文化名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69) | 32 | [第 27 条 · 罚款区间](数值规则.lean#L11) |
| [合肥市中小学校学生人身伤害事故预防与处理条例](原文/合肥市中小学校学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1) | 39 | [第 23 条 · 期限余量](数值规则.lean#L24) |
| [合肥市优化投资环境条例](原文/合肥市优化投资环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381) | 44 | [第 26 条 · 期限余量](数值规则.lean#L37) |
| [合肥市优化营商环境条例](原文/合肥市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9) | 60 | [第 9 条 · 期限余量](数值规则.lean#L52) |
| [合肥市住宅小区物业管理条例](原文/合肥市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff) | 51 | [第 49 条 · 罚款区间](数值规则.lean#L67) |
| [合肥市公共资源交易管理条例](原文/合肥市公共资源交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b) | 41 | [第 32 条 · 期限余量](数值规则.lean#L83) |
| [合肥市养犬管理条例](原文/合肥市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559) | 40 | [第 16 条 · 期限余量](数值规则.lean#L98) |
| [合肥市制止餐饮浪费行为条例](原文/合肥市制止餐饮浪费行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L113) |
| [合肥市劳动用工条例](原文/合肥市劳动用工条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5) | 46 | [第 31 条 · 罚款区间](数值规则.lean#L126) |
| [合肥市地下管线条例](原文/合肥市地下管线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293) | 53 | [第 23 条 · 期限余量](数值规则.lean#L139) |
| [合肥市地下综合管廊条例](原文/合肥市地下综合管廊条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c) | 34 | [第 27 条 · 罚款区间](数值规则.lean#L152) |
| [合肥市城乡规划条例](原文/合肥市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5) | 63 | [第 47 条 · 期限余量](数值规则.lean#L165) |
| [合肥市城市供水条例](原文/合肥市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4) | 58 | [第 35 条 · 期限余量](数值规则.lean#L180) |
| [合肥市城市更新条例](原文/合肥市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9) | 45 | [45](施行日期.lean#L1) |
| [合肥市城市管理条例](原文/合肥市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847) | 58 | [第 49 条 · 期限余量](数值规则.lean#L195) |
| [合肥市城市绿化管理条例](原文/合肥市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed) | 42 | [第 37 条 · 罚款区间](数值规则.lean#L210) |
| [合肥市城市节约用水管理条例](原文/合肥市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2) | 25 | [第 23 条 · 罚款区间](数值规则.lean#L230) |
| [合肥市城市轨道交通条例](原文/合肥市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f) | 63 | [第 29 条 · 期限余量](数值规则.lean#L246) |
| [合肥市城市集中供热管理条例](原文/合肥市城市集中供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2) | 45 | [第 40 条 · 罚款区间](数值规则.lean#L260) |
| [合肥市大气污染防治条例](原文/合肥市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006) | 33 | [第 28 条 · 罚款区间](数值规则.lean#L273) |
| [合肥市居家养老服务条例](原文/合肥市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c) | 45 | [第 42 条 · 罚款区间](数值规则.lean#L286) |
| [合肥市工会劳动法律监督条例](原文/合肥市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0) | 22 | [第 18 条 · 期限余量](数值规则.lean#L299) |
| [合肥市市容和环境卫生管理条例](原文/合肥市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38) | 64 | [第 56 条 · 罚款区间](数值规则.lean#L318) |
| [合肥市市政设施管理条例](原文/合肥市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea) | 55 | [第 41 条 · 期限余量](数值规则.lean#L331) |
| [合肥市建筑垃圾管理条例](原文/合肥市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f) | 39 | [第 33 条 · 罚款区间](数值规则.lean#L345) |
| [合肥市文明行为促进条例](原文/合肥市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L358) |
| [合肥市文物保护办法](原文/合肥市文物保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c) | 38 | [第 22 条 · 期限余量](数值规则.lean#L371) |
| [合肥市机动车公共停车场条例](原文/合肥市机动车公共停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L384) |
| [合肥市机动车和非道路移动机械排放污染防治条例](原文/合肥市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004) | 27 | [第 9 条 · 期限余量](数值规则.lean#L397) |
| [合肥市水工程管理条例](原文/合肥市水工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d) | 33 | [第 26 条 · 罚款区间](数值规则.lean#L412) |
| [合肥市水环境保护条例](原文/合肥市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa) | 50 | [第 8 条 · 罚款区间](数值规则.lean#L427) |
| [合肥市水资源管理办法](原文/合肥市水资源管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553) | 45 | [第 24 条 · 期限余量](数值规则.lean#L442) |
| [合肥市河道管理条例](原文/合肥市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024) | 40 | [第 37 条 · 罚款区间](数值规则.lean#L456) |
| [合肥市消防条例](原文/合肥市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9) | 57 | [第 54 条 · 罚款区间](数值规则.lean#L469) |
| [合肥市燃放烟花爆竹管理规定](原文/合肥市燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae2344198) | 20 | [第 15 条 · 罚款区间](数值规则.lean#L482) |
| [合肥市燃气管理条例](原文/合肥市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d) | 43 | [第 39 条 · 罚款区间](数值规则.lean#L495) |
| [合肥市环城公园管理办法](原文/合肥市环城公园管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L508) |
| [合肥市生活垃圾分类管理条例](原文/合肥市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4) | 35 | [第 30 条 · 罚款区间](数值规则.lean#L521) |
| [合肥市统计管理条例](原文/合肥市统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea) | 32 | [第 19 条 · 期限余量](数值规则.lean#L534) |
| [合肥市绿色建筑发展条例](原文/合肥市绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65) | 56 | [第 12 条 · 期限余量](数值规则.lean#L549) |
| [合肥市道路交通安全条例](原文/合肥市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539) | 68 | [第 55 条 · 罚款区间](数值规则.lean#L563) |
| [合肥市非机动车安全管理条例](原文/合肥市非机动车安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f) | 34 | [第 24 条 · 期限余量](数值规则.lean#L581) |
| [合肥市预算审查监督条例](原文/合肥市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e) | 32 | [第 29 条 · 期限余量](数值规则.lean#L596) |
| [合肥市人民代表大会及其常务委员会立法条例](原文/合肥市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb) | 43 | — |
| [合肥市促进民营经济发展条例](原文/合肥市促进民营经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624) | 46 | — |
| [合肥市公园条例](原文/合肥市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046) | 35 | — |
| [合肥市古树名木保护条例](原文/合肥市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632) | 22 | — |
| [合肥市噪声污染防治条例](原文/合肥市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c) | 55 | — |
| [合肥市城乡网格化服务管理条例](原文/合肥市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3) | 22 | — |
| [合肥市基本农田保护条例](原文/合肥市基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2) | 43 | — |
| [合肥市市区义务教育阶段学校规划建设的规定](原文/合肥市市区义务教育阶段学校规划建设的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332) | 23 | — |
| [合肥市市直机关公务员转任办法](原文/合肥市市直机关公务员转任办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab) | 25 | — |
| [合肥市志愿服务条例](原文/合肥市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1) | 34 | — |
| [合肥市技术经理人培育发展条例](原文/合肥市技术经理人培育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5) | 24 | — |
| [合肥市拥军优属条例](原文/合肥市拥军优属条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6) | 36 | — |
| [合肥市控制义务教育阶段学生非正常辍学的规定](原文/合肥市控制义务教育阶段学生非正常辍学的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac) | 24 | — |
| [合肥市智能网联汽车应用促进条例](原文/合肥市智能网联汽车应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1) | 30 | — |
| [合肥市民兵预备役工作条例](原文/合肥市民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283621907602) | 32 | — |
| [合肥市献血条例](原文/合肥市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c) | 32 | — |
| [合肥市知识产权保护与促进条例](原文/合肥市知识产权保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205) | 53 | — |
| [合肥市社会治安综合治理条例](原文/合肥市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3) | 24 | — |
| [合肥市科学技术普及条例](原文/合肥市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4) | 29 | — |
| [合肥市科技创新条例](原文/合肥市科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab) | 49 | — |
| [合肥市防震减灾条例](原文/合肥市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12) | 41 | — |
| [合肥市饮用水水源保护条例](原文/合肥市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb) | 34 | — |
