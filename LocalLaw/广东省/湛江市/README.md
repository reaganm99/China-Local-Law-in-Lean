# 湛江市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **532 条**，0 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [湛江市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a)

按索引 2024-10-09 公布版本，2024-10-09 施行。

> 第六十二条　常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。

[第 62 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](湛江市制定地方性法规条例.lean#L13)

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

### [湛江市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6)

索引公布日 2025-10-17。

> 第四十八条　本条例自2025年12月1日起施行。

[第 48 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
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
| [湛江市制定地方性法规条例](原文/湛江市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a) | 89 | [62](湛江市制定地方性法规条例.lean#L13) |
| [湛江市优化营商环境条例](原文/湛江市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f) | 60 | [第 23 条 · 期限余量](数值规则.lean#L11) |
| [湛江市公园条例](原文/湛江市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7) | 40 | [第 35 条 · 罚款区间](数值规则.lean#L24) |
| [湛江市历史建筑保护条例](原文/湛江市历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb) | 35 | [第 30 条 · 罚款区间](数值规则.lean#L37) |
| [湛江市城区市容和环境卫生管理条例](原文/湛江市城区市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62) | 53 | [第 51 条 · 罚款区间](数值规则.lean#L50) |
| [湛江市湖光岩景区保护管理条例](原文/湛江市湖光岩景区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0) | 45 | [第 40 条 · 罚款区间](数值规则.lean#L63) |
| [湛江市物业管理条例](原文/湛江市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6) | 48 | [48](施行日期.lean#L1) |
| [湛江市生活垃圾分类管理条例](原文/湛江市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L76) |
| [湛江市电动自行车管理条例](原文/湛江市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e) | 44 | [第 13 条 · 期限余量](数值规则.lean#L89) |
| [湛江市红树林湿地保护条例](原文/湛江市红树林湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35) | 20 | [第 17 条 · 罚款区间](数值规则.lean#L103) |
| [湛江市鹤地水库饮用水水源保护条例](原文/湛江市鹤地水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270) | 37 | [第 33 条 · 罚款区间](数值规则.lean#L116) |
| [湛江市文明行为促进条例](原文/湛江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf) | 22 | — |
