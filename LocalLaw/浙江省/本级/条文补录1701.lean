import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第十二条（节选）　片区所在地设区的市、县（市、区）人民政府应当加强片区发展所需的资金、土地、人才等保障，
加强工作
-/
def check_908c937e56f6_12 : Rule := ⟨"片区所在地设区的市、县（市、区）人民政府", .strengthen, "片区发展所需的资金、土地、人才等保障"⟩
theorem rule_908c937e56f6_12 (e : Evidence) :
    review check_908c937e56f6_12 e = .missing ↔ gap check_908c937e56f6_12 e :=
  gap_iff check_908c937e56f6_12 e
example : tests check_908c937e56f6_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第三条（节选）　县级以上人民政府应当加强对专利工作的领导，
加强工作
-/
def check_22d3c53fcb99_3 : Rule := ⟨"县级以上人民政府", .strengthen, "对专利工作的领导"⟩
theorem rule_22d3c53fcb99_3 (e : Evidence) :
    review check_22d3c53fcb99_3 e = .missing ↔ gap check_22d3c53fcb99_3 e :=
  gap_iff check_22d3c53fcb99_3 e
example : tests check_22d3c53fcb99_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第三条（节选）　县级以上人民政府应当加强对中医药工作的领导，
加强工作
-/
def check_baf7d672ccde_3 : Rule := ⟨"县级以上人民政府", .strengthen, "对中医药工作的领导"⟩
theorem rule_baf7d672ccde_3 (e : Evidence) :
    review check_baf7d672ccde_3 e = .missing ↔ gap check_baf7d672ccde_3 e :=
  gap_iff check_baf7d672ccde_3 e
example : tests check_baf7d672ccde_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省乌溪江环境保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b
原文节选
第四条（节选）　省人民政府和乌溪江流域的市、县、区人民政府应当加强乌溪江环境保护工作的领导，
加强工作
-/
def check_dd9aa989e981_4 : Rule := ⟨"省人民政府和乌溪江流域的市、县、区人民政府", .strengthen, "乌溪江环境保护工作的领导"⟩
theorem rule_dd9aa989e981_4 (e : Evidence) :
    review check_dd9aa989e981_4 e = .missing ↔ gap check_dd9aa989e981_4 e :=
  gap_iff check_dd9aa989e981_4 e
example : tests check_dd9aa989e981_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第七十二条（节选）　省交通运输、税务等部门应当加强数字港航改革和多式联运信息互通体系建设，
加强工作
-/
def check_fd3f4ddfd8a6_72 : Rule := ⟨"省交通运输、税务等部门", .strengthen, "数字港航改革和多式联运信息互通体系建设"⟩
theorem rule_fd3f4ddfd8a6_72 (e : Evidence) :
    review check_fd3f4ddfd8a6_72 e = .missing ↔ gap check_fd3f4ddfd8a6_72 e :=
  gap_iff check_fd3f4ddfd8a6_72 e
example : tests check_fd3f4ddfd8a6_72 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第三条（节选）　县级以上人民政府应当加强对中小微企业发展促进工作的领导，
加强工作
-/
def check_11feac31dc92_3 : Rule := ⟨"县级以上人民政府", .strengthen, "对中小微企业发展促进工作的领导"⟩
theorem rule_11feac31dc92_3 (e : Evidence) :
    review check_11feac31dc92_3 e = .missing ↔ gap check_11feac31dc92_3 e :=
  gap_iff check_11feac31dc92_3 e
example : tests check_11feac31dc92_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第十四条（节选）　省科技主管部门及其他有关部门应当加强对各类科技中介服务机构的培育、引进，
加强工作
-/
def check_5ba7229fe39b_14 : Rule := ⟨"省科技主管部门及其他有关部门", .strengthen, "对各类科技中介服务机构的培育、引进"⟩
theorem rule_5ba7229fe39b_14 (e : Evidence) :
    review check_5ba7229fe39b_14 e = .missing ↔ gap check_5ba7229fe39b_14 e :=
  gap_iff check_5ba7229fe39b_14 e
example : tests check_5ba7229fe39b_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第五条（节选）　行政机关、综合行政服务机构应当加强对其工作人员的业务培训。
加强工作
-/
def check_75335300d542_5 : Rule := ⟨"行政机关、综合行政服务机构", .strengthen, "对其工作人员的业务培训"⟩
theorem rule_75335300d542_5 (e : Evidence) :
    review check_75335300d542_5 e = .missing ↔ gap check_75335300d542_5 e :=
  gap_iff check_75335300d542_5 e
