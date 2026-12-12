# 贵港市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **463 条**，0 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [贵港市立法条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7)

按索引 2025-10-09 公布版本，2025-10-09 施行。

> 第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。

[第 48 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](贵港市立法条例.lean#L13)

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

### [贵港市扬尘污染防治规定](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d)

索引公布日 2025-12-05。

> 第二十三条　本规定自2026年3月1日起施行。

[第 23 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [贵港市立法条例](原文/贵港市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7) | 81 | [48](贵港市立法条例.lean#L13) |
| [贵港市古码头保护利用条例](原文/贵港市古码头保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983) | 32 | [第 17 条 · 期限余量](数值规则.lean#L11) |
| [贵港市城市市容和环境卫生管理条例](原文/贵港市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4) | 55 | [第 45 条 · 罚款区间](数值规则.lean#L24) |
| [贵港市城市道路管理条例](原文/贵港市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154) | 45 | [第 13 条 · 期限余量](数值规则.lean#L37) |
| [贵港市太平天国金田起义遗址保护条例](原文/贵港市太平天国金田起义遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L55) |
| [贵港市平南龚州生态园保护条例](原文/贵港市平南龚州生态园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a) | 36 | [第 34 条 · 罚款区间](数值规则.lean#L69) |
| [贵港市户外广告和招牌设置管理条例](原文/贵港市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f) | 39 | [第 26 条 · 期限余量](数值规则.lean#L82) |
| [贵港市扬尘污染防治规定](原文/贵港市扬尘污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d) | 23 | [23](施行日期.lean#L1) |
| [贵港市烟花爆竹燃放管理条例](原文/贵港市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d) | 22 | [第 18 条 · 罚款区间](数值规则.lean#L95) |
| [贵港市畜禽养殖污染防治条例](原文/贵港市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f) | 24 | [第 20 条 · 罚款区间](数值规则.lean#L108) |
| [贵港市鹏山保护条例](原文/贵港市鹏山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb) | 39 | [第 34 条 · 罚款区间](数值规则.lean#L121) |
| [贵港市停车管理条例](原文/贵港市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f) | 25 | — |
| [贵港市文明行为促进规定](原文/贵港市文明行为促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7) | 14 | — |
