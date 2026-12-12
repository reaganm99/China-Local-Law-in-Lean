# 衡水市地方性法规

[返回河北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **729 条**，0 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [衡水市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd)

国家库镜像公布日 2024-06-11，施行日 2024-09-01。

> 第二十六条　电梯维护保养单位应当对其维护保养的电梯安全性能负责。
> 电梯维护保养单位履行下列电梯安全义务：
> （一）制定并执行电梯维护保养安全管理制度、维护保养计划和方案；
> （二）建立二十四小时维护保养值班制度，设立值班电话并保持畅通；接到乘客被困通知后，三十分钟内赶到现场实施救援；
> （三）维护保养期间应当采取围蔽、警示等必要的安全防护措施；
> （四）建立电梯维护保养档案，真实记录维护保养情况，档案保存期限不少于四年；
> （五）发现电梯不符合安全技术规范要求、存在事故隐患的，及时排除故障并书面告知电梯使用单位；故障暂时难以排除的，立即通知电梯使用单位停止使用电梯；
> （六）使用本单位人员开展维护保养作业，维护保养作业现场具有相应资质的维护保养人员不得少于二人，每名维护保养人员负责维护保养的电梯不得超过三十部；
> （七）每年至少组织一次对维护保养人员的安全教育和技能培训，安全教育和技能培训记录保存期限不少于二年；
> （八）在电梯轿厢内或者出入口的显著位置张贴本单位名称及应急救援电话、维护保养信息；
> （九）不得将国家明令淘汰、已经报废、不符合安全技术规范和相关标准的电梯部件用于电梯维护保养；
> （十）不得在电梯控制系统中设置技术障碍；
> （十一）法律、法规和安全技术规范规定的其他义务。

[第 26 条 · 维护保养人员到场时限 · 查看 Lean 形式化](衡水市电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def within (sec : Nat) : Prop := sec ≤ 30 * 60

theorem last_second (sec : Nat) :
    (within sec ∧ ¬ within (sec + 1)) ↔ sec = 1800 := by
  unfold within
  omega

example : within 1800 := by unfold within; decide
example : ¬ within 1801 := by unfold within; decide
```

</details>

### [衡水市养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a)

索引公布日 2026-08-04。

> 第五十一条　本条例自2026年9月1日起施行。

[第 51 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [衡水市电梯安全管理条例](原文/衡水市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd) | 52 | [26](衡水市电梯安全管理条例.lean#L13) |
| [衡水市养老服务条例](原文/衡水市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a) | 51 | [51](施行日期.lean#L1) |
| [衡水市养犬管理条例](原文/衡水市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1) | 43 | — |
| [衡水市地下水管理条例](原文/衡水市地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f) | 47 | — |
| [衡水市城市供水用水管理条例](原文/衡水市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf) | 55 | — |
| [衡水市城市市容和环境卫生管理条例](原文/衡水市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3) | 51 | — |
| [衡水市大气污染防治若干规定](原文/衡水市大气污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429) | 22 | — |
| [衡水市快递条例](原文/衡水市快递条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1) | 29 | — |
| [衡水市文明行为促进条例](原文/衡水市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f) | 36 | — |
| [衡水市文物保护条例](原文/衡水市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a) | 36 | — |
| [衡水市海绵城市建设管理条例](原文/衡水市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c) | 35 | — |
| [衡水市爱国卫生条例](原文/衡水市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58) | 35 | — |
| [衡水市物业管理条例](原文/衡水市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5) | 65 | — |
| [衡水市生态环境保护若干规定](原文/衡水市生态环境保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7) | 23 | — |
| [衡水市生态环境教育促进条例](原文/衡水市生态环境教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f) | 32 | — |
| [衡水市节约用水管理条例](原文/衡水市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1) | 53 | — |
| [衡水市非物质文化遗产保护条例](原文/衡水市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990) | 29 | — |
| [衡水湖水质保护条例](原文/衡水湖水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854) | 35 | — |
