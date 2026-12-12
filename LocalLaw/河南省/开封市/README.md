# 开封市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **614 条**，0 件条数待核。已开始 15 件，含 58 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [开封市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456)

2019-10-28公布，自2020-01-01施行。

> 第二十六条　配建中小学校、幼儿园应当与住宅建设项目同时办理规划、土地、建设等审批手续，与住宅建设项目同步设计、同步施工、同步验收、同步交付使用。分期建设的住宅建设项目，配建中小学校、幼儿园应当与首期住宅建设项目同步设计、同步施工、同步验收、同步交付使用。

[第 26 条 · 全条 · 查看 Lean 形式化](开封市中小学校幼儿园规划建设条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 已确定条例适用且项目须配建。布尔值表示对应审批或建设环节是否同步。
structure Alignment where
  design : Bool
  construction : Bool
  acceptance : Bool
  delivery : Bool

def aligned (phase : Alignment) : Prop :=
  phase.design = true ∧ phase.construction = true ∧
    phase.acceptance = true ∧ phase.delivery = true

-- wholeOrFirst 在分期项目中取首期，在其余项目中取住宅建设项目整体。
def meetsSyncRule (approvalsTogether : Bool) (wholeOrFirst : Alignment) : Prop :=
  approvalsTogether = true ∧ aligned wholeOrFirst

theorem laterPhaseCannotReplaceFirst (approvalsTogether : Bool)
    (first later : Alignment) (h : ¬ aligned first) (_ : aligned later) :
    ¬ meetsSyncRule approvalsTogether first :=
  fun compliant => h compliant.2

example : meetsSyncRule true ⟨true, true, true, true⟩ := by
  simp [meetsSyncRule, aligned]

example : ¬ meetsSyncRule false ⟨true, true, true, true⟩ := by
  simp [meetsSyncRule]

example : ¬ meetsSyncRule true ⟨true, true, true, false⟩ := by
  apply laterPhaseCannotReplaceFirst true _ ⟨true, true, true, true⟩ <;>
    simp [aligned]
```

</details>

### [开封市居家社区养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c)

索引公布日 2025-12-27。

> 第三十五条　本条例自2026年3月1日起施行。

[第 35 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [开封市中小学校幼儿园规划建设条例](原文/开封市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456) | 40 | [26](开封市中小学校幼儿园规划建设条例.lean#L12) · [第 36 条 · 任一情形](条文补录001.lean#L92) · [第 37 条 · 罚款区间](条文补录001.lean#L107) · [第 38 条 · 罚款区间](条文补录001.lean#L120) · [第 40 条 · 施行日](条文补录001.lean#L133) |
| [开封古城保护条例](原文/开封古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac) | 48 | [第 29 条 · 日数余量](条文补录001.lean#L14) · [第 37 条 · 禁止行为](条文补录001.lean#L28) · [第 43 条 · 罚款区间](条文补录001.lean#L53) · [第 44 条 · 罚款区间](条文补录001.lean#L66) · [第 45 条 · 罚款区间](数值规则.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L79) |
| [开封市优化营商环境条例](原文/开封市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694) | 38 | [第 18 条 · 期限余量](数值规则.lean#L24) |
| [开封市城区停车管理条例](原文/开封市城区停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366) | 48 | [第 7 条 · 日数余量](条文补录001.lean#L146) · [第 31 条 · 期限余量](数值规则.lean#L39) · [第 41 条 · 罚款区间](条文补录001.lean#L160) · [第 42 条 · 罚款区间](条文补录001.lean#L173) · [第 43 条 · 罚款区间](条文补录001.lean#L187) · [第 44 条 · 罚款区间](条文补录001.lean#L200) · [第 45 条 · 罚款区间](条文补录001.lean#L213) · [第 48 条 · 施行日](条文补录001.lean#L226) |
| [开封市城市供水用水条例](原文/开封市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e) | 42 | [第 28 条 · 期限余量](数值规则.lean#L57) · [第 39 条 · 罚款区间](条文补录001.lean#L239) · [第 42 条 · 施行日](条文补录001.lean#L252) |
| [开封市城市市容和环境卫生管理条例](原文/开封市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff) | 42 | [第 35 条 · 禁止行为](条文补录001.lean#L265) · [第 37 条 · 罚款区间](条文补录001.lean#L283) · [第 38 条 · 罚款区间](条文补录001.lean#L304) · [第 39 条 · 罚款区间](数值规则.lean#L72) |
| [开封市城市绿化条例](原文/开封市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42) | 48 | [第 22 条 · 日数余量](条文补录001.lean#L317) · [第 31 条 · 日数余量](条文补录001.lean#L332) · [第 37 条 · 罚款区间](条文补录001.lean#L347) · [第 40 条 · 罚款区间](条文补录001.lean#L360) · [第 41 条 · 罚款区间](条文补录001.lean#L373) · [第 42 条 · 罚款区间](条文补录001.lean#L386) · [第 43 条 · 罚款区间](条文补录001.lean#L399) · [第 44 条 · 罚款区间](数值规则.lean#L85) · [第 45 条 · 罚款区间](条文补录001.lean#L412) |
| [开封市城市饮用水水源保护条例](原文/开封市城市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365) | 40 | [第 21 条 · 禁止行为](条文补录001.lean#L431) · [第 34 条 · 罚款区间](条文补录001.lean#L448) · [第 35 条 · 罚款区间](条文补录001.lean#L461) · [第 36 条 · 罚款区间](条文补录001.lean#L476) · [第 37 条 · 罚款区间](条文补录001.lean#L492) · [第 38 条 · 罚款区间](数值规则.lean#L98) |
| [开封市居家社区养老服务促进条例](原文/开封市居家社区养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c) | 35 | [35](施行日期.lean#L1) |
| [开封市扬尘污染防治条例](原文/开封市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f) | 46 | [第 38 条 · 罚款区间](条文补录001.lean#L511) · [第 39 条 · 罚款区间](条文补录001.lean#L524) · [第 40 条 · 罚款区间](条文补录001.lean#L537) · [第 41 条 · 罚款区间](数值规则.lean#L112) · [第 42 条 · 罚款区间](条文补录001.lean#L550) · [第 44 条 · 罚款区间](条文补录001.lean#L563) |
| [开封市文明行为促进条例](原文/开封市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824) | 30 | [第 30 条 · 施行日](条文补录001.lean#L576) |
| [开封市文物保护条例](原文/开封市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976) | 34 | [第 27 条 · 日数余量](条文补录001.lean#L589) · [第 29 条 · 罚款区间](数值规则.lean#L125) · [第 30 条 · 罚款区间](条文补录001.lean#L602) · [第 31 条 · 罚款区间](条文补录001.lean#L615) · [第 32 条 · 罚款区间](条文补录001.lean#L628) · [第 34 条 · 施行日](条文补录001.lean#L641) |
| [开封市河湖保护管理条例](原文/开封市河湖保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5) | 49 | [第 26 条 · 禁止行为](条文补录001.lean#L654) · [第 40 条 · 罚款区间](条文补录001.lean#L671) · [第 41 条 · 罚款区间](条文补录001.lean#L684) · [第 42 条 · 罚款区间](数值规则.lean#L138) · [第 43 条 · 罚款区间](条文补录001.lean#L697) · [第 44 条 · 罚款区间](条文补录001.lean#L714) · [第 45 条 · 罚款区间](条文补录001.lean#L730) |
| [开封市海绵城市建设管理条例](原文/开封市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780) | 24 | [第 24 条 · 施行日](条文补录001.lean#L743) |
| [开封市贾鲁河保护条例](原文/开封市贾鲁河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe) | 50 | [第 48 条 · 罚款区间](数值规则.lean#L151) |
