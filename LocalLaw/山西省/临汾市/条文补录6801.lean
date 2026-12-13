import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第十条（节选）　非物质文化遗产保护工作机构组织开展非物质文化遗产的普查、发掘、整理、评审、认定和研究工作，
分工和事项分别核对
-/
def check_b15b918371c3_10 : Rule :=
  ⟨"非物质文化遗产保护工作机构", "", .organize, none, "开展非物质文化遗产的普查、发掘、整理、评审、认定和研究工作"⟩
theorem rule_b15b918371c3_10 (e : Evidence) :
    review check_b15b918371c3_10 e = .matched ↔ confirmed check_b15b918371c3_10 e :=
  matched_iff check_b15b918371c3_10 e
example : tests check_b15b918371c3_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
