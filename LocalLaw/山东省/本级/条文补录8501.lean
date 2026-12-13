import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第三十一条（节选）　在东平湖生态保护和高质量发展规划范围以外，从事与东平湖生态保护和高质量发展有关的活动，参照本条例规定执行。
参照执行与事项核对
-/
def check_600ca6f4045e_31 : Rule :=
  ⟨none, "在东平湖生态保护和高质量发展规划范围以外，从事与东平湖生态保护和高质量发展有关的活动", .byReference, "本条例规定执行", false⟩
theorem rule_600ca6f4045e_31 (e : Evidence) :
    review check_600ca6f4045e_31 e = expected check_600ca6f4045e_31 ↔ applies check_600ca6f4045e_31 e :=
  conclusion_iff check_600ca6f4045e_31 e
example : tests check_600ca6f4045e_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第三十二条（节选）　设区的市的人民代表大会常务委员会举行立法听证会参照本规定执行。
参照执行与事项核对
-/
def check_a853768c455c_32 : Rule :=
  ⟨none, "设区的市的人民代表大会常务委员会举行立法听证会", .byReference, "本规定执行", false⟩
theorem rule_a853768c455c_32 (e : Evidence) :
    review check_a853768c455c_32 e = expected check_a853768c455c_32 ↔ applies check_a853768c455c_32 e :=
  conclusion_iff check_a853768c455c_32 e
example : tests check_a853768c455c_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第二条（节选）　省人民代表大会常务委员会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中具有全局性、根本性、长远性的事项，以及与人民群众切身利益相关、社会普遍关注的重大事项，适用本规定。
直接适用与事项核对
-/
def check_015d39ae1895_2 : Rule :=
  ⟨none, "省人民代表大会常务委员会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中具有全局性、根本性、长远性的事项，以及与人民群众切身利益相关、社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_015d39ae1895_2 (e : Evidence) :
    review check_015d39ae1895_2 e = expected check_015d39ae1895_2 ↔ applies check_015d39ae1895_2 e :=
  conclusion_iff check_015d39ae1895_2 e
example : tests check_015d39ae1895_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第二十三条（节选）　设区的市和县（市、区）人民代表大会常务委员会讨论、决定重大事项，可以参照本规定执行。
可选参照与事项核对
-/
def check_015d39ae1895_23 : Rule :=
  ⟨none, "设区的市和县（市、区）人民代表大会常务委员会讨论、决定重大事项", .optional, "本规定执行", false⟩
theorem rule_015d39ae1895_23 (e : Evidence) :
    review check_015d39ae1895_23 e = expected check_015d39ae1895_23 ↔ applies check_015d39ae1895_23 e :=
  conclusion_iff check_015d39ae1895_23 e
example : tests check_015d39ae1895_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第四条（节选）　本规则适用于常务委员会会议期间的全体会议、分组会议和联组会议。
直接适用与事项核对
-/
def check_0328901fc30f_4 : Rule :=
  ⟨none, "常务委员会会议期间的全体会议、分组会议和联组会议", .direct, "本规则", false⟩
theorem rule_0328901fc30f_4 (e : Evidence) :
    review check_0328901fc30f_4 e = expected check_0328901fc30f_4 ↔ applies check_0328901fc30f_4 e :=
  conclusion_iff check_0328901fc30f_4 e
example : tests check_0328901fc30f_4 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第三十条（节选）　建立职工大会制度的企业参照本条例执行。
参照执行与事项核对
-/
def check_fcd91a0acfee_30 : Rule :=
  ⟨none, "建立职工大会制度的企业", .byReference, "本条例执行", false⟩
theorem rule_fcd91a0acfee_30 (e : Evidence) :
    review check_fcd91a0acfee_30 e = expected check_fcd91a0acfee_30 ↔ applies check_fcd91a0acfee_30 e :=
  conclusion_iff check_fcd91a0acfee_30 e
