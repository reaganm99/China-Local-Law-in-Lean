# 上饶市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 11 件合计 **501 条**，2 件条数待核。已开始 9 件，含 8 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [上饶市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4)

按索引 2017-05-31 公布版本，2017-05-31 施行。

> 第四十一条　列入市人民代表大会常务委员会会议议程的法规案，市人民代表大会常务委员会有关工作机构应当在市人民代表大会常务委员会会议后将法规草案及其说明等在上饶人大网站等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 41 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](上饶市立法条例.lean#L13)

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

### [上饶市公共体育设施管理办法](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1)

索引公布日 2025-12-15。

> 第十七条　本办法自2026年3月1日起施行。

[第 17 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [上饶市立法条例](原文/上饶市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4) | 69 | [41](上饶市立法条例.lean#L13) |
| [上饶市住宅物业管理条例](原文/上饶市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa) | 87 | [第 21 条 · 期限余量](数值规则.lean#L11) |
| [上饶市公共体育设施管理办法](原文/上饶市公共体育设施管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1) | 17 | [17](施行日期.lean#L1) |
| [上饶市历史建筑保护条例](原文/上饶市历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a) | 44 | [第 36 条 · 罚款区间](数值规则.lean#L25) |
| [上饶市噪声污染防治条例](原文/上饶市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L38) |
| [上饶市城市管理条例](原文/上饶市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3) | 85 | [第 35 条 · 期限余量](数值规则.lean#L51) |
| [上饶市燃气安全管理条例](原文/上饶市燃气安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9) | 32 | [第 15 条 · 期限余量](数值规则.lean#L66) |
| [上饶市矿区生态修复与利用条例](原文/上饶市矿区生态修复与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582) | 21 | [第 18 条 · 罚款区间](数值规则.lean#L80) |
| [上饶市道路交通安全条例](原文/上饶市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c) | 64 | [第 36 条 · 期限余量](数值规则.lean#L93) |
| [上饶市农村居民住房建设管理条例](原文/上饶市农村居民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a10984c0983) | 待核 | — |
| [上饶市大坳水库饮用水水源保护条例](原文/上饶市大坳水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016879f5761a1668) | 待核 | — |
| [上饶市婺源传统风貌保护传承条例](原文/上饶市婺源传统风貌保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93) | 26 | — |
| [上饶市弋阳腔保护传承条例](原文/上饶市弋阳腔保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a) | 23 | — |
