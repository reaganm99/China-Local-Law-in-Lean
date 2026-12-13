import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第二条（节选）　本条例适用于塞罕坝机械林场以及周边区域森林草原火灾的预防和扑救。
直接适用与事项核对
-/
def check_53829ec33b70_2 : Rule :=
  ⟨none, "塞罕坝机械林场以及周边区域森林草原火灾的预防和扑救", .direct, "本条例", false⟩
theorem rule_53829ec33b70_2 (e : Evidence) :
    review check_53829ec33b70_2 e = expected check_53829ec33b70_2 ↔ applies check_53829ec33b70_2 e :=
  conclusion_iff check_53829ec33b70_2 e
example : tests check_53829ec33b70_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第二条（节选）　本条例适用于本省行政区域内全面实施乡村振兴战略，促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动。
直接适用与事项核对
-/
def check_8d090338a9f8_2 : Rule :=
  ⟨some "本省行政区域内", "全面实施乡村振兴战略，促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动", .direct, "本条例", false⟩
theorem rule_8d090338a9f8_2 (e : Evidence) :
    review check_8d090338a9f8_2 e = expected check_8d090338a9f8_2 ↔ applies check_8d090338a9f8_2 e :=
  conclusion_iff check_8d090338a9f8_2 e
example : tests check_8d090338a9f8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第九十五条（节选）　街道办事处、居民委员会履行乡村振兴促进工作相关职责的，适用本条例。
直接适用与事项核对
-/
def check_8d090338a9f8_95 : Rule :=
  ⟨none, "街道办事处、居民委员会履行乡村振兴促进工作相关职责的", .direct, "本条例", false⟩
theorem rule_8d090338a9f8_95 (e : Evidence) :
    review check_8d090338a9f8_95 e = expected check_8d090338a9f8_95 ↔ applies check_8d090338a9f8_95 e :=
  conclusion_iff check_8d090338a9f8_95 e
example : tests check_8d090338a9f8_95 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第二条（节选）　本省城市建成区以外的乡村环境保护和治理活动适用本条例。
直接适用与事项核对
-/
def check_7b6cd4d00a7e_2 : Rule :=
  ⟨none, "本省城市建成区以外的乡村环境保护和治理活动", .direct, "本条例", false⟩
theorem rule_7b6cd4d00a7e_2 (e : Evidence) :
    review check_7b6cd4d00a7e_2 e = expected check_7b6cd4d00a7e_2 ↔ applies check_7b6cd4d00a7e_2 e :=
  conclusion_iff check_7b6cd4d00a7e_2 e
example : tests check_7b6cd4d00a7e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第三条（节选）　常务委员会在省人民代表大会闭会期间，对国家机关工作人员的任免、决定任免、批准任免、决定代理、决定接受辞职、撤职、批准罢免等事项，适用本办法。
直接适用与事项核对
-/
def check_ed6cacded8fd_3 : Rule :=
  ⟨none, "常务委员会在省人民代表大会闭会期间，对国家机关工作人员的任免、决定任免、批准任免、决定代理、决定接受辞职、撤职、批准罢免等事项", .direct, "本办法", false⟩
theorem rule_ed6cacded8fd_3 (e : Evidence) :
    review check_ed6cacded8fd_3 e = expected check_ed6cacded8fd_3 ↔ applies check_ed6cacded8fd_3 e :=
  conclusion_iff check_ed6cacded8fd_3 e
example : tests check_ed6cacded8fd_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第二十六条（节选）　设区的市和民族自治县的立法工作参照本规定执行。
参照执行与事项核对
-/
def check_1d20e7b2c661_26 : Rule :=
  ⟨none, "设区的市和民族自治县的立法工作", .byReference, "本规定执行", false⟩
theorem rule_1d20e7b2c661_26 (e : Evidence) :
    review check_1d20e7b2c661_26 e = expected check_1d20e7b2c661_26 ↔ applies check_1d20e7b2c661_26 e :=
  conclusion_iff check_1d20e7b2c661_26 e
