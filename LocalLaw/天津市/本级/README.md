# 天津市地方性法规

[返回天津市](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **236 件**。其中 221 件合计 **10,138 条**，15 件条数待核。已开始 126 件，含 127 条规则和 0 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [天津市文明行为促进条例](https://www.tjftz.gov.cn/contents/7221/383822.html)

2019年3月29日通过，2026年11月27日修正。

> 第五十八条　在公共场所组织或者开展娱乐、健身等活动，使用音响器材，音量过大干扰他人正常生活的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。构成违反治安管理行为的，由公安机关依法处理。

[第 58 条 · 拒不改正时的罚款幅度 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五十八条。假定公共场所、活动类型、音响扰民、责令改正后拒不改正等
均已认定。条文用“可以”，这里只判断选择罚款时的通常幅度，不预测裁量。
不处理警告、治安管理、从轻、减免等问题。所有金额均限定为整数元。 -/
inductive Actor where
  | individual
  | organization

def soundFine (actor : Actor) (yuan : Nat) : Prop :=
  match actor with
  | .individual => 200 ≤ yuan ∧ yuan ≤ 1000
  | .organization => 2000 ≤ yuan ∧ yuan ≤ 20000

theorem minimumGap (person org : Nat)
    (hp : soundFine .individual person) (ho : soundFine .organization org) :
    person + 1000 ≤ org := by
  unfold soundFine at hp ho
  omega

example : soundFine .individual 1000 ∧ soundFine .organization 2000 ∧
    1000 + 1000 = (2000 : Nat) := by
  simp [soundFine]
```

</details>

> 第七十三条　制造、销售违反法律法规或者违背公序良俗的丧葬用品的，由民政部门会同市场监管部门责令改正，没收违法所得；没有违法所得或者违法所得不足十万元的，处三万元以上二十万元以下罚款；违法所得十万元以上的，处违法所得二倍以上五倍以下罚款。

[第 73 条 · 罚款幅度 · 查看 Lean 形式化](天津市文明行为促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七十三条。以制造、销售违反法律法规或者违背公序良俗的丧葬用品为前提。
gain 是已认定的违法所得（无所得记零），不含另行没收的计算，也不等同于销售额。 -/
def funeralFine (gain yuan : Nat) : Prop :=
  if gain < 100000 then 30000 ≤ yuan ∧ yuan ≤ 200000
  else 2 * gain ≤ yuan ∧ yuan ≤ 5 * gain

theorem sharedBoundary (low high yuan : Nat) (hl : low < 100000) (hh : 100000 ≤ high) :
    (funeralFine low yuan ∧ funeralFine high yuan) ↔ high = 100000 ∧ yuan = 200000 := by
  simp only [funeralFine, if_pos hl, if_neg (Nat.not_lt.mpr hh)]
  omega

example : funeralFine 99999 200000 ∧ funeralFine 100000 200000 ∧
    ¬ funeralFine 100001 200000 := by simp [funeralFine]
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [天津市文明行为促进条例](原文/天津市文明行为促进条例.md) | [法源](https://www.tjftz.gov.cn/contents/7221/383822.html) | 81 | [58](天津市文明行为促进条例.lean#L11) · [73](天津市文明行为促进条例.lean#L37) |
| [天津市不动产登记条例](原文/天津市不动产登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c) | 80 | [第 18 条 · 期限余量](数值规则.lean#L11) |
| [天津市专业技术人员和管理人员继续教育条例](原文/天津市专业技术人员和管理人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800) | 24 | [第 17 条 · 期限余量](数值规则.lean#L25) |
| [天津市产品质量监督条例](原文/天津市产品质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877) | 30 | [第 18 条 · 罚款区间](数值规则.lean#L38) |
| [天津市人民代表大会代表建议、批评和意见工作条例](原文/天津市人民代表大会代表建议、批评和意见工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd) | 38 | [第 15 条 · 期限余量](数值规则.lean#L51) |
| [天津市人民代表大会代表议案条例](原文/天津市人民代表大会代表议案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca) | 25 | [第 16 条 · 期限余量](数值规则.lean#L65) |
| [天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法](原文/天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c) | 21 | [第 10 条 · 期限余量](数值规则.lean#L79) |
| [天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例](原文/天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958) | 55 | [第 34 条 · 期限余量](数值规则.lean#L92) |
| [天津市企业工资集体协商条例](原文/天津市企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa) | 33 | [第 27 条 · 期限余量](数值规则.lean#L106) |
| [天津市住房公积金管理条例](原文/天津市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2) | 57 | [第 32 条 · 期限余量](数值规则.lean#L120) |
| [天津市供热用热条例](原文/天津市供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64) | 45 | [第 41 条 · 罚款区间](数值规则.lean#L134) |
| [天津市供电用电条例](原文/天津市供电用电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f) | 52 | [第 28 条 · 期限余量](数值规则.lean#L150) |
| [天津市促进大数据发展应用条例](原文/天津市促进大数据发展应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3) | 57 | [第 23 条 · 期限余量](数值规则.lean#L163) |
| [天津市公共交通治安管理条例](原文/天津市公共交通治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a) | 25 | [第 19 条 · 罚款区间](数值规则.lean#L177) |
| [天津市公共消防设施管理条例](原文/天津市公共消防设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L190) |
| [天津市公共电信基础设施建设和保护条例](原文/天津市公共电信基础设施建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L208) |
| [天津市公园条例](原文/天津市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3) | 37 | [第 31 条 · 罚款区间](数值规则.lean#L221) |
| [天津市公路管理条例](原文/天津市公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891) | 60 | [第 30 条 · 期限余量](数值规则.lean#L234) |
| [天津市养犬管理条例](原文/天津市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1) | 34 | [第 21 条 · 期限余量](数值规则.lean#L248) |
| [天津市农业机械化促进条例](原文/天津市农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c) | 54 | [第 49 条 · 罚款区间](数值规则.lean#L261) |
| [天津市农村集体资产管理条例](原文/天津市农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09) | 29 | [第 21 条 · 期限余量](数值规则.lean#L274) |
| [天津市农民教育培训条例](原文/天津市农民教育培训条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L287) |
| [天津市农药管理条例](原文/天津市农药管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b) | 52 | [第 40 条 · 罚款区间](数值规则.lean#L305) |
| [天津市制定地方性法规听证办法](原文/天津市制定地方性法规听证办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6) | 24 | [第 20 条 · 期限余量](数值规则.lean#L318) |
| [天津市动物防疫条例](原文/天津市动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580) | 75 | [第 68 条 · 罚款区间](数值规则.lean#L336) |
| [天津市劳动和社会保障监察条例](原文/天津市劳动和社会保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3) | 32 | [第 20 条 · 期限余量](数值规则.lean#L349) |
| [天津市区级以下人民代表大会代表选举实施细则](原文/天津市区级以下人民代表大会代表选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d) | 64 | [第 31 条 · 期限余量](数值规则.lean#L362) |
| [天津市医疗纠纷处置条例](原文/天津市医疗纠纷处置条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe) | 40 | [第 19 条 · 期限余量](数值规则.lean#L375) |
| [天津市历史风貌建筑保护条例](原文/天津市历史风貌建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638) | 49 | [第 44 条 · 罚款区间](数值规则.lean#L388) |
| [天津市反食品浪费若干规定](原文/天津市反食品浪费若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617) | 34 | [第 33 条 · 罚款区间](数值规则.lean#L401) |
| [天津市司法鉴定管理条例](原文/天津市司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e) | 46 | [第 41 条 · 罚款区间](数值规则.lean#L414) |
| [天津市商品房管理条例](原文/天津市商品房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4) | 44 | [第 9 条 · 期限余量](数值规则.lean#L427) |
| [天津市图书报刊管理条例](原文/天津市图书报刊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a) | 38 | [第 25 条 · 期限余量](数值规则.lean#L441) |
| [天津市土地管理条例](原文/天津市土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00) | 81 | [第 40 条 · 期限余量](数值规则.lean#L456) |
| [天津市土壤污染防治条例](原文/天津市土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8) | 59 | [第 57 条 · 罚款区间](数值规则.lean#L470) |
| [天津市地下空间规划管理条例](原文/天津市地下空间规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6) | 53 | [第 47 条 · 罚款区间](数值规则.lean#L483) |
| [天津市地名管理条例](原文/天津市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0) | 32 | [第 26 条 · 期限余量](数值规则.lean#L496) |
| [天津市地方金融监督管理条例](原文/天津市地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567) | 44 | [第 36 条 · 罚款区间](数值规则.lean#L509) |
| [天津市城乡规划条例](原文/天津市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f) | 89 | [第 47 条 · 期限余量](数值规则.lean#L522) |
| [天津市城市供水用水条例](原文/天津市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a) | 61 | [第 54 条 · 罚款区间](数值规则.lean#L535) |
| [天津市城市道路管理条例](原文/天津市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a) | 51 | [第 41 条 · 罚款区间](数值规则.lean#L551) |
| [天津市城镇排水和再生水利用管理条例](原文/天津市城镇排水和再生水利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a) | 72 | [第 64 条 · 罚款区间](数值规则.lean#L564) |
| [天津市基本医疗保险条例](原文/天津市基本医疗保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8) | 52 | [第 10 条 · 期限余量](数值规则.lean#L577) |
| [天津市大气污染防治条例](原文/天津市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b) | 97 | [第 92 条 · 期限余量](数值规则.lean#L592) |
| [天津市大运河文化遗产保护传承利用条例](原文/天津市大运河文化遗产保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706) | 52 | [第 17 条 · 期限余量](数值规则.lean#L605) |
| [天津市失业保险条例](原文/天津市失业保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7) | 30 | [第 15 条 · 期限余量](数值规则.lean#L620) |
| [天津市学前教育条例](原文/天津市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8) | 46 | [第 40 条 · 罚款区间](数值规则.lean#L633) |
| [天津市安全技术防范管理条例](原文/天津市安全技术防范管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3) | 22 | [第 6 条 · 期限余量](数值规则.lean#L649) |
| [天津市安全生产条例](原文/天津市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017) | 72 | [第 68 条 · 罚款区间](数值规则.lean#L663) |
| [天津市宗教事务条例](原文/天津市宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf) | 64 | [第 9 条 · 期限余量](数值规则.lean#L676) |
| [天津市实施《中华人民共和国反不正当竞争法》办法](原文/天津市实施《中华人民共和国反不正当竞争法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717) | 36 | [第 31 条 · 罚款区间](数值规则.lean#L689) |
| [天津市实施《中华人民共和国台湾同胞投资保护法》办法](原文/天津市实施《中华人民共和国台湾同胞投资保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076) | 21 | [第 19 条 · 期限余量](数值规则.lean#L702) |
| [天津市实施《中华人民共和国国防动员法》办法](原文/天津市实施《中华人民共和国国防动员法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff) | 46 | [第 44 条 · 罚款区间](数值规则.lean#L716) |
| [天津市实施《中华人民共和国森林法》办法](原文/天津市实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c) | 51 | [第 35 条 · 期限余量](数值规则.lean#L734) |
| [天津市实施《中华人民共和国母婴保健法》办法](原文/天津市实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4) | 41 | [第 30 条 · 期限余量](数值规则.lean#L751) |
| [天津市实施《中华人民共和国水土保持法》办法](原文/天津市实施《中华人民共和国水土保持法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L765) |
| [天津市实施《中华人民共和国水法》办法](原文/天津市实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e) | 49 | [第 36 条 · 罚款区间](数值规则.lean#L778) |
| [天津市实施《中华人民共和国种子法》办法](原文/天津市实施《中华人民共和国种子法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a) | 51 | [第 47 条 · 罚款区间](数值规则.lean#L791) |
| [天津市实施《中华人民共和国集会游行示威法》办法](原文/天津市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a) | 34 | [第 18 条 · 期限余量](数值规则.lean#L804) |
| [天津市审计监督条例](原文/天津市审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8) | 34 | [第 27 条 · 期限余量](数值规则.lean#L817) |
| [天津市客运公共交通管理条例](原文/天津市客运公共交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506) | 46 | [第 25 条 · 期限余量](数值规则.lean#L830) |
| [天津市客运出租汽车管理条例](原文/天津市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386) | 38 | [第 32 条 · 罚款区间](数值规则.lean#L844) |
| [天津市就业促进条例](原文/天津市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca) | 38 | [第 19 条 · 期限余量](数值规则.lean#L857) |
| [天津市工会劳动法律监督条例](原文/天津市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9) | 33 | [第 19 条 · 期限余量](数值规则.lean#L872) |
| [天津市市容和环境卫生管理条例](原文/天津市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e) | 78 | [第 27 条 · 期限余量](数值规则.lean#L885) |
| [天津市建筑市场管理条例](原文/天津市建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0) | 55 | [第 18 条 · 期限余量](数值规则.lean#L899) |
| [天津市建筑节约能源条例](原文/天津市建筑节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e) | 58 | [第 56 条 · 罚款区间](数值规则.lean#L912) |
| [天津市建设工程施工安全管理条例](原文/天津市建设工程施工安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e) | 59 | [第 10 条 · 期限余量](数值规则.lean#L925) |
| [天津市建设工程质量管理条例](原文/天津市建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b) | 50 | [第 21 条 · 期限余量](数值规则.lean#L944) |
| [天津市征兵工作若干规定](原文/天津市征兵工作若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac) | 35 | [第 29 条 · 罚款区间](数值规则.lean#L964) |
| [天津市房地产交易管理条例](原文/天津市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee) | 45 | [第 12 条 · 期限余量](数值规则.lean#L977) |
| [天津市房屋安全使用管理条例](原文/天津市房屋安全使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2) | 38 | [第 31 条 · 罚款区间](数值规则.lean#L990) |
| [天津市招标投标条例](原文/天津市招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd) | 48 | [第 39 条 · 期限余量](数值规则.lean#L1003) |
| [天津市控制吸烟条例](原文/天津市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L1017) |
| [天津市教育督导条例](原文/天津市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5) | 22 | [第 17 条 · 期限余量](数值规则.lean#L1030) |
| [天津市文物保护条例](原文/天津市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969) | 41 | [第 36 条 · 罚款区间](数值规则.lean#L1045) |
| [天津市无线电管理条例](原文/天津市无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0) | 36 | [第 34 条 · 罚款区间](数值规则.lean#L1058) |
| [天津市机动车和非道路移动机械排放污染防治条例](原文/天津市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d) | 54 | [第 50 条 · 罚款区间](数值规则.lean#L1071) |
| [天津市村民委员会选举办法](原文/天津市村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6) | 51 | [第 45 条 · 期限余量](数值规则.lean#L1084) |
| [天津市标准化条例](原文/天津市标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340) | 37 | [第 17 条 · 期限余量](数值规则.lean#L1097) |
| [天津市植物保护条例](原文/天津市植物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac) | 37 | [第 29 条 · 罚款区间](数值规则.lean#L1111) |
| [天津市殡葬管理条例](原文/天津市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244) | 44 | [第 37 条 · 罚款区间](数值规则.lean#L1124) |
| [天津市民办教育促进条例](原文/天津市民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5) | 54 | [第 51 条 · 罚款区间](数值规则.lean#L1137) |
| [天津市气候资源保护和开发利用条例](原文/天津市气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L1150) |
| [天津市气象条例](原文/天津市气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3) | 26 | [第 18 条 · 期限余量](数值规则.lean#L1163) |
| [天津市气象灾害防御条例](原文/天津市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L1178) |
| [天津市水污染防治条例](原文/天津市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391) | 99 | [第 92 条 · 期限余量](数值规则.lean#L1194) |
| [天津市河道管理条例](原文/天津市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e) | 51 | [第 47 条 · 罚款区间](数值规则.lean#L1207) |
| [天津市沿海边防治安管理条例](原文/天津市沿海边防治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c) | 32 | [第 13 条 · 期限余量](数值规则.lean#L1220) |
| [天津市法律援助若干规定](原文/天津市法律援助若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392) | 42 | [第 30 条 · 期限余量](数值规则.lean#L1233) |
| [天津市海域使用管理条例](原文/天津市海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac) | 40 | [第 13 条 · 期限余量](数值规则.lean#L1248) |
| [天津市消费者权益保护条例](原文/天津市消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2) | 61 | [第 55 条 · 罚款区间](数值规则.lean#L1261) |
| [天津市消防条例](原文/天津市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369) | 60 | [第 57 条 · 罚款区间](数值规则.lean#L1274) |
| [天津市渔业管理条例](原文/天津市渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45) | 53 | [第 11 条 · 期限余量](数值规则.lean#L1287) |
| [天津市湿地保护条例](原文/天津市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880) | 50 | [第 46 条 · 罚款区间](数值规则.lean#L1306) |
| [天津市燃气管理条例](原文/天津市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb) | 69 | [第 15 条 · 期限余量](数值规则.lean#L1319) |
| [天津市爱国卫生工作条例](原文/天津市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275) | 45 | [第 40 条 · 罚款区间](数值规则.lean#L1333) |
| [天津市物业管理条例](原文/天津市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc) | 75 | [第 44 条 · 期限余量](数值规则.lean#L1351) |
| [天津市特种设备安全条例](原文/天津市特种设备安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9) | 69 | [第 43 条 · 期限余量](数值规则.lean#L1369) |
| [天津市献血条例](原文/天津市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808) | 40 | [第 33 条 · 罚款区间](数值规则.lean#L1382) |
| [天津市生态环境保护条例](原文/天津市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665) | 84 | [第 53 条 · 期限余量](数值规则.lean#L1395) |
| [天津市生活垃圾管理条例](原文/天津市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee) | 74 | [第 61 条 · 罚款区间](数值规则.lean#L1409) |
| [天津市电力设施保护条例](原文/天津市电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a) | 35 | [第 30 条 · 罚款区间](数值规则.lean#L1422) |
| [天津市畜牧条例](原文/天津市畜牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce) | 48 | [第 8 条 · 期限余量](数值规则.lean#L1435) |
| [天津市知识产权保护条例](原文/天津市知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b) | 58 | [第 49 条 · 罚款区间](数值规则.lean#L1449) |
| [天津市石油天然气管道保护条例](原文/天津市石油天然气管道保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5) | 43 | [第 38 条 · 罚款区间](数值规则.lean#L1462) |
| [天津市矿产资源管理条例](原文/天津市矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b) | 41 | [第 30 条 · 期限余量](数值规则.lean#L1475) |
| [天津市碳达峰碳中和促进条例](原文/天津市碳达峰碳中和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c) | 82 | [第 79 条 · 罚款区间](数值规则.lean#L1488) |
| [天津市社会信用条例](原文/天津市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f) | 66 | [第 41 条 · 期限余量](数值规则.lean#L1501) |
| [天津市禁毒条例](原文/天津市禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef) | 45 | [第 42 条 · 罚款区间](数值规则.lean#L1516) |
| [天津市红色资源保护与传承条例](原文/天津市红色资源保护与传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc) | 48 | [第 43 条 · 罚款区间](数值规则.lean#L1529) |
| [天津市统计管理条例](原文/天津市统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67) | 37 | [第 15 条 · 期限余量](数值规则.lean#L1543) |
| [天津市绿化条例](原文/天津市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755) | 69 | [第 57 条 · 罚款区间](数值规则.lean#L1557) |
| [天津市绿色生态屏障管控地区管理若干规定](原文/天津市绿色生态屏障管控地区管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1) | 30 | [第 23 条 · 罚款区间](数值规则.lean#L1570) |
| [天津市肥料管理条例](原文/天津市肥料管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd) | 48 | [第 41 条 · 罚款区间](数值规则.lean#L1583) |
| [天津市节约用水条例](原文/天津市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f) | 60 | [第 55 条 · 罚款区间](数值规则.lean#L1596) |
| [天津市节约能源条例](原文/天津市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981) | 66 | [第 62 条 · 罚款区间](数值规则.lean#L1609) |
| [天津市计量管理条例](原文/天津市计量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe) | 46 | [第 40 条 · 罚款区间](数值规则.lean#L1622) |
| [天津市轨道交通运营安全条例](原文/天津市轨道交通运营安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d) | 51 | [第 42 条 · 罚款区间](数值规则.lean#L1635) |
| [天津市道路交通安全若干规定](原文/天津市道路交通安全若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257) | 68 | [第 62 条 · 罚款区间](数值规则.lean#L1648) |
| [天津市道路运输条例](原文/天津市道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d) | 64 | [第 59 条 · 罚款区间](数值规则.lean#L1661) |
| [天津市野生动物保护条例](原文/天津市野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L1674) |
| [天津市防洪抗旱条例](原文/天津市防洪抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L1687) |
| [天津市非物质文化遗产保护条例](原文/天津市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed) | 51 | [第 18 条 · 期限余量](数值规则.lean#L1700) |
| [天津市预防和治理校园欺凌若干规定](原文/天津市预防和治理校园欺凌若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6) | 43 | [第 30 条 · 期限余量](数值规则.lean#L1713) |
| [天津市食品安全条例](原文/天津市食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0) | 94 | [第 38 条 · 期限余量](数值规则.lean#L1727) |
| [中国（天津）自由贸易试验区条例](原文/中国（天津）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe) | 68 | — |
| [天津国家自主创新示范区条例](原文/天津国家自主创新示范区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235) | 41 | — |
| [天津市专利促进条例](原文/天津市专利促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224) | 35 | — |
| [天津市中医药条例](原文/天津市中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242) | 59 | — |
| [天津市义务植树条例](原文/天津市义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d) | 28 | — |
| [天津市乡、民族乡、镇人民代表大会工作若干规定](原文/天津市乡、民族乡、镇人民代表大会工作若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b) | 20 | — |
| [天津市乡村振兴促进条例](原文/天津市乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537) | 70 | — |
| [天津市人体器官捐献条例](原文/天津市人体器官捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684) | 31 | — |
| [天津市人口与计划生育条例](原文/天津市人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f) | 42 | — |
| [天津市人工影响天气管理条例](原文/天津市人工影响天气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f) | 26 | — |
| [天津市人才发展促进条例](原文/天津市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd) | 61 | — |
| [天津市人民代表大会关于农作物秸秆综合利用和露天禁烧的决定](原文/天津市人民代表大会关于农作物秸秆综合利用和露天禁烧的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec87f72c41) | 待核 | — |
| [天津市人民代表大会常务委员会人事任免办法](原文/天津市人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03) | 29 | — |
| [天津市人民代表大会常务委员会公示地方性法规案办法](原文/天津市人民代表大会常务委员会公示地方性法规案办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb) | 12 | — |
| [天津市人民代表大会常务委员会关于促进和保障新时代滨海新区高质量发展的决定](原文/天津市人民代表大会常务委员会关于促进和保障新时代滨海新区高质量发展的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e4030af4e0247) | 待核 | — |
| [天津市人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决定](原文/天津市人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c662bda7702ae) | 待核 | — |
| [天津市人民代表大会常务委员会关于天津市应税大气污染物和水污染物具体适用环境保护税税额的决定](原文/天津市人民代表大会常务委员会关于天津市应税大气污染物和水污染物具体适用环境保护税税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827201c69d0) | 待核 | — |
| [天津市人民代表大会常务委员会关于天津市耕地占用税具体适用税额的决定](原文/天津市人民代表大会常务委员会关于天津市耕地占用税具体适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b7e951b6925ec) | 待核 | — |
| [天津市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定](原文/天津市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c6033c6d32fa) | 待核 | — |
| [天津市人民代表大会常务委员会关于鼓励促进改革创新的决定](原文/天津市人民代表大会常务委员会关于鼓励促进改革创新的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9a0a197d) | 待核 | — |
| [天津市人民代表大会常务委员会执法检查办法](原文/天津市人民代表大会常务委员会执法检查办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013) | 38 | — |
| [天津市人民代表大会常务委员会联系市人民代表大会代表办法](原文/天津市人民代表大会常务委员会联系市人民代表大会代表办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd) | 15 | — |
| [天津市人民代表大会常务委员会讨论、决定重大事项的规定](原文/天津市人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852) | 21 | — |
| [天津市人民代表大会议事规则](原文/天津市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a) | 75 | — |
| [天津市企业职工民主管理条例](原文/天津市企业职工民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14) | 24 | — |
| [天津市优化营商环境条例](原文/天津市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8) | 73 | — |
| [天津市促进中小企业发展条例](原文/天津市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1) | 53 | — |
| [天津市促进会展业发展条例](原文/天津市促进会展业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097) | 41 | — |
| [天津市促进商业发展若干规定](原文/天津市促进商业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704) | 35 | — |
| [天津市促进天开高教科创园发展条例](原文/天津市促进天开高教科创园发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2) | 53 | — |
| [天津市促进智能制造发展条例](原文/天津市促进智能制造发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298) | 37 | — |
| [天津市促进智能网联汽车发展条例](原文/天津市促进智能网联汽车发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f) | 43 | — |
| [天津市促进海水淡化产业发展若干规定](原文/天津市促进海水淡化产业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910) | 22 | — |
| [天津市促进科技成果转化条例](原文/天津市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085) | 49 | — |
| [天津市促进精神文明建设条例](原文/天津市促进精神文明建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291) | 54 | — |
| [天津市全民健身条例](原文/天津市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee) | 50 | — |
| [天津市全民阅读促进条例](原文/天津市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e) | 34 | — |
| [天津市公共文化服务保障与促进条例](原文/天津市公共文化服务保障与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc) | 58 | — |
| [天津市公安机关警务辅助人员管理条例](原文/天津市公安机关警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ec07182f34) | 29 | — |
| [天津市养老服务促进条例](原文/天津市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c) | 54 | — |
| [天津市农民专业合作社促进条例](原文/天津市农民专业合作社促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee) | 40 | — |
| [天津市制定规章设定罚款限额规定](原文/天津市制定规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc368e0c87) | 5 | — |
| [天津市区人民代表大会常务委员会街道工作委员会工作条例](原文/天津市区人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5) | 24 | — |
| [天津市医院安全秩序管理条例](原文/天津市医院安全秩序管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7) | 29 | — |
| [天津市华侨权益保护条例](原文/天津市华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16) | 35 | — |
| [天津市历史文化名城保护条例](原文/天津市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f) | 50 | — |
| [天津市国防教育条例](原文/天津市国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc9d5f0cef) | 19 | — |
| [天津市地方性法规制定条例](原文/天津市地方性法规制定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03) | 69 | — |
| [天津市地方粮食储备管理条例](原文/天津市地方粮食储备管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179e933f4e26356) | 待核 | — |
| [天津市城市更新条例](原文/天津市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5) | 44 | — |
| [天津市城镇企业职工养老保险条例](原文/天津市城镇企业职工养老保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5) | 42 | — |
| [天津市基因和细胞产业促进条例](原文/天津市基因和细胞产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681) | 63 | — |
| [天津市基本农田保护条例](原文/天津市基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd) | 35 | — |
| [天津市妇女权益保障条例](原文/天津市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099) | 61 | — |
| [天津市学校安全条例](原文/天津市学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a) | 50 | — |
| [天津市实施《中华人民共和国义务教育法》办法](原文/天津市实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819) | 54 | — |
| [天津市实施《中华人民共和国人民防空法》办法](原文/天津市实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9) | 38 | — |
| [天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d) | 61 | — |
| [天津市实施《中华人民共和国农业技术推广法》办法](原文/天津市实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a) | 41 | — |
| [天津市实施《中华人民共和国城市居民委员会组织法》办法](原文/天津市实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451) | 28 | — |
| [天津市实施《中华人民共和国工会法》办法](原文/天津市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c) | 46 | — |
| [天津市实施《中华人民共和国归侨侨眷权益保护法》办法](原文/天津市实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff) | 26 | — |
| [天津市实施《中华人民共和国村民委员会组织法》办法](原文/天津市实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac) | 1 | — |
| [天津市实施《中华人民共和国红十字会法》办法](原文/天津市实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179e945114563ff) | 待核 | — |
| [天津市实施《中华人民共和国老年人权益保障法》办法](原文/天津市实施《中华人民共和国老年人权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59) | 21 | — |
| [天津市实施宪法宣誓制度办法](原文/天津市实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630078beff3cc9) | 10 | — |
| [天津市家庭医生签约服务若干规定](原文/天津市家庭医生签约服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538) | 19 | — |
| [天津市家庭教育促进条例](原文/天津市家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12) | 51 | — |
| [天津市少数民族权益保障规定](原文/天津市少数民族权益保障规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688) | 29 | — |
| [天津市市场主体登记管理若干规定](原文/天津市市场主体登记管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429) | 19 | — |
| [天津市平安建设条例](原文/天津市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44) | 66 | — |
| [天津市志愿服务条例](原文/天津市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4) | 45 | — |
| [天津市拥军优属条例](原文/天津市拥军优属条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03) | 36 | — |
| [天津市推进京津冀社会保障卡一卡通规定](原文/天津市推进京津冀社会保障卡一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a) | 26 | — |
| [天津市推进北方国际航运枢纽建设条例](原文/天津市推进北方国际航运枢纽建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5) | 47 | — |
| [天津市政府投资管理条例](原文/天津市政府投资管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5) | 56 | — |
| [天津市旅游促进条例](原文/天津市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf) | 56 | — |
| [天津市未成年人保护条例](原文/天津市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c) | 79 | — |
| [天津市档案条例](原文/天津市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628) | 54 | — |
| [天津市残疾人保障条例](原文/天津市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f) | 43 | — |
| [天津市民营经济促进条例](原文/天津市民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814) | 82 | — |
| [天津市永定河保护条例](原文/天津市永定河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0) | 63 | — |
| [天津市法治宣传教育条例](原文/天津市法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966) | 36 | — |
| [天津市测绘条例](原文/天津市测绘条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27) | 41 | — |
| [天津市生态文明教育促进条例](原文/天津市生态文明教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7) | 25 | — |
| [天津市电子出版物管理条例](原文/天津市电子出版物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c64fb70720) | 待核 | — |
| [天津市矛盾纠纷多元化解条例](原文/天津市矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6) | 51 | — |
| [天津市科学技术普及条例](原文/天津市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e60444d197f) | 待核 | — |
| [天津市科学技术进步促进条例](原文/天津市科学技术进步促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531) | 68 | — |
| [天津市突发事件应对条例](原文/天津市突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3) | 76 | — |
| [天津市突发公共卫生事件应急管理办法](原文/天津市突发公共卫生事件应急管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183) | 28 | — |
| [天津市粮食安全保障条例](原文/天津市粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2) | 74 | — |
| [天津市网络安全和信息化条例](原文/天津市网络安全和信息化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb) | 53 | — |
| [天津市网络虚假信息治理若干规定](原文/天津市网络虚假信息治理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c5df2fc56b3) | 待核 | — |
| [天津市老年人教育条例](原文/天津市老年人教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738) | 12 | — |
| [天津市职业教育产教融合促进条例](原文/天津市职业教育产教融合促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0) | 44 | — |
| [天津市职业教育条例](原文/天津市职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3) | 60 | — |
| [天津市蓄滞洪区管理条例](原文/天津市蓄滞洪区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72) | 29 | — |
| [天津市街道办事处条例](原文/天津市街道办事处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1d225402c9) | 待核 | — |
| [天津市见义勇为人员奖励和保护条例](原文/天津市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa) | 36 | — |
| [天津市长城保护条例](原文/天津市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2) | 36 | — |
| [天津市防震减灾条例](原文/天津市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017530a559fc08f6) | 1 | — |
| [天津市院前医疗急救服务条例](原文/天津市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb) | 51 | — |
| [天津市预算审查监督条例](原文/天津市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c) | 41 | — |
| [天津市预防未成年人犯罪条例](原文/天津市预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0) | 56 | — |
| [天津新技术产业园区管理条例](原文/天津新技术产业园区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb) | 40 | — |
| [天津港保税区条例](原文/天津港保税区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb12a99a75b34) | 待核 | — |
| [天津港口条例](原文/天津港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec) | 37 | — |
| [天津滨海新区条例](原文/天津滨海新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918) | 54 | — |
| [天津经济技术开发区条例](原文/天津经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb135ceba5d3e) | 待核 | — |