example : tests check_fcd91a0acfee_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第三十一条（节选）　建立职工代表大会制度或者职工大会制度的事业单位参照本条例执行。
参照执行与事项核对
-/
def check_fcd91a0acfee_31 : Rule :=
  ⟨none, "建立职工代表大会制度或者职工大会制度的事业单位", .byReference, "本条例执行", false⟩
theorem rule_fcd91a0acfee_31 (e : Evidence) :
    review check_fcd91a0acfee_31 e = expected check_fcd91a0acfee_31 ↔ applies check_fcd91a0acfee_31 e :=
  conclusion_iff check_fcd91a0acfee_31 e
example : tests check_fcd91a0acfee_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第二十一条（节选）　事业单位的校务、院务、所务等事务公开活动，参照本条例执行。
参照执行与事项核对
-/
def check_fedf9fe73e64_21 : Rule :=
  ⟨none, "事业单位的校务、院务、所务等事务公开活动", .byReference, "本条例执行", false⟩
theorem rule_fedf9fe73e64_21 (e : Evidence) :
    review check_fedf9fe73e64_21 e = expected check_fedf9fe73e64_21 ↔ applies check_fedf9fe73e64_21 e :=
  conclusion_iff check_fedf9fe73e64_21 e
example : tests check_fedf9fe73e64_21 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第二条（节选）　在台儿庄古城以及相关区域从事建设、保护、管理、经营、游览、文化等活动，适用本条例。
直接适用与事项核对
-/
def check_8da92f8a6530_2 : Rule :=
  ⟨none, "在台儿庄古城以及相关区域从事建设、保护、管理、经营、游览、文化等活动", .direct, "本条例", false⟩
theorem rule_8da92f8a6530_2 (e : Evidence) :
    review check_8da92f8a6530_2 e = expected check_8da92f8a6530_2 ↔ applies check_8da92f8a6530_2 e :=
  conclusion_iff check_8da92f8a6530_2 e
example : tests check_8da92f8a6530_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第二条（节选）　台湾同胞在本省行政区域内的投资和相关合法权益保护，适用本条例。
直接适用与事项核对
-/
def check_78a160f67446_2 : Rule :=
  ⟨none, "台湾同胞在本省行政区域内的投资和相关合法权益保护", .direct, "本条例", false⟩
theorem rule_78a160f67446_2 (e : Evidence) :
    review check_78a160f67446_2 e = expected check_78a160f67446_2 ↔ applies check_78a160f67446_2 e :=
  conclusion_iff check_78a160f67446_2 e
example : tests check_78a160f67446_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第六十二条（节选）　调解、仲裁、行政复议、公证、保险服务过程中需要鉴定的，参照本条例执行。
参照执行与事项核对
-/
def check_980f8451f170_62 : Rule :=
  ⟨none, "调解、仲裁、行政复议、公证、保险服务过程中需要鉴定的", .byReference, "本条例执行", false⟩
theorem rule_980f8451f170_62 (e : Evidence) :
    review check_980f8451f170_62 e = expected check_980f8451f170_62 ↔ applies check_980f8451f170_62 e :=
  conclusion_iff check_980f8451f170_62 e
example : tests check_980f8451f170_62 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第三十七条（节选）　非林业系统的国有林场和国有苗圃，可以参照本条例执行。
可选参照与事项核对
-/
def check_da28f18c756f_37 : Rule :=
  ⟨none, "非林业系统的国有林场和国有苗圃", .optional, "本条例执行", false⟩
theorem rule_da28f18c756f_37 (e : Evidence) :
    review check_da28f18c756f_37 e = expected check_da28f18c756f_37 ↔ applies check_da28f18c756f_37 e :=
  conclusion_iff check_da28f18c756f_37 e
example : tests check_da28f18c756f_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第二条（节选）　本条例适用于本省行政区域的土壤污染防治以及相关活动。
直接适用与事项核对
-/
def check_3bab600ae07f_2 : Rule :=
  ⟨none, "本省行政区域的土壤污染防治以及相关活动", .direct, "本条例", false⟩
