import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第十条（节选）　工商行政管理部门负责办理犬只交易市场、犬只经营者工商登记，
分工和事项分别核对
-/
def check_fe3a14d16910_10 : Rule :=
  ⟨"工商行政管理部门", "", .responsible, none, "办理犬只交易市场、犬只经营者工商登记"⟩
theorem rule_fe3a14d16910_10 (e : Evidence) :
    review check_fe3a14d16910_10 e = .matched ↔ confirmed check_fe3a14d16910_10 e :=
  matched_iff check_fe3a14d16910_10 e
example : tests check_fe3a14d16910_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第五条（节选）　教育行政部门负责督促学校建立健全食品安全管理制度，
分工和事项分别核对
-/
def check_1d5d10721ebf_5 : Rule :=
  ⟨"教育行政部门", "", .responsible, none, "督促学校建立健全食品安全管理制度"⟩
theorem rule_1d5d10721ebf_5 (e : Evidence) :
    review check_1d5d10721ebf_5 e = .matched ↔ confirmed check_1d5d10721ebf_5 e :=
  matched_iff check_1d5d10721ebf_5 e
example : tests check_1d5d10721ebf_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第五条（节选）　区县（市）人民政府负责组织实施本辖区生活垃圾分类管理工作，
分工和事项分别核对
-/
def check_c24cfc0948b1_5 : Rule :=
  ⟨"区县（市）人民政府", "", .responsible, none, "组织实施本辖区生活垃圾分类管理工作"⟩
theorem rule_c24cfc0948b1_5 (e : Evidence) :
    review check_c24cfc0948b1_5 e = .matched ↔ confirmed check_c24cfc0948b1_5 e :=
  matched_iff check_c24cfc0948b1_5 e
example : tests check_c24cfc0948b1_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第二十二条（节选）　水库管理机构负责对水源枢纽工程进行日常巡查和维护，
分工和事项分别核对
-/
def check_11efe21df3fe_22 : Rule :=
  ⟨"水库管理机构", "", .responsible, none, "对水源枢纽工程进行日常巡查和维护"⟩
theorem rule_11efe21df3fe_22 (e : Evidence) :
    review check_11efe21df3fe_22 e = .matched ↔ confirmed check_11efe21df3fe_22 e :=
  matched_iff check_11efe21df3fe_22 e
example : tests check_11efe21df3fe_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
