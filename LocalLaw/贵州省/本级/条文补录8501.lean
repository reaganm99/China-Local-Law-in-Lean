import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第二条（节选）　本省行政区域内全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动，适用本条例。
直接适用与事项核对
-/
def check_3d4c7a530326_2 : Rule :=
  ⟨some "本省行政区域内", "全面实施乡村振兴战略，开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动", .direct, "本条例", false⟩
theorem rule_3d4c7a530326_2 (e : Evidence) :
    review check_3d4c7a530326_2 e = expected check_3d4c7a530326_2 ↔ applies check_3d4c7a530326_2 e :=
  conclusion_iff check_3d4c7a530326_2 e
example : tests check_3d4c7a530326_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第二条（节选）　省人大常委会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中带有根本性、全局性、长远性的重大事项，以及关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项，适用本规定。
直接适用与事项核对
-/
def check_a4ac14d3c07d_2 : Rule :=
  ⟨none, "省人大常委会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中带有根本性、全局性、长远性的重大事项，以及关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_a4ac14d3c07d_2 (e : Evidence) :
    review check_a4ac14d3c07d_2 e = expected check_a4ac14d3c07d_2 ↔ applies check_a4ac14d3c07d_2 e :=
  conclusion_iff check_a4ac14d3c07d_2 e
example : tests check_a4ac14d3c07d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第十九条（节选）　市、州人民代表大会常务委员会和县级人民代表大会常务委员会讨论、决定本行政区域内的重大事项，可以参照本规定执行。
可选参照与事项核对
-/
def check_a4ac14d3c07d_19 : Rule :=
  ⟨none, "市、州人民代表大会常务委员会和县级人民代表大会常务委员会讨论、决定本行政区域内的重大事项", .optional, "本规定执行", false⟩
theorem rule_a4ac14d3c07d_19 (e : Evidence) :
    review check_a4ac14d3c07d_19 e = expected check_a4ac14d3c07d_19 ↔ applies check_a4ac14d3c07d_19 e :=
  conclusion_iff check_a4ac14d3c07d_19 e
example : tests check_a4ac14d3c07d_19 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第三十六条（节选）　事业单位和民办非企业单位实行民主管理，参照本条例执行。
参照执行与事项核对
-/
def check_4217b32fbe9f_36 : Rule :=
  ⟨none, "事业单位和民办非企业单位实行民主管理", .byReference, "本条例执行", false⟩
theorem rule_4217b32fbe9f_36 (e : Evidence) :
    review check_4217b32fbe9f_36 e = expected check_4217b32fbe9f_36 ↔ applies check_4217b32fbe9f_36 e :=
  conclusion_iff check_4217b32fbe9f_36 e
example : tests check_4217b32fbe9f_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第三十二条（节选）　实行企业化管理的事业单位签订集体合同，可以参照本条例执行。
可选参照与事项核对
-/
def check_6b718a41a3f5_32 : Rule :=
  ⟨none, "实行企业化管理的事业单位签订集体合同", .optional, "本条例执行", false⟩
theorem rule_6b718a41a3f5_32 (e : Evidence) :
    review check_6b718a41a3f5_32 e = expected check_6b718a41a3f5_32 ↔ applies check_6b718a41a3f5_32 e :=
  conclusion_iff check_6b718a41a3f5_32 e
example : tests check_6b718a41a3f5_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第五十条（节选）　审判、检察、司法行政机关辅警的招聘、使用、管理、监督和保障等工作，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_0eed7c43ff5b_50 : Rule :=
  ⟨none, "审判、检察、司法行政机关辅警的招聘、使用、管理、监督和保障等工作", .byReference, "本条例有关规定执行", true⟩
theorem rule_0eed7c43ff5b_50 (e : Evidence) :
    review check_0eed7c43ff5b_50 e = expected check_0eed7c43ff5b_50 ↔ applies check_0eed7c43ff5b_50 e :=
  conclusion_iff check_0eed7c43ff5b_50 e
