import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第十九条（节选）　省人民代表大会常务委员会有关工作机构依法协助财政经济委员会开展相关具体监督工作。
分工和事项分别核对
-/
def check_5030e1fb82bc_19 : Rule :=
  ⟨"省人民代表大会常务委员会有关工作机构", "依法", .assist, none, "财政经济委员会开展相关具体监督工作"⟩
theorem rule_5030e1fb82bc_19 (e : Evidence) :
    review check_5030e1fb82bc_19 e = .matched ↔ confirmed check_5030e1fb82bc_19 e :=
  matched_iff check_5030e1fb82bc_19 e
example : tests check_5030e1fb82bc_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《河南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0eb47838b2
原文节选
第三条（节选）　省人大常委会代表工作机构负责联系代表的日常工作，
分工和事项分别核对
-/
def check_8d91c0076f87_3 : Rule :=
  ⟨"省人大常委会代表工作机构", "", .responsible, none, "联系代表的日常工作"⟩
theorem rule_8d91c0076f87_3 (e : Evidence) :
    review check_8d91c0076f87_3 e = .matched ↔ confirmed check_8d91c0076f87_3 e :=
  matched_iff check_8d91c0076f87_3 e
example : tests check_8d91c0076f87_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第六条（节选）　县级以上交通运输主管部门主管本行政区域内的公路事业。
分工和明示地域核对
-/
def check_23b4da955db5_6 : Rule :=
  ⟨"县级以上交通运输主管部门", "", .inCharge, (some "本行政区域内的"), "公路事业"⟩
theorem rule_23b4da955db5_6 (e : Evidence) :
    review check_23b4da955db5_6 e = .matched ↔ confirmed check_23b4da955db5_6 e :=
  matched_iff check_23b4da955db5_6 e
example : tests check_23b4da955db5_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第二十四条（节选）　交通运输主管部门负责管理和保护公路、公路用地和公路设施，
分工和事项分别核对
-/
def check_23b4da955db5_24 : Rule :=
  ⟨"交通运输主管部门", "", .responsible, none, "管理和保护公路、公路用地和公路设施"⟩
theorem rule_23b4da955db5_24 (e : Evidence) :
    review check_23b4da955db5_24 e = .matched ↔ confirmed check_23b4da955db5_24 e :=
  matched_iff check_23b4da955db5_24 e
example : tests check_23b4da955db5_24 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第十四条（节选）　相关县级以上人民政府负责航道和港口的用地手续办理等工作，
分工和事项分别核对
-/
def check_35f68b6191dd_14 : Rule :=
  ⟨"相关县级以上人民政府", "", .responsible, none, "航道和港口的用地手续办理等工作"⟩
theorem rule_35f68b6191dd_14 (e : Evidence) :
    review check_35f68b6191dd_14 e = .matched ↔ confirmed check_35f68b6191dd_14 e :=
  matched_iff check_35f68b6191dd_14 e
example : tests check_35f68b6191dd_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第五条（节选）　县级以上交通运输主管部门负责本行政区域内的农村公路工作，
分工和明示地域核对
-/
def check_9104310cc12f_5 : Rule :=
  ⟨"县级以上交通运输主管部门", "", .responsible, (some "本行政区域内的"), "农村公路工作"⟩
theorem rule_9104310cc12f_5 (e : Evidence) :
    review check_9104310cc12f_5 e = .matched ↔ confirmed check_9104310cc12f_5 e :=
  matched_iff check_9104310cc12f_5 e
example : tests check_9104310cc12f_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第二十六条（节选）　县级以上人民政府组织编制国民经济和社会发展年度计划，
分工和事项分别核对
-/
def check_d8803f276de1_26 : Rule :=
  ⟨"县级以上人民政府", "", .organize, none, "编制国民经济和社会发展年度计划"⟩
theorem rule_d8803f276de1_26 (e : Evidence) :
    review check_d8803f276de1_26 e = .matched ↔ confirmed check_d8803f276de1_26 e :=
  matched_iff check_d8803f276de1_26 e
example : tests check_d8803f276de1_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第十一条（节选）　省司法行政部门负责审核登记面向社会服务的司法鉴定机构，
分工和事项分别核对
-/
def check_d3a4547c00b5_11 : Rule :=
  ⟨"省司法行政部门", "", .responsible, none, "审核登记面向社会服务的司法鉴定机构"⟩
theorem rule_d3a4547c00b5_11 (e : Evidence) :
    review check_d3a4547c00b5_11 e = .matched ↔ confirmed check_d3a4547c00b5_11 e :=
  matched_iff check_d3a4547c00b5_11 e
