# 广安市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **491 条**，0 件条数待核。已开始 11 件，含 31 条规则和 4 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [广安市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307)

按索引 2025-04-09 公布版本，2025-05-01 施行。

> 第四十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 常务委员会法制工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表和市人民政府、市监察委员会、市中级人民法院、市人民检察院、各县（市、区）人民代表大会常务委员会、有关部门、组织、基层立法联系点、专家等征求意见。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](广安市人民代表大会及其常务委员会立法条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [广安市城乡污水处理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c)

索引公布日 2025-10-10。

> 第四十六条　本条例自2026年1月1日起施行。

[第 46 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [广安市人民代表大会及其常务委员会立法条例](原文/广安市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307) | 70 | [第 23 条 · 任一情形](条文补录001.lean#L14) · [44](广安市人民代表大会及其常务委员会立法条例.lean#L13) · [第 51 条 · 日数余量](条文补录001.lean#L31) · [第 54 条 · 日数余量](条文补录001.lean#L45) |
| [广安市公共餐具饮具消毒管理条例](原文/广安市公共餐具饮具消毒管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385) | 38 | [第 24 条 · 期限余量](数值规则.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L58) · [第 32 条 · 罚款区间](条文补录001.lean#L81) · [第 33 条 · 罚款区间](条文补录001.lean#L104) · [第 38 条 · 施行日](条文补录001.lean#L117) |
| [广安市城乡污水处理条例](原文/广安市城乡污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c) | 46 | [第 21 条 · 日数余量](条文补录001.lean#L130) · [第 38 条 · 任一情形](条文补录001.lean#L143) · [第 39 条 · 罚款区间](条文补录001.lean#L164) · [第 40 条 · 罚款区间](条文补录001.lean#L177) · [第 41 条 · 罚款区间](条文补录001.lean#L190) · [第 43 条 · 罚款区间](条文补录001.lean#L203) · [第 44 条 · 罚款区间](条文补录001.lean#L216) · [46](施行日期.lean#L1) |
| [广安市城市公共汽车客运安全规定](原文/广安市城市公共汽车客运安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7988f1c82422) | 10 | [第 7 条 · 罚款区间](数值规则.lean#L26) |
| [广安市城市绿化条例](原文/广安市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a) | 51 | [第 33 条 · 期限余量](数值规则.lean#L47) · [第 40 条 · 禁止行为](条文补录001.lean#L229) |
| [广安市市容环境卫生条例](原文/广安市市容环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5) | 42 | [第 15 条 · 禁止行为](条文补录001.lean#L249) · [第 26 条 · 禁止行为](条文补录001.lean#L268) · [第 35 条 · 罚款区间](条文补录001.lean#L292) · [第 36 条 · 罚款区间](数值规则.lean#L68) |
| [广安市海绵城市建设管理条例](原文/广安市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L88) · [第 32 条 · 施行日](条文补录001.lean#L317) |
| [广安市红色资源保护传承条例](原文/广安市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79) | 34 | [第 34 条 · 施行日](条文补录001.lean#L330) |
| [广安市西溪河岸线保护条例](原文/广安市西溪河岸线保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088) | 33 | [第 14 条 · 禁止行为](条文补录001.lean#L343) · [第 21 条 · 日数余量](条文补录001.lean#L366) · [第 30 条 · 罚款区间](条文补录001.lean#L379) · [第 31 条 · 罚款区间](数值规则.lean#L102) |
| [广安市集中式饮用水安全管理条例](原文/广安市集中式饮用水安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273) | 39 | [第 15 条 · 期限余量](数值规则.lean#L115) |
| [邓小平故里历史文化遗存保护条例](原文/邓小平故里历史文化遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4) | 54 | [第 29 条 · 禁止行为](条文补录001.lean#L394) · [第 48 条 · 罚款区间](条文补录001.lean#L419) · [第 50 条 · 罚款区间](数值规则.lean#L130) |
| [广安市文明行为促进条例](原文/广安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919) | 42 | — |
