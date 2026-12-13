import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第三十一条（节选）　县（区）公路管理机构负责管理和保护农村公路，
分工和事项分别核对
-/
def check_a7603b28a18e_31 : Rule :=
  ⟨"县（区）公路管理机构", "", .responsible, none, "管理和保护农村公路"⟩
theorem rule_a7603b28a18e_31 (e : Evidence) :
    review check_a7603b28a18e_31 e = .matched ↔ confirmed check_a7603b28a18e_31 e :=
  matched_iff check_a7603b28a18e_31 e
example : tests check_a7603b28a18e_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第十二条（节选）　生态环境行政主管部门组织编制固体废物污染环境防治规划，
分工和事项分别核对
-/
def check_121b064c85d5_12 : Rule :=
  ⟨"生态环境行政主管部门", "", .organize, none, "编制固体废物污染环境防治规划"⟩
theorem rule_121b064c85d5_12 (e : Evidence) :
    review check_121b064c85d5_12 e = .matched ↔ confirmed check_121b064c85d5_12 e :=
  matched_iff check_121b064c85d5_12 e
example : tests check_121b064c85d5_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第五条（节选）　村（居）民委员会依法协助做好妇女权益保障工作。
分工和事项分别核对
-/
def check_b4f23f7b5c93_5 : Rule :=
  ⟨"村（居）民委员会", "依法", .assist, none, "做好妇女权益保障工作"⟩
theorem rule_b4f23f7b5c93_5 (e : Evidence) :
    review check_b4f23f7b5c93_5 e = .matched ↔ confirmed check_b4f23f7b5c93_5 e :=
  matched_iff check_b4f23f7b5c93_5 e
example : tests check_b4f23f7b5c93_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第六条（节选）　市和区（县）志愿者协会负责组织、指导、协调本行政区域内的志愿服务活动。
分工和事项分别核对
-/
def check_da3237635d9a_6 : Rule :=
  ⟨"市和区（县）志愿者协会", "", .responsible, none, "组织、指导、协调本行政区域内的志愿服务活动"⟩
theorem rule_da3237635d9a_6 (e : Evidence) :
    review check_da3237635d9a_6 e = .matched ↔ confirmed check_da3237635d9a_6 e :=
  matched_iff check_da3237635d9a_6 e
example : tests check_da3237635d9a_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第六条（节选）　精神文明建设指导委员会负责统筹推进本行政区域内文明行为促进工作，
分工和事项分别核对
-/
def check_df0d94c62513_6 : Rule :=
  ⟨"精神文明建设指导委员会", "", .responsible, none, "统筹推进本行政区域内文明行为促进工作"⟩
theorem rule_df0d94c62513_6 (e : Evidence) :
    review check_df0d94c62513_6 e = .matched ↔ confirmed check_df0d94c62513_6 e :=
  matched_iff check_df0d94c62513_6 e
example : tests check_df0d94c62513_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第七条（节选）　市公共信用信息管理机构负责归集、共享公共信用信息，
分工和事项分别核对
-/
def check_515e0fb155dc_7 : Rule :=
  ⟨"市公共信用信息管理机构", "", .responsible, none, "归集、共享公共信用信息"⟩
theorem rule_515e0fb155dc_7 (e : Evidence) :
    review check_515e0fb155dc_7 e = .matched ↔ confirmed check_515e0fb155dc_7 e :=
  matched_iff check_515e0fb155dc_7 e
example : tests check_515e0fb155dc_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第七条（节选）　科学技术行政主管部门负责拟定科普工作规划和年度计划并组织实施，
分工和事项分别核对
-/
def check_f49981c16bb1_7 : Rule :=
  ⟨"科学技术行政主管部门", "", .responsible, none, "拟定科普工作规划和年度计划并组织实施"⟩
theorem rule_f49981c16bb1_7 (e : Evidence) :
    review check_f49981c16bb1_7 e = .matched ↔ confirmed check_f49981c16bb1_7 e :=
  matched_iff check_f49981c16bb1_7 e
example : tests check_f49981c16bb1_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第七条（节选）　市科技行政主管部门负责本市科学技术进步工作的统筹协调、组织推进、服务保障和管理监督，
分工和事项分别核对
-/
def check_3287e27298cb_7 : Rule :=
  ⟨"市科技行政主管部门", "", .responsible, none, "本市科学技术进步工作的统筹协调、组织推进、服务保障和管理监督"⟩
theorem rule_3287e27298cb_7 (e : Evidence) :
    review check_3287e27298cb_7 e = .matched ↔ confirmed check_3287e27298cb_7 e :=
  matched_iff check_3287e27298cb_7 e
example : tests check_3287e27298cb_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第十条（节选）　区水行政主管部门负责管理的防洪堤管理范围和保护范围，
分工和事项分别核对
-/
def check_4a06e3ccb353_10 : Rule :=
  ⟨"区水行政主管部门", "", .responsible, none, "管理的防洪堤管理范围和保护范围"⟩
theorem rule_4a06e3ccb353_10 (e : Evidence) :
    review check_4a06e3ccb353_10 e = .matched ↔ confirmed check_4a06e3ccb353_10 e :=
  matched_iff check_4a06e3ccb353_10 e
example : tests check_4a06e3ccb353_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第七条（节选）　指导委员会办公室负责预防职务犯罪的日常工作。
分工和事项分别核对
-/
def check_05ec6cf29c2d_7 : Rule :=
  ⟨"指导委员会办公室", "", .responsible, none, "预防职务犯罪的日常工作"⟩
theorem rule_05ec6cf29c2d_7 (e : Evidence) :
    review check_05ec6cf29c2d_7 e = .matched ↔ confirmed check_05ec6cf29c2d_7 e :=
  matched_iff check_05ec6cf29c2d_7 e
example : tests check_05ec6cf29c2d_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
