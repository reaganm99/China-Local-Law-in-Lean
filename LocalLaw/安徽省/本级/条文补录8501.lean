import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第九十二条（节选）　省人民代表大会及其常务委员会作出具有法规性质的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_f6f074ff7291_92 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会作出具有法规性质的决定", .direct, "本条例的有关规定", true⟩
theorem rule_f6f074ff7291_92 (e : Evidence) :
    review check_f6f074ff7291_92 e = expected check_f6f074ff7291_92 ↔ applies check_f6f074ff7291_92 e :=
  conclusion_iff check_f6f074ff7291_92 e
example : tests check_f6f074ff7291_92 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第十八条（节选）　对在本行政区域内设立的不属于省人民政府管理的国家机关进行专题询问，适用本办法。
直接适用与事项核对
-/
def check_02df75c25954_18 : Rule :=
  ⟨none, "对在本行政区域内设立的不属于省人民政府管理的国家机关进行专题询问", .direct, "本办法", false⟩
theorem rule_02df75c25954_18 (e : Evidence) :
    review check_02df75c25954_18 e = expected check_02df75c25954_18 ↔ applies check_02df75c25954_18 e :=
  conclusion_iff check_02df75c25954_18 e
example : tests check_02df75c25954_18 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第十九条（节选）　设区的市和县级人民代表大会常务委员会开展专题询问，参照本办法执行。
参照执行与事项核对
-/
def check_02df75c25954_19 : Rule :=
  ⟨none, "设区的市和县级人民代表大会常务委员会开展专题询问", .byReference, "本办法执行", false⟩
theorem rule_02df75c25954_19 (e : Evidence) :
    review check_02df75c25954_19 e = expected check_02df75c25954_19 ↔ applies check_02df75c25954_19 e :=
  conclusion_iff check_02df75c25954_19 e
example : tests check_02df75c25954_19 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第三十四条（节选）　设区的市和县（市、区）人民代表大会常务委员会任免本级国家机关工作人员，可以参照本办法执行。
可选参照与事项核对
-/
def check_71f958398023_34 : Rule :=
  ⟨none, "设区的市和县（市、区）人民代表大会常务委员会任免本级国家机关工作人员", .optional, "本办法执行", false⟩
theorem rule_71f958398023_34 (e : Evidence) :
    review check_71f958398023_34 e = expected check_71f958398023_34 ↔ applies check_71f958398023_34 e :=
  conclusion_iff check_71f958398023_34 e
example : tests check_71f958398023_34 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第二十条（节选）　设区的市和县（市、区）人大常委会对本级人民政府、人民法院、人民检察院工作人员的任前审查和任后监督，可以参照本规定执行。
可选参照与事项核对
-/
def check_696ac2433f5d_20 : Rule :=
  ⟨none, "设区的市和县（市、区）人大常委会对本级人民政府、人民法院、人民检察院工作人员的任前审查和任后监督", .optional, "本规定执行", false⟩
theorem rule_696ac2433f5d_20 (e : Evidence) :
    review check_696ac2433f5d_20 e = expected check_696ac2433f5d_20 ↔ applies check_696ac2433f5d_20 e :=
  conclusion_iff check_696ac2433f5d_20 e
example : tests check_696ac2433f5d_20 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第二十五条（节选）　常委会听取和审议在本行政区域内不属于省政府管理的国家机关的专项工作报告及满意度测评，适用本办法有关规定。
直接适用与事项核对
-/
def check_00c214b84e8b_25 : Rule :=
  ⟨none, "常委会听取和审议在本行政区域内不属于省政府管理的国家机关的专项工作报告及满意度测评", .direct, "本办法有关规定", true⟩
theorem rule_00c214b84e8b_25 (e : Evidence) :
    review check_00c214b84e8b_25 e = expected check_00c214b84e8b_25 ↔ applies check_00c214b84e8b_25 e :=
  conclusion_iff check_00c214b84e8b_25 e
example : tests check_00c214b84e8b_25 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第三条（节选）　本规定适用于省人大常委会讨论、决定本省行政区域内经济、政治、文化、社会、生态文明建设中带有根本性、全局性，关系改革发展稳定大局和群众切身利益、社会普遍关注的重大事项。
直接适用与事项核对
-/
def check_5e3c62c7c5ba_3 : Rule :=
  ⟨none, "省人大常委会讨论、决定本省行政区域内经济、政治、文化、社会、生态文明建设中带有根本性、全局性，关系改革发展稳定大局和群众切身利益、社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_5e3c62c7c5ba_3 (e : Evidence) :
    review check_5e3c62c7c5ba_3 e = expected check_5e3c62c7c5ba_3 ↔ applies check_5e3c62c7c5ba_3 e :=
  conclusion_iff check_5e3c62c7c5ba_3 e
