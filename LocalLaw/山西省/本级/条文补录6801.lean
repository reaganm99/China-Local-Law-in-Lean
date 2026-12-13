import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第二十二条（节选）　公路管理机构负责公路、公路用地和公路附属设施的调查核实，
分工和事项分别核对
-/
def check_42190a381f1e_22 : Rule :=
  ⟨"公路管理机构", "", .responsible, none, "公路、公路用地和公路附属设施的调查核实"⟩
theorem rule_42190a381f1e_22 (e : Evidence) :
    review check_42190a381f1e_22 e = .matched ↔ confirmed check_42190a381f1e_22 e :=
  matched_iff check_42190a381f1e_22 e
example : tests check_42190a381f1e_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第四条（节选）　常务委员会主任会议负责处理监督司法重要日常工作。
分工和事项分别核对
-/
def check_2645c4bd67ee_4 : Rule :=
  ⟨"常务委员会主任会议", "", .responsible, none, "处理监督司法重要日常工作"⟩
theorem rule_2645c4bd67ee_4 (e : Evidence) :
    review check_2645c4bd67ee_4 e = .matched ↔ confirmed check_2645c4bd67ee_4 e :=
  matched_iff check_2645c4bd67ee_4 e
example : tests check_2645c4bd67ee_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第九条（节选）　县级以上人民政府负责地方志工作的机构向机关、团体、企业、事业单位和其他组织征集地方志资料，
分工和事项分别核对
-/
def check_9b2b97be4d2e_9 : Rule :=
  ⟨"县级以上人民政府", "", .responsible, none, "地方志工作的机构向机关、团体、企业、事业单位和其他组织征集地方志资料"⟩
theorem rule_9b2b97be4d2e_9 (e : Evidence) :
    review check_9b2b97be4d2e_9 e = .matched ↔ confirmed check_9b2b97be4d2e_9 e :=
  matched_iff check_9b2b97be4d2e_9 e
example : tests check_9b2b97be4d2e_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第三十一条（节选）　城市公共供水单位负责从取水口至结算水表的公共供水设施的管理和维护，
分工和事项分别核对
-/
def check_30a492a1f802_31 : Rule :=
  ⟨"城市公共供水单位", "", .responsible, none, "从取水口至结算水表的公共供水设施的管理和维护"⟩
theorem rule_30a492a1f802_31 (e : Evidence) :
    review check_30a492a1f802_31 e = .matched ↔ confirmed check_30a492a1f802_31 e :=
  matched_iff check_30a492a1f802_31 e
example : tests check_30a492a1f802_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第七条（节选）　县级以上人民政府教育行政部门具体负责义务教育实施工作。
分工和事项分别核对
-/
def check_2a9cad52974b_7 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "具体", .responsible, none, "义务教育实施工作"⟩
theorem rule_2a9cad52974b_7 (e : Evidence) :
    review check_2a9cad52974b_7 e = .matched ↔ confirmed check_2a9cad52974b_7 e :=
  matched_iff check_2a9cad52974b_7 e
example : tests check_2a9cad52974b_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第四条（节选）　县级以上人民政府语言文字工作委员会负责管理和监督本行政区域内的国家通用语言文字的使用，
分工和事项分别核对
-/
def check_9d43749ef6bb_4 : Rule :=
  ⟨"县级以上人民政府语言文字工作委员会", "", .responsible, none, "管理和监督本行政区域内的国家通用语言文字的使用"⟩
theorem rule_9d43749ef6bb_4 (e : Evidence) :
    review check_9d43749ef6bb_4 e = .matched ↔ confirmed check_9d43749ef6bb_4 e :=
  matched_iff check_9d43749ef6bb_4 e
example : tests check_9d43749ef6bb_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第八条（节选）　科学技术协会组织开展群众性、社会性、经常性的科普活动，
分工和事项分别核对
-/
def check_af2c12cd3728_8 : Rule :=
  ⟨"科学技术协会", "", .organize, none, "开展群众性、社会性、经常性的科普活动"⟩
theorem rule_af2c12cd3728_8 (e : Evidence) :
    review check_af2c12cd3728_8 e = .matched ↔ confirmed check_af2c12cd3728_8 e :=
  matched_iff check_af2c12cd3728_8 e
example : tests check_af2c12cd3728_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第五条（节选）　县级以上人民政府负责妇女儿童工作的机构，
分工和事项分别核对
-/
def check_81c2dab4fc19_5 : Rule :=
  ⟨"县级以上人民政府", "", .responsible, none, "妇女儿童工作的机构"⟩
theorem rule_81c2dab4fc19_5 (e : Evidence) :
    review check_81c2dab4fc19_5 e = .matched ↔ confirmed check_81c2dab4fc19_5 e :=
  matched_iff check_81c2dab4fc19_5 e
