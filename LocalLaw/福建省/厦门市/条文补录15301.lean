import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第三条（节选）　无居民海岛的保护、利用和管理活动必须遵守本办法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43da844c8fe7_3 : Rule :=
  ⟨"无居民海岛的保护、利用和管理活动", "无居民海岛的保护、利用和管理活动", "", "遵守本办法", .duty⟩
theorem rule_43da844c8fe7_3 (e : Evidence) :
    review check_43da844c8fe7_3 e = outcome check_43da844c8fe7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_43da844c8fe7_3.context = .yes ∧ e.party check_43da844c8fe7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43da844c8fe7_3.action = .yes ∧ qualification check_43da844c8fe7_3 e = .yes :=
  review_iff check_43da844c8fe7_3 e
example : tests check_43da844c8fe7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第四十一条（节选）　从事运送瓶装燃气至厦门所辖岛屿的船舶，应当经船舶检验机构检验合格。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_476dde04e2fc_41 : Rule :=
  ⟨"从事运送瓶装燃气至厦门所辖岛屿的船舶，", "本分句依上下文确定的适用主体", "", "经船舶检验机构检验合格", .duty⟩
theorem rule_476dde04e2fc_41 (e : Evidence) :
    review check_476dde04e2fc_41 e = outcome check_476dde04e2fc_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_476dde04e2fc_41.context = .yes ∧ e.party check_476dde04e2fc_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_476dde04e2fc_41.action = .yes ∧ qualification check_476dde04e2fc_41 e = .yes :=
  review_iff check_476dde04e2fc_41 e
example : tests check_476dde04e2fc_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第四条（节选）　港口、海事、海警等行使海洋生态环境保护监督管理权的部门和机构应当在各自职责范围内负责海洋生态环境保护监督管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3ad5a99602b_4 : Rule :=
  ⟨"港口、海事、海警等行使海洋生态环境保护监督管理权的部门和机构", "港口、海事、海警等行使海洋生态环境保护监督管理权的部门和机构", "", "在各自职责范围内负责海洋生态环境保护监督管理工作", .duty⟩
theorem rule_e3ad5a99602b_4 (e : Evidence) :
    review check_e3ad5a99602b_4 e = outcome check_e3ad5a99602b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3ad5a99602b_4.context = .yes ∧ e.party check_e3ad5a99602b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3ad5a99602b_4.action = .yes ∧ qualification check_e3ad5a99602b_4 e = .yes :=
  review_iff check_e3ad5a99602b_4 e
example : tests check_e3ad5a99602b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第三十一条（节选）　街道办事处（镇人民政府）、建设单位、物业服务企业、业主委员会及其工作人员对业主相关资料应当予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19c266686d9d_31 : Rule :=
  ⟨"街道办事处（镇人民政府）、建设单位、物业服务企业、业主委员会及其工作人员对业主相关资料", "街道办事处（镇人民政府）、建设单位、物业服务企业、业主委员会及其工作人员对业主相关资料", "", "予以保密", .duty⟩
theorem rule_19c266686d9d_31 (e : Evidence) :
    review check_19c266686d9d_31 e = outcome check_19c266686d9d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_19c266686d9d_31.context = .yes ∧ e.party check_19c266686d9d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19c266686d9d_31.action = .yes ∧ qualification check_19c266686d9d_31 e = .yes :=
  review_iff check_19c266686d9d_31 e
example : tests check_19c266686d9d_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第三十一条（节选）　企业事业单位和其他生产经营者应当如实记录污染防治设施运行、条件参数、故障、维修、替代措施、更新和污染物排放等情况，并按照规定期限保存。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_993539fdd7ec_31 : Rule :=
  ⟨"企业事业单位和其他生产经营者", "企业事业单位和其他生产经营者", "如实", "记录污染防治设施运行、条件参数、故障、维修、替代措施、更新和污染物排放等情况，并按照规定期限保存", .duty⟩
theorem rule_993539fdd7ec_31 (e : Evidence) :
    review check_993539fdd7ec_31 e = outcome check_993539fdd7ec_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_993539fdd7ec_31.context = .yes ∧ e.party check_993539fdd7ec_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_993539fdd7ec_31.action = .yes ∧ qualification check_993539fdd7ec_31 e = .yes :=
  review_iff check_993539fdd7ec_31 e
example : tests check_993539fdd7ec_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第五十条（节选）　市人民政府应当加强对危险废物处置设施的规划、建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_993539fdd7ec_50 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "加强对危险废物处置设施的规划、建设", .duty⟩
theorem rule_993539fdd7ec_50 (e : Evidence) :
    review check_993539fdd7ec_50 e = outcome check_993539fdd7ec_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_993539fdd7ec_50.context = .yes ∧ e.party check_993539fdd7ec_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_993539fdd7ec_50.action = .yes ∧ qualification check_993539fdd7ec_50 e = .yes :=
  review_iff check_993539fdd7ec_50 e
example : tests check_993539fdd7ec_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第二十条（节选）　市住房保障行政管理部门应当将每批次的轮候分配方案向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8714938a5e45_20 : Rule :=
  ⟨"市住房保障行政管理部门", "市住房保障行政管理部门", "", "将每批次的轮候分配方案向社会公布", .duty⟩
theorem rule_8714938a5e45_20 (e : Evidence) :
    review check_8714938a5e45_20 e = outcome check_8714938a5e45_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8714938a5e45_20.context = .yes ∧ e.party check_8714938a5e45_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8714938a5e45_20.action = .yes ∧ qualification check_8714938a5e45_20 e = .yes :=
  review_iff check_8714938a5e45_20 e
example : tests check_8714938a5e45_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第二十八条（节选）　属三级以上民用建筑的商场、酒店、医院等建设项目，应当按照建筑节能规划要求，利用至少一种可再生能源用于热水供应、建筑照明或者其他用能系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea9fad361c4a_28 : Rule :=
  ⟨"属三级以上民用建筑的商场、酒店、医院等建设项目，", "本分句依上下文确定的适用主体", "", "按照建筑节能规划要求，利用至少一种可再生能源用于热水供应、建筑照明或者其他用能系统", .duty⟩
theorem rule_ea9fad361c4a_28 (e : Evidence) :
    review check_ea9fad361c4a_28 e = outcome check_ea9fad361c4a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea9fad361c4a_28.context = .yes ∧ e.party check_ea9fad361c4a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea9fad361c4a_28.action = .yes ∧ qualification check_ea9fad361c4a_28 e = .yes :=
  review_iff check_ea9fad361c4a_28 e
example : tests check_ea9fad361c4a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
