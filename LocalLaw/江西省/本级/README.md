# 江西省地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **220 件**。其中 210 件合计 **9,563 条**，10 件条数待核。已开始 1 件，含 1 条规则和 0 条施行日。

## 原文与 Lean 形式化

### [江西省人口与计划生育条例](https://www.quannan.gov.cn/qnxxxgk/wsjkxx/202501/ae41a9684125499799de1b202db63d5f.shtml)

2021年9月29日第四次修正。

> 第三十一条　……增加产假九十日，并给予男方护理假三十日;……

[第 31 条 · （产假和护理假） · 查看 Lean 形式化](江西省人口与计划生育条例.lean#L17)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meets (extraMaternity nursing : Nat) : Prop :=
  90 ≤ extraMaternity ∧ 30 ≤ nursing

theorem allocation_iff (m n : Nat) (h : m + n = 120) :
    meets m n ↔ m = 90 ∧ n = 30 := by
  unfold meets
  omega

example : meets 90 30 ∧ ¬ meets 91 29 := by unfold meets; decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [江西省人口与计划生育条例](原文/江西省人口与计划生育条例.md) | [法源](https://www.quannan.gov.cn/qnxxxgk/wsjkxx/202501/ae41a9684125499799de1b202db63d5f.shtml) | 51 | [31](江西省人口与计划生育条例.lean#L17) |
| [江西省三清山风景名胜区管理条例](原文/江西省三清山风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33) | 43 | — |
| [江西省专利促进条例](原文/江西省专利促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496) | 46 | — |
| [江西省中医药条例](原文/江西省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418) | 56 | — |
| [江西省中小企业促进条例](原文/江西省中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0) | 63 | — |
| [江西省义务教育条例](原文/江西省义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c) | 65 | — |
| [江西省乡村振兴促进条例](原文/江西省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc79a1aec0629) | 待核 | — |
| [江西省乡镇人民代表大会工作条例](原文/江西省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091) | 31 | — |
| [江西省井冈山风景名胜区管理条例](原文/江西省井冈山风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d) | 41 | — |
| [江西省交通建设工程质量与安全生产监督管理条例](原文/江西省交通建设工程质量与安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6) | 56 | — |
| [江西省产品质量监督管理条例](原文/江西省产品质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872) | 44 | — |
| [江西省人力资源市场条例](原文/江西省人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025) | 57 | — |
| [江西省人民代表大会常务委员会主任会议议事规则](原文/江西省人民代表大会常务委员会主任会议议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205) | 13 | — |
| [江西省人民代表大会常务委员会人事任免办法](原文/江西省人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa) | 28 | — |
| [江西省人民代表大会常务委员会关于政府规章设定罚款限额的规定](原文/江西省人民代表大会常务委员会关于政府规章设定罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0e45163ae4) | 5 | — |
| [江西省人民代表大会常务委员会组成人员守则](原文/江西省人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa60c153b76) | 18 | — |
| [江西省人民代表大会常务委员会议事规则](原文/江西省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40) | 37 | — |
| [江西省人民代表大会议事规则](原文/江西省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97) | 66 | — |
| [江西省企业工会工作条例](原文/江西省企业工会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072) | 48 | — |
| [江西省企业工资集体协商条例](原文/江西省企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e) | 43 | — |
| [江西省企业权益保护条例](原文/江西省企业权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872) | 30 | — |
| [江西省企业负担监督管理条例](原文/江西省企业负担监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10) | 34 | — |
| [江西省优化营商环境条例](原文/江西省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8) | 70 | — |
| [江西省传统村落保护条例](原文/江西省传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09) | 57 | — |
| [江西省促进发展新型墙体材料条例](原文/江西省促进发展新型墙体材料条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd) | 25 | — |
| [江西省促进散装水泥和预拌混凝土发展条例](原文/江西省促进散装水泥和预拌混凝土发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463) | 20 | — |
| [江西省促进科技成果转化条例](原文/江西省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496) | 35 | — |
| [江西省促进革命老区振兴发展条例](原文/江西省促进革命老区振兴发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321ae101888fb5bf940cd1) | 待核 | — |
| [江西省保护人民代表大会代表人身自由的规定](原文/江西省保护人民代表大会代表人身自由的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001920a9d7e8d243d) | 11 | — |
| [江西省保护公民举报权利条例](原文/江西省保护公民举报权利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49) | 19 | — |
| [江西省保护性开采的特定矿种管理条例](原文/江西省保护性开采的特定矿种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833) | 28 | — |
| [江西省候鸟保护条例](原文/江西省候鸟保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad) | 52 | — |
| [江西省先进制造业促进条例](原文/江西省先进制造业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440) | 26 | — |
| [江西省公共文化服务保障条例](原文/江西省公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e) | 57 | — |
| [江西省公民义务植树条例](原文/江西省公民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873) | 21 | — |
| [江西省公路条例](原文/江西省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e) | 74 | — |
| [江西省公路路政管理条例](原文/江西省公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb) | 54 | — |
| [江西省养老服务条例](原文/江西省养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d69c4afbd421e) | 待核 | — |
| [江西省军事设施保护条例](原文/江西省军事设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739) | 37 | — |
| [江西省军人军属权益保障条例](原文/江西省军人军属权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8) | 33 | — |
| [江西省军人抚恤优待办法](原文/江西省军人抚恤优待办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f) | 42 | — |
| [江西省农业机械管理条例](原文/江西省农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2) | 56 | — |
| [江西省农业生态环境保护条例](原文/江西省农业生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc) | 60 | — |
| [江西省农作物种子条例](原文/江西省农作物种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad) | 51 | — |
| [江西省农民专业合作社条例](原文/江西省农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca) | 46 | — |
| [江西省农民负担监督管理条例](原文/江西省农民负担监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7) | 33 | — |
| [江西省农田水利条例](原文/江西省农田水利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b) | 31 | — |
| [江西省出版监督管理条例](原文/江西省出版监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0) | 55 | — |
| [江西省动物防疫条例](原文/江西省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395) | 51 | — |
| [江西省劳动保障监察条例](原文/江西省劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06) | 37 | — |
| [江西省医疗纠纷预防与处理条例](原文/江西省医疗纠纷预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d) | 65 | — |
| [江西省厂务公开条例](原文/江西省厂务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57) | 18 | — |
| [江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定](原文/江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947) | 42 | — |
| [江西省反不正当竞争条例](原文/江西省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b) | 28 | — |
| [江西省反窃电办法](原文/江西省反窃电办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd) | 34 | — |
| [江西省反间谍工作条例](原文/江西省反间谍工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22) | 56 | — |
| [江西省发展个体私营经济条例](原文/江西省发展个体私营经济条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c) | 37 | — |
| [江西省古树名木保护条例](原文/江西省古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875) | 30 | — |
| [江西省司法鉴定条例](原文/江西省司法鉴定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2) | 56 | — |
| [江西省各级人民代表大会代表选举实施细则](原文/江西省各级人民代表大会代表选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a) | 69 | — |
| [江西省各级人民代表大会常务委员会规范性文件备案审查条例](原文/江西省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de) | 20 | — |
| [江西省各级人民代表大会常务委员会讨论、决定重大事项的规定](原文/江西省各级人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2) | 17 | — |
| [江西省商品交易市场管理条例](原文/江西省商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d) | 28 | — |
| [江西省国防教育条例](原文/江西省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22) | 22 | — |
| [江西省地方金融监督管理条例](原文/江西省地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac6f57192aa2) | 待核 | — |
| [江西省地质灾害防治条例](原文/江西省地质灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba) | 52 | — |
| [江西省城乡规划条例](原文/江西省城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d) | 77 | — |
| [江西省城市和镇控制性详细规划管理条例](原文/江西省城市和镇控制性详细规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9) | 31 | — |
| [江西省城市国有土地使用权出让和划拨管理条例](原文/江西省城市国有土地使用权出让和划拨管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f) | 43 | — |
| [江西省城市房地产开发管理条例](原文/江西省城市房地产开发管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54) | 39 | — |
| [江西省城市更新条例](原文/江西省城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5) | 48 | — |
| [江西省大气污染防治条例](原文/江西省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b) | 82 | — |
| [江西省学校学生人身伤害事故预防与处理条例](原文/江西省学校学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e) | 60 | — |
| [江西省安全生产条例](原文/江西省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d) | 57 | — |
| [江西省宗教事务条例](原文/江西省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b) | 40 | — |
| [江西省实施《中华人民共和国人民防空法》办法](原文/江西省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b) | 46 | — |
| [江西省实施《中华人民共和国会计法》办法](原文/江西省实施《中华人民共和国会计法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4) | 40 | — |
| [江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17) | 42 | — |
| [江西省实施《中华人民共和国农业技术推广法》办法](原文/江西省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6) | 35 | — |
| [江西省实施《中华人民共和国农村土地承包法》办法](原文/江西省实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b) | 55 | — |
| [江西省实施《中华人民共和国台湾同胞投资保护法》办法](原文/江西省实施《中华人民共和国台湾同胞投资保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba) | 29 | — |
| [江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff) | 66 | — |
| [江西省实施《中华人民共和国国家通用语言文字法》办法](原文/江西省实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4) | 30 | — |
| [江西省实施《中华人民共和国土地管理法》办法](原文/江西省实施《中华人民共和国土地管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a) | 64 | — |
| [江西省实施《中华人民共和国城市居民委员会组织法》办法](原文/江西省实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884) | 33 | — |
| [江西省实施《中华人民共和国妇女权益保障法》办法](原文/江西省实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886) | 54 | — |
| [江西省实施《中华人民共和国工会法》办法](原文/江西省实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3) | 48 | — |
| [江西省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/江西省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2) | 28 | — |
| [江西省实施《中华人民共和国慈善法》办法](原文/江西省实施《中华人民共和国慈善法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f) | 65 | — |
| [江西省实施《中华人民共和国招标投标法》办法](原文/江西省实施《中华人民共和国招标投标法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd) | 71 | — |
| [江西省实施《中华人民共和国教师法》办法](原文/江西省实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2) | 32 | — |
| [江西省实施《中华人民共和国村民委员会组织法》办法](原文/江西省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2) | 26 | — |
| [江西省实施《中华人民共和国母婴保健法》办法](原文/江西省实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd) | 34 | — |
| [江西省实施《中华人民共和国气象法》办法](原文/江西省实施《中华人民共和国气象法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b) | 37 | — |
| [江西省实施《中华人民共和国水土保持法》办法](原文/江西省实施《中华人民共和国水土保持法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6) | 45 | — |
| [江西省实施《中华人民共和国消费者权益保护法》办法](原文/江西省实施《中华人民共和国消费者权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2) | 76 | — |
| [江西省实施《中华人民共和国煤炭法》办法](原文/江西省实施《中华人民共和国煤炭法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb) | 34 | — |
| [江西省实施《中华人民共和国矿山安全法》办法](原文/江西省实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b) | 44 | — |
| [江西省实施《中华人民共和国红十字会法》办法](原文/江西省实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47) | 29 | — |
| [江西省实施《中华人民共和国老年人权益保障法》办法](原文/江西省实施《中华人民共和国老年人权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958) | 64 | — |
| [江西省实施《中华人民共和国节约能源法》办法](原文/江西省实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c) | 43 | — |
| [江西省实施《中华人民共和国道路交通安全法》办法](原文/江西省实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1) | 108 | — |
| [江西省实施《中华人民共和国野生动物保护法》办法](原文/江西省实施《中华人民共和国野生动物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40) | 43 | — |
| [江西省实施《中华人民共和国防洪法》办法](原文/江西省实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5) | 56 | — |
| [江西省实施《中华人民共和国集会游行示威法》办法](原文/江西省实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374) | 28 | — |
| [江西省实施宪法宣誓制度办法](原文/江西省实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001920aa7502e2472) | 11 | — |
| [江西省实施河长制湖长制条例](原文/江西省实施河长制湖长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5) | 32 | — |
| [江西省审计条例](原文/江西省审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0) | 55 | — |
| [江西省家庭教育促进条例](原文/江西省家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91) | 49 | — |
| [江西省家畜屠宰管理条例](原文/江西省家畜屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e) | 56 | — |
| [江西省少数民族权益保障条例](原文/江西省少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8) | 35 | — |
| [江西省就业促进条例](原文/江西省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d) | 61 | — |
| [江西省山林权属争议调解处理办法](原文/江西省山林权属争议调解处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76) | 40 | — |
| [江西省山茶油发展条例](原文/江西省山茶油发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185041622fb764f) | 待核 | — |
| [江西省工会劳动法律监督条例](原文/江西省工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f59548b02599) | 待核 | — |
| [江西省市场调节价格监督管理条例](原文/江西省市场调节价格监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c) | 33 | — |
| [江西省平安建设条例](原文/江西省平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8) | 63 | — |
| [江西省广播电视管理条例](原文/江西省广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac) | 42 | — |
| [江西省庐山风景名胜区管理条例](原文/江西省庐山风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc) | 38 | — |
| [江西省建筑管理条例](原文/江西省建筑管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61) | 51 | — |
| [江西省开发区条例](原文/江西省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e) | 45 | — |
| [江西省征兵工作条例](原文/江西省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6) | 39 | — |
| [江西省征收土地管理办法](原文/江西省征收土地管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce) | 37 | — |
| [江西省志愿服务条例](原文/江西省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e) | 50 | — |
| [江西省户外广告管理条例](原文/江西省户外广告管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608) | 33 | — |
| [江西省技术市场管理条例](原文/江西省技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe) | 33 | — |
| [江西省抗旱条例](原文/江西省抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8) | 50 | — |
| [江西省政府非税收入管理条例](原文/江西省政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a) | 48 | — |
| [江西省数据应用条例](原文/江西省数据应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244) | 52 | — |
| [江西省文物保护条例](原文/江西省文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a) | 51 | — |
| [江西省旅游条例](原文/江西省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5) | 76 | — |
| [江西省旅游者权益保护条例](原文/江西省旅游者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af) | 54 | — |
| [江西省无线电管理条例](原文/江西省无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f) | 49 | — |
| [江西省无障碍环境建设条例](原文/江西省无障碍环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278) | 48 | — |
| [江西省未成年人保护条例](原文/江西省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f) | 82 | — |
| [江西省机动车排气污染防治条例](原文/江西省机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c) | 43 | — |
| [江西省村民委员会选举办法](原文/江西省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4) | 46 | — |
| [江西省村镇规划建设管理条例](原文/江西省村镇规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642) | 41 | — |
| [江西省林业有害生物防治条例](原文/江西省林业有害生物防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845) | 48 | — |
| [江西省林产品质量安全条例](原文/江西省林产品质量安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1) | 45 | — |
| [江西省林木种子条例](原文/江西省林木种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2) | 54 | — |
| [江西省标准化条例](原文/江西省标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719) | 48 | — |
| [江西省档案条例](原文/江西省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded) | 58 | — |
| [江西省森林公园条例](原文/江西省森林公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c) | 48 | — |
| [江西省森林条例](原文/江西省森林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9) | 62 | — |
| [江西省森林资源转让条例](原文/江西省森林资源转让条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0) | 39 | — |
| [江西省森林防火条例](原文/江西省森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879) | 51 | — |
| [江西省植物保护条例](原文/江西省植物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4) | 38 | — |
| [江西省武夷山国家公园条例](原文/江西省武夷山国家公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c) | 63 | — |
| [江西省残疾人保障条例](原文/江西省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088) | 61 | — |
| [江西省民办教育促进条例](原文/江西省民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f) | 52 | — |
| [江西省民营经济促进条例](原文/江西省民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6) | 61 | — |
| [江西省气候资源保护和利用条例](原文/江西省气候资源保护和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df) | 37 | — |
| [江西省气象灾害防御条例](原文/江西省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78) | 43 | — |
| [江西省水产种苗管理条例](原文/江西省水产种苗管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964) | 39 | — |
| [江西省水利工程条例](原文/江西省水利工程条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965) | 40 | — |
| [江西省水域治安管理条例](原文/江西省水域治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb) | 30 | — |
| [江西省水资源条例](原文/江西省水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402) | 63 | — |
| [江西省水路交通条例](原文/江西省水路交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9) | 64 | — |
| [江西省污染源自动监测数据管理条例](原文/江西省污染源自动监测数据管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec) | 24 | — |
| [江西省河道管理条例](原文/江西省河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce) | 54 | — |
| [江西省河道采砂管理条例](原文/江西省河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0) | 49 | — |
| [江西省法制宣传教育工作条例](原文/江西省法制宣传教育工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2) | 27 | — |
| [江西省法律援助条例](原文/江西省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3) | 37 | — |
| [江西省测绘管理条例](原文/江西省测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13) | 43 | — |
| [江西省消防条例](原文/江西省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3) | 94 | — |
| [江西省涉案物品价格鉴证管理条例](原文/江西省涉案物品价格鉴证管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf) | 26 | — |
| [江西省渔业条例](原文/江西省渔业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5) | 56 | — |
| [江西省渡口管理条例](原文/江西省渡口管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9) | 30 | — |
| [江西省湖泊保护条例](原文/江西省湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe) | 50 | — |
| [江西省湿地保护条例](原文/江西省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d) | 52 | — |
| [江西省烟草专卖条例](原文/江西省烟草专卖条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063) | 24 | — |
| [江西省爱国卫生条例](原文/江西省爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c) | 45 | — |
| [江西省物业管理条例](原文/江西省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464) | 82 | — |
| [江西省特种设备安全条例](原文/江西省特种设备安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef) | 65 | — |
| [江西省献血条例](原文/江西省献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03) | 43 | — |
| [江西省环境污染防治条例](原文/江西省环境污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356) | 73 | — |
| [江西省生活垃圾管理条例](原文/江西省生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333) | 69 | — |
| [江西省电信条例](原文/江西省电信条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0) | 65 | — |
| [江西省电动自行车消防安全管理条例](原文/江西省电动自行车消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f) | 27 | — |
| [江西省矛盾纠纷多元化解条例](原文/江西省矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce) | 54 | — |
| [江西省矿产资源管理条例](原文/江西省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7) | 81 | — |
| [江西省矿山生态修复与利用条例](原文/江西省矿山生态修复与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701851f598f5a603c) | 待核 | — |
| [江西省社会保障卡一卡通条例](原文/江西省社会保障卡一卡通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838) | 22 | — |
| [江西省社会信用条例](原文/江西省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa524ae3928) | 待核 | — |
| [江西省社会科学普及条例](原文/江西省社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78) | 27 | — |
| [江西省禁毒条例](原文/江西省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75) | 68 | — |
| [江西省科学技术普及条例](原文/江西省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c) | 40 | — |
| [江西省科技创新促进条例](原文/江西省科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877) | 64 | — |
| [江西省税费保障条例](原文/江西省税费保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433) | 52 | — |
| [江西省突发事件应对条例](原文/江西省突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336) | 33 | — |
| [江西省立法条例](原文/江西省立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062) | 85 | — |
| [江西省统计管理条例](原文/江西省统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee) | 36 | — |
| [江西省职业技能考核鉴定管理条例](原文/江西省职业技能考核鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5) | 52 | — |
| [江西省职工代表大会条例](原文/江西省职工代表大会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf) | 37 | — |
| [江西省股份合作企业条例](原文/江西省股份合作企业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38) | 57 | — |
| [江西省自然资源监督检查条例](原文/江西省自然资源监督检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3) | 18 | — |
| [江西省血吸虫病防治条例](原文/江西省血吸虫病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996) | 33 | — |
| [江西省行政执法监督条例](原文/江西省行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57) | 33 | — |
| [江西省计量监督管理条例](原文/江西省计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e) | 44 | — |
| [江西省财政监督条例](原文/江西省财政监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799) | 31 | — |
| [江西省资源综合利用条例](原文/江西省资源综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88) | 35 | — |
| [江西省赣抚平原灌区管理条例](原文/江西省赣抚平原灌区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7) | 35 | — |
| [江西省道路运输条例](原文/江西省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3) | 85 | — |
| [江西省遗体捐献条例](原文/江西省遗体捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586) | 37 | — |
| [江西省邮政条例](原文/江西省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2) | 58 | — |
| [江西省鄱阳湖流域总磷污染防治条例](原文/江西省鄱阳湖流域总磷污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287) | 30 | — |
| [江西省采石取土管理办法](原文/江西省采石取土管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835) | 24 | — |
| [江西省铁路安全管理条例](原文/江西省铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f43984e1d17d4) | 待核 | — |
| [江西省长江船舶污染防治条例](原文/江西省长江船舶污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2) | 41 | — |
| [江西省防震减灾条例](原文/江西省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd) | 53 | — |
| [江西省集体合同条例](原文/江西省集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68) | 39 | — |
| [江西省非物质文化遗产条例](原文/江西省非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71) | 58 | — |
| [江西省非道路移动机械排气污染防治条例](原文/江西省非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff) | 17 | — |
| [江西省革命文物保护条例](原文/江西省革命文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fc2077d39b2) | 待核 | — |
| [江西省预算审查监督条例](原文/江西省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356) | 59 | — |
| [江西省食品小作坊小餐饮小食杂店小摊贩管理条例](原文/江西省食品小作坊小餐饮小食杂店小摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec) | 58 | — |
| [江西省食盐加碘消除碘缺乏危害管理条例](原文/江西省食盐加碘消除碘缺乏危害管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93) | 31 | — |
| [江西省龙虎山和龟峰风景名胜区条例](原文/江西省龙虎山和龟峰风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2) | 45 | — |
| [鄱阳湖生态经济区环境保护条例](原文/鄱阳湖生态经济区环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8) | 57 | — |
