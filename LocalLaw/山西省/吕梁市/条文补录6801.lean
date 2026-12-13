import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第十条（节选）　上级人民政府组织制定并实施本行政区域内的水污染物排放总量控制实施方案。
分工和事项分别核对
-/
def check_f9920f949fbf_10 : Rule :=
  ⟨"上级人民政府", "", .organize, none, "制定并实施本行政区域内的水污染物排放总量控制实施方案"⟩
theorem rule_f9920f949fbf_10 (e : Evidence) :
    review check_f9920f949fbf_10 e = .matched ↔ confirmed check_f9920f949fbf_10 e :=
  matched_iff check_f9920f949fbf_10 e
example : tests check_f9920f949fbf_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
