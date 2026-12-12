# 玉溪市地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **403 条**，0 件条数待核。已开始 11 件，含 74 条规则和 8 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [玉溪市易门铜矿国家工业遗产保护和利用条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa)

2024年11月29日公布，2025年5月1日施行。

> 第十条　禁止下列破坏或者损害工业遗产的行为：
> （一）损坏或者擅自移动、拆除工业遗产标志和其他工业遗产保护设施；

[第 10 条 · 第一项（含引导语） · 查看 Lean 形式化](玉溪市易门铜矿国家工业遗产保护和利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Action where
  | damage | move | remove

/-- 输入对象已确定为工业遗产标志或其他工业遗产保护设施。 -/
def prohibitedUnderItemOne (action : Action) (authorized : Bool) : Bool :=
  match action with
  | .damage => true
  | .move | .remove => !authorized

theorem movementOrRemovalRequiresAuthorization (authorized : Bool) :
    (prohibitedUnderItemOne .move authorized = true ↔ authorized = false) ∧
    (prohibitedUnderItemOne .remove authorized = true ↔ authorized = false) ∧
    prohibitedUnderItemOne .damage authorized = true := by
  cases authorized <;> decide

example : prohibitedUnderItemOne .move true = false := by decide
example : prohibitedUnderItemOne .remove false = true := by decide
example : prohibitedUnderItemOne .damage true = true := by decide
```

</details>

### [玉溪市泉域水资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552)

索引公布日 2026-07-31。

> 第二十条　本条例自2026年10月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [玉溪市易门铜矿国家工业遗产保护和利用条例](原文/玉溪市易门铜矿国家工业遗产保护和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa) | 14 | [第 2 条 · 地域和事项](条文补录301.lean#L72) · [10](玉溪市易门铜矿国家工业遗产保护和利用条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L60) · [第 12 条 · 任一情形](条文补录001.lean#L229) · [第 14 条 · 施行日](条文补录001.lean#L245) |
| [玉溪市人民代表大会及其常务委员会立法条例](原文/玉溪市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581) | 55 | [第 6 条 · 义务](行为规范001.lean#L12) · [第 21 条 · 过半数](条文补录101.lean#L13) · [第 33 条 · 条件义务](条文补录401.lean#L15) · [第 34 条 · 过半数](条文补录101.lean#L26) · [第 40 条 · 期限余量](数值规则.lean#L11) · [第 42 条 · 日数余量](条文补录001.lean#L14) · [第 43 条 · 日数余量](条文补录001.lean#L28) · [第 46 条 · 条件义务](条文补录401.lean#L28) · [第 47 条 · 数量下限](条文补录101.lean#L39) · [第 48 条 · 义务](行为规范001.lean#L16) · [第 53 条 · 义务](行为规范001.lean#L20) · [第 54 条 · 义务](行为规范001.lean#L24) |
| [玉溪市农村人居环境治理条例](原文/玉溪市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d) | 47 | [第 4 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 义务](行为规范001.lean#L35) · [第 22 条 · 禁止行为](条文补录001.lean#L41) · [第 28 条 · 分项义务](条文补录301.lean#L14) · [第 33 条 · 禁止行为](条文补录001.lean#L59) · [第 41 条 · 禁止行为](条文补录001.lean#L81) · [第 47 条 · 施行日](条文补录001.lean#L102) |
| [玉溪市城市更新条例](原文/玉溪市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L33) · [第 40 条 · 施行日](条文补录001.lean#L115) |
| [玉溪市城镇绿化条例](原文/玉溪市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb) | 34 | [第 10 条 · 条件义务](条文补录401.lean#L41) · [第 14 条 · 比例下限](条文补录101.lean#L51) · [第 15 条 · 比例下限](条文补录101.lean#L66) · [第 17 条 · 条件禁止](条文补录401.lean#L54) · [第 19 条 · 日数余量](条文补录001.lean#L128) · [第 24 条 · 工作日数余量](条文补录001.lean#L143) · [第 26 条 · 禁止](行为规范001.lean#L42) · [第 27 条 · 禁止行为](条文补录001.lean#L163) · [第 29 条 · 义务](行为规范001.lean#L46) · [第 31 条 · 罚款区间](条文补录001.lean#L184) · [第 32 条 · 罚款区间](数值规则.lean#L24) · [第 34 条 · 施行日](条文补录001.lean#L203) |
| [玉溪市文明行为促进条例](原文/玉溪市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L56) · [第 37 条 · 义务](行为规范001.lean#L53) · [第 38 条 · 施行日](条文补录001.lean#L216) |
| [玉溪市森林防火条例](原文/玉溪市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6) | 48 | [第 8 条 · 义务](行为规范001.lean#L67) · [第 10 条 · 分项义务](条文补录301.lean#L90) · [第 11 条 · 分项义务](条文补录301.lean#L113) · [第 17 条 · 义务](行为规范001.lean#L71) · [第 25 条 · 义务](行为规范001.lean#L75) · [第 28 条 · 禁止行为](条文补录001.lean#L258) · [第 29 条 · 分项义务](条文补录301.lean#L133) · [第 35 条 · 数量下限](条文补录101.lean#L85) · [第 43 条 · 罚款区间](条文补录001.lean#L277) · [第 44 条 · 罚款区间](数值规则.lean#L39) · [第 45 条 · 罚款区间](条文补录001.lean#L290) · [第 46 条 · 罚款区间](条文补录001.lean#L303) · [第 47 条 · 罚款区间](条文补录001.lean#L316) · [第 48 条 · 施行日](条文补录001.lean#L329) |
| [玉溪市泉域水资源保护条例](原文/玉溪市泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552) | 20 | [第 14 条 · 禁止行为](条文补录001.lean#L342) · [第 17 条 · 罚款区间](条文补录001.lean#L361) · [20](施行日期.lean#L1) |
| [玉溪市通海县历史文化名城保护条例](原文/玉溪市通海县历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5) | 29 | [第 4 条 · 义务](行为规范001.lean#L82) · [第 7 条 · 期限余量](数值规则.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 14 条 · 分项义务](条文补录301.lean#L154) · [第 20 条 · 义务](行为规范001.lean#L86) · [第 21 条 · 义务](行为规范001.lean#L90) · [第 25 条 · 义务](行为规范001.lean#L94) · [第 27 条 · 任一情形](条文补录001.lean#L374) · [第 29 条 · 施行日](条文补录001.lean#L389) |
| [玉溪市集中式饮用水水源地保护条例](原文/玉溪市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L172) · [第 16 条 · 禁止行为](条文补录001.lean#L402) · [第 17 条 · 禁止行为](条文补录001.lean#L418) · [第 18 条 · 禁止行为](条文补录001.lean#L437) · [第 19 条 · 禁止行为](条文补录001.lean#L453) · [第 25 条 · 条件义务](条文补录401.lean#L80) · [第 28 条 · 并列义务](条文补录401.lean#L93) · [第 30 条 · 罚款区间](数值规则.lean#L67) |
| [玉溪市革命遗址保护条例](原文/玉溪市革命遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89) | 45 | [第 21 条 · 禁止行为](条文补录001.lean#L471) · [第 24 条 · 条件义务](条文补录401.lean#L106) · [第 27 条 · 分项义务](条文补录301.lean#L189) · [第 31 条 · 工作日数余量](条文补录001.lean#L496) · [第 40 条 · 罚款区间](数值规则.lean#L82) · [第 41 条 · 罚款区间](条文补录001.lean#L509) · [第 42 条 · 任一情形](条文补录001.lean#L526) |