example : tests check_1d20e7b2c661_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第二十六条（节选）　各设区的市、省直管县（市）、县（市、区）人民代表大会常务委员会监督司法机关工作参照本规定执行。
参照执行与事项核对
-/
def check_65abac0ec069_26 : Rule :=
  ⟨none, "各设区的市、省直管县（市）、县（市、区）人民代表大会常务委员会监督司法机关工作", .byReference, "本规定执行", false⟩
theorem rule_65abac0ec069_26 (e : Evidence) :
    review check_65abac0ec069_26 e = expected check_65abac0ec069_26 ↔ applies check_65abac0ec069_26 e :=
  conclusion_iff check_65abac0ec069_26 e
example : tests check_65abac0ec069_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第二条（节选）　本规定适用于省人民代表大会常务委员会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中带有全局性、根本性、长远性，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项。
直接适用与事项核对
-/
def check_f9c78d68042c_2 : Rule :=
  ⟨none, "省人民代表大会常务委员会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中带有全局性、根本性、长远性，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_f9c78d68042c_2 (e : Evidence) :
    review check_f9c78d68042c_2 e = expected check_f9c78d68042c_2 ↔ applies check_f9c78d68042c_2 e :=
  conclusion_iff check_f9c78d68042c_2 e
example : tests check_f9c78d68042c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第六条（节选）　乡镇（街道）行政审批工作参照本条例规定执行。
参照执行与事项核对
-/
def check_cf896130120c_6 : Rule :=
  ⟨none, "乡镇（街道）行政审批工作", .byReference, "本条例规定执行", false⟩
theorem rule_cf896130120c_6 (e : Evidence) :
    review check_cf896130120c_6 e = expected check_cf896130120c_6 ↔ applies check_cf896130120c_6 e :=
  conclusion_iff check_cf896130120c_6 e
example : tests check_cf896130120c_6 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第三条（节选）　凡本省行政区域内体育设施的建设和使用管理，均适用本条例。
直接适用与事项核对
-/
def check_d0ae82183e88_3 : Rule :=
  ⟨none, "凡本省行政区域内体育设施的建设和使用管理", .direct, "本条例", false⟩
theorem rule_d0ae82183e88_3 (e : Evidence) :
    review check_d0ae82183e88_3 e = expected check_d0ae82183e88_3 ↔ applies check_d0ae82183e88_3 e :=
  conclusion_iff check_d0ae82183e88_3 e
example : tests check_d0ae82183e88_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第三十六条（节选）　实行独立核算的村民小组（原生产队）的集体资产管理，参照本条例执行。
参照执行与事项核对
-/
def check_42084d06dd79_36 : Rule :=
  ⟨none, "实行独立核算的村民小组（原生产队）的集体资产管理", .byReference, "本条例执行", false⟩
theorem rule_42084d06dd79_36 (e : Evidence) :
    review check_42084d06dd79_36 e = expected check_42084d06dd79_36 ↔ applies check_42084d06dd79_36 e :=
  conclusion_iff check_42084d06dd79_36 e
example : tests check_42084d06dd79_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第二条（节选）　凡在本省行政区域内的经营者，均适用本条例。
直接适用与事项核对
-/
def check_6cd6b81ec9d7_2 : Rule :=
  ⟨some "凡在本省行政区域内", "的经营者", .direct, "本条例", false⟩
theorem rule_6cd6b81ec9d7_2 (e : Evidence) :
    review check_6cd6b81ec9d7_2 e = expected check_6cd6b81ec9d7_2 ↔ applies check_6cd6b81ec9d7_2 e :=
  conclusion_iff check_6cd6b81ec9d7_2 e
