# 运城市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 16 件合计 **546 条**，1 件条数待核。已开始 16 件，含 41 条规则和 12 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [运城市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494)

按索引 2025-04-01 公布版本，2025-04-01 施行。

> 第五十条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在新闻媒体上公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。

[第 50 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](运城市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [运城市蒲津渡与蒲州故城遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba)

索引公布日 2026-04-17。

> 第三十四条　本条例自2026年5月1日起施行。

[第 34 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [运城市人民代表大会及其常务委员会立法条例](原文/运城市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494) | 76 | [50](运城市人民代表大会及其常务委员会立法条例.lean#L13) · [第 63 条 · 日数余量](条文补录001.lean#L14) · [第 67 条 · 任一情形](条文补录001.lean#L27) |
| [运城市伍姓湖保护条例](原文/运城市伍姓湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef) | 32 | [第 32 条 · 施行日](条文补录001.lean#L42) |
| [运城市关圣文化建筑群保护条例](原文/运城市关圣文化建筑群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c) | 21 | [第 12 条 · 禁止行为](条文补录001.lean#L55) · [第 14 条 · 罚款区间](条文补录001.lean#L73) · [第 15 条 · 罚款区间](数值规则.lean#L11) |
| [运城市农村环境卫生管理办法](原文/运城市农村环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef) | 36 | [第 34 条 · 罚款区间](数值规则.lean#L24) |
| [运城市古堆泉水资源保护条例](原文/运城市古堆泉水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75) | 19 | [第 19 条 · 施行日](条文补录001.lean#L86) |
| [运城市国家湿地公园保护条例](原文/运城市国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1) | 22 | [第 13 条 · 禁止行为](条文补录001.lean#L99) · [第 22 条 · 施行日](条文补录001.lean#L120) |
| [运城市城市建筑垃圾管理条例](原文/运城市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e) | 32 | [第 7 条 · 日数余量](条文补录001.lean#L133) · [第 29 条 · 罚款区间](数值规则.lean#L37) · [第 32 条 · 施行日](条文补录001.lean#L148) |
| [运城市大气污染防治条例](原文/运城市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2) | 34 | [第 24 条 · 罚款区间](条文补录001.lean#L161) · [第 25 条 · 罚款区间](条文补录001.lean#L177) · [第 26 条 · 罚款区间](条文补录001.lean#L190) · [第 27 条 · 罚款区间](条文补录001.lean#L203) · [第 28 条 · 罚款区间](条文补录001.lean#L218) · [第 31 条 · 罚款区间](数值规则.lean#L53) · [第 32 条 · 罚款区间](条文补录001.lean#L236) · [第 34 条 · 施行日](条文补录001.lean#L249) |
| [运城市居民住宅区消防安全管理条例](原文/运城市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L66) · [第 28 条 · 施行日](条文补录001.lean#L262) |
| [运城市文明行为促进条例](原文/运城市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31) | 28 | [第 28 条 · 施行日](条文补录001.lean#L275) |
| [运城市机动车停车场管理条例](原文/运城市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22) | 26 | [第 15 条 · 期限余量](数值规则.lean#L83) · [第 23 条 · 罚款区间](条文补录001.lean#L288) · [第 24 条 · 罚款区间](条文补录001.lean#L301) · [第 26 条 · 施行日](条文补录001.lean#L314) |
| [运城市涑水河流域生态修复与保护条例](原文/运城市涑水河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10) | 39 | [第 34 条 · 罚款区间](条文补录001.lean#L327) · [第 35 条 · 罚款区间](条文补录001.lean#L340) · [第 36 条 · 罚款区间](数值规则.lean#L101) · [第 37 条 · 罚款区间](条文补录001.lean#L353) · [第 39 条 · 施行日](条文补录001.lean#L366) |
| [运城市电动自行车管理条例](原文/运城市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604) | 40 | [第 12 条 · 期限余量](数值规则.lean#L114) · [第 13 条 · 日数余量](条文补录001.lean#L379) · [第 14 条 · 日数余量](条文补录001.lean#L397) · [第 28 条 · 禁止行为](条文补录001.lean#L411) · [第 40 条 · 施行日](条文补录001.lean#L431) |
| [运城市电梯安全管理条例](原文/运城市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8) | 53 | [第 20 条 · 期限余量](数值规则.lean#L128) · [第 23 条 · 日数余量](条文补录001.lean#L444) · [第 31 条 · 任一情形](条文补录001.lean#L458) · [第 32 条 · 日数余量](条文补录001.lean#L475) · [第 46 条 · 罚款区间](条文补录001.lean#L489) · [第 47 条 · 罚款区间](条文补录001.lean#L506) · [第 48 条 · 罚款区间](条文补录001.lean#L519) · [第 49 条 · 罚款区间](条文补录001.lean#L532) · [第 50 条 · 罚款区间](条文补录001.lean#L548) |
| [运城市盐湖保护条例](原文/运城市盐湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26) | 26 | [第 12 条 · 禁止行为](条文补录001.lean#L561) · [第 24 条 · 罚款区间](数值规则.lean#L143) · [第 26 条 · 施行日](条文补录001.lean#L582) |
| [运城市蒲津渡与蒲州故城遗址保护条例](原文/运城市蒲津渡与蒲州故城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba) | 34 | [第 16 条 · 日数余量](条文补录001.lean#L595) · [34](施行日期.lean#L1) |
| [运城市养犬管理规定](原文/运城市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bfb51956e4) | 待核 | — |
