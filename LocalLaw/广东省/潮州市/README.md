# 潮州市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **19 件**。其中 19 件合计 **752 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [潮州市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74)

索引公布日 2026-10-09。

> 第五十五条　本条例自2026年10月15日起施行。

[第 55 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261015 day

theorem boundary : ¬ started 20261014 ∧ started 20261015 := by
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
| [潮州市城市市容和环境卫生管理条例](原文/潮州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74) | 55 | [55](施行日期.lean#L1) |
| [潮州市促进茶产业高质量发展条例](原文/潮州市促进茶产业高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4) | 40 | — |
| [潮州市凤凰山区域生态环境保护条例](原文/潮州市凤凰山区域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb) | 30 | — |
| [潮州市制定地方性法规条例](原文/潮州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee) | 82 | — |
| [潮州市历史文化名城保护条例](原文/潮州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb) | 49 | — |
| [潮州市古茶树保护条例](原文/潮州市古茶树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8) | 26 | — |
| [潮州市工艺美术保护与促进条例](原文/潮州市工艺美术保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676) | 27 | — |
| [潮州市志愿服务促进条例](原文/潮州市志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618) | 22 | — |
| [潮州市扬尘污染防治条例](原文/潮州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac) | 39 | — |
| [潮州市文化旅游促进条例](原文/潮州市文化旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed) | 48 | — |
| [潮州市文明行为促进条例](原文/潮州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b) | 47 | — |
| [潮州市潮剧保护传承条例](原文/潮州市潮剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537) | 26 | — |
| [潮州市潮州菜传承与产业促进条例](原文/潮州市潮州菜传承与产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695) | 26 | — |
| [潮州市生物多样性保护条例](原文/潮州市生物多样性保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45) | 32 | — |
| [潮州市电力设施建设与保护条例](原文/潮州市电力设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc) | 38 | — |
| [潮州市畲族文化保护条例](原文/潮州市畲族文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02) | 27 | — |
| [潮州市红色文化资源保护利用条例](原文/潮州市红色文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8) | 44 | — |
| [潮州市韩江流域水环境保护条例](原文/潮州市韩江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7) | 41 | — |
| [潮州市黄冈河流域水环境保护条例](原文/潮州市黄冈河流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242) | 53 | — |
