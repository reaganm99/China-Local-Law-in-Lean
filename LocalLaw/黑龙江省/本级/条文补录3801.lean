import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《黑龙江省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba
原文节选
第十三条（节选）　常务委员会组成人员在常务委员会的各种会议上，应当遵守议事规则和其他有关规定。
遵守执行核对
-/
def check_f951edc41cab_13 : Rule := ⟨"常务委员会组成人员在常务委员会的各种会议上，", none, .observe, "议事规则和其他有关规定",
    "议事规则和其他有关规定", [], none⟩
theorem rule_f951edc41cab_13 (e : Evidence) :
    review check_f951edc41cab_13 e = .unmet ↔ gap check_f951edc41cab_13 e :=
  gap_iff check_f951edc41cab_13 e
example : tests check_f951edc41cab_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第三条（节选）　物业管理应当坚持党委领导、政府主导、居民自治、多方参与、专业服务、行业自律的原则。
原则适用核对
-/
def check_e2ed5c52b1e0_3 : Rule := ⟨"物业管理", none, .principle, "党委领导、政府主导、居民自治、多方参与、专业服务、行业自律的原则",
    "党委领导、政府主导、居民自治、多方参与、专业服务、行业自律的原则", [], none⟩
theorem rule_e2ed5c52b1e0_3 (e : Evidence) :
    review check_e2ed5c52b1e0_3 e = .unmet ↔ gap check_e2ed5c52b1e0_3 e :=
  gap_iff check_e2ed5c52b1e0_3 e
example : tests check_e2ed5c52b1e0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第四条（节选）　凡在本省行政区域内从事体育经营活动及其管理的单位和个人均应当遵守本条例。
遵守执行核对
-/
def check_cb96892ab8e8_4 : Rule := ⟨"凡在本省行政区域内从事体育经营活动及其管理的单位和个人均", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_cb96892ab8e8_4 (e : Evidence) :
    review check_cb96892ab8e8_4 e = .unmet ↔ gap check_cb96892ab8e8_4 e :=
  gap_iff check_cb96892ab8e8_4 e
example : tests check_cb96892ab8e8_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第二十四条（节选）　水泥生产企业新建、扩建或者改建的水泥生产项目，应当按照百分之七十以上散装率的标准进行设计和同步建设；
依规办理核对
-/
def check_7511d632e827_24 : Rule := ⟨"水泥生产企业新建、扩建或者改建的水泥生产项目，", none, .applyRule, "百分之七十以上散装率的标准",
    "百分之七十以上散装率的标准", [], some "进行设计和同步建设"⟩
theorem rule_7511d632e827_24 (e : Evidence) :
    review check_7511d632e827_24 e = .unmet ↔ gap check_7511d632e827_24 e :=
  gap_iff check_7511d632e827_24 e
example : tests check_7511d632e827_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第二条（节选）　在本省行政区域内从事与义务植树有关的活动应当遵守本条例。
遵守执行核对
-/
def check_b4b01a578af5_2 : Rule := ⟨"在本省行政区域内从事与义务植树有关的活动", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b4b01a578af5_2 (e : Evidence) :
    review check_b4b01a578af5_2 e = .unmet ↔ gap check_b4b01a578af5_2 e :=
  gap_iff check_b4b01a578af5_2 e
example : tests check_b4b01a578af5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第三条（节选）　在本省行政区域内从事农村可再生能源开发利用以及管理活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_fbffbd5cd8bd_3 : Rule := ⟨"在本省行政区域内从事农村可再生能源开发利用以及管理活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fbffbd5cd8bd_3 (e : Evidence) :
    review check_fbffbd5cd8bd_3 e = .unmet ↔ gap check_fbffbd5cd8bd_3 e :=
  gap_iff check_fbffbd5cd8bd_3 e
example : tests check_fbffbd5cd8bd_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第二条（节选）　本省行政区域内预防和查处窃电行为的行政机关、司法机关和供电企业以及与预防和查处窃电工作有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_ad98c66443ab_2 : Rule := ⟨"本省行政区域内预防和查处窃电行为的行政机关、司法机关和供电企业以及与预防和查处窃电工作有关的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ad98c66443ab_2 (e : Evidence) :
    review check_ad98c66443ab_2 e = .unmet ↔ gap check_ad98c66443ab_2 e :=
  gap_iff check_ad98c66443ab_2 e
