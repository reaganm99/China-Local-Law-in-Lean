# 晋城市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **24 件**。其中 24 件合计 **1,047 条**，0 件条数待核。已开始 18 件，含 17 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [晋城市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6)

按索引 2024-08-08 公布版本，2024-08-08 施行。

> 第五十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在晋城人大网、《太行日报》、“晋城在线”和其他媒体上公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 54 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](晋城市地方立法条例.lean#L13)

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

### [晋城市电动汽车充电基础设施管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb)

索引公布日 2026-04-21。

> 第三十条　本条例自2026年6月1日起施行。

[第 30 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [晋城市地方立法条例](原文/晋城市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6) | 81 | [54](晋城市地方立法条例.lean#L13) |
| [晋城市公共交通条例](原文/晋城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7) | 48 | [第 40 条 · 期限余量](数值规则.lean#L11) |
| [晋城市养老服务条例](原文/晋城市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727) | 63 | [第 60 条 · 罚款区间](数值规则.lean#L25) |
| [晋城市农村自建房管理条例](原文/晋城市农村自建房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385) | 45 | [第 23 条 · 期限余量](数值规则.lean#L38) |
| [晋城市城市供水管理条例](原文/晋城市城市供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47) | 54 | [第 49 条 · 罚款区间](数值规则.lean#L51) |
| [晋城市城市绿化条例](原文/晋城市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a) | 46 | [第 37 条 · 罚款区间](数值规则.lean#L64) |
| [晋城市大气污染防治条例](原文/晋城市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337) | 40 | [第 33 条 · 罚款区间](数值规则.lean#L77) |
| [晋城市太行古堡群保护条例](原文/晋城市太行古堡群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L90) |
| [晋城市文明行为促进条例](原文/晋城市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f) | 37 | [第 32 条 · 罚款区间](数值规则.lean#L103) |
| [晋城市机动车停车条例](原文/晋城市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4) | 46 | [第 27 条 · 期限余量](数值规则.lean#L116) |
| [晋城市村庄规划建设条例](原文/晋城市村庄规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9) | 40 | [第 38 条 · 罚款区间](数值规则.lean#L136) |
| [晋城市沁河流域生态保护与修复条例](原文/晋城市沁河流域生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780) | 53 | [第 51 条 · 罚款区间](数值规则.lean#L149) |
| [晋城市湿地公园保护条例](原文/晋城市湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275) | 26 | [第 24 条 · 罚款区间](数值规则.lean#L162) |
| [晋城市物业管理条例](原文/晋城市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739) | 62 | [第 18 条 · 期限余量](数值规则.lean#L175) |
| [晋城市生活垃圾分类管理条例](原文/晋城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08) | 59 | [第 56 条 · 罚款区间](数值规则.lean#L188) |
| [晋城市电动汽车充电基础设施管理条例](原文/晋城市电动汽车充电基础设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb) | 30 | [30](施行日期.lean#L1) |
| [晋城市电动车管理条例](原文/晋城市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6) | 50 | [第 17 条 · 期限余量](数值规则.lean#L201) |
| [晋城市电梯安全管理条例](原文/晋城市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a) | 42 | [第 22 条 · 期限余量](数值规则.lean#L214) |
| [晋城市全域旅游促进条例](原文/晋城市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0) | 44 | — |
| [晋城市全民健身场地设施条例](原文/晋城市全民健身场地设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4) | 25 | — |
| [晋城市基层医疗卫生服务促进条例](原文/晋城市基层医疗卫生服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb) | 44 | — |
| [晋城市延河泉域和三姑泉域水资源保护条例](原文/晋城市延河泉域和三姑泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0) | 26 | — |
| [晋城市民宿促进与管理条例](原文/晋城市民宿促进与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b) | 30 | — |
| [晋城市海绵城市建设管理条例](原文/晋城市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1) | 28 | — |