example : tests check_d3a4547c00b5_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第六条（节选）　省人民政府主管全省地方铁路和与地方铁路接轨的铁路专用线工作。
分工和明示地域核对
-/
def check_0a94fb1f6351_6 : Rule :=
  ⟨"省人民政府", "", .inCharge, (some "全省"), "地方铁路和与地方铁路接轨的铁路专用线工作"⟩
theorem rule_0a94fb1f6351_6 (e : Evidence) :
    review check_0a94fb1f6351_6 e = .matched ↔ confirmed check_0a94fb1f6351_6 e :=
  matched_iff check_0a94fb1f6351_6 e
example : tests check_0a94fb1f6351_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第五条（节选）　县级以上人民政府农业行政部门主管本行政区域内的农业技术推广工作。
分工和明示地域核对
-/
def check_961dcc051eac_5 : Rule :=
  ⟨"县级以上人民政府农业行政部门", "", .inCharge, (some "本行政区域内的"), "农业技术推广工作"⟩
theorem rule_961dcc051eac_5 (e : Evidence) :
    review check_961dcc051eac_5 e = .matched ↔ confirmed check_961dcc051eac_5 e :=
  matched_iff check_961dcc051eac_5 e
example : tests check_961dcc051eac_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第十二条（节选）　省人民政府组织编制省域城镇体系规划，
分工和事项分别核对
-/
def check_dfa23be1148e_12 : Rule :=
  ⟨"省人民政府", "", .organize, none, "编制省域城镇体系规划"⟩
theorem rule_dfa23be1148e_12 (e : Evidence) :
    review check_dfa23be1148e_12 e = .matched ↔ confirmed check_dfa23be1148e_12 e :=
  matched_iff check_dfa23be1148e_12 e
example : tests check_dfa23be1148e_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第十五条（节选）　城市人民政府组织编制城市总体规划。
分工和事项分别核对
-/
def check_dfa23be1148e_15 : Rule :=
  ⟨"城市人民政府", "", .organize, none, "编制城市总体规划"⟩
theorem rule_dfa23be1148e_15 (e : Evidence) :
    review check_dfa23be1148e_15 e = .matched ↔ confirmed check_dfa23be1148e_15 e :=
  matched_iff check_dfa23be1148e_15 e
example : tests check_dfa23be1148e_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第五条（节选）　各级基层群众自治指导监督部门负责指导和监督城市基层群众自治工作。
分工和事项分别核对
-/
def check_d2dd28b37cc8_5 : Rule :=
  ⟨"各级基层群众自治指导监督部门", "", .responsible, none, "指导和监督城市基层群众自治工作"⟩
theorem rule_d2dd28b37cc8_5 (e : Evidence) :
    review check_d2dd28b37cc8_5 e = .matched ↔ confirmed check_d2dd28b37cc8_5 e :=
  matched_iff check_d2dd28b37cc8_5 e
example : tests check_d2dd28b37cc8_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第六条（节选）　各级基层群众自治指导监督部门负责指导和监督农村基层群众自治工作。
分工和事项分别核对
-/
def check_d0c5150030bb_6 : Rule :=
  ⟨"各级基层群众自治指导监督部门", "", .responsible, none, "指导和监督农村基层群众自治工作"⟩
theorem rule_d0c5150030bb_6 (e : Evidence) :
    review check_d0c5150030bb_6 e = .matched ↔ confirmed check_d0c5150030bb_6 e :=
  matched_iff check_d0c5150030bb_6 e
example : tests check_d0c5150030bb_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第五条（节选）　省广播电视行政部门主管全省的广播电视活动，
分工和明示地域核对
-/
def check_ea0cb3dc4372_5 : Rule :=
  ⟨"省广播电视行政部门", "", .inCharge, (some "全省的"), "广播电视活动"⟩
theorem rule_ea0cb3dc4372_5 (e : Evidence) :
    review check_ea0cb3dc4372_5 e = .matched ↔ confirmed check_ea0cb3dc4372_5 e :=
  matched_iff check_ea0cb3dc4372_5 e
example : tests check_ea0cb3dc4372_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第四条（节选）　新乡市文物行政管理部门主管潞简王墓的保护管理工作。
分工和事项分别核对
-/
def check_380f58847a3a_4 : Rule :=
  ⟨"新乡市文物行政管理部门", "", .inCharge, none, "潞简王墓的保护管理工作"⟩
theorem rule_380f58847a3a_4 (e : Evidence) :
    review check_380f58847a3a_4 e = .matched ↔ confirmed check_380f58847a3a_4 e :=
  matched_iff check_380f58847a3a_4 e
example : tests check_380f58847a3a_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第八条（节选）　省机关事务管理部门主管省直机关运行保障工作，
分工和事项分别核对
-/
def check_adac27b83a11_8 : Rule :=
  ⟨"省机关事务管理部门", "", .inCharge, none, "省直机关运行保障工作"⟩