example : tests check_ad98c66443ab_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第二条（节选）　在本省行政区域内制定、实施和修改城乡规划，在规划区内进行建设活动及其监督管理，应当遵守本条例。
遵守执行核对
-/
def check_2f5df1a2147b_2 : Rule := ⟨"在本省行政区域内制定、实施和修改城乡规划，在规划区内进行建设活动及其监督管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2f5df1a2147b_2 (e : Evidence) :
    review check_2f5df1a2147b_2 e = .unmet ↔ gap check_2f5df1a2147b_2 e :=
  gap_iff check_2f5df1a2147b_2 e
example : tests check_2f5df1a2147b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第二条（节选）　在本省城市规划区及其他实行城市化管理的地区内从事供热规划、建设、经营、管理的单位、个人和热用户，应当遵守本条例。
遵守执行核对
-/
def check_4e963ceef32e_2 : Rule := ⟨"在本省城市规划区及其他实行城市化管理的地区内从事供热规划、建设、经营、管理的单位、个人和热用户，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4e963ceef32e_2 (e : Evidence) :
    review check_4e963ceef32e_2 e = .unmet ↔ gap check_4e963ceef32e_2 e :=
  gap_iff check_4e963ceef32e_2 e
example : tests check_4e963ceef32e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第二条（节选）　在本省行政区域内县级以上人民政府所在地的城市规划区内和其他实行城市化管理的地区内，一切单位和个人都应当遵守本条例。
遵守执行核对
-/
def check_0de4efdd2590_2 : Rule := ⟨"在本省行政区域内县级以上人民政府所在地的城市规划区内和其他实行城市化管理的地区内，一切单位和个人都", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0de4efdd2590_2 (e : Evidence) :
    review check_0de4efdd2590_2 e = .unmet ↔ gap check_0de4efdd2590_2 e :=
  gap_iff check_0de4efdd2590_2 e
example : tests check_0de4efdd2590_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位、民办非企业单位、个体经济组织、城乡基层群众自治组织和公民，应当遵守本办法。
遵守执行核对
-/
def check_2e9ac0e0265f_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位、民办非企业单位、个体经济组织、城乡基层群众自治组织和公民，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_2e9ac0e0265f_2 (e : Evidence) :
    review check_2e9ac0e0265f_2 e = .unmet ↔ gap check_2e9ac0e0265f_2 e :=
  gap_iff check_2e9ac0e0265f_2 e
example : tests check_2e9ac0e0265f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第二十三条（节选）　安装防雷电装置必须符合国务院气象主管机构规定的使用要求。
符合要求核对
-/
def check_7e0b5c96dda3_23 : Rule := ⟨"安装防雷电装置", none, .matchRule, "国务院气象主管机构规定的使用要求",
    "国务院气象主管机构规定的使用要求", [], none⟩
theorem rule_7e0b5c96dda3_23 (e : Evidence) :
    review check_7e0b5c96dda3_23 e = .unmet ↔ gap check_7e0b5c96dda3_23 e :=
  gap_iff check_7e0b5c96dda3_23 e
example : tests check_7e0b5c96dda3_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第二条（节选）　本省辖区内从事防洪和一切与防洪有关的活动，应当遵守本条例。
遵守执行核对
-/
def check_d2e42380659c_2 : Rule := ⟨"本省辖区内从事防洪和一切与防洪有关的活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d2e42380659c_2 (e : Evidence) :
    review check_d2e42380659c_2 e = .unmet ↔ gap check_d2e42380659c_2 e :=
  gap_iff check_d2e42380659c_2 e
example : tests check_d2e42380659c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第十七条（节选）　招标投标活动应当符合公平竞争的有关规定。
符合要求核对
-/
def check_ad3088d52116_17 : Rule := ⟨"招标投标活动", none, .matchRule, "公平竞争的有关规定",
    "公平竞争的有关规定", [], none⟩
theorem rule_ad3088d52116_17 (e : Evidence) :
    review check_ad3088d52116_17 e = .unmet ↔ gap check_ad3088d52116_17 e :=
  gap_iff check_ad3088d52116_17 e
example : tests check_ad3088d52116_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第三条（节选）　在本省行政区域内从事勘察、设计和施工图审查活动，以及对其进行监督管理，均应当遵守本条例。
遵守执行核对
-/
def check_c2c080fa5a85_3 : Rule := ⟨"在本省行政区域内从事勘察、设计和施工图审查活动，以及对其进行监督管理，均", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c2c080fa5a85_3 (e : Evidence) :
    review check_c2c080fa5a85_3 e = .unmet ↔ gap check_c2c080fa5a85_3 e :=
  gap_iff check_c2c080fa5a85_3 e