theorem rule_3bab600ae07f_2 (e : Evidence) :
    review check_3bab600ae07f_2 e = expected check_3bab600ae07f_2 ↔ applies check_3bab600ae07f_2 e :=
  conclusion_iff check_3bab600ae07f_2 e
example : tests check_3bab600ae07f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第八十九条（节选）　省人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_0a3ad8d73c99_89 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_0a3ad8d73c99_89 (e : Evidence) :
    review check_0a3ad8d73c99_89 e = expected check_0a3ad8d73c99_89 ↔ applies check_0a3ad8d73c99_89 e :=
  conclusion_iff check_0a3ad8d73c99_89 e
example : tests check_0a3ad8d73c99_89 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第三条（节选）　自建自用、非经营性的房地产投资建设活动，不适用本条例。
排除适用与事项核对
-/
def check_3bf4cc48da8f_3 : Rule :=
  ⟨none, "自建自用、非经营性的房地产投资建设活动", .exclude, "本条例", false⟩
theorem rule_3bf4cc48da8f_3 (e : Evidence) :
    review check_3bf4cc48da8f_3 e = expected check_3bf4cc48da8f_3 ↔ applies check_3bf4cc48da8f_3 e :=
  conclusion_iff check_3bf4cc48da8f_3 e
example : tests check_3bf4cc48da8f_3 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第三十条（节选）　在城市、县城、镇规划区以外的其他国有土地上，从事房地产开发经营活动，实施房地产开发经营管理，参照本条例执行。
参照执行与事项核对
-/
def check_3bf4cc48da8f_30 : Rule :=
  ⟨none, "在城市、县城、镇规划区以外的其他国有土地上，从事房地产开发经营活动，实施房地产开发经营管理", .byReference, "本条例执行", false⟩
theorem rule_3bf4cc48da8f_30 (e : Evidence) :
    review check_3bf4cc48da8f_30 e = expected check_3bf4cc48da8f_30 ↔ applies check_3bf4cc48da8f_30 e :=
  conclusion_iff check_3bf4cc48da8f_30 e
example : tests check_3bf4cc48da8f_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第三十六条（节选）　居民委员会代集体经济组织发包集体所有的土地的，参照本办法的规定执行。
参照执行与事项核对
-/
def check_8d42223c7d3d_36 : Rule :=
  ⟨none, "居民委员会代集体经济组织发包集体所有的土地的", .byReference, "本办法的规定执行", false⟩
theorem rule_8d42223c7d3d_36 (e : Evidence) :
    review check_8d42223c7d3d_36 e = expected check_8d42223c7d3d_36 ↔ applies check_8d42223c7d3d_36 e :=
  conclusion_iff check_8d42223c7d3d_36 e
example : tests check_8d42223c7d3d_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第二十五条（节选）　补选程序参照本办法有关规定办理。
参照执行与事项核对
-/
def check_4af06e34dada_25 : Rule :=
  ⟨none, "补选程序", .byReference, "本办法有关规定办理", true⟩
theorem rule_4af06e34dada_25 (e : Evidence) :
    review check_4af06e34dada_25 e = expected check_4af06e34dada_25 ↔ applies check_4af06e34dada_25 e :=
  conclusion_iff check_4af06e34dada_25 e
example : tests check_4af06e34dada_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第十四条（节选）　技工学校、乡（镇）成人学校和中等专业学校的教师可以参照本规定执行。
可选参照与事项核对
-/
def check_cf515eb8c550_14 : Rule :=
  ⟨none, "技工学校、乡（镇）成人学校和中等专业学校的教师", .optional, "本规定执行", false⟩
theorem rule_cf515eb8c550_14 (e : Evidence) :
    review check_cf515eb8c550_14 e = expected check_cf515eb8c550_14 ↔ applies check_cf515eb8c550_14 e :=
  conclusion_iff check_cf515eb8c550_14 e