example : tests check_6cd6b81ec9d7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第三十三条（节选）　省级国家机关同本省选出的全国人民代表大会代表的联系适用本办法。
直接适用与事项核对
-/
def check_595d2e57a812_33 : Rule :=
  ⟨none, "省级国家机关同本省选出的全国人民代表大会代表的联系", .direct, "本办法", false⟩
theorem rule_595d2e57a812_33 (e : Evidence) :
    review check_595d2e57a812_33 e = expected check_595d2e57a812_33 ↔ applies check_595d2e57a812_33 e :=
  conclusion_iff check_595d2e57a812_33 e
example : tests check_595d2e57a812_33 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第二条（节选）　本条例适用于对河北省国民经济和社会发展计划的编制、初步审查、审查和批准、执行情况监督、调整方案审查和批准，以及重大经济事项监督等活动。
直接适用与事项核对
-/
def check_d0deee9a156b_2 : Rule :=
  ⟨none, "对河北省国民经济和社会发展计划的编制、初步审查、审查和批准、执行情况监督、调整方案审查和批准，以及重大经济事项监督等活动", .direct, "本条例", false⟩
theorem rule_d0deee9a156b_2 (e : Evidence) :
    review check_d0deee9a156b_2 e = expected check_d0deee9a156b_2 ↔ applies check_d0deee9a156b_2 e :=
  conclusion_iff check_d0deee9a156b_2 e
example : tests check_d0deee9a156b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第五十二条（节选）　各设区的市、县级人民代表大会及其常务委员会的计划审查监督工作，可以参照本条例执行。
可选参照与事项核对
-/
def check_d0deee9a156b_52 : Rule :=
  ⟨none, "各设区的市、县级人民代表大会及其常务委员会的计划审查监督工作", .optional, "本条例执行", false⟩
theorem rule_d0deee9a156b_52 (e : Evidence) :
    review check_d0deee9a156b_52 e = expected check_d0deee9a156b_52 ↔ applies check_d0deee9a156b_52 e :=
  conclusion_iff check_d0deee9a156b_52 e
example : tests check_d0deee9a156b_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第五十一条（节选）　香港、澳门特别行政区、台湾地区和外国的投资者在我省投资进行地质勘查的，适用本条例。
直接适用与事项核对
-/
def check_edd9a7f1d50c_51 : Rule :=
  ⟨none, "香港、澳门特别行政区、台湾地区和外国的投资者在我省投资进行地质勘查的", .direct, "本条例", false⟩
theorem rule_edd9a7f1d50c_51 (e : Evidence) :
    review check_edd9a7f1d50c_51 e = expected check_edd9a7f1d50c_51 ↔ applies check_edd9a7f1d50c_51 e :=
  conclusion_iff check_edd9a7f1d50c_51 e
example : tests check_edd9a7f1d50c_51 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第二条（节选）　本省城市规划区内地下管网的规划、建设、运行维护及其信息档案管理，适用本条例。
直接适用与事项核对
-/
def check_18369956bb4f_2 : Rule :=
  ⟨some "本省城市规划区内", "地下管网的规划、建设、运行维护及其信息档案管理", .direct, "本条例", false⟩
theorem rule_18369956bb4f_2 (e : Evidence) :
    review check_18369956bb4f_2 e = expected check_18369956bb4f_2 ↔ applies check_18369956bb4f_2 e :=
  conclusion_iff check_18369956bb4f_2 e
example : tests check_18369956bb4f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第五十八条（节选）　其他建制镇参照本条例的规定执行。
参照执行与事项核对
-/
def check_18369956bb4f_58 : Rule :=
  ⟨none, "其他建制镇", .byReference, "本条例的规定执行", false⟩
theorem rule_18369956bb4f_58 (e : Evidence) :
    review check_18369956bb4f_58 e = expected check_18369956bb4f_58 ↔ applies check_18369956bb4f_58 e :=
  conclusion_iff check_18369956bb4f_58 e
