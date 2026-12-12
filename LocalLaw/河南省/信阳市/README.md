# 信阳市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **671 条**，0 件条数待核。已开始 15 件，含 14 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [信阳市民宿发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af)

索引公布日 2025-10-23。

> 第二十九条　本条例自2026年1月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [信阳市传统村落保护条例](原文/信阳市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e) | 43 | [第 16 条 · 期限余量](数值规则.lean#L11) |
| [信阳市住宅小区物业管理条例](原文/信阳市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8) | 44 | [第 16 条 · 期限余量](数值规则.lean#L24) |
| [信阳市信阳毛尖茶保护条例](原文/信阳市信阳毛尖茶保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L38) |
| [信阳市停车场建设管理条例](原文/信阳市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968) | 44 | [第 24 条 · 期限余量](数值规则.lean#L51) |
| [信阳市城市市容和环境卫生管理条例](原文/信阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60) | 50 | [第 41 条 · 罚款区间](数值规则.lean#L64) |
| [信阳市城市排水管理条例](原文/信阳市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L77) |
| [信阳市城市绿化条例](原文/信阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9) | 39 | [第 34 条 · 罚款区间](数值规则.lean#L90) |
| [信阳市城市道路交通安全设施管理条例](原文/信阳市城市道路交通安全设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b) | 29 | [第 22 条 · 罚款区间](数值规则.lean#L103) |
| [信阳市大气污染防治条例](原文/信阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3) | 40 | [第 34 条 · 罚款区间](数值规则.lean#L116) |
| [信阳市政务服务条例](原文/信阳市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a) | 42 | [第 37 条 · 期限余量](数值规则.lean#L130) |
| [信阳市文明行为促进条例](原文/信阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L145) |
| [信阳市民宿发展促进条例](原文/信阳市民宿发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af) | 29 | [29](施行日期.lean#L1) |
| [信阳市河道采砂管理条例](原文/信阳市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635) | 40 | [第 19 条 · 期限余量](数值规则.lean#L158) |
| [信阳市红色资源保护条例](原文/信阳市红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9) | 38 | [第 36 条 · 罚款区间](数值规则.lean#L172) |
| [信阳市鲇鱼山水库饮用水水源保护条例](原文/信阳市鲇鱼山水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9) | 39 | [第 33 条 · 罚款区间](数值规则.lean#L185) |
| [信阳市城乡人居环境综合治理条例](原文/信阳市城乡人居环境综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e) | 38 | — |
| [信阳市城乡社区治理促进条例](原文/信阳市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1) | 47 | — |
