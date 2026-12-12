# 娄底市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **399 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [娄底市户外广告和招牌设置管理规定](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a)

索引公布日 2026-02-26。

> 第十四条　本规定自2026年5月1日起施行。

[第 14 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [娄底市户外广告和招牌设置管理规定](原文/娄底市户外广告和招牌设置管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a) | 14 | [14](施行日期.lean#L1) |
| [娄底市人民代表大会及其常务委员会制定地方性法规条例](原文/娄底市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c) | 51 | — |
| [娄底市仙女寨区域生态环境保护条例](原文/娄底市仙女寨区域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc) | 32 | — |
| [娄底市促进先进材料产业发展若干规定](原文/娄底市促进先进材料产业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749) | 13 | — |
| [娄底市农村人居环境治理条例](原文/娄底市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54) | 16 | — |
| [娄底市农村住房建设管理条例](原文/娄底市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55) | 37 | — |
| [娄底市大熊山国家森林公园条例](原文/娄底市大熊山国家森林公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b) | 36 | — |
| [娄底市孙水河保护条例](原文/娄底市孙水河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3) | 49 | — |
| [娄底市文明行为促进条例](原文/娄底市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f) | 32 | — |
| [娄底市机动车停车管理条例](原文/娄底市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178) | 16 | — |
| [娄底市湄江风景名胜区条例](原文/娄底市湄江风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48) | 46 | — |
| [娄底市电动汽车充电设施管理规定](原文/娄底市电动汽车充电设施管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301972026f44a1762) | 9 | — |
| [娄底市资江保护条例](原文/娄底市资江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902) | 48 | — |