example : tests check_18369956bb4f_58 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第七十一条（节选）　非学历教育培训机构的安全工作，参照本条例执行。
参照执行与事项核对
-/
def check_e731cc5329d4_71 : Rule :=
  ⟨none, "非学历教育培训机构的安全工作", .byReference, "本条例执行", false⟩
theorem rule_e731cc5329d4_71 (e : Evidence) :
    review check_e731cc5329d4_71 e = expected check_e731cc5329d4_71 ↔ applies check_e731cc5329d4_71 e :=
  conclusion_iff check_e731cc5329d4_71 e
example : tests check_e731cc5329d4_71 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第二十六条（节选）　香港、澳门特别行政区同胞及其眷属和外籍华人具有中国国籍的眷属在本省行政区域内合法权益的保护，参照本办法执行。
参照执行与事项核对
-/
def check_5f2a07c0d2c5_26 : Rule :=
  ⟨none, "香港、澳门特别行政区同胞及其眷属和外籍华人具有中国国籍的眷属在本省行政区域内合法权益的保护", .byReference, "本办法执行", false⟩
theorem rule_5f2a07c0d2c5_26 (e : Evidence) :
    review check_5f2a07c0d2c5_26 e = expected check_5f2a07c0d2c5_26 ↔ applies check_5f2a07c0d2c5_26 e :=
  conclusion_iff check_5f2a07c0d2c5_26 e
example : tests check_5f2a07c0d2c5_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第二条（节选）　本办法适用于本省和本省行政区域内的各级各类学校、其他教育机构中从事教育教学工作的教师以及学校中具备教师资格、具有教师职务、担负教育教学工作的管理人员或者其他专业技术人员。
直接适用与事项核对
-/
def check_63b1c111e238_2 : Rule :=
  ⟨none, "本省和本省行政区域内的各级各类学校、其他教育机构中从事教育教学工作的教师以及学校中具备教师资格、具有教师职务、担负教育教学工作的管理人员或者其他专业技术人员", .direct, "本办法", false⟩
theorem rule_63b1c111e238_2 (e : Evidence) :
    review check_63b1c111e238_2 e = expected check_63b1c111e238_2 ↔ applies check_63b1c111e238_2 e :=
  conclusion_iff check_63b1c111e238_2 e
example : tests check_63b1c111e238_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第四十二条（节选）　学校和其他教育机构中的教育教学辅助人员，可以参照本办法的有关规定执行。
可选参照与事项核对
-/
def check_63b1c111e238_42 : Rule :=
  ⟨none, "学校和其他教育机构中的教育教学辅助人员", .optional, "本办法的有关规定执行", true⟩
theorem rule_63b1c111e238_42 (e : Evidence) :
    review check_63b1c111e238_42 e = expected check_63b1c111e238_42 ↔ applies check_63b1c111e238_42 e :=
  conclusion_iff check_63b1c111e238_42 e
example : tests check_63b1c111e238_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .unused, .pending] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第二条（节选）　凡在本省行政区域内从事矿山地质勘探、矿山设计、建设、开采等活动，适用本办法。
直接适用与事项核对
-/
def check_c27ae4528192_2 : Rule :=
  ⟨some "凡在本省行政区域内", "从事矿山地质勘探、矿山设计、建设、开采等活动", .direct, "本办法", false⟩
theorem rule_c27ae4528192_2 (e : Evidence) :
    review check_c27ae4528192_2 e = expected check_c27ae4528192_2 ↔ applies check_c27ae4528192_2 e :=
  conclusion_iff check_c27ae4528192_2 e
example : tests check_c27ae4528192_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第二十九条（节选）　依法注册或者登记的社会养老机构开展社会养老服务，参照本条例执行。
参照执行与事项核对
-/
def check_4a5cec0e75f6_29 : Rule :=
  ⟨none, "依法注册或者登记的社会养老机构开展社会养老服务", .byReference, "本条例执行", false⟩
