# 铜仁市地方性法规

[返回贵州省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **508 条**，0 件条数待核。已开始 12 件，含 11 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [铜仁市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa)

按索引 2025-04-01 公布版本，2025-05-01 施行。

> 第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 37 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](铜仁市地方立法条例.lean#L13)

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

### [铜仁市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421)

索引公布日 2025-08-11。

> 第三十二条　本条例自2025年10月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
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
| [铜仁市地方立法条例](原文/铜仁市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa) | 64 | [37](铜仁市地方立法条例.lean#L13) |
| [铜仁古城保护条例](原文/铜仁古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d) | 38 | [第 34 条 · 罚款区间](数值规则.lean#L11) |
| [铜仁市中心城区山体保护条例](原文/铜仁市中心城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392) | 33 | [第 27 条 · 罚款区间](数值规则.lean#L24) |
| [铜仁市中心城区燃放烟花爆竹管理条例](原文/铜仁市中心城区燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d) | 26 | [第 19 条 · 罚款区间](数值规则.lean#L37) |
| [铜仁市传统村落保护发展条例](原文/铜仁市传统村落保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L50) |
| [铜仁市住宅物业管理条例](原文/铜仁市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe) | 42 | [第 37 条 · 罚款区间](数值规则.lean#L63) |
| [铜仁市农村饮用水管理条例](原文/铜仁市农村饮用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373) | 33 | [第 25 条 · 罚款区间](数值规则.lean#L76) |
| [铜仁市文明行为促进条例](原文/铜仁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421) | 32 | [32](施行日期.lean#L1) |
| [铜仁市梵净山保护条例](原文/铜仁市梵净山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L89) |
| [铜仁市电动摩托车管理条例](原文/铜仁市电动摩托车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c) | 29 | [第 16 条 · 期限余量](数值规则.lean#L102) |
| [铜仁市红色遗址遗迹保护条例](原文/铜仁市红色遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1) | 33 | [第 27 条 · 罚款区间](数值规则.lean#L116) |
| [铜仁市锦江流域保护条例](原文/铜仁市锦江流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361) | 53 | [第 40 条 · 罚款区间](数值规则.lean#L129) |
| [铜仁市锦江干流大江沿岸建设管理条例](原文/铜仁市锦江干流大江沿岸建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d) | 22 | — |
| [铜仁市非物质文化遗产保护条例](原文/铜仁市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51) | 26 | — |
