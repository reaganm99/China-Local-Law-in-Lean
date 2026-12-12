# 成都市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **90 件**。其中 89 件合计 **3,984 条**，1 件条数待核。已开始 67 件，含 66 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [成都市供水管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5)

2025年4月29日市人大常委会通过，2025年5月28日省人大常委会批准。

> 第三十三条　供水单位不得擅自停止供水。
> 因工程施工、设备维修等原因确需暂停供水的，供水单位应当提前四十八小时报经属地县（市、区）供水主管部门批准，提前二十四小时通知用户和消防救援部门，并严格控制计划停水时长及影响范围。
> 因不可抗力、供水设施故障等原因临时停水或者降低水压的，供水单位应当及时组织抢修、通知用户、报告属地县（市、区）供水主管部门。连续停水超过二十四小时的，供水单位应当采取应急供水措施，保障基本生活用水。
> 供水单位在进行抢险、抢修作业时，应当采取有效的安全和卫生防护措施，对影响抢修作业的设施或者其他妨碍物，可以采取必要的应急处理措施；抢险、抢修作业完成后，应当及时恢复原状或者依法给予相应补偿，并补办相关手续。

[第 33 条 · 第三款第二句 · 查看 Lean 形式化](成都市供水管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def needsEmergencySupply (seconds : Nat) : Prop :=
  24 * 60 * 60 < seconds

theorem cumulativeFalsePositive (a b : Nat) :
    (needsEmergencySupply (a + b) ∧
      ¬ (needsEmergencySupply a ∨ needsEmergencySupply b)) ↔
    (86400 < a + b ∧ a ≤ 86400 ∧ b ≤ 86400) := by
  unfold needsEmergencySupply
  omega

example : ¬ needsEmergencySupply 86400 := by unfold needsEmergencySupply; omega
example : needsEmergencySupply 86401 := by unfold needsEmergencySupply; omega
example : needsEmergencySupply (46800 + 43200) ∧
    ¬ (needsEmergencySupply 46800 ∨ needsEmergencySupply 43200) := by
  unfold needsEmergencySupply
  omega
```

</details>

### [成都市促进律师业发展条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91)

索引公布日 2026-09-29。

> 第二十三条　本条例自2026年12月1日起施行。

[第 23 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [成都市供水管理条例](原文/成都市供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5) | 41 | [33](成都市供水管理条例.lean#L15) |
| [成都市《中华人民共和国河道管理条例》实施办法](原文/成都市《中华人民共和国河道管理条例》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L11) |
| [成都市《中华人民共和国渔业法》实施办法](原文/成都市《中华人民共和国渔业法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b) | 35 | [第 29 条 · 罚款区间](数值规则.lean#L32) |
| [成都市《中华人民共和国献血法》实施办法](原文/成都市《中华人民共和国献血法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e) | 24 | [第 18 条 · 罚款区间](数值规则.lean#L47) |
| [成都市三岔湖水环境保护条例](原文/成都市三岔湖水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84) | 39 | [第 34 条 · 罚款区间](数值规则.lean#L60) |
| [成都市专利保护和促进条例](原文/成都市专利保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6) | 35 | [第 15 条 · 期限余量](数值规则.lean#L73) |
| [成都市产品质量监督条例](原文/成都市产品质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f) | 43 | [第 33 条 · 罚款区间](数值规则.lean#L89) |
| [成都市人民代表大会常务委员会执法检查条例](原文/成都市人民代表大会常务委员会执法检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2) | 27 | [第 15 条 · 期限余量](数值规则.lean#L102) |
| [成都市住房租赁条例](原文/成都市住房租赁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e) | 43 | [第 18 条 · 期限余量](数值规则.lean#L122) |
| [成都市促进律师业发展条例](原文/成都市促进律师业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91) | 23 | [23](施行日期.lean#L1) |
| [成都市公共厕所管理条例](原文/成都市公共厕所管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L143) |
| [成都市公共场所控制吸烟条例](原文/成都市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31) | 25 | [第 21 条 · 罚款区间](数值规则.lean#L156) |
| [成都市公共场所治安管理规定](原文/成都市公共场所治安管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07) | 22 | [第 19 条 · 罚款区间](数值规则.lean#L170) |
| [成都市公园条例](原文/成都市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa) | 48 | [第 40 条 · 罚款区间](数值规则.lean#L183) |
| [成都市兴隆湖区域生态保护条例](原文/成都市兴隆湖区域生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L201) |
| [成都市养犬管理条例](原文/成都市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd) | 48 | [第 17 条 · 期限余量](数值规则.lean#L214) |
| [成都市养老服务促进条例](原文/成都市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5) | 64 | [第 62 条 · 罚款区间](数值规则.lean#L228) |
| [成都市历史建筑和历史文化街区保护条例](原文/成都市历史建筑和历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae) | 50 | [第 45 条 · 罚款区间](数值规则.lean#L241) |
| [成都市历史文化名镇名村和传统村落保护条例](原文/成都市历史文化名镇名村和传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a) | 39 | [第 19 条 · 期限余量](数值规则.lean#L254) |
| [成都市古树名木保护管理规定](原文/成都市古树名木保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064) | 36 | [第 21 条 · 期限余量](数值规则.lean#L269) |
| [成都市园林绿化条例](原文/成都市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362) | 37 | [第 32 条 · 罚款区间](数值规则.lean#L283) |
| [成都市地名管理条例](原文/成都市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c) | 36 | [第 35 条 · 罚款区间](数值规则.lean#L296) |
| [成都市地方立法条例](原文/成都市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953) | 77 | [第 59 条 · 期限余量](数值规则.lean#L309) |
| [成都市城乡规划条例](原文/成都市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446) | 83 | [第 55 条 · 期限余量](数值规则.lean#L327) |
| [成都市城市公共汽车客运管理条例](原文/成都市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1) | 61 | [第 47 条 · 期限余量](数值规则.lean#L342) |
| [成都市城市照明管理条例](原文/成都市城市照明管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d) | 34 | [第 28 条 · 罚款区间](数值规则.lean#L357) |
| [成都市城市管理综合行政执法条例](原文/成都市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f) | 48 | [第 38 条 · 期限余量](数值规则.lean#L370) |
| [成都市城市轨道交通管理条例](原文/成都市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c) | 74 | [第 46 条 · 期限余量](数值规则.lean#L384) |
| [成都市城镇排水与污水处理条例](原文/成都市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530) | 47 | [第 44 条 · 罚款区间](数值规则.lean#L398) |
| [成都市大气污染防治条例](原文/成都市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333) | 65 | [第 59 条 · 罚款区间](数值规则.lean#L411) |
| [成都市大遗址保护条例](原文/成都市大遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c) | 30 | [第 25 条 · 罚款区间](数值规则.lean#L424) |
| [成都市妇女权益保障条例](原文/成都市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8) | 43 | [第 37 条 · 罚款区间](数值规则.lean#L437) |
| [成都市实施《中华人民共和国集会游行示威法》办法](原文/成都市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd) | 16 | [第 9 条 · 期限余量](数值规则.lean#L450) |
| [成都市客运出租汽车管理条例](原文/成都市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b) | 76 | [第 20 条 · 期限余量](数值规则.lean#L466) |
| [成都市就业促进条例](原文/成都市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc) | 60 | [第 56 条 · 罚款区间](数值规则.lean#L480) |
| [成都市市容和环境卫生管理条例](原文/成都市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe) | 74 | [第 69 条 · 罚款区间](数值规则.lean#L493) |
| [成都市市政工程设施管理条例](原文/成都市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6) | 63 | [第 59 条 · 罚款区间](数值规则.lean#L506) |
| [成都市建筑垃圾处置管理条例](原文/成都市建筑垃圾处置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7) | 56 | [第 20 条 · 期限余量](数值规则.lean#L519) |
| [成都市建设施工现场管理条例](原文/成都市建设施工现场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794) | 51 | [第 43 条 · 罚款区间](数值规则.lean#L533) |
| [成都市户外广告和招牌设置管理条例](原文/成都市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344) | 44 | [第 37 条 · 罚款区间](数值规则.lean#L547) |
| [成都市房屋使用安全管理条例](原文/成都市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee) | 60 | [第 29 条 · 期限余量](数值规则.lean#L560) |
| [成都市数据条例](原文/成都市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884) | 46 | [第 14 条 · 期限余量](数值规则.lean#L574) |
| [成都市文物保护管理条例](原文/成都市文物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77) | 40 | [第 35 条 · 罚款区间](数值规则.lean#L588) |
| [成都市机动车停车场管理条例](原文/成都市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc) | 52 | [第 27 条 · 期限余量](数值规则.lean#L601) |
| [成都市水污染防治条例](原文/成都市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56) | 54 | [第 51 条 · 罚款区间](数值规则.lean#L614) |
| [成都市水资源管理条例](原文/成都市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L627) |
| [成都市法律援助条例](原文/成都市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737) | 48 | [第 29 条 · 期限余量](数值规则.lean#L640) |
| [成都市消防条例](原文/成都市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d) | 43 | [第 38 条 · 罚款区间](数值规则.lean#L654) |
| [成都市清真食品管理规定](原文/成都市清真食品管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd) | 17 | [第 13 条 · 罚款区间](数值规则.lean#L667) |
| [成都市烟花爆竹燃放管理规定](原文/成都市烟花爆竹燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4) | 15 | [第 11 条 · 罚款区间](数值规则.lean#L680) |
| [成都市烟草专卖管理条例](原文/成都市烟草专卖管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9) | 40 | [第 31 条 · 罚款区间](数值规则.lean#L695) |
| [成都市燃气管理条例](原文/成都市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074) | 51 | [第 37 条 · 期限余量](数值规则.lean#L708) |
| [成都市爱国卫生管理规定](原文/成都市爱国卫生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed) | 16 | [第 15 条 · 罚款区间](数值规则.lean#L722) |
| [成都市物业管理条例](原文/成都市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d) | 101 | [第 79 条 · 期限余量](数值规则.lean#L735) |
| [成都市生活垃圾管理条例](原文/成都市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62) | 77 | [第 67 条 · 罚款区间](数值规则.lean#L748) |
| [成都市社会急救医疗管理条例](原文/成都市社会急救医疗管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a) | 49 | [第 46 条 · 罚款区间](数值规则.lean#L761) |
| [成都市绿色建筑促进条例](原文/成都市绿色建筑促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7) | 62 | [第 52 条 · 罚款区间](数值规则.lean#L774) |
| [成都市节约用水管理条例](原文/成都市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0) | 40 | [第 32 条 · 罚款区间](数值规则.lean#L787) |
| [成都市行政执法责任制条例](原文/成都市行政执法责任制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f) | 35 | [第 22 条 · 期限余量](数值规则.lean#L800) |
| [成都市计量管理监督条例](原文/成都市计量管理监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75) | 31 | [第 29 条 · 罚款区间](数值规则.lean#L814) |
| [成都市违法建设治理条例](原文/成都市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb) | 39 | [第 19 条 · 期限余量](数值规则.lean#L827) |
| [成都市邮政管理条例](原文/成都市邮政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31) | 33 | [第 15 条 · 期限余量](数值规则.lean#L840) |
| [成都市都江堰灌区保护条例](原文/成都市都江堰灌区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0) | 49 | [第 43 条 · 罚款区间](数值规则.lean#L854) |
| [成都市非机动车管理条例](原文/成都市非机动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e) | 41 | [第 36 条 · 罚款区间](数值规则.lean#L868) |
| [成都市食用农产品质量安全条例](原文/成都市食用农产品质量安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146) | 39 | [第 27 条 · 罚款区间](数值规则.lean#L881) |
| [成都市饮用水水源保护条例](原文/成都市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1) | 44 | [第 37 条 · 罚款区间](数值规则.lean#L894) |
| [成都市龙泉山城市森林公园保护条例](原文/成都市龙泉山城市森林公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86) | 39 | [第 7 条 · 期限余量](数值规则.lean#L907) |
| [成都市人民代表大会常务委员会任免国家机关工作人员条例](原文/成都市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e) | 37 | — |
| [成都市优化营商环境条例](原文/成都市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb) | 72 | — |
| [成都市会展业促进条例](原文/成都市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898) | 33 | — |
| [成都市体育发展条例](原文/成都市体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11) | 55 | — |
| [成都市促进旅游业融合发展条例](原文/成都市促进旅游业融合发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88) | 32 | — |
| [成都市地下空间开发利用管理条例](原文/成都市地下空间开发利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34) | 40 | — |
| [成都市城市景观风貌保护条例](原文/成都市城市景观风貌保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413) | 60 | — |
| [成都市城市更新条例](原文/成都市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14) | 40 | — |
| [成都市宗教活动场所管理规定](原文/成都市宗教活动场所管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149) | 28 | — |
| [成都市志愿服务条例](原文/成都市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490) | 31 | — |
| [成都市摩托车管理规定](原文/成都市摩托车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002) | 13 | — |
| [成都市文明行为促进条例](原文/成都市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb) | 43 | — |
| [成都市智慧蓉城促进条例](原文/成都市智慧蓉城促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454) | 25 | — |
| [成都市未成年人安全保护条例](原文/成都市未成年人安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9) | 61 | — |
| [成都市法制宣传教育条例](原文/成都市法制宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f) | 25 | — |
| [成都市环城生态区保护条例](原文/成都市环城生态区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518) | 53 | — |
| [成都市社区发展治理促进条例](原文/成都市社区发展治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73) | 52 | — |
| [成都市社区教育促进条例](原文/成都市社区教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209) | 38 | — |
| [成都市科学技术进步条例](原文/成都市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33) | 58 | — |
| [成都市科技创新中心建设条例](原文/成都市科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a) | 49 | — |
| [成都市美丽宜居公园城市建设条例](原文/成都市美丽宜居公园城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002) | 76 | — |
| [成都市职业教育促进条例](原文/成都市职业教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e) | 50 | — |
| [成都市股份合作制企业条例](原文/成都市股份合作制企业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128233d7c654a) | 待核 | — |
