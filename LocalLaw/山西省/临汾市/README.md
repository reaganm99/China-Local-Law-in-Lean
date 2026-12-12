# 临汾市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **23 件**。其中 23 件合计 **907 条**，0 件条数待核。已开始 14 件，含 13 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [临汾市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b)

按索引 2024-04-15 公布版本，2024-04-15 施行。

> 第五十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案及其起草、修改的说明在临汾人大网等主要媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](临汾市地方立法条例.lean#L13)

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

### [临汾市城市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9)

索引公布日 2026-04-20。

> 第三十六条　本条例自2026年7月1日起施行。

[第 36 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [临汾市地方立法条例](原文/临汾市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b) | 85 | [53](临汾市地方立法条例.lean#L13) |
| [临汾市体育设施建设和管理办法](原文/临汾市体育设施建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8) | 25 | [第 15 条 · 期限余量](数值规则.lean#L11) |
| [临汾市农村自建房屋质量管理办法](原文/临汾市农村自建房屋质量管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L24) |
| [临汾市城市养犬管理条例](原文/临汾市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d) | 31 | [第 9 条 · 期限余量](数值规则.lean#L37) |
| [临汾市城市建筑垃圾管理条例](原文/临汾市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf) | 42 | [第 29 条 · 期限余量](数值规则.lean#L52) |
| [临汾市城市生活垃圾分类管理条例](原文/临汾市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9) | 36 | [36](施行日期.lean#L1) |
| [临汾市大气污染防治条例](原文/临汾市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d) | 73 | [第 72 条 · 罚款区间](数值规则.lean#L66) |
| [临汾市建筑工程施工扬尘污染防治规定](原文/临汾市建筑工程施工扬尘污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932) | 23 | [第 20 条 · 罚款区间](数值规则.lean#L79) |
| [临汾市文明行为促进条例](原文/临汾市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77) | 51 | [第 46 条 · 罚款区间](数值规则.lean#L92) |
| [临汾市旅游资源保护和开发办法](原文/临汾市旅游资源保护和开发办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4) | 31 | [第 18 条 · 期限余量](数值规则.lean#L105) |
| [临汾市燃煤污染防治规定](原文/临汾市燃煤污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951) | 33 | [第 28 条 · 罚款区间](数值规则.lean#L119) |
| [临汾市电动自行车管理条例](原文/临汾市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f) | 47 | [第 20 条 · 期限余量](数值规则.lean#L132) |
| [临汾市禁止燃放烟花爆竹规定](原文/临汾市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e) | 16 | [第 13 条 · 罚款区间](数值规则.lean#L145) |
| [临汾市红色文化资源保护传承条例](原文/临汾市红色文化资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L159) |
| [临汾市人民代表大会议事规则](原文/临汾市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9) | 67 | — |
| [临汾市农村环境卫生综合治理促进条例](原文/临汾市农村环境卫生综合治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934) | 51 | — |
| [临汾市国家湿地公园保护条例](原文/临汾市国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337) | 16 | — |
| [临汾市岩溶泉域水资源保护条例](原文/临汾市岩溶泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa) | 26 | — |
| [临汾市文物建筑消防安全管理条例](原文/临汾市文物建筑消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328) | 49 | — |
| [临汾市晋西太德塬生态保护条例](原文/临汾市晋西太德塬生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15) | 50 | — |
| [临汾市海绵城市建设管理条例](原文/临汾市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d) | 29 | — |
| [临汾市非物质文化遗产保护管理办法](原文/临汾市非物质文化遗产保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032) | 26 | — |
| [临汾市饮用水水源保护条例](原文/临汾市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5) | 40 | — |