example : tests check_5e3c62c7c5ba_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第二十二条（节选）　设区的市和县（市、区）人大常委会讨论、决定重大事项，可以参照本规定执行；
可选参照与事项核对
-/
def check_5e3c62c7c5ba_22 : Rule :=
  ⟨none, "设区的市和县（市、区）人大常委会讨论、决定重大事项", .optional, "本规定执行", false⟩
theorem rule_5e3c62c7c5ba_22 (e : Evidence) :
    review check_5e3c62c7c5ba_22 e = expected check_5e3c62c7c5ba_22 ↔ applies check_5e3c62c7c5ba_22 e :=
  conclusion_iff check_5e3c62c7c5ba_22 e
example : tests check_5e3c62c7c5ba_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第四十一条（节选）　法人之间、其他组织之间、法人与其他组织之间涉及民事权利义务的纠纷，申请人民调解委员会调解的，参照本条例执行。
参照执行与事项核对
-/
def check_d4b4f63cb8ab_41 : Rule :=
  ⟨none, "法人之间、其他组织之间、法人与其他组织之间涉及民事权利义务的纠纷，申请人民调解委员会调解的", .byReference, "本条例执行", false⟩
theorem rule_d4b4f63cb8ab_41 (e : Evidence) :
    review check_d4b4f63cb8ab_41 e = expected check_d4b4f63cb8ab_41 ↔ applies check_d4b4f63cb8ab_41 e :=
  conclusion_iff check_d4b4f63cb8ab_41 e
example : tests check_d4b4f63cb8ab_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第二条（节选）　本条例适用于在本省行政区域内依法从事生产经营活动的各类企业。
直接适用与事项核对
-/
def check_7a3bfb0c86f2_2 : Rule :=
  ⟨some "在本省行政区域内", "依法从事生产经营活动的各类企业", .direct, "本条例", false⟩
theorem rule_7a3bfb0c86f2_2 (e : Evidence) :
    review check_7a3bfb0c86f2_2 e = expected check_7a3bfb0c86f2_2 ↔ applies check_7a3bfb0c86f2_2 e :=
  conclusion_iff check_7a3bfb0c86f2_2 e
example : tests check_7a3bfb0c86f2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第十八条（节选）　国家机关其他职能部门受理举报，对举报人的保护，适用本条例。
直接适用与事项核对
-/
def check_16e73e429b23_18 : Rule :=
  ⟨none, "国家机关其他职能部门受理举报，对举报人的保护", .direct, "本条例", false⟩
theorem rule_16e73e429b23_18 (e : Evidence) :
    review check_16e73e429b23_18 e = expected check_16e73e429b23_18 ↔ applies check_16e73e429b23_18 e :=
  conclusion_iff check_16e73e429b23_18 e
example : tests check_16e73e429b23_18 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第二条（节选）　本条例适用于台湾同胞在本省的投资活动。
直接适用与事项核对
-/
def check_e4eaec802e44_2 : Rule :=
  ⟨none, "台湾同胞在本省的投资活动", .direct, "本条例", false⟩
theorem rule_e4eaec802e44_2 (e : Evidence) :
    review check_e4eaec802e44_2 e = expected check_e4eaec802e44_2 ↔ applies check_e4eaec802e44_2 e :=
  conclusion_iff check_e4eaec802e44_2 e
example : tests check_e4eaec802e44_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第二条（节选）　本条例适用于凌家滩遗址范围内的文物保护、考古发掘、研究展示、开发利用、生产生活、参观游览等活动。
直接适用与事项核对
-/
def check_a3468dc7078a_2 : Rule :=
  ⟨none, "凌家滩遗址范围内的文物保护、考古发掘、研究展示、开发利用、生产生活、参观游览等活动", .direct, "本条例", false⟩
theorem rule_a3468dc7078a_2 (e : Evidence) :
    review check_a3468dc7078a_2 e = expected check_a3468dc7078a_2 ↔ applies check_a3468dc7078a_2 e :=
  conclusion_iff check_a3468dc7078a_2 e