example : tests check_75335300d542_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第十四条（节选）　省医疗保障主管部门应当加强对长期护理保险工作的规范和指导。
加强工作
-/
def check_52971fd3a364_14 : Rule := ⟨"省医疗保障主管部门", .strengthen, "对长期护理保险工作的规范和指导"⟩
theorem rule_52971fd3a364_14 (e : Evidence) :
    review check_52971fd3a364_14 e = .missing ↔ gap check_52971fd3a364_14 e :=
  gap_iff check_52971fd3a364_14 e
example : tests check_52971fd3a364_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第七条（节选）　行业协会、商会等社会组织应当加强自律管理，
加强工作
-/
def check_72fef06329bb_7 : Rule := ⟨"行业协会、商会等社会组织", .strengthen, "自律管理"⟩
theorem rule_72fef06329bb_7 (e : Evidence) :
    review check_72fef06329bb_7 e = .missing ↔ gap check_72fef06329bb_7 e :=
  gap_iff check_72fef06329bb_7 e
example : tests check_72fef06329bb_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第三十五条（节选）　设区的市、县（市）自然资源主管部门应当组织编制国土空间生态修复专项规划，
组织活动
-/
def check_60cad60d0f0b_35 : Rule := ⟨"设区的市、县（市）自然资源主管部门", .organize, "编制国土空间生态修复专项规划"⟩
theorem rule_60cad60d0f0b_35 (e : Evidence) :
    review check_60cad60d0f0b_35 e = .missing ↔ gap check_60cad60d0f0b_35 e :=
  gap_iff check_60cad60d0f0b_35 e
example : tests check_60cad60d0f0b_35 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第六十六条（节选）　自然资源主管部门应当加强对国土空间规划执行情况的监督检查，
加强工作
-/
def check_60cad60d0f0b_66 : Rule := ⟨"自然资源主管部门", .strengthen, "对国土空间规划执行情况的监督检查"⟩
theorem rule_60cad60d0f0b_66 (e : Evidence) :
    review check_60cad60d0f0b_66 e = .missing ↔ gap check_60cad60d0f0b_66 e :=
  gap_iff check_60cad60d0f0b_66 e
example : tests check_60cad60d0f0b_66 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第七十条（节选）　县级以上人民代表大会常务委员会、乡镇人民代表大会应当加强对国土空间规划实施情况的监督，
加强工作
-/
def check_60cad60d0f0b_70 : Rule := ⟨"县级以上人民代表大会常务委员会、乡镇人民代表大会", .strengthen, "对国土空间规划实施情况的监督"⟩
theorem rule_60cad60d0f0b_70 (e : Evidence) :
    review check_60cad60d0f0b_70 e = .missing ↔ gap check_60cad60d0f0b_70 e :=
  gap_iff check_60cad60d0f0b_70 e
example : tests check_60cad60d0f0b_70 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第三十六条（节选）　公共服务设施运营单位应当加强公共服务设施的数字化、网络化、智能化管理，
加强工作
-/
def check_a369c3f6ba6e_36 : Rule := ⟨"公共服务设施运营单位", .strengthen, "公共服务设施的数字化、网络化、智能化管理"⟩
theorem rule_a369c3f6ba6e_36 (e : Evidence) :
    review check_a369c3f6ba6e_36 e = .missing ↔ gap check_a369c3f6ba6e_36 e :=
  gap_iff check_a369c3f6ba6e_36 e
example : tests check_a369c3f6ba6e_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第三条（节选）　县级以上人民政府应当加强对大气污染防治工作的领导，
加强工作
-/
def check_54f0da2e9810_3 : Rule := ⟨"县级以上人民政府", .strengthen, "对大气污染防治工作的领导"⟩
theorem rule_54f0da2e9810_3 (e : Evidence) :
    review check_54f0da2e9810_3 e = .missing ↔ gap check_54f0da2e9810_3 e :=
  gap_iff check_54f0da2e9810_3 e
example : tests check_54f0da2e9810_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第四十二条（节选）　生态环境、自然资源主管部门应当加强对矿产开采和矿山作业大气污染防治的监督管理，
加强工作
-/
def check_54f0da2e9810_42 : Rule := ⟨"生态环境、自然资源主管部门", .strengthen, "对矿产开采和矿山作业大气污染防治的监督管理"⟩
theorem rule_54f0da2e9810_42 (e : Evidence) :
    review check_54f0da2e9810_42 e = .missing ↔ gap check_54f0da2e9810_42 e :=
  gap_iff check_54f0da2e9810_42 e
