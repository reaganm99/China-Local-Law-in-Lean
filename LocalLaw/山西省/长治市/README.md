# 长治市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **22 件**。其中 18 件合计 **796 条**，4 件条数待核。已开始 12 件，含 11 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [长治市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f)

按索引 2023-08-03 公布版本，2023-08-03 施行。

> 第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案及其起草、修改的说明在长治人大网等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](长治市地方立法条例.lean#L13)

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

### [长治市养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49)

索引公布日 2025-12-08。

> 第六十一条　本条例自2026年1月1日起施行。

[第 61 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [长治市地方立法条例](原文/长治市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f) | 69 | [39](长治市地方立法条例.lean#L13) |
| [长治市养犬管理条例](原文/长治市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe) | 52 | [第 15 条 · 期限余量](数值规则.lean#L11) |
| [长治市养老服务条例](原文/长治市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49) | 61 | [61](施行日期.lean#L1) |
| [长治市城市照明管理条例](原文/长治市城市照明管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101) | 50 | [第 41 条 · 罚款区间](数值规则.lean#L24) |
| [长治市大气污染防治条例](原文/长治市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L37) |
| [长治市漳河流域生态修复与保护条例](原文/长治市漳河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a) | 52 | [第 48 条 · 罚款区间](数值规则.lean#L50) |
| [长治市生活垃圾分类管理条例](原文/长治市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23) | 61 | [第 59 条 · 罚款区间](数值规则.lean#L63) |
| [长治市电动车管理条例](原文/长治市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce) | 49 | [第 18 条 · 期限余量](数值规则.lean#L76) |
| [长治市电梯安全管理条例](原文/长治市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4) | 38 | [第 35 条 · 罚款区间](数值规则.lean#L90) |
| [长治市禁止燃放烟花爆竹规定](原文/长治市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d556017345d1359a1752) | 12 | [第 11 条 · 罚款区间](数值规则.lean#L103) |
| [长治市见义勇为人员奖励和保障条例](原文/长治市见义勇为人员奖励和保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9) | 44 | [第 15 条 · 期限余量](数值规则.lean#L117) |
| [长治市辛安泉饮用水水源地保护条例](原文/长治市辛安泉饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L130) |
| [长治市不可移动文物保护条例](原文/长治市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f017475f23ce50821) | 待核 | — |
| [长治市中小学校幼儿园规划建设条例](原文/长治市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541) | 41 | — |
| [长治市农村自建房管理条例](原文/长治市农村自建房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751) | 33 | — |
| [长治市国家湿地公园保护条例](原文/长治市国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f) | 22 | — |
| [长治市城市绿化条例](原文/长治市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53c40e846f02) | 待核 | — |
| [长治市文明行为促进条例](原文/长治市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e) | 67 | — |
| [长治市沁河流域生态修复与保护条例](原文/长治市沁河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd204e1264f2d) | 待核 | — |
| [长治市海绵城市建设管理条例](原文/长治市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434) | 32 | — |
| [长治市漳泽湖生态保护与修复条例](原文/长治市漳泽湖生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016) | 25 | — |
| [长治市红色文化遗址保护利用条例](原文/长治市红色文化遗址保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b119acd138d) | 待核 | — |
