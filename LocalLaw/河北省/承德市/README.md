# 承德市地方性法规

[返回河北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **23 件**。其中 22 件合计 **793 条**，1 件条数待核。已开始 19 件，含 18 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [承德市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5)

按索引 2026-06-05 公布版本，2026-07-01 施行。

> 第三十六条　列入常务委员会会议议程的法规案，经常务委员会审议后，法制工作机构应当根据常务委员会组成人员和有关专门委员会的审议意见，对法规草案进行修改，并将修改后的法规草案公开向社会征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 36 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](承德市制定地方性法规条例.lean#L13)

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

### [承德市土壤污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481)

索引公布日 2026-06-05。

> 第三十三条　本条例自2026年8月15日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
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
| [承德市制定地方性法规条例](原文/承德市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5) | 50 | [36](承德市制定地方性法规条例.lean#L13) |
| [承德市乡村旅游促进条例](原文/承德市乡村旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e) | 40 | [第 38 条 · 罚款区间](数值规则.lean#L11) |
| [承德市土壤污染防治条例](原文/承德市土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481) | 33 | [33](施行日期.lean#L1) |
| [承德市城市供热条例](原文/承德市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5) | 38 | [第 17 条 · 期限余量](数值规则.lean#L25) |
| [承德市城市市容和环境卫生管理条例](原文/承德市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797) | 42 | [第 33 条 · 期限余量](数值规则.lean#L40) |
| [承德市城镇住宅物业管理条例](原文/承德市城镇住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85) | 53 | [第 19 条 · 期限余量](数值规则.lean#L54) |
| [承德市大气污染防治条例](原文/承德市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48) | 34 | [第 27 条 · 罚款区间](数值规则.lean#L67) |
| [承德市居家养老服务条例](原文/承德市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb) | 26 | [第 25 条 · 罚款区间](数值规则.lean#L80) |
| [承德市工业遗产保护与利用条例](原文/承德市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26) | 35 | [第 33 条 · 罚款区间](数值规则.lean#L93) |
| [承德市快递市场管理条例](原文/承德市快递市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3) | 25 | [第 19 条 · 罚款区间](数值规则.lean#L106) |
| [承德市文明行为促进条例](原文/承德市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1) | 40 | [第 36 条 · 罚款区间](数值规则.lean#L120) |
| [承德市旅游市场管理条例](原文/承德市旅游市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L133) |
| [承德市机动车停车场条例](原文/承德市机动车停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L146) |
| [承德市村容村貌管理条例](原文/承德市村容村貌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c) | 43 | [第 37 条 · 罚款区间](数值规则.lean#L160) |
| [承德市水源涵养功能区保护条例](原文/承德市水源涵养功能区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160) | 41 | [第 34 条 · 罚款区间](数值规则.lean#L173) |
| [承德市爱国卫生条例](原文/承德市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L186) |
| [承德市社会信用促进条例](原文/承德市社会信用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L199) |
| [承德市节约用水条例](原文/承德市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac) | 31 | [第 12 条 · 期限余量](数值规则.lean#L215) |
| [承德市野外用火管理规定](原文/承德市野外用火管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad) | 22 | [第 20 条 · 罚款区间](数值规则.lean#L232) |
| [承德市基层矛盾纠纷排查化解条例](原文/承德市基层矛盾纠纷排查化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1) | 41 | — |
| [承德市林长制河湖长制条例](原文/承德市林长制河湖长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641) | 32 | — |
| [承德市滦河潮河保护条例](原文/承德市滦河潮河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0522fa110c04) | 待核 | — |
| [承德市非物质文化遗产保护与利用条例](原文/承德市非物质文化遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6) | 23 | — |
