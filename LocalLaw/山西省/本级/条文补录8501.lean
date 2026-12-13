import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第二十八条（节选）　国家级、省级开发区实施一枚印章管审批，参照本条例执行。
参照执行与事项核对
-/
def check_674456536423_28 : Rule :=
  ⟨none, "国家级、省级开发区实施一枚印章管审批", .byReference, "本条例执行", false⟩
theorem rule_674456536423_28 (e : Evidence) :
    review check_674456536423_28 e = expected check_674456536423_28 ↔ applies check_674456536423_28 e :=
  conclusion_iff check_674456536423_28 e
example : tests check_674456536423_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第二条（节选）　五台山文化景观的保护和管理等活动，适用本条例。
直接适用与事项核对
-/
def check_92055c2e7f47_2 : Rule :=
  ⟨none, "五台山文化景观的保护和管理等活动", .direct, "本条例", false⟩
theorem rule_92055c2e7f47_2 (e : Evidence) :
    review check_92055c2e7f47_2 e = expected check_92055c2e7f47_2 ↔ applies check_92055c2e7f47_2 e :=
  conclusion_iff check_92055c2e7f47_2 e
example : tests check_92055c2e7f47_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第四十三条（节选）　个体经济组织、民办非企业单位、实行企业化管理的事业单位开展工资集体协商，参照本条例执行。
参照执行与事项核对
-/
def check_fa111cf5f5b2_43 : Rule :=
  ⟨none, "个体经济组织、民办非企业单位、实行企业化管理的事业单位开展工资集体协商", .byReference, "本条例执行", false⟩
theorem rule_fa111cf5f5b2_43 (e : Evidence) :
    review check_fa111cf5f5b2_43 e = expected check_fa111cf5f5b2_43 ↔ applies check_fa111cf5f5b2_43 e :=
  conclusion_iff check_fa111cf5f5b2_43 e
example : tests check_fa111cf5f5b2_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第二条（节选）　关系国家安全和生态安全、涉及全国重大生产力布局、战略性资源开发和重大公共利益等项目，不适用本规定。
排除适用与事项核对
-/
def check_b55ef44ffe1b_2 : Rule :=
  ⟨none, "关系国家安全和生态安全、涉及全国重大生产力布局、战略性资源开发和重大公共利益等项目", .exclude, "本规定", false⟩
theorem rule_b55ef44ffe1b_2 (e : Evidence) :
    review check_b55ef44ffe1b_2 e = expected check_b55ef44ffe1b_2 ↔ applies check_b55ef44ffe1b_2 e :=
  conclusion_iff check_b55ef44ffe1b_2 e
example : tests check_b55ef44ffe1b_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第二十五条（节选）　个体工商户的合法权益保护，参照本条例执行。
参照执行与事项核对
-/
def check_375bd5577111_25 : Rule :=
  ⟨none, "个体工商户的合法权益保护", .byReference, "本条例执行", false⟩
theorem rule_375bd5577111_25 (e : Evidence) :
    review check_375bd5577111_25 e = expected check_375bd5577111_25 ↔ applies check_375bd5577111_25 e :=
  conclusion_iff check_375bd5577111_25 e
example : tests check_375bd5577111_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第四十七条（节选）　实行企业化管理的事业单位的民主管理活动，参照本条例的规定执行。
参照执行与事项核对
-/
def check_eae9ad3893a9_47 : Rule :=
  ⟨none, "实行企业化管理的事业单位的民主管理活动", .byReference, "本条例的规定执行", false⟩
theorem rule_eae9ad3893a9_47 (e : Evidence) :
    review check_eae9ad3893a9_47 e = expected check_eae9ad3893a9_47 ↔ applies check_eae9ad3893a9_47 e :=
  conclusion_iff check_eae9ad3893a9_47 e
example : tests check_eae9ad3893a9_47 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第四十条（节选）　实行企业化管理的事业单位签订集体合同以及签订行业性、区域性集体合同，参照本条例执行。
参照执行与事项核对
-/
def check_ba35a0ef2261_40 : Rule :=
  ⟨none, "实行企业化管理的事业单位签订集体合同以及签订行业性、区域性集体合同", .byReference, "本条例执行", false⟩
theorem rule_ba35a0ef2261_40 (e : Evidence) :
    review check_ba35a0ef2261_40 e = expected check_ba35a0ef2261_40 ↔ applies check_ba35a0ef2261_40 e :=
  conclusion_iff check_ba35a0ef2261_40 e
example : tests check_ba35a0ef2261_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第五十四条（节选）　城市以外实行集中供热区域的供热管理，参照本条例执行。
参照执行与事项核对
-/
def check_e238e6cd1021_54 : Rule :=
  ⟨none, "城市以外实行集中供热区域的供热管理", .byReference, "本条例执行", false⟩
