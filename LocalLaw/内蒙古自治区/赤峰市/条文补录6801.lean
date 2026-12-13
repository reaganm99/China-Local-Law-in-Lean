import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第六条（节选）　旗县区人民政府具体负责本行政区域内禁牧休牧和草畜平衡工作。
分工和明示地域核对
-/
def check_eb9d6bd10dd5_6 : Rule :=
  ⟨"旗县区人民政府", "具体", .responsible, (some "本行政区域内"), "禁牧休牧和草畜平衡工作"⟩
theorem rule_eb9d6bd10dd5_6 (e : Evidence) :
    review check_eb9d6bd10dd5_6 e = .matched ↔ confirmed check_eb9d6bd10dd5_6 e :=
  matched_iff check_eb9d6bd10dd5_6 e
example : tests check_eb9d6bd10dd5_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
