# 浙江省地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **234 件**。其中 218 件合计 **9,781 条**，16 件条数待核。已开始 1 件，含 2 条规则和 0 条施行日。

## 原文与 Lean 形式化

### [浙江省婚假规定](https://www.haishu.gov.cn/art/2024/10/10/art_1229100495_59001611.html)

2024年9月27日通过并公布，自公布之日起施行。

> 第三条　依法办理结婚登记的职工，享受婚假十三天。
> 国家法定休假日、休息日不计入婚假假期。

[第 3 条 · 第一、二款 · 查看 Lean 形式化](浙江省婚假规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条。假定职工在适用范围内、依法办理了结婚登记，享有完整婚假。
日期类别由实际日历和工作安排提供，休息日未必是周末。输入每天只列一次。 -/
structure Day where
  statutory : Bool
  rest : Bool

def counted (days : List Day) : Nat :=
  (days.filter fun d => !(d.statutory || d.rest)).length

def remaining (days : List Day) : Nat := 13 - counted days

theorem skipDay (d : Day) (ds : List Day) (h : d.statutory = true ∨ d.rest = true) :
    remaining (d :: ds) = remaining ds := by
  rcases h with h | h <;> simp [remaining, counted, h]

example : remaining [⟨true, true⟩, ⟨false, false⟩, ⟨false, true⟩] = 12 := by decide
```

</details>

> 第六条　职工经与用人单位协商，可以一次性休婚假，也可以分段休婚假。

[第 6 条 · 全条 · 查看 Lean 形式化](浙江省婚假规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条。假定已协商，两个时段日期互不重复，输入都属于所休婚假。
只计算剩余天数，下限为零。休假是否超额、是否按期以及过渡情形另行审查。 -/
theorem sameBalance (first second : List Day) :
    remaining (first ++ second) = remaining first - counted second := by
  simp only [remaining, counted, List.filter_append, List.length_append]
  omega

example : remaining (List.replicate 8 ⟨false, false⟩ ++ List.replicate 5 ⟨false, false⟩) = 0 := by
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [浙江省婚假规定](原文/浙江省婚假规定.md) | [法源](https://www.haishu.gov.cn/art/2024/10/10/art_1229100495_59001611.html) | 9 | [3](浙江省婚假规定.lean#L11) · [6](浙江省婚假规定.lean#L33) |
| [中国（浙江）自由贸易试验区条例](原文/中国（浙江）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050) | 72 | — |
| [义乌国际贸易综合改革试验区条例](原文/义乌国际贸易综合改革试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e) | 37 | — |
| [关于加强海洋幼鱼资源保护促进浙江渔场修复振兴的决定](原文/关于加强海洋幼鱼资源保护促进浙江渔场修复振兴的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a016812ed63d00165) | 待核 | — |
| [浙江省“千万工程”条例](原文/浙江省“千万工程”条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209) | 58 | — |
| [浙江省专利条例](原文/浙江省专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2) | 52 | — |
| [浙江省中医药条例](原文/浙江省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574) | 48 | — |
| [浙江省义务教育条例](原文/浙江省义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867) | 52 | — |
| [浙江省乌溪江环境保护若干规定](原文/浙江省乌溪江环境保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b) | 14 | — |
| [浙江省乡村振兴促进条例](原文/浙江省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5) | 60 | — |
| [浙江省乡镇人民代表大会工作条例](原文/浙江省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101) | 42 | — |
| [浙江省交通建设工程质量和安全生产管理条例](原文/浙江省交通建设工程质量和安全生产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e) | 41 | — |
| [浙江省产品质量监督条例](原文/浙江省产品质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce) | 44 | — |
| [浙江省人口与计划生育条例](原文/浙江省人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3) | 36 | — |
| [浙江省人民代表大会代表建议、批评和意见办理的规定](原文/浙江省人民代表大会代表建议、批评和意见办理的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289) | 44 | — |
| [浙江省人民代表大会代表议案处理办法](原文/浙江省人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09) | 22 | — |
| [浙江省人民代表大会常务委员会任免国家机关工作人员条例](原文/浙江省人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740) | 31 | — |
| [浙江省人民代表大会常务委员会关于促进全面深化改革再创体制机制新优势的决定](原文/浙江省人民代表大会常务委员会关于促进全面深化改革再创体制机制新优势的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5b91435f3) | 待核 | — |
| [浙江省人民代表大会常务委员会关于保障和促进建设美丽浙江创造美好生活的决定](原文/浙江省人民代表大会常务委员会关于保障和促进建设美丽浙江创造美好生活的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ad1a35e5) | 待核 | — |
| [浙江省人民代表大会常务委员会关于全面禁止非法交易和滥食野生动物的决定](原文/浙江省人民代表大会常务委员会关于全面禁止非法交易和滥食野生动物的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171c501f48b1de6) | 待核 | — |
| [浙江省人民代表大会常务委员会关于嘉兴等四个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定](原文/浙江省人民代表大会常务委员会关于嘉兴等四个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6638336bc) | 待核 | — |
| [浙江省人民代表大会常务委员会关于大气污染物和水污染物适用税额的决定](原文/浙江省人民代表大会常务委员会关于大气污染物和水污染物适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d22057056) | 待核 | — |
| [浙江省人民代表大会常务委员会关于授权省人民政府在部分市县暂时停止施行《浙江省流动人口居住登记条例》有关规定的决定](原文/浙江省人民代表大会常务委员会关于授权省人民政府在部分市县暂时停止施行《浙江省流动人口居住登记条例》有关规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f705d13776) | 待核 | — |
| [浙江省人民代表大会常务委员会关于授权省及相关设区的市人民政府为保障二十国集团领导人峰会筹备和举办工作规定临时性行政措施的决定](原文/浙江省人民代表大会常务委员会关于授权省及相关设区的市人民政府为保障二十国集团领导人峰会筹备和举办工作规定临时性行政措施的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6722d36cd) | 待核 | — |
| [浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定](原文/浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c03f327b2a) | 5 | — |
| [浙江省人民代表大会常务委员会关于温州等五个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定](原文/浙江省人民代表大会常务委员会关于温州等五个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6583f36ae) | 待核 | — |
| [浙江省人民代表大会常务委员会关于耕地占用税适用税额的决定](原文/浙江省人民代表大会常务委员会关于耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0d3757e4747) | 待核 | — |
| [浙江省人民代表大会常务委员会关于自然灾害应急避险中人员强制转移的决定](原文/浙江省人民代表大会常务委员会关于自然灾害应急避险中人员强制转移的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f683a836e1) | 待核 | — |
| [浙江省人民代表大会常务委员会议事规则](原文/浙江省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b) | 47 | — |
| [浙江省人民代表大会议事规则](原文/浙江省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e) | 74 | — |
| [浙江省价格条例](原文/浙江省价格条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e) | 38 | — |
| [浙江省企业民主管理条例](原文/浙江省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476) | 39 | — |
| [浙江省优化营商环境条例](原文/浙江省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632) | 96 | — |
| [浙江省促进中小微企业发展条例](原文/浙江省促进中小微企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7) | 65 | — |
| [浙江省促进散装水泥发展和应用条例](原文/浙江省促进散装水泥发展和应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7) | 29 | — |
| [浙江省促进科技成果转化条例](原文/浙江省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7) | 48 | — |
| [浙江省促进长三角政务服务“一网通办”规定](原文/浙江省促进长三角政务服务“一网通办”规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959) | 15 | — |
| [浙江省促进长三角生态绿色一体化发展示范区高质量发展条例](原文/浙江省促进长三角生态绿色一体化发展示范区高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3) | 66 | — |
| [浙江省保障“最多跑一次”改革规定](原文/浙江省保障“最多跑一次”改革规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf) | 49 | — |
| [浙江省全民健身条例](原文/浙江省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980) | 45 | — |
| [浙江省公共信用信息管理条例](原文/浙江省公共信用信息管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31) | 36 | — |
| [浙江省公共数据条例](原文/浙江省公共数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3) | 51 | — |
| [浙江省公共文化服务保障条例](原文/浙江省公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98) | 34 | — |
| [浙江省公共法律服务条例](原文/浙江省公共法律服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09) | 44 | — |
| [浙江省公安机关警务辅助人员条例](原文/浙江省公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8) | 46 | — |
| [浙江省公益林和森林公园条例](原文/浙江省公益林和森林公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9) | 28 | — |
| [浙江省公路条例](原文/浙江省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334) | 61 | — |
| [浙江省军人军属权益保障条例](原文/浙江省军人军属权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b) | 28 | — |
| [浙江省农业机械化促进条例](原文/浙江省农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6) | 45 | — |
| [浙江省农产品质量安全规定](原文/浙江省农产品质量安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059) | 36 | — |
| [浙江省农作物病虫害防治条例](原文/浙江省农作物病虫害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5) | 31 | — |
| [浙江省农村生活污水处理设施管理条例](原文/浙江省农村生活污水处理设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e0203819f073f) | 待核 | — |
| [浙江省农村集体资产管理条例](原文/浙江省农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce) | 53 | — |
| [浙江省农民专业合作社条例](原文/浙江省农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6) | 24 | — |
| [浙江省动物防疫条例](原文/浙江省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0) | 39 | — |
| [浙江省劳动人事争议调解仲裁条例](原文/浙江省劳动人事争议调解仲裁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e) | 48 | — |
| [浙江省劳动保障监察条例](原文/浙江省劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a) | 42 | — |
| [浙江省医疗保障条例](原文/浙江省医疗保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488) | 59 | — |
| [浙江省华侨捐赠条例](原文/浙江省华侨捐赠条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7) | 24 | — |
| [浙江省华侨权益保护条例](原文/浙江省华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887) | 35 | — |
| [浙江省南麂列岛国家级海洋自然保护区管理条例](原文/浙江省南麂列岛国家级海洋自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690) | 24 | — |
| [浙江省历史文化名城名镇名村保护条例](原文/浙江省历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126) | 52 | — |
| [浙江省县、乡两级人民代表大会代表选举实施细则](原文/浙江省县、乡两级人民代表大会代表选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5) | 62 | — |
| [浙江省县级以上人民政府行政执法监督条例](原文/浙江省县级以上人民政府行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca) | 25 | — |
| [浙江省反不正当竞争条例](原文/浙江省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538) | 32 | — |
| [浙江省反走私综合治理规定](原文/浙江省反走私综合治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363) | 20 | — |
| [浙江省发展规划条例](原文/浙江省发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd) | 45 | — |
| [浙江省可再生能源开发利用促进条例](原文/浙江省可再生能源开发利用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10) | 41 | — |
| [浙江省台湾同胞投资保障条例](原文/浙江省台湾同胞投资保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e) | 30 | — |
| [浙江省司法鉴定管理条例](原文/浙江省司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563) | 52 | — |
| [浙江省各级人民代表大会常务委员会监督条例](原文/浙江省各级人民代表大会常务委员会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80) | 57 | — |
| [浙江省各级人民代表大会常务委员会规范性文件备案审查条例](原文/浙江省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197202075af17de) | 待核 | — |
| [浙江省各级人民代表大会常务委员会讨论决定重大事项的规定](原文/浙江省各级人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa) | 22 | — |
| [浙江省合同行为管理监督规定](原文/浙江省合同行为管理监督规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763) | 24 | — |
| [浙江省哲学社会科学工作促进条例](原文/浙江省哲学社会科学工作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600) | 34 | — |
| [浙江省固体废物污染环境防治条例](原文/浙江省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f) | 67 | — |
| [浙江省国土空间规划条例](原文/浙江省国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac) | 82 | — |
| [浙江省国有土地上房屋征收与补偿条例](原文/浙江省国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec) | 39 | — |
| [浙江省国防教育条例](原文/浙江省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634) | 33 | — |
| [浙江省土地整治条例](原文/浙江省土地整治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6) | 41 | — |
| [浙江省土地监察条例](原文/浙江省土地监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e) | 40 | — |
| [浙江省土地管理条例](原文/浙江省土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1) | 71 | — |
| [浙江省土壤污染防治条例](原文/浙江省土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06531428c1c50) | 待核 | — |
| [浙江省地方立法条例](原文/浙江省地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad) | 96 | — |
| [浙江省地方金融条例](原文/浙江省地方金融条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317) | 52 | — |
| [浙江省地质灾害防治条例](原文/浙江省地质灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848) | 47 | — |
| [浙江省城市市容和环境卫生管理条例](原文/浙江省城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b) | 47 | — |
| [浙江省城市景观风貌条例](原文/浙江省城市景观风貌条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5) | 32 | — |
| [浙江省城镇社区更新条例](原文/浙江省城镇社区更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247) | 40 | — |
| [浙江省基本农田保护条例](原文/浙江省基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9) | 19 | — |
| [浙江省大气污染防治条例](原文/浙江省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769) | 64 | — |
| [浙江省大运河世界文化遗产保护条例](原文/浙江省大运河世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116) | 36 | — |
| [浙江省失业保险条例](原文/浙江省失业保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1) | 44 | — |
| [浙江省妇女权益保障条例](原文/浙江省妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485) | 49 | — |
| [浙江省学前教育条例](原文/浙江省学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9) | 58 | — |
| [浙江省安全生产条例](原文/浙江省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f) | 64 | — |
| [浙江省宗教事务条例](原文/浙江省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7) | 34 | — |
| [浙江省实施《中华人民共和国人民防空法》办法](原文/浙江省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a) | 35 | — |
| [浙江省实施《中华人民共和国体育法》办法](原文/浙江省实施《中华人民共和国体育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61) | 43 | — |
| [浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4) | 53 | — |
| [浙江省实施《中华人民共和国农业技术推广法》办法](原文/浙江省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347) | 37 | — |
| [浙江省实施《中华人民共和国农村土地承包法》办法](原文/浙江省实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500) | 55 | — |
| [浙江省实施《中华人民共和国反恐怖主义法》办法](原文/浙江省实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336) | 48 | — |
| [浙江省实施《中华人民共和国反电信网络诈骗法》办法](原文/浙江省实施《中华人民共和国反电信网络诈骗法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1) | 43 | — |
| [浙江省实施《中华人民共和国工会法》办法](原文/浙江省实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de) | 50 | — |
| [浙江省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/浙江省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53) | 30 | — |
| [浙江省实施《中华人民共和国慈善法》办法](原文/浙江省实施《中华人民共和国慈善法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a) | 37 | — |
| [浙江省实施《中华人民共和国教师法》办法](原文/浙江省实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a) | 21 | — |
| [浙江省实施《中华人民共和国村民委员会组织法》办法](原文/浙江省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821) | 48 | — |
| [浙江省实施《中华人民共和国消费者权益保护法》办法](原文/浙江省实施《中华人民共和国消费者权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd) | 41 | — |
| [浙江省实施《中华人民共和国献血法》办法](原文/浙江省实施《中华人民共和国献血法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e) | 29 | — |
| [浙江省实施《中华人民共和国矿山安全法》办法](原文/浙江省实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9) | 48 | — |
| [浙江省实施《中华人民共和国老年人权益保障法》办法](原文/浙江省实施《中华人民共和国老年人权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150) | 36 | — |
| [浙江省实施《中华人民共和国节约能源法》办法](原文/浙江省实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4) | 53 | — |
| [浙江省实施《中华人民共和国道路交通安全法》办法](原文/浙江省实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa) | 95 | — |
| [浙江省审计条例](原文/浙江省审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee) | 57 | — |
| [浙江省家庭教育促进条例](原文/浙江省家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707) | 35 | — |
| [浙江省家政服务条例](原文/浙江省家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09) | 43 | — |
| [浙江省少数民族权益保障条例](原文/浙江省少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77) | 43 | — |
| [浙江省就业促进条例](原文/浙江省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9) | 74 | — |
| [浙江省工会劳动法律监督条例](原文/浙江省工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d) | 33 | — |
| [浙江省工伤保险条例](原文/浙江省工伤保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7) | 40 | — |
| [浙江省平安建设条例](原文/浙江省平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579) | 66 | — |
| [浙江省广告管理条例](原文/浙江省广告管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028) | 40 | — |
| [浙江省广播电视管理条例](原文/浙江省广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01) | 47 | — |
| [浙江省建筑业管理条例](原文/浙江省建筑业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2) | 48 | — |
| [浙江省建设工程勘察设计管理条例](原文/浙江省建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e) | 44 | — |
| [浙江省建设工程监理管理条例](原文/浙江省建设工程监理管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a) | 34 | — |
| [浙江省建设工程质量管理条例](原文/浙江省建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328) | 43 | — |
| [浙江省开发区条例](原文/浙江省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a) | 36 | — |
| [浙江省征兵工作条例](原文/浙江省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f) | 46 | — |
| [浙江省志愿服务条例](原文/浙江省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1) | 37 | — |
| [浙江省快递业促进条例](原文/浙江省快递业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925) | 49 | — |
| [浙江省房屋使用安全管理条例](原文/浙江省房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f) | 46 | — |
| [浙江省技术市场条例](原文/浙江省技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822) | 28 | — |
| [浙江省推进长三角区域社会保障卡居民服务一卡通规定](原文/浙江省推进长三角区域社会保障卡居民服务一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d) | 23 | — |
| [浙江省政府非税收入管理条例](原文/浙江省政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7) | 41 | — |
| [浙江省教育督导条例](原文/浙江省教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883) | 30 | — |
| [浙江省数字经济促进条例](原文/浙江省数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519) | 62 | — |
| [浙江省文物保护管理条例](原文/浙江省文物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d) | 64 | — |
| [浙江省旅游条例](原文/浙江省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef) | 51 | — |
| [浙江省无人驾驶航空器公共安全管理规定](原文/浙江省无人驾驶航空器公共安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc775c3034a) | 待核 | — |
| [浙江省无线电管理条例](原文/浙江省无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4) | 27 | — |
| [浙江省曹娥江流域水环境保护条例](原文/浙江省曹娥江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d) | 39 | — |
| [浙江省未成年人保护条例](原文/浙江省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a) | 71 | — |
| [浙江省机关运行保障工作条例](原文/浙江省机关运行保障工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b) | 43 | — |
| [浙江省机动车排气污染防治条例](原文/浙江省机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb) | 38 | — |
| [浙江省村民委员会选举办法](原文/浙江省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f) | 44 | — |
| [浙江省村经济合作社组织条例](原文/浙江省村经济合作社组织条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b) | 45 | — |
| [浙江省松材线虫病防治条例](原文/浙江省松材线虫病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139) | 42 | — |
| [浙江省标准化条例](原文/浙江省标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5) | 60 | — |
| [浙江省档案条例](原文/浙江省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848) | 48 | — |
| [浙江省检验机构管理条例](原文/浙江省检验机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704) | 56 | — |
| [浙江省森林消防条例](原文/浙江省森林消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b) | 50 | — |
| [浙江省森林管理条例](原文/浙江省森林管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78) | 63 | — |
| [浙江省残疾人保障条例](原文/浙江省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472) | 37 | — |
| [浙江省殡葬管理条例](原文/浙江省殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09) | 51 | — |
| [浙江省民生实事项目人大代表票决制规定](原文/浙江省民生实事项目人大代表票决制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353) | 27 | — |
| [浙江省民用航空条例](原文/浙江省民用航空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52) | 43 | — |
| [浙江省民营企业发展促进条例](原文/浙江省民营企业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720) | 50 | — |
| [浙江省气象条例](原文/浙江省气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f) | 46 | — |
| [浙江省气象灾害防御条例](原文/浙江省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9) | 35 | — |
| [浙江省水上交通安全管理条例](原文/浙江省水上交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a) | 61 | — |
| [浙江省水利工程安全管理条例](原文/浙江省水利工程安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18) | 54 | — |
| [浙江省水土保持条例](原文/浙江省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b) | 39 | — |
| [浙江省水文管理条例](原文/浙江省水文管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52) | 31 | — |
| [浙江省水污染防治条例](原文/浙江省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6) | 55 | — |
| [浙江省水资源条例](原文/浙江省水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca) | 34 | — |
| [浙江省河湖保护治理条例](原文/浙江省河湖保护治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc) | 55 | — |
| [浙江省河湖长制规定](原文/浙江省河湖长制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529) | 18 | — |
| [浙江省沿海船舶边防治安管理条例](原文/浙江省沿海船舶边防治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3) | 25 | — |
| [浙江省法律援助条例](原文/浙江省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512) | 30 | — |
| [浙江省流动人口居住登记条例](原文/浙江省流动人口居住登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974) | 40 | — |
| [浙江省测绘地理信息条例](原文/浙江省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4cbd078202f4) | 待核 | — |
| [浙江省海域使用管理条例](原文/浙江省海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd) | 45 | — |
| [浙江省海塘建设管理条例](原文/浙江省海塘建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2) | 33 | — |
| [浙江省海洋经济高质量发展促进条例](原文/浙江省海洋经济高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97) | 60 | — |
| [浙江省消防条例](原文/浙江省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8) | 69 | — |
| [浙江省渔业管理条例](原文/浙江省渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c) | 67 | — |
| [浙江省渔港渔业船舶管理条例](原文/浙江省渔港渔业船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387) | 49 | — |
| [浙江省温州生态园保护管理条例](原文/浙江省温州生态园保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5) | 52 | — |
| [浙江省港口管理条例](原文/浙江省港口管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412) | 50 | — |
| [浙江省湿地保护条例](原文/浙江省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87) | 46 | — |
| [浙江省燃气管理条例](原文/浙江省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c) | 52 | — |
| [浙江省爱国卫生促进条例](原文/浙江省爱国卫生促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515) | 51 | — |
| [浙江省物业管理条例](原文/浙江省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202) | 61 | — |
| [浙江省特种设备安全管理条例](原文/浙江省特种设备安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c) | 26 | — |
| [浙江省生态环境保护条例](原文/浙江省生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc) | 69 | — |
| [浙江省生活垃圾管理条例](原文/浙江省生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad) | 51 | — |
| [浙江省电力条例](原文/浙江省电力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8) | 81 | — |
| [浙江省电动自行车管理条例](原文/浙江省电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216) | 29 | — |
| [浙江省电子商务条例](原文/浙江省电子商务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd) | 31 | — |
| [浙江省知识产权保护和促进条例](原文/浙江省知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745) | 55 | — |
| [浙江省石油天然气管道建设和保护条例](原文/浙江省石油天然气管道建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70) | 51 | — |
| [浙江省矿产资源管理条例](原文/浙江省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb) | 41 | — |
| [浙江省社会养老服务促进条例](原文/浙江省社会养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60) | 56 | — |
| [浙江省社会救助条例](原文/浙江省社会救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682) | 63 | — |
| [浙江省禁毒条例](原文/浙江省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b) | 54 | — |
| [浙江省科学技术普及条例](原文/浙江省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6) | 54 | — |
| [浙江省科学技术进步条例](原文/浙江省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a) | 81 | — |
| [浙江省粮食安全保障条例](原文/浙江省粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb) | 56 | — |
| [浙江省精神卫生条例](原文/浙江省精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724) | 30 | — |
| [浙江省红十字会条例](原文/浙江省红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d) | 50 | — |
| [浙江省红色资源保护传承条例](原文/浙江省红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63) | 53 | — |
| [浙江省统计工作监督管理条例](原文/浙江省统计工作监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1) | 17 | — |
| [浙江省综合行政执法条例](原文/浙江省综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127) | 38 | — |
| [浙江省绿色低碳转型促进条例](原文/浙江省绿色低碳转型促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5) | 52 | — |
| [浙江省绿色建筑条例](原文/浙江省绿色建筑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127) | 52 | — |
| [浙江省职工基本养老保险条例](原文/浙江省职工基本养老保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60) | 60 | — |
| [浙江省航道管理条例](原文/浙江省航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552) | 49 | — |
| [浙江省艾滋病防治条例](原文/浙江省艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d) | 60 | — |
| [浙江省蚕种管理条例](原文/浙江省蚕种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0) | 35 | — |
| [浙江省街道人大工作条例](原文/浙江省街道人大工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69) | 22 | — |
| [浙江省见义勇为人员奖励和保障条例](原文/浙江省见义勇为人员奖励和保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1) | 23 | — |
| [浙江省计量监督管理条例](原文/浙江省计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d) | 50 | — |
| [浙江省违法建筑处置规定](原文/浙江省违法建筑处置规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d) | 31 | — |
| [浙江省道路运输条例](原文/浙江省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2) | 84 | — |
| [浙江省鉴湖水域保护条例](原文/浙江省鉴湖水域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9) | 19 | — |
| [浙江省钱塘江管理条例](原文/浙江省钱塘江管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9) | 23 | — |
| [浙江省铁路安全管理条例](原文/浙江省铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693) | 45 | — |
| [浙江省防汛防台抗旱条例](原文/浙江省防汛防台抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d) | 52 | — |
| [浙江省防震减灾条例](原文/浙江省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8) | 38 | — |
| [浙江省院前医疗急救条例](原文/浙江省院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd) | 47 | — |
| [浙江省集体合同条例](原文/浙江省集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948) | 47 | — |
| [浙江省非物质文化遗产保护条例](原文/浙江省非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e) | 48 | — |
| [浙江省预算审查监督条例](原文/浙江省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821) | 44 | — |
| [浙江省预防和制止家庭暴力条例](原文/浙江省预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519) | 26 | — |
| [浙江省风景名胜区条例](原文/浙江省风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c) | 60 | — |
| [浙江省食品安全数字化追溯规定](原文/浙江省食品安全数字化追溯规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21) | 29 | — |
| [浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定](原文/浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690) | 28 | — |
| [浙江省饮用水水源保护条例](原文/浙江省饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb) | 42 | — |
| [浙江省高新技术促进条例](原文/浙江省高新技术促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4) | 31 | — |
| [浙江省高质量发展建设共同富裕示范区促进条例](原文/浙江省高质量发展建设共同富裕示范区促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474) | 77 | — |
| [温州市民间融资管理条例](原文/温州市民间融资管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543) | 50 | — |
