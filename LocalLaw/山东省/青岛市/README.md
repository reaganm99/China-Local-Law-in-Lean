# 青岛市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **97 件**。其中 95 件合计 **4,070 条**，2 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [青岛市全民健身条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d)

2023年8月25日青岛市人大常委会通过，9月27日山东省人大常委会批准，2024年1月1日起施行。

> 第十四条　新建、改建、扩建居民住宅区，应当按照有关居住区规划设计标准和公共服务设施配套标准，配建体育场地设施。其中，新建居民住宅区应当按照室内人均建筑面积不低于0.1平方米或者室外人均用地不低于0.3平方米的标准配建体育场地设施。
> 住宅项目土地使用权出让时，配建体育场地设施的建设规模和用地指标应当纳入规划条件，设施的建设标准应当纳入建设条件。自然资源和规划、住房城乡建设部门应当按照各自职责，对房地产开发企业落实规划条件和建设条件情况进行监督管理。
> 居民住宅区配建的体育场地设施应当与居民住宅区主体工程同步设计、同步施工、同步投入使用，不得侵占、挪用或者擅自改变用途；未与居民住宅区主体工程同步设计、同步施工的，自然资源和规划部门不予核发建设工程竣工规划核实认可文件。

[第 14 条 · 第一款第二句 · 查看 Lean 形式化](青岛市全民健身条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meets (residents indoor outdoor : Nat) : Prop :=
  0 < residents ∧
    (1000 * residents ≤ indoor ∨ 3000 * residents ≤ outdoor)

theorem outdoor_iff (residents indoor outdoor : Nat) (h : 0 < residents)
    (shortfall : indoor < 1000 * residents) :
    meets residents indoor outdoor ↔ 3000 * residents ≤ outdoor := by
  unfold meets
  omega

-- 100 人，室内 9 平方米，室外 29 平方米。两项都差 1 平方米。
example : ¬ meets 100 90000 290000 := by unfold meets; decide
example : meets 100 90000 300000 ∧ meets 100 100000 0 := by unfold meets; decide
```

</details>

### [青岛市旅游条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0)

索引公布日 2026-03-31。

> 第七十二条　本条例自2026年5月1日起施行。

[第 72 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [青岛市全民健身条例](原文/青岛市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d) | 50 | [14](青岛市全民健身条例.lean#L14) |
| [青岛市旅游条例](原文/青岛市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0) | 72 | [72](施行日期.lean#L1) |
| [青岛市专利保护规定](原文/青岛市专利保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a) | 26 | — |
| [青岛市个体工商户和私营企业权益保护条例](原文/青岛市个体工商户和私营企业权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0) | 29 | — |
| [青岛市中小企业发展促进条例](原文/青岛市中小企业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26) | 52 | — |
| [青岛市中小学校规划建设和校舍场地管理办法](原文/青岛市中小学校规划建设和校舍场地管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19) | 36 | — |
| [青岛市产业工人队伍建设促进条例](原文/青岛市产业工人队伍建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc) | 42 | — |
| [青岛市人民代表大会代表建议、批评和意见工作条例](原文/青岛市人民代表大会代表建议、批评和意见工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c) | 42 | — |
| [青岛市价格条例](原文/青岛市价格条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa) | 33 | — |
| [青岛市价格监测条例](原文/青岛市价格监测条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836) | 34 | — |
| [青岛市优化营商环境条例](原文/青岛市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738) | 56 | — |
| [青岛市供热条例](原文/青岛市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131) | 62 | — |
| [青岛市停车场条例](原文/青岛市停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359) | 69 | — |
| [青岛市全民义务植树条例](原文/青岛市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc) | 22 | — |
| [青岛市公路路政管理条例](原文/青岛市公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759) | 42 | — |
| [青岛市养犬管理条例](原文/青岛市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142) | 23 | — |
| [青岛市养老服务促进条例](原文/青岛市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5) | 52 | — |
| [青岛市农村集体资产管理条例](原文/青岛市农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210) | 22 | — |
| [青岛市制定地方性法规条例](原文/青岛市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c) | 48 | — |
| [青岛市劳动保障监察条例](原文/青岛市劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24) | 50 | — |
| [青岛市历史建筑和传统风貌建筑保护利用条例](原文/青岛市历史建筑和传统风貌建筑保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6) | 53 | — |
| [青岛市古树名木保护管理办法](原文/青岛市古树名木保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b) | 20 | — |
| [青岛市品牌建设促进条例](原文/青岛市品牌建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca) | 38 | — |
| [青岛市商品流通市场建设与管理条例](原文/青岛市商品流通市场建设与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942) | 36 | — |
| [青岛市国有土地上房屋征收与补偿条例](原文/青岛市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679) | 52 | — |
| [青岛市地下空间开发利用管理条例](原文/青岛市地下空间开发利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27) | 39 | — |
| [青岛市地名管理条例](原文/青岛市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f) | 29 | — |
| [青岛市城乡规划条例](原文/青岛市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd) | 81 | — |
| [青岛市城市供水条例](原文/青岛市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33) | 54 | — |
| [青岛市城市公共汽车客运管理条例](原文/青岛市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e) | 44 | — |
| [青岛市城市公有房产管理暂行办法](原文/青岛市城市公有房产管理暂行办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4) | 39 | — |
| [青岛市城市地下管线管理条例](原文/青岛市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192) | 57 | — |
| [青岛市城市房地产开发经营管理条例](原文/青岛市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754) | 40 | — |
| [青岛市城市管理综合行政执法条例](原文/青岛市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d) | 43 | — |
| [青岛市城市绿化条例](原文/青岛市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66) | 53 | — |
| [青岛市城市节约用水管理条例](原文/青岛市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe) | 34 | — |
| [青岛市城市风貌保护条例](原文/青岛市城市风貌保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a) | 60 | — |
| [青岛市城镇排水条例](原文/青岛市城镇排水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21) | 57 | — |
| [青岛市大气污染防治条例](原文/青岛市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2) | 31 | — |
| [青岛市学前教育条例](原文/青岛市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5) | 60 | — |
| [青岛市安全生产条例](原文/青岛市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469) | 66 | — |
| [青岛市实施《中华人民共和国妇女权益保障法》办法](原文/青岛市实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503) | 52 | — |
| [青岛市实施《中华人民共和国教师法》若干规定](原文/青岛市实施《中华人民共和国教师法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540) | 20 | — |
| [青岛市实施《中华人民共和国民办教育促进法》办法](原文/青岛市实施《中华人民共和国民办教育促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce) | 31 | — |
| [青岛市实施《中华人民共和国消防法》若干规定](原文/青岛市实施《中华人民共和国消防法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40) | 31 | — |
| [青岛市实施《中华人民共和国烟草专卖法》办法](原文/青岛市实施《中华人民共和国烟草专卖法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904) | 19 | — |
| [青岛市实施《中华人民共和国献血法》若干规定](原文/青岛市实施《中华人民共和国献血法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c) | 24 | — |
| [青岛市实施《中华人民共和国老年人权益保障法》若干规定](原文/青岛市实施《中华人民共和国老年人权益保障法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515) | 27 | — |
| [青岛市审计监督条例](原文/青岛市审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d) | 55 | — |
| [青岛市客运出租汽车管理条例](原文/青岛市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d) | 51 | — |
| [青岛市崂山风景区条例](原文/青岛市崂山风景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522) | 65 | — |
| [青岛市市容和环境卫生管理条例](原文/青岛市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724) | 65 | — |
| [青岛市应缴公物处理办法](原文/青岛市应缴公物处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181) | 14 | — |
| [青岛市建筑废弃物资源化利用条例](原文/青岛市建筑废弃物资源化利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe) | 25 | — |
| [青岛市志愿服务条例](原文/青岛市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb) | 32 | — |
| [青岛市房屋使用安全条例](原文/青岛市房屋使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc) | 50 | — |
| [青岛市执法责任制工作条例](原文/青岛市执法责任制工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693) | 17 | — |
| [青岛市控制吸烟条例](原文/青岛市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95) | 16 | — |
| [青岛市教育督导条例](原文/青岛市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590) | 41 | — |
| [青岛市文明行为促进条例](原文/青岛市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96) | 38 | — |
| [青岛市无居民海岛管理条例](原文/青岛市无居民海岛管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a) | 35 | — |
| [青岛市无规定动物疫病区管理条例](原文/青岛市无规定动物疫病区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0) | 43 | — |
| [青岛市机动车驾驶员培训管理条例](原文/青岛市机动车驾驶员培训管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f) | 51 | — |
| [青岛市档案管理条例](原文/青岛市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4) | 47 | — |
| [青岛市森林公园管理条例](原文/青岛市森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfd4162a5d19) | 待核 | — |
| [青岛市森林防火条例](原文/青岛市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867) | 32 | — |
| [青岛市残疾人保障条例](原文/青岛市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc) | 52 | — |
| [青岛市民用建筑节能条例](原文/青岛市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850) | 43 | — |
| [青岛市气象灾害防御条例](原文/青岛市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d) | 42 | — |
| [青岛市河道管理条例](原文/青岛市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa) | 50 | — |
| [青岛市浮山森林公园和太平山中央公园保护管理条例](原文/青岛市浮山森林公园和太平山中央公园保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742) | 48 | — |
| [青岛市海上交通安全条例](原文/青岛市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848dd7807e0) | 待核 | — |
| [青岛市海岸带保护与利用管理条例](原文/青岛市海岸带保护与利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe) | 60 | — |
| [青岛市海洋渔业管理条例](原文/青岛市海洋渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2) | 49 | — |
| [青岛市海洋牧场管理条例](原文/青岛市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64) | 39 | — |
| [青岛市海洋环境保护规定](原文/青岛市海洋环境保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb) | 40 | — |
| [青岛市海洋经济促进条例](原文/青岛市海洋经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e) | 55 | — |
| [青岛市燃气管理条例](原文/青岛市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c) | 56 | — |
| [青岛市物业管理条例](原文/青岛市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5) | 92 | — |
| [青岛市畜禽屠宰管理条例](原文/青岛市畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e) | 31 | — |
| [青岛市禁止焚烧抛撒丧葬祭奠物品规定](原文/青岛市禁止焚烧抛撒丧葬祭奠物品规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059) | 12 | — |
| [青岛市禁止燃放烟花爆竹规定](原文/青岛市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1045dd8b07b3) | 15 | — |
| [青岛市种业促进条例](原文/青岛市种业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007) | 33 | — |
| [青岛市科技创新促进条例](原文/青岛市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81) | 71 | — |
| [青岛市税收征收协助条例](原文/青岛市税收征收协助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc) | 20 | — |
| [青岛市突发事件应对条例](原文/青岛市突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea) | 49 | — |
| [青岛市红十字会条例](原文/青岛市红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f) | 40 | — |
| [青岛市职业教育条例](原文/青岛市职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35) | 59 | — |
| [青岛市胶州湾保护条例](原文/青岛市胶州湾保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c) | 69 | — |
| [青岛市表彰与保护见义勇为公民条例](原文/青岛市表彰与保护见义勇为公民条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca) | 17 | — |
| [青岛市轨道交通条例](原文/青岛市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f) | 62 | — |
| [青岛市违法建设治理条例](原文/青岛市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa) | 42 | — |
| [青岛市金融发展促进条例](原文/青岛市金融发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee) | 35 | — |
| [青岛市集会游行示威若干规定](原文/青岛市集会游行示威若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127) | 24 | — |
| [青岛市预算审查监督条例](原文/青岛市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140) | 52 | — |
| [青岛市预算绩效管理条例](原文/青岛市预算绩效管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0) | 36 | — |
| [青岛市饮用水水源保护条例](原文/青岛市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a) | 48 | — |