example : tests check_81c2dab4fc19_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第九条（节选）　[县级以上人民政府民政部门主管本行政区域内的慈善工作。
分工和明示地域核对
-/
def check_62dfd32adbe0_9 : Rule :=
  ⟨"[县级以上人民政府民政部门", "", .inCharge, (some "本行政区域内的"), "慈善工作"⟩
theorem rule_62dfd32adbe0_9 (e : Evidence) :
    review check_62dfd32adbe0_9 e = .matched ↔ confirmed check_62dfd32adbe0_9 e :=
  matched_iff check_62dfd32adbe0_9 e
example : tests check_62dfd32adbe0_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第三十三条（节选）　无线电监测机构负责对无线电信号实施监测，
分工和事项分别核对
-/
def check_86d81edf253f_33 : Rule :=
  ⟨"无线电监测机构", "", .responsible, none, "对无线电信号实施监测"⟩
theorem rule_86d81edf253f_33 (e : Evidence) :
    review check_86d81edf253f_33 e = .matched ↔ confirmed check_86d81edf253f_33 e :=
  matched_iff check_86d81edf253f_33 e
example : tests check_86d81edf253f_33 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第三十三条（节选）　网信部门负责统筹协调有关部门依法监督网络产品和服务提供者的产品、服务内容、提供方式，
分工和事项分别核对
-/
def check_cb49d8ffcad8_33 : Rule :=
  ⟨"网信部门", "", .responsible, none, "统筹协调有关部门依法监督网络产品和服务提供者的产品、服务内容、提供方式"⟩
theorem rule_cb49d8ffcad8_33 (e : Evidence) :
    review check_cb49d8ffcad8_33 e = .matched ↔ confirmed check_cb49d8ffcad8_33 e :=
  matched_iff check_cb49d8ffcad8_33 e
example : tests check_cb49d8ffcad8_33 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第三条（节选）　县级以上气象主管部门负责本行政区域内的气象工作，
分工和明示地域核对
-/
def check_01531b6967f5_3 : Rule :=
  ⟨"县级以上气象主管部门", "", .responsible, (some "本行政区域内的"), "气象工作"⟩
theorem rule_01531b6967f5_3 (e : Evidence) :
    review check_01531b6967f5_3 e = .matched ↔ confirmed check_01531b6967f5_3 e :=
  matched_iff check_01531b6967f5_3 e
example : tests check_01531b6967f5_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第十二条（节选）　引黄工程管理机构负责引黄工程项目的前期准备、建设管理、运营，
分工和事项分别核对
-/
def check_e47aae4d68ce_12 : Rule :=
  ⟨"引黄工程管理机构", "", .responsible, none, "引黄工程项目的前期准备、建设管理、运营"⟩
theorem rule_e47aae4d68ce_12 (e : Evidence) :
    review check_e47aae4d68ce_12 e = .matched ↔ confirmed check_e47aae4d68ce_12 e :=
  matched_iff check_e47aae4d68ce_12 e
example : tests check_e47aae4d68ce_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第六条（节选）　村民委员会协助乡（镇）人民政府、街道办事处做好禁牧、轮牧、休牧相关工作，
分工和事项分别核对
-/
def check_7b8bf3112d48_6 : Rule :=
  ⟨"村民委员会", "", .assist, none, "乡（镇）人民政府、街道办事处做好禁牧、轮牧、休牧相关工作"⟩
theorem rule_7b8bf3112d48_6 (e : Evidence) :
    review check_7b8bf3112d48_6 e = .matched ↔ confirmed check_7b8bf3112d48_6 e :=
  matched_iff check_7b8bf3112d48_6 e
example : tests check_7b8bf3112d48_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第八条（节选）　县级以上人民政府组织编制和实施节能中长期专项规划和年度节能计划。
分工和事项分别核对
-/
def check_97994a3462b1_8 : Rule :=
  ⟨"县级以上人民政府", "", .organize, none, "编制和实施节能中长期专项规划和年度节能计划"⟩
theorem rule_97994a3462b1_8 (e : Evidence) :
    review check_97994a3462b1_8 e = .matched ↔ confirmed check_97994a3462b1_8 e :=
  matched_iff check_97994a3462b1_8 e
example : tests check_97994a3462b1_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第十七条（节选）　县级以上机关事务管理部门负责公共机构节能监督管理工作，
分工和事项分别核对
-/
def check_97994a3462b1_17 : Rule :=
  ⟨"县级以上机关事务管理部门", "", .responsible, none, "公共机构节能监督管理工作"⟩
theorem rule_97994a3462b1_17 (e : Evidence) :
    review check_97994a3462b1_17 e = .matched ↔ confirmed check_97994a3462b1_17 e :=
  matched_iff check_97994a3462b1_17 e
example : tests check_97994a3462b1_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第四条（节选）　省人民政府交通运输主管部门主管全省高速公路工作。
分工和明示地域核对
-/
def check_bc3d1024eb4a_4 : Rule :=
  ⟨"省人民政府交通运输主管部门", "", .inCharge, (some "全省"), "高速公路工作"⟩
theorem rule_bc3d1024eb4a_4 (e : Evidence) :
    review check_bc3d1024eb4a_4 e = .matched ↔ confirmed check_bc3d1024eb4a_4 e :=
  matched_iff check_bc3d1024eb4a_4 e
example : tests check_bc3d1024eb4a_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
