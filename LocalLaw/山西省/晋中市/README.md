# 晋中市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **28 件**。其中 22 件合计 **713 条**，6 件条数待核。已开始 18 件，含 17 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [晋中市地方立法条例](https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292)

按索引 2024-06-04 公布版本，2024-07-01 施行。

> 第四十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在市级主要媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 46 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](晋中市地方立法条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [晋中市极端天气应对条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e)

索引公布日 2026-08-06。

> 第二十条　本条例自2026年10月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [晋中市地方立法条例](原文/晋中市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292) | 80 | [46](晋中市地方立法条例.lean#L13) |
| [晋中市中小学校幼儿园规划建设条例](原文/晋中市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4) | 36 | [第 31 条 · 罚款区间](数值规则.lean#L11) |
| [晋中市养犬管理条例](原文/晋中市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79) | 41 | [第 19 条 · 期限余量](数值规则.lean#L24) |
| [晋中市农村自建房屋质量管理条例](原文/晋中市农村自建房屋质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e) | 31 | [第 19 条 · 期限余量](数值规则.lean#L37) |
| [晋中市国家湿地公园保护条例](原文/晋中市国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L50) |
| [晋中市城市集中供热条例](原文/晋中市城市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a) | 41 | [第 27 条 · 期限余量](数值规则.lean#L63) |
| [晋中市左权县红色文化遗址保护利用条例](原文/晋中市左权县红色文化遗址保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6) | 34 | [第 32 条 · 罚款区间](数值规则.lean#L77) |
| [晋中市扬尘污染防治条例](原文/晋中市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L90) |
| [晋中市文明行为促进条例](原文/晋中市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c) | 48 | [第 44 条 · 罚款区间](数值规则.lean#L103) |
| [晋中市极端天气应对条例](原文/晋中市极端天气应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e) | 20 | [20](施行日期.lean#L1) |
| [晋中市燃煤污染防治条例](原文/晋中市燃煤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd) | 37 | [第 15 条 · 期限余量](数值规则.lean#L116) |
| [晋中市生活垃圾分类管理条例](原文/晋中市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L130) |
| [晋中市电动自行车管理条例](原文/晋中市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1) | 29 | [第 10 条 · 期限余量](数值规则.lean#L143) |
| [晋中市电梯安全条例](原文/晋中市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a) | 40 | [第 37 条 · 罚款区间](数值规则.lean#L158) |
| [晋中市禁止燃放烟花爆竹规定](原文/晋中市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476) | 19 | [第 13 条 · 罚款区间](数值规则.lean#L171) |
| [晋中市集中式饮用水水源地保护条例](原文/晋中市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e) | 30 | [第 28 条 · 罚款区间](数值规则.lean#L184) |
| [晋中市餐厨废弃物管理条例](原文/晋中市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a) | 31 | [第 23 条 · 罚款区间](数值规则.lean#L198) |
| [晋中市餐饮服务从业人员佩戴口罩规定](原文/晋中市餐饮服务从业人员佩戴口罩规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c26307d63e1) | 8 | [第 7 条 · 罚款区间](数值规则.lean#L211) |
| [平遥推光漆器髹饰技艺保护条例](原文/平遥推光漆器髹饰技艺保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a) | 19 | — |
| [晋中市云竹湖保护条例](原文/晋中市云竹湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860ad5e9f23653) | 待核 | — |
| [晋中市医疗废物管理条例](原文/晋中市医疗废物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e) | 26 | — |
| [晋中市城市居民二次供水管理条例](原文/晋中市城市居民二次供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d075bf1687808) | 待核 | — |
| [晋中市城市建筑垃圾管理条例](原文/晋中市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341018046144e4b267f) | 待核 | — |
| [晋中市太谷传统医药国家级非物质文化遗产保护条例](原文/晋中市太谷传统医药国家级非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fc2742e114c7) | 待核 | — |
| [晋中市平遥牛肉保护和发展条例](原文/晋中市平遥牛肉保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70) | 27 | — |
| [晋中市海绵城市建设管理条例](原文/晋中市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9) | 21 | — |
| [晋中市漳河流域生态保护与修复条例](原文/晋中市漳河流域生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185295316b67e79) | 待核 | — |
| [晋中市静升古镇保护条例](原文/晋中市静升古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fc1f87a7147e) | 待核 | — |
