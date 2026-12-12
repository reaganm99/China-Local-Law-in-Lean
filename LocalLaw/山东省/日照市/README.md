# 日照市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **854 条**，0 件条数待核。已开始 18 件，含 55 条规则和 12 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [日照市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727)

按索引 2017-03-29 公布版本，2017-03-29 施行。

> 第三十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 33 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](日照市制定地方性法规条例.lean#L13)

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

### [日照市海上交通安全条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd)

索引公布日 2026-01-27。

> 第四十九条　本条例自2026年5月1日起施行。

[第 49 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [日照市制定地方性法规条例](原文/日照市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727) | 60 | [33](日照市制定地方性法规条例.lean#L13) · [第 55 条 · 日数余量](条文补录001.lean#L114) |
| [日照市12345政务服务便民热线条例](原文/日照市12345政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610) | 44 | [第 30 条 · 任一情形](条文补录001.lean#L14) · [第 44 条 · 施行日](条文补录001.lean#L32) |
| [日照市全域旅游促进条例](原文/日照市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05) | 55 | [第 49 条 · 禁止行为](条文补录001.lean#L45) · [第 53 条 · 罚款区间](数值规则.lean#L11) · [第 55 条 · 施行日](条文补录001.lean#L62) |
| [日照市全民健身促进条例](原文/日照市全民健身促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775) | 38 | [第 36 条 · 罚款区间](数值规则.lean#L24) · [第 38 条 · 施行日](条文补录001.lean#L75) |
| [日照市公园条例](原文/日照市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718) | 49 | [第 45 条 · 罚款区间](数值规则.lean#L37) · [第 49 条 · 施行日](条文补录001.lean#L88) |
| [日照市养老服务条例](原文/日照市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b) | 42 | [第 40 条 · 罚款区间](数值规则.lean#L50) · [第 42 条 · 施行日](条文补录001.lean#L101) |
| [日照市大气污染防治条例](原文/日照市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea) | 48 | [第 44 条 · 罚款区间](数值规则.lean#L63) · [第 45 条 · 罚款区间](条文补录001.lean#L129) · [第 46 条 · 罚款区间](条文补录001.lean#L142) |
| [日照市文明行为促进条例](原文/日照市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc) | 36 | [第 29 条 · 任一情形](条文补录001.lean#L159) · [第 32 条 · 罚款区间](数值规则.lean#L76) · [第 34 条 · 罚款区间](条文补录001.lean#L175) · [第 36 条 · 施行日](条文补录001.lean#L189) |
| [日照市文物保护条例](原文/日照市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c) | 42 | [第 25 条 · 工作日数余量](条文补录001.lean#L202) · [第 26 条 · 日数余量](条文补录001.lean#L217) · [第 37 条 · 期限余量](数值规则.lean#L89) · [第 42 条 · 施行日](条文补录001.lean#L235) |
| [日照市日照绿茶保护管理条例](原文/日照市日照绿茶保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57) | 41 | [第 16 条 · 禁止行为](条文补录001.lean#L248) · [第 38 条 · 罚款区间](数值规则.lean#L102) · [第 41 条 · 施行日](条文补录001.lean#L266) |
| [日照市机动车停车条例](原文/日照市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd) | 49 | [第 30 条 · 期限余量](数值规则.lean#L115) · [第 45 条 · 罚款区间](条文补录001.lean#L279) · [第 49 条 · 施行日](条文补录001.lean#L292) |
| [日照市海上交通安全条例](原文/日照市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd) | 49 | [第 22 条 · 全部条件](条文补录001.lean#L305) · [第 35 条 · 禁止行为](条文补录001.lean#L324) · [49](施行日期.lean#L1) |
| [日照市海岸带保护与利用管理条例](原文/日照市海岸带保护与利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911) | 56 | [第 24 条 · 禁止行为](条文补录001.lean#L345) · [第 52 条 · 罚款区间](条文补录001.lean#L364) · [第 53 条 · 罚款区间](数值规则.lean#L140) |
| [日照市海洋牧场管理条例](原文/日照市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62) | 39 | [第 34 条 · 罚款区间](条文补录001.lean#L377) · [第 35 条 · 罚款区间](数值规则.lean#L153) · [第 39 条 · 施行日](条文补录001.lean#L391) |
| [日照市物业管理条例](原文/日照市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c) | 81 | [第 10 条 · 日数余量](条文补录001.lean#L404) · [第 19 条 · 日数余量](条文补录001.lean#L425) · [第 24 条 · 日数余量](条文补录001.lean#L443) · [第 28 条 · 日数余量](条文补录001.lean#L460) · [第 33 条 · 期限余量](数值规则.lean#L166) · [第 34 条 · 日数余量](条文补录001.lean#L475) · [第 36 条 · 任一情形](条文补录001.lean#L489) · [第 38 条 · 日数余量](条文补录001.lean#L508) · [第 39 条 · 任一情形](条文补录001.lean#L523) · [第 41 条 · 日数余量](条文补录001.lean#L540) · [第 42 条 · 日数余量](条文补录001.lean#L554) · [第 44 条 · 日数余量](条文补录001.lean#L568) · [第 46 条 · 日数余量](条文补录001.lean#L592) · [第 52 条 · 日数余量](条文补录001.lean#L615) · [第 77 条 · 罚款区间](条文补录001.lean#L630) · [第 78 条 · 任一情形](条文补录001.lean#L643) · [第 79 条 · 罚款区间](条文补录001.lean#L658) · [第 81 条 · 施行日](条文补录001.lean#L671) |
| [日照市生活垃圾分类管理条例](原文/日照市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a) | 45 | [第 41 条 · 罚款区间](条文补录001.lean#L684) · [第 42 条 · 罚款区间](条文补录001.lean#L697) · [第 43 条 · 罚款区间](数值规则.lean#L180) |
| [日照市阳光海岸生态保护条例](原文/日照市阳光海岸生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154) | 42 | [第 36 条 · 罚款区间](条文补录001.lean#L712) · [第 38 条 · 罚款区间](条文补录001.lean#L725) · [第 39 条 · 罚款区间](数值规则.lean#L193) |
| [日照市饮用水水源地保护条例](原文/日照市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f) | 38 | [第 33 条 · 罚款区间](数值规则.lean#L206) · [第 34 条 · 罚款区间](条文补录001.lean#L738) · [第 35 条 · 罚款区间](条文补录001.lean#L751) · [第 36 条 · 罚款区间](条文补录001.lean#L764) |
