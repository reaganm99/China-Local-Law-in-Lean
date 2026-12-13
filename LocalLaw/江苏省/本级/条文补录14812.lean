import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第五十七条（节选）　县级以上地方人民政府统一负责旅游安全工作，
分工和事项分别核对
-/
def check_744ed1c0d3b9_57 : Rule :=
  ⟨"县级以上地方人民政府", "统一", .responsible, none, "旅游安全工作"⟩
theorem rule_744ed1c0d3b9_57 (e : Evidence) :
    review check_744ed1c0d3b9_57 e = .matched ↔ confirmed check_744ed1c0d3b9_57 e :=
  matched_iff check_744ed1c0d3b9_57 e
example : tests check_744ed1c0d3b9_57 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
