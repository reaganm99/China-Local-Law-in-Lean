import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第二条（节选）　北京中轴线世界文化遗产及其环境的保护以及相关活动，适用本条例。
直接适用与事项核对
-/
def check_b7cac74d8305_2 : Rule :=
  ⟨none, "北京中轴线世界文化遗产及其环境的保护以及相关活动", .direct, "本条例", false⟩
theorem rule_b7cac74d8305_2 (e : Evidence) :
    review check_b7cac74d8305_2 e = expected check_b7cac74d8305_2 ↔ applies check_b7cac74d8305_2 e :=
  conclusion_iff check_b7cac74d8305_2 e
example : tests check_b7cac74d8305_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第二条（节选）　本条例适用于北京历史文化名城的保护及其相关活动。
直接适用与事项核对
-/
def check_dfbd274d6aa0_2 : Rule :=
  ⟨none, "北京历史文化名城的保护及其相关活动", .direct, "本条例", false⟩
theorem rule_dfbd274d6aa0_2 (e : Evidence) :
    review check_dfbd274d6aa0_2 e = expected check_dfbd274d6aa0_2 ↔ applies check_dfbd274d6aa0_2 e :=
  conclusion_iff check_dfbd274d6aa0_2 e
example : tests check_dfbd274d6aa0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第二条（节选）　本条例适用于城市副中心控制性详细规划确定的规划范围及其拓展区的建设和发展。
直接适用与事项核对
-/
def check_a6bfe7439702_2 : Rule :=
  ⟨none, "城市副中心控制性详细规划确定的规划范围及其拓展区的建设和发展", .direct, "本条例", false⟩
theorem rule_a6bfe7439702_2 (e : Evidence) :
    review check_a6bfe7439702_2 e = expected check_a6bfe7439702_2 ↔ applies check_a6bfe7439702_2 e :=
  conclusion_iff check_a6bfe7439702_2 e
example : tests check_a6bfe7439702_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第十六条（节选）　本市各区、县人民代表大会代表以及乡、民族乡、镇人民代表大会代表的视察，可以参照本办法执行。
可选参照与事项核对
-/
def check_18a44c7ae0a5_16 : Rule :=
  ⟨none, "本市各区、县人民代表大会代表以及乡、民族乡、镇人民代表大会代表的视察", .optional, "本办法执行", false⟩
theorem rule_18a44c7ae0a5_16 (e : Evidence) :
    review check_18a44c7ae0a5_16 e = expected check_18a44c7ae0a5_16 ↔ applies check_18a44c7ae0a5_16 e :=
  conclusion_iff check_18a44c7ae0a5_16 e
example : tests check_18a44c7ae0a5_16 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第三条（节选）　市人大常委会对权限范围内的本市国家机关工作人员的任命、免职和代理人选的推选、决定，适用本条例。
直接适用与事项核对
-/
def check_95b0e28bf0f0_3 : Rule :=
  ⟨none, "市人大常委会对权限范围内的本市国家机关工作人员的任命、免职和代理人选的推选、决定", .direct, "本条例", false⟩
theorem rule_95b0e28bf0f0_3 (e : Evidence) :
    review check_95b0e28bf0f0_3 e = expected check_95b0e28bf0f0_3 ↔ applies check_95b0e28bf0f0_3 e :=
  conclusion_iff check_95b0e28bf0f0_3 e
example : tests check_95b0e28bf0f0_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第二条（节选）　市人大常委会讨论、决定本行政区域内各方面工作的重大事项，适用本规定。
直接适用与事项核对
-/
def check_e3ac9ceea7c0_2 : Rule :=
  ⟨none, "市人大常委会讨论、决定本行政区域内各方面工作的重大事项", .direct, "本规定", false⟩
theorem rule_e3ac9ceea7c0_2 (e : Evidence) :
    review check_e3ac9ceea7c0_2 e = expected check_e3ac9ceea7c0_2 ↔ applies check_e3ac9ceea7c0_2 e :=
  conclusion_iff check_e3ac9ceea7c0_2 e
