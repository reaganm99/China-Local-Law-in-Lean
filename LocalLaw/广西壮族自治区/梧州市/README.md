# 梧州市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **521 条**，0 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [梧州市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35)

按索引 2026-06-05 公布版本，2026-09-01 施行。

> 第四十一条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。

[第 41 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](梧州市立法条例.lean#L13)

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

### [梧州市文化旅游发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e)

索引公布日 2025-12-01。

> 第三十三条　本条例自2026年1月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [梧州市立法条例](原文/梧州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35) | 77 | [41](梧州市立法条例.lean#L13) |
| [梧州市文化旅游发展促进条例](原文/梧州市文化旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e) | 33 | [33](施行日期.lean#L1) |
| [梧州市中心城区绿化条例](原文/梧州市中心城区绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b) | 49 | — |
| [梧州市停车场建设和管理条例](原文/梧州市停车场建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9) | 32 | — |
| [梧州市六堡茶文化保护条例](原文/梧州市六堡茶文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f) | 37 | — |
| [梧州市养犬管理条例](原文/梧州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710) | 43 | — |
| [梧州市农贸市场管理条例](原文/梧州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3) | 35 | — |
| [梧州市城市市容和环境卫生管理条例](原文/梧州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443) | 57 | — |
| [梧州市宝石加工环境污染防治条例](原文/梧州市宝石加工环境污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c) | 25 | — |
| [梧州市推进文明城市建设规定](原文/梧州市推进文明城市建设规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e) | 21 | — |
| [梧州市烟花爆竹燃放管理条例](原文/梧州市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18) | 21 | — |
| [梧州市电动车停放充电消防安全规定](原文/梧州市电动车停放充电消防安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147) | 14 | — |
| [梧州市红色文化遗存保护利用条例](原文/梧州市红色文化遗存保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5) | 36 | — |
| [梧州市藤县狮舞传承发展条例](原文/梧州市藤县狮舞传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b) | 25 | — |
| [梧州市餐厨垃圾管理规定](原文/梧州市餐厨垃圾管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a) | 16 | — |
