import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第八条（节选）　市人民政府文化旅游主管部门具体负责全市的河湟文化保护及相关工作。
分工和明示地域核对
-/
def check_1d37096abfea_8 : Rule :=
  ⟨"市人民政府文化旅游主管部门", "具体", .responsible, (some "全市的"), "河湟文化保护及相关工作"⟩
theorem rule_1d37096abfea_8 (e : Evidence) :
    review check_1d37096abfea_8 e = .matched ↔ confirmed check_1d37096abfea_8 e :=
  matched_iff check_1d37096abfea_8 e
example : tests check_1d37096abfea_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