example : tests check_0eed7c43ff5b_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第二条（节选）　捐赠人在本省行政区域内捐赠财产，用于教育、科学、文化、卫生、体育、扶贫济困、救助灾害、生态环境保护、公共设施建设等公益事业的，适用本条例。
直接适用与事项核对
-/
def check_003ff34e21d9_2 : Rule :=
  ⟨none, "捐赠人在本省行政区域内捐赠财产，用于教育、科学、文化、卫生、体育、扶贫济困、救助灾害、生态环境保护、公共设施建设等公益事业的", .direct, "本条例", false⟩
theorem rule_003ff34e21d9_2 (e : Evidence) :
    review check_003ff34e21d9_2 e = expected check_003ff34e21d9_2 ↔ applies check_003ff34e21d9_2 e :=
  conclusion_iff check_003ff34e21d9_2 e
example : tests check_003ff34e21d9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第二十四条（节选）　港澳同胞、外籍华人及其社会团体、投资企业在本省行政区域内捐赠公益事业，参照本条例执行。
参照执行与事项核对
-/
def check_003ff34e21d9_24 : Rule :=
  ⟨none, "港澳同胞、外籍华人及其社会团体、投资企业在本省行政区域内捐赠公益事业", .byReference, "本条例执行", false⟩
theorem rule_003ff34e21d9_24 (e : Evidence) :
    review check_003ff34e21d9_24 e = expected check_003ff34e21d9_24 ↔ applies check_003ff34e21d9_24 e :=
  conclusion_iff check_003ff34e21d9_24 e
example : tests check_003ff34e21d9_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第五十六条（节选）　在诉讼活动之外，司法鉴定人和司法鉴定机构依法开展鉴定活动的，参照本条例相关规定执行。
参照执行与事项核对
-/
def check_7c4598d5db53_56 : Rule :=
  ⟨none, "在诉讼活动之外，司法鉴定人和司法鉴定机构依法开展鉴定活动的", .byReference, "本条例相关规定执行", true⟩
theorem rule_7c4598d5db53_56 (e : Evidence) :
    review check_7c4598d5db53_56 e = expected check_7c4598d5db53_56 ↔ applies check_7c4598d5db53_56 e :=
  conclusion_iff check_7c4598d5db53_56 e
example : tests check_7c4598d5db53_56 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第二条（节选）　婚姻、收养、监护等有关身份关系的合同以及劳动合同的相关活动，不适用本条例。
排除适用与事项核对
-/
def check_a9fce0a19e17_2 : Rule :=
  ⟨none, "婚姻、收养、监护等有关身份关系的合同以及劳动合同的相关活动", .exclude, "本条例", false⟩
theorem rule_a9fce0a19e17_2 (e : Evidence) :
    review check_a9fce0a19e17_2 e = expected check_a9fce0a19e17_2 ↔ applies check_a9fce0a19e17_2 e :=
  conclusion_iff check_a9fce0a19e17_2 e
example : tests check_a9fce0a19e17_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第二十二条（节选）　财政性资金以外的其他资金投资土地整治项目用于自行占补的，其土地整治项目的申报、审批、验收、新增耕地合格证的核发和备案等参照本条例相关规定执行。
参照执行与事项核对
-/
def check_02ae5f3ccc9d_22 : Rule :=
  ⟨none, "财政性资金以外的其他资金投资土地整治项目用于自行占补的，其土地整治项目的申报、审批、验收、新增耕地合格证的核发和备案等", .byReference, "本条例相关规定执行", true⟩
theorem rule_02ae5f3ccc9d_22 (e : Evidence) :
    review check_02ae5f3ccc9d_22 e = expected check_02ae5f3ccc9d_22 ↔ applies check_02ae5f3ccc9d_22 e :=
  conclusion_iff check_02ae5f3ccc9d_22 e
example : tests check_02ae5f3ccc9d_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第三十条（节选）　乡镇志、街道志、村（社区）志及地方史的组织编纂、管理、开发利用工作，参照本条例执行。
参照执行与事项核对
-/
def check_351b49f9a7e9_30 : Rule :=
  ⟨none, "乡镇志、街道志、村（社区）志及地方史的组织编纂、管理、开发利用工作", .byReference, "本条例执行", false⟩
