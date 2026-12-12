# 辽源市地方性法规

[返回吉林省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **628 条**，0 件条数待核。已开始 12 件，含 11 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [辽源市冰雪产业发展条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5)

索引公布日 2025-04-14。

> 第四十七条　本条例自2025年5月1日起施行。

[第 47 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250501 day

theorem boundary : ¬ started 20250430 ∧ started 20250501 := by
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
| [辽源市养犬条例](原文/辽源市养犬条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772) | 42 | [第 41 条 · 期限余量](数值规则.lean#L11) |
| [辽源市农村人居环境治理条例](原文/辽源市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f) | 38 | [第 32 条 · 罚款区间](数值规则.lean#L25) |
| [辽源市冰雪产业发展条例](原文/辽源市冰雪产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5) | 47 | [47](施行日期.lean#L1) |
| [辽源市城市供热管理条例](原文/辽源市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd) | 70 | [第 24 条 · 期限余量](数值规则.lean#L38) |
| [辽源市城市建筑外立面管理条例](原文/辽源市城市建筑外立面管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L52) |
| [辽源市城市生活垃圾分类管理条例](原文/辽源市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4) | 31 | [第 29 条 · 罚款区间](数值规则.lean#L65) |
| [辽源市城市绿化条例](原文/辽源市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8) | 41 | [第 37 条 · 罚款区间](数值规则.lean#L78) |
| [辽源市杨木水库饮用水水源保护条例](原文/辽源市杨木水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518) | 49 | [第 43 条 · 罚款区间](数值规则.lean#L91) |
| [辽源市柞蚕产业发展条例](原文/辽源市柞蚕产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa) | 46 | [第 42 条 · 罚款区间](数值规则.lean#L104) |
| [辽源市河道垃圾治理条例](原文/辽源市河道垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504) | 24 | [第 22 条 · 罚款区间](数值规则.lean#L117) |
| [辽源市煤矿文化遗产保护条例](原文/辽源市煤矿文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692) | 39 | [第 38 条 · 罚款区间](数值规则.lean#L131) |
| [辽源市辽河流域协同保护条例](原文/辽源市辽河流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d) | 17 | [第 14 条 · 罚款区间](数值规则.lean#L144) |
| [辽源市城乡社区治理促进条例](原文/辽源市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4) | 44 | — |
| [辽源市室外公共体育设施管理条例](原文/辽源市室外公共体育设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe) | 23 | — |
| [辽源市文明行为促进条例](原文/辽源市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436) | 38 | — |
| [辽源市梅花鹿产业发展促进条例](原文/辽源市梅花鹿产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140) | 33 | — |
| [辽源市电动车停放充电消防安全管理规定](原文/辽源市电动车停放充电消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a) | 19 | — |
