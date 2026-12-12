# 吉安市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 9 件合计 **415 条**，1 件条数待核。已开始 7 件，含 6 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [吉安市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553)

按索引 2017-03-29 公布版本，2017-03-29 施行。

> 第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 42 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](吉安市立法条例.lean#L13)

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

### [吉安市“井冈山”农产品区域公用品牌促进条例](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834)

索引公布日 2026-06-08。

> 第二十一条　本条例自2026年9月1日起施行。

[第 21 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [吉安市立法条例](原文/吉安市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553) | 66 | [42](吉安市立法条例.lean#L13) |
| [吉安市“井冈山”农产品区域公用品牌促进条例](原文/吉安市“井冈山”农产品区域公用品牌促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834) | 21 | [21](施行日期.lean#L1) |
| [吉安市住宅物业管理条例](原文/吉安市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c) | 69 | [第 30 条 · 期限余量](数值规则.lean#L11) |
| [吉安市城市市容和环境卫生管理条例](原文/吉安市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6) | 57 | [第 48 条 · 罚款区间](数值规则.lean#L28) |
| [吉安市工业固体废物污染环境防治条例](原文/吉安市工业固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L41) |
| [吉安市水库水质保护条例](原文/吉安市水库水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa) | 52 | [第 40 条 · 罚款区间](数值规则.lean#L54) |
| [江西武功山风景名胜区——吉安武功山景区条例](原文/江西武功山风景名胜区——吉安武功山景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb) | 48 | [第 41 条 · 罚款区间](数值规则.lean#L67) |
| [吉安市文明行为促进条例](原文/吉安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175e3b571c514e3) | 待核 | — |
| [吉安市殡葬管理条例](原文/吉安市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397) | 44 | — |
| [吉安市烟花爆竹燃放管理条例](原文/吉安市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd6113f162a6) | 25 | — |
