# 本溪市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **43 件**。其中 40 件合计 **1,514 条**，3 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [本溪市水利工程管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd)

索引公布日 2026-04-11。

> 第二十一条　本条例自2026年6月1日起施行。

[第 21 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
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
| [本溪市水利工程管理条例](原文/本溪市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd) | 21 | [21](施行日期.lean#L1) |
| [本溪市中小企业促进条例](原文/本溪市中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde) | 40 | — |
| [本溪市中心城区山体保护条例](原文/本溪市中心城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c) | 32 | — |
| [本溪市人参产业发展条例](原文/本溪市人参产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282978956c50) | 待核 | — |
| [本溪市人民代表大会常务委员会讨论、决定重大事项的规定](原文/本溪市人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db) | 23 | — |
| [本溪市住房公积金管理条例](原文/本溪市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747c19165d0b85) | 待核 | — |
| [本溪市公共场所禁止吸烟规定](原文/本溪市公共场所禁止吸烟规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f) | 13 | — |
| [本溪市制定地方性法规程序规定](原文/本溪市制定地方性法规程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de) | 40 | — |
| [本溪市城市供水用水条例](原文/本溪市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc) | 51 | — |
| [本溪市城市供热管理条例](原文/本溪市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b) | 36 | — |
| [本溪市城市公共交通条例](原文/本溪市城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491) | 46 | — |
| [本溪市城市市容和环境卫生管理条例](原文/本溪市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946) | 38 | — |
| [本溪市城市房产管理条例](原文/本溪市城市房产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac) | 47 | — |
| [本溪市城市房屋室内装饰装修管理条例](原文/本溪市城市房屋室内装饰装修管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1) | 45 | — |
| [本溪市城市机动车停放管理条例](原文/本溪市城市机动车停放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1) | 44 | — |
| [本溪市城市绿化管理条例](原文/本溪市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b) | 33 | — |
| [本溪市城市规划管理条例](原文/本溪市城市规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124) | 58 | — |
| [本溪市太子河景区管理条例](原文/本溪市太子河景区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172) | 26 | — |
| [本溪市安全生产条例](原文/本溪市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69) | 39 | — |
| [本溪市就业促进条例](原文/本溪市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e) | 49 | — |
| [本溪市市政设施管理条例](原文/本溪市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0) | 52 | — |
| [本溪市文明行为促进条例](原文/本溪市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1) | 32 | — |
| [本溪市旅游促进条例](原文/本溪市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c1826392) | 待核 | — |
| [本溪市枫树保护条例](原文/本溪市枫树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d) | 22 | — |
| [本溪市森林资源流转条例](原文/本溪市森林资源流转条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a) | 24 | — |
| [本溪市森林采伐更新管理条例](原文/本溪市森林采伐更新管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a) | 26 | — |
| [本溪市残疾人保障条例](原文/本溪市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee) | 42 | — |
| [本溪市殡葬管理条例](原文/本溪市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d) | 52 | — |
| [本溪市气象灾害防御条例](原文/本溪市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38) | 37 | — |
| [本溪市水污染防治条例](原文/本溪市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8) | 64 | — |
| [本溪市法治宣传教育条例](原文/本溪市法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80) | 20 | — |
| [本溪市物业管理条例](原文/本溪市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868) | 64 | — |
| [本溪市生态立市条例](原文/本溪市生态立市条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07) | 63 | — |
| [本溪市生活垃圾分类管理条例](原文/本溪市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a) | 41 | — |
| [本溪市电力设施保护条例](原文/本溪市电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8) | 30 | — |
| [本溪市科学技术进步条例](原文/本溪市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55) | 48 | — |
| [本溪市红色资源保护和传承条例](原文/本溪市红色资源保护和传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118) | 27 | — |
| [本溪市绿色矿山建设条例](原文/本溪市绿色矿山建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa) | 35 | — |
| [本溪市观音阁水库饮用水水源保护条例](原文/本溪市观音阁水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205) | 38 | — |
| [本溪市野生鱼类保护条例](原文/本溪市野生鱼类保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9) | 18 | — |
| [本溪市非税收入管理条例](原文/本溪市非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2) | 32 | — |
| [本溪湖工业遗产群保护条例](原文/本溪湖工业遗产群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f) | 34 | — |
| [本溪环城国家森林公园管理条例](原文/本溪环城国家森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf) | 32 | — |
