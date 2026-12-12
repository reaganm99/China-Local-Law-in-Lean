# 威海市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **23 件**。其中 23 件合计 **1,033 条**，0 件条数待核。已开始 20 件，含 55 条规则和 12 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [威海市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077)

按索引 2024-11-25 公布版本，2024-11-25 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](威海市制定地方性法规条例.lean#L13)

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

### [威海市传统村落保护传承利用条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4)

索引公布日 2026-09-24。

> 第四十三条　本条例自2026年11月1日起施行。

[第 43 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [威海市制定地方性法规条例](原文/威海市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077) | 78 | [39](威海市制定地方性法规条例.lean#L13) |
| [威海市传统村落保护传承利用条例](原文/威海市传统村落保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4) | 43 | [第 14 条 · 日数余量](条文补录001.lean#L14) · [第 17 条 · 日数余量](条文补录001.lean#L29) · [第 23 条 · 禁止行为](条文补录001.lean#L42) · [第 42 条 · 罚款区间](条文补录001.lean#L61) · [43](施行日期.lean#L1) |
| [威海市停车管理和服务条例](原文/威海市停车管理和服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd) | 45 | [第 21 条 · 期限余量](数值规则.lean#L11) · [第 37 条 · 罚款区间](条文补录001.lean#L74) · [第 38 条 · 罚款区间](条文补录001.lean#L87) · [第 39 条 · 罚款区间](条文补录001.lean#L100) · [第 40 条 · 罚款区间](条文补录001.lean#L114) · [第 41 条 · 罚款区间](条文补录001.lean#L129) · [第 45 条 · 施行日](条文补录001.lean#L142) |
| [威海市刘公岛保护条例](原文/威海市刘公岛保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3) | 44 | [第 27 条 · 禁止行为](条文补录001.lean#L155) · [第 39 条 · 罚款区间](数值规则.lean#L36) |
| [威海市危险废物管理办法](原文/威海市危险废物管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed) | 32 | [第 12 条 · 罚款区间](数值规则.lean#L49) |
| [威海市城乡供水安全条例](原文/威海市城乡供水安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153) | 45 | [第 26 条 · 禁止行为](条文补录001.lean#L177) · [第 38 条 · 禁止行为](条文补录001.lean#L197) · [第 42 条 · 罚款区间](数值规则.lean#L64) · [第 45 条 · 施行日](条文补录001.lean#L216) |
| [威海市城市风貌保护条例](原文/威海市城市风貌保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5) | 53 | [第 14 条 · 日数余量](条文补录001.lean#L229) · [第 15 条 · 期限余量](数值规则.lean#L78) |
| [威海市客运出租汽车管理若干规定](原文/威海市客运出租汽车管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fca79ed3435e) | 9 | [第 6 条 · 罚款区间](数值规则.lean#L92) |
| [威海市居民养老服务保障条例](原文/威海市居民养老服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a) | 64 | [第 59 条 · 罚款区间](数值规则.lean#L107) |
| [威海市山体保护条例](原文/威海市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea) | 33 | [第 21 条 · 禁止行为](条文补录001.lean#L243) · [第 30 条 · 罚款区间](条文补录001.lean#L263) · [第 31 条 · 罚款区间](数值规则.lean#L120) · [第 33 条 · 施行日](条文补录001.lean#L276) |
| [威海市文明行为促进条例](原文/威海市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed) | 60 | [第 11 条 · 罚款区间](数值规则.lean#L133) · [第 60 条 · 施行日](条文补录001.lean#L289) |
| [威海市文登西洋参保护和发展条例](原文/威海市文登西洋参保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486) | 42 | [第 41 条 · 罚款区间](数值规则.lean#L159) · [第 42 条 · 施行日](条文补录001.lean#L302) |
| [威海市森林防火规定](原文/威海市森林防火规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b) | 32 | [第 26 条 · 罚款区间](条文补录001.lean#L315) · [第 27 条 · 罚款区间](条文补录001.lean#L328) · [第 28 条 · 罚款区间](数值规则.lean#L172) · [第 32 条 · 施行日](条文补录001.lean#L341) |
| [威海市气瓶安全管理条例](原文/威海市气瓶安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3) | 41 | [第 13 条 · 任一情形](条文补录001.lean#L354) · [第 27 条 · 禁止行为](条文补录001.lean#L377) · [第 38 条 · 罚款区间](数值规则.lean#L185) · [第 41 条 · 施行日](条文补录001.lean#L396) |
| [威海市海上交通安全条例](原文/威海市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0) | 62 | [第 17 条 · 任一情形](条文补录001.lean#L409) · [第 18 条 · 任一情形](条文补录001.lean#L428) · [第 20 条 · 全部条件](条文补录001.lean#L448) · [第 44 条 · 任一情形](条文补录001.lean#L466) · [第 50 条 · 罚款区间](条文补录001.lean#L485) · [第 51 条 · 罚款区间](条文补录001.lean#L498) · [第 52 条 · 罚款区间](条文补录001.lean#L511) · [第 54 条 · 罚款区间](条文补录001.lean#L524) · [第 57 条 · 罚款区间](数值规则.lean#L198) · [第 58 条 · 罚款区间](条文补录001.lean#L539) |
| [威海市海岸带保护条例](原文/威海市海岸带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce) | 42 | [第 24 条 · 禁止行为](条文补录001.lean#L552) · [第 39 条 · 罚款区间](数值规则.lean#L211) · [第 40 条 · 罚款区间](条文补录001.lean#L571) |
| [威海市海洋牧场管理条例](原文/威海市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b) | 32 | [第 27 条 · 罚款区间](条文补录001.lean#L584) · [第 28 条 · 罚款区间](数值规则.lean#L224) · [第 29 条 · 罚款区间](条文补录001.lean#L597) · [第 30 条 · 罚款区间](条文补录001.lean#L610) · [第 32 条 · 施行日](条文补录001.lean#L623) |
| [威海市温泉资源保护条例](原文/威海市温泉资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3) | 31 | [第 31 条 · 施行日](条文补录001.lean#L636) |
| [威海市精致城市建设条例](原文/威海市精致城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb) | 87 | [第 80 条 · 罚款区间](数值规则.lean#L237) · [第 83 条 · 罚款区间](条文补录001.lean#L649) · [第 84 条 · 罚款区间](条文补录001.lean#L663) · [第 85 条 · 罚款区间](条文补录001.lean#L677) · [第 87 条 · 施行日](条文补录001.lean#L692) |
| [威海市节约用水条例](原文/威海市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce) | 49 | [第 13 条 · 任一情形](条文补录001.lean#L705) · [第 48 条 · 罚款区间](数值规则.lean#L250) · [第 49 条 · 施行日](条文补录001.lean#L721) |
| [威海市城市国际化促进条例](原文/威海市城市国际化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175) | 52 | — |
| [威海市生活垃圾资源化利用规定](原文/威海市生活垃圾资源化利用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d) | 21 | — |
| [威海市饮用水水源地保护条例](原文/威海市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7) | 36 | — |
