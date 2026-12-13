import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第十一条（节选）　市人民代表大会常务委员会法制工作机构负责编制市人民代表大会常务委员会立法规划草案、立法计划草案，
分工和事项分别核对
-/
def check_4bf95396d49a_11 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", "", .responsible, none, "编制市人民代表大会常务委员会立法规划草案、立法计划草案"⟩
theorem rule_4bf95396d49a_11 (e : Evidence) :
    review check_4bf95396d49a_11 e = .matched ↔ confirmed check_4bf95396d49a_11 e :=
  matched_iff check_4bf95396d49a_11 e
example : tests check_4bf95396d49a_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第十五条（节选）　各单位负责收集和保管本单位及其所属机构形成的文件，
分工和事项分别核对
-/
def check_fe9a5c343e04_15 : Rule :=
  ⟨"各单位", "", .responsible, none, "收集和保管本单位及其所属机构形成的文件"⟩
theorem rule_fe9a5c343e04_15 (e : Evidence) :
    review check_fe9a5c343e04_15 e = .matched ↔ confirmed check_fe9a5c343e04_15 e :=
  matched_iff check_fe9a5c343e04_15 e
example : tests check_fe9a5c343e04_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第六条（节选）　港口主管部门负责组织港口总体规划及各港区规划的编制、修改，
分工和事项分别核对
-/
def check_4ad8bd349c7e_6 : Rule :=
  ⟨"港口主管部门", "", .responsible, none, "组织港口总体规划及各港区规划的编制、修改"⟩
theorem rule_4ad8bd349c7e_6 (e : Evidence) :
    review check_4ad8bd349c7e_6 e = .matched ↔ confirmed check_4ad8bd349c7e_6 e :=
  matched_iff check_4ad8bd349c7e_6 e
example : tests check_4ad8bd349c7e_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第十二条（节选）　市财政部门负责社会保险基金财政专户的管理和监督，
分工和事项分别核对
-/
def check_dca747e4086d_12 : Rule :=
  ⟨"市财政部门", "", .responsible, none, "社会保险基金财政专户的管理和监督"⟩
theorem rule_dca747e4086d_12 (e : Evidence) :
    review check_dca747e4086d_12 e = .matched ↔ confirmed check_dca747e4086d_12 e :=
  matched_iff check_dca747e4086d_12 e
example : tests check_dca747e4086d_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
