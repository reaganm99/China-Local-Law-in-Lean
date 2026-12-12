# 松原市地方性法规

[返回吉林省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 16 件合计 **620 条**，1 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [松原市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566)

按索引 2018-04-09 公布版本，2018-04-10 施行。

> 第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，并向社会通报征求意见情况，但是经主任会议决定不公布的除外。向社会征求意见的时间一般不少于三十日。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](松原市制定地方性法规条例.lean#L13)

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

### [松原市城市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297)

索引公布日 2025-12-10。

> 第三十条　本条例自2025年12月15日起施行。

[第 30 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251215 day

theorem boundary : ¬ started 20251214 ∧ started 20251215 := by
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
| [松原市制定地方性法规条例](原文/松原市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566) | 58 | [32](松原市制定地方性法规条例.lean#L13) |
| [松原市城区养犬管理条例](原文/松原市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9) | 45 | [第 15 条 · 期限余量](数值规则.lean#L11) |
| [松原市城市供热管理条例](原文/松原市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3) | 56 | [第 18 条 · 期限余量](数值规则.lean#L24) |
| [松原市城市公园广场管理条例](原文/松原市城市公园广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L40) |
| [松原市城市市容和环境卫生管理条例](原文/松原市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L53) |
| [松原市城市建筑垃圾管理条例](原文/松原市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297) | 30 | [30](施行日期.lean#L1) |
| [松原市城市绿化条例](原文/松原市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb) | 37 | [第 33 条 · 罚款区间](数值规则.lean#L66) |
| [松原市大气污染防治条例](原文/松原市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be) | 32 | [第 27 条 · 罚款区间](数值规则.lean#L79) |
| [松原市文明行为促进条例](原文/松原市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L92) |
| [松原市爱国卫生条例](原文/松原市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3) | 46 | [第 42 条 · 罚款区间](数值规则.lean#L110) |
| [松原市生活垃圾分类管理条例](原文/松原市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L123) |
| [松原市网络文明建设条例](原文/松原市网络文明建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c) | 15 | [第 12 条 · 罚款区间](数值规则.lean#L136) |
| [松原市饮用水水源保护条例](原文/松原市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037) | 46 | [第 42 条 · 罚款区间](数值规则.lean#L149) |
| [松原市人民代表大会常务委员会关于《松原市爱国卫生条例》第十八条的解释](原文/松原市人民代表大会常务委员会关于《松原市爱国卫生条例》第十八条的解释.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef45a89e32daa) | 待核 | — |
| [松原市农村人居环境治理条例](原文/松原市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7) | 50 | — |
| [松原市农村道路交通安全治理条例](原文/松原市农村道路交通安全治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145) | 29 | — |
| [松原市海绵城市建设管理条例](原文/松原市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef) | 38 | — |
