# 揭阳市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **607 条**，0 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [揭阳市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d)

按索引 2026-04-01 公布版本，2026-04-01 施行。

> 第五十八条　市人民代表大会常务委员会有关工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
> 列入市人民代表大会常务委员会会议议程的地方性法规案，应当在市人民代表大会常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发作为市人民代表大会常务委员会会议审议参阅资料。

[第 58 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](揭阳市制定地方性法规条例.lean#L13)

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

### [揭阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07)

索引公布日 2026-08-15。

> 第二十一条　本条例自2026年10月1日起施行。

[第 21 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [揭阳市制定地方性法规条例](原文/揭阳市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d) | 84 | [58](揭阳市制定地方性法规条例.lean#L13) |
| [揭阳古城保护条例](原文/揭阳古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae) | 52 | [第 20 条 · 期限余量](数值规则.lean#L11) |
| [揭阳市住宅小区物业管理条例](原文/揭阳市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd) | 69 | [第 34 条 · 期限余量](数值规则.lean#L27) |
| [揭阳市停车场管理条例](原文/揭阳市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4) | 50 | [第 46 条 · 罚款区间](数值规则.lean#L41) |
| [揭阳市全民义务植树条例](原文/揭阳市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e) | 22 | [第 13 条 · 期限余量](数值规则.lean#L54) |
| [揭阳市市容管理条例](原文/揭阳市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9) | 42 | [第 37 条 · 罚款区间](数值规则.lean#L67) |
| [揭阳市扬尘污染防治条例](原文/揭阳市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L80) |
| [揭阳市文明行为促进条例](原文/揭阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07) | 21 | [21](施行日期.lean#L1) |
| [揭阳市烟花爆竹燃放安全管理条例](原文/揭阳市烟花爆竹燃放安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312) | 21 | [第 18 条 · 罚款区间](数值规则.lean#L93) |
| [揭阳市生活垃圾管理条例](原文/揭阳市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef) | 55 | [第 47 条 · 罚款区间](数值规则.lean#L106) |
| [揭阳市重点流域水环境保护条例](原文/揭阳市重点流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91) | 52 | [第 49 条 · 罚款区间](数值规则.lean#L119) |
| [揭阳市全民阅读促进条例](原文/揭阳市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b) | 35 | — |
| [揭阳市潮剧保护传承条例](原文/揭阳市潮剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c) | 25 | — |
| [揭阳市红色资源保护传承条例](原文/揭阳市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8) | 31 | — |
| [揭阳市练江流域协同保护规定](原文/揭阳市练江流域协同保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197ab63d43c343b) | 13 | — |
