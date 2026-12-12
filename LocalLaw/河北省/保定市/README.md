# 保定市地方性法规

[返回河北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **22 件**。其中 22 件合计 **989 条**，0 件条数待核。已开始 15 件，含 14 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [保定市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399)

2021年7月8日通过，2021年9月29日河北省人大常委会批准，2021年10月12日公布。

> 第十九条　本行政区域内实行养犬登记制度，养犬人应当在犬只取得犬狂犬病免疫证明后十日内，向县级公安机关申请办理养犬登记，养犬登记应当按期年检。

[第 19 条 · 全文 · 查看 Lean 形式化](保定市养犬管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsRegistrationRequirements (daysSinceCertificate : Nat)
    (appliedToCountyPolice inspectedOnTime : Bool) : Prop :=
  daysSinceCertificate ≤ 10 ∧ appliedToCountyPolice = true ∧ inspectedOnTime = true

theorem late_application_precludes_compliance (daysSinceCertificate : Nat)
    (appliedToCountyPolice inspectedOnTime : Bool) (late : 10 < daysSinceCertificate) :
    ¬ meetsRegistrationRequirements daysSinceCertificate appliedToCountyPolice inspectedOnTime := by
  intro meets
  exact Nat.not_lt_of_ge meets.1 late

example : meetsRegistrationRequirements 10 true true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 11 true true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 10 false true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 10 true false := by
  unfold meetsRegistrationRequirements
  decide
```

</details>

### [保定市职业教育产教融合促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e)

索引公布日 2025-12-01。

> 第三十四条　本条例自2026年1月1日起施行。

[第 34 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [保定市养犬管理条例](原文/保定市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399) | 56 | [19](保定市养犬管理条例.lean#L15) |
| [保定市中小学校幼儿园规划建设条例](原文/保定市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472) | 44 | [第 35 条 · 期限余量](数值规则.lean#L11) |
| [保定市历史文化名城保护条例](原文/保定市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965) | 60 | [第 14 条 · 期限余量](数值规则.lean#L27) |
| [保定市城市公共汽车客运条例](原文/保定市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0) | 64 | [第 58 条 · 罚款区间](数值规则.lean#L42) |
| [保定市城市园林绿化条例](原文/保定市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92) | 65 | [第 58 条 · 罚款区间](数值规则.lean#L55) |
| [保定市城市市容和环境卫生条例](原文/保定市城市市容和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1) | 59 | [第 54 条 · 罚款区间](数值规则.lean#L68) |
| [保定市大气污染防治条例](原文/保定市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3) | 48 | [第 46 条 · 罚款区间](数值规则.lean#L81) |
| [保定市工业遗产保护与利用条例](原文/保定市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf) | 47 | [第 42 条 · 罚款区间](数值规则.lean#L94) |
| [保定市快递业促进条例](原文/保定市快递业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a) | 61 | [第 36 条 · 期限余量](数值规则.lean#L107) |
| [保定市河道管理条例](原文/保定市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L120) |
| [保定市清西陵保护条例](原文/保定市清西陵保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L133) |
| [保定市白洋淀上游生态环境保护条例](原文/保定市白洋淀上游生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b) | 48 | [第 44 条 · 罚款区间](数值规则.lean#L146) |
| [保定市白石山景区管理条例](原文/保定市白石山景区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467) | 26 | [第 24 条 · 罚款区间](数值规则.lean#L159) |
| [保定市禁牧条例](原文/保定市禁牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada) | 25 | [第 20 条 · 罚款区间](数值规则.lean#L175) |
| [保定市职业教育产教融合促进条例](原文/保定市职业教育产教融合促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e) | 34 | [34](施行日期.lean#L1) |
| [保定国家高新技术产业开发区条例](原文/保定国家高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed) | 40 | — |
| [保定市促进先进制造业发展若干规定](原文/保定市促进先进制造业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c) | 26 | — |
| [保定市全民健身条例](原文/保定市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4) | 49 | — |
| [保定市城市更新条例](原文/保定市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314) | 44 | — |
| [保定市定窑文化保护传承利用条例](原文/保定市定窑文化保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42) | 36 | — |
| [保定市接诉即办工作条例](原文/保定市接诉即办工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600) | 43 | — |
| [保定市文明行为促进条例](原文/保定市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259) | 44 | — |
