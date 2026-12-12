# 黑龙江省地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **198 件**。其中 185 件合计 **8,612 条**，13 件条数待核。已开始 1 件，含 2 条规则和 0 条施行日。

## 原文与 Lean 形式化

### [黑龙江省人口与计划生育条例](https://www.tangyuan.gov.cn/tyx/c101951/202203/c04_269390.shtml)

2021年10月29日第六次修正。

> 第三十四条　依法办理结婚登记的夫妻享受婚假十五日，参加婚前医学检查的，增加婚假十日，假期工资照发。
> 女职工享受产假一百八十日，不影响聘任、工资调整、职级晋升，假期待遇按照《黑龙江省女职工劳动保护条例》执行;男职工享受护理假十五日，特殊情况可以参照医疗单位意见适当延长，护理假期间工资照发。
> 用人单位每年给予三周岁以下婴幼儿的父母各十日育儿假，假期工资照发。
> 公民实行计划生育手术，享受国家规定的休假。休假期间工资照发，不影响聘任、工资调整、职级晋升及原有福利待遇。

[第 34 条 · 第一款 · 查看 Lean 形式化](黑龙江省人口与计划生育条例.lean#L17)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def quota (screened : Bool) : Nat := if screened then 15 + 10 else 15

theorem both_cases_iff (days : Nat) :
    (∀ screened, quota screened ≤ days) ↔ 25 ≤ days := by
  constructor
  · intro h
    exact h true
  · intro h screened
    cases screened <;> simp [quota] <;> omega
```

</details>

> 第四十九条　本条例所称农村居民是指户籍所在地在乡村的人员。
> 本条例第二章规定的生育子女数是指夫妻双方共同生育、送养子女的存活数。
> 本条例假期所称的“日”，除产假以外，均指工作日，不含法定休假日。

[第 49 条 · 第三款 · 查看 Lean 形式化](黑龙江省人口与计划生育条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def counted (scheduled overlap : Nat) : Nat := scheduled - overlap

theorem holiday_iff (screened : Bool) (overlap : Nat) :
    counted (quota screened) overlap < quota screened ↔ 0 < overlap := by
  cases screened <;> simp [counted, quota] <;> omega

example : quota true = 25 ∧ quota false = 15 := by decide
example : counted 25 1 < quota true ∧ counted 26 1 = quota true := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [黑龙江省人口与计划生育条例](原文/黑龙江省人口与计划生育条例.md) | [法源](https://www.tangyuan.gov.cn/tyx/c101951/202203/c04_269390.shtml) | 50 | [34](黑龙江省人口与计划生育条例.lean#L17) · [49](黑龙江省人口与计划生育条例.lean#L33) |
| [中国（黑龙江）自由贸易试验区条例](原文/中国（黑龙江）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d) | 49 | — |
| [黑龙江省专利保护条例](原文/黑龙江省专利保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2) | 34 | — |
| [黑龙江省中医药条例](原文/黑龙江省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5) | 63 | — |
| [黑龙江省乡村振兴促进条例](原文/黑龙江省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657) | 71 | — |
| [黑龙江省乡镇人民代表大会工作条例](原文/黑龙江省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2) | 38 | — |
| [黑龙江省五大连池世界地质公园保护条例](原文/黑龙江省五大连池世界地质公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c) | 41 | — |
| [黑龙江省产品质量条例](原文/黑龙江省产品质量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf) | 51 | — |
| [黑龙江省人大常委会关于加强同省人民代表联系的规定](原文/黑龙江省人大常委会关于加强同省人民代表联系的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d02e700fff) | 待核 | — |
| [黑龙江省人大常委会关于政府规章罚款限额的规定](原文/黑龙江省人大常委会关于政府规章罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d84a6b1740) | 待核 | — |
| [黑龙江省人民代表大会专门委员会工作条例](原文/黑龙江省人民代表大会专门委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51) | 38 | — |
| [黑龙江省人民代表大会代表建议、批评和意见办理工作条例](原文/黑龙江省人民代表大会代表建议、批评和意见办理工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0) | 23 | — |
| [黑龙江省人民代表大会及其常务委员会立法条例](原文/黑龙江省人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6) | 107 | — |
| [黑龙江省人民代表大会常务委员会人事任免条例](原文/黑龙江省人民代表大会常务委员会人事任免条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde) | 28 | — |
| [黑龙江省人民代表大会常务委员会会议公民旁听办法](原文/黑龙江省人民代表大会常务委员会会议公民旁听办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6) | 12 | — |
| [黑龙江省人民代表大会常务委员会关于加强老年人保健产品等消费领域消费者权益保护工作的决议](原文/黑龙江省人民代表大会常务委员会关于加强老年人保健产品等消费领域消费者权益保护工作的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bdad8f35f2ede) | 待核 | — |
| [黑龙江省人民代表大会常务委员会关于黑龙江省耕地占用税适用税额的决定](原文/黑龙江省人民代表大会常务委员会关于黑龙江省耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d3e13b7b126a5) | 待核 | — |
| [黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例](原文/黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085) | 15 | — |
| [黑龙江省人民代表大会常务委员会授予荣誉称号的规定](原文/黑龙江省人民代表大会常务委员会授予荣誉称号的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce465d0e3e) | 待核 | — |
| [黑龙江省人民代表大会常务委员会组成人员守则](原文/黑龙江省人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba) | 25 | — |
| [黑龙江省人民代表大会常务委员会议事规则](原文/黑龙江省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116) | 61 | — |
| [黑龙江省人民代表大会议事规则](原文/黑龙江省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8) | 70 | — |
| [黑龙江省企业事业单位公开管理条例](原文/黑龙江省企业事业单位公开管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b) | 17 | — |
| [黑龙江省企业事业单位职工代表大会条例](原文/黑龙江省企业事业单位职工代表大会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba) | 34 | — |
| [黑龙江省优化营商环境条例](原文/黑龙江省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11) | 99 | — |
| [黑龙江省住宅物业管理条例](原文/黑龙江省住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac) | 86 | — |
| [黑龙江省体育发展条例](原文/黑龙江省体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70) | 44 | — |
| [黑龙江省体育场所管理条例](原文/黑龙江省体育场所管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748) | 29 | — |
| [黑龙江省体育经营活动管理条例](原文/黑龙江省体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87) | 27 | — |
| [黑龙江省促进中小企业发展条例](原文/黑龙江省促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23) | 60 | — |
| [黑龙江省促进大数据发展应用条例](原文/黑龙江省促进大数据发展应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775) | 70 | — |
| [黑龙江省促进散装水泥发展条例](原文/黑龙江省促进散装水泥发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be) | 42 | — |
| [黑龙江省促进旅游业发展条例](原文/黑龙江省促进旅游业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce) | 62 | — |
| [黑龙江省促进科技成果转化条例](原文/黑龙江省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9) | 51 | — |
| [黑龙江省全民义务植树条例](原文/黑龙江省全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080) | 27 | — |
| [黑龙江省公共场所和特种行业治安管理条例](原文/黑龙江省公共场所和特种行业治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813) | 48 | — |
| [黑龙江省公共安全技术防范条例](原文/黑龙江省公共安全技术防范条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888) | 41 | — |
| [黑龙江省公安机关警务辅助人员条例](原文/黑龙江省公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3) | 50 | — |
| [黑龙江省公路条例](原文/黑龙江省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65) | 42 | — |
| [黑龙江省内部审计条例](原文/黑龙江省内部审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261) | 35 | — |
| [黑龙江省农产品气候品质评价促进条例](原文/黑龙江省农产品气候品质评价促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565) | 32 | — |
| [黑龙江省农村公路条例](原文/黑龙江省农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7) | 46 | — |
| [黑龙江省农村可再生能源开发利用条例](原文/黑龙江省农村可再生能源开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a) | 43 | — |
| [黑龙江省农村合作经济承包合同管理条例](原文/黑龙江省农村合作经济承包合同管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69) | 27 | — |
| [黑龙江省农村扶贫开发条例](原文/黑龙江省农村扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1) | 25 | — |
| [黑龙江省农村集体经济组织条例](原文/黑龙江省农村集体经济组织条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17) | 57 | — |
| [黑龙江省农民专业合作社条例](原文/黑龙江省农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977) | 29 | — |
| [黑龙江省农田水利条例](原文/黑龙江省农田水利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb) | 45 | — |
| [黑龙江省制止不正当价格行为和牟取暴利条例](原文/黑龙江省制止不正当价格行为和牟取暴利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7) | 20 | — |
| [黑龙江省动物防疫条例](原文/黑龙江省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb) | 42 | — |
| [黑龙江省劳动保障监察条例](原文/黑龙江省劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226) | 54 | — |
| [黑龙江省劳动力市场管理条例](原文/黑龙江省劳动力市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61) | 42 | — |
| [黑龙江省医疗保障基金监督管理条例](原文/黑龙江省医疗保障基金监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4) | 65 | — |
| [黑龙江省历史文化建筑保护条例](原文/黑龙江省历史文化建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05) | 45 | — |
| [黑龙江省县、乡两级人民代表大会代表选举工作实施细则](原文/黑龙江省县、乡两级人民代表大会代表选举工作实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e) | 60 | — |
| [黑龙江省反不正当竞争条例](原文/黑龙江省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa) | 42 | — |
| [黑龙江省反家庭暴力条例](原文/黑龙江省反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c) | 42 | — |
| [黑龙江省反窃电条例](原文/黑龙江省反窃电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa) | 51 | — |
| [黑龙江省反间谍安全防范条例](原文/黑龙江省反间谍安全防范条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d) | 44 | — |
| [黑龙江省发展乡镇企业条例](原文/黑龙江省发展乡镇企业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9) | 34 | — |
| [黑龙江省司法鉴定管理条例](原文/黑龙江省司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2) | 48 | — |
| [黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例](原文/黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7) | 45 | — |
| [黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定](原文/黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b) | 26 | — |
| [黑龙江省合同格式条款监督条例](原文/黑龙江省合同格式条款监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d) | 23 | — |
| [黑龙江省哈尔滨新区条例](原文/黑龙江省哈尔滨新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0) | 60 | — |
| [黑龙江省哲学社会科学普及条例](原文/黑龙江省哲学社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d) | 46 | — |
| [黑龙江省唐渤海国上京龙泉府遗址保护条例](原文/黑龙江省唐渤海国上京龙泉府遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad) | 33 | — |
| [黑龙江省固体废物污染防治条例](原文/黑龙江省固体废物污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7) | 41 | — |
| [黑龙江省国家工作人员宪法宣誓办法](原文/黑龙江省国家工作人员宪法宣誓办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01661e32434f01f6) | 11 | — |
| [黑龙江省国防教育条例](原文/黑龙江省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734) | 25 | — |
| [黑龙江省土地管理条例](原文/黑龙江省土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d) | 57 | — |
| [黑龙江省地方各级人民代表大会代表工作条例](原文/黑龙江省地方各级人民代表大会代表工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403) | 63 | — |
| [黑龙江省城乡规划条例](原文/黑龙江省城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d) | 58 | — |
| [黑龙江省城市供热条例](原文/黑龙江省城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7) | 61 | — |
| [黑龙江省城市市容和环境卫生管理条例](原文/黑龙江省城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb) | 48 | — |
| [黑龙江省城市房地产开发管理条例](原文/黑龙江省城市房地产开发管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d) | 32 | — |
| [黑龙江省城市民族工作条例](原文/黑龙江省城市民族工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd) | 34 | — |
| [黑龙江省城市清除冰雪条例](原文/黑龙江省城市清除冰雪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab) | 28 | — |
| [黑龙江省城镇公有房产管理条例](原文/黑龙江省城镇公有房产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08) | 47 | — |
| [黑龙江省城镇燃气管理条例](原文/黑龙江省城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495) | 56 | — |
| [黑龙江省大气污染防治条例](原文/黑龙江省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7) | 72 | — |
| [黑龙江省失业保险条例](原文/黑龙江省失业保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b) | 51 | — |
| [黑龙江省女职工劳动保护条例](原文/黑龙江省女职工劳动保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879) | 30 | — |
| [黑龙江省奶业条例](原文/黑龙江省奶业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533) | 55 | — |
| [黑龙江省学校安全条例](原文/黑龙江省学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb24ec247a7d) | 待核 | — |
| [黑龙江省安全生产条例](原文/黑龙江省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d0a0f75334e5) | 待核 | — |
| [黑龙江省宗教事务条例](原文/黑龙江省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46) | 46 | — |
| [黑龙江省实施《中华人民共和国义务教育法》条例](原文/黑龙江省实施《中华人民共和国义务教育法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748) | 46 | — |
| [黑龙江省实施《中华人民共和国人民防空法》条例](原文/黑龙江省实施《中华人民共和国人民防空法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41) | 32 | — |
| [黑龙江省实施《中华人民共和国公益事业捐赠法》办法](原文/黑龙江省实施《中华人民共和国公益事业捐赠法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659) | 32 | — |
| [黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法](原文/黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc) | 26 | — |
| [黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf) | 75 | — |
| [黑龙江省实施《中华人民共和国城市居民委员会组织法》办法](原文/黑龙江省实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b) | 29 | — |
| [黑龙江省实施《中华人民共和国妇女权益保障法》办法](原文/黑龙江省实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c) | 48 | — |
| [黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a) | 28 | — |
| [黑龙江省实施《中华人民共和国教师法》条例](原文/黑龙江省实施《中华人民共和国教师法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080) | 37 | — |
| [黑龙江省实施《中华人民共和国民族区域自治法》办法](原文/黑龙江省实施《中华人民共和国民族区域自治法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df) | 33 | — |
| [黑龙江省实施《中华人民共和国气象法》办法](原文/黑龙江省实施《中华人民共和国气象法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53) | 32 | — |
| [黑龙江省实施《中华人民共和国水法》条例](原文/黑龙江省实施《中华人民共和国水法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006) | 50 | — |
| [黑龙江省实施《中华人民共和国种子法》条例](原文/黑龙江省实施《中华人民共和国种子法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145) | 33 | — |
| [黑龙江省实施《中华人民共和国红十字会法》条例](原文/黑龙江省实施《中华人民共和国红十字会法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0) | 24 | — |
| [黑龙江省实施《中华人民共和国防洪法》条例](原文/黑龙江省实施《中华人民共和国防洪法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d) | 47 | — |
| [黑龙江省实验动物管理条例](原文/黑龙江省实验动物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992) | 40 | — |
| [黑龙江省审计条例](原文/黑龙江省审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2) | 56 | — |
| [黑龙江省居家和社区养老服务条例](原文/黑龙江省居家和社区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77) | 48 | — |
| [黑龙江省工会条例](原文/黑龙江省工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449) | 38 | — |
| [黑龙江省建筑市场管理条例](原文/黑龙江省建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b) | 60 | — |
| [黑龙江省建设工程勘察设计条例](原文/黑龙江省建设工程勘察设计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c) | 43 | — |
| [黑龙江省建设工程质量监督管理条例](原文/黑龙江省建设工程质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099) | 45 | — |
| [黑龙江省志愿服务条例](原文/黑龙江省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6) | 59 | — |
| [黑龙江省技术市场管理条例](原文/黑龙江省技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9) | 27 | — |
| [黑龙江省投资促进和服务保障条例](原文/黑龙江省投资促进和服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4) | 38 | — |
| [黑龙江省政府非税收入管理条例](原文/黑龙江省政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43) | 35 | — |
| [黑龙江省教育督导条例](原文/黑龙江省教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54) | 44 | — |
| [黑龙江省数字经济促进条例](原文/黑龙江省数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626) | 86 | — |
| [黑龙江省文明单位建设条例](原文/黑龙江省文明单位建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e) | 36 | — |
| [黑龙江省文物管理条例](原文/黑龙江省文物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09) | 40 | — |
| [黑龙江省未成年人保护条例](原文/黑龙江省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907) | 68 | — |
| [黑龙江省机关事务管理条例](原文/黑龙江省机关事务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9) | 38 | — |
| [黑龙江省村民委员会选举办法](原文/黑龙江省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a46a5c30aee) | 待核 | — |
| [黑龙江省林长制条例](原文/黑龙江省林长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8) | 24 | — |
| [黑龙江省档案条例](原文/黑龙江省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1) | 61 | — |
| [黑龙江省森林植物园保护条例](原文/黑龙江省森林植物园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce) | 19 | — |
| [黑龙江省森林防火条例](原文/黑龙江省森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216) | 49 | — |
| [黑龙江省残疾人保障条例](原文/黑龙江省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e) | 60 | — |
| [黑龙江省母婴保健条例](原文/黑龙江省母婴保健条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0) | 58 | — |
| [黑龙江省民办教育促进条例](原文/黑龙江省民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d) | 58 | — |
| [黑龙江省民族乡条例](原文/黑龙江省民族乡条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492) | 39 | — |
| [黑龙江省民族教育条例](原文/黑龙江省民族教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249) | 37 | — |
| [黑龙江省民营经济发展促进条例](原文/黑龙江省民营经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f) | 82 | — |
| [黑龙江省气候资源探测和保护条例](原文/黑龙江省气候资源探测和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159) | 22 | — |
| [黑龙江省气象信息服务管理条例](原文/黑龙江省气象信息服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3) | 34 | — |
| [黑龙江省气象灾害防御条例](原文/黑龙江省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa) | 35 | — |
| [黑龙江省水上搜寻救助条例](原文/黑龙江省水上搜寻救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c) | 44 | — |
| [黑龙江省水利工程管理条例](原文/黑龙江省水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4) | 39 | — |
| [黑龙江省水土保持条例](原文/黑龙江省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7) | 54 | — |
| [黑龙江省水污染防治条例](原文/黑龙江省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5) | 47 | — |
| [黑龙江省汉语言文字应用管理条例](原文/黑龙江省汉语言文字应用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4) | 33 | — |
| [黑龙江省河道管理条例](原文/黑龙江省河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354) | 41 | — |
| [黑龙江省法律援助条例](原文/黑龙江省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725) | 53 | — |
| [黑龙江省法治宣传教育条例](原文/黑龙江省法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164a1b0bc1602d4) | 待核 | — |
| [黑龙江省测绘地理信息条例](原文/黑龙江省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89) | 44 | — |
| [黑龙江省消费者权益保护条例](原文/黑龙江省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6) | 72 | — |
| [黑龙江省消防条例](原文/黑龙江省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b) | 60 | — |
| [黑龙江省涉案物价格鉴证条例](原文/黑龙江省涉案物价格鉴证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34) | 32 | — |
| [黑龙江省清真食品生产经营管理条例](原文/黑龙江省清真食品生产经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285) | 17 | — |
| [黑龙江省爱国卫生条例](原文/黑龙江省爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f) | 35 | — |
| [黑龙江省献血条例](原文/黑龙江省献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04) | 47 | — |
| [黑龙江省生活饮用水卫生监督管理条例](原文/黑龙江省生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d5c0d640e5e) | 待核 | — |
| [黑龙江省电信设施建设与保护条例](原文/黑龙江省电信设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7) | 47 | — |
| [黑龙江省电力设施建设与保护条例](原文/黑龙江省电力设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293) | 51 | — |
| [黑龙江省电动车管理条例](原文/黑龙江省电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b) | 30 | — |
| [黑龙江省电梯安全条例](原文/黑龙江省电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802) | 48 | — |
| [黑龙江省畜禽屠宰管理条例](原文/黑龙江省畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f) | 51 | — |
| [黑龙江省知识产权保护条例](原文/黑龙江省知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a) | 53 | — |
| [黑龙江省石油天然气勘探开发环境保护条例](原文/黑龙江省石油天然气勘探开发环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600) | 47 | — |
| [黑龙江省石油天然气田治安保卫条例](原文/黑龙江省石油天然气田治安保卫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f) | 25 | — |
| [黑龙江省矿产资源管理条例](原文/黑龙江省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a) | 65 | — |
| [黑龙江省社会信用条例](原文/黑龙江省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754) | 55 | — |
| [黑龙江省社会治安综合治理条例](原文/黑龙江省社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2) | 53 | — |
| [黑龙江省社会矛盾纠纷多元化解条例](原文/黑龙江省社会矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f) | 65 | — |
| [黑龙江省禁毒条例](原文/黑龙江省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d) | 51 | — |
| [黑龙江省科学技术协会条例](原文/黑龙江省科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7) | 24 | — |
| [黑龙江省科学技术普及条例](原文/黑龙江省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f) | 51 | — |
| [黑龙江省科学技术进步条例](原文/黑龙江省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2) | 61 | — |
| [黑龙江省税收保障条例](原文/黑龙江省税收保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942) | 30 | — |
| [黑龙江省粮食安全保障条例](原文/黑龙江省粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de) | 57 | — |
| [黑龙江省绿色食品管理条例](原文/黑龙江省绿色食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8) | 46 | — |
| [黑龙江省罚没和扣押财物管理条例](原文/黑龙江省罚没和扣押财物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3d4ef65278e) | 待核 | — |
| [黑龙江省老年人权益保障条例](原文/黑龙江省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47) | 67 | — |
| [黑龙江省耕地保护条例](原文/黑龙江省耕地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5) | 61 | — |
| [黑龙江省职业教育条例](原文/黑龙江省职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32) | 47 | — |
| [黑龙江省航道管理条例](原文/黑龙江省航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4) | 31 | — |
| [黑龙江省节约用水条例](原文/黑龙江省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b) | 50 | — |
| [黑龙江省节约能源条例](原文/黑龙江省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0) | 72 | — |
| [黑龙江省草原条例](原文/黑龙江省草原条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed49c90e13e63) | 待核 | — |
| [黑龙江省行政执法与监督条例](原文/黑龙江省行政执法与监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75) | 43 | — |
| [黑龙江省规范行政许可条例](原文/黑龙江省规范行政许可条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00) | 76 | — |
| [黑龙江省计量条例](原文/黑龙江省计量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d11bde1e6042b) | 待核 | — |
| [黑龙江省调解条例](原文/黑龙江省调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a) | 65 | — |
| [黑龙江省边境管理条例](原文/黑龙江省边境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd) | 45 | — |
| [黑龙江省边境经济合作区管理条例](原文/黑龙江省边境经济合作区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748) | 28 | — |
| [黑龙江省道路交通安全条例](原文/黑龙江省道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83) | 157 | — |
| [黑龙江省道路运输条例](原文/黑龙江省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12) | 88 | — |
| [黑龙江省遗体和眼角膜捐献条例](原文/黑龙江省遗体和眼角膜捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280) | 39 | — |
| [黑龙江省邮政条例](原文/黑龙江省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205) | 54 | — |
| [黑龙江省野生动物保护条例](原文/黑龙江省野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd) | 27 | — |
| [黑龙江省野生药材资源保护条例](原文/黑龙江省野生药材资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732) | 36 | — |
| [黑龙江省防沙治沙条例](原文/黑龙江省防沙治沙条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179) | 45 | — |
| [黑龙江省防震减灾条例](原文/黑龙江省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03) | 54 | — |
| [黑龙江省集体合同条例](原文/黑龙江省集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8) | 50 | — |
| [黑龙江省非物质文化遗产条例](原文/黑龙江省非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899) | 43 | — |
| [黑龙江省革命老区振兴发展促进条例](原文/黑龙江省革命老区振兴发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5) | 44 | — |
| [黑龙江省预算审查监督条例](原文/黑龙江省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099) | 53 | — |
| [黑龙江省食品安全条例](原文/黑龙江省食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0) | 133 | — |
| [黑龙江省高速公路管理条例](原文/黑龙江省高速公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99) | 54 | — |
| [黑龙江省黑土地保护利用条例](原文/黑龙江省黑土地保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514) | 73 | — |
| [龙凤山区域大气本底站气象设施和气象探测环境保护条例](原文/龙凤山区域大气本底站气象设施和气象探测环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651) | 17 | — |