example : tests check_c2c080fa5a85_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第二条（节选）　凡在本省行政区域内从事建设工程的新建、扩建、改建以及建设工程质量监督管理活动，应当遵守本条例。
遵守执行核对
-/
def check_751d72f078e2_2 : Rule := ⟨"凡在本省行政区域内从事建设工程的新建、扩建、改建以及建设工程质量监督管理活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_751d72f078e2_2 (e : Evidence) :
    review check_751d72f078e2_2 e = .unmet ↔ gap check_751d72f078e2_2 e :=
  gap_iff check_751d72f078e2_2 e
example : tests check_751d72f078e2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第三十八条（节选）　开展国际档案交流合作应当遵守外事工作有关规定。
遵守执行核对
-/
def check_ed81c7c294a7_38 : Rule := ⟨"开展国际档案交流合作", none, .observe, "外事工作有关规定",
    "外事工作有关规定", [], none⟩
theorem rule_ed81c7c294a7_38 (e : Evidence) :
    review check_ed81c7c294a7_38 e = .unmet ↔ gap check_ed81c7c294a7_38 e :=
  gap_iff check_ed81c7c294a7_38 e
example : tests check_ed81c7c294a7_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第三条（节选）　本省行政区域内的任何组织和个人均应当遵守本条例。
遵守执行核对
-/
def check_2faecfb8e650_3 : Rule := ⟨"本省行政区域内的任何组织和个人均", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2faecfb8e650_3 (e : Evidence) :
    review check_2faecfb8e650_3 e = .unmet ↔ gap check_2faecfb8e650_3 e :=
  gap_iff check_2faecfb8e650_3 e
example : tests check_2faecfb8e650_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第二条（节选）　在本省行政区域内从事气象信息服务及相关监督管理活动，应当遵守本条例。
遵守执行核对
-/
def check_c50aadf5543a_2 : Rule := ⟨"在本省行政区域内从事气象信息服务及相关监督管理活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c50aadf5543a_2 (e : Evidence) :
    review check_c50aadf5543a_2 e = .unmet ↔ gap check_c50aadf5543a_2 e :=
  gap_iff check_c50aadf5543a_2 e
example : tests check_c50aadf5543a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第三条（节选）　气象信息服务应当遵循公益性为主、公益性与市场化经营相结合的原则。
原则适用核对
-/
def check_c50aadf5543a_3 : Rule := ⟨"气象信息服务", none, .principle, "公益性为主、公益性与市场化经营相结合的原则",
    "公益性为主、公益性与市场化经营相结合的原则", [], none⟩
theorem rule_c50aadf5543a_3 (e : Evidence) :
    review check_c50aadf5543a_3 e = .unmet ↔ gap check_c50aadf5543a_3 e :=
  gap_iff check_c50aadf5543a_3 e
example : tests check_c50aadf5543a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第二条（节选）　在本省行政区域内水域开展水上搜寻救助活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_918676760e8d_2 : Rule := ⟨"在本省行政区域内水域开展水上搜寻救助活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_918676760e8d_2 (e : Evidence) :
    review check_918676760e8d_2 e = .unmet ↔ gap check_918676760e8d_2 e :=
  gap_iff check_918676760e8d_2 e
example : tests check_918676760e8d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第二条（节选）　本省行政区域内从事水土保持及相关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_6a7349b3b443_2 : Rule := ⟨"本省行政区域内从事水土保持及相关活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6a7349b3b443_2 (e : Evidence) :
    review check_6a7349b3b443_2 e = .unmet ↔ gap check_6a7349b3b443_2 e :=
  gap_iff check_6a7349b3b443_2 e
example : tests check_6a7349b3b443_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第二条（节选）　在本省行政区域内从事测绘地理信息活动，应当遵守本条例。
遵守执行核对
-/
def check_e6885318f8d5_2 : Rule := ⟨"在本省行政区域内从事测绘地理信息活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e6885318f8d5_2 (e : Evidence) :
    review check_e6885318f8d5_2 e = .unmet ↔ gap check_e6885318f8d5_2 e :=
  gap_iff check_e6885318f8d5_2 e
example : tests check_e6885318f8d5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第三条（节选）　在本省行政管辖区内从事清真食品生产、经营、管理以及相关的活动均应当遵守本条例。
遵守执行核对
-/
def check_08b29f66ad82_3 : Rule := ⟨"在本省行政管辖区内从事清真食品生产、经营、管理以及相关的活动均", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_08b29f66ad82_3 (e : Evidence) :
    review check_08b29f66ad82_3 e = .unmet ↔ gap check_08b29f66ad82_3 e :=
  gap_iff check_08b29f66ad82_3 e
