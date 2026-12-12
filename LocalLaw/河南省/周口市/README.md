# 周口市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **616 条**，0 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [周口市中医药发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb)

索引公布日 2025-12-30。

> 第三十七条　本条例自2026年3月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [周口市中医药发展促进条例](原文/周口市中医药发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb) | 37 | [37](施行日期.lean#L1) |
| [周口市公园条例](原文/周口市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L11) |
| [周口市城市市容和环境卫生管理条例](原文/周口市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7) | 65 | [第 49 条 · 罚款区间](数值规则.lean#L24) |
| [周口市城市绿化条例](原文/周口市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665) | 48 | [第 18 条 · 期限余量](数值规则.lean#L37) |
| [周口市大气污染防治条例](原文/周口市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L51) |
| [周口市文明行为促进条例](原文/周口市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520) | 42 | [第 35 条 · 罚款区间](数值规则.lean#L64) |
| [周口市水资源管理条例](原文/周口市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a) | 29 | [第 25 条 · 罚款区间](数值规则.lean#L77) |
| [周口市淮阳龙湖保护条例](原文/周口市淮阳龙湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7) | 47 | [第 40 条 · 罚款区间](数值规则.lean#L90) |
| [周口市港口和航道条例](原文/周口市港口和航道条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c) | 58 | [第 55 条 · 罚款区间](数值规则.lean#L103) |
| [周口市电梯安全管理条例](原文/周口市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764) | 35 | [第 25 条 · 期限余量](数值规则.lean#L116) |
| [周口市贾鲁河保护条例](原文/周口市贾鲁河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb) | 55 | [第 51 条 · 罚款区间](数值规则.lean#L129) |
| [周口市居家社区养老服务促进条例](原文/周口市居家社区养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea) | 35 | — |
| [周口市高标准农田建设保护条例](原文/周口市高标准农田建设保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8) | 33 | — |
| [河南周口国家农业高新技术产业示范区发展促进条例](原文/河南周口国家农业高新技术产业示范区发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796) | 50 | — |
