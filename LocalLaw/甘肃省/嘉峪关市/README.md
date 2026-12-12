# 嘉峪关市地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **7 件**。其中 7 件合计 **320 条**，0 件条数待核。已开始 7 件，含 6 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [嘉峪关市立法条例](https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa)

按索引 2025-06-23 公布版本，2025-07-01 施行。

> 第三十四条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见，听取意见可以采取座谈会、论证会、书面征询等多种形式。
> 常务委员会工作机构应当将法规草案发送有关机关、组织、基层立法联系点和相关领域的人大代表、专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](嘉峪关市立法条例.lean#L13)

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

### [嘉峪关市制止餐饮浪费行为条例](https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8)

索引公布日 2022-04-18。

> 第二十四条　本条例自2022年5月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20220501 day

theorem boundary : ¬ started 20220430 ∧ started 20220501 := by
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
| [嘉峪关市立法条例](原文/嘉峪关市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa) | 58 | [34](嘉峪关市立法条例.lean#L13) |
| [嘉峪关市养犬管理条例](原文/嘉峪关市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41) | 46 | [第 18 条 · 期限余量](数值规则.lean#L11) |
| [嘉峪关市制止餐饮浪费行为条例](原文/嘉峪关市制止餐饮浪费行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8) | 24 | [24](施行日期.lean#L1) |
| [嘉峪关市市容和环境卫生管理条例](原文/嘉峪关市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe) | 48 | [第 25 条 · 罚款区间](数值规则.lean#L24) |
| [嘉峪关市物业服务管理条例](原文/嘉峪关市物业服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6) | 75 | [第 28 条 · 期限余量](数值规则.lean#L37) |
| [嘉峪关市绿化条例](原文/嘉峪关市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L51) |
| [嘉峪关市黑山岩画保护条例](原文/嘉峪关市黑山岩画保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9) | 23 | [第 18 条 · 罚款区间](数值规则.lean#L64) |