theorem rule_adac27b83a11_8 (e : Evidence) :
    review check_adac27b83a11_8 e = .matched ↔ confirmed check_adac27b83a11_8 e :=
  matched_iff check_adac27b83a11_8 e
example : tests check_adac27b83a11_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第十三条（节选）　县级以上机关事务管理部门负责本级机关用地、办公用房及其附属设施等不动产普查登记，
分工和事项分别核对
-/
def check_adac27b83a11_13 : Rule :=
  ⟨"县级以上机关事务管理部门", "", .responsible, none, "本级机关用地、办公用房及其附属设施等不动产普查登记"⟩
theorem rule_adac27b83a11_13 (e : Evidence) :
    review check_adac27b83a11_13 e = .matched ↔ confirmed check_adac27b83a11_13 e :=
  matched_iff check_adac27b83a11_13 e
example : tests check_adac27b83a11_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第五条（节选）　县级以上气象主管机构负责本行政区域内气候资源保护与开发利用工作的指导监督，
分工和明示地域核对
-/
def check_aa763e748043_5 : Rule :=
  ⟨"县级以上气象主管机构", "", .responsible, (some "本行政区域内"), "气候资源保护与开发利用工作的指导监督"⟩
theorem rule_aa763e748043_5 (e : Evidence) :
    review check_aa763e748043_5 e = .matched ↔ confirmed check_aa763e748043_5 e :=
  matched_iff check_aa763e748043_5 e
example : tests check_aa763e748043_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第二十六条（节选）　县级以上人民政府组织有关部门编制需要进行气候可行性论证的项目指导目录。
分工和事项分别核对
-/
def check_aa763e748043_26 : Rule :=
  ⟨"县级以上人民政府", "", .organize, none, "有关部门编制需要进行气候可行性论证的项目指导目录"⟩
theorem rule_aa763e748043_26 (e : Evidence) :
    review check_aa763e748043_26 e = .matched ↔ confirmed check_aa763e748043_26 e :=
  matched_iff check_aa763e748043_26 e
example : tests check_aa763e748043_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第三条（节选）　省人民政府水行政主管部门负责全省的水文工作，
分工和明示地域核对
-/
def check_458597ad7836_3 : Rule :=
  ⟨"省人民政府水行政主管部门", "", .responsible, (some "全省的"), "水文工作"⟩
theorem rule_458597ad7836_3 (e : Evidence) :
    review check_458597ad7836_3 e = .matched ↔ confirmed check_458597ad7836_3 e :=
  matched_iff check_458597ad7836_3 e
example : tests check_458597ad7836_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第四条（节选）　省烟草专卖行政主管部门主管本省烟草专卖工作。
分工和事项分别核对
-/
def check_c80d7d012819_4 : Rule :=
  ⟨"省烟草专卖行政主管部门", "", .inCharge, none, "本省烟草专卖工作"⟩
theorem rule_c80d7d012819_4 (e : Evidence) :
    review check_c80d7d012819_4 e = .matched ↔ confirmed check_c80d7d012819_4 e :=
  matched_iff check_c80d7d012819_4 e
example : tests check_c80d7d012819_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第八条（节选）　社区居（村）民委员会协助街道办事处、乡镇人民政府做好物业管理的相关工作。
分工和事项分别核对
-/
def check_f97e84ca3def_8 : Rule :=
  ⟨"社区居（村）民委员会", "", .assist, none, "街道办事处、乡镇人民政府做好物业管理的相关工作"⟩
theorem rule_f97e84ca3def_8 (e : Evidence) :
    review check_f97e84ca3def_8 e = .matched ↔ confirmed check_f97e84ca3def_8 e :=
  matched_iff check_f97e84ca3def_8 e
example : tests check_f97e84ca3def_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第七条（节选）　科学技术协会组织开展群众性、社会性、经常性的科普活动，
分工和事项分别核对
-/
def check_0f80bf35f19a_7 : Rule :=
  ⟨"科学技术协会", "", .organize, none, "开展群众性、社会性、经常性的科普活动"⟩
theorem rule_0f80bf35f19a_7 (e : Evidence) :
    review check_0f80bf35f19a_7 e = .matched ↔ confirmed check_0f80bf35f19a_7 e :=
  matched_iff check_0f80bf35f19a_7 e
example : tests check_0f80bf35f19a_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第九条（节选）　村（居）民委员会协助乡镇人民政府、街道办事处开展食品安全宣传，
分工和事项分别核对
-/
def check_a3d89c95c867_9 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "乡镇人民政府、街道办事处开展食品安全宣传"⟩
theorem rule_a3d89c95c867_9 (e : Evidence) :
    review check_a3d89c95c867_9 e = .matched ↔ confirmed check_a3d89c95c867_9 e :=
  matched_iff check_a3d89c95c867_9 e
example : tests check_a3d89c95c867_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