example : tests check_cf515eb8c550_14 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第三十二条（节选）　补选程序参照本办法有关规定办理。
参照执行与事项核对
-/
def check_6b19ac689f38_32 : Rule :=
  ⟨none, "补选程序", .byReference, "本办法有关规定办理", true⟩
theorem rule_6b19ac689f38_32 (e : Evidence) :
    review check_6b19ac689f38_32 e = expected check_6b19ac689f38_32 ↔ applies check_6b19ac689f38_32 e :=
  conclusion_iff check_6b19ac689f38_32 e
example : tests check_6b19ac689f38_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第二条（节选）　在本省行政区域和管辖海域内从事野生动物及其栖息地保护及相关活动，适用本办法。
直接适用与事项核对
-/
def check_4f44749c8740_2 : Rule :=
  ⟨none, "在本省行政区域和管辖海域内从事野生动物及其栖息地保护及相关活动", .direct, "本办法", false⟩
theorem rule_4f44749c8740_2 (e : Evidence) :
    review check_4f44749c8740_2 e = expected check_4f44749c8740_2 ↔ applies check_4f44749c8740_2 e :=
  conclusion_iff check_4f44749c8740_2 e
example : tests check_4f44749c8740_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第二条（节选）　本办法适用于在本省行政区域内举行的集会、游行、示威。
直接适用与事项核对
-/
def check_97c81e100efc_2 : Rule :=
  ⟨some "在本省行政区域内", "举行的集会、游行、示威", .direct, "本办法", false⟩
theorem rule_97c81e100efc_2 (e : Evidence) :
    review check_97c81e100efc_2 e = expected check_97c81e100efc_2 ↔ applies check_97c81e100efc_2 e :=
  conclusion_iff check_97c81e100efc_2 e
example : tests check_97c81e100efc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第二条（节选）　本条例适用于在本省行政区域内开展的志愿服务以及与志愿服务有关的活动。
直接适用与事项核对
-/
def check_bc1e5508ad48_2 : Rule :=
  ⟨some "在本省行政区域内", "开展的志愿服务以及与志愿服务有关的活动", .direct, "本条例", false⟩
theorem rule_bc1e5508ad48_2 (e : Evidence) :
    review check_bc1e5508ad48_2 e = expected check_bc1e5508ad48_2 ↔ applies check_bc1e5508ad48_2 e :=
  conclusion_iff check_bc1e5508ad48_2 e
example : tests check_bc1e5508ad48_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第二条（节选）　外卖配送等点到点直接送达物品的即时配送活动，不适用本条例。
排除适用与事项核对
-/
def check_95a1acd2776b_2 : Rule :=
  ⟨none, "外卖配送等点到点直接送达物品的即时配送活动", .exclude, "本条例", false⟩
theorem rule_95a1acd2776b_2 (e : Evidence) :
    review check_95a1acd2776b_2 e = expected check_95a1acd2776b_2 ↔ applies check_95a1acd2776b_2 e :=
  conclusion_iff check_95a1acd2776b_2 e
example : tests check_95a1acd2776b_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第二条（节选）　自然人、法人和其他组织在本省行政区域内从事慈善活动以及与慈善有关的其他活动，适用本条例。
直接适用与事项核对
-/
def check_5f75e283cdf8_2 : Rule :=
  ⟨none, "自然人、法人和其他组织在本省行政区域内从事慈善活动以及与慈善有关的其他活动", .direct, "本条例", false⟩
theorem rule_5f75e283cdf8_2 (e : Evidence) :
    review check_5f75e283cdf8_2 e = expected check_5f75e283cdf8_2 ↔ applies check_5f75e283cdf8_2 e :=
  conclusion_iff check_5f75e283cdf8_2 e
example : tests check_5f75e283cdf8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第二十七条（节选）　其他单位所属的气象台站和气象设施的保护，可以参照本条例执行。
可选参照与事项核对
-/
def check_ccd185ade6df_27 : Rule :=
  ⟨none, "其他单位所属的气象台站和气象设施的保护", .optional, "本条例执行", false⟩