theorem rule_e238e6cd1021_54 (e : Evidence) :
    review check_e238e6cd1021_54 e = expected check_e238e6cd1021_54 ↔ applies check_e238e6cd1021_54 e :=
  conclusion_iff check_e238e6cd1021_54 e
example : tests check_e238e6cd1021_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第五十三条（节选）　历史文化保护区和传统村落的保护与管理参照本条例执行。
参照执行与事项核对
-/
def check_19d203796cb7_53 : Rule :=
  ⟨none, "历史文化保护区和传统村落的保护与管理", .byReference, "本条例执行", false⟩
theorem rule_19d203796cb7_53 (e : Evidence) :
    review check_19d203796cb7_53 e = expected check_19d203796cb7_53 ↔ applies check_19d203796cb7_53 e :=
  conclusion_iff check_19d203796cb7_53 e
example : tests check_19d203796cb7_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第四十二条（节选）　乡（镇）人民代表大会、不设区的市和市辖区人民代表大会常务委员会街道工作委员会开展备案审查工作，参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_53cb005f1437_42 : Rule :=
  ⟨none, "乡（镇）人民代表大会、不设区的市和市辖区人民代表大会常务委员会街道工作委员会开展备案审查工作", .byReference, "本条例的有关规定执行", true⟩
theorem rule_53cb005f1437_42 (e : Evidence) :
    review check_53cb005f1437_42 e = expected check_53cb005f1437_42 ↔ applies check_53cb005f1437_42 e :=
  conclusion_iff check_53cb005f1437_42 e
example : tests check_53cb005f1437_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第二条（节选）　在本省城市规划区国有土地范围内进行房地产转让、抵押、房屋租赁和房地产中介服务活动以及实施对房地产交易活动的监督管理，适用本条例。
直接适用与事项核对
-/
def check_f9c337ff9d6b_2 : Rule :=
  ⟨none, "在本省城市规划区国有土地范围内进行房地产转让、抵押、房屋租赁和房地产中介服务活动以及实施对房地产交易活动的监督管理", .direct, "本条例", false⟩
theorem rule_f9c337ff9d6b_2 (e : Evidence) :
    review check_f9c337ff9d6b_2 e = expected check_f9c337ff9d6b_2 ↔ applies check_f9c337ff9d6b_2 e :=
  conclusion_iff check_f9c337ff9d6b_2 e
example : tests check_f9c337ff9d6b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第五十一条（节选）　在城市规划区外的国有土地范围内取得房地产开发用地的土地使用权，从事房地产交易活动，实施对房地产交易活动的管理，参照本条例执行。
参照执行与事项核对
-/
def check_f9c337ff9d6b_51 : Rule :=
  ⟨none, "在城市规划区外的国有土地范围内取得房地产开发用地的土地使用权，从事房地产交易活动，实施对房地产交易活动的管理", .byReference, "本条例执行", false⟩
theorem rule_f9c337ff9d6b_51 (e : Evidence) :
    review check_f9c337ff9d6b_51 e = expected check_f9c337ff9d6b_51 ↔ applies check_f9c337ff9d6b_51 e :=
  conclusion_iff check_f9c337ff9d6b_51 e
example : tests check_f9c337ff9d6b_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第二条（节选）　学校及其他教育机构中的教育教学辅助人员，可参照本办法执行。
可选参照与事项核对
-/
def check_5f6d882f3b18_2 : Rule :=
  ⟨none, "学校及其他教育机构中的教育教学辅助人员", .optional, "本办法执行", false⟩
theorem rule_5f6d882f3b18_2 (e : Evidence) :
    review check_5f6d882f3b18_2 e = expected check_5f6d882f3b18_2 ↔ applies check_5f6d882f3b18_2 e :=
  conclusion_iff check_5f6d882f3b18_2 e
example : tests check_5f6d882f3b18_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第二条（节选）　在本省境内从事野生动物保护以及相关活动，适用本办法。
直接适用与事项核对
-/
def check_d9f667b498b0_2 : Rule :=
  ⟨none, "在本省境内从事野生动物保护以及相关活动", .direct, "本办法", false⟩
theorem rule_d9f667b498b0_2 (e : Evidence) :
    review check_d9f667b498b0_2 e = expected check_d9f667b498b0_2 ↔ applies check_d9f667b498b0_2 e :=
  conclusion_iff check_d9f667b498b0_2 e
example : tests check_d9f667b498b0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第二条（节选）　在平遥古城保护范围内居住、游览、生产经营和从事保护、建设等活动，适用本条例。
直接适用与事项核对
-/
def check_5b7b12dccc7e_2 : Rule :=
  ⟨none, "在平遥古城保护范围内居住、游览、生产经营和从事保护、建设等活动", .direct, "本条例", false⟩