theorem rule_4a5cec0e75f6_29 (e : Evidence) :
    review check_4a5cec0e75f6_29 e = expected check_4a5cec0e75f6_29 ↔ applies check_4a5cec0e75f6_29 e :=
  conclusion_iff check_4a5cec0e75f6_29 e
example : tests check_4a5cec0e75f6_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第六十六条（节选）　抢险救灾及其他临时性房屋建筑和农民自建低层住宅的建筑活动，不适用本条例。
排除适用与事项核对
-/
def check_71241f330ea1_66 : Rule :=
  ⟨none, "抢险救灾及其他临时性房屋建筑和农民自建低层住宅的建筑活动", .exclude, "本条例", false⟩
theorem rule_71241f330ea1_66 (e : Evidence) :
    review check_71241f330ea1_66 e = expected check_71241f330ea1_66 ↔ applies check_71241f330ea1_66 e :=
  conclusion_iff check_71241f330ea1_66 e
example : tests check_71241f330ea1_66 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第四十九条（节选）　志愿服务组织以外的其他组织和个人开展志愿服务的，参照本条例执行。
参照执行与事项核对
-/
def check_7e0768fe959d_49 : Rule :=
  ⟨none, "志愿服务组织以外的其他组织和个人开展志愿服务的", .byReference, "本条例执行", false⟩
theorem rule_7e0768fe959d_49 (e : Evidence) :
    review check_7e0768fe959d_49 e = expected check_7e0768fe959d_49 ↔ applies check_7e0768fe959d_49 e :=
  conclusion_iff check_7e0768fe959d_49 e
example : tests check_7e0768fe959d_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第二条（节选）　本条例适用于公民、法人或者其他组织在本省行政区域内从事的技术开发、技术转让、技术许可、技术咨询、技术服务等技术交易活动以及技术交易服务活动。
直接适用与事项核对
-/
def check_e3ca36c8df5f_2 : Rule :=
  ⟨none, "公民、法人或者其他组织在本省行政区域内从事的技术开发、技术转让、技术许可、技术咨询、技术服务等技术交易活动以及技术交易服务活动", .direct, "本条例", false⟩
theorem rule_e3ca36c8df5f_2 (e : Evidence) :
    review check_e3ca36c8df5f_2 e = expected check_e3ca36c8df5f_2 ↔ applies check_e3ca36c8df5f_2 e :=
  conclusion_iff check_e3ca36c8df5f_2 e
example : tests check_e3ca36c8df5f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第二条（节选）　本条例适用于村庄、集镇规划建设管理和县城、设市城市建成区以外建制镇的建设管理。
直接适用与事项核对
-/
def check_b963c3a0416f_2 : Rule :=
  ⟨none, "村庄、集镇规划建设管理和县城、设市城市建成区以外建制镇的建设管理", .direct, "本条例", false⟩
theorem rule_b963c3a0416f_2 (e : Evidence) :
    review check_b963c3a0416f_2 e = expected check_b963c3a0416f_2 ↔ applies check_b963c3a0416f_2 e :=
  conclusion_iff check_b963c3a0416f_2 e
example : tests check_b963c3a0416f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第二条（节选）　本条例适用于本省管辖的水库、河道、渠道、洼淀、分蓄滞洪区、堤坝、海堤、水闸、闸桥、机井、排灌站、输排水管路、水电站等水利工程及其附属设施。
直接适用与事项核对
-/
def check_7c2b09fcee1e_2 : Rule :=
  ⟨none, "本省管辖的水库、河道、渠道、洼淀、分蓄滞洪区、堤坝、海堤、水闸、闸桥、机井、排灌站、输排水管路、水电站等水利工程及其附属设施", .direct, "本条例", false⟩
theorem rule_7c2b09fcee1e_2 (e : Evidence) :
    review check_7c2b09fcee1e_2 e = expected check_7c2b09fcee1e_2 ↔ applies check_7c2b09fcee1e_2 e :=
  conclusion_iff check_7c2b09fcee1e_2 e
