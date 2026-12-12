# 景德镇市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 12 件合计 **469 条**，1 件条数待核。已开始 12 件，含 97 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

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
| [“景德镇制”陶瓷保护条例](原文/“景德镇制”陶瓷保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a) | 27 | [第 5 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 义务](行为规范001.lean#L24) · [第 14 条 · 义务](行为规范001.lean#L28) · [15](“景德镇制”陶瓷保护条例.lean#L13) · [第 20 条 · 任一情形](条文补录001.lean#L14) · [第 24 条 · 罚款区间](条文补录001.lean#L30) · [第 27 条 · 施行日](条文补录001.lean#L44) |
| [景德镇市城市地下管线管理条例](原文/景德镇市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644) | 57 | [第 4 条 · 义务](行为规范001.lean#L35) · [第 6 条 · 义务](行为规范001.lean#L39) · [第 10 条 · 义务](行为规范001.lean#L43) · [第 12 条 · 期限余量](数值规则.lean#L11) · [第 15 条 · 工作日数余量](条文补录001.lean#L57) · [第 24 条 · 义务](行为规范001.lean#L47) · [第 26 条 · 日数余量](条文补录001.lean#L71) · [第 28 条 · 义务](行为规范001.lean#L51) · [第 30 条 · 义务](行为规范001.lean#L55) · [第 31 条 · 义务](行为规范001.lean#L59) · [第 34 条 · 义务](行为规范001.lean#L63) · [第 42 条 · 禁止行为](条文补录001.lean#L84) · [第 44 条 · 日数余量](条文补录001.lean#L100) · [第 45 条 · 义务](行为规范001.lean#L67) · [第 48 条 · 罚款区间](条文补录001.lean#L117) · [第 49 条 · 罚款区间](条文补录001.lean#L130) · [第 51 条 · 罚款区间](条文补录001.lean#L143) · [第 53 条 · 罚款区间](条文补录001.lean#L156) · [第 54 条 · 罚款区间](条文补录001.lean#L169) · [第 55 条 · 罚款区间](条文补录001.lean#L182) · [第 57 条 · 施行日](条文补录001.lean#L195) |
| [景德镇市城市山体保护条例](原文/景德镇市城市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea) | 27 | [第 13 条 · 任一情形](条文补录001.lean#L208) · [第 16 条 · 禁止行为](条文补录001.lean#L225) · [第 27 条 · 施行日](条文补录001.lean#L250) |
| [景德镇市市容和环境卫生管理条例](原文/景德镇市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6) | 58 | [第 20 条 · 禁止行为](条文补录001.lean#L263) · [第 25 条 · 禁止行为](条文补录001.lean#L282) · [第 27 条 · 义务](行为规范001.lean#L74) · [第 45 条 · 罚款区间](条文补录001.lean#L302) · [第 46 条 · 罚款区间](条文补录001.lean#L315) · [第 47 条 · 罚款区间](条文补录001.lean#L328) · [第 48 条 · 罚款区间](数值规则.lean#L24) · [第 49 条 · 罚款区间](条文补录001.lean#L347) · [第 50 条 · 罚款区间](条文补录001.lean#L363) · [第 51 条 · 罚款区间](条文补录001.lean#L381) · [第 52 条 · 罚款区间](条文补录001.lean#L396) · [第 53 条 · 罚款区间](条文补录001.lean#L413) · [第 54 条 · 罚款区间](条文补录001.lean#L433) · [第 58 条 · 施行日](条文补录001.lean#L446) |
| [景德镇市御窑厂遗址保护管理条例](原文/景德镇市御窑厂遗址保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42) | 38 | [第 4 条 · 义务](行为规范001.lean#L81) · [第 8 条 · 义务](行为规范001.lean#L85) · [第 10 条 · 义务](行为规范001.lean#L89) · [第 14 条 · 义务](行为规范001.lean#L93) · [第 15 条 · 义务](行为规范001.lean#L97) · [第 18 条 · 工作日数余量](条文补录001.lean#L459) · [第 20 条 · 义务](行为规范001.lean#L101) · [第 21 条 · 禁止行为](条文补录001.lean#L472) · [第 22 条 · 义务](行为规范001.lean#L105) · [第 23 条 · 义务](行为规范001.lean#L109) · [第 28 条 · 义务](行为规范001.lean#L113) · [第 33 条 · 罚款区间](条文补录001.lean#L491) · [第 34 条 · 罚款区间](数值规则.lean#L37) · [第 35 条 · 罚款区间](条文补录001.lean#L504) · [第 38 条 · 施行日](条文补录001.lean#L517) |
| [景德镇市文明行为促进条例](原文/景德镇市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37) | 30 | [第 7 条 · 义务](行为规范001.lean#L120) · [第 9 条 · 禁止行为](条文补录001.lean#L530) · [第 10 条 · 禁止行为](条文补录001.lean#L552) · [第 11 条 · 禁止行为](条文补录001.lean#L570) · [第 12 条 · 禁止行为](条文补录001.lean#L589) · [第 13 条 · 禁止行为](条文补录001.lean#L613) · [第 14 条 · 禁止行为](条文补录001.lean#L632) · [第 15 条 · 禁止行为](条文补录001.lean#L650) · [第 30 条 · 施行日](条文补录001.lean#L671) |
| [景德镇市烟花爆竹燃放管理条例](原文/景德镇市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295) | 17 | [第 9 条 · 日数余量](条文补录001.lean#L684) · [第 11 条 · 罚款区间](数值规则.lean#L50) · [第 13 条 · 罚款区间](条文补录001.lean#L699) · [第 17 条 · 施行日](条文补录001.lean#L712) |
| [景德镇市瓷业文化遗产保护条例](原文/景德镇市瓷业文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6) | 22 | [第 4 条 · 义务](行为规范001.lean#L127) · [第 7 条 · 义务](行为规范001.lean#L131) · [第 8 条 · 义务](行为规范001.lean#L135) · [第 9 条 · 禁止行为](条文补录001.lean#L725) · [第 10 条 · 禁止行为](条文补录001.lean#L743) · [第 14 条 · 义务](行为规范001.lean#L139) · [第 17 条 · 义务](行为规范001.lean#L143) · [第 22 条 · 施行日](条文补录001.lean#L759) |
| [景德镇市立法条例](原文/景德镇市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e) | 59 | [第 39 条 · 期限余量](数值规则.lean#L63) · [第 49 条 · 义务](行为规范001.lean#L150) |
| [景德镇市道路交通安全管理条例](原文/景德镇市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded) | 33 | [第 23 条 · 义务](行为规范001.lean#L157) · [第 24 条 · 义务](行为规范001.lean#L161) · [第 27 条 · 罚款区间](条文补录001.lean#L772) · [第 30 条 · 罚款区间](条文补录001.lean#L787) · [33](施行日期.lean#L1) |
| [景德镇市陶瓷文化传承创新条例](原文/景德镇市陶瓷文化传承创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d) | 48 | [第 9 条 · 义务](行为规范001.lean#L168) · [第 16 条 · 义务](行为规范001.lean#L172) · [第 20 条 · 义务](行为规范001.lean#L176) · [第 26 条 · 义务](行为规范001.lean#L180) · [第 48 条 · 施行日](条文补录001.lean#L801) |
| [景德镇市高岭-瑶里风景名胜区条例](原文/景德镇市高岭-瑶里风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99) | 53 | [第 16 条 · 禁止行为](条文补录001.lean#L814) · [第 17 条 · 禁止行为](条文补录001.lean#L835) · [第 19 条 · 禁止行为](条文补录001.lean#L850) · [第 37 条 · 义务](行为规范001.lean#L187) · [第 41 条 · 罚款区间](条文补录001.lean#L868) · [第 42 条 · 罚款区间](条文补录001.lean#L885) · [第 43 条 · 任一情形](条文补录001.lean#L901) · [第 45 条 · 罚款区间](条文补录001.lean#L917) · [第 47 条 · 罚款区间](条文补录001.lean#L937) · [第 48 条 · 罚款区间](条文补录001.lean#L950) · [第 49 条 · 任一情形](条文补录001.lean#L966) · [第 50 条 · 罚款区间](数值规则.lean#L76) · [第 53 条 · 施行日](条文补录001.lean#L981) |
| [景德镇市爱国卫生条例](原文/景德镇市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018538e78df203ca) | 待核 | — |