theorem rule_351b49f9a7e9_30 (e : Evidence) :
    review check_351b49f9a7e9_30 e = expected check_351b49f9a7e9_30 ↔ applies check_351b49f9a7e9_30 e :=
  conclusion_iff check_351b49f9a7e9_30 e
example : tests check_351b49f9a7e9_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第六十一条（节选）　省人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_3f94a88eb82f_61 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_3f94a88eb82f_61 (e : Evidence) :
    review check_3f94a88eb82f_61 e = expected check_3f94a88eb82f_61 ↔ applies check_3f94a88eb82f_61 e :=
  conclusion_iff check_3f94a88eb82f_61 e
example : tests check_3f94a88eb82f_61 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第五十六条（节选）　未设镇建制的工矿区的居民点，参照本条例执行。
参照执行与事项核对
-/
def check_92bb440979f4_56 : Rule :=
  ⟨none, "未设镇建制的工矿区的居民点", .byReference, "本条例执行", false⟩
theorem rule_92bb440979f4_56 (e : Evidence) :
    review check_92bb440979f4_56 e = expected check_92bb440979f4_56 ↔ applies check_92bb440979f4_56 e :=
  conclusion_iff check_92bb440979f4_56 e
example : tests check_92bb440979f4_56 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第四十条（节选）　县、自治县、乡、民族乡、镇以及开发区等设立居民委员会的，适用本办法有关规定。
直接适用与事项核对
-/
def check_4b702b7d787b_40 : Rule :=
  ⟨none, "县、自治县、乡、民族乡、镇以及开发区等设立居民委员会的", .direct, "本办法有关规定", true⟩
theorem rule_4b702b7d787b_40 (e : Evidence) :
    review check_4b702b7d787b_40 e = expected check_4b702b7d787b_40 ↔ applies check_4b702b7d787b_40 e :=
  conclusion_iff check_4b702b7d787b_40 e
example : tests check_4b702b7d787b_40 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第六十五条（节选）　在城镇规划区外的国有土地范围内取得房地产开发用地的土地使用权，从事房地产开发经营活动以及实施房地产监督管理，参照本条例执行。
参照执行与事项核对
-/
def check_ccc6e08697fc_65 : Rule :=
  ⟨none, "在城镇规划区外的国有土地范围内取得房地产开发用地的土地使用权，从事房地产开发经营活动以及实施房地产监督管理", .byReference, "本条例执行", false⟩
theorem rule_ccc6e08697fc_65 (e : Evidence) :
    review check_ccc6e08697fc_65 e = expected check_ccc6e08697fc_65 ↔ applies check_ccc6e08697fc_65 e :=
  conclusion_iff check_ccc6e08697fc_65 e
example : tests check_ccc6e08697fc_65 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第二条（节选）　本省行政区域内城镇燃气规划建设、经营与服务、使用、安全管理等活动，适用本条例。
直接适用与事项核对
-/
def check_fd9490a6d090_2 : Rule :=
  ⟨some "本省行政区域内", "城镇燃气规划建设、经营与服务、使用、安全管理等活动", .direct, "本条例", false⟩
theorem rule_fd9490a6d090_2 (e : Evidence) :
    review check_fd9490a6d090_2 e = expected check_fd9490a6d090_2 ↔ applies check_fd9490a6d090_2 e :=
  conclusion_iff check_fd9490a6d090_2 e
example : tests check_fd9490a6d090_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第二条（节选）　本条例适用于安顺市行政区域内屯堡文化遗产的保护和管理。
直接适用与事项核对
-/
def check_f0a9db752601_2 : Rule :=
  ⟨none, "安顺市行政区域内屯堡文化遗产的保护和管理", .direct, "本条例", false⟩
theorem rule_f0a9db752601_2 (e : Evidence) :
    review check_f0a9db752601_2 e = expected check_f0a9db752601_2 ↔ applies check_f0a9db752601_2 e :=
  conclusion_iff check_f0a9db752601_2 e
