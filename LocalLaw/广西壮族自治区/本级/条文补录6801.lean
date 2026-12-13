import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第六条（节选）　平陆运河运营单位，负责平陆运河运营、维护、保护等工作，
分工和事项分别核对
-/
def check_f953ef1d4022_6 : Rule :=
  ⟨"平陆运河运营单位", "", .responsible, none, "平陆运河运营、维护、保护等工作"⟩
theorem rule_f953ef1d4022_6 (e : Evidence) :
    review check_f953ef1d4022_6 e = .matched ↔ confirmed check_f953ef1d4022_6 e :=
  matched_iff check_f953ef1d4022_6 e
example : tests check_f953ef1d4022_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
