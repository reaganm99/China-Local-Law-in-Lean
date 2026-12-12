# 泉州市地方性法规

[返回福建省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 15 件合计 **626 条**，1 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [泉州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357)

按索引 2024-12-06 公布版本，2024-12-06 施行。

> 第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 37 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](泉州市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [泉州市传承弘扬创新发展“晋江经验”条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc)

索引公布日 2026-05-29。

> 第五十六条　本条例自2026年8月20日起施行。

[第 56 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260820 day

theorem boundary : ¬ started 20260819 ∧ started 20260820 := by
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
| [泉州市人民代表大会及其常务委员会立法条例](原文/泉州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357) | 66 | [37](泉州市人民代表大会及其常务委员会立法条例.lean#L13) |
| [“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例](原文/“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b) | 39 | [第 34 条 · 罚款区间](数值规则.lean#L11) |
| [泉州市中山路骑楼建筑保护条例](原文/泉州市中山路骑楼建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031) | 37 | [第 16 条 · 期限余量](数值规则.lean#L24) |
| [泉州市传承弘扬创新发展“晋江经验”条例](原文/泉州市传承弘扬创新发展“晋江经验”条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc) | 56 | [56](施行日期.lean#L1) |
| [泉州市华侨历史遗存保护条例](原文/泉州市华侨历史遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L37) |
| [泉州市历史文化名城保护条例](原文/泉州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L52) |
| [泉州市市区内沟河保护管理条例](原文/泉州市市区内沟河保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a) | 37 | [第 18 条 · 期限余量](数值规则.lean#L65) |
| [泉州市市容和环境卫生管理条例](原文/泉州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0) | 59 | [第 54 条 · 罚款区间](数值规则.lean#L79) |
| [泉州市晋江洛阳江流域水环境保护条例](原文/泉州市晋江洛阳江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L92) |
| [泉州市机动车停车管理条例](原文/泉州市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30) | 48 | [第 24 条 · 期限余量](数值规则.lean#L106) |
| [泉州市海上丝绸之路史迹保护条例](原文/泉州市海上丝绸之路史迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L126) |
| [泉州市砂石资源管理规定](原文/泉州市砂石资源管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e) | 19 | [第 16 条 · 罚款区间](数值规则.lean#L139) |
| [泉州市社会信用条例](原文/泉州市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441) | 47 | [第 23 条 · 期限余量](数值规则.lean#L158) |
| [泉州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/泉州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401840dfccc16441b) | 待核 | — |
| [泉州市孤独症儿童关爱服务促进条例](原文/泉州市孤独症儿童关爱服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69) | 35 | — |
| [泉州市文化旅游发展促进条例](原文/泉州市文化旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad) | 38 | — |