example : tests check_7c2b09fcee1e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第七十一条（节选）　农民购买、使用直接用于农业生产的生产资料，或者接受直接为农业生产提供的服务，参照本条例执行。
参照执行与事项核对
-/
def check_e832468b6ebf_71 : Rule :=
  ⟨none, "农民购买、使用直接用于农业生产的生产资料，或者接受直接为农业生产提供的服务", .byReference, "本条例执行", false⟩
theorem rule_e832468b6ebf_71 (e : Evidence) :
    review check_e832468b6ebf_71 e = expected check_e832468b6ebf_71 ↔ applies check_e832468b6ebf_71 e :=
  conclusion_iff check_e832468b6ebf_71 e
example : tests check_e832468b6ebf_71 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第二条（节选）　本省辖区内渔业船舶的制造、改造、维修、使用、管理以及渔业港口的服务保障等活动，适用本条例。
直接适用与事项核对
-/
def check_aadfa7586b43_2 : Rule :=
  ⟨some "本省辖区内", "渔业船舶的制造、改造、维修、使用、管理以及渔业港口的服务保障等活动", .direct, "本条例", false⟩
theorem rule_aadfa7586b43_2 (e : Evidence) :
    review check_aadfa7586b43_2 e = expected check_aadfa7586b43_2 ↔ applies check_aadfa7586b43_2 e :=
  conclusion_iff check_aadfa7586b43_2 e
example : tests check_aadfa7586b43_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第二条（节选）　本省港口污染防治及其监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_abfd3a490c9c_2 : Rule :=
  ⟨none, "本省港口污染防治及其监督管理活动", .direct, "本条例", false⟩
theorem rule_abfd3a490c9c_2 (e : Evidence) :
    review check_abfd3a490c9c_2 e = expected check_abfd3a490c9c_2 ↔ applies check_abfd3a490c9c_2 e :=
  conclusion_iff check_abfd3a490c9c_2 e
example : tests check_abfd3a490c9c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第五十四条（节选）　旅游码头污染防治参照本条例规定执行。
参照执行与事项核对
-/
def check_abfd3a490c9c_54 : Rule :=
  ⟨none, "旅游码头污染防治", .byReference, "本条例规定执行", false⟩
theorem rule_abfd3a490c9c_54 (e : Evidence) :
    review check_abfd3a490c9c_54 e = expected check_abfd3a490c9c_54 ↔ applies check_abfd3a490c9c_54 e :=
  conclusion_iff check_abfd3a490c9c_54 e
example : tests check_abfd3a490c9c_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第二条（节选）　本条例适用于本省行政区域内燃气规划建设、供气保障、经营服务、使用和安全管理等活动。
直接适用与事项核对
-/
def check_b321c6bf1871_2 : Rule :=
  ⟨some "本省行政区域内", "燃气规划建设、供气保障、经营服务、使用和安全管理等活动", .direct, "本条例", false⟩
theorem rule_b321c6bf1871_2 (e : Evidence) :
    review check_b321c6bf1871_2 e = expected check_b321c6bf1871_2 ↔ applies check_b321c6bf1871_2 e :=
  conclusion_iff check_b321c6bf1871_2 e
example : tests check_b321c6bf1871_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第二条（节选）　本条例适用于本省行政区域。
直接适用与事项核对
-/
def check_993d59fb52a0_2 : Rule :=
  ⟨none, "本省行政区域", .direct, "本条例", false⟩
theorem rule_993d59fb52a0_2 (e : Evidence) :
    review check_993d59fb52a0_2 e = expected check_993d59fb52a0_2 ↔ applies check_993d59fb52a0_2 e :=
  conclusion_iff check_993d59fb52a0_2 e
