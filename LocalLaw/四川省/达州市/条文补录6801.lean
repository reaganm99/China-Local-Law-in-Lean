import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第三十四条（节选）　乡（镇）人民政府负责本行政区域内传统村落的日常管理，
分工和明示地域核对
-/
def check_d2db3588535e_34 : Rule :=
  ⟨"乡（镇）人民政府", "", .responsible, (some "本行政区域内"), "传统村落的日常管理"⟩
theorem rule_d2db3588535e_34 (e : Evidence) :
    review check_d2db3588535e_34 e = .matched ↔ confirmed check_d2db3588535e_34 e :=
  matched_iff check_d2db3588535e_34 e
example : tests check_d2db3588535e_34 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
