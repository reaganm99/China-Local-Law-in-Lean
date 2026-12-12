# 四平市地方性法规

[返回吉林省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **24 件**。其中 23 件合计 **523 条**，1 件条数待核。已开始 16 件，含 15 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [四平市市区住宅小区物业管理监督规定](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932)

国家库镜像公布日 2021-11-30，施行日 2022-01-01。

> 第十三条　建立健全物业管理监督机制：
> （一）实行物业服务备案制度。物业服务人应当自物业服务合同签订之日起十五日内，将物业服务合同报送街道办事处备案；街道办事处发现合同违反法律法规规定的，应当告知物业服务人和业主委员会；
> （二）实行物业服务巡查制度。物业管理机构、街道办事处及居民委员会每半年至少进行一次巡查，发现物业服务不及时、不到位等问题的及时通知物业服务人，并督促其整改；
> （三）实行物业违法投诉举报制度。相关主管部门应当在物业管理区域内显著位置公布联系单位、投诉举报电话，按照规定受理、调查投诉举报，并将处理结果答复投诉人、举报人；
> （四）实行物业服务满意度测评制度。市、区住房和城乡建设主管部门应当定期开展物业服务人满意度调查和测评，将结果向社会公示并纳入物业服务信用档案。

[第 13 条 · 物业服务巡查 · 查看 Lean 形式化](四平市市区住宅小区物业管理监督规定.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以半年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

### [四平玉米主食化产业促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e)

索引公布日 2025-09-29。

> 第二十一条　本条例自2025年10月1日起施行。

[第 21 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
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
| [四平市市区住宅小区物业管理监督规定](原文/四平市市区住宅小区物业管理监督规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932) | 17 | [13](四平市市区住宅小区物业管理监督规定.lean#L12) |
| [四平市乡村人居环境治理条例](原文/四平市乡村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1) | 25 | [第 23 条 · 罚款区间](数值规则.lean#L11) |
| [四平市人民代表大会常务委员会立法条例](原文/四平市人民代表大会常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131) | 43 | [第 29 条 · 期限余量](数值规则.lean#L24) |
| [四平市养犬管理条例](原文/四平市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792) | 30 | [第 10 条 · 期限余量](数值规则.lean#L37) |
| [四平市城乡规划监察条例](原文/四平市城乡规划监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad) | 19 | [第 9 条 · 期限余量](数值规则.lean#L50) |
| [四平市城市供热条例](原文/四平市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf) | 33 | [第 31 条 · 罚款区间](数值规则.lean#L63) |
| [四平市城市环境卫生条例](原文/四平市城市环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92) | 15 | [第 11 条 · 罚款区间](数值规则.lean#L76) |
| [四平市城市绿化条例](原文/四平市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L90) |
| [四平市小广告发布管理规定](原文/四平市小广告发布管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019410a6ba7748ec) | 10 | [第 7 条 · 罚款区间](数值规则.lean#L103) |
| [四平市市区挖掘管理条例](原文/四平市市区挖掘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da) | 23 | [第 21 条 · 罚款区间](数值规则.lean#L116) |
| [四平市市区饮用水水源地保护条例](原文/四平市市区饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97) | 24 | [第 19 条 · 罚款区间](数值规则.lean#L129) |
| [四平市机动车停车条例](原文/四平市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d) | 31 | [第 24 条 · 罚款区间](数值规则.lean#L142) |
| [四平市河道管理条例](原文/四平市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595) | 18 | [第 17 条 · 罚款区间](数值规则.lean#L155) |
| [四平市爱国卫生条例](原文/四平市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159) | 40 | [第 38 条 · 罚款区间](数值规则.lean#L172) |
| [四平市辽河流域协同保护条例](原文/四平市辽河流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c) | 19 | [第 13 条 · 罚款区间](数值规则.lean#L185) |
| [四平玉米主食化产业促进条例](原文/四平玉米主食化产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e) | 21 | [21](施行日期.lean#L1) |
| [四平市农田水网条例](原文/四平市农田水网条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a) | 10 | — |
| [四平市文明行为促进条例](原文/四平市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63) | 20 | — |
| [四平市海绵城市建设管理条例](原文/四平市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba) | 18 | — |
| [四平市物质文化遗产保护条例](原文/四平市物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1) | 24 | — |
| [四平市矛盾纠纷化解条例](原文/四平市矛盾纠纷化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d) | 18 | — |
| [四平市社会信用条例](原文/四平市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d0be895061ed) | 待核 | — |
| [四平市网络信息发布规定](原文/四平市网络信息发布规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810) | 15 | — |
| [四平市黑土地保护条例](原文/四平市黑土地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354) | 17 | — |
