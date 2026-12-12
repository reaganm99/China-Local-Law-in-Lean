# 清远市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **572 条**，0 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [清远市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f)

按索引 2024-04-15 公布版本，2024-04-15 施行。

> 第五十七条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
> 常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 57 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](清远市制定地方性法规条例.lean#L13)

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

### [清远市暴雨灾害预警与响应条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304)

索引公布日 2026-06-05。

> 第三十条　本条例自2026年7月1日起施行。

[第 30 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [清远市制定地方性法规条例](原文/清远市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f) | 81 | [57](清远市制定地方性法规条例.lean#L13) |
| [清远市传统村落保护条例](原文/清远市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570) | 27 | [第 23 条 · 罚款区间](数值规则.lean#L11) |
| [清远市住宅小区物业管理条例](原文/清远市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86) | 68 | [第 21 条 · 期限余量](数值规则.lean#L24) |
| [清远市促进英德红茶产业发展条例](原文/清远市促进英德红茶产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce) | 40 | [第 37 条 · 罚款区间](数值规则.lean#L38) |
| [清远市城乡建筑垃圾管理条例](原文/清远市城乡建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668) | 27 | [第 22 条 · 罚款区间](数值规则.lean#L55) |
| [清远市城市市容和环境卫生管理条例](原文/清远市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222) | 49 | [第 35 条 · 罚款区间](数值规则.lean#L68) |
| [清远市城市生活垃圾管理条例](原文/清远市城市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de) | 33 | [第 31 条 · 罚款区间](数值规则.lean#L82) |
| [清远市文明行为促进条例](原文/清远市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa) | 38 | [第 34 条 · 罚款区间](数值规则.lean#L95) |
| [清远市暴雨灾害预警与响应条例](原文/清远市暴雨灾害预警与响应条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304) | 30 | [30](施行日期.lean#L1) |
| [清远市村庄规划建设管理条例](原文/清远市村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331) | 42 | [第 11 条 · 期限余量](数值规则.lean#L108) |
| [清远市饮用水源水质保护条例](原文/清远市饮用水源水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210) | 38 | [第 35 条 · 罚款区间](数值规则.lean#L122) |
| [清远市城乡基层网格化服务管理条例](原文/清远市城乡基层网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d) | 42 | — |
| [清远市耕地利用促进条例](原文/清远市耕地利用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c) | 25 | — |
| [清远市非物质文化遗产保护条例](原文/清远市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a) | 32 | — |
