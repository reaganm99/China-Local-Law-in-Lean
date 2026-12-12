# 滨州市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **24 件**。其中 22 件合计 **813 条**，2 件条数待核。已开始 15 件，含 14 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [滨州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af)

按索引 2024-06-05 公布版本，2024-06-05 施行。

> 第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 50 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](滨州市制定地方性法规条例.lean#L13)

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

### [滨州市保护传承吕剧文化条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e)

索引公布日 2025-11-21。

> 第二十八条　本条例自2026年1月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [滨州市制定地方性法规条例](原文/滨州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af) | 83 | [50](滨州市制定地方性法规条例.lean#L13) |
| [滨州市中小学生集中就餐饮食健康管理条例](原文/滨州市中小学生集中就餐饮食健康管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L11) |
| [滨州市供热条例](原文/滨州市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48) | 46 | [第 18 条 · 期限余量](数值规则.lean#L24) |
| [滨州市保护传承吕剧文化条例](原文/滨州市保护传承吕剧文化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e) | 28 | [28](施行日期.lean#L1) |
| [滨州市城乡规划条例](原文/滨州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012) | 44 | [第 26 条 · 期限余量](数值规则.lean#L37) |
| [滨州市城区道路管理条例](原文/滨州市城区道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L51) |
| [滨州市城市绿地管理条例](原文/滨州市城市绿地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L64) |
| [滨州市城镇容貌和环境卫生管理条例](原文/滨州市城镇容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b) | 49 | [第 47 条 · 罚款区间](数值规则.lean#L81) |
| [滨州市工程建设项目并联审批管理规定](原文/滨州市工程建设项目并联审批管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6) | 25 | [第 10 条 · 期限余量](数值规则.lean#L94) |
| [滨州市扬尘污染防治条例](原文/滨州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L108) |
| [滨州市文明行为促进条例](原文/滨州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987) | 51 | [第 47 条 · 罚款区间](数值规则.lean#L122) |
| [滨州市海岸带生态保护与利用条例](原文/滨州市海岸带生态保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c) | 41 | [第 39 条 · 罚款区间](数值规则.lean#L135) |
| [滨州市渤海老区革命遗址遗迹保护条例](原文/滨州市渤海老区革命遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L148) |
| [滨州市生活垃圾分类管理条例](原文/滨州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34) | 20 | [第 12 条 · 罚款区间](数值规则.lean#L161) |
| [滨州市电梯安全管理条例](原文/滨州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273) | 37 | [第 33 条 · 罚款区间](数值规则.lean#L184) |
| [滨州市优化营商环境条例](原文/滨州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea) | 44 | — |
| [滨州市住宅物业管理条例](原文/滨州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186350e2b541b95) | 待核 | — |
| [滨州市停车场管理条例](原文/滨州市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90) | 26 | — |
| [滨州市冬枣产业发展促进条例](原文/滨州市冬枣产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7) | 48 | — |
| [滨州市城市景观风貌保护条例](原文/滨州市城市景观风貌保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289) | 37 | — |
| [滨州市城市节约用水条例](原文/滨州市城市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a116c44a4ea4) | 待核 | — |
| [滨州市海洋牧场管理条例](原文/滨州市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280) | 24 | — |
| [滨州市社会心理服务条例](原文/滨州市社会心理服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b) | 26 | — |
| [滨州市社会治理网格化服务管理条例](原文/滨州市社会治理网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2) | 18 | — |