example : tests check_54f0da2e9810_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第二十条（节选）　相关设区的市、县（市、区）人民政府应当组织相关部门全面治理大运河遗产河道及其支线水系，
组织活动
-/
def check_eba578d8fae2_20 : Rule := ⟨"相关设区的市、县（市、区）人民政府", .organize, "相关部门全面治理大运河遗产河道及其支线水系"⟩
theorem rule_eba578d8fae2_20 (e : Evidence) :
    review check_eba578d8fae2_20 e = .missing ↔ gap check_eba578d8fae2_20 e :=
  gap_iff check_eba578d8fae2_20 e
example : tests check_eba578d8fae2_20 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第二十一条（节选）　相关设区的市、县（市、区）人民政府及其有关部门应当加强大运河沿线历史文化名城、名镇、名村、街区的整体保护，
加强工作
-/
def check_eba578d8fae2_21 : Rule := ⟨"相关设区的市、县（市、区）人民政府及其有关部门", .strengthen, "大运河沿线历史文化名城、名镇、名村、街区的整体保护"⟩
theorem rule_eba578d8fae2_21 (e : Evidence) :
    review check_eba578d8fae2_21 e = .missing ↔ gap check_eba578d8fae2_21 e :=
  gap_iff check_eba578d8fae2_21 e
example : tests check_eba578d8fae2_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第五十一条（节选）　教育行政部门、审计部门应当加强对公办幼儿园、非营利性民办幼儿园、提供普惠性学前教育服务的民办幼儿园财政资金使用情况的审计监督，
加强工作
-/
def check_0c1cdcfae74b_51 : Rule := ⟨"教育行政部门、审计部门", .strengthen, "对公办幼儿园、非营利性民办幼儿园、提供普惠性学前教育服务的民办幼儿园财政资金使用情况的审计监督"⟩
theorem rule_0c1cdcfae74b_51 (e : Evidence) :
    review check_0c1cdcfae74b_51 e = .missing ↔ gap check_0c1cdcfae74b_51 e :=
  gap_iff check_0c1cdcfae74b_51 e
example : tests check_0c1cdcfae74b_51 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第二十条（节选）　县级以上人民政府财政、审计、体育等行政部门应当加强对体育资金使用的监督管理，
加强工作
-/
def check_f0cabe18ee21_20 : Rule := ⟨"县级以上人民政府财政、审计、体育等行政部门", .strengthen, "对体育资金使用的监督管理"⟩
theorem rule_f0cabe18ee21_20 (e : Evidence) :
    review check_f0cabe18ee21_20 e = .missing ↔ gap check_f0cabe18ee21_20 e :=
  gap_iff check_f0cabe18ee21_20 e
example : tests check_f0cabe18ee21_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第二十四条（节选）　教育、体育行政部门应当加强传统体育项目基地建设，
加强工作
-/
def check_f0cabe18ee21_24 : Rule := ⟨"教育、体育行政部门", .strengthen, "传统体育项目基地建设"⟩
theorem rule_f0cabe18ee21_24 (e : Evidence) :
    review check_f0cabe18ee21_24 e = .missing ↔ gap check_f0cabe18ee21_24 e :=
  gap_iff check_f0cabe18ee21_24 e
example : tests check_f0cabe18ee21_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第四条（节选）　省、设区的市人民政府应当加强对同级农业技术推广部门、农业科研单位、农业院校之间的协调工作，
加强工作
-/
def check_f05d2daff2d5_4 : Rule := ⟨"省、设区的市人民政府", .strengthen, "对同级农业技术推广部门、农业科研单位、农业院校之间的协调工作"⟩
theorem rule_f05d2daff2d5_4 (e : Evidence) :
    review check_f05d2daff2d5_4 e = .missing ↔ gap check_f05d2daff2d5_4 e :=
  gap_iff check_f05d2daff2d5_4 e
example : tests check_f05d2daff2d5_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第十四条（节选）　网信、通信管理、公安、国家安全等部门应当加强对互联网网站、论坛、微博等网络媒体和即时通讯工具的管理和监测；
加强工作
-/
def check_e6d1aa177d08_14 : Rule := ⟨"网信、通信管理、公安、国家安全等部门", .strengthen, "对互联网网站、论坛、微博等网络媒体和即时通讯工具的管理和监测"⟩
theorem rule_e6d1aa177d08_14 (e : Evidence) :
    review check_e6d1aa177d08_14 e = .missing ↔ gap check_e6d1aa177d08_14 e :=
  gap_iff check_e6d1aa177d08_14 e
