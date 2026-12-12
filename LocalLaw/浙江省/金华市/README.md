# 金华市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **24 件**。其中 24 件合计 **766 条**，0 件条数待核。已开始 20 件，含 19 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [金华市养犬管理规定](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f)

2018年6月29日市人大常委会通过，2018年7月27日省人大常委会批准。

> 第十条　饲养犬只的个人应当具有完全民事行为能力，在本市有固定居住场所。
> 个人在重点管理区内饲养犬只的，每一户籍和每一固定居住场所限养一只。个人饲养的母犬繁殖幼犬的，养犬人应当在幼犬出生后三个月内，将超过限养数量的犬只予以处理。
> 个人办理养犬登记的，应当提供下列材料：
> （一）个人身份证明和居民户口簿；
> （二）房产证明或者房屋租赁合同;
> （三）犬只的狂犬病免疫证明。
> 因辅助、导盲、导听等需要饲养大型服务犬的，还应当提供残疾证和服务犬的相关专业训练证明或者工作证明。

[第 10 条 · 第二款首句 · 查看 Lean 形式化](金华市养犬管理规定.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def withinLimits (byHousehold byResidence : Nat) : Prop :=
  byHousehold ≤ 1 ∧ byResidence ≤ 1

theorem oneMore (household residence : Nat) :
    withinLimits (household + 1) (residence + 1) ↔
      household = 0 ∧ residence = 0 := by
  unfold withinLimits
  omega

example : ¬ withinLimits 1 2 := by unfold withinLimits; omega
example : ¬ withinLimits 2 1 := by unfold withinLimits; omega
example : withinLimits 1 1 := by unfold withinLimits; omega
```

</details>

### [金华市火腿产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a)

索引公布日 2026-10-13。

> 第三十三条　本条例自2026年11月7日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261107 day

theorem boundary : ¬ started 20261106 ∧ started 20261107 := by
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
| [金华市养犬管理规定](原文/金华市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f) | 30 | [10](金华市养犬管理规定.lean#L16) |
| [金华两头乌猪产业发展促进条例](原文/金华两头乌猪产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L11) |
| [金华双龙风景名胜区条例](原文/金华双龙风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce) | 30 | [第 23 条 · 罚款区间](数值规则.lean#L24) |
| [金华市传统村落保护条例](原文/金华市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889) | 39 | [第 15 条 · 期限余量](数值规则.lean#L37) |
| [金华市农村生活垃圾分类管理条例](原文/金华市农村生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421) | 25 | [第 23 条 · 罚款区间](数值规则.lean#L54) |
| [金华市制定地方性法规条例](原文/金华市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001) | 69 | [第 51 条 · 期限余量](数值规则.lean#L67) |
| [金华市城市市容和环境卫生管理规定](原文/金华市城市市容和环境卫生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda) | 24 | [第 15 条 · 罚款区间](数值规则.lean#L80) |
| [金华市城市绿化条例](原文/金华市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432) | 43 | [第 20 条 · 期限余量](数值规则.lean#L94) |
| [金华市大气污染防治规定](原文/金华市大气污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318) | 27 | [第 20 条 · 罚款区间](数值规则.lean#L108) |
| [金华市居家养老服务条例](原文/金华市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L123) |
| [金华市文明行为促进条例](原文/金华市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc) | 39 | [第 34 条 · 罚款区间](数值规则.lean#L136) |
| [金华市水环境保护条例](原文/金华市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L149) |
| [金华市海绵城市规划建设管理条例](原文/金华市海绵城市规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1) | 26 | [第 22 条 · 罚款区间](数值规则.lean#L162) |
| [金华市火腿产业发展促进条例](原文/金华市火腿产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a) | 33 | [33](施行日期.lean#L1) |
| [金华市物业管理条例](原文/金华市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f) | 53 | [第 14 条 · 期限余量](数值规则.lean#L175) |
| [金华市电梯安全条例](原文/金华市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L190) |
| [金华市禁止销售燃放烟花爆竹管理规定](原文/金华市禁止销售燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91fd63e872f3) | 16 | [第 13 条 · 罚款区间](数值规则.lean#L203) |
| [金华市租赁厂房消防安全管理规定](原文/金华市租赁厂房消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb) | 12 | [第 11 条 · 罚款区间](数值规则.lean#L216) |
| [金华市红色资源保护利用条例](原文/金华市红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L232) |
| [金华市轨道交通运营管理条例](原文/金华市轨道交通运营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0) | 47 | [第 21 条 · 期限余量](数值规则.lean#L245) |
| [金华市“后陈经验”传承发展条例](原文/金华市“后陈经验”传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c) | 18 | — |
| [金华市企业科技创新促进条例](原文/金华市企业科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504) | 28 | — |
| [金华市婺剧保护传承发展条例](原文/金华市婺剧保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167) | 32 | — |
| [金华市无偿施救规定](原文/金华市无偿施救规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a60170603a4) | 10 | — |