theorem rule_5b7b12dccc7e_2 (e : Evidence) :
    review check_5b7b12dccc7e_2 e = expected check_5b7b12dccc7e_2 ↔ applies check_5b7b12dccc7e_2 e :=
  conclusion_iff check_5b7b12dccc7e_2 e
example : tests check_5b7b12dccc7e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第三十八条（节选）　本省行政区域内经国务院或者省人民政府批准设立的农业高新技术产业示范区、生态文化旅游示范区、现代农业产业示范区等，参照本条例执行。
参照执行与事项核对
-/
def check_ce976d69f611_38 : Rule :=
  ⟨some "本省行政区域内", "经国务院或者省人民政府批准设立的农业高新技术产业示范区、生态文化旅游示范区、现代农业产业示范区等", .byReference, "本条例执行", false⟩
theorem rule_ce976d69f611_38 (e : Evidence) :
    review check_ce976d69f611_38 e = expected check_ce976d69f611_38 ↔ applies check_ce976d69f611_38 e :=
  conclusion_iff check_ce976d69f611_38 e
example : tests check_ce976d69f611_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第二条（节选）　本条例适用于在本省行政区域内执业的律师。
直接适用与事项核对
-/
def check_772230c88c82_2 : Rule :=
  ⟨some "在本省行政区域内", "执业的律师", .direct, "本条例", false⟩
theorem rule_772230c88c82_2 (e : Evidence) :
    review check_772230c88c82_2 e = expected check_772230c88c82_2 ↔ applies check_772230c88c82_2 e :=
  conclusion_iff check_772230c88c82_2 e
example : tests check_772230c88c82_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第二条（节选）　本条例适用于自然人、法人和非法人组织在本省行政区域内开展慈善活动以及与慈善有关的活动。
直接适用与事项核对
-/
def check_62dfd32adbe0_2 : Rule :=
  ⟨none, "自然人、法人和非法人组织在本省行政区域内开展慈善活动以及与慈善有关的活动", .direct, "本条例", false⟩
theorem rule_62dfd32adbe0_2 (e : Evidence) :
    review check_62dfd32adbe0_2 e = expected check_62dfd32adbe0_2 ↔ applies check_62dfd32adbe0_2 e :=
  conclusion_iff check_62dfd32adbe0_2 e
example : tests check_62dfd32adbe0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第三条（节选）　凡在本省行政区域内从事技术贸易活动的公民、法人和其他组织，均适用本条例。
直接适用与事项核对
-/
def check_6dd7ebcc7278_3 : Rule :=
  ⟨some "凡在本省行政区域内", "从事技术贸易活动的公民、法人和其他组织", .direct, "本条例", false⟩
theorem rule_6dd7ebcc7278_3 (e : Evidence) :
    review check_6dd7ebcc7278_3 e = expected check_6dd7ebcc7278_3 ↔ applies check_6dd7ebcc7278_3 e :=
  conclusion_iff check_6dd7ebcc7278_3 e
example : tests check_6dd7ebcc7278_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第二十六条（节选）　草种的种质资源管理和选育、生产经营、管理等活动，参照本条例执行。
参照执行与事项核对
-/
def check_a376b6d26471_26 : Rule :=
  ⟨none, "草种的种质资源管理和选育、生产经营、管理等活动", .byReference, "本条例执行", false⟩
theorem rule_a376b6d26471_26 (e : Evidence) :
    review check_a376b6d26471_26 e = expected check_a376b6d26471_26 ↔ applies check_a376b6d26471_26 e :=
  conclusion_iff check_a376b6d26471_26 e
example : tests check_a376b6d26471_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第二条（节选）　本条例适用于本省境内为开发水利、防治水害兴建的所有水工程。
直接适用与事项核对
-/
def check_3de1d05ccfc0_2 : Rule :=
  ⟨none, "本省境内为开发水利、防治水害兴建的所有水工程", .direct, "本条例", false⟩
theorem rule_3de1d05ccfc0_2 (e : Evidence) :
    review check_3de1d05ccfc0_2 e = expected check_3de1d05ccfc0_2 ↔ applies check_3de1d05ccfc0_2 e :=
  conclusion_iff check_3de1d05ccfc0_2 e
example : tests check_3de1d05ccfc0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第二条（节选）　本条例适用于汾河流域的干流、支流、泉源、湖泊、水库、渠道等地表水体以及地下水体的污染防治。
直接适用与事项核对
-/
def check_65a5093646bd_2 : Rule :=
  ⟨none, "汾河流域的干流、支流、泉源、湖泊、水库、渠道等地表水体以及地下水体的污染防治", .direct, "本条例", false⟩
theorem rule_65a5093646bd_2 (e : Evidence) :
    review check_65a5093646bd_2 e = expected check_65a5093646bd_2 ↔ applies check_65a5093646bd_2 e :=
  conclusion_iff check_65a5093646bd_2 e