example : tests check_e6d1aa177d08_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第十二条（节选）　各级各类学校、教育培训机构应当开展电信网络诈骗防范宣传教育，
开展活动
-/
def check_45d0e196758b_12 : Rule := ⟨"各级各类学校、教育培训机构", .conduct, "电信网络诈骗防范宣传教育"⟩
theorem rule_45d0e196758b_12 (e : Evidence) :
    review check_45d0e196758b_12 e = .missing ↔ gap check_45d0e196758b_12 e :=
  gap_iff check_45d0e196758b_12 e
example : tests check_45d0e196758b_12 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第三十四条（节选）　县级以上人民政府民政部门应当加强对慈善组织、慈善活动的监督检查，
加强工作
-/
def check_1d33ab4920b9_34 : Rule := ⟨"县级以上人民政府民政部门", .strengthen, "对慈善组织、慈善活动的监督检查"⟩
theorem rule_1d33ab4920b9_34 (e : Evidence) :
    review check_1d33ab4920b9_34 e = .missing ↔ gap check_1d33ab4920b9_34 e :=
  gap_iff check_1d33ab4920b9_34 e
example : tests check_1d33ab4920b9_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第三条（节选）　乡镇人民政府应当加强对本行政区域内乡镇集体、私营矿山企业和个体采矿安全工作的监督管理。
加强工作
-/
def check_faaa796157c7_3 : Rule := ⟨"乡镇人民政府", .strengthen, "对本行政区域内乡镇集体、私营矿山企业和个体采矿安全工作的监督管理"⟩
theorem rule_faaa796157c7_3 (e : Evidence) :
    review check_faaa796157c7_3 e = .missing ↔ gap check_faaa796157c7_3 e :=
  gap_iff check_faaa796157c7_3 e
example : tests check_faaa796157c7_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第二十一条（节选）　老年人组织、村（居）民委员会和有关文化、体育单位应当开展适合老年人需要的群众性文化、体育、娱乐活动，
开展活动
-/
def check_a606f180ae58_21 : Rule := ⟨"老年人组织、村（居）民委员会和有关文化、体育单位", .conduct, "适合老年人需要的群众性文化、体育、娱乐活动"⟩
theorem rule_a606f180ae58_21 (e : Evidence) :
    review check_a606f180ae58_21 e = .missing ↔ gap check_a606f180ae58_21 e :=
  gap_iff check_a606f180ae58_21 e
example : tests check_a606f180ae58_21 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第二十八条（节选）　县级以上人民政府交通运输主管部门应当加强对营运车船燃料消耗检测的监督管理，
加强工作
-/
def check_c8c53797ea94_28 : Rule := ⟨"县级以上人民政府交通运输主管部门", .strengthen, "对营运车船燃料消耗检测的监督管理"⟩
theorem rule_c8c53797ea94_28 (e : Evidence) :
    review check_c8c53797ea94_28 e = .missing ↔ gap check_c8c53797ea94_28 e :=
  gap_iff check_c8c53797ea94_28 e
example : tests check_c8c53797ea94_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第十六条（节选）　审计机关应当加强对农村集体经济组织审计工作的业务指导。
加强工作
-/
def check_0c47ceb99515_16 : Rule := ⟨"审计机关", .strengthen, "对农村集体经济组织审计工作的业务指导"⟩
theorem rule_0c47ceb99515_16 (e : Evidence) :
    review check_0c47ceb99515_16 e = .missing ↔ gap check_0c47ceb99515_16 e :=
  gap_iff check_0c47ceb99515_16 e
example : tests check_0c47ceb99515_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第三十六条（节选）　县级以上人民代表大会常务委员会应当加强对审计整改情况的监督检查；
加强工作
-/
def check_0c47ceb99515_36 : Rule := ⟨"县级以上人民代表大会常务委员会", .strengthen, "对审计整改情况的监督检查"⟩
theorem rule_0c47ceb99515_36 (e : Evidence) :
    review check_0c47ceb99515_36 e = .missing ↔ gap check_0c47ceb99515_36 e :=
  gap_iff check_0c47ceb99515_36 e
example : tests check_0c47ceb99515_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第九条（节选）　国家机关、企业事业单位、社会团体应当加强少数民族干部、专业技术人才和经营管理人才的培养、选拔、交流和使用，
加强工作
-/
def check_adda88e9c657_9 : Rule := ⟨"国家机关、企业事业单位、社会团体", .strengthen, "少数民族干部、专业技术人才和经营管理人才的培养、选拔、交流和使用"⟩
theorem rule_adda88e9c657_9 (e : Evidence) :
    review check_adda88e9c657_9 e = .missing ↔ gap check_adda88e9c657_9 e :=
  gap_iff check_adda88e9c657_9 e
