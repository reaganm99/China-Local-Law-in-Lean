# 惠州市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **384 条**，0 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [惠州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b)

按索引 2024-08-12 公布版本，2024-08-12 施行。

> 第三十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](惠州市制定地方性法规条例.lean#L13)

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

### [惠州市暴雨灾害预警与响应条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0)

索引公布日 2025-12-16。

> 第二十二条　本条例自2026年3月1日起施行。

[第 22 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [惠州市制定地方性法规条例](原文/惠州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b) | 53 | [38](惠州市制定地方性法规条例.lean#L13) |
| [惠州市供电设施管理和供电服务条例](原文/惠州市供电设施管理和供电服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6) | 28 | [第 15 条 · 期限余量](数值规则.lean#L11) |
| [惠州市养犬管理条例](原文/惠州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863) | 31 | [第 14 条 · 期限余量](数值规则.lean#L29) |
| [惠州市历史文化名城保护条例](原文/惠州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c) | 41 | [第 18 条 · 期限余量](数值规则.lean#L43) |
| [惠州市市容和环境卫生管理条例](原文/惠州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L57) |
| [惠州市扬尘污染防治条例](原文/惠州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6) | 24 | [第 20 条 · 罚款区间](数值规则.lean#L70) |
| [惠州市暴雨灾害预警与响应条例](原文/惠州市暴雨灾害预警与响应条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0) | 22 | [22](施行日期.lean#L1) |
| [惠州市罗浮山风景名胜区条例](原文/惠州市罗浮山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1) | 43 | [第 35 条 · 罚款区间](数值规则.lean#L83) |
| [惠州市西枝江水系水质保护条例](原文/惠州市西枝江水系水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8) | 32 | [第 26 条 · 罚款区间](数值规则.lean#L96) |
| [惠州市野外用火管理条例](原文/惠州市野外用火管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365) | 16 | [第 15 条 · 罚款区间](数值规则.lean#L109) |
| [惠州西湖风景名胜区保护条例](原文/惠州西湖风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a) | 35 | [第 27 条 · 罚款区间](数值规则.lean#L122) |
| [惠州市文明行为促进条例](原文/惠州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61) | 27 | — |
