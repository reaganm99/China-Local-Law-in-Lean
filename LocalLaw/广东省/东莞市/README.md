# 东莞市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **20 件**。其中 20 件合计 **910 条**，0 件条数待核。已开始 14 件，含 13 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [东莞市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb)

按索引 2024-06-07 公布版本，2024-06-07 施行。

> 第五十三条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关的工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
> 常务委员会有关的工作机构应当将法规草案发送相关领域的人民代表大会代表、镇人大主席团、人大街道工委以及有关部门、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](东莞市制定地方性法规条例.lean#L13)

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

### [东莞市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb)

索引公布日 2026-08-07。

> 第四十七条　本条例自2026年9月1日起施行。

[第 47 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [东莞市制定地方性法规条例](原文/东莞市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb) | 84 | [53](东莞市制定地方性法规条例.lean#L13) |
| [东莞市养犬管理条例](原文/东莞市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33) | 43 | [第 14 条 · 期限余量](数值规则.lean#L11) |
| [东莞市出租屋治安与消防安全管理条例](原文/东莞市出租屋治安与消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a) | 36 | [第 14 条 · 期限余量](数值规则.lean#L24) |
| [东莞市城市管理综合执法条例](原文/东莞市城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4) | 41 | [第 7 条 · 期限余量](数值规则.lean#L37) |
| [东莞市市容和环境卫生管理条例](原文/东莞市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb) | 47 | [47](施行日期.lean#L1) |
| [东莞市建筑垃圾管理条例](原文/东莞市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef) | 41 | [第 6 条 · 期限余量](数值规则.lean#L51) |
| [东莞市户外广告设施和招牌设置管理条例](原文/东莞市户外广告设施和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e) | 53 | [第 24 条 · 期限余量](数值规则.lean#L65) |
| [东莞市文明行为促进条例](原文/东莞市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469) | 47 | [第 43 条 · 罚款区间](数值规则.lean#L79) |
| [东莞市水土保持条例](原文/东莞市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb) | 34 | [第 32 条 · 罚款区间](数值规则.lean#L92) |
| [东莞市物业管理条例](原文/东莞市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca) | 68 | [第 23 条 · 期限余量](数值规则.lean#L111) |
| [东莞市生态文明建设促进与保障条例](原文/东莞市生态文明建设促进与保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772) | 65 | [第 63 条 · 罚款区间](数值规则.lean#L126) |
| [东莞市电动自行车管理条例](原文/东莞市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30) | 52 | [第 18 条 · 期限余量](数值规则.lean#L139) |
| [东莞市零散工业废水管理条例](原文/东莞市零散工业废水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733) | 39 | [第 27 条 · 罚款区间](数值规则.lean#L153) |
| [东莞市饮用水源水质保护条例](原文/东莞市饮用水源水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42) | 48 | [第 43 条 · 罚款区间](数值规则.lean#L166) |
| [东莞市优化营商环境条例](原文/东莞市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e) | 61 | — |
| [东莞市城中村改造条例](原文/东莞市城中村改造条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3) | 37 | — |
| [东莞市挥发性有机物污染防治条例](原文/东莞市挥发性有机物污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968) | 29 | — |
| [东莞市气象灾害防御条例](原文/东莞市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520) | 29 | — |
| [东莞市茅洲河流域协同保护规定](原文/东莞市茅洲河流域协同保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018) | 20 | — |
| [东莞市非物质文化遗产保护条例](原文/东莞市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3) | 36 | — |