example : tests check_a3468dc7078a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第二十二条（节选）　港澳同胞、外籍华人及其社团、投资企业在本省行政区域内的捐赠，参照本条例执行。
参照执行与事项核对
-/
def check_0cd88a91fe5b_22 : Rule :=
  ⟨none, "港澳同胞、外籍华人及其社团、投资企业在本省行政区域内的捐赠", .byReference, "本条例执行", false⟩
theorem rule_0cd88a91fe5b_22 (e : Evidence) :
    review check_0cd88a91fe5b_22 e = expected check_0cd88a91fe5b_22 ↔ applies check_0cd88a91fe5b_22 e :=
  conclusion_iff check_0cd88a91fe5b_22 e
example : tests check_0cd88a91fe5b_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第五十二条（节选）　在诉讼活动之外，司法鉴定机构和司法鉴定人依法开展相关鉴定业务的，参照本条例执行。
参照执行与事项核对
-/
def check_f750bbe7913a_52 : Rule :=
  ⟨none, "在诉讼活动之外，司法鉴定机构和司法鉴定人依法开展相关鉴定业务的", .byReference, "本条例执行", false⟩
theorem rule_f750bbe7913a_52 (e : Evidence) :
    review check_f750bbe7913a_52 e = expected check_f750bbe7913a_52 ↔ applies check_f750bbe7913a_52 e :=
  conclusion_iff check_f750bbe7913a_52 e
example : tests check_f750bbe7913a_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第二十四条（节选）　需要且有条件编纂部门志和乡（镇）志的，参照本条例的相关规定执行。
参照执行与事项核对
-/
def check_bb83bd2a6dde_24 : Rule :=
  ⟨none, "需要且有条件编纂部门志和乡（镇）志的", .byReference, "本条例的相关规定执行", true⟩
theorem rule_bb83bd2a6dde_24 (e : Evidence) :
    review check_bb83bd2a6dde_24 e = expected check_bb83bd2a6dde_24 ↔ applies check_bb83bd2a6dde_24 e :=
  conclusion_iff check_bb83bd2a6dde_24 e
example : tests check_bb83bd2a6dde_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第六十一条（节选）　投资公司、开展信用互助的农民专业合作社、社会众筹机构、地方各类交易场所的风险防范和处置，参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_1397b993d278_61 : Rule :=
  ⟨none, "投资公司、开展信用互助的农民专业合作社、社会众筹机构、地方各类交易场所的风险防范和处置", .byReference, "本条例的有关规定执行", true⟩
theorem rule_1397b993d278_61 (e : Evidence) :
    review check_1397b993d278_61 e = expected check_1397b993d278_61 ↔ applies check_1397b993d278_61 e :=
  conclusion_iff check_1397b993d278_61 e
example : tests check_1397b993d278_61 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第二条（节选）　本条例适用于本省市的城区和县人民政府所在地的镇的城区的市容和环境卫生管理。
直接适用与事项核对
-/
def check_1c86b9f9bc44_2 : Rule :=
  ⟨none, "本省市的城区和县人民政府所在地的镇的城区的市容和环境卫生管理", .direct, "本条例", false⟩
theorem rule_1c86b9f9bc44_2 (e : Evidence) :
    review check_1c86b9f9bc44_2 e = expected check_1c86b9f9bc44_2 ↔ applies check_1c86b9f9bc44_2 e :=
  conclusion_iff check_1c86b9f9bc44_2 e
example : tests check_1c86b9f9bc44_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第五十条（节选）　县级人民政府所在地之外的建制镇的城区、未设镇建制的城市型居民区的容貌和环境卫生管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_1c86b9f9bc44_50 : Rule :=
  ⟨none, "县级人民政府所在地之外的建制镇的城区、未设镇建制的城市型居民区的容貌和环境卫生管理", .optional, "本条例执行", false⟩
theorem rule_1c86b9f9bc44_50 (e : Evidence) :
    review check_1c86b9f9bc44_50 e = expected check_1c86b9f9bc44_50 ↔ applies check_1c86b9f9bc44_50 e :=
  conclusion_iff check_1c86b9f9bc44_50 e
example : tests check_1c86b9f9bc44_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第五十六条（节选）　农村的燃气管理参照本条例的规定执行。
参照执行与事项核对
-/
def check_5a97323663a8_56 : Rule :=
  ⟨none, "农村的燃气管理", .byReference, "本条例的规定执行", false⟩
