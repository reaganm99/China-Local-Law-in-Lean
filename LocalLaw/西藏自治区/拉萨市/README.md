# 拉萨市地方性法规

[返回西藏自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **33 件**。其中 32 件合计 **1,336 条**，1 件条数待核。已开始 19 件，含 18 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [拉萨市机动车停车场条例](https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6)

2024年7月24日通过，2024年7月31日西藏自治区人大常委会批准。

> 第七条　市城市管理主管部门应当会同公安机关交通管理、交通运输、住房和城乡建设、发展改革和自然资源等主管部门组织编制机动车停车场专项规划，报市人民政府批准后实施。
> 任何单位和个人不得随意变更机动车停车场专项规划。确需变更的，应当报市人民政府批准，但不得减少停车泊位总数。

[第 7 条 · 第二款 · 查看 Lean 形式化](拉萨市机动车停车场条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def amendmentMeetsRule (beforeSpaces afterSpaces : Nat) (approved : Bool) : Prop :=
  approved = true ∧ beforeSpaces ≤ afterSpaces

theorem unchanged_total_iff (spaces : Nat) (approved : Bool) :
    amendmentMeetsRule spaces spaces approved ↔ approved = true := by
  simp [amendmentMeetsRule]

example : amendmentMeetsRule 80 80 true := by unfold amendmentMeetsRule; decide
example : ¬ amendmentMeetsRule 80 79 true := by unfold amendmentMeetsRule; decide
example : ¬ amendmentMeetsRule 80 81 false := by unfold amendmentMeetsRule; decide
```

</details>

### [拉萨市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b)

索引公布日 2026-03-30。

> 第四十一条　本条例自2026年5月1日起施行。

[第 41 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [拉萨市机动车停车场条例](原文/拉萨市机动车停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6) | 32 | [7](拉萨市机动车停车场条例.lean#L15) |
| [拉萨市人民代表大会常务委员会议事规则](原文/拉萨市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc) | 49 | [第 28 条 · 期限余量](数值规则.lean#L11) |
| [拉萨市养犬管理条例](原文/拉萨市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570) | 45 | [第 17 条 · 期限余量](数值规则.lean#L28) |
| [拉萨市制定地方性法规条例](原文/拉萨市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7) | 71 | [第 60 条 · 期限余量](数值规则.lean#L41) |
| [拉萨市南北山绿化管理条例](原文/拉萨市南北山绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717) | 22 | [第 18 条 · 罚款区间](数值规则.lean#L56) |
| [拉萨市古村落保护条例](原文/拉萨市古村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a) | 34 | [第 14 条 · 期限余量](数值规则.lean#L69) |
| [拉萨市城乡规划条例](原文/拉萨市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1) | 78 | [第 45 条 · 期限余量](数值规则.lean#L83) |
| [拉萨市城市管理条例](原文/拉萨市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b) | 41 | [41](施行日期.lean#L1) |
| [拉萨市实施《中华人民共和国集会游行示威法》办法](原文/拉萨市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e) | 27 | [第 13 条 · 期限余量](数值规则.lean#L97) |
| [拉萨市市容环境卫生管理条例](原文/拉萨市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808) | 74 | [第 71 条 · 罚款区间](数值规则.lean#L110) |
| [拉萨市建筑垃圾管理条例](原文/拉萨市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad) | 34 | [第 15 条 · 期限余量](数值规则.lean#L123) |
| [拉萨市拉鲁湿地国家级自然保护区管理条例](原文/拉萨市拉鲁湿地国家级自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2) | 19 | [第 15 条 · 罚款区间](数值规则.lean#L138) |
| [拉萨市拉鲁湿地管理条例](原文/拉萨市拉鲁湿地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498) | 22 | [第 17 条 · 罚款区间](数值规则.lean#L153) |
| [拉萨市村庄规划建设管理条例](原文/拉萨市村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3) | 43 | [第 20 条 · 期限余量](数值规则.lean#L173) |
| [拉萨市水利工程管理条例](原文/拉萨市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5) | 39 | [第 31 条 · 罚款区间](数值规则.lean#L187) |
| [拉萨市水资源条例](原文/拉萨市水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0) | 33 | [第 26 条 · 罚款区间](数值规则.lean#L200) |
| [拉萨市物业管理条例](原文/拉萨市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21) | 79 | [第 35 条 · 期限余量](数值规则.lean#L213) |
| [拉萨市绿化条例](原文/拉萨市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7) | 47 | [第 41 条 · 罚款区间](数值规则.lean#L229) |
| [拉萨市老城区保护条例](原文/拉萨市老城区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d) | 41 | [第 31 条 · 罚款区间](数值规则.lean#L242) |
| [拉萨市中心城区水系保护条例](原文/拉萨市中心城区水系保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2) | 27 | — |
| [拉萨市人民代表大会代表工作条例](原文/拉萨市人民代表大会代表工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654) | 60 | — |
| [拉萨市人民代表大会常务委员会任免国家机关工作人员条例](原文/拉萨市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267) | 35 | — |
| [拉萨市人民代表大会议事规则](原文/拉萨市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e) | 57 | — |
| [拉萨市优化营商环境条例](原文/拉萨市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a) | 43 | — |
| [拉萨市全域旅游发展促进条例](原文/拉萨市全域旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4) | 56 | — |
| [拉萨市地名管理条例](原文/拉萨市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201b0fe052e19) | 待核 | — |
| [拉萨市城市供水用水条例](原文/拉萨市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77) | 43 | — |
| [拉萨市塑料购物袋管理条例](原文/拉萨市塑料购物袋管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb) | 24 | — |
| [拉萨市文明行为促进条例](原文/拉萨市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507) | 36 | — |
| [拉萨市民族团结进步条例](原文/拉萨市民族团结进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89) | 28 | — |
| [拉萨市海绵城市建设管理条例](原文/拉萨市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2) | 35 | — |
| [拉萨市爱国卫生管理条例](原文/拉萨市爱国卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba) | 33 | — |
| [拉萨市网格化服务管理条例](原文/拉萨市网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b) | 29 | — |
