# 贵州省地方性法规

[返回贵州省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **218 件**。其中 211 件合计 **9,657 条**，7 件条数待核。已开始 1 件，含 1 条规则和 0 条施行日。

## 原文与 Lean 形式化

### [贵州省人口与计划生育条例](https://wjw.guizhou.gov.cn/ztzl_500663/hmzcmbk/202501/P020250107385700512152.pdf)

2021年9月29日第七次修正。

> 第三十三条　国家机关工作人员、企业事业单位职工依法登记结婚的，除享受国家规定的婚假外，增加婚假10天；符合政策生育的，除享受国家规定的产假外，女方增加产假60天，男方享受护理假15天，3周岁以下婴幼儿的父母双方每年享受育儿假各10天；接受节育手术的，按照规定享受休假。在享受以上规定假期间的工资照发，福利待遇不变，不影响考勤、考核和晋级、晋职、提薪。

[第 33 条 · 第一句中有关产假的规定 · 查看 Lean 形式化](贵州省人口与计划生育条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def maternityDays (national : Nat) : Nat := national + 60

theorem compareTotals (first second : Nat) :
    maternityDays first ≤ maternityDays second ↔ first ≤ second := by
  unfold maternityDays
  omega

example : maternityDays 100 = 160 := by decide
example : maternityDays 110 - maternityDays 100 = 10 := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [贵州省人口与计划生育条例](原文/贵州省人口与计划生育条例.md) | [法源](https://wjw.guizhou.gov.cn/ztzl_500663/hmzcmbk/202501/P020250107385700512152.pdf) | 49 | [33](贵州省人口与计划生育条例.lean#L14) |
| [贵州省专利条例](原文/贵州省专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db) | 50 | — |
| [贵州省中医药条例](原文/贵州省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627) | 73 | — |
| [贵州省中小企业促进条例](原文/贵州省中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b) | 50 | — |
| [贵州省义务教育条例](原文/贵州省义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700) | 72 | — |
| [贵州省义务植树条例](原文/贵州省义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d) | 24 | — |
| [贵州省乌江保护条例](原文/贵州省乌江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135) | 85 | — |
| [贵州省乡村振兴促进条例](原文/贵州省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc) | 72 | — |
| [贵州省乡镇人民代表大会工作条例](原文/贵州省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb) | 31 | — |
| [贵州省交通建设工程质量安全监督条例](原文/贵州省交通建设工程质量安全监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b) | 68 | — |
| [贵州省交通运输综合行政执法条例](原文/贵州省交通运输综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c) | 27 | — |
| [贵州省产品质量监督条例](原文/贵州省产品质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce) | 30 | — |
| [贵州省人力资源市场条例](原文/贵州省人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719) | 38 | — |
| [贵州省人工影响天气条例](原文/贵州省人工影响天气条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f) | 31 | — |
| [贵州省人民代表大会代表议案和建议办理条例](原文/贵州省人民代表大会代表议案和建议办理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a) | 50 | — |
| [贵州省人民代表大会常务委员会关于大气污染物和水污染物环境保护税适用税额的决定](原文/贵州省人民代表大会常务委员会关于大气污染物和水污染物环境保护税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c55e9fdc2f6b) | 待核 | — |
| [贵州省人民代表大会常务委员会关于省人民政府机构改革涉及省地方性法规规定的行政机关职责调整问题的决定](原文/贵州省人民代表大会常务委员会关于省人民政府机构改革涉及省地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169a2fdc3126a8d) | 待核 | — |
| [贵州省人民代表大会常务委员会关于贵州省政府规章设定罚款限额的规定](原文/贵州省人民代表大会常务委员会关于贵州省政府规章设定罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c641bc2c6738) | 待核 | — |
| [贵州省人民代表大会常务委员会关于贵州省耕地占用税适用税额的决定](原文/贵州省人民代表大会常务委员会关于贵州省耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d140e1e79581c) | 待核 | — |
| [贵州省人民代表大会常务委员会组成人员守则](原文/贵州省人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf17a6aa1251) | 24 | — |
| [贵州省人民代表大会常务委员会讨论决定重大事项的规定](原文/贵州省人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44) | 20 | — |
| [贵州省人民代表大会常务委员会议事规则](原文/贵州省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124) | 50 | — |
| [贵州省人民代表大会议事规则](原文/贵州省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0) | 77 | — |
| [贵州省人民调解条例](原文/贵州省人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c) | 58 | — |
| [贵州省人民防空条例](原文/贵州省人民防空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4) | 30 | — |
| [贵州省价格条例](原文/贵州省价格条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd) | 31 | — |
| [贵州省企业工资集体协商条例](原文/贵州省企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0) | 45 | — |
| [贵州省企业民主管理条例](原文/贵州省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a) | 37 | — |
| [贵州省企业集体合同条例](原文/贵州省企业集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df) | 34 | — |
| [贵州省优化营商环境条例](原文/贵州省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15) | 80 | — |
| [贵州省优秀民族文化传承发展促进条例](原文/贵州省优秀民族文化传承发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04) | 50 | — |
| [贵州省传统村落保护和发展条例](原文/贵州省传统村落保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6) | 53 | — |
| [贵州省体育条例](原文/贵州省体育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2) | 62 | — |
| [贵州省促进供销合作社发展条例](原文/贵州省促进供销合作社发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3) | 35 | — |
| [贵州省促进民族团结进步条例](原文/贵州省促进民族团结进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a) | 38 | — |
| [贵州省促进科技成果转化条例](原文/贵州省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6) | 52 | — |
| [贵州省保健用品管理条例](原文/贵州省保健用品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977) | 34 | — |
| [贵州省信息化条例](原文/贵州省信息化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a) | 47 | — |
| [贵州省信息基础设施条例](原文/贵州省信息基础设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471) | 48 | — |
| [贵州省全民阅读促进条例](原文/贵州省全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0) | 44 | — |
| [贵州省公共图书馆条例](原文/贵州省公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94) | 53 | — |
| [贵州省公共文化服务保障条例](原文/贵州省公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4) | 58 | — |
| [贵州省公安机关警务辅助人员条例](原文/贵州省公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83) | 51 | — |
| [贵州省公证条例](原文/贵州省公证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919) | 41 | — |
| [贵州省公路条例](原文/贵州省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a) | 65 | — |
| [贵州省养老服务条例](原文/贵州省养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75) | 90 | — |
| [贵州省农业技术推广条例](原文/贵州省农业技术推广条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6) | 34 | — |
| [贵州省农业机械管理条例](原文/贵州省农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e) | 36 | — |
| [贵州省农产品质量安全条例](原文/贵州省农产品质量安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657) | 36 | — |
| [贵州省农作物种子条例](原文/贵州省农作物种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e) | 70 | — |
| [贵州省农村供水条例](原文/贵州省农村供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867) | 44 | — |
| [贵州省农村集体资产管理条例](原文/贵州省农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69) | 26 | — |
| [贵州省动物防疫条例](原文/贵州省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8) | 45 | — |
| [贵州省劳动保障监察条例](原文/贵州省劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c2830899) | 待核 | — |
| [贵州省华侨捐赠公益事业条例](原文/贵州省华侨捐赠公益事业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e) | 25 | — |
| [贵州省华侨权益保护条例](原文/贵州省华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4) | 34 | — |
| [贵州省反不正当竞争条例](原文/贵州省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b) | 28 | — |
| [贵州省反家庭暴力条例](原文/贵州省反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692) | 40 | — |
| [贵州省反窃电条例](原文/贵州省反窃电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644) | 26 | — |
| [贵州省古树名木大树保护条例](原文/贵州省古树名木大树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6) | 52 | — |
| [贵州省古茶树保护条例](原文/贵州省古茶树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b) | 27 | — |
| [贵州省司法鉴定条例](原文/贵州省司法鉴定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9) | 58 | — |
| [贵州省各级人民代表大会代表选举条例](原文/贵州省各级人民代表大会代表选举条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a) | 57 | — |
| [贵州省各级人民代表大会常务委员会人事任免条例](原文/贵州省各级人民代表大会常务委员会人事任免条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4) | 29 | — |
| [贵州省各级人民代表大会常务委员会监督条例](原文/贵州省各级人民代表大会常务委员会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f) | 56 | — |
| [贵州省各级人民代表大会常务委员会规范性文件备案审查条例](原文/贵州省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93) | 60 | — |
| [贵州省合同监督条例](原文/贵州省合同监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651) | 25 | — |
| [贵州省噪声污染防治条例](原文/贵州省噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61) | 61 | — |
| [贵州省固体废物污染环境防治条例](原文/贵州省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38) | 62 | — |
| [贵州省国家通用语言文字条例](原文/贵州省国家通用语言文字条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546) | 17 | — |
| [贵州省国有林场条例](原文/贵州省国有林场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964) | 37 | — |
| [贵州省国防教育条例](原文/贵州省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202) | 26 | — |
| [贵州省土地整治条例](原文/贵州省土地整治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd) | 36 | — |
| [贵州省土地管理条例](原文/贵州省土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e) | 63 | — |
| [贵州省地方志工作条例](原文/贵州省地方志工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47) | 31 | — |
| [贵州省地方立法条例](原文/贵州省地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2) | 72 | — |
| [贵州省地方金融监督管理条例](原文/贵州省地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee4b64677ecb) | 待核 | — |
| [贵州省地质环境管理条例](原文/贵州省地质环境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f) | 44 | — |
| [贵州省城乡规划条例](原文/贵州省城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7) | 57 | — |
| [贵州省城市公共交通条例](原文/贵州省城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1) | 63 | — |
| [贵州省城市居民委员会选举办法](原文/贵州省城市居民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134) | 42 | — |
| [贵州省城市市容和环境卫生管理条例](原文/贵州省城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd) | 47 | — |
| [贵州省城镇房地产开发经营管理条例](原文/贵州省城镇房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de) | 67 | — |
| [贵州省城镇燃气管理条例](原文/贵州省城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf) | 49 | — |
| [贵州省基本农田保护条例](原文/贵州省基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3) | 32 | — |
| [贵州省夜郎湖水资源环境保护条例](原文/贵州省夜郎湖水资源环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5) | 25 | — |
| [贵州省大扶贫条例](原文/贵州省大扶贫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de) | 92 | — |
| [贵州省大数据发展应用促进条例](原文/贵州省大数据发展应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e) | 51 | — |
| [贵州省大数据安全保障条例](原文/贵州省大数据安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6) | 61 | — |
| [贵州省大气污染防治条例](原文/贵州省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53) | 73 | — |
| [贵州省学前教育条例](原文/贵州省学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab) | 34 | — |
| [贵州省学校学生人身伤害事故预防与处理条例](原文/贵州省学校学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8) | 47 | — |
| [贵州省安全技术防范管理条例](原文/贵州省安全技术防范管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5) | 27 | — |
| [贵州省安全生产条例](原文/贵州省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60) | 75 | — |
| [贵州省安顺屯堡文化遗产保护条例](原文/贵州省安顺屯堡文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9) | 44 | — |
| [贵州省宗教事务条例](原文/贵州省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb) | 64 | — |
| [贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c) | 53 | — |
| [贵州省实施《中华人民共和国反恐怖主义法》办法](原文/贵州省实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177) | 30 | — |
| [贵州省实施《中华人民共和国城市居民委员会组织法》办法](原文/贵州省实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6) | 28 | — |
| [贵州省实施《中华人民共和国妇女权益保障法》办法](原文/贵州省实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02) | 49 | — |
| [贵州省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/贵州省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb) | 28 | — |
| [贵州省实施《中华人民共和国村民委员会组织法》办法](原文/贵州省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390) | 31 | — |
| [贵州省实施《中华人民共和国民族区域自治法》若干规定](原文/贵州省实施《中华人民共和国民族区域自治法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895) | 44 | — |
| [贵州省实施《中华人民共和国水法》办法](原文/贵州省实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6) | 35 | — |
| [贵州省实施《中华人民共和国烟草专卖法》办法](原文/贵州省实施《中华人民共和国烟草专卖法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72) | 30 | — |
| [贵州省实施《中华人民共和国集会游行示威法》办法](原文/贵州省实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3) | 29 | — |
| [贵州省就业促进条例](原文/贵州省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8) | 33 | — |
| [贵州省工会条例](原文/贵州省工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c) | 48 | — |
| [贵州省工伤保险条例](原文/贵州省工伤保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e) | 32 | — |
| [贵州省市政公用事业特许经营管理条例](原文/贵州省市政公用事业特许经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5) | 40 | — |
| [贵州省广播电视管理条例](原文/贵州省广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716) | 40 | — |
| [贵州省建筑市场管理条例](原文/贵州省建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74) | 74 | — |
| [贵州省开发区条例](原文/贵州省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1) | 40 | — |
| [贵州省征兵工作条例](原文/贵州省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884) | 29 | — |
| [贵州省慈善条例](原文/贵州省慈善条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9) | 35 | — |
| [贵州省招标投标条例](原文/贵州省招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd) | 56 | — |
| [贵州省政务服务条例](原文/贵州省政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b) | 60 | — |
| [贵州省政府数据共享开放条例](原文/贵州省政府数据共享开放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7) | 45 | — |
| [贵州省教师条例](原文/贵州省教师条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7) | 34 | — |
| [贵州省数据流通交易促进条例](原文/贵州省数据流通交易促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762) | 40 | — |
| [贵州省文明行为促进条例](原文/贵州省文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1) | 52 | — |
| [贵州省文物保护条例](原文/贵州省文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851) | 30 | — |
| [贵州省新型墙体材料促进条例](原文/贵州省新型墙体材料促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d) | 26 | — |
| [贵州省旅游条例](原文/贵州省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241) | 72 | — |
| [贵州省无线电管理条例](原文/贵州省无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6) | 50 | — |
| [贵州省未成年人保护条例](原文/贵州省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c) | 88 | — |
| [贵州省未成年人家庭教育促进条例](原文/贵州省未成年人家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139) | 41 | — |
| [贵州省村民委员会选举办法](原文/贵州省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7) | 42 | — |
| [贵州省林业有害生物防治条例](原文/贵州省林业有害生物防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470) | 41 | — |
| [贵州省林地管理条例](原文/贵州省林地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f) | 29 | — |
| [贵州省林木种苗条例](原文/贵州省林木种苗条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab) | 51 | — |
| [贵州省档案条例](原文/贵州省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1) | 50 | — |
| [贵州省森林公园管理条例](原文/贵州省森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d) | 45 | — |
| [贵州省森林条例](原文/贵州省森林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571) | 28 | — |
| [贵州省森林林木林地流转条例](原文/贵州省森林林木林地流转条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79) | 31 | — |
| [贵州省森林防火条例](原文/贵州省森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736) | 45 | — |
| [贵州省残疾人保障条例](原文/贵州省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424) | 54 | — |
| [贵州省殡葬管理条例](原文/贵州省殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0) | 29 | — |
| [贵州省母婴保健条例](原文/贵州省母婴保健条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d) | 29 | — |
| [贵州省民兵预备役工作条例](原文/贵州省民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644) | 21 | — |
| [贵州省民办教育促进条例](原文/贵州省民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535) | 27 | — |
| [贵州省民族乡保护和发展条例](原文/贵州省民族乡保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72) | 33 | — |
| [贵州省民用建筑节能条例](原文/贵州省民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf) | 54 | — |
| [贵州省民用运输机场管理条例](原文/贵州省民用运输机场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c) | 57 | — |
| [贵州省民营经济促进条例](原文/贵州省民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607) | 64 | — |
| [贵州省气候资源开发利用和保护条例](原文/贵州省气候资源开发利用和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7) | 26 | — |
| [贵州省气象条例](原文/贵州省气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2) | 35 | — |
| [贵州省气象灾害防御条例](原文/贵州省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b) | 33 | — |
| [贵州省水利工程管理条例](原文/贵州省水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465) | 33 | — |
| [贵州省水土保持条例](原文/贵州省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb) | 46 | — |
| [贵州省水污染防治条例](原文/贵州省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1) | 88 | — |
| [贵州省水资源保护条例](原文/贵州省水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc) | 41 | — |
| [贵州省水路交通管理条例](原文/贵州省水路交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1) | 54 | — |
| [贵州省河道条例](原文/贵州省河道条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140) | 52 | — |
| [贵州省法律援助条例](原文/贵州省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad) | 25 | — |
| [贵州省法治宣传教育条例](原文/贵州省法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9) | 31 | — |
| [贵州省测绘条例](原文/贵州省测绘条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c) | 53 | — |
| [贵州省消费者权益保护条例](原文/贵州省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d) | 63 | — |
| [贵州省消防条例](原文/贵州省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3) | 72 | — |
| [贵州省渔业条例](原文/贵州省渔业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c) | 31 | — |
| [贵州省湿地保护条例](原文/贵州省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c) | 34 | — |
| [贵州省爱国卫生工作条例](原文/贵州省爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e) | 27 | — |
| [贵州省物业管理条例](原文/贵州省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da) | 85 | — |
| [贵州省献血条例](原文/贵州省献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084) | 31 | — |
| [贵州省生态文明建设促进条例](原文/贵州省生态文明建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1) | 69 | — |
| [贵州省生态环境保护条例](原文/贵州省生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13) | 67 | — |
| [贵州省生活饮用水卫生监督管理条例](原文/贵州省生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813) | 28 | — |
| [贵州省电梯条例](原文/贵州省电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6) | 77 | — |
| [贵州省畜禽屠宰条例](原文/贵州省畜禽屠宰条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f) | 49 | — |
| [贵州省畜禽遗传资源保护利用条例](原文/贵州省畜禽遗传资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd) | 29 | — |
| [贵州省矛盾纠纷多元化解条例](原文/贵州省矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164) | 40 | — |
| [贵州省石油天然气管道建设和保护条例](原文/贵州省石油天然气管道建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c) | 40 | — |
| [贵州省矿产资源条例](原文/贵州省矿产资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2) | 58 | — |
| [贵州省社会信用条例](原文/贵州省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d) | 60 | — |
| [贵州省社会科学普及条例](原文/贵州省社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c) | 35 | — |
| [贵州省禁毒条例](原文/贵州省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7) | 46 | — |
| [贵州省科学技术协会条例](原文/贵州省科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97) | 30 | — |
| [贵州省科学技术普及条例](原文/贵州省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493) | 33 | — |
| [贵州省科学技术资金投入管理条例](原文/贵州省科学技术资金投入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594) | 26 | — |
| [贵州省科学技术进步条例](原文/贵州省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4) | 50 | — |
| [贵州省粮食安全保障条例](原文/贵州省粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde) | 41 | — |
| [贵州省精神卫生条例](原文/贵州省精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307) | 51 | — |
| [贵州省红十字会条例](原文/贵州省红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d) | 23 | — |
| [贵州省红枫湖百花湖水资源环境保护条例](原文/贵州省红枫湖百花湖水资源环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d) | 39 | — |
| [贵州省红色资源保护传承利用条例](原文/贵州省红色资源保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa) | 45 | — |
| [贵州省组织实施宪法宣誓制度办法](原文/贵州省组织实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a53a2ec840502) | 10 | — |
| [贵州省统计管理条例](原文/贵州省统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e) | 46 | — |
| [贵州省绿化条例](原文/贵州省绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9) | 37 | — |
| [贵州省老年人权益保障条例](原文/贵州省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6) | 42 | — |
| [贵州省老年教育条例](原文/贵州省老年教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898) | 29 | — |
| [贵州省职业教育条例](原文/贵州省职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de) | 50 | — |
| [贵州省自然灾害防治条例](原文/贵州省自然灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20) | 71 | — |
| [贵州省节约用水条例](原文/贵州省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb) | 42 | — |
| [贵州省节约能源条例](原文/贵州省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5) | 60 | — |
| [贵州省茶产业发展条例](原文/贵州省茶产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3) | 60 | — |
| [贵州省街道人大工作条例](原文/贵州省街道人大工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82) | 18 | — |
| [贵州省见义勇为人员奖励和保护条例](原文/贵州省见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6) | 45 | — |
| [贵州省计量监督管理条例](原文/贵州省计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd) | 38 | — |
| [贵州省赤水河流域保护条例](原文/贵州省赤水河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575) | 86 | — |
| [贵州省赤水河流域酱香型白酒生产环境保护条例](原文/贵州省赤水河流域酱香型白酒生产环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506) | 51 | — |
| [贵州省道路交通安全条例](原文/贵州省道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55) | 77 | — |
| [贵州省道路交通安全违法行为罚款规定](原文/贵州省道路交通安全违法行为罚款规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00) | 35 | — |
| [贵州省道路运输条例](原文/贵州省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67) | 60 | — |
| [贵州省邮政条例](原文/贵州省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61) | 56 | — |
| [贵州省野生动物保护条例](原文/贵州省野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72) | 44 | — |
| [贵州省铁路安全管理条例](原文/贵州省铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f072383017f07940a4101a9) | 待核 | — |
| [贵州省长征国家文化公园条例](原文/贵州省长征国家文化公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634) | 52 | — |
| [贵州省防洪条例](原文/贵州省防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f) | 42 | — |
| [贵州省防震减灾条例](原文/贵州省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427) | 38 | — |
| [贵州省非物质文化遗产保护条例](原文/贵州省非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b) | 54 | — |
| [贵州省预算审查监督条例](原文/贵州省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a) | 49 | — |
| [贵州省预防未成年人犯罪条例](原文/贵州省预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3) | 31 | — |
| [贵州省风景名胜区条例](原文/贵州省风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b) | 61 | — |
| [贵州省食品安全条例](原文/贵州省食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f) | 91 | — |
| [贵州省食盐管理条例](原文/贵州省食盐管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6) | 33 | — |
| [贵州省高新技术产业发展条例](原文/贵州省高新技术产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8) | 36 | — |
| [贵州省高速公路管理条例](原文/贵州省高速公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173) | 66 | — |
| [贵州省黔中水利枢纽工程管理条例](原文/贵州省黔中水利枢纽工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c) | 35 | — |
