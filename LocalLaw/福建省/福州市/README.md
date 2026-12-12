# 福州市地方性法规

[返回福建省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **82 件**。其中 71 件合计 **2,427 条**，11 件条数待核。已开始 50 件，含 49 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [福州市城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15)

2023年8月29日通过，2023年9月22日福建省人大常委会批准。

> 第十八条　养犬登记证或者犬牌遗失的，养犬人应当自遗失之日起十五日内向原登记机关申请补发。
> 禁止伪造、变造、涂改、冒用、转让、买卖养犬登记证、犬牌、犬只身份识别信息、犬只狂犬病免疫证明。

[第 18 条 · 第一款 · 查看 Lean 形式化](福州市城市养犬管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def timelyReplacement (days : Nat) (originalAuthority : Bool) : Prop :=
  days ≤ 15 ∧ originalAuthority = true

theorem late_replacement_application (days : Nat) (originalAuthority : Bool)
    (late : 15 < days) : ¬ timelyReplacement days originalAuthority := by
  intro timely
  exact Nat.not_lt_of_ge timely.1 late

example : timelyReplacement 15 true := by unfold timelyReplacement; decide
example : ¬ timelyReplacement 16 true := by unfold timelyReplacement; decide
example : ¬ timelyReplacement 15 false := by unfold timelyReplacement; decide
```

</details>

### [福州市气象灾害防御重点单位管理办法](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2)

索引公布日 2026-05-29。

> 第十九条　本办法自2026年9月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [福州市城市养犬管理条例](原文/福州市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15) | 46 | [18](福州市城市养犬管理条例.lean#L16) |
| [福州市专利保护与促进若干规定](原文/福州市专利保护与促进若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328) | 22 | [第 17 条 · 期限余量](数值规则.lean#L11) |
| [福州市中小学校学生安全防范和伤害事故处理条例](原文/福州市中小学校学生安全防范和伤害事故处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f) | 33 | [第 18 条 · 期限余量](数值规则.lean#L24) |
| [福州市人民代表大会代表建议、批评和意见处理办法](原文/福州市人民代表大会代表建议、批评和意见处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9) | 34 | [第 13 条 · 期限余量](数值规则.lean#L39) |
| [福州市人民代表大会及其常务委员会立法条例](原文/福州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11) | 72 | [第 49 条 · 期限余量](数值规则.lean#L53) |
| [福州市人民代表大会常务委员会立法听证办法](原文/福州市人民代表大会常务委员会立法听证办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671) | 26 | [第 24 条 · 期限余量](数值规则.lean#L66) |
| [福州市人民防空警报设施管理办法](原文/福州市人民防空警报设施管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356) | 17 | [第 9 条 · 期限余量](数值规则.lean#L86) |
| [福州市住宅专项维修资金管理办法](原文/福州市住宅专项维修资金管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e) | 45 | [第 29 条 · 期限余量](数值规则.lean#L100) |
| [福州市保障台湾同胞投资权益若干规定](原文/福州市保障台湾同胞投资权益若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663) | 22 | [第 18 条 · 期限余量](数值规则.lean#L119) |
| [福州市全域治水条例](原文/福州市全域治水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a) | 69 | [第 65 条 · 罚款区间](数值规则.lean#L133) |
| [福州市公共场所控制吸烟条例](原文/福州市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5) | 21 | [第 17 条 · 罚款区间](数值规则.lean#L146) |
| [福州市历史文化名城保护条例](原文/福州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b) | 47 | [第 42 条 · 罚款区间](数值规则.lean#L159) |
| [福州市古树名木保护管理办法](原文/福州市古树名木保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L172) |
| [福州市园林绿化管理条例](原文/福州市园林绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95) | 43 | [第 35 条 · 罚款区间](数值规则.lean#L185) |
| [福州市地下热水(温泉)管理办法](原文/福州市地下热水%28温泉%29管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7) | 31 | [第 27 条 · 期限余量](数值规则.lean#L198) |
| [福州市城乡规划条例](原文/福州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479) | 55 | [第 27 条 · 期限余量](数值规则.lean#L212) |
| [福州市城市供水管理办法](原文/福州市城市供水管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c) | 44 | [第 39 条 · 罚款区间](数值规则.lean#L225) |
| [福州市城市公园管理办法](原文/福州市城市公园管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a) | 33 | [第 25 条 · 罚款区间](数值规则.lean#L238) |
| [福州市城市内河管理条例](原文/福州市城市内河管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689) | 35 | [第 25 条 · 罚款区间](数值规则.lean#L251) |
| [福州市城市排水设施建设与管理办法](原文/福州市城市排水设施建设与管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b) | 33 | [第 13 条 · 期限余量](数值规则.lean#L264) |
| [福州市大气污染防治办法](原文/福州市大气污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b) | 41 | [第 34 条 · 罚款区间](数值规则.lean#L278) |
| [福州市寿山石资源保护办法](原文/福州市寿山石资源保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33) | 20 | [第 16 条 · 罚款区间](数值规则.lean#L291) |
| [福州市市容和环境卫生管理办法](原文/福州市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24) | 41 | [第 31 条 · 罚款区间](数值规则.lean#L305) |
| [福州市广播电视设施建设与管理若干规定](原文/福州市广播电视设施建设与管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279) | 25 | [第 19 条 · 罚款区间](数值规则.lean#L318) |
| [福州市建筑垃圾管理规定](原文/福州市建筑垃圾管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35) | 28 | [第 6 条 · 期限余量](数值规则.lean#L332) |
| [福州市志愿服务条例](原文/福州市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276) | 36 | [第 25 条 · 期限余量](数值规则.lean#L346) |
| [福州市户外广告设置管理办法](原文/福州市户外广告设置管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe) | 45 | [第 33 条 · 期限余量](数值规则.lean#L359) |
| [福州市摩崖石刻保护规定](原文/福州市摩崖石刻保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L372) |
| [福州市文明行为促进条例](原文/福州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481) | 47 | [第 45 条 · 罚款区间](数值规则.lean#L385) |
| [福州市气象灾害防御重点单位管理办法](原文/福州市气象灾害防御重点单位管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2) | 19 | [19](施行日期.lean#L1) |
| [福州市水工程管理条例](原文/福州市水工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69) | 37 | [第 32 条 · 罚款区间](数值规则.lean#L399) |
| [福州市河道防洪岸线管理若干规定](原文/福州市河道防洪岸线管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265) | 25 | [第 16 条 · 罚款区间](数值规则.lean#L412) |
| [福州市海上丝绸之路史迹保护条例](原文/福州市海上丝绸之路史迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L426) |
| [福州市海上交通安全管理条例](原文/福州市海上交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb) | 54 | [第 50 条 · 罚款区间](数值规则.lean#L439) |
| [福州市消防条例](原文/福州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601) | 51 | [第 49 条 · 罚款区间](数值规则.lean#L452) |
| [福州市湿地保护办法](原文/福州市湿地保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99) | 46 | [第 44 条 · 罚款区间](数值规则.lean#L465) |
| [福州市烟花爆竹销售和燃放管理办法](原文/福州市烟花爆竹销售和燃放管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c) | 22 | [第 19 条 · 罚款区间](数值规则.lean#L478) |
| [福州市物业管理若干规定](原文/福州市物业管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c) | 48 | [第 16 条 · 期限余量](数值规则.lean#L491) |
| [福州市生活垃圾分类管理条例](原文/福州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c) | 55 | [第 49 条 · 罚款区间](数值规则.lean#L505) |
| [福州市私营企业权益保护条例](原文/福州市私营企业权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6) | 30 | [第 25 条 · 期限余量](数值规则.lean#L518) |
| [福州市结核病防治条例](原文/福州市结核病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718) | 22 | [第 19 条 · 罚款区间](数值规则.lean#L532) |
| [福州市统计工作管理条例](原文/福州市统计工作管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e) | 23 | [第 16 条 · 罚款区间](数值规则.lean#L550) |
| [福州市蔬菜基地保护条例](原文/福州市蔬菜基地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4) | 33 | [第 16 条 · 期限余量](数值规则.lean#L564) |
| [福州市轨道交通条例](原文/福州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9) | 56 | [第 50 条 · 罚款区间](数值规则.lean#L579) |
| [福州市除四害条例](原文/福州市除四害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77) | 29 | [第 26 条 · 罚款区间](数值规则.lean#L597) |
| [福州市非物质文化遗产保护规定](原文/福州市非物质文化遗产保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223) | 27 | [第 23 条 · 罚款区间](数值规则.lean#L613) |
| [福州市预防和查处窃电行为条例](原文/福州市预防和查处窃电行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83) | 25 | [第 13 条 · 期限余量](数值规则.lean#L626) |
| [福州市风景名胜区管理条例](原文/福州市风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a) | 37 | [第 33 条 · 罚款区间](数值规则.lean#L643) |
| [福州市食用农产品质量安全管理办法](原文/福州市食用农产品质量安全管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2) | 28 | [第 23 条 · 罚款区间](数值规则.lean#L657) |
| [福州长乐国际机场保护条例](原文/福州长乐国际机场保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48) | 37 | [第 23 条 · 罚款区间](数值规则.lean#L671) |
| [关于在中国(福建)自由贸易试验区福州片区暂时调整实施本市有关地方性法规规定的决定](原文/关于在中国%28福建%29自由贸易试验区福州片区暂时调整实施本市有关地方性法规规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807af714989) | 待核 | — |
| [福州保税区条例](原文/福州保税区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75) | 35 | — |
| [福州市人民代表大会常务委员会任免国家机关工作人员条例](原文/福州市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9) | 29 | — |
| [福州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/福州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601840df77a447486) | 待核 | — |
| [福州市人民代表大会议事规则](原文/福州市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4) | 67 | — |
| [福州市保护城市中学小学幼儿园建设用地若干规定](原文/福州市保护城市中学小学幼儿园建设用地若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927) | 16 | — |
| [福州市全日制民办教育若干规定](原文/福州市全日制民办教育若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798) | 36 | — |
| [福州市关于集会游行示威的若干规定](原文/福州市关于集会游行示威的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128109c7d50fe) | 待核 | — |
| [福州市农业技术推广若干规定](原文/福州市农业技术推广若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4) | 22 | — |
| [福州市城市道路建设与管理办法](原文/福州市城市道路建设与管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff28964063) | 待核 | — |
| [福州市城市部分社会事业设施建设和保护规定](原文/福州市城市部分社会事业设施建设和保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d) | 15 | — |
| [福州市寿山石雕刻技艺保护规定](原文/福州市寿山石雕刻技艺保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3) | 27 | — |
| [福州市殡葬管理办法](原文/福州市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86) | 25 | — |
| [福州市气象探测环境和设施保护规定](原文/福州市气象探测环境和设施保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128675a942619) | 待核 | — |
| [福州市河道采砂管理办法](原文/福州市河道采砂管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128640ca62303) | 待核 | — |
| [福州市法律援助条例](原文/福州市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe385b3f58) | 待核 | — |
| [福州市燃气管理办法](原文/福州市燃气管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2) | 43 | — |
| [福州市环境噪声污染防治若干规定](原文/福州市环境噪声污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7) | 21 | — |
| [福州市私营企业工会若干规定](原文/福州市私营企业工会若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce) | 23 | — |
| [福州市科学技术进步若干规定](原文/福州市科学技术进步若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8) | 25 | — |
| [福州市经济技术开发区条例](原文/福州市经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb) | 39 | — |
| [福州市绿化保护带若干规定](原文/福州市绿化保护带若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264) | 22 | — |
| [福州市老年教育促进规定](原文/福州市老年教育促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4) | 28 | — |
| [福州市脱胎漆器技艺保护规定](原文/福州市脱胎漆器技艺保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38) | 25 | — |
| [福州市茉莉花茶保护规定](原文/福州市茉莉花茶保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803125144b7) | 待核 | — |
| [福州市荣誉市民称号授予条例](原文/福州市荣誉市民称号授予条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280272b2440c) | 待核 | — |
| [福州市行政服务条例](原文/福州市行政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f30aa4f90) | 待核 | — |
| [福州市软木画技艺保护规定](原文/福州市软木画技艺保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1) | 25 | — |
| [福州市闽剧保护规定](原文/福州市闽剧保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd) | 23 | — |
| [福州市闽江河口湿地自然保护区管理办法](原文/福州市闽江河口湿地自然保护区管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018529f59d0801a7) | 待核 | — |
| [福州市闽菜技艺文化保护规定](原文/福州市闽菜技艺文化保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0) | 22 | — |
| [福清融侨经济技术开发区条例](原文/福清融侨经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458) | 40 | — |
