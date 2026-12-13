import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第四条（节选）　本市各级人民政府负责本行政区域内的消防工作，
分工和明示地域核对
-/
def check_3c46f8904565_4 : Rule :=
  ⟨"本市各级人民政府", "", .responsible, (some "本行政区域内的"), "消防工作"⟩
theorem rule_3c46f8904565_4 (e : Evidence) :
    review check_3c46f8904565_4 e = .matched ↔ confirmed check_3c46f8904565_4 e :=
  matched_iff check_3c46f8904565_4 e
example : tests check_3c46f8904565_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