example : tests check_f0a9db752601_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第二十七条（节选）　县、自治县、乡、民族乡、镇以及开发区等设立居民委员会的，适用本办法有关规定。
直接适用与事项核对
-/
def check_39e9a4982da2_27 : Rule :=
  ⟨none, "县、自治县、乡、民族乡、镇以及开发区等设立居民委员会的", .direct, "本办法有关规定", true⟩
theorem rule_39e9a4982da2_27 (e : Evidence) :
    review check_39e9a4982da2_27 e = expected check_39e9a4982da2_27 ↔ applies check_39e9a4982da2_27 e :=
  conclusion_iff check_39e9a4982da2_27 e
example : tests check_39e9a4982da2_27 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第二十七条（节选）　香港、澳门特别行政区居民居住在本省的眷属以及外籍华人居住在本省的眷属，可以参照本办法执行。
可选参照与事项核对
-/
def check_a0ab15c35129_27 : Rule :=
  ⟨none, "香港、澳门特别行政区居民居住在本省的眷属以及外籍华人居住在本省的眷属", .optional, "本办法执行", false⟩
theorem rule_a0ab15c35129_27 (e : Evidence) :
    review check_a0ab15c35129_27 e = expected check_a0ab15c35129_27 ↔ applies check_a0ab15c35129_27 e :=
  conclusion_iff check_a0ab15c35129_27 e
example : tests check_a0ab15c35129_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第三十条（节选）　不设区的市、市辖区、街道以及开发区等设立村民委员会的，适用本办法有关规定。
直接适用与事项核对
-/
def check_9c33de8baf07_30 : Rule :=
  ⟨none, "不设区的市、市辖区、街道以及开发区等设立村民委员会的", .direct, "本办法有关规定", true⟩
theorem rule_9c33de8baf07_30 (e : Evidence) :
    review check_9c33de8baf07_30 e = expected check_9c33de8baf07_30 ↔ applies check_9c33de8baf07_30 e :=
  conclusion_iff check_9c33de8baf07_30 e
example : tests check_9c33de8baf07_30 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第二十九条（节选）　电子烟等新型烟草制品参照本办法执行。
参照执行与事项核对
-/
def check_ed63417f03ac_29 : Rule :=
  ⟨none, "电子烟等新型烟草制品", .byReference, "本办法执行", false⟩
theorem rule_ed63417f03ac_29 (e : Evidence) :
    review check_ed63417f03ac_29 e = expected check_ed63417f03ac_29 ↔ applies check_ed63417f03ac_29 e :=
  conclusion_iff check_ed63417f03ac_29 e
example : tests check_ed63417f03ac_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第二条（节选）　文娱体育活动、正常的宗教活动及传统的民间习俗活动，不适用本办法。
排除适用与事项核对
-/
def check_e270f298d61e_2 : Rule :=
  ⟨none, "文娱体育活动、正常的宗教活动及传统的民间习俗活动", .exclude, "本办法", false⟩
theorem rule_e270f298d61e_2 (e : Evidence) :
    review check_e270f298d61e_2 e = expected check_e270f298d61e_2 ↔ applies check_e270f298d61e_2 e :=
  conclusion_iff check_e270f298d61e_2 e
example : tests check_e270f298d61e_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第三十九条（节选）　未作规定或者约定的，适用本条例。
直接适用与事项核对
-/
def check_68dfe638cb55_39 : Rule :=
  ⟨none, "未作规定或者约定的", .direct, "本条例", false⟩
theorem rule_68dfe638cb55_39 (e : Evidence) :
    review check_68dfe638cb55_39 e = expected check_68dfe638cb55_39 ↔ applies check_68dfe638cb55_39 e :=
  conclusion_iff check_68dfe638cb55_39 e
example : tests check_68dfe638cb55_39 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第二条（节选）　自然人、法人和非法人组织在本省行政区域内开展慈善活动以及与慈善有关的活动，适用本条例。
直接适用与事项核对
-/
def check_d6c709412b76_2 : Rule :=
  ⟨none, "自然人、法人和非法人组织在本省行政区域内开展慈善活动以及与慈善有关的活动", .direct, "本条例", false⟩
