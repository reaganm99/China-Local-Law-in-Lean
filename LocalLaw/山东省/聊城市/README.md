# 聊城市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **22 件**。其中 22 件合计 **946 条**，0 件条数待核。已开始 16 件，含 15 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [聊城市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735)

按索引 2017-03-30 公布版本，2017-03-30 施行。

> 第三十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](聊城市制定地方性法规条例.lean#L13)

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

### [聊城市大运河文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03)

索引公布日 2026-07-27。

> 第二十九条　本条例自2026年10月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [聊城市制定地方性法规条例](原文/聊城市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735) | 64 | [34](聊城市制定地方性法规条例.lean#L13) |
| [聊城市体育发展条例](原文/聊城市体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08) | 47 | [第 42 条 · 期限余量](数值规则.lean#L11) |
| [聊城市供热条例](原文/聊城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21) | 49 | [第 28 条 · 期限余量](数值规则.lean#L24) |
| [聊城市养犬管理条例](原文/聊城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e) | 48 | [第 10 条 · 期限余量](数值规则.lean#L38) |
| [聊城市单用途预付消费卡管理条例](原文/聊城市单用途预付消费卡管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c) | 21 | [第 10 条 · 期限余量](数值规则.lean#L53) |
| [聊城市历史文化名城名镇名村保护条例](原文/聊城市历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85) | 69 | [第 32 条 · 期限余量](数值规则.lean#L70) |
| [聊城市古树名木保护条例](原文/聊城市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3) | 24 | [第 20 条 · 期限余量](数值规则.lean#L85) |
| [聊城市大气污染防治条例](原文/聊城市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace) | 62 | [第 58 条 · 罚款区间](数值规则.lean#L100) |
| [聊城市大运河文化遗产保护条例](原文/聊城市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03) | 29 | [29](施行日期.lean#L1) |
| [聊城市户外广告设施和招牌设置管理条例](原文/聊城市户外广告设施和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a) | 49 | [第 43 条 · 罚款区间](数值规则.lean#L113) |
| [聊城市文物保护管理条例](原文/聊城市文物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e) | 46 | [第 44 条 · 罚款区间](数值规则.lean#L126) |
| [聊城市水环境保护条例](原文/聊城市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830) | 57 | [第 56 条 · 罚款区间](数值规则.lean#L139) |
| [聊城市消防条例](原文/聊城市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a) | 48 | [第 46 条 · 罚款区间](数值规则.lean#L152) |
| [聊城市物业管理条例](原文/聊城市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580) | 69 | [第 18 条 · 期限余量](数值规则.lean#L165) |
| [聊城市禁止燃放烟花爆竹条例](原文/聊城市禁止燃放烟花爆竹条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306) | 23 | [第 17 条 · 罚款区间](数值规则.lean#L185) |
| [聊城市道路交通安全条例](原文/聊城市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611) | 84 | [第 8 条 · 期限余量](数值规则.lean#L198) |
| [聊城市危险废物污染防治条例](原文/聊城市危险废物污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca) | 22 | — |
| [聊城市城乡网格化服务管理条例](原文/聊城市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e) | 25 | — |
| [聊城市失能老年人照护服务条例](原文/聊城市失能老年人照护服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52) | 34 | — |
| [聊城市文明行为促进条例](原文/聊城市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc) | 46 | — |
| [聊城市献血办法](原文/聊城市献血办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c44b09fb137f) | 10 | — |
| [聊城市黄河水资源节约集约利用办法](原文/聊城市黄河水资源节约集约利用办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1) | 20 | — |
