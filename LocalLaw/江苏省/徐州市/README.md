# 徐州市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **63 件**。其中 63 件合计 **2,564 条**，0 件条数待核。已开始 51 件，含 50 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [徐州市集中供热条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202508/t20250805_1191906.shtml)

2025年6月27日修订，2025年7月30日江苏省人大常委会批准。

> 第二十四条　已具备供热条件的住宅小区，用热户数达到小区总户数百分之四十以上的，供热企业应当供热。未达到上述标准的，由供用热双方依法协商达成一致后，可以供热。

[第 24 条 · 全条 · 查看 Lean 形式化](徐州市集中供热条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Result where
  | must | may | undetermined | invalid
  deriving DecidableEq, Repr

def classify (total users : Nat) (agreed : Bool) : Result :=
  if total = 0 ∨ total < users then .invalid
  else if 40 * total ≤ 100 * users then .must
  else if agreed then .may else .undetermined

theorem must_iff (total users : Nat) (agreed : Bool)
    (ht : 0 < total) (hu : users ≤ total) :
    classify total users agreed = .must ↔ (2 * total + 4) / 5 ≤ users := by
  unfold classify
  rw [if_neg (by omega)]
  split
  · simp <;> omega
  · cases agreed <;> simp <;> omega

example : classify 100 40 false = .must := by decide
example : classify 101 40 true = .may ∧ classify 101 40 false = .undetermined := by decide
example : classify 101 41 false = .must ∧ classify 0 0 true = .invalid := by decide
```

</details>

### [徐州市青年发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8)

索引公布日 2026-10-20。

> 第四十二条　本条例自2026年12月1日起施行。

[第 42 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [徐州市集中供热条例](原文/徐州市集中供热条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202508/t20250805_1191906.shtml) | 44 | [24](徐州市集中供热条例.lean#L16) |
| [徐州市云龙湖风景名胜区条例](原文/徐州市云龙湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939) | 40 | [第 36 条 · 罚款区间](数值规则.lean#L11) |
| [徐州市人大常委会关于办理市人大代表建议、批评和意见的办法](原文/徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655) | 23 | [第 11 条 · 期限余量](数值规则.lean#L24) |
| [徐州市人民代表大会常务委员会执法检查办法](原文/徐州市人民代表大会常务委员会执法检查办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1) | 24 | [第 9 条 · 期限余量](数值规则.lean#L38) |
| [徐州市住宅物业管理条例](原文/徐州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275) | 81 | [第 43 条 · 期限余量](数值规则.lean#L51) |
| [徐州市停车场管理条例](原文/徐州市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75) | 41 | [第 19 条 · 期限余量](数值规则.lean#L65) |
| [徐州市养犬管理条例](原文/徐州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9) | 39 | [第 24 条 · 期限余量](数值规则.lean#L86) |
| [徐州市农业机械安全监督管理条例](原文/徐州市农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b) | 25 | [第 9 条 · 期限余量](数值规则.lean#L99) |
| [徐州市农村公路保护条例](原文/徐州市农村公路保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72) | 28 | [第 24 条 · 罚款区间](数值规则.lean#L113) |
| [徐州市出租汽车客运条例](原文/徐州市出租汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709) | 59 | [第 44 条 · 期限余量](数值规则.lean#L126) |
| [徐州市制定地方性法规条例](原文/徐州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3) | 72 | [第 56 条 · 期限余量](数值规则.lean#L142) |
| [徐州市历史文化名城保护条例](原文/徐州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a) | 62 | [第 14 条 · 期限余量](数值规则.lean#L157) |
| [徐州市地下水资源管理条例](原文/徐州市地下水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96) | 23 | [第 21 条 · 罚款区间](数值规则.lean#L171) |
| [徐州市地名管理条例](原文/徐州市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1) | 32 | [第 18 条 · 期限余量](数值规则.lean#L184) |
| [徐州市城乡供水条例](原文/徐州市城乡供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d) | 54 | [第 36 条 · 期限余量](数值规则.lean#L197) |
| [徐州市城乡规划条例](原文/徐州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8) | 57 | [第 16 条 · 期限余量](数值规则.lean#L211) |
| [徐州市城市地下空间开发利用管理条例](原文/徐州市城市地下空间开发利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8) | 52 | [第 49 条 · 罚款区间](数值规则.lean#L226) |
| [徐州市城市市容和环境卫生管理条例](原文/徐州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37) | 44 | [第 34 条 · 罚款区间](数值规则.lean#L244) |
| [徐州市城市建筑外立面管理条例](原文/徐州市城市建筑外立面管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344) | 23 | [第 20 条 · 罚款区间](数值规则.lean#L257) |
| [徐州市城市绿化条例](原文/徐州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92) | 50 | [第 39 条 · 期限余量](数值规则.lean#L272) |
| [徐州市城市重点绿地保护条例](原文/徐州市城市重点绿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1) | 19 | [第 15 条 · 罚款区间](数值规则.lean#L285) |
| [徐州市堤坝管理条例](原文/徐州市堤坝管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a) | 22 | [第 19 条 · 罚款区间](数值规则.lean#L299) |
| [徐州市学前教育管理条例](原文/徐州市学前教育管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336) | 30 | [第 12 条 · 期限余量](数值规则.lean#L313) |
| [徐州市安全生产条例](原文/徐州市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f) | 50 | [第 46 条 · 罚款区间](数值规则.lean#L328) |
| [徐州市山林资源保护条例](原文/徐州市山林资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c) | 27 | [第 21 条 · 罚款区间](数值规则.lean#L341) |
| [徐州市工会劳动法律监督条例](原文/徐州市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a) | 25 | [第 15 条 · 期限余量](数值规则.lean#L360) |
| [徐州市市区农贸市场管理条例](原文/徐州市市区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9) | 33 | [第 31 条 · 罚款区间](数值规则.lean#L375) |
| [徐州市市容和环境卫生管理条例](原文/徐州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59) | 52 | [第 20 条 · 罚款区间](数值规则.lean#L388) |
| [徐州市建筑垃圾管理条例](原文/徐州市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L405) |
| [徐州市建筑装饰装修条例](原文/徐州市建筑装饰装修条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce) | 36 | [第 19 条 · 期限余量](数值规则.lean#L418) |
| [徐州市快递条例](原文/徐州市快递条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541) | 51 | [第 31 条 · 期限余量](数值规则.lean#L431) |
| [徐州市房屋使用安全管理条例](原文/徐州市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34) | 52 | [第 46 条 · 罚款区间](数值规则.lean#L445) |
| [徐州市扬尘污染防治条例](原文/徐州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c) | 51 | [第 48 条 · 罚款区间](数值规则.lean#L458) |
| [徐州市排水与污水处理条例](原文/徐州市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b) | 45 | [第 16 条 · 期限余量](数值规则.lean#L471) |
| [徐州市旅游条例](原文/徐州市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95) | 58 | [第 28 条 · 期限余量](数值规则.lean#L484) |
| [徐州市无偿献血条例](原文/徐州市无偿献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60) | 34 | [第 32 条 · 罚款区间](数值规则.lean#L498) |
| [徐州市景区土地和建筑物管理条例](原文/徐州市景区土地和建筑物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564) | 18 | [第 16 条 · 罚款区间](数值规则.lean#L511) |
| [徐州市村集体经济组织财务管理条例](原文/徐州市村集体经济组织财务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01) | 35 | [第 27 条 · 期限余量](数值规则.lean#L524) |
| [徐州市档案条例](原文/徐州市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad) | 23 | [第 22 条 · 罚款区间](数值规则.lean#L538) |
| [徐州市水路交通运输条例](原文/徐州市水路交通运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e) | 55 | [第 51 条 · 罚款区间](数值规则.lean#L554) |
| [徐州市河湖管理条例](原文/徐州市河湖管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1) | 55 | [第 51 条 · 罚款区间](数值规则.lean#L569) |
| [徐州市河道采砂管理条例](原文/徐州市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0) | 24 | [第 19 条 · 罚款区间](数值规则.lean#L582) |
| [徐州市消防条例](原文/徐州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88) | 61 | [第 51 条 · 罚款区间](数值规则.lean#L601) |
| [徐州市爱国卫生管理条例](原文/徐州市爱国卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b) | 34 | [第 29 条 · 罚款区间](数值规则.lean#L614) |
| [徐州市生活垃圾管理条例](原文/徐州市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160) | 51 | [第 46 条 · 罚款区间](数值规则.lean#L634) |
| [徐州市电梯安全管理条例](原文/徐州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8) | 55 | [第 31 条 · 期限余量](数值规则.lean#L647) |
| [徐州市节约用水条例](原文/徐州市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6) | 46 | [第 11 条 · 期限余量](数值规则.lean#L660) |
| [徐州市行政执法监督条例](原文/徐州市行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332) | 28 | [第 24 条 · 期限余量](数值规则.lean#L676) |
| [徐州市轨道交通条例](原文/徐州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e) | 57 | [第 53 条 · 罚款区间](数值规则.lean#L689) |
| [徐州市青年发展促进条例](原文/徐州市青年发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8) | 42 | [42](施行日期.lean#L1) |
| [徐州市骆马湖水环境保护条例](原文/徐州市骆马湖水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L702) |
| [徐州市公共体育设施条例](原文/徐州市公共体育设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f) | 23 | — |
| [徐州市城乡网格化服务管理条例](原文/徐州市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1) | 32 | — |
| [徐州市基础教育促进条例](原文/徐州市基础教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88) | 52 | — |
| [徐州市数据条例](原文/徐州市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a) | 53 | — |
| [徐州市文明行为促进条例](原文/徐州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315) | 43 | — |
| [徐州市残疾人保障条例](原文/徐州市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3) | 30 | — |
| [徐州市消防救援条例](原文/徐州市消防救援条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920) | 36 | — |
| [徐州市淮海战役红色资源保护条例](原文/徐州市淮海战役红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7) | 57 | — |
| [徐州市矛盾纠纷预防化解条例](原文/徐州市矛盾纠纷预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37) | 54 | — |
| [徐州市老年教育条例](原文/徐州市老年教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f) | 21 | — |
| [徐州市质量促进条例](原文/徐州市质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b) | 28 | — |
| [徐州观音国际机场净空和电磁环境保护条例](原文/徐州观音国际机场净空和电磁环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf) | 20 | — |