theorem rule_ccd185ade6df_27 (e : Evidence) :
    review check_ccd185ade6df_27 e = expected check_ccd185ade6df_27 ↔ applies check_ccd185ade6df_27 e :=
  conclusion_iff check_ccd185ade6df_27 e
example : tests check_ccd185ade6df_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第二条（节选）　在本省行政区域内从事水资源规划、保护、配置、取水管理以及相关活动，适用本条例；
直接适用与事项核对
-/
def check_c2914e3a6f34_2 : Rule :=
  ⟨some "在本省行政区域内", "从事水资源规划、保护、配置、取水管理以及相关活动", .direct, "本条例", false⟩
theorem rule_c2914e3a6f34_2 (e : Evidence) :
    review check_c2914e3a6f34_2 e = expected check_c2914e3a6f34_2 ↔ applies check_c2914e3a6f34_2 e :=
  conclusion_iff check_c2914e3a6f34_2 e
example : tests check_c2914e3a6f34_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第二条（节选）　在本省行政区域以及毗邻海域内从事湿地保护、利用、修复以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_e416b85a7b66_2 : Rule :=
  ⟨none, "在本省行政区域以及毗邻海域内从事湿地保护、利用、修复以及相关管理活动", .direct, "本条例", false⟩
theorem rule_e416b85a7b66_2 (e : Evidence) :
    review check_e416b85a7b66_2 e = expected check_e416b85a7b66_2 ↔ applies check_e416b85a7b66_2 e :=
  conclusion_iff check_e416b85a7b66_2 e
example : tests check_e416b85a7b66_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第八十三条（节选）　业主自行管理物业的，参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_4a45af942e52_83 : Rule :=
  ⟨none, "业主自行管理物业的", .byReference, "本条例的有关规定执行", true⟩
theorem rule_4a45af942e52_83 (e : Evidence) :
    review check_4a45af942e52_83 e = expected check_4a45af942e52_83 ↔ applies check_4a45af942e52_83 e :=
  conclusion_iff check_4a45af942e52_83 e
example : tests check_4a45af942e52_83 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第二条（节选）　在本省管辖范围内的电力设施和电能保护以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_eb386d22c9e8_2 : Rule :=
  ⟨none, "在本省管辖范围内的电力设施和电能保护以及相关管理活动", .direct, "本条例", false⟩
theorem rule_eb386d22c9e8_2 (e : Evidence) :
    review check_eb386d22c9e8_2 e = expected check_eb386d22c9e8_2 ↔ applies check_eb386d22c9e8_2 e :=
  conclusion_iff check_eb386d22c9e8_2 e
example : tests check_eb386d22c9e8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第三十九条（节选）　市、县（市、区）人民代表大会及其常委会审查监督本级预算可以参照本条例执行。
可选参照与事项核对
-/
def check_effea198ecce_39 : Rule :=
  ⟨none, "市、县（市、区）人民代表大会及其常委会审查监督本级预算", .optional, "本条例执行", false⟩
theorem rule_effea198ecce_39 (e : Evidence) :
    review check_effea198ecce_39 e = expected check_effea198ecce_39 ↔ applies check_effea198ecce_39 e :=
  conclusion_iff check_effea198ecce_39 e
example : tests check_effea198ecce_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第四十六条（节选）　其他与红色文化相关的，具有历史价值、教育意义、纪念意义的实物和纪念设施的保护和管理，参照本条例执行。
参照执行与事项核对
-/
def check_da4d6a09815e_46 : Rule :=
  ⟨none, "其他与红色文化相关的，具有历史价值、教育意义、纪念意义的实物和纪念设施的保护和管理", .byReference, "本条例执行", false⟩
theorem rule_da4d6a09815e_46 (e : Evidence) :
    review check_da4d6a09815e_46 e = expected check_da4d6a09815e_46 ↔ applies check_da4d6a09815e_46 e :=
  conclusion_iff check_da4d6a09815e_46 e
