import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第六条（节选）　市国土空间规划委员会负责主城区规划重大事项的审议和论证工作，
分工和事项分别核对
-/
def check_df4e2491fc71_6 : Rule :=
  ⟨"市国土空间规划委员会", "", .responsible, none, "主城区规划重大事项的审议和论证工作"⟩
theorem rule_df4e2491fc71_6 (e : Evidence) :
    review check_df4e2491fc71_6 e = .matched ↔ confirmed check_df4e2491fc71_6 e :=
  matched_iff check_df4e2491fc71_6 e
example : tests check_df4e2491fc71_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第五条（节选）　居（村）民委员会协助街道办事处、乡（镇）人民政府动员社区（村）成员参与城市管理和服务，
分工和事项分别核对
-/
def check_2aaf9b5d74ea_5 : Rule :=
  ⟨"居（村）民委员会", "", .assist, none, "街道办事处、乡（镇）人民政府动员社区（村）成员参与城市管理和服务"⟩
theorem rule_2aaf9b5d74ea_5 (e : Evidence) :
    review check_2aaf9b5d74ea_5 e = .matched ↔ confirmed check_2aaf9b5d74ea_5 e :=
  matched_iff check_2aaf9b5d74ea_5 e
example : tests check_2aaf9b5d74ea_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
