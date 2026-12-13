import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第四条（节选）　市和崖州区人民政府负责本行政区域内历史文化名镇、名村的保护、利用与监督管理工作，
分工和明示地域核对
-/
def check_f3a2a7d50f39_4 : Rule :=
  ⟨"市和崖州区人民政府", "", .responsible, (some "本行政区域内"), "历史文化名镇、名村的保护、利用与监督管理工作"⟩
theorem rule_f3a2a7d50f39_4 (e : Evidence) :
    review check_f3a2a7d50f39_4 e = .matched ↔ confirmed check_f3a2a7d50f39_4 e :=
  matched_iff check_f3a2a7d50f39_4 e
example : tests check_f3a2a7d50f39_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
