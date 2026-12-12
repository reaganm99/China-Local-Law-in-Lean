# 毕节市地方性法规

[返回贵州省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **20 件**。其中 19 件合计 **711 条**，1 件条数待核。已开始 16 件，含 15 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [毕节市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527)

按索引 2025-04-01 公布版本，2025-04-01 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](毕节市地方立法条例.lean#L13)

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

### [毕节市城市公园和广场管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1)

索引公布日 2025-10-15。

> 第二十七条　本条例自2026年1月1日起施行。

[第 27 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [毕节市地方立法条例](原文/毕节市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527) | 66 | [38](毕节市地方立法条例.lean#L13) |
| [毕节市乡村环境卫生管理条例](原文/毕节市乡村环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L11) |
| [毕节市体育设施建设和管理条例](原文/毕节市体育设施建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec) | 28 | [第 24 条 · 罚款区间](数值规则.lean#L24) |
| [毕节市供热用热管理条例](原文/毕节市供热用热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045) | 25 | [第 23 条 · 罚款区间](数值规则.lean#L37) |
| [毕节市城乡规划条例](原文/毕节市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686) | 54 | [第 30 条 · 期限余量](数值规则.lean#L50) |
| [毕节市城市公园和广场管理条例](原文/毕节市城市公园和广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1) | 27 | [27](施行日期.lean#L1) |
| [毕节市城市园林绿化条例](原文/毕节市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb) | 40 | [第 33 条 · 罚款区间](数值规则.lean#L68) |
| [毕节市文明行为促进条例](原文/毕节市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2) | 44 | [第 39 条 · 罚款区间](数值规则.lean#L81) |
| [毕节市海绵城市建设管理条例](原文/毕节市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74) | 32 | [第 18 条 · 期限余量](数值规则.lean#L94) |
| [毕节市物业管理条例](原文/毕节市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3) | 41 | [第 26 条 · 期限余量](数值规则.lean#L108) |
| [毕节市百里杜鹃风景名胜区条例](原文/毕节市百里杜鹃风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c) | 44 | [第 38 条 · 罚款区间](数值规则.lean#L122) |
| [毕节市织金古城保护条例](原文/毕节市织金古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830) | 41 | [第 36 条 · 罚款区间](数值规则.lean#L135) |
| [毕节市院前医疗急救条例](原文/毕节市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96) | 28 | [第 24 条 · 罚款区间](数值规则.lean#L148) |
| [毕节市韭菜坪景区保护条例](原文/毕节市韭菜坪景区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751) | 34 | [第 31 条 · 罚款区间](数值规则.lean#L164) |
| [毕节市餐厨垃圾管理条例](原文/毕节市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c) | 23 | [第 19 条 · 罚款区间](数值规则.lean#L180) |
| [毕节市饮用水水源保护条例](原文/毕节市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3) | 57 | [第 50 条 · 罚款区间](数值规则.lean#L193) |
| [毕节市优化营商环境条例](原文/毕节市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64) | 32 | — |
| [毕节市多元化解纠纷条例](原文/毕节市多元化解纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4) | 36 | — |
| [毕节市居家养老服务条例](原文/毕节市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01848aa51a4e78b5) | 待核 | — |
| [毕节市献血条例](原文/毕节市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8) | 26 | — |