example : tests check_993d59fb52a0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第二条（节选）　本省从事科学技术研究与开发、技术创新与应用、成果转化与推广、人才培养与引进、科学技术普及与交流合作以及相关管理与服务等活动，适用本条例。
直接适用与事项核对
-/
def check_cbd3cffa2f55_2 : Rule :=
  ⟨none, "本省从事科学技术研究与开发、技术创新与应用、成果转化与推广、人才培养与引进、科学技术普及与交流合作以及相关管理与服务等活动", .direct, "本条例", false⟩
theorem rule_cbd3cffa2f55_2 (e : Evidence) :
    review check_cbd3cffa2f55_2 e = expected check_cbd3cffa2f55_2 ↔ applies check_cbd3cffa2f55_2 e :=
  conclusion_iff check_cbd3cffa2f55_2 e
example : tests check_cbd3cffa2f55_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第二条（节选）　本省行政区域内现代国民教育以外各级各类有组织的教育培训活动，适用本条例。
直接适用与事项核对
-/
def check_1b439d67e303_2 : Rule :=
  ⟨some "本省行政区域内", "现代国民教育以外各级各类有组织的教育培训活动", .direct, "本条例", false⟩
theorem rule_1b439d67e303_2 (e : Evidence) :
    review check_1b439d67e303_2 e = expected check_1b439d67e303_2 ↔ applies check_1b439d67e303_2 e :=
  conclusion_iff check_1b439d67e303_2 e
example : tests check_1b439d67e303_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第二十六条（节选）　设区市人民政府确定的重点建设项目的稽察，参照本条例执行。
参照执行与事项核对
-/
def check_a0af615bae36_26 : Rule :=
  ⟨none, "设区市人民政府确定的重点建设项目的稽察", .byReference, "本条例执行", false⟩
theorem rule_a0af615bae36_26 (e : Evidence) :
    review check_a0af615bae36_26 e = expected check_a0af615bae36_26 ↔ applies check_a0af615bae36_26 e :=
  conclusion_iff check_a0af615bae36_26 e
example : tests check_a0af615bae36_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第三十五条（节选）　因应对暴雨、洪水灾害等造成的城市内涝和其他极端天气采取的避险人员转移，参照本条例执行。
参照执行与事项核对
-/
def check_959df57371de_35 : Rule :=
  ⟨none, "因应对暴雨、洪水灾害等造成的城市内涝和其他极端天气采取的避险人员转移", .byReference, "本条例执行", false⟩
theorem rule_959df57371de_35 (e : Evidence) :
    review check_959df57371de_35 e = expected check_959df57371de_35 ↔ applies check_959df57371de_35 e :=
  conclusion_iff check_959df57371de_35 e
example : tests check_959df57371de_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第五十二条（节选）　乡、民族乡、镇人民代表大会的预算审查监督，参照本条例执行。
参照执行与事项核对
-/
def check_7de628630cf4_52 : Rule :=
  ⟨none, "乡、民族乡、镇人民代表大会的预算审查监督", .byReference, "本条例执行", false⟩
theorem rule_7de628630cf4_52 (e : Evidence) :
    review check_7de628630cf4_52 e = expected check_7de628630cf4_52 ↔ applies check_7de628630cf4_52 e :=
  conclusion_iff check_7de628630cf4_52 e
example : tests check_7de628630cf4_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第二条（节选）　衡水湖保护区域的规划与管控、资源保护、污染防治、生态修复及其相关监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_98953e5f8e97_2 : Rule :=
  ⟨none, "衡水湖保护区域的规划与管控、资源保护、污染防治、生态修复及其相关监督管理等活动", .direct, "本条例", false⟩
theorem rule_98953e5f8e97_2 (e : Evidence) :
    review check_98953e5f8e97_2 e = expected check_98953e5f8e97_2 ↔ applies check_98953e5f8e97_2 e :=
  conclusion_iff check_98953e5f8e97_2 e
example : tests check_98953e5f8e97_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
