# 茂名市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **710 条**，0 件条数待核。已开始 15 件，含 14 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [茂名市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587)

按索引 2024-08-02 公布版本，2024-08-02 施行。

> 第五十三条　常务委员会有关的工作机构应当将法规草案发送相关领域的市人民代表大会代表，区、县级市人民代表大会常务委员会以及有关机关、组织和专家征求意见。征求意见的时间一般不少于十五天。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](茂名市制定地方性法规条例.lean#L13)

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

### [茂名市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8)

索引公布日 2025-12-10。

> 第四十二条　本条例自2026年3月1日起施行。

[第 42 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [茂名市制定地方性法规条例](原文/茂名市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587) | 76 | [53](茂名市制定地方性法规条例.lean#L13) |
| [茂名市化橘红保护发展条例](原文/茂名市化橘红保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62) | 52 | [第 49 条 · 罚款区间](数值规则.lean#L11) |
| [茂名市危险化学品道路运输管理条例](原文/茂名市危险化学品道路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34) | 53 | [第 50 条 · 罚款区间](数值规则.lean#L24) |
| [茂名市古荔枝树保护条例](原文/茂名市古荔枝树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8) | 45 | [第 40 条 · 罚款区间](数值规则.lean#L37) |
| [茂名市城市市容和环境卫生管理条例](原文/茂名市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd) | 82 | [第 29 条 · 期限余量](数值规则.lean#L50) |
| [茂名市文明行为促进条例](原文/茂名市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08) | 35 | [第 33 条 · 罚款区间](数值规则.lean#L65) |
| [茂名市新业态经营场所消防安全管理条例](原文/茂名市新业态经营场所消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606) | 26 | [第 21 条 · 罚款区间](数值规则.lean#L78) |
| [茂名市村庄规划建设管理条例](原文/茂名市村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c) | 55 | [第 30 条 · 期限余量](数值规则.lean#L91) |
| [茂名市森林防火联防条例](原文/茂名市森林防火联防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42) | 22 | [第 20 条 · 罚款区间](数值规则.lean#L105) |
| [茂名市气象灾害防御条例](原文/茂名市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8) | 42 | [42](施行日期.lean#L1) |
| [茂名市烟花爆竹安全管理条例](原文/茂名市烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L118) |
| [茂名市生活垃圾分类管理条例](原文/茂名市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L131) |
| [茂名市畜禽养殖污染防治条例](原文/茂名市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2) | 46 | [第 41 条 · 罚款区间](数值规则.lean#L144) |
| [茂名市露天矿生态公园保护管理条例](原文/茂名市露天矿生态公园保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb) | 54 | [第 51 条 · 罚款区间](数值规则.lean#L157) |
| [茂名市高州水库水质保护条例](原文/茂名市高州水库水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28) | 41 | [第 39 条 · 罚款区间](数值规则.lean#L170) |