example : tests check_08b29f66ad82_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第二条（节选）　在本省辖区内勘查、开采矿产资源，必须遵守本条例。
遵守执行核对
-/
def check_0ec45ceee83f_2 : Rule := ⟨"在本省辖区内勘查、开采矿产资源，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0ec45ceee83f_2 (e : Evidence) :
    review check_0ec45ceee83f_2 e = .unmet ↔ gap check_0ec45ceee83f_2 e :=
  gap_iff check_0ec45ceee83f_2 e
example : tests check_0ec45ceee83f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第四条（节选）　勘查、开采矿产资源必须遵守有关环境保护、森林资源保护、地质灾害防治、水土保持、土地复垦和矿山安全的法律、法规。
遵守执行核对
-/
def check_0ec45ceee83f_4 : Rule := ⟨"勘查、开采矿产资源", none, .observe, "有关环境保护、森林资源保护、地质灾害防治、水土保持、土地复垦和矿山安全的法律、法规",
    "有关环境保护、森林资源保护、地质灾害防治、水土保持、土地复垦和矿山安全的法律、法规", [], none⟩
theorem rule_0ec45ceee83f_4 (e : Evidence) :
    review check_0ec45ceee83f_4 e = .unmet ↔ gap check_0ec45ceee83f_4 e :=
  gap_iff check_0ec45ceee83f_4 e
example : tests check_0ec45ceee83f_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第二条（节选）　在本省行政区域内从事耕地保护和利用等活动，应当遵守本条例。
遵守执行核对
-/
def check_cb770fcd9e39_2 : Rule := ⟨"在本省行政区域内从事耕地保护和利用等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_cb770fcd9e39_2 (e : Evidence) :
    review check_cb770fcd9e39_2 e = .unmet ↔ gap check_cb770fcd9e39_2 e :=
  gap_iff check_cb770fcd9e39_2 e
example : tests check_cb770fcd9e39_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第四条（节选）　耕地保护和利用，应当遵循科学规划、量质并重、用养兼顾、建管结合、综合整治的原则。
原则适用核对
-/
def check_cb770fcd9e39_4 : Rule := ⟨"耕地保护和利用，", none, .principle, "科学规划、量质并重、用养兼顾、建管结合、综合整治的原则",
    "科学规划、量质并重、用养兼顾、建管结合、综合整治的原则", [], none⟩
theorem rule_cb770fcd9e39_4 (e : Evidence) :
    review check_cb770fcd9e39_4 e = .unmet ↔ gap check_cb770fcd9e39_4 e :=
  gap_iff check_cb770fcd9e39_4 e
example : tests check_cb770fcd9e39_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第二条（节选）　任何组织或者个人在边境地区通行、从事生产经营或者其他活动，应当遵守本条例。
遵守执行核对
-/
def check_745591c921d2_2 : Rule := ⟨"任何组织或者个人在边境地区通行、从事生产经营或者其他活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_745591c921d2_2 (e : Evidence) :
    review check_745591c921d2_2 e = .unmet ↔ gap check_745591c921d2_2 e :=
  gap_iff check_745591c921d2_2 e
example : tests check_745591c921d2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第二条（节选）　在本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_d3f68cd1e21b_2 : Rule := ⟨"在本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d3f68cd1e21b_2 (e : Evidence) :
    review check_d3f68cd1e21b_2 e = .unmet ↔ gap check_d3f68cd1e21b_2 e :=
  gap_iff check_d3f68cd1e21b_2 e
example : tests check_d3f68cd1e21b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第二条（节选）　在本省行政区域内从事土地沙化的预防、沙化土地的治理和开发利用活动，应当遵守本条例。
遵守执行核对
-/
def check_f772b2d3d01d_2 : Rule := ⟨"在本省行政区域内从事土地沙化的预防、沙化土地的治理和开发利用活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f772b2d3d01d_2 (e : Evidence) :
    review check_f772b2d3d01d_2 e = .unmet ↔ gap check_f772b2d3d01d_2 e :=
  gap_iff check_f772b2d3d01d_2 e
example : tests check_f772b2d3d01d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第三十四条（节选）　从事公益性治沙活动的单位和个人，应当按照当地人民政府林业或者其他行政主管部门的技术要求进行治理。
依规办理核对
-/
def check_f772b2d3d01d_34 : Rule := ⟨"从事公益性治沙活动的单位和个人，", none, .applyRule, "当地人民政府林业或者其他行政主管部门的技术要求",
    "当地人民政府林业或者其他行政主管部门的技术要求", [], some "进行治理"⟩
theorem rule_f772b2d3d01d_34 (e : Evidence) :
    review check_f772b2d3d01d_34 e = .unmet ↔ gap check_f772b2d3d01d_34 e :=
  gap_iff check_f772b2d3d01d_34 e
example : tests check_f772b2d3d01d_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