example : tests check_e3ac9ceea7c0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第二条（节选）　本办法适用于市人民代表大会常务委员会行使财政经济工作监督职权的有关活动。
直接适用与事项核对
-/
def check_c1a93b6a9d2c_2 : Rule :=
  ⟨none, "市人民代表大会常务委员会行使财政经济工作监督职权的有关活动", .direct, "本办法", false⟩
theorem rule_c1a93b6a9d2c_2 (e : Evidence) :
    review check_c1a93b6a9d2c_2 e = expected check_c1a93b6a9d2c_2 ↔ applies check_c1a93b6a9d2c_2 e :=
  conclusion_iff check_c1a93b6a9d2c_2 e
example : tests check_c1a93b6a9d2c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第七十九条（节选）　各区人民代表大会常务委员会，乡、民族乡、镇人民代表大会及其主席团的财政经济工作监督的具体程序和要求，参照本办法有关规定执行。
参照执行与事项核对
-/
def check_c1a93b6a9d2c_79 : Rule :=
  ⟨none, "各区人民代表大会常务委员会，乡、民族乡、镇人民代表大会及其主席团的财政经济工作监督的具体程序和要求", .byReference, "本办法有关规定执行", true⟩
theorem rule_c1a93b6a9d2c_79 (e : Evidence) :
    review check_c1a93b6a9d2c_79 e = expected check_c1a93b6a9d2c_79 ↔ applies check_c1a93b6a9d2c_79 e :=
  conclusion_iff check_c1a93b6a9d2c_79 e
example : tests check_c1a93b6a9d2c_79 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第二条（节选）　城市公有房屋、公共租赁住房的租赁不适用本条例。
排除适用与事项核对
-/
def check_22d355d9b812_2 : Rule :=
  ⟨none, "城市公有房屋、公共租赁住房的租赁", .exclude, "本条例", false⟩
theorem rule_22d355d9b812_2 (e : Evidence) :
    review check_22d355d9b812_2 e = expected check_22d355d9b812_2 ↔ applies check_22d355d9b812_2 e :=
  conclusion_iff check_22d355d9b812_2 e
example : tests check_22d355d9b812_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第六十九条（节选）　外国人、无国籍人、外国组织提出的信访请求的处理，参照本条例执行。
参照执行与事项核对
-/
def check_dc11849470fc_69 : Rule :=
  ⟨none, "外国人、无国籍人、外国组织提出的信访请求的处理", .byReference, "本条例执行", false⟩
theorem rule_dc11849470fc_69 (e : Evidence) :
    review check_dc11849470fc_69 e = expected check_dc11849470fc_69 ↔ applies check_dc11849470fc_69 e :=
  conclusion_iff check_dc11849470fc_69 e
example : tests check_dc11849470fc_69 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第六十九条（节选）　市人民代表大会及其常务委员会作出的法规性决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_8d2ac0144783_69 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的法规性决定", .direct, "本条例的有关规定", true⟩
theorem rule_8d2ac0144783_69 (e : Evidence) :
    review check_8d2ac0144783_69 e = expected check_8d2ac0144783_69 ↔ applies check_8d2ac0144783_69 e :=
  conclusion_iff check_8d2ac0144783_69 e
example : tests check_8d2ac0144783_69 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第二条（节选）　本条例适用于市和区人民代表大会常务委员会行使监督职权的相关活动。
直接适用与事项核对
-/
def check_40a96db71e92_2 : Rule :=
  ⟨none, "市和区人民代表大会常务委员会行使监督职权的相关活动", .direct, "本条例", false⟩
theorem rule_40a96db71e92_2 (e : Evidence) :
    review check_40a96db71e92_2 e = expected check_40a96db71e92_2 ↔ applies check_40a96db71e92_2 e :=
  conclusion_iff check_40a96db71e92_2 e
