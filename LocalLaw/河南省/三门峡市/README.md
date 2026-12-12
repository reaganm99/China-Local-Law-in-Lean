# 三门峡市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **430 条**，0 件条数待核。已开始 12 件，含 118 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [三门峡市古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197)

2025-12-25公布，自2026-03-01施行。

> 第九条　对古树按照下列标准实行分级保护：
> （一）树龄五百年以上的，实行一级保护；
> （二）树龄三百年以上不满五百年的，实行二级保护；
> （三）树龄一百年以上不满三百年的，实行三级保护。
> 对名木均实行一级保护，不受树龄限制。

[第 9 条 · 全条 · 查看 Lean 形式化](三门峡市古树名木保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive ProtectionLevel where
  | first
  | second
  | third
  deriving DecidableEq

-- 适用于已认定的名木，以及评定树龄等级的非名木树木。
-- excludedForestTree 表示属于第三条所排除的人工培育、以生产木材为主要目的的
-- 商品林中的树木；该排除条件仅用于判断古树，不用于判断名木。
def protectionLevel (age : Nat) (notable excludedForestTree : Bool) :
    Option ProtectionLevel :=
  if notable then some .first
  else if excludedForestTree then none
  else if 500 ≤ age then some .first
  else if 300 ≤ age then some .second
  else if 100 ≤ age then some .third
  else none

theorem notableTreeAlwaysFirstLevel (age : Nat) (excludedForestTree : Bool) :
    protectionLevel age true excludedForestTree = some .first := by
  simp [protectionLevel]

example : protectionLevel 99 false false = none := by decide
example : protectionLevel 100 false false = some .third := by decide
example : protectionLevel 299 false false = some .third := by decide
example : protectionLevel 300 false false = some .second := by decide
example : protectionLevel 499 false false = some .second := by decide
example : protectionLevel 500 false false = some .first := by decide
example : protectionLevel 500 false true = none := by decide
example : protectionLevel 25 true false = some .first := by decide
```

</details>

> 第二十九条　本条例自2026年3月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [三门峡市古树名木保护条例](原文/三门峡市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197) | 29 | [9](三门峡市古树名木保护条例.lean#L12) · [第 10 条 · 工作日数余量](条文补录001.lean#L73) · [第 12 条 · 普遍禁止](条文补录701.lean#L27) · [第 13 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 分句条件义务](条文补录601.lean#L40) · [第 16 条 · 条件义务](条文补录401.lean#L15) · [第 22 条 · 条件义务](条文补录401.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L19) · [第 26 条 · 罚款区间](条文补录001.lean#L87) · [29](施行日期.lean#L1) |
| [三门峡市仰韶文化遗址保护条例](原文/三门峡市仰韶文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5) | 32 | [第 11 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 14 条 · 阶段义务](条文补录501.lean#L15) · [第 17 条 · 分项禁止](条文补录301.lean#L14) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 28 条 · 罚款区间](数值规则.lean#L11) · [第 29 条 · 罚款区间](条文补录001.lean#L14) · [第 32 条 · 施行日](条文补录001.lean#L27) |
| [三门峡市传统村落保护条例](原文/三门峡市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L34) · [第 6 条 · 分项义务](条文补录301.lean#L53) · [第 9 条 · 阶段义务](条文补录501.lean#L28) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 14 条 · 普遍禁止](条文补录701.lean#L14) · [第 17 条 · 禁止行为](条文补录001.lean#L40) · [第 26 条 · 施行日](条文补录001.lean#L60) |
| [三门峡市城市环境卫生管理条例](原文/三门峡市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace) | 47 | [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 义务](行为规范001.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L30) · [第 16 条 · 义务](行为规范001.lean#L34) · [第 21 条 · 义务](行为规范001.lean#L38) · [第 22 条 · 义务与禁止](条文补录601.lean#L53) · [第 26 条 · 义务](行为规范001.lean#L42) · [第 28 条 · 条件义务](条文补录401.lean#L41) · [第 32 条 · 分项义务](条文补录301.lean#L75) · [第 33 条 · 义务](行为规范001.lean#L46) · [第 34 条 · 义务](行为规范001.lean#L50) · [第 36 条 · 禁止行为](条文补录001.lean#L100) · [第 40 条 · 罚款区间](条文补录001.lean#L124) · [第 41 条 · 罚款区间](条文补录001.lean#L142) · [第 42 条 · 罚款区间](条文补录001.lean#L157) · [第 43 条 · 罚款区间](条文补录001.lean#L172) · [第 44 条 · 罚款区间](数值规则.lean#L40) |
| [三门峡市大气污染防治条例](原文/三门峡市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5) | 50 | [第 4 条 · 义务](行为规范001.lean#L57) · [第 8 条 · 阶段义务](条文补录501.lean#L54) · [第 10 条 · 义务](行为规范001.lean#L61) · [第 11 条 · 条件禁止](条文补录401.lean#L54) · [第 16 条 · 义务](行为规范001.lean#L65) · [第 26 条 · 禁止](行为规范001.lean#L69) · [第 27 条 · 义务](行为规范001.lean#L73) · [第 30 条 · 义务](行为规范001.lean#L77) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 46 条 · 罚款区间](数值规则.lean#L53) · [第 47 条 · 罚款区间](条文补录001.lean#L187) |
| [三门峡市居家社区养老服务促进条例](原文/三门峡市居家社区养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc) | 39 | [第 9 条 · 条件义务](条文补录401.lean#L67) · [第 26 条 · 比例下限](条文补录101.lean#L13) · [第 27 条 · 分句条件义务](条文补录601.lean#L79) · [第 39 条 · 施行日](条文补录001.lean#L200) |
| [三门峡市山体保护条例](原文/三门峡市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b) | 35 | [第 9 条 · 并列义务](条文补录401.lean#L80) · [第 10 条 · 义务](行为规范001.lean#L84) · [第 12 条 · 禁止](行为规范001.lean#L88) · [第 13 条 · 义务](行为规范001.lean#L92) · [第 16 条 · 义务](行为规范001.lean#L96) · [第 17 条 · 普遍禁止](条文补录701.lean#L53) · [第 18 条 · 条件义务](条文补录401.lean#L93) · [第 20 条 · 义务](行为规范001.lean#L100) · [第 31 条 · 罚款区间](数值规则.lean#L66) · [第 32 条 · 罚款区间](条文补录001.lean#L213) · [第 35 条 · 施行日](条文补录001.lean#L226) |
| [三门峡市文明行为促进条例](原文/三门峡市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a) | 42 | [第 7 条 · 义务](行为规范001.lean#L107) · [第 19 条 · 义务](行为规范001.lean#L111) · [第 21 条 · 义务](行为规范001.lean#L115) · [第 29 条 · 义务](行为规范001.lean#L119) · [第 38 条 · 罚款区间](条文补录001.lean#L239) · [第 39 条 · 罚款区间](条文补录001.lean#L254) · [第 40 条 · 罚款区间](数值规则.lean#L79) |
| [三门峡市电梯安全管理条例](原文/三门峡市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b) | 29 | [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 义务](行为规范001.lean#L126) · [第 7 条 · 义务](行为规范001.lean#L130) · [第 9 条 · 义务](行为规范001.lean#L134) · [第 10 条 · 日数余量](条文补录001.lean#L269) · [第 13 条 · 数量下限](条文补录101.lean#L28) · [第 14 条 · 分项禁止](条文补录301.lean#L95) · [第 15 条 · 期限余量](数值规则.lean#L92) · [第 16 条 · 数量下限](条文补录101.lean#L48) · [第 17 条 · 分项义务](条文补录301.lean#L118) · [第 18 条 · 列举情形之一](条文补录301.lean#L137) · [第 23 条 · 义务](行为规范001.lean#L138) · [第 24 条 · 罚款区间](条文补录001.lean#L285) · [第 25 条 · 罚款区间](条文补录001.lean#L298) · [第 26 条 · 罚款区间](条文补录001.lean#L311) · [第 29 条 · 施行日](条文补录001.lean#L324) |
| [三门峡市白天鹅及其栖息地保护条例](原文/三门峡市白天鹅及其栖息地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b) | 39 | [第 5 条 · 义务](行为规范001.lean#L145) · [第 14 条 · 义务](行为规范001.lean#L149) · [第 16 条 · 禁止行为](条文补录001.lean#L337) · [第 17 条 · 禁止行为](条文补录001.lean#L358) · [第 18 条 · 分项禁止](条文补录301.lean#L157) · [第 19 条 · 义务](行为规范001.lean#L153) · [第 20 条 · 义务](行为规范001.lean#L157) · [第 21 条 · 义务](行为规范001.lean#L161) · [第 22 条 · 义务](行为规范001.lean#L165) · [第 24 条 · 义务](行为规范001.lean#L169) · [第 27 条 · 县级以上职责](条文补录701.lean#L79) · [第 28 条 · 县级以上职责](条文补录701.lean#L92) · [第 29 条 · 阶段义务](条文补录501.lean#L67) · [第 32 条 · 罚款区间](数值规则.lean#L105) · [第 33 条 · 罚款区间](条文补录001.lean#L377) · [第 34 条 · 罚款区间](条文补录001.lean#L395) · [第 35 条 · 罚款区间](条文补录001.lean#L413) |
| [三门峡市红色资源保护利用条例](原文/三门峡市红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f) | 32 | [第 12 条 · 数量下限](条文补录101.lean#L63) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 17 条 · 分项义务](条文补录301.lean#L181) · [第 28 条 · 义务](行为规范001.lean#L176) · [第 30 条 · 罚款区间](数值规则.lean#L118) · [第 32 条 · 施行日](条文补录001.lean#L431) |
| [河南小秦岭国家级自然保护区条例](原文/河南小秦岭国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c) | 30 | [第 5 条 · 义务](行为规范001.lean#L183) · [第 7 条 · 义务](行为规范001.lean#L187) · [第 9 条 · 义务](行为规范001.lean#L191) · [第 12 条 · 普遍禁止](条文补录701.lean#L105) · [第 18 条 · 条件义务](条文补录401.lean#L106) · [第 19 条 · 禁止](行为规范001.lean#L195) · [第 21 条 · 义务](行为规范001.lean#L199) · [第 22 条 · 罚款区间](数值规则.lean#L131) · [第 23 条 · 罚款区间](条文补录001.lean#L444) · [第 24 条 · 任一情形](条文补录001.lean#L457) · [第 26 条 · 罚款区间](条文补录001.lean#L473) |
