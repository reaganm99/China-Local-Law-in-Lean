# 台州市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **23 件**。其中 23 件合计 **842 条**，0 件条数待核。已开始 16 件，含 15 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [台州市城乡规划条例](https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=54976)

2016年10月28日市人大常委会通过，2016年12月1日省人大常委会批准。

> 第二十四条　严格控制临时建设。土地使用权人在城市、镇规划区内进行临时建设的，应当持使用土地的有关证明文件、建设项目相关批准文件、建设工程设计方案等材料向城乡规划主管部门申请核发临时建设工程规划许可证。临时建设影响近期建设规划或者控制性详细规划实施以及交通、市容、安全等的，不得办理临时建设工程规划许可证。
> 临时建筑不得超过三层，建筑高度不得超过十二米，不得开挖地下空间。临时建筑应当在临时建设工程规划许可证的有效期届满前自行拆除，并清理场地。

[第 24 条 · 第二款首句 · 查看 Lean 形式化](台州市城乡规划条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def fits (floors heightCm : Nat) (excavated : Prop) : Prop :=
  floors ≤ 3 ∧ heightCm ≤ 1200 ∧ ¬ excavated

theorem excavationMatters (floors heightCm : Nat) (excavated : Prop)
    (hf : floors ≤ 3) (hh : heightCm ≤ 1200) :
    fits floors heightCm excavated ↔ ¬ excavated := by
  simp [fits, hf, hh]

example : fits 3 1200 False := by simp [fits]
example : ¬ fits 3 1200 True := by simp [fits]
example : ¬ fits 3 1201 False := by simp [fits]
example : ¬ fits 4 1100 False := by simp [fits]
```

</details>

### [台州市母婴设施建设管理规定](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9)

索引公布日 2025-12-11。

> 第十八条　本规定自2026年1月1日起施行。

[第 18 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [台州市城乡规划条例](原文/台州市城乡规划条例.md) | [法源](https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=54976) | 50 | [24](台州市城乡规划条例.lean#L14) |
| [台州市企业信用促进条例](原文/台州市企业信用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827) | 35 | [第 13 条 · 期限余量](数值规则.lean#L11) |
| [台州市传统村落保护和利用条例](原文/台州市传统村落保护和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a) | 39 | [第 11 条 · 期限余量](数值规则.lean#L27) |
| [台州市养犬管理条例](原文/台州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64) | 47 | [第 22 条 · 期限余量](数值规则.lean#L40) |
| [台州市制定地方性法规条例](原文/台州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6) | 58 | [第 48 条 · 期限余量](数值规则.lean#L54) |
| [台州市城市市容和环境卫生管理条例](原文/台州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea) | 52 | [第 38 条 · 罚款区间](数值规则.lean#L67) |
| [台州市城市轨道交通条例](原文/台州市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6) | 53 | [第 37 条 · 期限余量](数值规则.lean#L81) |
| [台州市居住出租房屋安全管理规定](原文/台州市居住出租房屋安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2) | 28 | [第 16 条 · 期限余量](数值规则.lean#L95) |
| [台州市居家养老服务条例](原文/台州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918) | 48 | [第 45 条 · 罚款区间](数值规则.lean#L110) |
| [台州市文明行为促进条例](原文/台州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005) | 36 | [第 29 条 · 罚款区间](数值规则.lean#L123) |
| [台州市母婴设施建设管理规定](原文/台州市母婴设施建设管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9) | 18 | [18](施行日期.lean#L1) |
| [台州市浙东唐诗之路文化资源保护和利用条例](原文/台州市浙东唐诗之路文化资源保护和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751) | 34 | [第 33 条 · 罚款区间](数值规则.lean#L136) |
| [台州市物业管理条例](原文/台州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c) | 59 | [第 26 条 · 期限余量](数值规则.lean#L149) |
| [台州市电梯安全管理规定](原文/台州市电梯安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2) | 36 | [第 23 条 · 期限余量](数值规则.lean#L163) |
| [台州市长潭水库饮用水水源保护条例](原文/台州市长潭水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L181) |
| [台州府城墙保护条例](原文/台州府城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707) | 28 | [第 24 条 · 罚款区间](数值规则.lean#L194) |
| [台州市促进乡村片区组团发展规定](原文/台州市促进乡村片区组团发展规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf) | 22 | — |
| [台州市共富工坊建设管理规定](原文/台州市共富工坊建设管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c) | 23 | — |
| [台州市城市更新条例](原文/台州市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679) | 37 | — |
| [台州市小微企业普惠金融服务促进条例](原文/台州市小微企业普惠金融服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46) | 42 | — |
| [台州市提高技术工人待遇扩大中等收入群体 若干规定](原文/台州市提高技术工人待遇扩大中等收入群体%20若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213) | 17 | — |
| [台州市海洋塑料废弃物治理规定](原文/台州市海洋塑料废弃物治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928) | 27 | — |
| [台州市职业教育校企合作促进条例](原文/台州市职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef) | 25 | — |
