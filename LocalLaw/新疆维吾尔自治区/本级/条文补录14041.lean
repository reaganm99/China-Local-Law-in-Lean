import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第六条（节选）　自治区人民政府市场监督管理部门负责全区的产品质量监督管理工作，
分工和事项分别核对
-/
def check_8cdc854803cc_6 : Rule :=
  ⟨"自治区人民政府市场监督管理部门", "", .responsible, none, "全区的产品质量监督管理工作"⟩
theorem rule_8cdc854803cc_6 (e : Evidence) :
    review check_8cdc854803cc_6 e = .matched ↔ confirmed check_8cdc854803cc_6 e :=
  matched_iff check_8cdc854803cc_6 e
example : tests check_8cdc854803cc_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第七条（节选）　县级以上人民政府自然资源主管部门负责对地质灾害防治工作进行组织、指导、协调和监督，
分工和事项分别核对
-/
def check_0f91cdb3f4e2_7 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "", .responsible, none, "对地质灾害防治工作进行组织、指导、协调和监督"⟩
theorem rule_0f91cdb3f4e2_7 (e : Evidence) :
    review check_0f91cdb3f4e2_7 e = .matched ↔ confirmed check_0f91cdb3f4e2_7 e :=
  matched_iff check_0f91cdb3f4e2_7 e
example : tests check_0f91cdb3f4e2_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第三十条（节选）　县级以上人民政府应当组织有关部门加强对地质灾害防治工作的监督检查，
分工和事项分别核对
-/
def check_0f91cdb3f4e2_30 : Rule :=
  ⟨"县级以上人民政府", "应当", .organize, none, "有关部门加强对地质灾害防治工作的监督检查"⟩
theorem rule_0f91cdb3f4e2_30 (e : Evidence) :
    review check_0f91cdb3f4e2_30 e = .matched ↔ confirmed check_0f91cdb3f4e2_30 e :=
  matched_iff check_0f91cdb3f4e2_30 e
example : tests check_0f91cdb3f4e2_30 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第四条（节选）　县级以上人民政府城乡规划行政主管部门统一负责本行政区域内的城乡规划管理工作。
分工和明示地域核对
-/
def check_751548831eca_4 : Rule :=
  ⟨"县级以上人民政府城乡规划行政主管部门", "统一", .responsible, (some "本行政区域内的"), "城乡规划管理工作"⟩
theorem rule_751548831eca_4 (e : Evidence) :
    review check_751548831eca_4 e = .matched ↔ confirmed check_751548831eca_4 e :=
  matched_iff check_751548831eca_4 e
example : tests check_751548831eca_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第五十五条（节选）　农业机械行政管理部门所属的农机安全监理机构负责拖拉机的安全监理，
分工和事项分别核对
-/
def check_bed1f4886268_55 : Rule :=
  ⟨"农业机械行政管理部门所属的农机安全监理机构", "", .responsible, none, "拖拉机的安全监理"⟩
theorem rule_bed1f4886268_55 (e : Evidence) :
    review check_bed1f4886268_55 e = .matched ↔ confirmed check_bed1f4886268_55 e :=
  matched_iff check_bed1f4886268_55 e
example : tests check_bed1f4886268_55 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第十七条（节选）　县级以上人民政府组织实施本行政区域文化和旅游发展规划，
分工和事项分别核对
-/
def check_75d03c0d81c4_17 : Rule :=
  ⟨"县级以上人民政府", "", .organize, none, "实施本行政区域文化和旅游发展规划"⟩
theorem rule_75d03c0d81c4_17 (e : Evidence) :
    review check_75d03c0d81c4_17 e = .matched ↔ confirmed check_75d03c0d81c4_17 e :=
  matched_iff check_75d03c0d81c4_17 e
example : tests check_75d03c0d81c4_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第二十八条（节选）　县级以上人民政府负责一般湿地的综合整治和修复，
分工和事项分别核对
-/
def check_a8a0ffc29d56_28 : Rule :=
  ⟨"县级以上人民政府", "", .responsible, none, "一般湿地的综合整治和修复"⟩
theorem rule_a8a0ffc29d56_28 (e : Evidence) :
    review check_a8a0ffc29d56_28 e = .matched ↔ confirmed check_a8a0ffc29d56_28 e :=
  matched_iff check_a8a0ffc29d56_28 e
example : tests check_a8a0ffc29d56_28 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
