# 郑州市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **66 件**。其中 66 件合计 **2,842 条**，0 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [郑州市轨道交通条例](https://www.zzrd.gov.cn/law/show.aspx?nid=101)

2026年6月30日市人大常委会通过修改决定，8月1日省人大常委会批准，8月13日公布第三次修正文本。

> 第三十五条　市交通运输行政主管部门和轨道交通经营单位应当建立投诉受理制度，公布投诉渠道，接受投诉，并应当自接受投诉之日起五个工作日内作出答复。
> 乘客对轨道交通经营单位答复有异议的，可以向市交通运输行政主管部门申诉，市交通运输行政主管部门应当自接受申诉之日起五个工作日内作出答复。

[第 35 条 · 第一、二款中的答复期限 · 查看 Lean 形式化](郑州市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 假定乘客已向经营单位投诉，对答复有异议，向主管部门申诉且已被接受。
first 和 second 分别从接受投诉、接受申诉之日起按工作日计数。没有把申诉前的等待计入，
合计十个工作日是本例的额外前提，不能当作统一办理期限。 -/
def bothTimely (first second : Nat) : Prop :=
  first ≤ 5 ∧ second ≤ 5

theorem tenDaysSplit (first second : Nat) (total : first + second = 10) :
    bothTimely first second ↔ first = 5 ∧ second = 5 := by
  unfold bothTimely
  omega

example : bothTimely 5 5 ∧ ¬ bothTimely 4 6 := by simp [bothTimely]
```

</details>

### [郑州市极端天气应对条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19)

索引公布日 2026-06-09。

> 第三十二条　本条例自2026年7月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [郑州市轨道交通条例](原文/郑州市轨道交通条例.md) | [法源](https://www.zzrd.gov.cn/law/show.aspx?nid=101) | 63 | [35](郑州市轨道交通条例.lean#L11) |
| [郑州市极端天气应对条例](原文/郑州市极端天气应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19) | 32 | [32](施行日期.lean#L1) |
| [郑州商代都城遗址保护条例](原文/郑州商代都城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf) | 33 | — |
| [郑州市不动产登记服务条例](原文/郑州市不动产登记服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918) | 31 | — |
| [郑州市专利促进和保护条例](原文/郑州市专利促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0) | 22 | — |
| [郑州市中医药发展促进条例](原文/郑州市中医药发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c) | 49 | — |
| [郑州市中小学校学生人身伤害事故预防与处理条例](原文/郑州市中小学校学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2) | 43 | — |
| [郑州市企业职工基本养老保险条例](原文/郑州市企业职工基本养老保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9) | 39 | — |
| [郑州市会展业促进条例](原文/郑州市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11) | 29 | — |
| [郑州市住房租赁管理条例](原文/郑州市住房租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243) | 38 | — |
| [郑州市停车场建设管理条例](原文/郑州市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1) | 53 | — |
| [郑州市公共场所禁止吸烟条例](原文/郑州市公共场所禁止吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa) | 18 | — |
| [郑州市公路路政管理条例](原文/郑州市公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760) | 34 | — |
| [郑州市农业投资保障条例](原文/郑州市农业投资保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84) | 35 | — |
| [郑州市农村财务管理条例](原文/郑州市农村财务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856) | 39 | — |
| [郑州市劳动用工条例](原文/郑州市劳动用工条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704) | 47 | — |
| [郑州市医疗卫生设施规划建设管理条例](原文/郑州市医疗卫生设施规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5) | 27 | — |
| [郑州市双槐树遗址保护条例](原文/郑州市双槐树遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675) | 27 | — |
| [郑州市古树名木及古树后备资源保护条例](原文/郑州市古树名木及古树后备资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87) | 48 | — |
| [郑州市地方立法条例](原文/郑州市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62) | 65 | — |
| [郑州市城乡规划管理条例](原文/郑州市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad) | 87 | — |
| [郑州市城市中小学校幼儿园规划建设管理条例](原文/郑州市城市中小学校幼儿园规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a) | 23 | — |
| [郑州市城市供水管理条例](原文/郑州市城市供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8) | 62 | — |
| [郑州市城市公共汽车客运条例](原文/郑州市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd) | 57 | — |
| [郑州市城市公有房屋管理条例](原文/郑州市城市公有房屋管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c) | 53 | — |
| [郑州市城市养犬管理条例](原文/郑州市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c) | 33 | — |
| [郑州市城市园林绿化条例](原文/郑州市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9) | 51 | — |
| [郑州市城市市容和环境卫生管理条例](原文/郑州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6) | 56 | — |
| [郑州市城市房地产市场管理条例](原文/郑州市城市房地产市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45) | 54 | — |
| [郑州市城市房地产开发经营管理条例](原文/郑州市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6) | 46 | — |
| [郑州市城市更新条例](原文/郑州市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a) | 39 | — |
| [郑州市城市道路交通安全管理条例](原文/郑州市城市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c) | 44 | — |
| [郑州市大气污染防治条例](原文/郑州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c) | 58 | — |
| [郑州市实施《中华人民共和国家庭教育促进法》办法](原文/郑州市实施《中华人民共和国家庭教育促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3) | 23 | — |
| [郑州市实施《中华人民共和国工会法》办法](原文/郑州市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399) | 46 | — |
| [郑州市客运出租汽车管理条例](原文/郑州市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7) | 53 | — |
| [郑州市嵩山历史建筑群保护管理条例](原文/郑州市嵩山历史建筑群保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab) | 32 | — |
| [郑州市市区滨河公园建设管理条例](原文/郑州市市区滨河公园建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5) | 40 | — |
| [郑州市市政工程设施管理条例](原文/郑州市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5) | 62 | — |
| [郑州市建筑市场管理条例](原文/郑州市建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e) | 51 | — |
| [郑州市建设工程施工安全管理条例](原文/郑州市建设工程施工安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d) | 49 | — |
| [郑州市户外广告和招牌设置管理条例](原文/郑州市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13) | 42 | — |
| [郑州市房屋使用安全管理条例](原文/郑州市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade) | 52 | — |
| [郑州市政府投资项目管理条例](原文/郑州市政府投资项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc) | 41 | — |
| [郑州市教育督导条例](原文/郑州市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6) | 28 | — |
| [郑州市文明行为促进条例](原文/郑州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e) | 49 | — |
| [郑州市机动车维修市场管理条例](原文/郑州市机动车维修市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da) | 45 | — |
| [郑州市殡葬管理条例](原文/郑州市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696) | 37 | — |
| [郑州市消防条例](原文/郑州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5) | 30 | — |
| [郑州市涉案物品价格鉴证条例](原文/郑州市涉案物品价格鉴证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e) | 25 | — |
| [郑州市湿地保护条例](原文/郑州市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff) | 46 | — |
| [郑州市燃气管理条例](原文/郑州市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019) | 53 | — |
| [郑州市物业管理条例](原文/郑州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d) | 72 | — |
| [郑州市生态林管理条例](原文/郑州市生态林管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b) | 43 | — |
| [郑州市矿产资源管理条例](原文/郑州市矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9) | 43 | — |
| [郑州市确定土地权属条例](原文/郑州市确定土地权属条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791) | 58 | — |
| [郑州市社会急救医疗条例](原文/郑州市社会急救医疗条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5) | 39 | — |
| [郑州市科学技术投入条例](原文/郑州市科学技术投入条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf) | 40 | — |
| [郑州市科学技术普及条例](原文/郑州市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165) | 44 | — |
| [郑州市节约用水条例](原文/郑州市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222) | 47 | — |
| [郑州市规范城市客运行为若干规定](原文/郑州市规范城市客运行为若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c) | 16 | — |
| [郑州市贾鲁河保护条例](原文/郑州市贾鲁河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002) | 53 | — |
| [郑州市郑韩故城遗址保护条例](原文/郑州市郑韩故城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4) | 39 | — |
| [郑州市集会游行示威规定](原文/郑州市集会游行示威规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d) | 37 | — |
| [郑州市预防职务犯罪条例](原文/郑州市预防职务犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944) | 28 | — |
| [郑州市高效能社会治理网格化服务管理条例](原文/郑州市高效能社会治理网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737) | 44 | — |