example : tests check_adda88e9c657_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第二十七条（节选）　各级人民政府应当加强民族地区县、乡、村三级公共卫生服务网络建设，
加强工作
-/
def check_adda88e9c657_27 : Rule := ⟨"各级人民政府", .strengthen, "民族地区县、乡、村三级公共卫生服务网络建设"⟩
theorem rule_adda88e9c657_27 (e : Evidence) :
    review check_adda88e9c657_27 e = .missing ↔ gap check_adda88e9c657_27 e :=
  gap_iff check_adda88e9c657_27 e
example : tests check_adda88e9c657_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第三十三条（节选）　食品药品监督管理、卫生计生行政部门应当加强对清真食品的安全卫生监督管理。
加强工作
-/
def check_adda88e9c657_33 : Rule := ⟨"食品药品监督管理、卫生计生行政部门", .strengthen, "对清真食品的安全卫生监督管理"⟩
theorem rule_adda88e9c657_33 (e : Evidence) :
    review check_adda88e9c657_33 e = .missing ↔ gap check_adda88e9c657_33 e :=
  gap_iff check_adda88e9c657_33 e
example : tests check_adda88e9c657_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第四十五条（节选）　教育、人力资源社会保障等部门应当加强高等学校毕业生就业创业服务，
加强工作
-/
def check_14fe127ce9b8_45 : Rule := ⟨"教育、人力资源社会保障等部门", .strengthen, "高等学校毕业生就业创业服务"⟩
theorem rule_14fe127ce9b8_45 (e : Evidence) :
    review check_14fe127ce9b8_45 e = .missing ↔ gap check_14fe127ce9b8_45 e :=
  gap_iff check_14fe127ce9b8_45 e
example : tests check_14fe127ce9b8_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第二十六条（节选）　公安、综合行政执法、市场监督管理、文化旅游等部门应当加强对学校周边巡查检查，
加强工作
-/
def check_444d655d7443_26 : Rule := ⟨"公安、综合行政执法、市场监督管理、文化旅游等部门", .strengthen, "对学校周边巡查检查"⟩
theorem rule_444d655d7443_26 (e : Evidence) :
    review check_444d655d7443_26 e = .missing ↔ gap check_444d655d7443_26 e :=
  gap_iff check_444d655d7443_26 e
example : tests check_444d655d7443_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第四十六条（节选）　信访部门应当加强对本地区信访工作的协调、指导，
加强工作
-/
def check_444d655d7443_46 : Rule := ⟨"信访部门", .strengthen, "对本地区信访工作的协调、指导"⟩
theorem rule_444d655d7443_46 (e : Evidence) :
    review check_444d655d7443_46 e = .missing ↔ gap check_444d655d7443_46 e :=
  gap_iff check_444d655d7443_46 e
example : tests check_444d655d7443_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第十二条（节选）　省测绘与地理信息管理部门应当加强对测绘机构的监督管理。
加强工作
-/
def check_8ef5f872e704_12 : Rule := ⟨"省测绘与地理信息管理部门", .strengthen, "对测绘机构的监督管理"⟩
theorem rule_8ef5f872e704_12 (e : Evidence) :
    review check_8ef5f872e704_12 e = .missing ↔ gap check_8ef5f872e704_12 e :=
  gap_iff check_8ef5f872e704_12 e
example : tests check_8ef5f872e704_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第十六条（节选）　区域性志愿服务组织、志愿服务行业组织应当加强行业自律，
加强工作
-/
def check_9333a2f21fd9_16 : Rule := ⟨"区域性志愿服务组织、志愿服务行业组织", .strengthen, "行业自律"⟩
theorem rule_9333a2f21fd9_16 (e : Evidence) :
    review check_9333a2f21fd9_16 e = .missing ↔ gap check_9333a2f21fd9_16 e :=
  gap_iff check_9333a2f21fd9_16 e
example : tests check_9333a2f21fd9_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第十八条（节选）　邮政管理机构应当组织快递经营企业配合做好相关服务工作。
组织活动
-/
def check_8621638f3179_18 : Rule := ⟨"邮政管理机构", .organize, "快递经营企业配合做好相关服务工作"⟩
theorem rule_8621638f3179_18 (e : Evidence) :
    review check_8621638f3179_18 e = .missing ↔ gap check_8621638f3179_18 e :=
  gap_iff check_8621638f3179_18 e
