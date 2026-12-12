# 甘肃省地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **178 件**。其中 176 件合计 **7,623 条**，2 件条数待核。已开始 1 件，含 1 条规则和 0 条施行日。

## 原文与 Lean 形式化

### [甘肃省人口与计划生育条例](https://www.gsrdw.gov.cn/html/2021/lfdt_1129/20400.html)

2021年11月26日第五次修正。

> 第十八条　依法办理结婚登记的夫妻可以享受婚假三十日。
> 符合本条例规定生育子女的，女方享受产假一百八十日；男方享受护理假三十日。
> 符合本条例规定生育且子女不满三周岁的，夫妻双方所在单位应当分别给予每年十五日的育儿假。
> 在国家提倡一对夫妻生育一个子女期间的独生子女家庭，独生子女父母年满六十周岁，患病或者生活不能自理的，其子女所在单位给予每年不少于十五日的陪护假。
> 职工在婚假、产假、护理假、育儿假、陪护假期间，其薪酬、福利待遇不变。

[第 18 条 · 第四款 · 查看 Lean 形式化](甘肃省人口与计划生育条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def required (age : Nat) (ill dependent : Prop) : Prop :=
  60 ≤ age ∧ (ill ∨ dependent)

def shortfall (age offered : Nat) (ill dependent : Prop) : Prop :=
  required age ill dependent ∧ ¬ (15 ≤ offered)

theorem shortfallIff (age offered : Nat) (ill dependent : Prop) :
    shortfall age offered ill dependent ↔
      60 ≤ age ∧ (ill ∨ dependent) ∧ offered ≤ 14 := by
  have days : ¬ (15 ≤ offered) ↔ offered ≤ 14 := by omega
  simp only [shortfall, required, days, and_assoc]

example : shortfall 60 14 False True := by unfold shortfall required; simp
example : ¬ shortfall 59 14 True True := by unfold shortfall required; simp
example : ¬ shortfall 60 15 True False := by unfold shortfall required; simp
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [甘肃省人口与计划生育条例](原文/甘肃省人口与计划生育条例.md) | [法源](https://www.gsrdw.gov.cn/html/2021/lfdt_1129/20400.html) | 46 | [18](甘肃省人口与计划生育条例.lean#L14) |
| [甘肃敦煌莫高窟保护条例](原文/甘肃敦煌莫高窟保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a) | 41 | — |
| [甘肃炳灵寺石窟保护条例](原文/甘肃炳灵寺石窟保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4) | 28 | — |
| [甘肃省专业技术人员继续教育条例](原文/甘肃省专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c) | 29 | — |
| [甘肃省专利条例](原文/甘肃省专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8) | 46 | — |
| [甘肃省中医药条例](原文/甘肃省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951) | 60 | — |
| [甘肃省中小学校安全条例](原文/甘肃省中小学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610) | 56 | — |
| [甘肃省义务教育条例](原文/甘肃省义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60) | 66 | — |
| [甘肃省乡村振兴促进条例](原文/甘肃省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583) | 64 | — |
| [甘肃省乡镇人民代表大会工作条例](原文/甘肃省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e) | 61 | — |
| [甘肃省交通运输综合行政执法条例](原文/甘肃省交通运输综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a) | 36 | — |
| [甘肃省产品质量监督管理条例](原文/甘肃省产品质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c) | 27 | — |
| [甘肃省人民代表大会常务委员会人事任免办法](原文/甘肃省人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934) | 16 | — |
| [甘肃省人民代表大会常务委员会立法听证规则](原文/甘肃省人民代表大会常务委员会立法听证规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46) | 25 | — |
| [甘肃省人民代表大会常务委员会讨论决定重大事项的规定](原文/甘肃省人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d6bb34de1) | 10 | — |
| [甘肃省人民代表大会常务委员会议事规则](原文/甘肃省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8) | 54 | — |
| [甘肃省人民代表大会议事规则](原文/甘肃省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a) | 68 | — |
| [甘肃省价格管理条例](原文/甘肃省价格管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a) | 46 | — |
| [甘肃省优化营商环境条例](原文/甘肃省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6) | 56 | — |
| [甘肃省会计管理条例](原文/甘肃省会计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14) | 30 | — |
| [甘肃省供用电条例](原文/甘肃省供用电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3) | 50 | — |
| [甘肃省促进中小企业发展条例](原文/甘肃省促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42) | 63 | — |
| [甘肃省促进科技成果转化条例](原文/甘肃省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b) | 29 | — |
| [甘肃省全民健身条例](原文/甘肃省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e) | 47 | — |
| [甘肃省公众参与制定地方性法规办法](原文/甘肃省公众参与制定地方性法规办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71) | 22 | — |
| [甘肃省公共图书馆条例](原文/甘肃省公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c) | 46 | — |
| [甘肃省公共文化服务保障条例](原文/甘肃省公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc) | 49 | — |
| [甘肃省公安机关警务辅助人员管理条例](原文/甘肃省公安机关警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070) | 41 | — |
| [甘肃省公路条例](原文/甘肃省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2) | 81 | — |
| [甘肃省兰州白银国家自主创新示范区条例](原文/甘肃省兰州白银国家自主创新示范区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2) | 51 | — |
| [甘肃省养老服务条例](原文/甘肃省养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e) | 69 | — |
| [甘肃省农业机械管理条例](原文/甘肃省农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc) | 39 | — |
| [甘肃省农产品质量安全条例](原文/甘肃省农产品质量安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7) | 53 | — |
| [甘肃省农作物种子条例](原文/甘肃省农作物种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9) | 35 | — |
| [甘肃省农村扶贫开发条例](原文/甘肃省农村扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675) | 55 | — |
| [甘肃省农村生活垃圾管理条例](原文/甘肃省农村生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1) | 36 | — |
| [甘肃省农村能源条例](原文/甘肃省农村能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f) | 30 | — |
| [甘肃省农村集体财产管理条例](原文/甘肃省农村集体财产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b) | 37 | — |
| [甘肃省农村饮用水供水管理条例](原文/甘肃省农村饮用水供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8) | 42 | — |
| [甘肃省农民教育培训条例](原文/甘肃省农民教育培训条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114) | 34 | — |
| [甘肃省动物防疫条例](原文/甘肃省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756) | 57 | — |
| [甘肃省单用途预付消费卡管理条例](原文/甘肃省单用途预付消费卡管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2) | 35 | — |
| [甘肃省厂务公开条例](原文/甘肃省厂务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c) | 16 | — |
| [甘肃省反家庭暴力条例](原文/甘肃省反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c) | 44 | — |
| [甘肃省反餐饮浪费条例](原文/甘肃省反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf) | 34 | — |
| [甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法](原文/甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb) | 18 | — |
| [甘肃省各级人民代表大会常务委员会规范性文件备案审查条例](原文/甘肃省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1) | 64 | — |
| [甘肃省合同监督管理条例](原文/甘肃省合同监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e) | 31 | — |
| [甘肃省噪声污染防治若干规定](原文/甘肃省噪声污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24) | 24 | — |
| [甘肃省国家通用语言文字条例](原文/甘肃省国家通用语言文字条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1) | 18 | — |
| [甘肃省国防教育条例](原文/甘肃省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dffb51d37) | 16 | — |
| [甘肃省地方立法条例](原文/甘肃省地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d) | 78 | — |
| [甘肃省地震安全性评价管理条例](原文/甘肃省地震安全性评价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd) | 29 | — |
| [甘肃省城乡规划条例](原文/甘肃省城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3464fbd4310a) | 待核 | — |
| [甘肃省城市房地产管理条例](原文/甘肃省城市房地产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0) | 36 | — |
| [甘肃省奖励和保护见义勇为人员条例](原文/甘肃省奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e) | 42 | — |
| [甘肃省妇女权益保障条例](原文/甘肃省妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f) | 40 | — |
| [甘肃省安全生产条例](原文/甘肃省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10) | 71 | — |
| [甘肃省宗教事务条例](原文/甘肃省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c) | 95 | — |
| [甘肃省实施《中华人民共和国义务教育法》办法](原文/甘肃省实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33) | 49 | — |
| [甘肃省实施《中华人民共和国人民防空法》办法](原文/甘肃省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a) | 39 | — |
| [甘肃省实施《中华人民共和国体育法》办法](原文/甘肃省实施《中华人民共和国体育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64) | 43 | — |
| [甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe) | 42 | — |
| [甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则](原文/甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912) | 62 | — |
| [甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583) | 81 | — |
| [甘肃省实施《中华人民共和国土地管理法》办法](原文/甘肃省实施《中华人民共和国土地管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6) | 49 | — |
| [甘肃省实施《中华人民共和国城市居民委员会组织法》办法](原文/甘肃省实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10) | 24 | — |
| [甘肃省实施《中华人民共和国工会法》办法](原文/甘肃省实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38) | 44 | — |
| [甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1) | 30 | — |
| [甘肃省实施《中华人民共和国教师法》办法](原文/甘肃省实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14) | 25 | — |
| [甘肃省实施《中华人民共和国未成年人保护法》办法](原文/甘肃省实施《中华人民共和国未成年人保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b) | 83 | — |
| [甘肃省实施《中华人民共和国村民委员会组织法》办法](原文/甘肃省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c) | 25 | — |
| [甘肃省实施《中华人民共和国森林法》办法](原文/甘肃省实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152) | 67 | — |
| [甘肃省实施《中华人民共和国母婴保健法》办法](原文/甘肃省实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723) | 37 | — |
| [甘肃省实施《中华人民共和国民族区域自治法》若干规定](原文/甘肃省实施《中华人民共和国民族区域自治法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34) | 38 | — |
| [甘肃省实施《中华人民共和国民营经济促进法》办法](原文/甘肃省实施《中华人民共和国民营经济促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd) | 24 | — |
| [甘肃省实施《中华人民共和国水法》办法](原文/甘肃省实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41) | 62 | — |
| [甘肃省实施《中华人民共和国渔业法》办法](原文/甘肃省实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5) | 27 | — |
| [甘肃省实施《中华人民共和国湿地保护法》办法](原文/甘肃省实施《中华人民共和国湿地保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f) | 34 | — |
| [甘肃省实施《中华人民共和国矿山安全法》办法](原文/甘肃省实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1) | 31 | — |
| [甘肃省实施《中华人民共和国突发事件应对法》办法](原文/甘肃省实施《中华人民共和国突发事件应对法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865) | 46 | — |
| [甘肃省实施《中华人民共和国野生动物保护法》办法](原文/甘肃省实施《中华人民共和国野生动物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b) | 25 | — |
| [甘肃省实施《中华人民共和国防沙治沙法》办法](原文/甘肃省实施《中华人民共和国防沙治沙法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c) | 32 | — |
| [甘肃省实施《中华人民共和国防洪法》办法](原文/甘肃省实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05) | 46 | — |
| [甘肃省实施《集会游行示威法》办法](原文/甘肃省实施《集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58) | 25 | — |
| [甘肃省就业促进条例](原文/甘肃省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419) | 58 | — |
| [甘肃省居民委员会选举办法](原文/甘肃省居民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e) | 49 | — |
| [甘肃省平安建设条例](原文/甘肃省平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e) | 71 | — |
| [甘肃省广告条例](原文/甘肃省广告条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49) | 41 | — |
| [甘肃省广播电视管理条例](原文/甘肃省广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86) | 39 | — |
| [甘肃省废旧农膜回收利用条例](原文/甘肃省废旧农膜回收利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9) | 23 | — |
| [甘肃省建筑市场管理条例](原文/甘肃省建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb) | 46 | — |
| [甘肃省建设工程勘察设计管理条例](原文/甘肃省建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4) | 41 | — |
| [甘肃省建设工程质量和建设工程安全生产管理条例](原文/甘肃省建设工程质量和建设工程安全生产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150) | 53 | — |
| [甘肃省建设工程造价管理条例](原文/甘肃省建设工程造价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52) | 36 | — |
| [甘肃省建设行政执法条例](原文/甘肃省建设行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3) | 27 | — |
| [甘肃省开发区条例](原文/甘肃省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490) | 37 | — |
| [甘肃省征兵工作条例](原文/甘肃省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e) | 31 | — |
| [甘肃省循环经济促进条例](原文/甘肃省循环经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0) | 60 | — |
| [甘肃省技术市场条例](原文/甘肃省技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657) | 23 | — |
| [甘肃省招标投标条例](原文/甘肃省招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54) | 41 | — |
| [甘肃省数据条例](原文/甘肃省数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0) | 63 | — |
| [甘肃省文明行为促进条例](原文/甘肃省文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9) | 50 | — |
| [甘肃省文物保护条例](原文/甘肃省文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94) | 37 | — |
| [甘肃省旅游条例](原文/甘肃省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa) | 71 | — |
| [甘肃省村民委员会选举办法](原文/甘肃省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1) | 49 | — |
| [甘肃省林业有害生物防治条例](原文/甘肃省林业有害生物防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc) | 34 | — |
| [甘肃省林木种苗管理条例](原文/甘肃省林木种苗管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3) | 38 | — |
| [甘肃省查处生产销售假冒伪劣商品行为条例](原文/甘肃省查处生产销售假冒伪劣商品行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12) | 24 | — |
| [甘肃省标准化条例](原文/甘肃省标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc) | 45 | — |
| [甘肃省档案条例](原文/甘肃省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1) | 51 | — |
| [甘肃省残疾人保障条例](原文/甘肃省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a) | 47 | — |
| [甘肃省民兵预备役工作条例](原文/甘肃省民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc) | 49 | — |
| [甘肃省气候资源保护和开发利用条例](原文/甘肃省气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a) | 43 | — |
| [甘肃省气象条例](原文/甘肃省气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5) | 37 | — |
| [甘肃省气象灾害防御条例](原文/甘肃省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348) | 40 | — |
| [甘肃省水利工程设施管理保护条例](原文/甘肃省水利工程设施管理保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e) | 24 | — |
| [甘肃省水土保持条例](原文/甘肃省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d) | 43 | — |
| [甘肃省水路交通管理条例](原文/甘肃省水路交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb) | 39 | — |
| [甘肃省河道管理条例](原文/甘肃省河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6) | 42 | — |
| [甘肃省法律援助条例](原文/甘肃省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b) | 32 | — |
| [甘肃省法治宣传教育若干规定](原文/甘肃省法治宣传教育若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b) | 29 | — |
| [甘肃省测绘管理条例](原文/甘肃省测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19) | 44 | — |
| [甘肃省消费者权益保护条例](原文/甘肃省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755) | 65 | — |
| [甘肃省消防条例](原文/甘肃省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7) | 74 | — |
| [甘肃省涉案财物价格认定条例](原文/甘肃省涉案财物价格认定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d) | 27 | — |
| [甘肃省清真食品管理条例](原文/甘肃省清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece) | 19 | — |
| [甘肃省烟草专卖若干规定](原文/甘肃省烟草专卖若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1) | 16 | — |
| [甘肃省燃气管理条例](原文/甘肃省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203) | 60 | — |
| [甘肃省甘味农产品品牌培育管理条例](原文/甘肃省甘味农产品品牌培育管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b73a910e298f) | 15 | — |
| [甘肃省生活饮用水卫生监督管理条例](原文/甘肃省生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7) | 45 | — |
| [甘肃省生物多样性保护条例](原文/甘肃省生物多样性保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad) | 45 | — |
| [甘肃省电信设施建设和保护条例](原文/甘肃省电信设施建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86) | 41 | — |
| [甘肃省电网建设与保护条例](原文/甘肃省电网建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465) | 51 | — |
| [甘肃省矛盾纠纷多元预防化解条例](原文/甘肃省矛盾纠纷多元预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3) | 48 | — |
| [甘肃省知识产权促进和保护条例](原文/甘肃省知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904) | 53 | — |
| [甘肃省石羊河流域水资源管理条例](原文/甘肃省石羊河流域水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1) | 39 | — |
| [甘肃省矿产资源管理条例](原文/甘肃省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e6cbc1d9d) | 待核 | — |
| [甘肃省社会信用条例](原文/甘肃省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d) | 68 | — |
| [甘肃省社会救助条例](原文/甘肃省社会救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040) | 73 | — |
| [甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定](原文/甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052) | 22 | — |
| [甘肃省禁毒条例](原文/甘肃省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684) | 53 | — |
| [甘肃省科学技术协会条例](原文/甘肃省科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f) | 24 | — |
| [甘肃省科学技术普及条例](原文/甘肃省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a) | 38 | — |
| [甘肃省科学技术进步条例](原文/甘肃省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f) | 64 | — |
| [甘肃省精神卫生条例](原文/甘肃省精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac) | 30 | — |
| [甘肃省红十字会条例](原文/甘肃省红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863) | 35 | — |
| [甘肃省红色资源保护传承条例](原文/甘肃省红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda) | 43 | — |
| [甘肃省组织实施宪法宣誓制度办法](原文/甘肃省组织实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cab20177b14) | 12 | — |
| [甘肃省统计条例](原文/甘肃省统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171) | 46 | — |
| [甘肃省老年人权益保障条例](原文/甘肃省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0) | 54 | — |
| [甘肃省职业教育发展条例](原文/甘肃省职业教育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88) | 35 | — |
| [甘肃省职工代表大会条例](原文/甘肃省职工代表大会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0) | 40 | — |
| [甘肃省自然保护区条例](原文/甘肃省自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a) | 30 | — |
| [甘肃省节约用水条例](原文/甘肃省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188) | 52 | — |
| [甘肃省节约能源条例](原文/甘肃省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668) | 35 | — |
| [甘肃省草原条例](原文/甘肃省草原条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91) | 43 | — |
| [甘肃省行政执法监督条例](原文/甘肃省行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d) | 28 | — |
| [甘肃省规章设定罚款限额规定](原文/甘肃省规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163052aaefd3d39) | 4 | — |
| [甘肃省计量监督管理条例](原文/甘肃省计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e) | 20 | — |
| [甘肃省辐射污染防治条例](原文/甘肃省辐射污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d) | 30 | — |
| [甘肃省边境管理条例](原文/甘肃省边境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3) | 25 | — |
| [甘肃省道路交通安全条例](原文/甘肃省道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab) | 125 | — |
| [甘肃省道路运输条例](原文/甘肃省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570) | 69 | — |
| [甘肃省邮政条例](原文/甘肃省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf) | 63 | — |
| [甘肃省长城保护条例](原文/甘肃省长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5) | 35 | — |
| [甘肃省防震减灾条例](原文/甘肃省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5) | 65 | — |
| [甘肃省陇剧保护传承条例](原文/甘肃省陇剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378) | 27 | — |
| [甘肃省集体合同条例](原文/甘肃省集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7) | 53 | — |
| [甘肃省非物质文化遗产条例](原文/甘肃省非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615) | 58 | — |
| [甘肃省预算审查监督条例](原文/甘肃省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc) | 64 | — |
| [甘肃省风景名胜区条例](原文/甘肃省风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51) | 45 | — |
| [甘肃省食品小作坊小经营店小摊点监督管理条例](原文/甘肃省食品小作坊小经营店小摊点监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de) | 54 | — |
| [甘肃省高标准农田建设管理条例](原文/甘肃省高标准农田建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04) | 43 | — |
| [甘肃省麦积山风景名胜区条例](原文/甘肃省麦积山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960) | 41 | — |
| [甘肃省黄河流域生态保护和高质量发展条例](原文/甘肃省黄河流域生态保护和高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960) | 96 | — |
| [甘肃省鼠疫预防和控制条例](原文/甘肃省鼠疫预防和控制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9) | 30 | — |
| [甘肃祁连山国家级自然保护区管理条例](原文/甘肃祁连山国家级自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43) | 34 | — |
