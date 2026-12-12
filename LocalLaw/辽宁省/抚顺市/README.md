# 抚顺市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **41 件**。其中 40 件合计 **1,441 条**，1 件条数待核。已开始 27 件，含 26 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [抚顺市噪声污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e)

2024年12月13日公布，2025年3月1日施行。

> 第二十二条　禁止在噪声敏感建筑物集中区域从事采用机械方式切割、加工金属、石材、木材等产生噪声严重干扰他人正常生活、工作和学习的经营活动。

[第 22 条 · 全条 · 查看 Lean 形式化](抚顺市噪声污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 输入已经认定为条文所列机械切割、加工的经营活动。
是否位于集中区域、噪声是否严重干扰他人，由事实认定提供。 -/
def prohibited (inSensitiveArea seriouslyDisruptiveNoise : Bool) : Bool :=
  inSensitiveArea && seriouslyDisruptiveNoise

theorem prohibition_iff (inSensitiveArea seriouslyDisruptiveNoise : Bool) :
    prohibited inSensitiveArea seriouslyDisruptiveNoise = true ↔
      inSensitiveArea = true ∧ seriouslyDisruptiveNoise = true := by
  cases inSensitiveArea <;> simp [prohibited]

example : prohibited true true = true := by decide
example : prohibited false true = false := by decide
example : prohibited true false = false := by decide
```

</details>

### [抚顺市森林资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6)

索引公布日 2025-12-19。

> 第四十一条　本条例自2026年3月12日起施行。

[第 41 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260312 day

theorem boundary : ¬ started 20260311 ∧ started 20260312 := by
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
| [抚顺市噪声污染防治条例](原文/抚顺市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e) | 39 | [22](抚顺市噪声污染防治条例.lean#L11) |
| [抚顺市制定地方性法规条例](原文/抚顺市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a) | 53 | [第 40 条 · 期限余量](数值规则.lean#L11) |
| [抚顺市地方铁路管理条例](原文/抚顺市地方铁路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L24) |
| [抚顺市城乡规划管理条例](原文/抚顺市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b) | 58 | [第 23 条 · 期限余量](数值规则.lean#L37) |
| [抚顺市城市供水用水管理条例](原文/抚顺市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1) | 51 | [第 33 条 · 期限余量](数值规则.lean#L51) |
| [抚顺市城市供热条例](原文/抚顺市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3) | 47 | [第 24 条 · 期限余量](数值规则.lean#L65) |
| [抚顺市城市公共汽车客运管理条例](原文/抚顺市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538) | 40 | [第 35 条 · 罚款区间](数值规则.lean#L78) |
| [抚顺市城市市容管理条例](原文/抚顺市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978) | 39 | [第 32 条 · 罚款区间](数值规则.lean#L91) |
| [抚顺市城市环境卫生管理条例](原文/抚顺市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673) | 36 | [第 30 条 · 罚款区间](数值规则.lean#L104) |
| [抚顺市城市绿化管理条例](原文/抚顺市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f) | 32 | [第 27 条 · 罚款区间](数值规则.lean#L122) |
| [抚顺市城市道路管理条例](原文/抚顺市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a) | 45 | [第 41 条 · 罚款区间](数值规则.lean#L135) |
| [抚顺市堆场扬尘污染防治条例](原文/抚顺市堆场扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20) | 17 | [第 15 条 · 罚款区间](数值规则.lean#L148) |
| [抚顺市客运出租汽车管理条例](原文/抚顺市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741) | 45 | [第 32 条 · 罚款区间](数值规则.lean#L161) |
| [抚顺市技术市场管理条例](原文/抚顺市技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698) | 22 | [第 11 条 · 期限余量](数值规则.lean#L174) |
| [抚顺市排水管理条例](原文/抚顺市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L187) |
| [抚顺市政务数据资源共享开放条例](原文/抚顺市政务数据资源共享开放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db) | 31 | [第 21 条 · 期限余量](数值规则.lean#L200) |
| [抚顺市文明行为促进条例](原文/抚顺市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416) | 31 | [第 30 条 · 罚款区间](数值规则.lean#L216) |
| [抚顺市机动车停车条例](原文/抚顺市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca) | 34 | [第 33 条 · 罚款区间](数值规则.lean#L231) |
| [抚顺市森林资源保护条例](原文/抚顺市森林资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6) | 41 | [41](施行日期.lean#L1) |
| [抚顺市河道管理条例](原文/抚顺市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb) | 33 | [第 28 条 · 罚款区间](数值规则.lean#L244) |
| [抚顺市烟花爆竹燃放管理条例](原文/抚顺市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285910c81870) | 21 | [第 13 条 · 期限余量](数值规则.lean#L257) |
| [抚顺市物业管理条例](原文/抚顺市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514) | 72 | [第 22 条 · 期限余量](数值规则.lean#L270) |
| [抚顺市生活垃圾分类管理条例](原文/抚顺市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612) | 44 | [第 42 条 · 罚款区间](数值规则.lean#L283) |
| [抚顺市矿山地质环境保护条例](原文/抚顺市矿山地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73) | 27 | [第 22 条 · 罚款区间](数值规则.lean#L296) |
| [抚顺市职工劳动权益保障条例](原文/抚顺市职工劳动权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91) | 22 | [第 12 条 · 期限余量](数值规则.lean#L309) |
| [抚顺市节约能源条例](原文/抚顺市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L323) |
| [抚顺市非税收入管理条例](原文/抚顺市非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1) | 33 | [第 17 条 · 期限余量](数值规则.lean#L336) |
| [抚顺市体育市场管理条例](原文/抚顺市体育市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87) | 25 | — |
| [抚顺市促进旅游产业发展条例](原文/抚顺市促进旅游产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c) | 30 | — |
| [抚顺市促进民营经济发展条例](原文/抚顺市促进民营经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9) | 39 | — |
| [抚顺市居家养老服务条例](原文/抚顺市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5) | 42 | — |
| [抚顺市志愿服务条例](原文/抚顺市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8) | 26 | — |
| [抚顺市未成年人保护条例](原文/抚顺市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754) | 28 | — |
| [抚顺市机动车排气污染防治条例](原文/抚顺市机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ec9376d146f2) | 31 | — |
| [抚顺市殡葬管理条例](原文/抚顺市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3) | 39 | — |
| [抚顺市气象灾害防御条例](原文/抚顺市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b33896a017b343abb50046e) | 待核 | — |
| [抚顺市水土保持条例](原文/抚顺市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d) | 29 | — |
| [抚顺市法治宣传教育条例](原文/抚顺市法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370) | 21 | — |
| [抚顺市红色资源保护利用条例](原文/抚顺市红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1) | 37 | — |
| [抚顺市老年人权益保障条例](原文/抚顺市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1) | 33 | — |
| [抚顺市自主创新促进条例](原文/抚顺市自主创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc) | 40 | — |