example : tests check_65a5093646bd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第三条（节选）　本条例适用于汾河流域内生产、生活、生态修复与保护以及监督管理等活动。
直接适用与事项核对
-/
def check_900383ee45fc_3 : Rule :=
  ⟨none, "汾河流域内生产、生活、生态修复与保护以及监督管理等活动", .direct, "本条例", false⟩
theorem rule_900383ee45fc_3 (e : Evidence) :
    review check_900383ee45fc_3 e = expected check_900383ee45fc_3 ↔ applies check_900383ee45fc_3 e :=
  conclusion_iff check_900383ee45fc_3 e
example : tests check_900383ee45fc_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第二条（节选）　本省晋祠、兰村、娘子关、辛安、神头、郭庄、古堆、柳林、延河、三姑、坪上、马圈、天桥、洪山、龙子祠、霍泉、水神堂、城头会、雷鸣寺等泉域水资源保护、利用、管理和监督等活动，适用本条例。
直接适用与事项核对
-/
def check_24e5e4512db4_2 : Rule :=
  ⟨none, "本省晋祠、兰村、娘子关、辛安、神头、郭庄、古堆、柳林、延河、三姑、坪上、马圈、天桥、洪山、龙子祠、霍泉、水神堂、城头会、雷鸣寺等泉域水资源保护、利用、管理和监督等活动", .direct, "本条例", false⟩
theorem rule_24e5e4512db4_2 (e : Evidence) :
    review check_24e5e4512db4_2 e = expected check_24e5e4512db4_2 ↔ applies check_24e5e4512db4_2 e :=
  conclusion_iff check_24e5e4512db4_2 e
example : tests check_24e5e4512db4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第四十六条（节选）　农民购买、使用直接用于农业生产的生产资料，参照本条例执行。
参照执行与事项核对
-/
def check_1e40c6ff9d63_46 : Rule :=
  ⟨none, "农民购买、使用直接用于农业生产的生产资料", .byReference, "本条例执行", false⟩
theorem rule_1e40c6ff9d63_46 (e : Evidence) :
    review check_1e40c6ff9d63_46 e = expected check_1e40c6ff9d63_46 ↔ applies check_1e40c6ff9d63_46 e :=
  conclusion_iff check_1e40c6ff9d63_46 e
example : tests check_1e40c6ff9d63_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第七十五条（节选）　非住宅物业的相关活动参照本条例执行。
参照执行与事项核对
-/
def check_17b1f4937134_75 : Rule :=
  ⟨none, "非住宅物业的相关活动", .byReference, "本条例执行", false⟩
theorem rule_17b1f4937134_75 (e : Evidence) :
    review check_17b1f4937134_75 e = expected check_17b1f4937134_75 ↔ applies check_17b1f4937134_75 e :=
  conclusion_iff check_17b1f4937134_75 e
example : tests check_17b1f4937134_75 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第四十九条（节选）　油料、食用植物油的安全保障工作参照本条例执行。
参照执行与事项核对
-/
def check_1921ee1cca1e_49 : Rule :=
  ⟨none, "油料、食用植物油的安全保障工作", .byReference, "本条例执行", false⟩
theorem rule_1921ee1cca1e_49 (e : Evidence) :
    review check_1921ee1cca1e_49 e = expected check_1921ee1cca1e_49 ↔ applies check_1921ee1cca1e_49 e :=
  conclusion_iff check_1921ee1cca1e_49 e
example : tests check_1921ee1cca1e_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第四十七条（节选）　城镇民用建筑以外的其他民用建筑进行绿色建筑的新建或者改造，参照本条例执行。
参照执行与事项核对
-/
def check_604cbc00275b_47 : Rule :=
  ⟨none, "城镇民用建筑以外的其他民用建筑进行绿色建筑的新建或者改造", .byReference, "本条例执行", false⟩
theorem rule_604cbc00275b_47 (e : Evidence) :
    review check_604cbc00275b_47 e = expected check_604cbc00275b_47 ↔ applies check_604cbc00275b_47 e :=
  conclusion_iff check_604cbc00275b_47 e
example : tests check_604cbc00275b_47 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第三条（节选）　具有本省户籍的公民在本省行政区域外，或者不具有本省户籍的公民在本省行政区域内见义勇为的，参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_bc1593e02c5e_3 : Rule :=
  ⟨none, "具有本省户籍的公民在本省行政区域外，或者不具有本省户籍的公民在本省行政区域内见义勇为的", .byReference, "本条例的有关规定执行", true⟩
theorem rule_bc1593e02c5e_3 (e : Evidence) :
    review check_bc1593e02c5e_3 e = expected check_bc1593e02c5e_3 ↔ applies check_bc1593e02c5e_3 e :=
  conclusion_iff check_bc1593e02c5e_3 e
example : tests check_bc1593e02c5e_3 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

end LocalLaw.Supplement
