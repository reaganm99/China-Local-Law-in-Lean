# 佛山市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **22 件**。其中 20 件合计 **796 条**，2 件条数待核。已开始 14 件，含 13 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [佛山市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f)

按索引 2024-08-09 公布版本，2024-08-09 施行。

> 第四十一条　列入市人民代表大会常务委员会会议议程的地方性法规案，常务委员会有关工作机构应当将法规草案及其起草、修改的说明等在互联网等媒体上公布征求意见，重要的地方性法规案还应当在本行政区域发行的报纸上全文公布征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
> 除前款规定的形式外，征求意见可以采取书面发送、召开座谈会、论证会、听证会，实地调研和委托社情民意调查机构调查等多种形式。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅材料。
> 地方性法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门、人民代表大会代表等方面的意见。论证情况应当向常务委员会报告。
> 地方性法规案有关问题存在重大意见分歧或者涉及利益关系重大调整，需要进行听证的，应当召开听证会，听取有关基层和群体代表、部门、人民团体、专家、人民代表大会代表和社会有关方面的意见。听证情况应当向常务委员会报告。

[第 41 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](佛山市制定地方性法规条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [佛山市批发市场消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2)

索引公布日 2026-10-19。

> 第二十四条　本规定自2026年11月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [佛山市制定地方性法规条例](原文/佛山市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f) | 63 | [41](佛山市制定地方性法规条例.lean#L13) |
| [佛山市住宅物业管理条例](原文/佛山市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965) | 78 | [第 41 条 · 期限余量](数值规则.lean#L11) |
| [佛山市养犬管理条例](原文/佛山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4) | 56 | [第 15 条 · 期限余量](数值规则.lean#L25) |
| [佛山市历史文化街区和历史建筑保护条例](原文/佛山市历史文化街区和历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957) | 55 | [第 16 条 · 期限余量](数值规则.lean#L38) |
| [佛山市工业固体废物污染环境防治条例](原文/佛山市工业固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L54) |
| [佛山市市场主体服务条例](原文/佛山市市场主体服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d) | 36 | [第 31 条 · 期限余量](数值规则.lean#L67) |
| [佛山市广府菜传承发展条例](原文/佛山市广府菜传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4) | 19 | [第 10 条 · 期限余量](数值规则.lean#L81) |
| [佛山市扬尘污染防治条例](原文/佛山市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L95) |
| [佛山市批发市场消防安全管理规定](原文/佛山市批发市场消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2) | 24 | [24](施行日期.lean#L1) |
| [佛山市排水管理条例](原文/佛山市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b) | 40 | [第 19 条 · 期限余量](数值规则.lean#L108) |
| [佛山市河涌水污染防治条例](原文/佛山市河涌水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31) | 37 | [第 36 条 · 罚款区间](数值规则.lean#L121) |
| [佛山市窨井盖安全管理条例](原文/佛山市窨井盖安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad) | 19 | [第 10 条 · 期限余量](数值规则.lean#L134) |
| [佛山市经营性自建房使用安全管理条例](原文/佛山市经营性自建房使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e) | 31 | [第 16 条 · 期限余量](数值规则.lean#L147) |
| [佛山市非户籍人口居住登记条例](原文/佛山市非户籍人口居住登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300) | 30 | [第 11 条 · 期限余量](数值规则.lean#L160) |
| [佛山市养老服务条例](原文/佛山市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce) | 71 | — |
| [佛山市城市轨道交通管理条例](原文/佛山市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f95688f4229b) | 待核 | — |
| [佛山市文明行为促进条例](原文/佛山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff) | 42 | — |
| [佛山市机动车和非道路移动机械排气污染防治条例](原文/佛山市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bdbd9bc5a3019) | 待核 | — |
| [佛山市残疾人保障条例](原文/佛山市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c) | 51 | — |
| [佛山市治理货物运输车辆超限超载条例](原文/佛山市治理货物运输车辆超限超载条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915) | 32 | — |
| [佛山市海绵城市建设管理条例](原文/佛山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9) | 22 | — |
| [佛山市矛盾纠纷多元化解条例](原文/佛山市矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489) | 24 | — |