theorem rule_5a97323663a8_56 (e : Evidence) :
    review check_5a97323663a8_56 e = expected check_5a97323663a8_56 ↔ applies check_5a97323663a8_56 e :=
  conclusion_iff check_5a97323663a8_56 e
example : tests check_5a97323663a8_56 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第二条（节选）　本条例适用于我省行政区域内基本农田的划定、保护、建设和管理。
直接适用与事项核对
-/
def check_65c0a827f5db_2 : Rule :=
  ⟨none, "我省行政区域内基本农田的划定、保护、建设和管理", .direct, "本条例", false⟩
theorem rule_65c0a827f5db_2 (e : Evidence) :
    review check_65c0a827f5db_2 e = expected check_65c0a827f5db_2 ↔ applies check_65c0a827f5db_2 e :=
  conclusion_iff check_65c0a827f5db_2 e
example : tests check_65c0a827f5db_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第四十三条（节选）　国有农场、牧场、林场、渔场等企业中实行承包租赁经营、从事农业生产经营或者服务的职工，兴办农民专业合作社适用本办法。
直接适用与事项核对
-/
def check_df2309c455d7_43 : Rule :=
  ⟨none, "国有农场、牧场、林场、渔场等企业中实行承包租赁经营、从事农业生产经营或者服务的职工，兴办农民专业合作社", .direct, "本办法", false⟩
theorem rule_df2309c455d7_43 (e : Evidence) :
    review check_df2309c455d7_43 e = expected check_df2309c455d7_43 ↔ applies check_df2309c455d7_43 e :=
  conclusion_iff check_df2309c455d7_43 e
example : tests check_df2309c455d7_43 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第二条（节选）　本办法适用于本省行政区域固体废物污染环境的防治。
直接适用与事项核对
-/
def check_0f9032ecef29_2 : Rule :=
  ⟨none, "本省行政区域固体废物污染环境的防治", .direct, "本办法", false⟩
theorem rule_0f9032ecef29_2 (e : Evidence) :
    review check_0f9032ecef29_2 e = expected check_0f9032ecef29_2 ↔ applies check_0f9032ecef29_2 e :=
  conclusion_iff check_0f9032ecef29_2 e
example : tests check_0f9032ecef29_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第二十六条（节选）　本办法适用于乡、镇人民政府所在地设立的居民委员会。
直接适用与事项核对
-/
def check_207c37535c43_26 : Rule :=
  ⟨none, "乡、镇人民政府所在地设立的居民委员会", .direct, "本办法", false⟩
theorem rule_207c37535c43_26 (e : Evidence) :
    review check_207c37535c43_26 e = expected check_207c37535c43_26 ↔ applies check_207c37535c43_26 e :=
  conclusion_iff check_207c37535c43_26 e
example : tests check_207c37535c43_26 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第三十二条（节选）　在本省定居的港澳同胞及港澳同胞、外籍华人在本省的眷属的权益保护，参照本办法执行。
参照执行与事项核对
-/
def check_e5efa481b26e_32 : Rule :=
  ⟨none, "在本省定居的港澳同胞及港澳同胞、外籍华人在本省的眷属的权益保护", .byReference, "本办法执行", false⟩
theorem rule_e5efa481b26e_32 (e : Evidence) :
    review check_e5efa481b26e_32 e = expected check_e5efa481b26e_32 ↔ applies check_e5efa481b26e_32 e :=
  conclusion_iff check_e5efa481b26e_32 e
example : tests check_e5efa481b26e_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第二条（节选）　本办法适用于自然人、法人和其他组织在本省行政区域内开展慈善活动以及与慈善有关的活动。
直接适用与事项核对
-/
def check_60c3ae8f77e9_2 : Rule :=
  ⟨none, "自然人、法人和其他组织在本省行政区域内开展慈善活动以及与慈善有关的活动", .direct, "本办法", false⟩
theorem rule_60c3ae8f77e9_2 (e : Evidence) :
    review check_60c3ae8f77e9_2 e = expected check_60c3ae8f77e9_2 ↔ applies check_60c3ae8f77e9_2 e :=
  conclusion_iff check_60c3ae8f77e9_2 e
example : tests check_60c3ae8f77e9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第二条（节选）　学校和其他教育机构中从事教育教学辅助工作的人员，以及校办企业中具有教师职务的人员，可参照本办法执行。
可选参照与事项核对
-/
def check_1c27c6e89571_2 : Rule :=
  ⟨none, "学校和其他教育机构中从事教育教学辅助工作的人员，以及校办企业中具有教师职务的人员", .optional, "本办法执行", false⟩