example : tests check_8621638f3179_18 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第二十八条（节选）　绍兴市及流域有关县级人民政府林业主管部门应当加强生态公益林建设、保护、利用和管理情况的监督检查。
加强工作
-/
def check_cd402b52b1fa_28 : Rule := ⟨"绍兴市及流域有关县级人民政府林业主管部门", .strengthen, "生态公益林建设、保护、利用和管理情况的监督检查"⟩
theorem rule_cd402b52b1fa_28 (e : Evidence) :
    review check_cd402b52b1fa_28 e = .missing ↔ gap check_cd402b52b1fa_28 e :=
  gap_iff check_cd402b52b1fa_28 e
example : tests check_cd402b52b1fa_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第四十九条（节选）　省人民政府应当组织教育、公安、财政、人力资源社会保障等部门，
组织活动
-/
def check_ccccba7c81f0_49 : Rule := ⟨"省人民政府", .organize, "教育、公安、财政、人力资源社会保障等部门"⟩
theorem rule_ccccba7c81f0_49 (e : Evidence) :
    review check_ccccba7c81f0_49 e = .missing ↔ gap check_ccccba7c81f0_49 e :=
  gap_iff check_ccccba7c81f0_49 e
example : tests check_ccccba7c81f0_49 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第六十三条（节选）　人民法院应当加强涉未成年人权益案件审判工作，
加强工作
-/
def check_ccccba7c81f0_63 : Rule := ⟨"人民法院", .strengthen, "涉未成年人权益案件审判工作"⟩
theorem rule_ccccba7c81f0_63 (e : Evidence) :
    review check_ccccba7c81f0_63 e = .missing ↔ gap check_ccccba7c81f0_63 e :=
  gap_iff check_ccccba7c81f0_63 e
example : tests check_ccccba7c81f0_63 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第六条（节选）　县级以上人民政府及有关部门应当加强机动车排气污染防治法律、法规和有关知识的宣传教育；
加强工作
-/
def check_77ad534b25e0_6 : Rule := ⟨"县级以上人民政府及有关部门", .strengthen, "机动车排气污染防治法律、法规和有关知识的宣传教育"⟩
theorem rule_77ad534b25e0_6 (e : Evidence) :
    review check_77ad534b25e0_6 e = .missing ↔ gap check_77ad534b25e0_6 e :=
  gap_iff check_77ad534b25e0_6 e
example : tests check_77ad534b25e0_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第二十三条（节选）　生态环境、公安、交通运输、市场监督管理、商务等部门应当加强协作配合，
加强工作
-/
def check_77ad534b25e0_23 : Rule := ⟨"生态环境、公安、交通运输、市场监督管理、商务等部门", .strengthen, "协作配合"⟩
theorem rule_77ad534b25e0_23 (e : Evidence) :
    review check_77ad534b25e0_23 e = .missing ↔ gap check_77ad534b25e0_23 e :=
  gap_iff check_77ad534b25e0_23 e
example : tests check_77ad534b25e0_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第七条（节选）　财政、审计等部门应当加强对残疾人事业经费和彩票公益金使用情况的监督。
加强工作
-/
def check_b8ea50ba8504_7 : Rule := ⟨"财政、审计等部门", .strengthen, "对残疾人事业经费和彩票公益金使用情况的监督"⟩
theorem rule_b8ea50ba8504_7 (e : Evidence) :
    review check_b8ea50ba8504_7 e = .missing ↔ gap check_b8ea50ba8504_7 e :=
  gap_iff check_b8ea50ba8504_7 e
example : tests check_b8ea50ba8504_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第五条（节选）　各级人民政府及有关部门、从事民用航空生产经营活动的单位应当加强对民用航空法律、法规和安全知识的宣传教育。
加强工作
-/
def check_a1ecc1898a52_5 : Rule := ⟨"各级人民政府及有关部门、从事民用航空生产经营活动的单位", .strengthen, "对民用航空法律、法规和安全知识的宣传教育"⟩
theorem rule_a1ecc1898a52_5 (e : Evidence) :
    review check_a1ecc1898a52_5 e = .missing ↔ gap check_a1ecc1898a52_5 e :=
  gap_iff check_a1ecc1898a52_5 e
