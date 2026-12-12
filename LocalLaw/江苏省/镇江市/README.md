# 镇江市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **23 件**。其中 22 件合计 **865 条**，1 件条数待核。已开始 18 件，含 17 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [镇江市节约用水条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202208/t20220803_1191643.shtml)

2022年6月28日通过，2022年7月29日江苏省人大常委会批准。

> 第十四条　水行政主管部门应当对重点计划用水户定期进行用水审计。超计划用水百分之三十以上的计划用水户，应当接受水行政主管部门的用水审计，并对存在问题限期整改。

[第 14 条 · 第二句 · 查看 Lean 形式化](镇江市节约用水条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def auditThreshold (planned actual : Nat) : Prop :=
  0 < planned ∧ 30 * planned ≤ 100 * (actual - planned)

theorem audit_iff (planned actual : Nat) (h : 0 < planned) :
    auditThreshold planned actual ↔ 130 * planned ≤ 100 * actual := by
  unfold auditThreshold
  omega

example : ¬ auditThreshold 100 129 ∧ auditThreshold 100 130 := by
  unfold auditThreshold
  decide
example : ¬ auditThreshold 100 50 := by unfold auditThreshold; decide
```

</details>

### [镇江市档案条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7)

索引公布日 2026-08-12。

> 第二十七条　本条例自2026年10月1日起施行。

[第 27 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [镇江市节约用水条例](原文/镇江市节约用水条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202208/t20220803_1191643.shtml) | 34 | [14](镇江市节约用水条例.lean#L16) |
| [镇江市住宅物业管理条例](原文/镇江市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f) | 84 | [第 50 条 · 期限余量](数值规则.lean#L11) |
| [镇江市农村公路条例](原文/镇江市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443) | 50 | [第 46 条 · 罚款区间](数值规则.lean#L28) |
| [镇江市农贸市场管理条例](原文/镇江市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854) | 41 | [第 35 条 · 罚款区间](数值规则.lean#L41) |
| [镇江市制定地方性法规条例](原文/镇江市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8) | 66 | [第 50 条 · 期限余量](数值规则.lean#L54) |
| [镇江市南朝陵墓石刻保护条例](原文/镇江市南朝陵墓石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f) | 23 | [第 20 条 · 罚款区间](数值规则.lean#L69) |
| [镇江市历史文化名城保护条例](原文/镇江市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f) | 54 | [第 11 条 · 期限余量](数值规则.lean#L83) |
| [镇江市山体保护条例](原文/镇江市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603) | 42 | [第 37 条 · 罚款区间](数值规则.lean#L98) |
| [镇江市房屋安全条例](原文/镇江市房屋安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355) | 51 | [第 30 条 · 期限余量](数值规则.lean#L111) |
| [镇江市扬尘污染防治条例](原文/镇江市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963) | 17 | [第 16 条 · 罚款区间](数值规则.lean#L125) |
| [镇江市文明行为促进条例](原文/镇江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L138) |
| [镇江市档案条例](原文/镇江市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7) | 27 | [27](施行日期.lean#L1) |
| [镇江市消防条例](原文/镇江市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3) | 60 | [第 54 条 · 罚款区间](数值规则.lean#L151) |
| [镇江市电梯安全管理条例](原文/镇江市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c) | 46 | [第 37 条 · 罚款区间](数值规则.lean#L164) |
| [镇江市金山焦山北固山南山风景名胜区保护条例](原文/镇江市金山焦山北固山南山风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L177) |
| [镇江市长江岸线资源保护条例](原文/镇江市长江岸线资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L190) |
| [镇江市非物质文化遗产项目代表性传承人条例](原文/镇江市非物质文化遗产项目代表性传承人条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a) | 30 | [第 14 条 · 期限余量](数值规则.lean#L203) |
| [镇江香醋保护条例](原文/镇江香醋保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad) | 34 | [第 28 条 · 罚款区间](数值规则.lean#L216) |
| [镇江市人民代表大会常务委员会关于加强跨市域轨道交通运营和执法管理若干问题的决定](原文/镇江市人民代表大会常务委员会关于加强跨市域轨道交通运营和执法管理若干问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee70afa103bb) | 待核 | — |
| [镇江市城乡网格化社会治理条例](原文/镇江市城乡网格化社会治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182) | 26 | — |
| [镇江市工业固体废物管理规定](原文/镇江市工业固体废物管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51) | 22 | — |
| [镇江市未成年残疾人保障规定](原文/镇江市未成年残疾人保障规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2) | 17 | — |
| [镇江市河道管理条例](原文/镇江市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c) | 24 | — |
