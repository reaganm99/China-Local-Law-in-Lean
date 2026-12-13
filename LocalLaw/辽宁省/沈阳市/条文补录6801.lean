import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第十六条（节选）　建设单位负责建设工程档案的移交。
分工和事项分别核对
-/
def check_0567c9cbefc0_16 : Rule :=
  ⟨"建设单位", "", .responsible, none, "建设工程档案的移交"⟩
theorem rule_0567c9cbefc0_16 (e : Evidence) :
    review check_0567c9cbefc0_16 e = .matched ↔ confirmed check_0567c9cbefc0_16 e :=
  matched_iff check_0567c9cbefc0_16 e
example : tests check_0567c9cbefc0_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第四条（节选）　市市政设施行政主管部门主管全市城市道路管理工作。
分工和明示地域核对
-/
def check_986a460e49dd_4 : Rule :=
  ⟨"市市政设施行政主管部门", "", .inCharge, (some "全市"), "城市道路管理工作"⟩
theorem rule_986a460e49dd_4 (e : Evidence) :
    review check_986a460e49dd_4 e = .matched ↔ confirmed check_986a460e49dd_4 e :=
  matched_iff check_986a460e49dd_4 e
example : tests check_986a460e49dd_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第十三条（节选）　有关协会组织依照法律、法规和章程，
分工和事项分别核对
-/
def check_0d54bd2d8dd6_13 : Rule :=
  ⟨"有关协会", "", .organize, none, "依照法律、法规和章程"⟩
theorem rule_0d54bd2d8dd6_13 (e : Evidence) :
    review check_0d54bd2d8dd6_13 e = .matched ↔ confirmed check_0d54bd2d8dd6_13 e :=
  matched_iff check_0d54bd2d8dd6_13 e
example : tests check_0d54bd2d8dd6_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