example : tests check_a1ecc1898a52_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第三十条（节选）　县级以上人民政府应当组织自然资源、气象等部门按照国家和地方有关标准划定气象探测环境保护范围，
组织活动
-/
def check_7934e130489a_30 : Rule := ⟨"县级以上人民政府", .organize, "自然资源、气象等部门按照国家和地方有关标准划定气象探测环境保护范围"⟩
theorem rule_7934e130489a_30 (e : Evidence) :
    review check_7934e130489a_30 e = .missing ↔ gap check_7934e130489a_30 e :=
  gap_iff check_7934e130489a_30 e
example : tests check_7934e130489a_30 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第十一条（节选）　公安、交通运输、住房城乡建设等部门和供电、通信等单位应当加强道路、自来水管道、供电、通信线路的巡查，
加强工作
-/
def check_97c2d006f5e4_11 : Rule := ⟨"公安、交通运输、住房城乡建设等部门和供电、通信等单位", .strengthen, "道路、自来水管道、供电、通信线路的巡查"⟩
theorem rule_97c2d006f5e4_11 (e : Evidence) :
    review check_97c2d006f5e4_11 e = .missing ↔ gap check_97c2d006f5e4_11 e :=
  gap_iff check_97c2d006f5e4_11 e
example : tests check_97c2d006f5e4_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第十三条（节选）　船舶负责人应当加强对船舶上人员的管理，
加强工作
-/
def check_2a1744aeb26f_13 : Rule := ⟨"船舶负责人", .strengthen, "对船舶上人员的管理"⟩
theorem rule_2a1744aeb26f_13 (e : Evidence) :
    review check_2a1744aeb26f_13 e = .missing ↔ gap check_2a1744aeb26f_13 e :=
  gap_iff check_2a1744aeb26f_13 e
example : tests check_2a1744aeb26f_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第四十条（节选）　消防行业协会应当加强行业自律，
加强工作
-/
def check_3c86310b273e_40 : Rule := ⟨"消防行业协会", .strengthen, "行业自律"⟩
theorem rule_3c86310b273e_40 (e : Evidence) :
    review check_3c86310b273e_40 e = .missing ↔ gap check_3c86310b273e_40 e :=
  gap_iff check_3c86310b273e_40 e
example : tests check_3c86310b273e_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第六条（节选）　各级人民政府及有关部门、基层群众性自治组织应当加强绿色低碳转型相关法律、法规、规章、政策和标准的宣传，
加强工作
-/
def check_6b589c75caf0_6 : Rule := ⟨"各级人民政府及有关部门、基层群众性自治组织", .strengthen, "绿色低碳转型相关法律、法规、规章、政策和标准的宣传"⟩
theorem rule_6b589c75caf0_6 (e : Evidence) :
    review check_6b589c75caf0_6 e = .missing ↔ gap check_6b589c75caf0_6 e :=
  gap_iff check_6b589c75caf0_6 e
example : tests check_6b589c75caf0_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第三十九条（节选）　市场监督管理部门应当加强对商品过度包装的监督检查，
加强工作
-/
def check_6b589c75caf0_39 : Rule := ⟨"市场监督管理部门", .strengthen, "对商品过度包装的监督检查"⟩
theorem rule_6b589c75caf0_39 (e : Evidence) :
    review check_6b589c75caf0_39 e = .missing ↔ gap check_6b589c75caf0_39 e :=
  gap_iff check_6b589c75caf0_39 e
example : tests check_6b589c75caf0_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第二十六条（节选）　疾病预防控制机构应当加强对老鼠、苍蝇、蚊子、蟑螂等病媒生物密度的监测，
加强工作
-/
def check_798d0aa54709_26 : Rule := ⟨"疾病预防控制机构", .strengthen, "对老鼠、苍蝇、蚊子、蟑螂等病媒生物密度的监测"⟩
theorem rule_798d0aa54709_26 (e : Evidence) :
    review check_798d0aa54709_26 e = .missing ↔ gap check_798d0aa54709_26 e :=
  gap_iff check_798d0aa54709_26 e
example : tests check_798d0aa54709_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第六条（节选）　县级以上人民政府及其电力管理部门、电力企业应当加强节约用电、安全用电知识的宣传教育，
加强工作
-/
def check_db3c70e51283_6 : Rule := ⟨"县级以上人民政府及其电力管理部门、电力企业", .strengthen, "节约用电、安全用电知识的宣传教育"⟩
theorem rule_db3c70e51283_6 (e : Evidence) :
    review check_db3c70e51283_6 e = .missing ↔ gap check_db3c70e51283_6 e :=
  gap_iff check_db3c70e51283_6 e
