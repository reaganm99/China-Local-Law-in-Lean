import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第十四条（节选）　各级绿化委员会组织义务植树活动所需要的苗木费、后期管护费及业务经费，
分工和事项分别核对
-/
def check_8b889ea7ac66_14 : Rule :=
  ⟨"各级绿化委员会", "", .organize, none, "义务植树活动所需要的苗木费、后期管护费及业务经费"⟩
theorem rule_8b889ea7ac66_14 (e : Evidence) :
    review check_8b889ea7ac66_14 e = .matched ↔ confirmed check_8b889ea7ac66_14 e :=
  matched_iff check_8b889ea7ac66_14 e
example : tests check_8b889ea7ac66_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第十三条（节选）　旗县区农业行政主管部门负责基本菜田的生产管理，
分工和事项分别核对
-/
def check_e87c20c9ba9e_13 : Rule :=
  ⟨"旗县区农业行政主管部门", "", .responsible, none, "基本菜田的生产管理"⟩
theorem rule_e87c20c9ba9e_13 (e : Evidence) :
    review check_e87c20c9ba9e_13 e = .matched ↔ confirmed check_e87c20c9ba9e_13 e :=
  matched_iff check_e87c20c9ba9e_13 e
example : tests check_e87c20c9ba9e_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第六条（节选）　市接诉即办工作管理部门，负责全市接诉即办工作的组织协调、规划建设,制定工作制度、办理流程和业务规范，
分工和明示地域核对
-/
def check_31938b23826a_6 : Rule :=
  ⟨"市接诉即办工作管理部门", "", .responsible, (some "全市"), "接诉即办工作的组织协调、规划建设,制定工作制度、办理流程和业务规范"⟩
theorem rule_31938b23826a_6 (e : Evidence) :
    review check_31938b23826a_6 e = .matched ↔ confirmed check_31938b23826a_6 e :=
  matched_iff check_31938b23826a_6 e
example : tests check_31938b23826a_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第三条（节选）　其工作机构具体承担本行政区域内文明行为促进工作的指导协调、督促检查、评估考核工作。
分工和明示地域核对
-/
def check_693b3424b1c4_3 : Rule :=
  ⟨"其工作机构", "具体", .undertake, (some "本行政区域内"), "文明行为促进工作的指导协调、督促检查、评估考核工作"⟩
theorem rule_693b3424b1c4_3 (e : Evidence) :
    review check_693b3424b1c4_3 e = .matched ↔ confirmed check_693b3424b1c4_3 e :=
  matched_iff check_693b3424b1c4_3 e
example : tests check_693b3424b1c4_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第三条（节选）　市和旗县区人民政府残疾人工作委员会，负责组织、协调、指导、督促有关部门做好残疾人事业的工作。
分工和事项分别核对
-/
def check_b0f34160bb11_3 : Rule :=
  ⟨"市和旗县区人民政府残疾人工作委员会", "", .responsible, none, "组织、协调、指导、督促有关部门做好残疾人事业的工作"⟩
theorem rule_b0f34160bb11_3 (e : Evidence) :
    review check_b0f34160bb11_3 e = .matched ↔ confirmed check_b0f34160bb11_3 e :=
  matched_iff check_b0f34160bb11_3 e
example : tests check_b0f34160bb11_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第十七条（节选）　市和旗县区财政部门分别负责本级国家机关、社会团体、全额拨款事业单位残疾人就业保障金划转工作。
分工和事项分别核对
-/
def check_b0f34160bb11_17 : Rule :=
  ⟨"市和旗县区财政部门", "分别", .responsible, none, "本级国家机关、社会团体、全额拨款事业单位残疾人就业保障金划转工作"⟩
theorem rule_b0f34160bb11_17 (e : Evidence) :
    review check_b0f34160bb11_17 e = .matched ↔ confirmed check_b0f34160bb11_17 e :=
  matched_iff check_b0f34160bb11_17 e
example : tests check_b0f34160bb11_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第二十五条（节选）　街道办事处负责组织、指导、协调辖区内物业管理区域业主大会的工作，
分工和事项分别核对
-/
def check_f0d140b1bfe4_25 : Rule :=
  ⟨"街道办事处", "", .responsible, none, "组织、指导、协调辖区内物业管理区域业主大会的工作"⟩
theorem rule_f0d140b1bfe4_25 (e : Evidence) :
    review check_f0d140b1bfe4_25 e = .matched ↔ confirmed check_f0d140b1bfe4_25 e :=
  matched_iff check_f0d140b1bfe4_25 e
example : tests check_f0d140b1bfe4_25 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
