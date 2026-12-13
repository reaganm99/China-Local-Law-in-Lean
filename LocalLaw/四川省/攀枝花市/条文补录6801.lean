import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第十一条（节选）　观音岩引水工程运营管理单位负责界桩、公告牌和安全隔离设施的埋设以及日常管护工作。
分工和事项分别核对
-/
def check_db7acd05272a_11 : Rule :=
  ⟨"观音岩引水工程运营管理单位", "", .responsible, none, "界桩、公告牌和安全隔离设施的埋设以及日常管护工作"⟩
theorem rule_db7acd05272a_11 (e : Evidence) :
    review check_db7acd05272a_11 e = .matched ↔ confirmed check_db7acd05272a_11 e :=
  matched_iff check_db7acd05272a_11 e
example : tests check_db7acd05272a_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