theorem rule_d6c709412b76_2 (e : Evidence) :
    review check_d6c709412b76_2 e = expected check_d6c709412b76_2 ↔ applies check_d6c709412b76_2 e :=
  conclusion_iff check_d6c709412b76_2 e
example : tests check_d6c709412b76_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第四十条（节选）　不设区的市、市辖区、街道以及开发区等设立村民委员会的，适用本办法有关规定。
直接适用与事项核对
-/
def check_62ffca8ef43f_40 : Rule :=
  ⟨none, "不设区的市、市辖区、街道以及开发区等设立村民委员会的", .direct, "本办法有关规定", true⟩
theorem rule_62ffca8ef43f_40 (e : Evidence) :
    review check_62ffca8ef43f_40 e = expected check_62ffca8ef43f_40 ↔ applies check_62ffca8ef43f_40 e :=
  conclusion_iff check_62ffca8ef43f_40 e
example : tests check_62ffca8ef43f_40 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第三条（节选）　依法征收、征用林地使林地所有权或者使用权发生转移的，不适用本条例。
排除适用与事项核对
-/
def check_99079c04de67_3 : Rule :=
  ⟨none, "依法征收、征用林地使林地所有权或者使用权发生转移的", .exclude, "本条例", false⟩
theorem rule_99079c04de67_3 (e : Evidence) :
    review check_99079c04de67_3 e = expected check_99079c04de67_3 ↔ applies check_99079c04de67_3 e :=
  conclusion_iff check_99079c04de67_3 e
example : tests check_99079c04de67_3 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第二条（节选）　本省行政区域内军民合用机场民用部分的规划、建设、运营管理参照本条例执行。
参照执行与事项核对
-/
def check_c16980c9bd82_2 : Rule :=
  ⟨some "本省行政区域内", "军民合用机场民用部分的规划、建设、运营管理", .byReference, "本条例执行", false⟩
theorem rule_c16980c9bd82_2 (e : Evidence) :
    review check_c16980c9bd82_2 e = expected check_c16980c9bd82_2 ↔ applies check_c16980c9bd82_2 e :=
  conclusion_iff check_c16980c9bd82_2 e
example : tests check_c16980c9bd82_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第六十二条（节选）　农民购买、使用直接用于农业生产的生产资料，参照本条例执行。
参照执行与事项核对
-/
def check_e89378e5bdcf_62 : Rule :=
  ⟨none, "农民购买、使用直接用于农业生产的生产资料", .byReference, "本条例执行", false⟩
theorem rule_e89378e5bdcf_62 (e : Evidence) :
    review check_e89378e5bdcf_62 e = expected check_e89378e5bdcf_62 ↔ applies check_e89378e5bdcf_62 e :=
  conclusion_iff check_e89378e5bdcf_62 e
example : tests check_e89378e5bdcf_62 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯不适用本条例。
排除适用与事项核对
-/
def check_66b9ba44518c_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本条例", false⟩
theorem rule_66b9ba44518c_2 (e : Evidence) :
    review check_66b9ba44518c_2 e = expected check_66b9ba44518c_2 ↔ applies check_66b9ba44518c_2 e :=
  conclusion_iff check_66b9ba44518c_2 e
example : tests check_66b9ba44518c_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第二条（节选）　城镇燃气管道和炼油、化工等企业厂区内管道的建设和保护，不适用本条例。
排除适用与事项核对
-/
def check_6e85c9b5517a_2 : Rule :=
  ⟨none, "城镇燃气管道和炼油、化工等企业厂区内管道的建设和保护", .exclude, "本条例", false⟩
theorem rule_6e85c9b5517a_2 (e : Evidence) :
    review check_6e85c9b5517a_2 e = expected check_6e85c9b5517a_2 ↔ applies check_6e85c9b5517a_2 e :=
  conclusion_iff check_6e85c9b5517a_2 e
example : tests check_6e85c9b5517a_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第二条（节选）　本条例适用于两湖流域水资源环境的保护。
直接适用与事项核对
-/
def check_cc8208665eda_2 : Rule :=
  ⟨none, "两湖流域水资源环境的保护", .direct, "本条例", false⟩
