# 钦州市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **468 条**，0 件条数待核。已开始 12 件，含 11 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [钦州市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b)

按索引 2026-04-01 公布版本，2026-04-01 施行。

> 第四十七条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。
> 向社会公开征求意见的时间一般不少于三十日。
> 各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](钦州市立法条例.lean#L13)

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

### [钦州市城市养犬管理规定](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18)

索引公布日 2025-08-07。

> 第二十五条　本规定自2026年1月1日起施行。

[第 25 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [钦州市立法条例](原文/钦州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b) | 67 | [47](钦州市立法条例.lean#L13) |
| [钦州市中心城区绿化条例](原文/钦州市中心城区绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4) | 37 | [第 20 条 · 期限余量](数值规则.lean#L11) |
| [钦州市传统村落保护与利用条例](原文/钦州市传统村落保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431) | 40 | [第 13 条 · 期限余量](数值规则.lean#L24) |
| [钦州市停车场建设和管理条例](原文/钦州市停车场建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L38) |
| [钦州市农贸市场管理条例](原文/钦州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683) | 31 | [第 25 条 · 罚款区间](数值规则.lean#L53) |
| [钦州市历史文化街区保护条例](原文/钦州市历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64) | 38 | [第 36 条 · 罚款区间](数值规则.lean#L66) |
| [钦州市坭兴陶土资源保护条例](原文/钦州市坭兴陶土资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c) | 33 | [第 17 条 · 期限余量](数值规则.lean#L79) |
| [钦州市城市养犬管理规定](原文/钦州市城市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18) | 25 | [25](施行日期.lean#L1) |
| [钦州市城市市容和环境卫生管理条例](原文/钦州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9) | 61 | [第 54 条 · 罚款区间](数值规则.lean#L94) |
| [钦州市绩效管理条例](原文/钦州市绩效管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e) | 34 | [第 16 条 · 期限余量](数值规则.lean#L107) |
| [钦州市青年水闸东西干渠管理利用条例](原文/钦州市青年水闸东西干渠管理利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697) | 30 | [第 29 条 · 罚款区间](数值规则.lean#L121) |
| [钦州市饮用水水源保护条例](原文/钦州市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3) | 35 | [第 30 条 · 罚款区间](数值规则.lean#L134) |
