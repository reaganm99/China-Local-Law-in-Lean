# 淮南市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **45 件**。其中 40 件合计 **1,442 条**，5 件条数待核。已开始 30 件，含 29 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [淮南市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0)

国家库镜像公布日 2022-08-09，施行日 2022-09-01。

> 第二十一条　除不可抗力外，维护保养单位接到电梯困人故障报告后，城区范围内不超过三十分钟，其他区域一般不超过一小时到达现场实施救援。

[第 21 条 · 维护保养人员到场时限 · 查看 Lean 形式化](淮南市电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
def deadline (inner : Bool) (forceMajeure : Bool) (ordinary : Bool) : Option Nat :=
  if forceMajeure then none else
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true false true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true false true = some 1800 := by decide
example : deadline false false true = some 3600 := by decide
example : deadline true true true = none := by decide
example : deadline false false false = none := by decide
```

</details>

### [淮南市淮南牛肉汤产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079)

索引公布日 2026-01-08。

> 第四十三条　本条例自2026年2月1日起施行。

[第 43 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260201 day

theorem boundary : ¬ started 20260131 ∧ started 20260201 := by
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
| [淮南市电梯安全管理条例](原文/淮南市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0) | 31 | [21](淮南市电梯安全管理条例.lean#L13) |
| [淮南市中小学校学生人身伤害事故预防与处理条例](原文/淮南市中小学校学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8) | 40 | [第 20 条 · 期限余量](数值规则.lean#L11) |
| [淮南市人民代表大会及其常务委员会立法条例](原文/淮南市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0) | 45 | [第 20 条 · 期限余量](数值规则.lean#L26) |
| [淮南市住宅小区物业管理条例](原文/淮南市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f) | 48 | [第 27 条 · 期限余量](数值规则.lean#L39) |
| [淮南市保护和奖励见义勇为人员条例](原文/淮南市保护和奖励见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4) | 29 | [第 10 条 · 期限余量](数值规则.lean#L62) |
| [淮南市停车场建设管理条例](原文/淮南市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498) | 34 | [第 31 条 · 罚款区间](数值规则.lean#L75) |
| [淮南市公共资源交易管理条例](原文/淮南市公共资源交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850) | 35 | [第 21 条 · 期限余量](数值规则.lean#L88) |
| [淮南市公园管理条例](原文/淮南市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L102) |
| [淮南市养犬管理条例](原文/淮南市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c) | 40 | [第 14 条 · 期限余量](数值规则.lean#L115) |
| [淮南市反餐饮浪费条例](原文/淮南市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L128) |
| [淮南市地名管理条例](原文/淮南市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7) | 38 | [第 11 条 · 期限余量](数值规则.lean#L141) |
| [淮南市城乡规划条例](原文/淮南市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd) | 48 | [第 20 条 · 期限余量](数值规则.lean#L155) |
| [淮南市城市供水用水管理条例](原文/淮南市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8) | 39 | [第 9 条 · 期限余量](数值规则.lean#L170) |
| [淮南市城市保障性住房条例](原文/淮南市城市保障性住房条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d) | 41 | [第 33 条 · 期限余量](数值规则.lean#L184) |
| [淮南市城市市容和环境卫生管理条例](原文/淮南市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0) | 49 | [第 23 条 · 罚款区间](数值规则.lean#L198) |
| [淮南市城市建设档案管理条例](原文/淮南市城市建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31) | 37 | [第 35 条 · 期限余量](数值规则.lean#L212) |
| [淮南市城市管理条例](原文/淮南市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0) | 63 | [第 44 条 · 期限余量](数值规则.lean#L225) |
| [淮南市城市管理行政执法条例](原文/淮南市城市管理行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675) | 38 | [第 21 条 · 期限余量](数值规则.lean#L239) |
| [淮南市城市绿化条例](原文/淮南市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c) | 36 | [第 30 条 · 罚款区间](数值规则.lean#L253) |
| [淮南市城市集中供热管理条例](原文/淮南市城市集中供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L266) |
| [淮南市学前教育管理条例](原文/淮南市学前教育管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d) | 42 | [第 10 条 · 期限余量](数值规则.lean#L279) |
| [淮南市寿州古城保护条例](原文/淮南市寿州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e) | 31 | [第 26 条 · 罚款区间](数值规则.lean#L293) |
| [淮南市市政设施管理条例](原文/淮南市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a) | 55 | [第 48 条 · 罚款区间](数值规则.lean#L306) |
| [淮南市扬尘污染防治条例](原文/淮南市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd) | 32 | [第 26 条 · 罚款区间](数值规则.lean#L319) |
| [淮南市机动车和非道路移动机械排放污染防治条例](原文/淮南市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26) | 30 | [第 25 条 · 罚款区间](数值规则.lean#L332) |
| [淮南市水资源管理条例](原文/淮南市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L348) |
| [淮南市淮南牛肉汤产业发展条例](原文/淮南市淮南牛肉汤产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079) | 43 | [43](施行日期.lean#L1) |
| [淮南市燃放烟花爆竹管理规定](原文/淮南市燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f610b6a612bc) | 19 | [第 14 条 · 罚款区间](数值规则.lean#L361) |
| [淮南市舜耕山风景区管理条例](原文/淮南市舜耕山风景区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1) | 26 | [第 21 条 · 罚款区间](数值规则.lean#L374) |
| [淮南市道路交通安全管理条例](原文/淮南市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d) | 61 | [第 13 条 · 期限余量](数值规则.lean#L387) |
| [淮南市中小学校不动产保护和管理条例](原文/淮南市中小学校不动产保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c) | 19 | — |
| [淮南市中小学校幼儿园规划建设条例](原文/淮南市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9) | 21 | — |
| [淮南市产品质量促进条例](原文/淮南市产品质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b) | 30 | — |
| [淮南市优化行政审批条例](原文/淮南市优化行政审批条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3) | 22 | — |
| [淮南市保护和发展花鼓灯艺术条例](原文/淮南市保护和发展花鼓灯艺术条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d730791627) | 待核 | — |
| [淮南市各级人民代表大会常务委员会讨论、决定重大事项的规定](原文/淮南市各级人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1aeed20a0) | 待核 | — |
| [淮南市拥军优属条例](原文/淮南市拥军优属条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362) | 41 | — |
| [淮南市文明行为促进条例](原文/淮南市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c) | 38 | — |
| [淮南市法治宣传教育条例](原文/淮南市法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d) | 34 | — |
| [淮南市消防安全管理规定](原文/淮南市消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38) | 27 | — |
| [淮南市爱国卫生条例](原文/淮南市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26) | 30 | — |
| [淮南市科技创新促进条例](原文/淮南市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066) | 28 | — |
| [淮南市财政监督条例](原文/淮南市财政监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e82fda2768) | 待核 | — |
| [淮南市采煤塌陷地治理条例](原文/淮南市采煤塌陷地治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed01c6fb92cfa) | 待核 | — |
| [淮南市防御雷电灾害条例](原文/淮南市防御雷电灾害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed03251742feb) | 待核 | — |