theorem rule_cc8208665eda_2 (e : Evidence) :
    review check_cc8208665eda_2 e = expected check_cc8208665eda_2 ↔ applies check_cc8208665eda_2 e :=
  conclusion_iff check_cc8208665eda_2 e
example : tests check_cc8208665eda_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第二条（节选）　机关、事业单位对其工作人员实施的专门培训，不适用本条例。
排除适用与事项核对
-/
def check_9955a6bf07c3_2 : Rule :=
  ⟨none, "机关、事业单位对其工作人员实施的专门培训", .exclude, "本条例", false⟩
theorem rule_9955a6bf07c3_2 (e : Evidence) :
    review check_9955a6bf07c3_2 e = expected check_9955a6bf07c3_2 ↔ applies check_9955a6bf07c3_2 e :=
  conclusion_iff check_9955a6bf07c3_2 e
example : tests check_9955a6bf07c3_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第二条（节选）　本条例适用于赤水河流域酱香型白酒生产环境的保护、规划和治理等相关活动。
直接适用与事项核对
-/
def check_8d2333d41077_2 : Rule :=
  ⟨none, "赤水河流域酱香型白酒生产环境的保护、规划和治理等相关活动", .direct, "本条例", false⟩
theorem rule_8d2333d41077_2 (e : Evidence) :
    review check_8d2333d41077_2 e = expected check_8d2333d41077_2 ↔ applies check_8d2333d41077_2 e :=
  conclusion_iff check_8d2333d41077_2 e
example : tests check_8d2333d41077_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第五十条（节选）　赤水河流域其他香型白酒和赤水河流域外酱香型白酒的生产环境保护，参照本条例执行。
参照执行与事项核对
-/
def check_8d2333d41077_50 : Rule :=
  ⟨none, "赤水河流域其他香型白酒和赤水河流域外酱香型白酒的生产环境保护", .byReference, "本条例执行", false⟩
theorem rule_8d2333d41077_50 (e : Evidence) :
    review check_8d2333d41077_50 e = expected check_8d2333d41077_50 ↔ applies check_8d2333d41077_50 e :=
  conclusion_iff check_8d2333d41077_50 e
example : tests check_8d2333d41077_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第九十条（节选）　在本省行政区域内通过电视、电话、邮购、直销等方式销售食品的，适用本条例的相关规定。
直接适用与事项核对
-/
def check_fe71c29d6ed8_90 : Rule :=
  ⟨some "在本省行政区域内", "通过电视、电话、邮购、直销等方式销售食品的", .direct, "本条例的相关规定", true⟩
theorem rule_fe71c29d6ed8_90 (e : Evidence) :
    review check_fe71c29d6ed8_90 e = expected check_fe71c29d6ed8_90 ↔ applies check_fe71c29d6ed8_90 e :=
  conclusion_iff check_fe71c29d6ed8_90 e
example : tests check_fe71c29d6ed8_90 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第六十五条（节选）　纳入高速公路联网收费区域内的一级公路和高速公路连接线、匝道的管理，参照本条例执行。
参照执行与事项核对
-/
def check_286b61528f3a_65 : Rule :=
  ⟨none, "纳入高速公路联网收费区域内的一级公路和高速公路连接线、匝道的管理", .byReference, "本条例执行", false⟩
theorem rule_286b61528f3a_65 (e : Evidence) :
    review check_286b61528f3a_65 e = expected check_286b61528f3a_65 ↔ applies check_286b61528f3a_65 e :=
  conclusion_iff check_286b61528f3a_65 e
example : tests check_286b61528f3a_65 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第三条（节选）　本条例适用于黔中水利枢纽工程管理、水源保护、水量调配、监督保障等活动。
直接适用与事项核对
-/
def check_707974229dac_3 : Rule :=
  ⟨none, "黔中水利枢纽工程管理、水源保护、水量调配、监督保障等活动", .direct, "本条例", false⟩
theorem rule_707974229dac_3 (e : Evidence) :
    review check_707974229dac_3 e = expected check_707974229dac_3 ↔ applies check_707974229dac_3 e :=
  conclusion_iff check_707974229dac_3 e
example : tests check_707974229dac_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
