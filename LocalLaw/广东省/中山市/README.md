# 中山市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 15 件合计 **594 条**，1 件条数待核。已开始 9 件，含 8 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [中山市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc)

按索引 2024-08-02 公布版本，2024-08-02 施行。

> 第四十七条　列入市人民代表大会常务委员会会议议程的地方性法规案，市人民代表大会法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
> 市人民代表大会常务委员会工作机构应当将法规草案发送相关领域的市人民代表大会代表，有关机关、组织和专家征求意见。
> 列入市人民代表大会常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经市人民代表大会常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况经整理后，可以根据需要印发市人民代表大会常务委员会会议作为审议参阅资料。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](中山市制定地方性法规条例.lean#L13)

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

### [中山市中山特色菜产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6)

索引公布日 2026-03-31。

> 第二十九条　本条例自2026年5月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [中山市制定地方性法规条例](原文/中山市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc) | 70 | [47](中山市制定地方性法规条例.lean#L13) |
| [中山市中山特色菜产业发展促进条例](原文/中山市中山特色菜产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6) | 29 | [29](施行日期.lean#L1) |
| [中山市供水用水条例](原文/中山市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88) | 47 | [第 14 条 · 期限余量](数值规则.lean#L11) |
| [中山市停车场条例](原文/中山市停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb) | 42 | [第 24 条 · 期限余量](数值规则.lean#L24) |
| [中山市工业固体废物污染环境防治条例](原文/中山市工业固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa) | 33 | [第 26 条 · 罚款区间](数值规则.lean#L40) |
| [中山市市容和环境卫生管理条例](原文/中山市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88) | 43 | [第 35 条 · 罚款区间](数值规则.lean#L53) |
| [中山市排水管理条例](原文/中山市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L66) |
| [中山市水环境保护条例](原文/中山市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968) | 48 | [第 44 条 · 罚款区间](数值规则.lean#L79) |
| [中山市电力设施保护条例](原文/中山市电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63) | 24 | [第 16 条 · 期限余量](数值规则.lean#L92) |
| [中山市人才发展促进条例](原文/中山市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0) | 57 | — |
| [中山市优化营商环境条例](原文/中山市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9) | 57 | — |
| [中山市前山河流域协同保护规定](原文/中山市前山河流域协同保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16) | 20 | — |
| [中山市固体废物污染防治区域协同规定](原文/中山市固体废物污染防治区域协同规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef) | 18 | — |
| [中山市慈善万人行促进条例](原文/中山市慈善万人行促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f91e366203aa) | 待核 | — |
| [中山市文明行为促进条例](原文/中山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4) | 41 | — |
| [中山市海绵城市建设管理条例](原文/中山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3) | 26 | — |
