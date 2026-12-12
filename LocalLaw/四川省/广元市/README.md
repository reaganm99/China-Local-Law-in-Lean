# 广元市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **471 条**，0 件条数待核。已开始 9 件，含 29 条规则和 5 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [广元市剑门蜀道保护条例](https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3)

国家库索引 2021-10-08 公布，2022-01-01 施行。

> 第十八条　对剑门蜀道遗存的修复修缮应遵循不改变原状、最小干预的原则，禁止任何组织和个人擅自对剑门蜀道遗存进行修复或修缮。

[第 18 条 · 全条 · 查看 Lean 形式化](广元市剑门蜀道保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用于剑门蜀道遗存的修复或修缮。由事实认定是否擅自进行及是否遵循两项原则。 -/
def meetsArticle18 (unauthorized preservesOriginal minimalIntervention : Bool) : Bool :=
  !unauthorized && preservesOriginal && minimalIntervention

theorem unauthorized_fails (preservesOriginal minimalIntervention : Bool) :
    meetsArticle18 true preservesOriginal minimalIntervention = false := by
  simp [meetsArticle18]

example : meetsArticle18 true true true = false := by decide
example : meetsArticle18 false true false = false := by decide
example : meetsArticle18 false false true = false := by decide
example : meetsArticle18 false true true = true := by decide
```

</details>

### [广元市皇泽寺和千佛崖摩崖造像保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2)

索引公布日 2025-12-02。

> 第三十二条　本条例自2026年1月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [广元市剑门蜀道保护条例](原文/广元市剑门蜀道保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3) | 36 | [第 16 条 · 禁止行为](条文补录001.lean#L14) · [18](广元市剑门蜀道保护条例.lean#L12) · [第 30 条 · 罚款区间](条文补录001.lean#L34) · [第 32 条 · 罚款区间](条文补录001.lean#L47) · [第 33 条 · 任一情形](条文补录001.lean#L60) · [第 36 条 · 施行日](条文补录001.lean#L76) |
| [广元市优化营商环境条例](原文/广元市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4) | 50 | [第 25 条 · 期限余量](数值规则.lean#L11) |
| [广元市城市园林绿化条例](原文/广元市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974) | 40 | [第 24 条 · 期限余量](数值规则.lean#L25) · [第 28 条 · 任一情形](条文补录001.lean#L89) · [第 40 条 · 施行日](条文补录001.lean#L105) |
| [广元市城市市容和环境卫生管理条例](原文/广元市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94) | 57 | [第 15 条 · 禁止行为](条文补录001.lean#L118) · [第 22 条 · 任一情形](条文补录001.lean#L138) · [第 50 条 · 罚款区间](条文补录001.lean#L156) · [第 51 条 · 罚款区间](数值规则.lean#L39) · [第 52 条 · 罚款区间](条文补录001.lean#L169) · [第 53 条 · 罚款区间](条文补录001.lean#L182) · [第 54 条 · 罚款区间](条文补录001.lean#L195) |
| [广元市海绵城市建设管理条例](原文/广元市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f) | 34 | [第 34 条 · 施行日](条文补录001.lean#L208) |
| [广元市白龙湖亭子湖保护条例](原文/广元市白龙湖亭子湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3) | 43 | [第 32 条 · 禁止行为](条文补录001.lean#L221) · [第 37 条 · 罚款区间](条文补录001.lean#L244) · [第 38 条 · 罚款区间](数值规则.lean#L52) |
| [广元市皇泽寺和千佛崖摩崖造像保护条例](原文/广元市皇泽寺和千佛崖摩崖造像保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2) | 32 | [第 24 条 · 禁止行为](条文补录001.lean#L257) · [第 27 条 · 罚款区间](条文补录001.lean#L280) · [32](施行日期.lean#L1) |
| [广元市红色革命遗址遗迹保护条例](原文/广元市红色革命遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e) | 41 | [第 14 条 · 日数余量](条文补录001.lean#L293) · [第 21 条 · 禁止行为](条文补录001.lean#L306) · [第 28 条 · 工作日数余量](条文补录001.lean#L328) · [第 37 条 · 罚款区间](数值规则.lean#L65) · [第 39 条 · 任一情形](条文补录001.lean#L341) · [第 41 条 · 施行日](条文补录001.lean#L357) |
| [广元市饮用水水源地保护条例](原文/广元市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e) | 45 | [第 40 条 · 罚款区间](条文补录001.lean#L370) · [第 41 条 · 罚款区间](条文补录001.lean#L383) · [第 42 条 · 罚款区间](条文补录001.lean#L396) · [第 43 条 · 罚款区间](数值规则.lean#L78) |
| [广元市人民代表大会及其常务委员会立法条例](原文/广元市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52) | 61 | — |
| [广元市文明行为促进条例](原文/广元市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f) | 32 | — |
