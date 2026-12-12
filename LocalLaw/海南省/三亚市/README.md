# 三亚市地方性法规

[返回海南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **19 件**。其中 17 件合计 **624 条**，2 件条数待核。已开始 15 件，含 14 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [三亚市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d)

按索引 2025-04-08 公布版本，2025-04-08 施行。

> 第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 42 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](三亚市制定地方性法规条例.lean#L13)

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

### [三亚市旅游市场严重失信联合惩戒若干规定](https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156)

索引公布日 2026-04-24。

> 第十七条　本规定自2026年6月1日起施行。

[第 17 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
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
| [三亚市制定地方性法规条例](原文/三亚市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d) | 71 | [42](三亚市制定地方性法规条例.lean#L13) |
| [三亚市中小学校幼儿园规划建设条例](原文/三亚市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L11) |
| [三亚市乡村民宿促进和管理条例](原文/三亚市乡村民宿促进和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f) | 41 | [第 39 条 · 期限余量](数值规则.lean#L24) |
| [三亚市公园条例](原文/三亚市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd) | 41 | [第 35 条 · 罚款区间](数值规则.lean#L37) |
| [三亚市历史文化名镇名村保护条例](原文/三亚市历史文化名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4) | 40 | [第 38 条 · 罚款区间](数值规则.lean#L50) |
| [三亚市扬尘污染防治办法](原文/三亚市扬尘污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255) | 38 | [第 31 条 · 罚款区间](数值规则.lean#L63) |
| [三亚市旅游市场严重失信联合惩戒若干规定](原文/三亚市旅游市场严重失信联合惩戒若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156) | 17 | [17](施行日期.lean#L1) |
| [三亚市机动车停车场管理条例](原文/三亚市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3) | 49 | [第 45 条 · 罚款区间](数值规则.lean#L76) |
| [三亚市河道管理条例](原文/三亚市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L91) |
| [三亚市烟花爆竹燃放安全管理规定](原文/三亚市烟花爆竹燃放安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae) | 18 | [第 12 条 · 罚款区间](数值规则.lean#L106) |
| [三亚市爱国卫生管理办法](原文/三亚市爱国卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10) | 50 | [第 40 条 · 罚款区间](数值规则.lean#L119) |
| [三亚市电梯安全管理规定](原文/三亚市电梯安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2) | 37 | [第 21 条 · 期限余量](数值规则.lean#L132) |
| [三亚市白鹭公园保护管理规定](原文/三亚市白鹭公园保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11) | 31 | [第 22 条 · 罚款区间](数值规则.lean#L146) |
| [三亚市餐厨垃圾管理规定](原文/三亚市餐厨垃圾管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L159) |
| [三亚市餐饮业油烟污染防治办法](原文/三亚市餐饮业油烟污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be) | 33 | [第 22 条 · 罚款区间](数值规则.lean#L172) |
| [三亚市三亚河保护管理规定](原文/三亚市三亚河保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e3404aa017e43e984c21571) | 待核 | — |
| [三亚市山体保护条例](原文/三亚市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e3404aa017e43ef73081581) | 待核 | — |
| [三亚市文明行为促进条例](原文/三亚市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340) | 18 | — |
| [三沙市人民代表大会常务委员会议事规则](原文/三沙市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438) | 42 | — |
