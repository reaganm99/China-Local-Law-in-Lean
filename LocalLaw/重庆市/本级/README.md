# 重庆市地方性法规

[返回重庆市](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **232 件**。其中 224 件合计 **10,616 条**，8 件条数待核。已开始 1 件，含 2 条规则和 0 条施行日。

## 原文与 Lean 形式化

### [重庆市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57)

2022年12月14日通过，2026年7月30日修正，修正决定自2026年8月15日起施行。

> 第十六条　重点管理区内养犬人、一般管理区内单位养犬人，在申请养犬登记前应当按照规定通过电子标识植入或者生物技术识别等方式进行犬只个体识别。
> 犬只个体识别的具体办法由市公安机关另行制定。

[第 16 条 · 第一款 · 查看 Lean 形式化](重庆市养犬管理条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条第一款。管理区已由外部确定，养犬人拟申请养犬登记。
只判断本条列出的主体范围，不据此推断其他人的登记或免疫义务。 -/
inductive Zone where
  | key
  | general
  deriving DecidableEq

def needsIdentification (zone : Zone) (isUnit : Bool) : Prop :=
  zone = .key ∨ (zone = .general ∧ isUnit = true)

theorem identityScope (zone : Zone) (isUnit : Bool) :
    ¬ needsIdentification zone isUnit ↔ zone = .general ∧ isUnit = false := by
  cases zone <;> cases isUnit <;> simp [needsIdentification]

example : needsIdentification .key false := Or.inl rfl
```

</details>

> 第二十六条　养犬人和管理人不得有下列行为：
> （一）携犬进入机关、医院、学校、幼儿园、托育机构、疗养院、少年儿童活动场所、候车（机、船）室、娱乐场所、体育场馆、博物馆、文物保护单位、宗教场所、图书馆、影剧院以及设有禁止携犬进入标识的宾馆、餐饮场所、商场、公园、风景名胜区等公共场所；
> （二）携犬乘坐除小型出租汽车以外的公共交通工具，或者未征得驾驶员、同车其他乘客同意携犬乘坐小型出租汽车；
> （三）放任、驱使犬只恐吓、攻击他人或者损毁他人财物；
> （四）将一般管理区饲养的烈性犬、攻击性犬带入重点管理区；
> （五）饲养有严重伤人记录的犬只；
> （六）重点管理区携犬出户不系犬绳或者不佩戴犬牌，所系犬绳长度超过1.5米；
> （七）饲养烈性犬、攻击性犬、大型犬，未进行栓养、圈养，或者未在显著位置张贴警示标牌；
> （八）携烈性犬、攻击性犬、大型犬出户未采取装入犬笼或者加戴嘴套的防护措施；
> （九）遗弃饲养犬只；
> （十）占用公共区域饲养犬只；
> （十一）在住宅区内违法从事犬只养殖、出售、诊疗、寄养、培训、理容、收留等活动，扰乱公共秩序；
> （十二）放任犬吠干扰他人正常生活；
> （十三）犬只在公共场所产生的粪便不立即清除，影响市容环境卫生。
> 养犬人、管理人有前款第一项至第十二项行为的，任何单位和个人可以向公安机关投诉、举报；有前款第十三项行为的，可以向城市管理部门投诉、举报。公安机关、城市管理部门应当依法及时处理。

[第 26 条 · 第一款第六项 · 查看 Lean 形式化](重庆市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十六条第一款第六项。假定是本条例调整的养犬人或管理人携犬出户。
none 为未系绳，some cm 为精确整厘米绳长，不对非整厘米实测值向下取整。
本项三个禁止情形分别为未系绳、未佩牌、所系犬绳过长。 -/
def violation (zone : Zone) (tag : Bool) (leash : Option Nat) : Prop :=
  zone = .key ∧ (leash = none ∨ tag = false ∨ ∃ cm, leash = some cm ∧ 150 < cm)

theorem leashAndTag (tag : Bool) (leash : Option Nat) :
    ¬ violation .key tag leash ↔ tag = true ∧ ∃ cm, leash = some cm ∧ cm ≤ 150 := by
  cases tag <;> cases leash <;> simp [violation]

example : ¬ violation .key true (some 150) := by simp [violation]
example : violation .key false (some 150) := by simp [violation]
example : violation .key true (some 151) := by simp [violation]
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [重庆市养犬管理条例](原文/重庆市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57) | 49 | [16](重庆市养犬管理条例.lean#L14) · [26](重庆市养犬管理条例.lean#L35) |
| [中国（重庆）自由贸易试验区条例](原文/中国（重庆）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887) | 56 | — |
| [重庆市专业技术人员继续教育条例](原文/重庆市专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea) | 20 | — |
| [重庆市专利促进与保护条例](原文/重庆市专利促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66) | 43 | — |
| [重庆市中医药条例](原文/重庆市中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29) | 62 | — |
| [重庆市中小企业促进条例](原文/重庆市中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3) | 59 | — |
| [重庆市义务教育条例](原文/重庆市义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1) | 66 | — |
| [重庆市乡村振兴促进条例](原文/重庆市乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b) | 70 | — |
| [重庆市乡镇人民代表大会工作条例](原文/重庆市乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379) | 52 | — |
| [重庆市产品质量条例](原文/重庆市产品质量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8) | 53 | — |
| [重庆市人力资源市场条例](原文/重庆市人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c) | 50 | — |
| [重庆市人口与计划生育条例](原文/重庆市人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a) | 44 | — |
| [重庆市人民代表大会代表建议批评和意见工作条例](原文/重庆市人民代表大会代表建议批评和意见工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c) | 40 | — |
| [重庆市人民代表大会代表议案工作条例](原文/重庆市人民代表大会代表议案工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720) | 33 | — |
| [重庆市人民代表大会常务委员会关于依法全力开展新冠肺炎疫情防控工作的决定](原文/重庆市人民代表大会常务委员会关于依法全力开展新冠肺炎疫情防控工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170be415b5172e4) | 待核 | — |
| [重庆市人民代表大会常务委员会关于保障和促进统筹城乡综合配套改革试验工作的决定](原文/重庆市人民代表大会常务委员会关于保障和促进统筹城乡综合配套改革试验工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb70e23c5a) | 待核 | — |
| [重庆市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整有关问题的决定](原文/重庆市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整有关问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016705afe65b1406) | 待核 | — |
| [重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定](原文/重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb4fd3ec0) | 7 | — |
| [重庆市人民代表大会常务委员会关于黔江区享受有关民族优惠政策的决定](原文/重庆市人民代表大会常务委员会关于黔江区享受有关民族优惠政策的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800734d41c7) | 待核 | — |
| [重庆市人民代表大会常务委员会讨论决定重大事项的规定](原文/重庆市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670) | 17 | — |
| [重庆市人民代表大会常务委员会议事规则](原文/重庆市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f) | 49 | — |
| [重庆市人民代表大会议事规则](原文/重庆市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5) | 79 | — |
| [重庆市人民调解条例](原文/重庆市人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284) | 34 | — |
| [重庆市人民防空条例](原文/重庆市人民防空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800) | 47 | — |
| [重庆市优化营商环境条例](原文/重庆市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d) | 80 | — |
| [重庆市供用电条例](原文/重庆市供用电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e) | 61 | — |
| [重庆市供销合作社条例](原文/重庆市供销合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736) | 18 | — |
| [重庆市促进开放条例](原文/重庆市促进开放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee) | 49 | — |
| [重庆市促进科技成果转化条例](原文/重庆市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d) | 25 | — |
| [重庆市信访条例](原文/重庆市信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57) | 63 | — |
| [重庆市停车管理条例](原文/重庆市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540) | 56 | — |
| [重庆市全民健身条例](原文/重庆市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472) | 43 | — |
| [重庆市公共场所控制吸烟条例](原文/重庆市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4) | 25 | — |
| [重庆市公共汽车客运条例](原文/重庆市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46) | 66 | — |
| [重庆市公园管理条例](原文/重庆市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60) | 35 | — |
| [重庆市公安机关警务辅助人员条例](原文/重庆市公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16) | 44 | — |
| [重庆市公路管理条例](原文/重庆市公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d) | 74 | — |
| [重庆市养老服务条例](原文/重庆市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d) | 71 | — |
| [重庆市军事设施保护条例](原文/重庆市军事设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43) | 28 | — |
| [重庆市农业机械化促进条例](原文/重庆市农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148) | 42 | — |
| [重庆市农村公路条例](原文/重庆市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6) | 32 | — |
| [重庆市农村初级卫生保健条例](原文/重庆市农村初级卫生保健条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9) | 27 | — |
| [重庆市农村集体资产管理条例](原文/重庆市农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60) | 31 | — |
| [重庆市动物防疫条例](原文/重庆市动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669) | 46 | — |
| [重庆市劳动保障监察条例](原文/重庆市劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d) | 47 | — |
| [重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例](原文/重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82) | 12 | — |
| [重庆市医疗机构管理条例](原文/重庆市医疗机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f) | 71 | — |
| [重庆市单位内部治安保卫工作条例](原文/重庆市单位内部治安保卫工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43) | 18 | — |
| [重庆市厂务公开条例](原文/重庆市厂务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4) | 15 | — |
| [重庆市历史文化名城名镇名村保护条例](原文/重庆市历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294) | 65 | — |
| [重庆市反不正当竞争条例](原文/重庆市反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2) | 43 | — |
| [重庆市反间谍工作条例](原文/重庆市反间谍工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8) | 29 | — |
| [重庆市台湾同胞投资促进条例](原文/重庆市台湾同胞投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11) | 31 | — |
| [重庆市司法鉴定条例](原文/重庆市司法鉴定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2) | 56 | — |
| [重庆市各级人民代表大会常务委员会人事任免工作条例](原文/重庆市各级人民代表大会常务委员会人事任免工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962) | 37 | — |
| [重庆市各级人民代表大会常务委员会规范性文件备案审查条例](原文/重庆市各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752) | 65 | — |
| [重庆市合同格式条款监督条例](原文/重庆市合同格式条款监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128798afd36bd) | 待核 | — |
| [重庆市哲学社会科学发展促进条例](原文/重庆市哲学社会科学发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f) | 32 | — |
| [重庆市国家教育考试条例](原文/重庆市国家教育考试条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022) | 43 | — |
| [重庆市国有土地上房屋征收与补偿条例](原文/重庆市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50) | 54 | — |
| [重庆市国防动员条例](原文/重庆市国防动员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7) | 49 | — |
| [重庆市国防教育条例](原文/重庆市国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06) | 37 | — |
| [重庆市土地房屋权属登记条例](原文/重庆市土地房屋权属登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786) | 99 | — |
| [重庆市土地管理条例](原文/重庆市土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34) | 72 | — |
| [重庆市地名管理条例](原文/重庆市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57) | 34 | — |
| [重庆市地方立法条例](原文/重庆市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30) | 86 | — |
| [重庆市地方金融条例](原文/重庆市地方金融条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f) | 51 | — |
| [重庆市地质灾害防治条例](原文/重庆市地质灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee) | 55 | — |
| [重庆市城乡居民最低生活保障条例](原文/重庆市城乡居民最低生活保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84) | 39 | — |
| [重庆市城乡规划条例](原文/重庆市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238) | 98 | — |
| [重庆市城市供水节水条例](原文/重庆市城市供水节水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb) | 58 | — |
| [重庆市城市园林绿化条例](原文/重庆市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a) | 58 | — |
| [重庆市城市房地产开发经营管理条例](原文/重庆市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4) | 45 | — |
| [重庆市城市管线条例](原文/重庆市城市管线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254) | 52 | — |
| [重庆市城镇房地产交易管理条例](原文/重庆市城镇房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287) | 73 | — |
| [重庆市基层法律服务条例](原文/重庆市基层法律服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334) | 51 | — |
| [重庆市大气污染防治条例](原文/重庆市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a) | 88 | — |
| [重庆市大综合一体化行政执法条例](原文/重庆市大综合一体化行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1) | 27 | — |
| [重庆市大足石刻保护条例](原文/重庆市大足石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a) | 38 | — |
| [重庆市天然气管理条例](原文/重庆市天然气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e) | 65 | — |
| [重庆市失业保险条例](原文/重庆市失业保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26) | 46 | — |
| [重庆市妇女权益保障条例](原文/重庆市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412) | 58 | — |
| [重庆市安全生产条例](原文/重庆市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe) | 67 | — |
| [重庆市宗教事务条例](原文/重庆市宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b72e0322022c3) | 待核 | — |
| [重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22) | 76 | — |
| [重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则](原文/重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7) | 65 | — |
| [重庆市实施《中华人民共和国公共文化服务保障法》办法](原文/重庆市实施《中华人民共和国公共文化服务保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008) | 53 | — |
| [重庆市实施《中华人民共和国农业技术推广法》办法](原文/重庆市实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab) | 40 | — |
| [重庆市实施《中华人民共和国农村土地承包法》办法](原文/重庆市实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5) | 36 | — |
| [重庆市实施《中华人民共和国农民专业合作社法》办法](原文/重庆市实施《中华人民共和国农民专业合作社法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d) | 34 | — |
| [重庆市实施《中华人民共和国反家庭暴力法》办法](原文/重庆市实施《中华人民共和国反家庭暴力法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0) | 45 | — |
| [重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63) | 90 | — |
| [重庆市实施《中华人民共和国国家赔偿法》办法](原文/重庆市实施《中华人民共和国国家赔偿法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd) | 65 | — |
| [重庆市实施《中华人民共和国国家通用语言文字法》办法](原文/重庆市实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a) | 16 | — |
| [重庆市实施《中华人民共和国国旗法》办法](原文/重庆市实施《中华人民共和国国旗法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798) | 26 | — |
| [重庆市实施《中华人民共和国归侨侨眷权益保护法》办法](原文/重庆市实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e) | 30 | — |
| [重庆市实施《中华人民共和国教师法》办法](原文/重庆市实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9) | 24 | — |
| [重庆市实施《中华人民共和国文物保护法》办法](原文/重庆市实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea) | 31 | — |
| [重庆市实施《中华人民共和国村民委员会组织法》办法](原文/重庆市实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57) | 44 | — |
| [重庆市实施《中华人民共和国母婴保健法》办法](原文/重庆市实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5) | 47 | — |
| [重庆市实施《中华人民共和国民族区域自治法》办法](原文/重庆市实施《中华人民共和国民族区域自治法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428) | 43 | — |
| [重庆市实施《中华人民共和国水土保持法》办法](原文/重庆市实施《中华人民共和国水土保持法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384) | 43 | — |
| [重庆市实施《中华人民共和国渔业法》办法](原文/重庆市实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73) | 43 | — |
| [重庆市实施《中华人民共和国红十字会法》办法](原文/重庆市实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e) | 30 | — |
| [重庆市实施《中华人民共和国职业教育法》办法](原文/重庆市实施《中华人民共和国职业教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140) | 33 | — |
| [重庆市实施《中华人民共和国集会游行示威法》办法](原文/重庆市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db) | 24 | — |
| [重庆市实施《长江三峡工程建设移民条例》办法](原文/重庆市实施《长江三峡工程建设移民条例》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be) | 71 | — |
| [重庆市审计条例](原文/重庆市审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7) | 51 | — |
| [重庆市宪法宣誓实施办法](原文/重庆市宪法宣誓实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e) | 13 | — |
| [重庆市家庭教育促进条例](原文/重庆市家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2) | 44 | — |
| [重庆市就业促进条例](原文/重庆市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244) | 52 | — |
| [重庆市居民委员会选举办法](原文/重庆市居民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe) | 56 | — |
| [重庆市川剧保护传承条例](原文/重庆市川剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b) | 32 | — |
| [重庆市工业设计促进条例](原文/重庆市工业设计促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8) | 25 | — |
| [重庆市工会条例](原文/重庆市工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be) | 49 | — |
| [重庆市市容环境卫生管理条例](原文/重庆市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48) | 76 | — |
| [重庆市市政设施管理条例](原文/重庆市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc) | 62 | — |
| [重庆市平安建设条例](原文/重庆市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69) | 54 | — |
| [重庆市建筑管理条例](原文/重庆市建筑管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61) | 64 | — |
| [重庆市建筑节能条例](原文/重庆市建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652) | 42 | — |
| [重庆市建设工程勘察设计管理条例](原文/重庆市建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565) | 49 | — |
| [重庆市开发区条例](原文/重庆市开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb) | 56 | — |
| [重庆市志愿服务条例](原文/重庆市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047) | 41 | — |
| [重庆市惩治拐卖妇女儿童条例](原文/重庆市惩治拐卖妇女儿童条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313) | 24 | — |
| [重庆市慈善条例](原文/重庆市慈善条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84) | 33 | — |
| [重庆市户外广告管理条例](原文/重庆市户外广告管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f) | 38 | — |
| [重庆市技术市场条例](原文/重庆市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42) | 36 | — |
| [重庆市招标投标条例](原文/重庆市招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43) | 81 | — |
| [重庆市推进科技创新中心建设条例](原文/重庆市推进科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc) | 25 | — |
| [重庆市教育督导条例](原文/重庆市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a) | 39 | — |
| [重庆市散居少数民族权益保障条例](原文/重庆市散居少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a) | 39 | — |
| [重庆市数字经济促进条例](原文/重庆市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734) | 53 | — |
| [重庆市数据安全管理条例](原文/重庆市数据安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4) | 45 | — |
| [重庆市数据条例](原文/重庆市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffcc722391725) | 待核 | — |
| [重庆市文明行为促进条例](原文/重庆市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725) | 61 | — |
| [重庆市旅游条例](原文/重庆市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576) | 76 | — |
| [重庆市智能网联汽车发展促进条例](原文/重庆市智能网联汽车发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7) | 47 | — |
| [重庆市未成年人保护条例](原文/重庆市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405) | 66 | — |
| [重庆市村民委员会选举办法](原文/重庆市村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce) | 58 | — |
| [重庆市村镇供水条例](原文/重庆市村镇供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e) | 57 | — |
| [重庆市村镇规划建设管理条例](原文/重庆市村镇规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b) | 54 | — |
| [重庆市林地保护管理条例](原文/重庆市林地保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae) | 29 | — |
| [重庆市查禁赌博条例](原文/重庆市查禁赌博条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09) | 21 | — |
| [重庆市标准化条例](原文/重庆市标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21) | 44 | — |
| [重庆市档案条例](原文/重庆市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9) | 50 | — |
| [重庆市森林防火条例](原文/重庆市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00) | 50 | — |
| [重庆市植物检疫条例](原文/重庆市植物检疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35) | 35 | — |
| [重庆市残疾人保障条例](原文/重庆市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a) | 52 | — |
| [重庆市殡葬管理条例](原文/重庆市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4) | 34 | — |
| [重庆市民兵预备役工作条例](原文/重庆市民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc) | 39 | — |
| [重庆市民用航空条例](原文/重庆市民用航空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26) | 60 | — |
| [重庆市民营经济促进条例](原文/重庆市民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857) | 61 | — |
| [重庆市气象条例](原文/重庆市气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a) | 24 | — |
| [重庆市气象灾害防御条例](原文/重庆市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d) | 44 | — |
| [重庆市水上交通安全管理条例](原文/重庆市水上交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e) | 49 | — |
| [重庆市水利工程管理条例](原文/重庆市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5686b40630) | 待核 | — |
| [重庆市水域治安管理条例](原文/重庆市水域治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157) | 43 | — |
| [重庆市水文条例](原文/重庆市水文条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056) | 40 | — |
| [重庆市水污染防治条例](原文/重庆市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e) | 70 | — |
| [重庆市水资源管理条例](原文/重庆市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78) | 45 | — |
| [重庆市水路运输管理条例](原文/重庆市水路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77) | 44 | — |
| [重庆市河道管理条例](原文/重庆市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681) | 42 | — |
| [重庆市河长制条例](原文/重庆市河长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57) | 35 | — |
| [重庆市法律援助条例](原文/重庆市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e) | 19 | — |
| [重庆市测绘地理信息条例](原文/重庆市测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480) | 60 | — |
| [重庆市消费者权益保护条例](原文/重庆市消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0) | 62 | — |
| [重庆市消防条例](原文/重庆市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52) | 78 | — |
| [重庆市涉案财物价格认定条例](原文/重庆市涉案财物价格认定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24) | 34 | — |
| [重庆市液化石油气经营管理条例](原文/重庆市液化石油气经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528) | 42 | — |
| [重庆市港口条例](原文/重庆市港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46) | 35 | — |
| [重庆市湿地保护条例](原文/重庆市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40) | 35 | — |
| [重庆市烟草专卖管理条例](原文/重庆市烟草专卖管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d) | 41 | — |
| [重庆市燃放烟花爆竹管理条例](原文/重庆市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01) | 21 | — |
| [重庆市爱国卫生条例](原文/重庆市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8) | 37 | — |
| [重庆市物业管理条例](原文/重庆市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312) | 112 | — |
| [重庆市特种设备安全条例](原文/重庆市特种设备安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52) | 70 | — |
| [重庆市献血条例](原文/重庆市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd) | 44 | — |
| [重庆市环境保护条例](原文/重庆市环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d) | 102 | — |
| [重庆市生态文明宣传教育条例](原文/重庆市生态文明宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b) | 34 | — |
| [重庆市生活垃圾管理条例](原文/重庆市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d) | 69 | — |
| [重庆市电信条例](原文/重庆市电信条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215) | 33 | — |
| [重庆市电动自行车充换电设施安全管理规定](原文/重庆市电动自行车充换电设施安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807) | 19 | — |
| [重庆市矛盾纠纷多元化解促进条例](原文/重庆市矛盾纠纷多元化解促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a) | 40 | — |
| [重庆市知识产权保护和促进条例](原文/重庆市知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51) | 55 | — |
| [重庆市矿产资源管理条例](原文/重庆市矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3) | 62 | — |
| [重庆市社会保障卡一卡通条例](原文/重庆市社会保障卡一卡通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736) | 23 | — |
| [重庆市社会信用条例](原文/重庆市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b) | 57 | — |
| [重庆市禁止非法增加企业负担条例](原文/重庆市禁止非法增加企业负担条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65) | 37 | — |
| [重庆市禁毒条例](原文/重庆市禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3) | 60 | — |
| [重庆市种子条例](原文/重庆市种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5) | 34 | — |
| [重庆市科学技术协会条例](原文/重庆市科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5) | 24 | — |
| [重庆市科学技术普及条例](原文/重庆市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0) | 33 | — |
| [重庆市科技创新促进条例](原文/重庆市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299) | 71 | — |
| [重庆市突发事件应对条例](原文/重庆市突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627) | 68 | — |
| [重庆市精神卫生条例](原文/重庆市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38) | 55 | — |
| [重庆市红色资源保护传承规定](原文/重庆市红色资源保护传承规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e) | 26 | — |
| [重庆市统计管理条例](原文/重庆市统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5) | 47 | — |
| [重庆市绿化条例](原文/重庆市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a) | 33 | — |
| [重庆市老年人权益保障条例](原文/重庆市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151) | 69 | — |
| [重庆市职工权益保障条例](原文/重庆市职工权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5) | 60 | — |
| [重庆市自然灾害避险人员转移条例](原文/重庆市自然灾害避险人员转移条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2) | 30 | — |
| [重庆市航道管理条例](原文/重庆市航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb) | 46 | — |
| [重庆市船舶污染防治条例](原文/重庆市船舶污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d) | 38 | — |
| [重庆市艾滋病防治条例](原文/重庆市艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54) | 51 | — |
| [重庆市节约能源条例](原文/重庆市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed) | 41 | — |
| [重庆市蚕种管理条例](原文/重庆市蚕种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809) | 45 | — |
| [重庆市行政事业性收费管理条例](原文/重庆市行政事业性收费管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302) | 42 | — |
| [重庆市行政执法监督条例](原文/重庆市行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7) | 25 | — |
| [重庆市行政执法责任制条例](原文/重庆市行政执法责任制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8) | 23 | — |
| [重庆市见义勇为人员奖励和保护条例](原文/重庆市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61) | 45 | — |
| [重庆市规范性文件管理条例](原文/重庆市规范性文件管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37) | 41 | — |
| [重庆市计算机信息系统安全保护条例](原文/重庆市计算机信息系统安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570) | 26 | — |
| [重庆市计量监督管理条例](原文/重庆市计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab) | 48 | — |
| [重庆市轨道交通条例](原文/重庆市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192) | 69 | — |
| [重庆市道路交通安全条例](原文/重庆市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0) | 94 | — |
| [重庆市道路运输管理条例](原文/重庆市道路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b) | 96 | — |
| [重庆市遗体和人体器官捐献条例](原文/重庆市遗体和人体器官捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a) | 50 | — |
| [重庆市邮政条例](原文/重庆市邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874) | 65 | — |
| [重庆市野生动物保护规定](原文/重庆市野生动物保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d) | 30 | — |
| [重庆市铁路安全管理条例](原文/重庆市铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d) | 58 | — |
| [重庆市长江防护林体系管理条例](原文/重庆市长江防护林体系管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02) | 44 | — |
| [重庆市防汛抗旱条例](原文/重庆市防汛抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb) | 57 | — |
| [重庆市防震减灾条例](原文/重庆市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6) | 37 | — |
| [重庆市集体合同条例](原文/重庆市集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498) | 58 | — |
| [重庆市青年创业促进条例](原文/重庆市青年创业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831) | 28 | — |
| [重庆市非物质文化遗产条例](原文/重庆市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52) | 41 | — |
| [重庆市预算审查监督条例](原文/重庆市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad) | 44 | — |
| [重庆市预防未成年人犯罪条例](原文/重庆市预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423) | 58 | — |
| [重庆市风景名胜区条例](原文/重庆市风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a) | 46 | — |
| [重庆市食品生产加工小作坊和食品摊贩管理条例](原文/重庆市食品生产加工小作坊和食品摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37) | 62 | — |
| [重庆市高等级公路管线工程建设管理条例](原文/重庆市高等级公路管线工程建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff) | 21 | — |
| [重庆火锅产业发展促进条例](原文/重庆火锅产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce) | 28 | — |