example : tests check_da4d6a09815e_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第四十一条（节选）　对法律、法规授权组织的行政执法行为的监督，适用本条例的规定。
直接适用与事项核对
-/
def check_127d0f78f220_41 : Rule :=
  ⟨none, "对法律、法规授权组织的行政执法行为的监督", .direct, "本条例的规定", false⟩
theorem rule_127d0f78f220_41 (e : Evidence) :
    review check_127d0f78f220_41 e = expected check_127d0f78f220_41 ↔ applies check_127d0f78f220_41 e :=
  conclusion_iff check_127d0f78f220_41 e
example : tests check_127d0f78f220_41 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第三条（节选）　本省行政区域外见义勇为的本省公民的奖励和保护，参照本条例执行。
参照执行与事项核对
-/
def check_0e08a8f891a9_3 : Rule :=
  ⟨none, "本省行政区域外见义勇为的本省公民的奖励和保护", .byReference, "本条例执行", false⟩
theorem rule_0e08a8f891a9_3 (e : Evidence) :
    review check_0e08a8f891a9_3 e = expected check_0e08a8f891a9_3 ↔ applies check_0e08a8f891a9_3 e :=
  conclusion_iff check_0e08a8f891a9_3 e
example : tests check_0e08a8f891a9_3 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第二条（节选）　本省行政区域和管辖海域内通信基础设施的规划建设、安全保护以及监督管理等，适用本条例。
直接适用与事项核对
-/
def check_4df7a8190f50_2 : Rule :=
  ⟨none, "本省行政区域和管辖海域内通信基础设施的规划建设、安全保护以及监督管理等", .direct, "本条例", false⟩
theorem rule_4df7a8190f50_2 (e : Evidence) :
    review check_4df7a8190f50_2 e = expected check_4df7a8190f50_2 ↔ applies check_4df7a8190f50_2 e :=
  conclusion_iff check_4df7a8190f50_2 e
example : tests check_4df7a8190f50_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第六十七条（节选）　仅为企业、事业单位职工或者个人生活服务的客运、货运汽车和仅在工矿区域内的货运汽车及吊车、铲车等装卸机械不适用本条例的规定。
排除适用与事项核对
-/
def check_9086c9792e3b_67 : Rule :=
  ⟨none, "仅为企业、事业单位职工或者个人生活服务的客运、货运汽车和仅在工矿区域内的货运汽车及吊车、铲车等装卸机械", .exclude, "本条例的规定", false⟩
theorem rule_9086c9792e3b_67 (e : Evidence) :
    review check_9086c9792e3b_67 e = expected check_9086c9792e3b_67 ↔ applies check_9086c9792e3b_67 e :=
  conclusion_iff check_9086c9792e3b_67 e
example : tests check_9086c9792e3b_67 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第三条（节选）　本省行政区域高速公路的规划、建设、养护、经营、开发、使用和管理，适用本条例。
直接适用与事项核对
-/
def check_f7c97ebb36e0_3 : Rule :=
  ⟨none, "本省行政区域高速公路的规划、建设、养护、经营、开发、使用和管理", .direct, "本条例", false⟩
theorem rule_f7c97ebb36e0_3 (e : Evidence) :
    review check_f7c97ebb36e0_3 e = expected check_f7c97ebb36e0_3 ↔ applies check_f7c97ebb36e0_3 e :=
  conclusion_iff check_f7c97ebb36e0_3 e
example : tests check_f7c97ebb36e0_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第三条（节选）　泰山风景名胜区的规划、建设、保护和管理，适用本条例。
直接适用与事项核对
-/
def check_d05e811d8f05_3 : Rule :=
  ⟨none, "泰山风景名胜区的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_d05e811d8f05_3 (e : Evidence) :
    review check_d05e811d8f05_3 e = expected check_d05e811d8f05_3 ↔ applies check_d05e811d8f05_3 e :=
  conclusion_iff check_d05e811d8f05_3 e
example : tests check_d05e811d8f05_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
