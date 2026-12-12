# 景德镇市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 12 件合计 **469 条**，1 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [“景德镇制”陶瓷保护条例](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a)

2023年11月23日通过，2024年3月26日江西省人大常委会批准，2024年4月3日公布，2024年5月1日施行。

> 第十五条（节录）
> 陶瓷生产主体申请使用“景德镇制”地理标志证明商标的，应当同时申请使用“景德镇制”陶瓷专用标识。

[第 15 条 · 第三款（节录） · 查看 Lean 形式化](“景德镇制”陶瓷保护条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 假定申请人为本条例所涉陶瓷生产主体。记录同一次提交是否包含两项使用申请。
只核对是否同时申请，申请资格、手续及许可结果另行审查。 -/
structure Filing where
  requestsCertificationMark : Bool
  requestsSpecialLabel : Bool

def MeetsConcurrentApplicationRequirement (filing : Filing) : Prop :=
  filing.requestsCertificationMark = true → filing.requestsSpecialLabel = true

theorem trademark_application_requires_concurrent_label_application
    (filing : Filing) (h : filing.requestsCertificationMark = true) :
    MeetsConcurrentApplicationRequirement filing ↔ filing.requestsSpecialLabel = true := by
  simp [MeetsConcurrentApplicationRequirement, h]

example : MeetsConcurrentApplicationRequirement ⟨true, true⟩ := by
  simp [MeetsConcurrentApplicationRequirement]
example : ¬ MeetsConcurrentApplicationRequirement ⟨true, false⟩ := by
  simp [MeetsConcurrentApplicationRequirement]
example : MeetsConcurrentApplicationRequirement ⟨false, false⟩ := by
  simp [MeetsConcurrentApplicationRequirement]
```

</details>

### [景德镇市道路交通安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded)

索引公布日 2025-10-13。

> 第三十三条　本条例自2026年1月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [“景德镇制”陶瓷保护条例](原文/“景德镇制”陶瓷保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a) | 27 | [15](“景德镇制”陶瓷保护条例.lean#L13) |
| [景德镇市道路交通安全管理条例](原文/景德镇市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded) | 33 | [33](施行日期.lean#L1) |
| [景德镇市城市地下管线管理条例](原文/景德镇市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644) | 57 | — |
| [景德镇市城市山体保护条例](原文/景德镇市城市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea) | 27 | — |
| [景德镇市市容和环境卫生管理条例](原文/景德镇市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6) | 58 | — |
| [景德镇市御窑厂遗址保护管理条例](原文/景德镇市御窑厂遗址保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42) | 38 | — |
| [景德镇市文明行为促进条例](原文/景德镇市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37) | 30 | — |
| [景德镇市烟花爆竹燃放管理条例](原文/景德镇市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295) | 17 | — |
| [景德镇市爱国卫生条例](原文/景德镇市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018538e78df203ca) | 待核 | — |
| [景德镇市瓷业文化遗产保护条例](原文/景德镇市瓷业文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6) | 22 | — |
| [景德镇市立法条例](原文/景德镇市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e) | 59 | — |
| [景德镇市陶瓷文化传承创新条例](原文/景德镇市陶瓷文化传承创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d) | 48 | — |
| [景德镇市高岭-瑶里风景名胜区条例](原文/景德镇市高岭-瑶里风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99) | 53 | — |