example : tests check_db3c70e51283_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第十六条（节选）　设区的市、县（市、区）人民政府应当组织交通运输、住房城乡建设、公安机关交通管理等部门，
组织活动
-/
def check_a30362540735_16 : Rule := ⟨"设区的市、县（市、区）人民政府", .organize, "交通运输、住房城乡建设、公安机关交通管理等部门"⟩
theorem rule_a30362540735_16 (e : Evidence) :
    review check_a30362540735_16 e = .missing ↔ gap check_a30362540735_16 e :=
  gap_iff check_a30362540735_16 e
example : tests check_a30362540735_16 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第二十八条（节选）　红色资源保护传承有关部门以及革命博物馆、纪念馆、党史馆、军史馆、档案馆、方志馆、爱国主义教育基地等单位应当加强对重要档案、文献、手稿、实物、声像资料等可移动红色资源的征集、收购以及预防性保护。
加强工作
-/
def check_a0a93f3d2fce_28 : Rule := ⟨"红色资源保护传承有关部门以及革命博物馆、纪念馆、党史馆、军史馆、档案馆、方志馆、爱国主义教育基地等单位", .strengthen, "对重要档案、文献、手稿、实物、声像资料等可移动红色资源的征集、收购以及预防性保护"⟩
theorem rule_a0a93f3d2fce_28 (e : Evidence) :
    review check_a0a93f3d2fce_28 e = .missing ↔ gap check_a0a93f3d2fce_28 e :=
  gap_iff check_a0a93f3d2fce_28 e
example : tests check_a0a93f3d2fce_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第四十八条（节选）　县级以上人民政府及红色资源保护传承有关部门应当加强红色资源保护传承工作评估和监督检查；
加强工作
-/
def check_a0a93f3d2fce_48 : Rule := ⟨"县级以上人民政府及红色资源保护传承有关部门", .strengthen, "红色资源保护传承工作评估和监督检查"⟩
theorem rule_a0a93f3d2fce_48 (e : Evidence) :
    review check_a0a93f3d2fce_48 e = .missing ↔ gap check_a0a93f3d2fce_48 e :=
  gap_iff check_a0a93f3d2fce_48 e
example : tests check_a0a93f3d2fce_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第六条（节选）　各级人民政府及有关部门、基层群众性自治组织应当加强绿色低碳转型相关法律、法规、规章、政策和标准的宣传，
加强工作
-/
def check_d7b78ac9e847_6 : Rule := ⟨"各级人民政府及有关部门、基层群众性自治组织", .strengthen, "绿色低碳转型相关法律、法规、规章、政策和标准的宣传"⟩
theorem rule_d7b78ac9e847_6 (e : Evidence) :
    review check_d7b78ac9e847_6 e = .missing ↔ gap check_d7b78ac9e847_6 e :=
  gap_iff check_d7b78ac9e847_6 e
example : tests check_d7b78ac9e847_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第三十九条（节选）　市场监督管理部门应当加强对商品过度包装的监督检查，
加强工作
-/
def check_d7b78ac9e847_39 : Rule := ⟨"市场监督管理部门", .strengthen, "对商品过度包装的监督检查"⟩
theorem rule_d7b78ac9e847_39 (e : Evidence) :
    review check_d7b78ac9e847_39 e = .missing ↔ gap check_d7b78ac9e847_39 e :=
  gap_iff check_d7b78ac9e847_39 e
example : tests check_d7b78ac9e847_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第十条（节选）　县级以上人民政府应当加强钱塘江河口涌潮资源的保护，
加强工作
-/
def check_8361e885f9b8_10 : Rule := ⟨"县级以上人民政府", .strengthen, "钱塘江河口涌潮资源的保护"⟩
theorem rule_8361e885f9b8_10 (e : Evidence) :
    review check_8361e885f9b8_10 e = .missing ↔ gap check_8361e885f9b8_10 e :=
  gap_iff check_8361e885f9b8_10 e
example : tests check_8361e885f9b8_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第三十五条（节选）　铁路运输企业、铁路沿线县级以上人民政府有关部门应当加强电子监控的安全信息共享。
加强工作
-/
def check_e87d283d2616_35 : Rule := ⟨"铁路运输企业、铁路沿线县级以上人民政府有关部门", .strengthen, "电子监控的安全信息共享"⟩
theorem rule_e87d283d2616_35 (e : Evidence) :
    review check_e87d283d2616_35 e = .missing ↔ gap check_e87d283d2616_35 e :=
  gap_iff check_e87d283d2616_35 e
example : tests check_e87d283d2616_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