example : tests check_40a96db71e92_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第四十四条（节选）　乡镇人民代表大会、区人民代表大会常务委员会街道工作委员会开展备案审查工作，参照本条例执行。
参照执行与事项核对
-/
def check_7b82e8237dfb_44 : Rule :=
  ⟨none, "乡镇人民代表大会、区人民代表大会常务委员会街道工作委员会开展备案审查工作", .byReference, "本条例执行", false⟩
theorem rule_7b82e8237dfb_44 (e : Evidence) :
    review check_7b82e8237dfb_44 e = expected check_7b82e8237dfb_44 ↔ applies check_7b82e8237dfb_44 e :=
  conclusion_iff check_7b82e8237dfb_44 e
example : tests check_7b82e8237dfb_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第二条（节选）　本市的外语设施建设、管理以及外语服务等相关工作，适用本条例。
直接适用与事项核对
-/
def check_e7e0c051a5c6_2 : Rule :=
  ⟨none, "本市的外语设施建设、管理以及外语服务等相关工作", .direct, "本条例", false⟩
theorem rule_e7e0c051a5c6_2 (e : Evidence) :
    review check_e7e0c051a5c6_2 e = expected check_e7e0c051a5c6_2 ↔ applies check_e7e0c051a5c6_2 e :=
  conclusion_iff check_e7e0c051a5c6_2 e
example : tests check_e7e0c051a5c6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第五十六条（节选）　开展信用互助的农民专业合作社开展地方金融业务活动的，适用本条例有关规定。
直接适用与事项核对
-/
def check_29dd9e4fd8af_56 : Rule :=
  ⟨none, "开展信用互助的农民专业合作社开展地方金融业务活动的", .direct, "本条例有关规定", true⟩
theorem rule_29dd9e4fd8af_56 (e : Evidence) :
    review check_29dd9e4fd8af_56 e = expected check_29dd9e4fd8af_56 ↔ applies check_29dd9e4fd8af_56 e :=
  conclusion_iff check_29dd9e4fd8af_56 e
example : tests check_29dd9e4fd8af_56 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第三条（节选）　本市城市基础设施实施特许经营的，适用本条例。
直接适用与事项核对
-/
def check_fa34ceb6e8d4_3 : Rule :=
  ⟨none, "本市城市基础设施实施特许经营的", .direct, "本条例", false⟩
theorem rule_fa34ceb6e8d4_3 (e : Evidence) :
    review check_fa34ceb6e8d4_3 e = expected check_fa34ceb6e8d4_3 ↔ applies check_fa34ceb6e8d4_3 e :=
  conclusion_iff check_fa34ceb6e8d4_3 e
example : tests check_fa34ceb6e8d4_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第二条（节选）　本条例适用于本市的宗教事务。
直接适用与事项核对
-/
def check_30bb351ee42a_2 : Rule :=
  ⟨none, "本市的宗教事务", .direct, "本条例", false⟩
theorem rule_30bb351ee42a_2 (e : Evidence) :
    review check_30bb351ee42a_2 e = expected check_30bb351ee42a_2 ↔ applies check_30bb351ee42a_2 e :=
  conclusion_iff check_30bb351ee42a_2 e
example : tests check_30bb351ee42a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第二条（节选）　本办法适用于在本市行政区域内水域从事的养殖、捕捞等渔业生产活动。
直接适用与事项核对
-/
def check_a9d6f84a4a88_2 : Rule :=
  ⟨some "在本市行政区域内", "水域从事的养殖、捕捞等渔业生产活动", .direct, "本办法", false⟩
theorem rule_a9d6f84a4a88_2 (e : Evidence) :
    review check_a9d6f84a4a88_2 e = expected check_a9d6f84a4a88_2 ↔ applies check_a9d6f84a4a88_2 e :=
  conclusion_iff check_a9d6f84a4a88_2 e
