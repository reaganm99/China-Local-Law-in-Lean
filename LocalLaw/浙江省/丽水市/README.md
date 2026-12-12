# 丽水市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **602 条**，0 件条数待核。已开始 15 件，含 15 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [丽水市电梯安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14)

2025年11月28日市人大常委会通过，12月23日省人大常委会批准，2026年5月1日起施行。

> 第二条　本市行政区域内电梯的选型配置、安装、改造、修理、使用、维护保养、检验、检测、应急处置及其监督管理等活动，适用本规定。
> 本规定所称电梯，包括乘客电梯、载货电梯、自动扶梯、自动人行道等，具体范围按照国务院批准的特种设备目录确定。
> 非公共场所安装且仅供单一家庭使用的电梯可以参照本规定自行管理；改作公共使用的，适用本规定。

[第 2 条 · 第三款 · 查看 Lean 形式化](丽水市电梯安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条第三款。已确认属于本市、本规定所指电梯。前两项布尔值描述原状，
converted 表示已经改作公共使用。仅判断本款列举的自行管理选择，不判断其他豁免。
原文对照 https://www.ehs.cn/law/134055.html -/
inductive Treatment where
  | selfManagedOption
  | ordinary
  deriving DecidableEq

def treatment (nonPublic oneFamily converted : Bool) : Treatment :=
  if converted then .ordinary
  else if nonPublic && oneFamily then .selfManagedOption
  else .ordinary

theorem conversionEndsOption (nonPublic oneFamily : Bool) :
    (treatment nonPublic oneFamily false = .selfManagedOption ∧
      treatment nonPublic oneFamily true = .ordinary) ↔
    nonPublic = true ∧ oneFamily = true := by
  cases nonPublic <;> cases oneFamily <;> decide

example : treatment true true true = .ordinary := rfl
example : treatment true true false = .selfManagedOption := rfl
```

</details>

> 第三十二条　本规定自2026年5月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [丽水市电梯安全管理规定](原文/丽水市电梯安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14) | 32 | [2](丽水市电梯安全管理规定.lean#L11) · [32](施行日期.lean#L1) |
| [丽水市传统村落保护条例](原文/丽水市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4) | 40 | [第 11 条 · 期限余量](数值规则.lean#L11) |
| [丽水市制定地方性法规条例](原文/丽水市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97) | 65 | [第 48 条 · 期限余量](数值规则.lean#L28) |
| [丽水市南明湖保护管理条例](原文/丽水市南明湖保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L41) |
| [丽水市城市养犬管理规定](原文/丽水市城市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a) | 39 | [第 12 条 · 期限余量](数值规则.lean#L54) |
| [丽水市城市市容和环境卫生管理条例](原文/丽水市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609) | 38 | [第 35 条 · 期限余量](数值规则.lean#L69) |
| [丽水市大窑龙泉窑遗址保护条例](原文/丽水市大窑龙泉窑遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L83) |
| [丽水市居家养老服务条例](原文/丽水市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73) | 45 | [第 41 条 · 罚款区间](数值规则.lean#L97) |
| [丽水市扬尘污染防治规定](原文/丽水市扬尘污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0) | 22 | [第 21 条 · 罚款区间](数值规则.lean#L110) |
| [丽水市文明行为促进条例](原文/丽水市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f) | 36 | [第 30 条 · 罚款区间](数值规则.lean#L123) |
| [丽水市烟花爆竹经营燃放管理规定](原文/丽水市烟花爆竹经营燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e) | 20 | [第 18 条 · 罚款区间](数值规则.lean#L136) |
| [丽水市物业管理条例](原文/丽水市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85) | 61 | [第 27 条 · 期限余量](数值规则.lean#L149) |
| [丽水市青田稻鱼共生系统保护发展条例](原文/丽水市青田稻鱼共生系统保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb) | 34 | [第 32 条 · 罚款区间](数值规则.lean#L162) |
| [丽水市革命遗址保护条例](原文/丽水市革命遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f) | 38 | [第 37 条 · 罚款区间](数值规则.lean#L175) |
| [丽水市饮用水水源保护条例](原文/丽水市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L188) |
| [丽水市促进人才科技融合发展条例](原文/丽水市促进人才科技融合发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e) | 39 | — |
