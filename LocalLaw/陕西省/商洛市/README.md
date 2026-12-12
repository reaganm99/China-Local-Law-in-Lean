# 商洛市地方性法规

[返回陕西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **507 条**，0 件条数待核。已开始 8 件，含 7 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [商洛市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78)

按索引 2025-04-14 公布版本，2025-04-14 施行。

> 第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。
> 向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
> 公民、法人和其他组织可以对法规草案或者法规草案审议稿提出书面意见和建议，送法制工作委员会。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](商洛市制定地方性法规条例.lean#L13)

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

### [商洛市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc)

索引公布日 2024-12-04。

> 第二十八条　本条例自2025年4月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250401 day

theorem boundary : ¬ started 20250331 ∧ started 20250401 := by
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
| [商洛市制定地方性法规条例](原文/商洛市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78) | 76 | [32](商洛市制定地方性法规条例.lean#L13) |
| [商洛市住宅物业管理条例](原文/商洛市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558) | 88 | [第 18 条 · 期限余量](数值规则.lean#L11) |
| [商洛市养犬管理条例](原文/商洛市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0) | 38 | [第 37 条 · 期限余量](数值规则.lean#L27) |
| [商洛市农村居民饮水安全管理条例](原文/商洛市农村居民饮水安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b) | 47 | [第 39 条 · 罚款区间](数值规则.lean#L40) |
| [商洛市城市排水管理条例](原文/商洛市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf) | 33 | [第 15 条 · 期限余量](数值规则.lean#L55) |
| [商洛市大气污染防治条例](原文/商洛市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9) | 74 | [第 70 条 · 罚款区间](数值规则.lean#L69) |
| [商洛市烟花爆竹燃放管理条例](原文/商洛市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1) | 22 | [第 17 条 · 罚款区间](数值规则.lean#L83) |
| [商洛市非物质文化遗产保护条例](原文/商洛市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc) | 28 | [28](施行日期.lean#L1) |
| [商洛市文明行为促进条例](原文/商洛市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d) | 39 | — |
| [商洛市海绵城市建设管理条例](原文/商洛市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09) | 34 | — |
| [商洛市陕南民歌保护传承发展条例](原文/商洛市陕南民歌保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0) | 28 | — |