example : tests check_a9d6f84a4a88_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第六十条（节选）　本市行政区域内市政基础设施的绿色发展参照本条例管理。
参照执行与事项核对
-/
def check_869b4067cc8c_60 : Rule :=
  ⟨some "本市行政区域内", "市政基础设施的绿色发展", .byReference, "本条例管理", false⟩
theorem rule_869b4067cc8c_60 (e : Evidence) :
    review check_869b4067cc8c_60 e = expected check_869b4067cc8c_60 ↔ applies check_869b4067cc8c_60 e :=
  conclusion_iff check_869b4067cc8c_60 e
example : tests check_869b4067cc8c_60 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第二条（节选）　本条例适用于具有本市常住户口的公民和本市行政区域内的机关、团体、企业事业单位以及其他组织。
直接适用与事项核对
-/
def check_c8e0383d6045_2 : Rule :=
  ⟨none, "具有本市常住户口的公民和本市行政区域内的机关、团体、企业事业单位以及其他组织", .direct, "本条例", false⟩
theorem rule_c8e0383d6045_2 (e : Evidence) :
    review check_c8e0383d6045_2 e = expected check_c8e0383d6045_2 ↔ applies check_c8e0383d6045_2 e :=
  conclusion_iff check_c8e0383d6045_2 e
example : tests check_c8e0383d6045_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第二条（节选）　自然人、法人和非法人组织在本市行政区域内从事技术开发、技术转让、技术许可、技术咨询、技术服务等技术交易活动以及其他与技术市场相关的活动，适用本条例。
直接适用与事项核对
-/
def check_c045ca4c6261_2 : Rule :=
  ⟨none, "自然人、法人和非法人组织在本市行政区域内从事技术开发、技术转让、技术许可、技术咨询、技术服务等技术交易活动以及其他与技术市场相关的活动", .direct, "本条例", false⟩
theorem rule_c045ca4c6261_2 (e : Evidence) :
    review check_c045ca4c6261_2 e = expected check_c045ca4c6261_2 ↔ applies check_c045ca4c6261_2 e :=
  conclusion_iff check_c045ca4c6261_2 e
example : tests check_c045ca4c6261_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第二条（节选）　本市的工程建设、货物和服务采购以及其他项目的招标投标活动，适用本条例。
直接适用与事项核对
-/
def check_2acedd4bc502_2 : Rule :=
  ⟨none, "本市的工程建设、货物和服务采购以及其他项目的招标投标活动", .direct, "本条例", false⟩
theorem rule_2acedd4bc502_2 (e : Evidence) :
    review check_2acedd4bc502_2 e = expected check_2acedd4bc502_2 ↔ applies check_2acedd4bc502_2 e :=
  conclusion_iff check_2acedd4bc502_2 e
example : tests check_2acedd4bc502_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第二条（节选）　在本市行政区域内的游览、度假、休闲等形式的旅游活动，为旅游活动提供服务的经营活动，以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_4c578a87a59e_2 : Rule :=
  ⟨some "在本市行政区域内", "的游览、度假、休闲等形式的旅游活动，为旅游活动提供服务的经营活动，以及相关管理活动", .direct, "本条例", false⟩
theorem rule_4c578a87a59e_2 (e : Evidence) :
    review check_4c578a87a59e_2 e = expected check_4c578a87a59e_2 ↔ applies check_4c578a87a59e_2 e :=
  conclusion_iff check_4c578a87a59e_2 e
example : tests check_4c578a87a59e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第二条（节选）　本条例适用于户籍在本市的公民和本市行政区域内的机关、团体、企业、事业单位。
直接适用与事项核对
-/
def check_c5e5fcb31220_2 : Rule :=
  ⟨none, "户籍在本市的公民和本市行政区域内的机关、团体、企业、事业单位", .direct, "本条例", false⟩
theorem rule_c5e5fcb31220_2 (e : Evidence) :
    review check_c5e5fcb31220_2 e = expected check_c5e5fcb31220_2 ↔ applies check_c5e5fcb31220_2 e :=
  conclusion_iff check_c5e5fcb31220_2 e
