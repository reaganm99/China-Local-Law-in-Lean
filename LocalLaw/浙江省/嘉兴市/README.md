# 嘉兴市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **24 件**。其中 21 件合计 **560 条**，3 件条数待核。已开始 15 件，含 14 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [嘉兴市居家养老服务条例](https://www.jxrenda.gov.cn/dflf/fgqw/202503/t20250306_3112086.shtml)

2023年12月28日市人大常委会通过，2024年3月29日省人大常委会批准。

> 第十一条　新建住宅小区的居家养老服务用房应当按照套内建筑面积不少于该项目总建筑面积的千分之二，且每百户不少于二十平方米的标准集中配套建设，并与住宅小区同步规划、同步建设、同步验收、同步交付。自然资源和规划部门应当在规划条件或者相关文件中明确居家养老服务用房的建设要求、建筑面积等内容。
> 已建成住宅小区的居家养老服务用房应当按照套内建筑面积不少于该项目总建筑面积的千分之二，且每百户不少于二十平方米的标准集中配置；未达到配置标准的，县（市、区）人民政府应当通过补建、购置、置换、租赁等方式，在本条例施行后三年内配置到位。
> 鼓励以社区为单元统筹若干个住宅小区的配套建设指标，就近就便集中配置居家养老服务用房，每处不少于二百平方米。
> 鼓励农村集体经济组织依法使用集体土地为本组织成员建设非营利性居家养老服务用房。

[第 11 条 · 第一款首句中的面积标准 · 查看 Lean 形式化](嘉兴市居家养老服务条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsArea (total hundreds inside : Nat) : Prop :=
  total * 2 ≤ inside * 1000 ∧ hundreds * 20 ≤ inside

theorem stricterThreshold (total hundreds inside : Nat) :
    meetsArea total hundreds inside ↔
    if hundreds * 10000 ≤ total then total * 2 ≤ inside * 1000
    else hundreds * 20 ≤ inside := by
  unfold meetsArea
  split <;> omega

example : meetsArea 30000 3 60 := by unfold meetsArea; omega
example : ¬ meetsArea 30001 3 60 := by unfold meetsArea; omega
example : ¬ meetsArea 20000 3 40 := by unfold meetsArea; omega
```

</details>

### [嘉兴市机动车停车场条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348)

索引公布日 2026-08-05。

> 第十八条　本条例自2026年9月1日起施行。

[第 18 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [嘉兴市居家养老服务条例](原文/嘉兴市居家养老服务条例.md) | [法源](https://www.jxrenda.gov.cn/dflf/fgqw/202503/t20250306_3112086.shtml) | 37 | [11](嘉兴市居家养老服务条例.lean#L14) |
| [嘉兴市住宅物业管理条例](原文/嘉兴市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9) | 43 | [第 13 条 · 期限余量](数值规则.lean#L11) |
| [嘉兴市住房租赁管理若干规定](原文/嘉兴市住房租赁管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae) | 14 | [第 13 条 · 罚款区间](数值规则.lean#L24) |
| [嘉兴市全民健身服务保障条例](原文/嘉兴市全民健身服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8) | 27 | [第 25 条 · 罚款区间](数值规则.lean#L37) |
| [嘉兴市养犬管理条例](原文/嘉兴市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc) | 28 | [第 12 条 · 期限余量](数值规则.lean#L52) |
| [嘉兴市制定地方性法规条例](原文/嘉兴市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58) | 62 | [第 49 条 · 期限余量](数值规则.lean#L66) |
| [嘉兴市南湖保护条例](原文/嘉兴市南湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1) | 32 | [第 25 条 · 罚款区间](数值规则.lean#L79) |
| [嘉兴市危险化学品安全管理条例](原文/嘉兴市危险化学品安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a) | 20 | [第 19 条 · 罚款区间](数值规则.lean#L92) |
| [嘉兴市城市绿化条例](原文/嘉兴市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16) | 21 | [第 18 条 · 罚款区间](数值规则.lean#L105) |
| [嘉兴市大运河世界文化遗产保护条例](原文/嘉兴市大运河世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6) | 22 | [第 18 条 · 罚款区间](数值规则.lean#L118) |
| [嘉兴市文明行为促进条例](原文/嘉兴市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L131) |
| [嘉兴市机动车停车场条例](原文/嘉兴市机动车停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348) | 18 | [18](施行日期.lean#L1) |
| [嘉兴市秸秆露天禁烧和综合利用条例](原文/嘉兴市秸秆露天禁烧和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c) | 22 | [第 18 条 · 罚款区间](数值规则.lean#L144) |
| [嘉兴市西塘古镇保护条例](原文/嘉兴市西塘古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787) | 21 | [第 19 条 · 罚款区间](数值规则.lean#L157) |
| [嘉兴市餐饮业油烟管理办法](原文/嘉兴市餐饮业油烟管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc) | 17 | [第 14 条 · 罚款区间](数值规则.lean#L170) |
| [嘉兴市儿童友好城市建设促进条例](原文/嘉兴市儿童友好城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3) | 33 | — |
| [嘉兴市公共文化服务均衡发展促进条例](原文/嘉兴市公共文化服务均衡发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717) | 25 | — |
| [嘉兴市城乡网格化服务管理条例](原文/嘉兴市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381) | 26 | — |
| [嘉兴市建筑垃圾管理条例](原文/嘉兴市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b80770179633db80e2432) | 待核 | — |
| [嘉兴市户外广告和招牌设置条例](原文/嘉兴市户外广告和招牌设置条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c55ea4e80d37) | 待核 | — |
| [嘉兴市智能网联车辆道路测试与应用促进条例](原文/嘉兴市智能网联车辆道路测试与应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83) | 30 | — |
| [嘉兴市生活垃圾分类管理条例](原文/嘉兴市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d097430017d0ccb544504a7) | 待核 | — |
| [嘉兴市科创金融促进条例](原文/嘉兴市科创金融促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b) | 22 | — |
| [嘉兴市综合查一次若干规定](原文/嘉兴市综合查一次若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca) | 14 | — |
