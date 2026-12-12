# 阜阳市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 17 件合计 **591 条**，1 件条数待核。已开始 15 件，含 14 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [阜阳市城镇燃气管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff)

国家库镜像公布日 2020-11-02，施行日 2020-12-01。

> 第十九条　管道燃气经营企业除遵守本条例第十八条规定外，还应当遵守下列规定：
> （一）按照燃气发展规划和燃气用户需求，制定并实施中长期发展规划和年度经营计划；
> （二）履行普遍服务的义务，向社会公布管道燃气安装、改装条件；
> （三）对燃气用户设施每年至少检查两次，发现安全隐患的，应当及时处理；发现用户违反安全用气规定的，应当予以劝告，不听劝告的，应当向燃气管理、应急管理等有关部门报告；
> （四）因施工、检修等原因确需对用户进行降压或者暂停供气的，应当提前四十八小时通知燃气用户并公告；因突发事故降压或者暂停供气的，应当及时采取紧急措施，通知燃气用户并报告燃气管理部门。引起停止供气的原因消除后，应当尽快恢复供气，恢复供气前应当及时通知燃气用户，恢复供气应当在八时至二十时之间进行。

[第 19 条 · 用户设施检查 · 查看 Lean 形式化](阜阳市城镇燃气管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 2 ≤ count

def shortfall (count : Nat) : Nat := 2 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 2 := by decide
example : ¬ meetsMinimum 1 := by unfold meetsMinimum; decide
example : meetsMinimum 2 := by unfold meetsMinimum; decide
example : shortfall 3 = 0 := by decide
```

</details>

### [阜阳市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36)

索引公布日 2025-12-03。

> 第二十一条　本条例自2026年1月1日起施行。

[第 21 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [阜阳市城镇燃气管理条例](原文/阜阳市城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff) | 50 | [19](阜阳市城镇燃气管理条例.lean#L12) |
| [阜阳市人民代表大会及其常务委员会立法程序规定](原文/阜阳市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf) | 34 | [第 26 条 · 期限余量](数值规则.lean#L11) |
| [阜阳市住宅小区物业管理条例](原文/阜阳市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378) | 42 | [第 19 条 · 期限余量](数值规则.lean#L24) |
| [阜阳市养犬管理条例](原文/阜阳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f) | 33 | [第 16 条 · 期限余量](数值规则.lean#L39) |
| [阜阳市地下水保护条例](原文/阜阳市地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e) | 41 | [第 33 条 · 罚款区间](数值规则.lean#L56) |
| [阜阳市城市市容和环境卫生管理条例](原文/阜阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61) | 46 | [第 41 条 · 罚款区间](数值规则.lean#L69) |
| [阜阳市城市排水与污水处理条例](原文/阜阳市城市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06) | 40 | [第 17 条 · 期限余量](数值规则.lean#L84) |
| [阜阳市城市绿化条例](原文/阜阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c) | 37 | [第 33 条 · 罚款区间](数值规则.lean#L104) |
| [阜阳市消防安全管理规定](原文/阜阳市消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda) | 22 | [第 17 条 · 罚款区间](数值规则.lean#L126) |
| [阜阳市燃放烟花爆竹和大盘香管理条例](原文/阜阳市燃放烟花爆竹和大盘香管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557) | 20 | [第 17 条 · 罚款区间](数值规则.lean#L141) |
| [阜阳市生活垃圾管理条例](原文/阜阳市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38) | 43 | [第 39 条 · 罚款区间](数值规则.lean#L154) |
| [阜阳市电梯安全管理规定](原文/阜阳市电梯安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3) | 21 | [第 16 条 · 罚款区间](数值规则.lean#L167) |
| [阜阳市非物质文化遗产保护条例](原文/阜阳市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36) | 21 | [21](施行日期.lean#L1) |
| [阜阳市餐饮服务从业人员佩戴口罩规定](原文/阜阳市餐饮服务从业人员佩戴口罩规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f6f03911ebe) | 9 | [第 8 条 · 罚款区间](数值规则.lean#L188) |
| [阜阳市饮用水水源保护条例](原文/阜阳市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65) | 39 | [第 31 条 · 罚款区间](数值规则.lean#L201) |
| [阜阳市优化营商环境条例](原文/阜阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9) | 50 | — |
| [阜阳市停车场建设与管理条例](原文/阜阳市停车场建设与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844fa1f5bc3622) | 待核 | — |
| [阜阳市文明行为促进条例](原文/阜阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded) | 43 | — |
