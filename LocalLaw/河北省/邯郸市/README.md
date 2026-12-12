# 邯郸市地方性法规

[返回河北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **41 件**。其中 41 件合计 **1,600 条**，0 件条数待核。已开始 33 件，含 32 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [邯郸市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e)

按索引 2026-08-02 公布版本，2026-09-01 施行。

> 第三十九条　列入常务委员会会议议程的法规案，在法规案提交前，未向社会公开征求意见的，经常务委员会会议审议后，法制工作委员会应当将地方性法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](邯郸市地方立法条例.lean#L13)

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

### [邯郸市传统地方戏剧保护传承条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd)

索引公布日 2026-08-02。

> 第二十九条　本条例自2026年9月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [邯郸市地方立法条例](原文/邯郸市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e) | 69 | [39](邯郸市地方立法条例.lean#L13) |
| [邯郸市传统地方戏剧保护传承条例](原文/邯郸市传统地方戏剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd) | 29 | [29](施行日期.lean#L1) |
| [邯郸市养犬管理条例](原文/邯郸市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46) | 42 | [第 34 条 · 期限余量](数值规则.lean#L11) |
| [邯郸市历史文化名城名镇名村和传统村落保护条例](原文/邯郸市历史文化名城名镇名村和传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61) | 49 | [第 19 条 · 期限余量](数值规则.lean#L25) |
| [邯郸市城乡规划条例](原文/邯郸市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696) | 83 | [第 30 条 · 期限余量](数值规则.lean#L40) |
| [邯郸市城市供水用水管理条例](原文/邯郸市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86) | 42 | [第 36 条 · 罚款区间](数值规则.lean#L54) |
| [邯郸市城市供热用热条例](原文/邯郸市城市供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b) | 49 | [第 17 条 · 期限余量](数值规则.lean#L68) |
| [邯郸市城市公共汽车客运条例](原文/邯郸市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b) | 58 | [第 57 条 · 罚款区间](数值规则.lean#L82) |
| [邯郸市城市市容和环境卫生条例](原文/邯郸市城市市容和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8) | 85 | [第 20 条 · 期限余量](数值规则.lean#L95) |
| [邯郸市城市排水与污水处理条例](原文/邯郸市城市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3) | 31 | [第 17 条 · 期限余量](数值规则.lean#L108) |
| [邯郸市城市绿化条例](原文/邯郸市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968) | 41 | [第 23 条 · 期限余量](数值规则.lean#L122) |
| [邯郸市大气污染防治条例](原文/邯郸市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3) | 26 | [第 22 条 · 罚款区间](数值规则.lean#L135) |
| [邯郸市学校安全管理条例](原文/邯郸市学校安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d) | 50 | [第 40 条 · 期限余量](数值规则.lean#L149) |
| [邯郸市居住证条例](原文/邯郸市居住证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948) | 33 | [第 13 条 · 期限余量](数值规则.lean#L162) |
| [邯郸市市政设施条例](原文/邯郸市市政设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f) | 52 | [第 31 条 · 期限余量](数值规则.lean#L178) |
| [邯郸市建筑垃圾处置条例](原文/邯郸市建筑垃圾处置条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679) | 36 | [第 29 条 · 罚款区间](数值规则.lean#L192) |
| [邯郸市文物保护管理规定](原文/邯郸市文物保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f) | 27 | [第 20 条 · 期限余量](数值规则.lean#L205) |
| [邯郸市新型墙体材料与建筑保温材料促进条例](原文/邯郸市新型墙体材料与建筑保温材料促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962) | 18 | [第 15 条 · 罚款区间](数值规则.lean#L218) |
| [邯郸市村庄建设条例](原文/邯郸市村庄建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c) | 38 | [第 36 条 · 罚款区间](数值规则.lean#L233) |
| [邯郸市气象灾害防御条例](原文/邯郸市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L246) |
| [邯郸市水利工程管理条例](原文/邯郸市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817) | 27 | [第 25 条 · 罚款区间](数值规则.lean#L259) |
| [邯郸市水土保持管理条例](原文/邯郸市水土保持管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c) | 31 | [第 26 条 · 罚款区间](数值规则.lean#L272) |
| [邯郸市水网建设与保护条例](原文/邯郸市水网建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4) | 43 | [第 38 条 · 罚款区间](数值规则.lean#L285) |
| [邯郸市水资源管理条例](原文/邯郸市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e) | 42 | [第 9 条 · 期限余量](数值规则.lean#L299) |
| [邯郸市消防车通道管理条例](原文/邯郸市消防车通道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d) | 23 | [第 19 条 · 罚款区间](数值规则.lean#L313) |
| [邯郸市滏阳河管理条例](原文/邯郸市滏阳河管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f) | 42 | [第 35 条 · 罚款区间](数值规则.lean#L326) |
| [邯郸市燃气管理条例](原文/邯郸市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc) | 55 | [第 13 条 · 期限余量](数值规则.lean#L341) |
| [邯郸市电动自行车安全管理条例](原文/邯郸市电动自行车安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1) | 23 | [第 20 条 · 罚款区间](数值规则.lean#L355) |
| [邯郸市电梯安全管理条例](原文/邯郸市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc) | 62 | [第 26 条 · 期限余量](数值规则.lean#L368) |
| [邯郸市见义勇为人员奖励和保障条例](原文/邯郸市见义勇为人员奖励和保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270) | 40 | [第 13 条 · 期限余量](数值规则.lean#L381) |
| [邯郸市跃峰渠保护条例](原文/邯郸市跃峰渠保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f) | 28 | [第 22 条 · 罚款区间](数值规则.lean#L395) |
| [邯郸市防洪条例](原文/邯郸市防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d) | 36 | [第 18 条 · 期限余量](数值规则.lean#L408) |
| [邯郸市预防职务犯罪条例](原文/邯郸市预防职务犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb) | 23 | [第 18 条 · 期限余量](数值规则.lean#L426) |
| [邯郸市城市更新条例](原文/邯郸市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403) | 49 | — |
| [邯郸市基本农田保护管理规定](原文/邯郸市基本农田保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839) | 26 | — |
| [邯郸市妇女权益保障条例](原文/邯郸市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954) | 25 | — |
| [邯郸市志愿服务条例](原文/邯郸市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7) | 25 | — |
| [邯郸市烈士纪念设施保护条例](原文/邯郸市烈士纪念设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b) | 24 | — |
| [邯郸市爱国卫生条例](原文/邯郸市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755) | 30 | — |
| [邯郸市磁州窑文化保护传承利用条例](原文/邯郸市磁州窑文化保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664) | 35 | — |
| [邯郸市职业教育校企合作促进条例](原文/邯郸市职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733) | 24 | — |
