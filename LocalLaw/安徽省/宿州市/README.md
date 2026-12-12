# 宿州市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 17 件合计 **520 条**，1 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [宿州市非物质文化遗产保护规定](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b)

国家库镜像公布日 2021-10-20，施行日 2021-12-01。

> 第六条　代表性项目保护单位、代表性传承人依照法律、法规规定享有权利、履行保护职责或者义务；未按照规定履行保护职责或者义务的，由文化和旅游部门责令改正，对拒不改正的依法取消其资格，并重新认定该项目保护单位、代表性传承人。
> 市、县（区）人民政府文化和旅游部门应当定期对代表性项目保护单位和代表性传承人履行保护职责或者义务情况进行评估，并向社会公开评估结果。
> 市级代表性传承人传承情况经评估合格的，由市人民政府每年给予不低于三千元的传习补助；县级代表性传承人传承情况经评估合格的，由县（区）人民政府每年给予不低于二千元的传习补助。传习补助的具体标准由市、县（区）人民政府确定，并适时调整。

[第 6 条 · 传习补助下限 · 查看 Lean 形式化](宿州市非物质文化遗产保护规定.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 未评估合格时本项不返回法定下限。具体补助标准另定。 -/
def minimum (qualified municipal : Bool) : Option Nat :=
  if qualified then some (if municipal then 3000 else 2000) else none

def reaches (municipal : Bool) (yuan : Nat) : Prop :=
  ∃ n, minimum true municipal = some n ∧ n ≤ yuan

theorem level_difference (yuan : Nat) :
    (reaches false yuan ∧ ¬ reaches true yuan) ↔ 2000 ≤ yuan ∧ yuan ≤ 2999 := by
  simp [reaches, minimum]
  omega

example : minimum false true = none := by decide
example : minimum true false = some 2000 := by decide
example : minimum true true = some 3000 := by decide
```

</details>

### [宿州市符离集烧鸡保护与发展条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32)

索引公布日 2026-01-09。

> 第十九条　本条例自2026年3月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [宿州市非物质文化遗产保护规定](原文/宿州市非物质文化遗产保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b) | 17 | [6](宿州市非物质文化遗产保护规定.lean#L12) |
| [宿州市人民代表大会及其常务委员会立法程序规定](原文/宿州市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38) | 32 | [第 24 条 · 期限余量](数值规则.lean#L11) |
| [宿州市公共场所控制吸烟条例](原文/宿州市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e) | 12 | [第 10 条 · 罚款区间](数值规则.lean#L24) |
| [宿州市公园条例](原文/宿州市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f) | 45 | [第 34 条 · 期限余量](数值规则.lean#L39) |
| [宿州市农村垃圾治理条例](原文/宿州市农村垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389) | 38 | [第 34 条 · 罚款区间](数值规则.lean#L52) |
| [宿州市城镇绿化条例](原文/宿州市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49) | 41 | [第 25 条 · 期限余量](数值规则.lean#L65) |
| [宿州市市容治理条例](原文/宿州市市容治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857) | 44 | [第 35 条 · 罚款区间](数值规则.lean#L83) |
| [宿州市符离集烧鸡保护与发展条例](原文/宿州市符离集烧鸡保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32) | 19 | [19](施行日期.lean#L1) |
| [宿州市采石场修复条例](原文/宿州市采石场修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae) | 24 | [第 19 条 · 罚款区间](数值规则.lean#L96) |
| [宿州市饮用水水源地保护条例](原文/宿州市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e) | 44 | [第 39 条 · 罚款区间](数值规则.lean#L112) |
| [宿州市高标准农田建设和保护促进条例](原文/宿州市高标准农田建设和保护促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c) | 21 | [第 19 条 · 罚款区间](数值规则.lean#L125) |
| [宿州市优化营商环境条例](原文/宿州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c) | 23 | — |
| [宿州市制止餐饮浪费行为条例](原文/宿州市制止餐饮浪费行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53) | 30 | — |
| [宿州市夹沟香稻米保护条例](原文/宿州市夹沟香稻米保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2) | 18 | — |
| [宿州市文明行为促进条例](原文/宿州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51) | 44 | — |
| [宿州市淮海战役红色资源保护条例](原文/宿州市淮海战役红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7) | 45 | — |
| [宿州市生活垃圾分类管理办法](原文/宿州市生活垃圾分类管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c78ed5b61066) | 待核 | — |
| [宿州市砀山酥梨产业发展条例](原文/宿州市砀山酥梨产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6) | 23 | — |
