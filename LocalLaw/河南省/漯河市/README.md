# 漯河市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **608 条**，0 件条数待核。已开始 17 件，含 16 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [漯河市贾湖遗址保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd)

索引公布日 2025-10-17。

> 第二十五条　本条例自2026年1月1日起施行。

[第 25 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [漯河市中小学校幼儿园规划建设条例](原文/漯河市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L11) |
| [漯河市城乡规划条例](原文/漯河市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a) | 64 | [第 61 条 · 罚款区间](数值规则.lean#L24) |
| [漯河市城市公共汽电车客运条例](原文/漯河市城市公共汽电车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L37) |
| [漯河市城市市容和环境卫生管理条例](原文/漯河市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee) | 62 | [第 45 条 · 罚款区间](数值规则.lean#L50) |
| [漯河市城市生活垃圾分类管理条例](原文/漯河市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95) | 43 | [第 35 条 · 罚款区间](数值规则.lean#L63) |
| [漯河市城市绿化条例](原文/漯河市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c) | 39 | [第 31 条 · 罚款区间](数值规则.lean#L76) |
| [漯河市扬尘污染防治条例](原文/漯河市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L89) |
| [漯河市散煤污染防治条例](原文/漯河市散煤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66) | 15 | [第 11 条 · 罚款区间](数值规则.lean#L102) |
| [漯河市文明行为促进条例](原文/漯河市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9) | 41 | [第 35 条 · 罚款区间](数值规则.lean#L116) |
| [漯河市机动车和非道路移动机械排气污染防治条例](原文/漯河市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9) | 28 | [第 24 条 · 罚款区间](数值规则.lean#L129) |
| [漯河市沙澧河风景名胜区条例](原文/漯河市沙澧河风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc) | 36 | [第 30 条 · 罚款区间](数值规则.lean#L144) |
| [漯河市河湖保护管理条例](原文/漯河市河湖保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f) | 41 | [第 35 条 · 罚款区间](数值规则.lean#L157) |
| [漯河市澧河集中式饮用水水源地保护条例](原文/漯河市澧河集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a) | 23 | [第 18 条 · 罚款区间](数值规则.lean#L170) |
| [漯河市物业管理条例](原文/漯河市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11) | 47 | [第 24 条 · 期限余量](数值规则.lean#L187) |
| [漯河市电动自行车服务和管理条例](原文/漯河市电动自行车服务和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be) | 21 | [第 7 条 · 期限余量](数值规则.lean#L200) |
| [漯河市贾湖遗址保护条例](原文/漯河市贾湖遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd) | 25 | [25](施行日期.lean#L1) |
| [漯河市黑臭水体防治条例](原文/漯河市黑臭水体防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f) | 20 | [第 13 条 · 罚款区间](数值规则.lean#L214) |
