# 眉山市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **614 条**，0 件条数待核。已开始 10 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [眉山市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260)

国家库索引 2024-07-31 公布，2024-10-01 施行。

> 第十六条　市、县（区）人民政府及其有关部门，应当严格执行涉企行政事业性收费、政府性基金、涉企保证金、实行政府定价或者政府指导价的经营服务性收费目录清单。清单之外的前述收费和保证金一律不得收取，市场主体有权拒绝缴纳。

[第 16 条 · 第一款 · 查看 Lean 形式化](眉山市优化营商环境条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用于第一款所列收费或保证金。清单状态由当时适用的目录确定。返回两项
规则是否触发。清单内的项目仍须符合其他收费要求。 -/
def collectionProhibited (listed : Bool) : Bool := !listed

def mayRefuseUnderArticle16 (listed : Bool) : Bool := !listed

theorem unlisted_collection (listed : Bool) :
    (collectionProhibited listed = true ∧ mayRefuseUnderArticle16 listed = true) ↔
      listed = false := by
  cases listed <;> decide

example : collectionProhibited false = true ∧ mayRefuseUnderArticle16 false = true := by decide
example : collectionProhibited true = false ∧ mayRefuseUnderArticle16 true = false := by decide
```

</details>

> 第五十八条　本条例自2024年10月1日起施行。

[第 58 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20241001 day

theorem boundary : ¬ started 20240930 ∧ started 20241001 := by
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
| [眉山市优化营商环境条例](原文/眉山市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260) | 58 | [16](眉山市优化营商环境条例.lean#L12) · [58](施行日期.lean#L1) |
| [眉山市三苏遗址遗迹保护条例](原文/眉山市三苏遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L11) |
| [眉山市农村人居环境治理条例](原文/眉山市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a) | 71 | [第 67 条 · 罚款区间](数值规则.lean#L27) |
| [眉山市地方立法条例](原文/眉山市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c) | 65 | [第 55 条 · 期限余量](数值规则.lean#L40) |
| [眉山市城乡规划条例](原文/眉山市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158) | 69 | [第 35 条 · 期限余量](数值规则.lean#L53) |
| [眉山市大气污染防治条例](原文/眉山市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1) | 45 | [第 42 条 · 罚款区间](数值规则.lean#L66) |
| [眉山市市容和环境卫生管理条例](原文/眉山市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98) | 67 | [第 61 条 · 罚款区间](数值规则.lean#L79) |
| [眉山市文明行为促进条例](原文/眉山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L92) |
| [眉山市物业管理条例](原文/眉山市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096) | 79 | [第 26 条 · 期限余量](数值规则.lean#L105) |
| [眉山市集中式饮用水水源地保护条例](原文/眉山市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897) | 54 | [第 49 条 · 罚款区间](数值规则.lean#L119) |
| [眉山市黑龙滩水库保护条例](原文/眉山市黑龙滩水库保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd) | 34 | — |
