# 三明市地方性法规

[返回福建省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 13 件合计 **455 条**，2 件条数待核。已开始 13 件，含 47 条规则和 6 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [三明市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd)

按索引 2024-10-02 公布版本，2024-10-02 施行。

> 第四十一条　列入常务委员会会议议程的法规案，应当将法规草案在三明人大网站或者《三明日报》等媒体上公布，向社会公开征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 41 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](三明市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [三明市农村消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86)

索引公布日 2026-04-02。

> 第十九条　本规定自2026年7月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [三明市人民代表大会及其常务委员会立法条例](原文/三明市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd) | 72 | [41](三明市人民代表大会及其常务委员会立法条例.lean#L13) · [第 54 条 · 日数余量](条文补录001.lean#L180) · [第 62 条 · 日数余量](条文补录001.lean#L194) |
| [三明市万寿岩遗址保护条例](原文/三明市万寿岩遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263) | 26 | [第 9 条 · 禁止行为](条文补录001.lean#L14) · [第 22 条 · 罚款区间](条文补录001.lean#L35) · [第 23 条 · 罚款区间](数值规则.lean#L11) · [第 26 条 · 施行日](条文补录001.lean#L52) |
| [三明市三元区环城山体保护条例](原文/三明市三元区环城山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375) | 33 | [第 11 条 · 任一情形](条文补录001.lean#L65) · [第 28 条 · 罚款区间](数值规则.lean#L24) · [第 30 条 · 罚款区间](条文补录001.lean#L82) · [第 31 条 · 罚款区间](条文补录001.lean#L97) · [第 32 条 · 任一情形](条文补录001.lean#L110) |
| [三明市东牙溪和薯沙溪水库饮用水水源保护条例](原文/三明市东牙溪和薯沙溪水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324) | 40 | [第 15 条 · 禁止行为](条文补录001.lean#L128) · [第 37 条 · 罚款区间](数值规则.lean#L37) · [第 38 条 · 罚款区间](条文补录001.lean#L149) · [第 39 条 · 任一情形](条文补录001.lean#L162) |
| [三明市公共文明行为促进条例](原文/三明市公共文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L52) |
| [三明市农村消防安全管理规定](原文/三明市农村消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86) | 19 | [第 15 条 · 禁止行为](条文补录001.lean#L207) · [第 17 条 · 罚款区间](条文补录001.lean#L224) · [第 18 条 · 罚款区间](条文补录001.lean#L237) · [19](施行日期.lean#L1) |
| [三明市城市养犬管理条例](原文/三明市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5) | 31 | [第 10 条 · 日数余量](条文补录001.lean#L250) · [第 11 条 · 日数余量](条文补录001.lean#L265) · [第 12 条 · 日数余量](条文补录001.lean#L284) · [第 13 条 · 日数余量](条文补录001.lean#L302) · [第 14 条 · 期限余量](数值规则.lean#L66) · [第 15 条 · 禁止行为](条文补录001.lean#L315) · [第 29 条 · 罚款区间](条文补录001.lean#L334) · [第 31 条 · 施行日](条文补录001.lean#L358) |
| [三明市城市园林绿化管理条例](原文/三明市城市园林绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f) | 37 | [第 23 条 · 禁止行为](条文补录001.lean#L371) · [第 26 条 · 日数余量](条文补录001.lean#L393) · [第 30 条 · 日数余量](条文补录001.lean#L406) · [第 34 条 · 罚款区间](条文补录001.lean#L420) · [第 35 条 · 罚款区间](数值规则.lean#L80) |
| [三明市城市市容和环境卫生管理条例](原文/三明市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc) | 47 | [第 29 条 · 禁止行为](条文补录001.lean#L433) · [第 42 条 · 罚款区间](条文补录001.lean#L450) · [第 43 条 · 罚款区间](数值规则.lean#L93) |
| [三明市城市扬尘污染防治条例](原文/三明市城市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24) | 33 | [第 26 条 · 罚款区间](条文补录001.lean#L469) · [第 27 条 · 罚款区间](条文补录001.lean#L483) · [第 28 条 · 罚款区间](条文补录001.lean#L496) · [第 29 条 · 罚款区间](条文补录001.lean#L510) · [第 30 条 · 罚款区间](数值规则.lean#L110) · [第 31 条 · 任一情形](条文补录001.lean#L523) |
| [三明市杂交水稻种子生产管理规定](原文/三明市杂交水稻种子生产管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e) | 14 | [第 13 条 · 罚款区间](数值规则.lean#L123) · [第 14 条 · 施行日](条文补录001.lean#L540) |
| [三明市泰宁历史文化名城保护条例](原文/三明市泰宁历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e) | 43 | [第 17 条 · 禁止行为](条文补录001.lean#L553) · [第 28 条 · 工作日数余量](条文补录001.lean#L572) · [第 38 条 · 罚款区间](条文补录001.lean#L586) · [第 39 条 · 罚款区间](条文补录001.lean#L599) · [第 40 条 · 罚款区间](数值规则.lean#L138) · [第 43 条 · 施行日](条文补录001.lean#L612) |
| [三明市海绵城市规划建设管理条例](原文/三明市海绵城市规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L151) · [第 28 条 · 施行日](条文补录001.lean#L625) |
| [三明市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/三明市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8766a13530) | 待核 | — |
| [三明市防汛避险人员转移规定](原文/三明市防汛避险人员转移规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b454d63099f) | 待核 | — |
