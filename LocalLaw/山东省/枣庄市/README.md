# 枣庄市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **21 件**。其中 21 件合计 **887 条**，0 件条数待核。已开始 18 件，含 17 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [枣庄市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27)

按索引 2026-05-28 公布版本，2026-05-28 施行。

> 第三十六条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其起草、修改的说明等通过枣庄日报、枣庄市人大门户网站等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。
> 征求意见可以采取实地调研，委托社情民意调查机构调查等多种形式进行。
> 向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 36 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](枣庄市制定地方性法规条例.lean#L13)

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

### [枣庄市大运河文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2)

索引公布日 2026-07-27。

> 第四十七条　本条例自2026年10月1日起施行。

[第 47 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [枣庄市制定地方性法规条例](原文/枣庄市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27) | 70 | [36](枣庄市制定地方性法规条例.lean#L13) |
| [枣庄市中小学校幼儿园周边环境管理条例](原文/枣庄市中小学校幼儿园周边环境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af) | 43 | [第 39 条 · 罚款区间](数值规则.lean#L11) |
| [枣庄市优化营商环境条例](原文/枣庄市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906) | 55 | [第 9 条 · 期限余量](数值规则.lean#L24) |
| [枣庄市传统村落保护条例](原文/枣庄市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9) | 40 | [第 35 条 · 罚款区间](数值规则.lean#L37) |
| [枣庄市停车管理条例](原文/枣庄市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69) | 40 | [第 26 条 · 期限余量](数值规则.lean#L50) |
| [枣庄市农村公路条例](原文/枣庄市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6) | 58 | [第 53 条 · 罚款区间](数值规则.lean#L69) |
| [枣庄市古树名木保护条例](原文/枣庄市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed) | 27 | [第 23 条 · 罚款区间](数值规则.lean#L82) |
| [枣庄市城市绿化条例](原文/枣庄市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973) | 48 | [第 38 条 · 罚款区间](数值规则.lean#L95) |
| [枣庄市大运河文化遗产保护条例](原文/枣庄市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2) | 47 | [47](施行日期.lean#L1) |
| [枣庄市山体保护条例](原文/枣庄市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc) | 47 | [第 44 条 · 罚款区间](数值规则.lean#L108) |
| [枣庄市文明行为促进条例](原文/枣庄市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L121) |
| [枣庄市烟花爆竹燃放管理条例](原文/枣庄市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863537f2dc26b4) | 10 | [第 9 条 · 罚款区间](数值规则.lean#L134) |
| [枣庄市燃气管理条例](原文/枣庄市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01) | 53 | [第 49 条 · 罚款区间](数值规则.lean#L147) |
| [枣庄市环城绿道管理条例](原文/枣庄市环城绿道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L160) |
| [枣庄市电梯安全条例](原文/枣庄市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363) | 57 | [第 25 条 · 期限余量](数值规则.lean#L173) |
| [枣庄市石榴产业发展促进条例](原文/枣庄市石榴产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a) | 60 | [第 56 条 · 罚款区间](数值规则.lean#L186) |
| [枣庄市锂电产业发展促进条例](原文/枣庄市锂电产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786) | 42 | [第 39 条 · 期限余量](数值规则.lean#L199) |
| [枣庄市饮用水水源保护条例](原文/枣庄市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a) | 46 | [第 41 条 · 罚款区间](数值规则.lean#L213) |
| [枣庄市企业技术改造促进条例](原文/枣庄市企业技术改造促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6) | 38 | — |
| [枣庄市地名管理办法](原文/枣庄市地名管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f7a8bf30dc5) | 10 | — |
| [枣庄市网格化服务管理条例](原文/枣庄市网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270) | 26 | — |