theorem rule_1c27c6e89571_2 (e : Evidence) :
    review check_1c27c6e89571_2 e = expected check_1c27c6e89571_2 ↔ applies check_1c27c6e89571_2 e :=
  conclusion_iff check_1c27c6e89571_2 e
example : tests check_1c27c6e89571_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第二条（节选）　本办法适用于在本省行政区域内开发、利用、节约、保护、管理水资源，防治水害的活动。
直接适用与事项核对
-/
def check_d947b7882b46_2 : Rule :=
  ⟨some "在本省行政区域内", "开发、利用、节约、保护、管理水资源，防治水害的活动", .direct, "本办法", false⟩
theorem rule_d947b7882b46_2 (e : Evidence) :
    review check_d947b7882b46_2 e = expected check_d947b7882b46_2 ↔ applies check_d947b7882b46_2 e :=
  conclusion_iff check_d947b7882b46_2 e
example : tests check_d947b7882b46_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第二条（节选）　本办法适用于在本省行政区域内从事养殖和捕捞水生动物、水生植物等渔业生产活动。
直接适用与事项核对
-/
def check_8d566647e2ed_2 : Rule :=
  ⟨some "在本省行政区域内", "从事养殖和捕捞水生动物、水生植物等渔业生产活动", .direct, "本办法", false⟩
theorem rule_8d566647e2ed_2 (e : Evidence) :
    review check_8d566647e2ed_2 e = expected check_8d566647e2ed_2 ↔ applies check_8d566647e2ed_2 e :=
  conclusion_iff check_8d566647e2ed_2 e
example : tests check_8d566647e2ed_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第三十三条（节选）　工业企业以外的其他企业技术进步，参照本条例执行。
参照执行与事项核对
-/
def check_0eb8de38e23c_33 : Rule :=
  ⟨none, "工业企业以外的其他企业技术进步", .byReference, "本条例执行", false⟩
theorem rule_0eb8de38e23c_33 (e : Evidence) :
    review check_0eb8de38e23c_33 e = expected check_0eb8de38e23c_33 ↔ applies check_0eb8de38e23c_33 e :=
  conclusion_iff check_0eb8de38e23c_33 e
example : tests check_0eb8de38e23c_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第四十二条（节选）　醇醚等非石油燃料汽车的发展，参照本条例的规定执行。
参照执行与事项核对
-/
def check_935fed87757d_42 : Rule :=
  ⟨none, "醇醚等非石油燃料汽车的发展", .byReference, "本条例的规定执行", false⟩
theorem rule_935fed87757d_42 (e : Evidence) :
    review check_935fed87757d_42 e = expected check_935fed87757d_42 ↔ applies check_935fed87757d_42 e :=
  conclusion_iff check_935fed87757d_42 e
example : tests check_935fed87757d_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第二条（节选）　本条例适用于在本省通航水域从事航行、停泊、作业以及其他与水上交通安全有关的活动。
直接适用与事项核对
-/
def check_43af8a84b3e8_2 : Rule :=
  ⟨none, "在本省通航水域从事航行、停泊、作业以及其他与水上交通安全有关的活动", .direct, "本条例", false⟩
theorem rule_43af8a84b3e8_2 (e : Evidence) :
    review check_43af8a84b3e8_2 e = expected check_43af8a84b3e8_2 ↔ applies check_43af8a84b3e8_2 e :=
  conclusion_iff check_43af8a84b3e8_2 e
example : tests check_43af8a84b3e8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第二条（节选）　本条例适用于本省辖区内淮河流域的河流、湖泊、运河、渠道、水库等地表水体和地下水体的污染防治。
直接适用与事项核对
-/
def check_4cf22a455649_2 : Rule :=
  ⟨some "本省辖区内", "淮河流域的河流、湖泊、运河、渠道、水库等地表水体和地下水体的污染防治", .direct, "本条例", false⟩
theorem rule_4cf22a455649_2 (e : Evidence) :
    review check_4cf22a455649_2 e = expected check_4cf22a455649_2 ↔ applies check_4cf22a455649_2 e :=
  conclusion_iff check_4cf22a455649_2 e
