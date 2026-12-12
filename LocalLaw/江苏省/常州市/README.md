# 常州市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **30 件**。其中 30 件合计 **1,534 条**，0 件条数待核。已开始 21 件，含 20 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [常州市租赁住房安全管理条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202210/t20221010_1191651.shtml)

2022年8月31日通过，2022年9月29日江苏省人大常委会批准。

> 第十四条　出租人应当为承租人提供必要的居住空间。
> 住房按间出租的，每间房间内人均使用面积不得低于六平方米，厨房、卫生间、阳台、储藏室以及其他非居住空间的使用面积不计入其中。
> 住房按间出租的，每间房间内居住人数不得超过两人，但具有法定赡养、扶养、抚养关系以及医疗护理等特殊情况的除外。

[第 14 条 · 第二、三款 · 查看 Lean 形式化](常州市租赁住房安全管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meets (areaCm2 occupants : Nat) (exceptional : Bool) : Prop :=
  0 < occupants ∧ 60000 * occupants ≤ areaCm2 ∧
    (occupants ≤ 2 ∨ exceptional = true)

theorem large_room_iff (areaCm2 occupants : Nat) (exceptional : Bool)
    (h : 2 < occupants) :
    meets areaCm2 occupants exceptional ↔
      exceptional = true ∧ 60000 * occupants ≤ areaCm2 := by
  unfold meets
  cases exceptional <;> simp <;> omega

example : meets 120000 2 false := by unfold meets; decide
example : ¬ meets 180000 3 false := by unfold meets; decide
example : meets 180000 3 true ∧ ¬ meets 179999 3 true := by unfold meets; decide
```

</details>

### [常州市居民住宅区消防安全条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41)

索引公布日 2026-06-08。

> 第四十八条　本条例自2026年11月1日起施行。

[第 48 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [常州市租赁住房安全管理条例](原文/常州市租赁住房安全管理条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202210/t20221010_1191651.shtml) | 44 | [14](常州市租赁住房安全管理条例.lean#L16) |
| [常州市三星村遗址保护条例](原文/常州市三星村遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f) | 34 | [第 32 条 · 罚款区间](数值规则.lean#L11) |
| [常州市住宅物业管理条例](原文/常州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f) | 87 | [第 38 条 · 期限余量](数值规则.lean#L27) |
| [常州市公共汽车客运条例](原文/常州市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad) | 54 | [第 24 条 · 期限余量](数值规则.lean#L42) |
| [常州市养犬管理条例](原文/常州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8) | 38 | [第 11 条 · 期限余量](数值规则.lean#L56) |
| [常州市制定地方性法规条例](原文/常州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08) | 76 | [第 60 条 · 期限余量](数值规则.lean#L69) |
| [常州市历史文化名城保护条例](原文/常州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0) | 67 | [第 17 条 · 期限余量](数值规则.lean#L84) |
| [常州市地下管线管理条例](原文/常州市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169) | 52 | [第 49 条 · 罚款区间](数值规则.lean#L98) |
| [常州市城市绿化条例](原文/常州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b) | 40 | [第 34 条 · 罚款区间](数值规则.lean#L111) |
| [常州市天目湖保护条例](原文/常州市天目湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b) | 49 | [第 40 条 · 罚款区间](数值规则.lean#L124) |
| [常州市居家养老服务条例](原文/常州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a) | 60 | [第 57 条 · 罚款区间](数值规则.lean#L137) |
| [常州市居民住宅区消防安全条例](原文/常州市居民住宅区消防安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41) | 48 | [48](施行日期.lean#L1) |
| [常州市旅游促进条例](原文/常州市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e) | 55 | [第 52 条 · 罚款区间](数值规则.lean#L150) |
| [常州市河道保护管理条例](原文/常州市河道保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb) | 48 | [第 46 条 · 罚款区间](数值规则.lean#L163) |
| [常州市焦溪古镇保护条例](原文/常州市焦溪古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L176) |
| [常州市生活垃圾分类管理条例](原文/常州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef) | 58 | [第 54 条 · 罚款区间](数值规则.lean#L189) |
| [常州市电梯安全管理条例](原文/常州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08) | 61 | [第 32 条 · 期限余量](数值规则.lean#L202) |
| [常州市租赁厂房安全管理规定](原文/常州市租赁厂房安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394) | 22 | [第 19 条 · 罚款区间](数值规则.lean#L216) |
| [常州市网络餐饮服务食品安全管理若干规定](原文/常州市网络餐饮服务食品安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a) | 16 | [第 10 条 · 罚款区间](数值规则.lean#L231) |
| [常州市轨道交通条例](原文/常州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272) | 59 | [第 52 条 · 罚款区间](数值规则.lean#L246) |
| [常州市道路交通安全条例](原文/常州市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4) | 66 | [第 61 条 · 罚款区间](数值规则.lean#L262) |
| [常州市优化营商环境条例](原文/常州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01) | 65 | — |
| [常州市促进智能制造发展条例](原文/常州市促进智能制造发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95) | 47 | — |
| [常州市儿童友好城市建设条例](原文/常州市儿童友好城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27) | 48 | — |
| [常州市劳动教育促进条例](原文/常州市劳动教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef) | 50 | — |
| [常州市文明行为促进条例](原文/常州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f) | 37 | — |
| [常州市新能源产业促进条例](原文/常州市新能源产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58) | 54 | — |
| [常州市水生态环境保护条例](原文/常州市水生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0) | 60 | — |
| [常州市科技创新促进条例](原文/常州市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9) | 76 | — |
| [常州市锡剧保护传承条例](原文/常州市锡剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb) | 28 | — |
