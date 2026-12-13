import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
原文节选
第十一条（节选）　乡镇人民政府负责辖区内集体和个人所有的枯死松树的调查、清理工作，
分工和明示地域核对
-/
def check_664bf67f0ee1_11 : Rule :=
  ⟨"乡镇人民政府", "", .responsible, (some "辖区内"), "集体和个人所有的枯死松树的调查、清理工作"⟩
theorem rule_664bf67f0ee1_11 (e : Evidence) :
    review check_664bf67f0ee1_11 e = .matched ↔ confirmed check_664bf67f0ee1_11 e :=
  matched_iff check_664bf67f0ee1_11 e
example : tests check_664bf67f0ee1_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第五条（节选）　黄山市人民政府牵头组织管委会和休宁县、黟县人民政府就风景区资源保护利用中的重大事项建立沟通协调机制。
分工和事项分别核对
-/
def check_cd4986b2bce7_5 : Rule :=
  ⟨"黄山市人民政府", "牵头", .organize, none, "管委会和休宁县、黟县人民政府就风景区资源保护利用中的重大事项建立沟通协调机制"⟩
theorem rule_cd4986b2bce7_5 (e : Evidence) :
    review check_cd4986b2bce7_5 e = .matched ↔ confirmed check_cd4986b2bce7_5 e :=
  matched_iff check_cd4986b2bce7_5 e
example : tests check_cd4986b2bce7_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
