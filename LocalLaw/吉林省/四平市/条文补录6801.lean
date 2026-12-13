import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第四条（节选）　县（市）区人民政府组织落实乡村人居环境治理工作，
分工和事项分别核对
-/
def check_89e75b2d1ba3_4 : Rule :=
  ⟨"县（市）区人民政府", "", .organize, none, "落实乡村人居环境治理工作"⟩
theorem rule_89e75b2d1ba3_4 (e : Evidence) :
    review check_89e75b2d1ba3_4 e = .matched ↔ confirmed check_89e75b2d1ba3_4 e :=
  matched_iff check_89e75b2d1ba3_4 e
example : tests check_89e75b2d1ba3_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
