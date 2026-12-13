import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第六条（节选）　村（居）民委员会协助有关部门做好工业固体废物污染环境防治相关工作。
分工和事项分别核对
-/
def check_5a84f254ab96_6 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "有关部门做好工业固体废物污染环境防治相关工作"⟩
theorem rule_5a84f254ab96_6 (e : Evidence) :
    review check_5a84f254ab96_6 e = .matched ↔ confirmed check_5a84f254ab96_6 e :=
  matched_iff check_5a84f254ab96_6 e
example : tests check_5a84f254ab96_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
