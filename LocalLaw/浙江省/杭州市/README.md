# 杭州市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **107 件**。其中 106 件合计 **4,401 条**，1 件条数待核。已开始 74 件，含 74 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [杭州市城市轨道交通管理条例](https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=67161)

2018年10月30日市人大常委会通过，11月30日省人大常委会批准，2019年3月1日起施行。

> 第三十七条　乘客应当购票或者持有效证件乘车，并接受城市轨道交通运营单位查验。乘客超程乘车的，应当补交超过部分的票款。乘客无票、持无效车票、冒用他人乘车证件或者持伪造证件乘车的，运营单位可以按照线网单程最高票价补收票款。
> 以冒用他人证件、使用伪造证件或者其他方式逃票三次（含）以上的，逃票信息按照规定纳入市公共信用信息系统。

[第 37 条 · 第一款中段 · 查看 Lean 形式化](杭州市城市轨道交通管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十七条第一款，限于超程乘车。已由适用票价规则确定应付总额和已付金额，
单位为分。假设超出部分按两者之差计算。其他无票、无效票等情形另行判断。 -/
def extra (due paid : Nat) : Nat := due - paid

theorem paidPlusDifference (due paid : Nat) (h : paid ≤ due) :
    paid + extra due paid = due := by
  unfold extra
  omega

example : extra 600 400 = 200 := by decide
```

</details>

> 第三十八条　设施设备发生故障影响城市轨道交通正常运营的，城市轨道交通运营单位应当及时予以排除；暂时无法恢复运营的，应当及时组织乘客换乘或者疏散，并向市交通运输主管部门报告。

[第 38 条 · 后半段 · 查看 Lean 形式化](杭州市城市轨道交通管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十八条后半段。假设设施设备故障已经影响正常运营，且暂时无法恢复。
transfer、evacuate 表示及时组织换乘或疏散，report 表示向市交通运输主管部门报告。
不判断运营能否恢复，以及是否履行前半段排除故障的要求。 -/
def responded (transfer evacuate report : Prop) : Prop :=
  (transfer ∨ evacuate) ∧ report

theorem responseFailure (transfer evacuate report : Prop) :
    ¬ responded transfer evacuate report ↔ (¬ transfer ∧ ¬ evacuate) ∨ ¬ report := by
  unfold responded
  by_cases h : report <;> simp [h]

example : ¬ responded True False False := by simp [responded]
example : ¬ responded False False True := by simp [responded]
```

</details>

### [杭州市机关运行资产管理规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85)

索引公布日 2026-08-12。

> 第二十九条　本规定自2026年10月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [杭州市城市轨道交通管理条例](原文/杭州市城市轨道交通管理条例.md) | [法源](https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=67161) | 67 | [37](杭州市城市轨道交通管理条例.lean#L11) · [38](杭州市城市轨道交通管理条例.lean#L27) |
| [杭州市乡村建设条例](原文/杭州市乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a) | 57 | [第 54 条 · 罚款区间](数值规则.lean#L11) |
| [杭州市交通建设工程监督管理条例](原文/杭州市交通建设工程监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886) | 48 | [第 7 条 · 期限余量](数值规则.lean#L24) |
| [杭州市企业工资集体协商条例](原文/杭州市企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05) | 52 | [第 24 条 · 期限余量](数值规则.lean#L38) |
| [杭州市全民健身条例](原文/杭州市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L52) |
| [杭州市公共场所控制吸烟条例](原文/杭州市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f) | 35 | [第 27 条 · 罚款区间](数值规则.lean#L65) |
| [杭州市公共汽车客运管理条例](原文/杭州市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79) | 63 | [第 53 条 · 期限余量](数值规则.lean#L78) |
| [杭州市公园管理条例](原文/杭州市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9) | 40 | [第 32 条 · 罚款区间](数值规则.lean#L92) |
| [杭州市公路条例](原文/杭州市公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95) | 45 | [第 25 条 · 期限余量](数值规则.lean#L105) |
| [杭州市农村公路条例](原文/杭州市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c) | 49 | [第 44 条 · 罚款区间](数值规则.lean#L118) |
| [杭州市农村集体经济组织财务管理规定](原文/杭州市农村集体经济组织财务管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe) | 21 | [第 13 条 · 期限余量](数值规则.lean#L131) |
| [杭州市历史文化名城保护条例](原文/杭州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b) | 55 | [第 53 条 · 罚款区间](数值规则.lean#L146) |
| [杭州市国有土地上房屋征收与补偿条例](原文/杭州市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803) | 46 | [第 23 条 · 期限余量](数值规则.lean#L159) |
| [杭州市土地管理规定](原文/杭州市土地管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d) | 45 | [第 39 条 · 罚款区间](数值规则.lean#L173) |
| [杭州市地名管理办法](原文/杭州市地名管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5) | 43 | [第 22 条 · 期限余量](数值规则.lean#L186) |
| [杭州市城乡规划条例](原文/杭州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306) | 54 | [第 45 条 · 期限余量](数值规则.lean#L200) |
| [杭州市城市供水管理条例](原文/杭州市城市供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89) | 58 | [第 52 条 · 罚款区间](数值规则.lean#L214) |
| [杭州市城市地下管线建设管理条例](原文/杭州市城市地下管线建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79) | 46 | [第 41 条 · 罚款区间](数值规则.lean#L234) |
| [杭州市城市房地产开发经营管理若干规定](原文/杭州市城市房地产开发经营管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10) | 22 | [第 5 条 · 期限余量](数值规则.lean#L247) |
| [杭州市城市绿化管理条例](原文/杭州市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339) | 45 | [第 33 条 · 罚款区间](数值规则.lean#L260) |
| [杭州市大型群众性活动安全管理规定](原文/杭州市大型群众性活动安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371) | 25 | [第 12 条 · 期限余量](数值规则.lean#L273) |
| [杭州市大运河世界文化遗产保护条例](原文/杭州市大运河世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae) | 36 | [第 17 条 · 期限余量](数值规则.lean#L289) |
| [杭州市学前教育促进条例](原文/杭州市学前教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d) | 56 | [第 15 条 · 期限余量](数值规则.lean#L303) |
| [杭州市安全生产监督管理条例](原文/杭州市安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e) | 55 | [第 48 条 · 罚款区间](数值规则.lean#L318) |
| [杭州市客运出租汽车管理条例](原文/杭州市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b) | 57 | [第 16 条 · 期限余量](数值规则.lean#L331) |
| [杭州市富阳新登古城墙保护条例](原文/杭州市富阳新登古城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5) | 29 | [第 28 条 · 罚款区间](数值规则.lean#L349) |
| [杭州市居住区配套设施建设管理条例](原文/杭州市居住区配套设施建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L363) |
| [杭州市居家养老服务条例](原文/杭州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf) | 50 | [第 46 条 · 罚款区间](数值规则.lean#L377) |
| [杭州市工会劳动法律监督条例](原文/杭州市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d) | 23 | [第 16 条 · 期限余量](数值规则.lean#L390) |
| [杭州市市政设施管理条例](原文/杭州市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a) | 49 | [第 47 条 · 罚款区间](数值规则.lean#L405) |
| [杭州市建筑垃圾管理条例](原文/杭州市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388) | 50 | [第 47 条 · 罚款区间](数值规则.lean#L423) |
| [杭州市建设工程施工安全管理条例](原文/杭州市建设工程施工安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62) | 52 | [第 44 条 · 罚款区间](数值规则.lean#L436) |
| [杭州市建设工程消防管理规定](原文/杭州市建设工程消防管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632) | 20 | [第 17 条 · 罚款区间](数值规则.lean#L449) |
| [杭州市征收集体所有土地房屋补偿条例](原文/杭州市征收集体所有土地房屋补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20) | 34 | [第 28 条 · 罚款区间](数值规则.lean#L462) |
| [杭州市慈善促进条例](原文/杭州市慈善促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f) | 25 | [第 24 条 · 罚款区间](数值规则.lean#L475) |
| [杭州市户外广告设施和招牌指示牌管理条例](原文/杭州市户外广告设施和招牌指示牌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c) | 44 | [第 25 条 · 期限余量](数值规则.lean#L488) |
| [杭州市房屋使用安全管理条例](原文/杭州市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f) | 45 | [第 23 条 · 期限余量](数值规则.lean#L501) |
| [杭州市文物保护管理若干规定](原文/杭州市文物保护管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L514) |
| [杭州市旅游条例](原文/杭州市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65) | 68 | [第 61 条 · 罚款区间](数值规则.lean#L527) |
| [杭州市智能网联车辆测试与应用促进条例](原文/杭州市智能网联车辆测试与应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200) | 33 | [第 16 条 · 期限余量](数值规则.lean#L540) |
| [杭州市机关运行资产管理规定](原文/杭州市机关运行资产管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85) | 29 | [29](施行日期.lean#L1) |
| [杭州市机动车驾驶员培训管理条例](原文/杭州市机动车驾驶员培训管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1) | 36 | [第 19 条 · 期限余量](数值规则.lean#L554) |
| [杭州市民用建筑节能条例](原文/杭州市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637) | 43 | [第 41 条 · 罚款区间](数值规则.lean#L569) |
| [杭州市水上交通发展与管理条例](原文/杭州市水上交通发展与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254) | 44 | [第 40 条 · 罚款区间](数值规则.lean#L582) |
| [杭州市河湖保护治理条例](原文/杭州市河湖保护治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c) | 41 | [第 39 条 · 罚款区间](数值规则.lean#L595) |
| [杭州市法律援助条例](原文/杭州市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d) | 42 | [第 34 条 · 期限余量](数值规则.lean#L608) |
| [杭州市流动人口服务管理规定](原文/杭州市流动人口服务管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b) | 30 | [第 17 条 · 期限余量](数值规则.lean#L622) |
| [杭州市湿地保护条例](原文/杭州市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L640) |
| [杭州市燃气管理条例](原文/杭州市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e) | 44 | [第 40 条 · 罚款区间](数值规则.lean#L653) |
| [杭州市爱国卫生条例](原文/杭州市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf) | 32 | [第 26 条 · 罚款区间](数值规则.lean#L666) |
| [杭州市物业管理条例](原文/杭州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09) | 91 | [第 56 条 · 期限余量](数值规则.lean#L679) |
| [杭州市环境噪声管理条例](原文/杭州市环境噪声管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014) | 33 | [第 32 条 · 罚款区间](数值规则.lean#L692) |
| [杭州市生态文明之都建设条例](原文/杭州市生态文明之都建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6) | 92 | [第 90 条 · 罚款区间](数值规则.lean#L705) |
| [杭州市生活垃圾管理条例](原文/杭州市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28) | 67 | [第 64 条 · 罚款区间](数值规则.lean#L718) |
| [杭州市电梯安全管理条例](原文/杭州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8) | 45 | [第 25 条 · 期限余量](数值规则.lean#L731) |
| [杭州市社会信用条例](原文/杭州市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f) | 38 | [第 30 条 · 期限余量](数值规则.lean#L744) |
| [杭州市禁止销售燃放烟花爆竹管理规定](原文/杭州市禁止销售燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d) | 16 | [第 14 条 · 罚款区间](数值规则.lean#L758) |
| [杭州市立法条例](原文/杭州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d) | 68 | [第 66 条 · 期限余量](数值规则.lean#L771) |
| [杭州市第二水源千岛湖配水供水工程管理条例](原文/杭州市第二水源千岛湖配水供水工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba) | 40 | [第 38 条 · 罚款区间](数值规则.lean#L784) |
| [杭州市精神卫生条例](原文/杭州市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61) | 47 | [第 46 条 · 罚款区间](数值规则.lean#L797) |
| [杭州市绩效管理条例](原文/杭州市绩效管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff) | 40 | [第 20 条 · 期限余量](数值规则.lean#L810) |
| [杭州市良渚古城遗址世界文化遗产保护管理条例](原文/杭州市良渚古城遗址世界文化遗产保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L823) |
| [杭州市萧山湘湖旅游度假区条例](原文/杭州市萧山湘湖旅游度假区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L840) |
| [杭州市街道居民议事工作规定](原文/杭州市街道居民议事工作规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08) | 20 | [第 16 条 · 期限余量](数值规则.lean#L854) |
| [杭州市西湖水域保护管理条例](原文/杭州市西湖水域保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1) | 40 | [第 32 条 · 罚款区间](数值规则.lean#L867) |
| [杭州市西湖龙井茶保护管理条例](原文/杭州市西湖龙井茶保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47) | 42 | [第 37 条 · 罚款区间](数值规则.lean#L880) |
| [杭州市西湖龙井茶基地保护条例](原文/杭州市西湖龙井茶基地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3) | 26 | [第 25 条 · 罚款区间](数值规则.lean#L898) |
| [杭州市道路交通安全管理条例](原文/杭州市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a) | 71 | [第 12 条 · 期限余量](数值规则.lean#L911) |
| [杭州市钱塘江综合保护与发展条例](原文/杭州市钱塘江综合保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3) | 37 | [第 33 条 · 罚款区间](数值规则.lean#L925) |
| [杭州市限制养犬规定](原文/杭州市限制养犬规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9) | 24 | [第 10 条 · 期限余量](数值规则.lean#L938) |
| [杭州市非道路移动机械排气污染防治规定](原文/杭州市非道路移动机械排气污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004) | 22 | [第 9 条 · 期限余量](数值规则.lean#L953) |
| [杭州老字号传承与发展条例](原文/杭州老字号传承与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf) | 37 | [第 13 条 · 期限余量](数值规则.lean#L968) |
| [杭州西湖风景名胜区管理条例](原文/杭州西湖风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3) | 67 | [第 59 条 · 罚款区间](数值规则.lean#L982) |
| [杭州西溪国家湿地公园保护管理条例](原文/杭州西溪国家湿地公园保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6) | 63 | [第 59 条 · 罚款区间](数值规则.lean#L995) |
| [杭州之江国家旅游度假区条例](原文/杭州之江国家旅游度假区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1) | 21 | — |
| [杭州城市大脑赋能城市治理促进条例](原文/杭州城市大脑赋能城市治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7) | 26 | — |
| [杭州城西科创大走廊条例](原文/杭州城西科创大走廊条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3) | 35 | — |
| [杭州市专利管理条例](原文/杭州市专利管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a) | 25 | — |
| [杭州市人民代表大会常务委员会关于授权市人民政府调整适用《杭州市销售燃放烟花爆竹管理条例》有关规定的决定](原文/杭州市人民代表大会常务委员会关于授权市人民政府调整适用《杭州市销售燃放烟花爆竹管理条例》有关规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd41b63e49) | 待核 | — |
| [杭州市人民调解条例](原文/杭州市人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e) | 52 | — |
| [杭州市会展业促进条例](原文/杭州市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de) | 30 | — |
| [杭州市促进具身智能机器人产业发展条例](原文/杭州市促进具身智能机器人产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187) | 50 | — |
| [杭州市全民健康促进条例](原文/杭州市全民健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8) | 54 | — |
| [杭州市公安机关警务辅助人员管理规定](原文/杭州市公安机关警务辅助人员管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705) | 27 | — |
| [杭州市城市国际化促进条例](原文/杭州市城市国际化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e) | 60 | — |
| [杭州市实施《中华人民共和国城市居民委员会组织法》办法](原文/杭州市实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829) | 39 | — |
| [杭州市市政公用事业特许经营条例](原文/杭州市市政公用事业特许经营条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51) | 45 | — |
| [杭州市志愿服务条例](原文/杭州市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf) | 27 | — |
| [杭州市政府投资项目管理条例](原文/杭州市政府投资项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff) | 45 | — |
| [杭州市数字贸易促进条例](原文/杭州市数字贸易促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b) | 48 | — |
| [杭州市数据流通交易促进条例](原文/杭州市数据流通交易促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0) | 37 | — |
| [杭州市文明行为促进条例](原文/杭州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456) | 45 | — |
| [杭州市智慧经济促进条例](原文/杭州市智慧经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99) | 51 | — |
| [杭州市档案管理条例](原文/杭州市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59) | 25 | — |
| [杭州市淳安特别生态功能区条例](原文/杭州市淳安特别生态功能区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5) | 42 | — |
| [杭州市生活饮用水源保护条例](原文/杭州市生活饮用水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53) | 20 | — |
| [杭州市矛盾纠纷预防和多元化解条例](原文/杭州市矛盾纠纷预防和多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835) | 52 | — |
| [杭州市知识产权保护和促进条例](原文/杭州市知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d) | 36 | — |
| [杭州市科学技术普及条例](原文/杭州市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b) | 37 | — |
| [杭州市科学技术进步条例](原文/杭州市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707) | 40 | — |
| [杭州市跨境电子商务促进条例](原文/杭州市跨境电子商务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88) | 45 | — |
| [杭州市院前医疗急救管理条例](原文/杭州市院前医疗急救管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8) | 34 | — |
| [杭州市预防和制止家庭暴力条例](原文/杭州市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3) | 30 | — |
| [杭州西湖文化景观保护管理条例](原文/杭州西湖文化景观保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703) | 25 | — |
| [杭州钱塘新区条例](原文/杭州钱塘新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de) | 29 | — |
| [杭州高新技术产业开发区条例](原文/杭州高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0) | 34 | — |
| [浙江天目山国家级自然保护区条例](原文/浙江天目山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136) | 37 | — |
