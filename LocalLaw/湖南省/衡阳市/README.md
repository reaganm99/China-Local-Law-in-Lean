# 衡阳市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **471 条**，0 件条数待核。已开始 16 件，含 16 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [衡阳市养犬管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60&fileId=&type=&title=%E8%A1%A1%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E8%8B%A5%E5%B9%B2%E8%A7%84%E5%AE%9A)

2026-06-25公布，自2026-11-01施行。

> 第五条　重点管理区实行养犬登记制度。重点管理区内居民养犬，每户限养一只。本规定施行前已经依法办理登记，超过限养数量的犬只，可以继续饲养。

[第 5 条 · 第一款 · 查看 Lean 形式化](衡阳市养犬管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 在重点管理区内，仅判断拟继续饲养犬只的数量限制。
-- isExcess 表示该犬只属于超额犬只，priorRegistration 表示施行前依法登记。
def mayKeepUnderLimit (isExcess priorRegistration : Bool) : Prop :=
  isExcess = false ∨ priorRegistration = true

theorem excessDogRequiresPriorRegistration (priorRegistration : Bool) :
    mayKeepUnderLimit true priorRegistration ↔ priorRegistration = true := by
  simp [mayKeepUnderLimit]

example : mayKeepUnderLimit false false := Or.inl rfl
example : mayKeepUnderLimit true true := Or.inr rfl
example : ¬ mayKeepUnderLimit true false := by
  simp [mayKeepUnderLimit]
```

</details>

> 第十三条　本规定自2026年11月1日起施行。

[第 13 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [衡阳市养犬管理若干规定](原文/衡阳市养犬管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60&fileId=&type=&title=%E8%A1%A1%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E8%8B%A5%E5%B9%B2%E8%A7%84%E5%AE%9A) | 13 | [5](衡阳市养犬管理若干规定.lean#L11) · [13](施行日期.lean#L1) |
| [衡阳市三江六岸滨水区域规划条例](原文/衡阳市三江六岸滨水区域规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b) | 19 | [第 16 条 · 罚款区间](数值规则.lean#L11) |
| [衡阳市人民代表大会及其常务委员会制定地方性法规条例](原文/衡阳市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33) | 53 | [第 34 条 · 期限余量](数值规则.lean#L24) |
| [衡阳市农作物秸秆露天禁烧和综合利用管理条例](原文/衡阳市农作物秸秆露天禁烧和综合利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L37) |
| [衡阳市农村村民住房建设管理条例](原文/衡阳市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L50) |
| [衡阳市南岳区综合管理条例](原文/衡阳市南岳区综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6) | 34 | [第 31 条 · 罚款区间](数值规则.lean#L63) |
| [衡阳市历史文化名城保护条例](原文/衡阳市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495) | 28 | [第 13 条 · 期限余量](数值规则.lean#L76) |
| [衡阳市城市市容和环境卫生管理条例](原文/衡阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36) | 56 | [第 50 条 · 罚款区间](数值规则.lean#L91) |
| [衡阳市城市道路挖掘施工管理若干规定](原文/衡阳市城市道路挖掘施工管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019328725d3c7fcf) | 9 | [第 8 条 · 罚款区间](数值规则.lean#L104) |
| [衡阳市慈善促进若干规定](原文/衡阳市慈善促进若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a96102b0350dc) | 9 | [第 7 条 · 期限余量](数值规则.lean#L117) |
| [衡阳市扬尘污染防治条例](原文/衡阳市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L132) |
| [衡阳市文明行为促进条例](原文/衡阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb) | 35 | [第 30 条 · 罚款区间](数值规则.lean#L147) |
| [衡阳市机动车停车管理条例](原文/衡阳市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc) | 43 | [第 37 条 · 罚款区间](数值规则.lean#L160) |
| [衡阳市森林防火条例](原文/衡阳市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc) | 27 | [第 26 条 · 罚款区间](数值规则.lean#L173) |
| [衡阳市爱国卫生条例](原文/衡阳市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df) | 23 | [第 20 条 · 罚款区间](数值规则.lean#L186) |
| [衡阳市违法建设防控与查处条例](原文/衡阳市违法建设防控与查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e) | 28 | [第 19 条 · 期限余量](数值规则.lean#L199) |
| [衡阳市平安村社区建设条例](原文/衡阳市平安村社区建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2dd5e2f3fee) | 9 | — |