example : tests check_4cf22a455649_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第三十二条（节选）　擅自改建、扩建或者擅自改变使用性质用作经营的非自建房屋安全管理，自建房屋的附属物、涉及自建房屋构筑物的安全管理，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_79468768a60d_32 : Rule :=
  ⟨none, "擅自改建、扩建或者擅自改变使用性质用作经营的非自建房屋安全管理，自建房屋的附属物、涉及自建房屋构筑物的安全管理", .byReference, "本条例有关规定执行", true⟩
theorem rule_79468768a60d_32 (e : Evidence) :
    review check_79468768a60d_32 e = expected check_79468768a60d_32 ↔ applies check_79468768a60d_32 e :=
  conclusion_iff check_79468768a60d_32 e
example : tests check_79468768a60d_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第二条（节选）　本条例适用于在本省行政区域内从事道路运输经营和道路运输相关业务的活动。
直接适用与事项核对
-/
def check_36842c2a0965_2 : Rule :=
  ⟨some "在本省行政区域内", "从事道路运输经营和道路运输相关业务的活动", .direct, "本条例", false⟩
theorem rule_36842c2a0965_2 (e : Evidence) :
    review check_36842c2a0965_2 e = expected check_36842c2a0965_2 ↔ applies check_36842c2a0965_2 e :=
  conclusion_iff check_36842c2a0965_2 e
example : tests check_36842c2a0965_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第五十九条（节选）　专用铁路、铁路专用线的安全管理，参照本条例的规定执行。
参照执行与事项核对
-/
def check_312269b9ddcc_59 : Rule :=
  ⟨none, "专用铁路、铁路专用线的安全管理", .byReference, "本条例的规定执行", false⟩
theorem rule_312269b9ddcc_59 (e : Evidence) :
    review check_312269b9ddcc_59 e = expected check_312269b9ddcc_59 ↔ applies check_312269b9ddcc_59 e :=
  conclusion_iff check_312269b9ddcc_59 e
example : tests check_312269b9ddcc_59 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第二条（节选）　本条例适用于本省长江水域航行、停泊的船舶及其相关作业活动的污染防治。
直接适用与事项核对
-/
def check_a0207cd7bf41_2 : Rule :=
  ⟨none, "本省长江水域航行、停泊的船舶及其相关作业活动的污染防治", .direct, "本条例", false⟩
theorem rule_a0207cd7bf41_2 (e : Evidence) :
    review check_a0207cd7bf41_2 e = expected check_a0207cd7bf41_2 ↔ applies check_a0207cd7bf41_2 e :=
  conclusion_iff check_a0207cd7bf41_2 e
example : tests check_a0207cd7bf41_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第五十一条（节选）　事业单位与其职工一方就劳动关系有关事项进行集体协商，订立、履行、变更、解除和终止集体合同的，参照本条例执行。
参照执行与事项核对
-/
def check_cd8f31594cfb_51 : Rule :=
  ⟨none, "事业单位与其职工一方就劳动关系有关事项进行集体协商，订立、履行、变更、解除和终止集体合同的", .byReference, "本条例执行", false⟩
theorem rule_cd8f31594cfb_51 (e : Evidence) :
    review check_cd8f31594cfb_51 e = expected check_cd8f31594cfb_51 ↔ applies check_cd8f31594cfb_51 e :=
  conclusion_iff check_cd8f31594cfb_51 e
example : tests check_cd8f31594cfb_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第二条（节选）　本条例适用于本省行政区域内非煤矿山建设、生产、环境保护、安全生产和监督管理活动。
直接适用与事项核对
-/
def check_9a6a6185dab3_2 : Rule :=
  ⟨some "本省行政区域内", "非煤矿山建设、生产、环境保护、安全生产和监督管理活动", .direct, "本条例", false⟩
theorem rule_9a6a6185dab3_2 (e : Evidence) :
    review check_9a6a6185dab3_2 e = expected check_9a6a6185dab3_2 ↔ applies check_9a6a6185dab3_2 e :=
  conclusion_iff check_9a6a6185dab3_2 e
example : tests check_9a6a6185dab3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第二条（节选）　本条例适用于本省非税收入的设立、征缴、预算、票据和监督管理等活动。
直接适用与事项核对
-/
def check_375558b297a5_2 : Rule :=
  ⟨none, "本省非税收入的设立、征缴、预算、票据和监督管理等活动", .direct, "本条例", false⟩
theorem rule_375558b297a5_2 (e : Evidence) :
    review check_375558b297a5_2 e = expected check_375558b297a5_2 ↔ applies check_375558b297a5_2 e :=
  conclusion_iff check_375558b297a5_2 e
example : tests check_375558b297a5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
