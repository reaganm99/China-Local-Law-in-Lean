import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第七条（节选）　统万城遗址所在地的村民委员会协助开展遗址保护工作，
分工和事项分别核对
-/
def check_e57a31b82af3_7 : Rule :=
  ⟨"统万城遗址所在地的村民委员会", "", .assist, none, "开展遗址保护工作"⟩
theorem rule_e57a31b82af3_7 (e : Evidence) :
    review check_e57a31b82af3_7 e = .matched ↔ confirmed check_e57a31b82af3_7 e :=
  matched_iff check_e57a31b82af3_7 e
example : tests check_e57a31b82af3_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第二十三条（节选）　文化和旅游主管部门具体负责加强与周边地区相关部门之间的工作协作，
分工和事项分别核对
-/
def check_ec45eede29ec_23 : Rule :=
  ⟨"文化和旅游主管部门", "具体", .responsible, none, "加强与周边地区相关部门之间的工作协作"⟩
theorem rule_ec45eede29ec_23 (e : Evidence) :
    review check_ec45eede29ec_23 e = .matched ↔ confirmed check_ec45eede29ec_23 e :=
  matched_iff check_ec45eede29ec_23 e
example : tests check_ec45eede29ec_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