example : tests check_c5e5fcb31220_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第二条（节选）　本条例适用于本市生态涵养区生态保护和绿色发展的相关活动。
直接适用与事项核对
-/
def check_3c0366df0d92_2 : Rule :=
  ⟨none, "本市生态涵养区生态保护和绿色发展的相关活动", .direct, "本条例", false⟩
theorem rule_3c0366df0d92_2 (e : Evidence) :
    review check_3c0366df0d92_2 e = expected check_3c0366df0d92_2 ↔ applies check_3c0366df0d92_2 e :=
  conclusion_iff check_3c0366df0d92_2 e
example : tests check_3c0366df0d92_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第二条（节选）　本条例适用于本市各级人民政府及其统计机构和有关部门组织实施的统计活动。
直接适用与事项核对
-/
def check_a87a2afb3323_2 : Rule :=
  ⟨none, "本市各级人民政府及其统计机构和有关部门组织实施的统计活动", .direct, "本条例", false⟩
theorem rule_a87a2afb3323_2 (e : Evidence) :
    review check_a87a2afb3323_2 e = expected check_a87a2afb3323_2 ↔ applies check_a87a2afb3323_2 e :=
  conclusion_iff check_a87a2afb3323_2 e
example : tests check_a87a2afb3323_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第三条（节选）　本条例适用于本市行政区域内本市公民见义勇为行为的奖励和保护。
直接适用与事项核对
-/
def check_3a47361a5cba_3 : Rule :=
  ⟨some "本市行政区域内", "本市公民见义勇为行为的奖励和保护", .direct, "本条例", false⟩
theorem rule_3a47361a5cba_3 (e : Evidence) :
    review check_3a47361a5cba_3 e = expected check_3a47361a5cba_3 ↔ applies check_3a47361a5cba_3 e :=
  conclusion_iff check_3a47361a5cba_3 e
example : tests check_3a47361a5cba_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第七十五条（节选）　磁悬浮、单轨电车和有轨电车的运营安全管理参照本条例执行。
参照执行与事项核对
-/
def check_74c873796ae2_75 : Rule :=
  ⟨none, "磁悬浮、单轨电车和有轨电车的运营安全管理", .byReference, "本条例执行", false⟩
theorem rule_74c873796ae2_75 (e : Evidence) :
    review check_74c873796ae2_75 e = expected check_74c873796ae2_75 ↔ applies check_74c873796ae2_75 e :=
  conclusion_iff check_74c873796ae2_75 e
example : tests check_74c873796ae2_75 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第二条（节选）　公共电汽车客运和出租汽车客运不适用本条例。
排除适用与事项核对
-/
def check_80728dd05c7f_2 : Rule :=
  ⟨none, "公共电汽车客运和出租汽车客运", .exclude, "本条例", false⟩
theorem rule_80728dd05c7f_2 (e : Evidence) :
    review check_80728dd05c7f_2 e = expected check_80728dd05c7f_2 ↔ applies check_80728dd05c7f_2 e :=
  conclusion_iff check_80728dd05c7f_2 e
example : tests check_80728dd05c7f_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第五十七条（节选）　区域、行业工会组织代表职工与相应的用人单位推选的代表进行集体协商，签订区域、行业集体合同的，参照本条例执行。
参照执行与事项核对
-/
def check_6c4a53bd9021_57 : Rule :=
  ⟨none, "区域、行业工会组织代表职工与相应的用人单位推选的代表进行集体协商，签订区域、行业集体合同的", .byReference, "本条例执行", false⟩
theorem rule_6c4a53bd9021_57 (e : Evidence) :
    review check_6c4a53bd9021_57 e = expected check_6c4a53bd9021_57 ↔ applies check_6c4a53bd9021_57 e :=
  conclusion_iff check_6c4a53bd9021_57 e
example : tests check_6c4a53bd9021_57 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
