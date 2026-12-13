import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第九条（节选）　省自贸试验区议事协调机构负责统筹协调自贸试验区建设发展工作，
分工和事项分别核对
-/
def check_908c937e56f6_9 : Rule :=
  ⟨"省自贸试验区议事协调机构", "", .responsible, none, "统筹协调自贸试验区建设发展工作"⟩
theorem rule_908c937e56f6_9 (e : Evidence) :
    review check_908c937e56f6_9 e = .matched ↔ confirmed check_908c937e56f6_9 e :=
  matched_iff check_908c937e56f6_9 e
example : tests check_908c937e56f6_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第五条（节选）　省发展和改革部门负责全省公共信用信息管理的综合协调工作，
分工和明示地域核对
-/
def check_9254a041d75b_5 : Rule :=
  ⟨"省发展和改革部门", "", .responsible, (some "全省"), "公共信用信息管理的综合协调工作"⟩
theorem rule_9254a041d75b_5 (e : Evidence) :
    review check_9254a041d75b_5 e = .matched ↔ confirmed check_9254a041d75b_5 e :=
  matched_iff check_9254a041d75b_5 e
example : tests check_9254a041d75b_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第三条（节选）　各级人民政府负责本行政区域内历史文化名城、街区、名镇、名村的保护与监督管理工作，
分工和明示地域核对
-/
def check_40b7dda35bc5_3 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内"), "历史文化名城、街区、名镇、名村的保护与监督管理工作"⟩
theorem rule_40b7dda35bc5_3 (e : Evidence) :
    review check_40b7dda35bc5_3 e = .matched ↔ confirmed check_40b7dda35bc5_3 e :=
  matched_iff check_40b7dda35bc5_3 e
example : tests check_40b7dda35bc5_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第四条（节选）　省司法行政部门负责全省司法鉴定机构、司法鉴定人的审核登记、名册编制和公告，
分工和明示地域核对
-/
def check_e4ea9ff0f7c0_4 : Rule :=
  ⟨"省司法行政部门", "", .responsible, (some "全省"), "司法鉴定机构、司法鉴定人的审核登记、名册编制和公告"⟩
theorem rule_e4ea9ff0f7c0_4 (e : Evidence) :
    review check_e4ea9ff0f7c0_4 e = .matched ↔ confirmed check_e4ea9ff0f7c0_4 e :=
  matched_iff check_e4ea9ff0f7c0_4 e
example : tests check_e4ea9ff0f7c0_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第六条（节选）　各级人民政府负责推行国家全民健身计划和本省实施方案，
分工和事项分别核对
-/
def check_f0cabe18ee21_6 : Rule :=
  ⟨"各级人民政府", "", .responsible, none, "推行国家全民健身计划和本省实施方案"⟩
theorem rule_f0cabe18ee21_6 (e : Evidence) :
    review check_f0cabe18ee21_6 e = .matched ↔ confirmed check_f0cabe18ee21_6 e :=
  matched_iff check_f0cabe18ee21_6 e
example : tests check_f0cabe18ee21_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第四十二条（节选）　农村土地承包纠纷仲裁委员会负责本行政区域内农村土地承包纠纷仲裁工作，
分工和明示地域核对
-/
def check_368ae3638870_42 : Rule :=
  ⟨"农村土地承包纠纷仲裁委员会", "", .responsible, (some "本行政区域内"), "农村土地承包纠纷仲裁工作"⟩
theorem rule_368ae3638870_42 (e : Evidence) :
    review check_368ae3638870_42 e = .matched ↔ confirmed check_368ae3638870_42 e :=
  matched_iff check_368ae3638870_42 e
example : tests check_368ae3638870_42 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第六条（节选）　县级以上人民政府财政部门主管本行政区域内政府非税收入管理工作。
分工和明示地域核对
-/
def check_bfbeabfd8dc9_6 : Rule :=
  ⟨"县级以上人民政府财政部门", "", .inCharge, (some "本行政区域内"), "政府非税收入管理工作"⟩
theorem rule_bfbeabfd8dc9_6 (e : Evidence) :
    review check_bfbeabfd8dc9_6 e = .matched ↔ confirmed check_bfbeabfd8dc9_6 e :=
  matched_iff check_bfbeabfd8dc9_6 e
example : tests check_bfbeabfd8dc9_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第八条（节选）　省档案主管部门主管全省档案工作，
分工和明示地域核对
-/
def check_d499ecdbddb1_8 : Rule :=
  ⟨"省档案主管部门", "", .inCharge, (some "全省"), "档案工作"⟩
theorem rule_d499ecdbddb1_8 (e : Evidence) :
    review check_d499ecdbddb1_8 e = .matched ↔ confirmed check_d499ecdbddb1_8 e :=
  matched_iff check_d499ecdbddb1_8 e
example : tests check_d499ecdbddb1_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第四条（节选）　县级以上人民政府林业行政主管部门主管本行政区域内的林业工作。
分工和明示地域核对
-/
def check_1c112990b7c6_4 : Rule :=
  ⟨"县级以上人民政府林业行政主管部门", "", .inCharge, (some "本行政区域内的"), "林业工作"⟩
theorem rule_1c112990b7c6_4 (e : Evidence) :
    review check_1c112990b7c6_4 e = .matched ↔ confirmed check_1c112990b7c6_4 e :=
  matched_iff check_1c112990b7c6_4 e
example : tests check_1c112990b7c6_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第七条（节选）　省人民政府民政部门主管全省殡葬管理工作。
分工和明示地域核对
-/
def check_a5d48e7916ba_7 : Rule :=
  ⟨"省人民政府民政部门", "", .inCharge, (some "全省"), "殡葬管理工作"⟩
theorem rule_a5d48e7916ba_7 (e : Evidence) :
    review check_a5d48e7916ba_7 e = .matched ↔ confirmed check_a5d48e7916ba_7 e :=
  matched_iff check_a5d48e7916ba_7 e
example : tests check_a5d48e7916ba_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第三十四条（节选）　省气象主管机构负责组织本省气候和大气成分监测、分析和评价，
分工和事项分别核对
-/
def check_7934e130489a_34 : Rule :=
  ⟨"省气象主管机构", "", .responsible, none, "组织本省气候和大气成分监测、分析和评价"⟩
theorem rule_7934e130489a_34 (e : Evidence) :
    review check_7934e130489a_34 e = .matched ↔ confirmed check_7934e130489a_34 e :=
  matched_iff check_7934e130489a_34 e
example : tests check_7934e130489a_34 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
