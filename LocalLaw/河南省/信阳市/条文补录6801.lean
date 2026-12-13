import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第十一条（节选）　市文化文物旅游主管部门组织专家对红色资源保护名录建议名单进行论证，
分工和事项分别核对
-/
def check_9d14e8868137_11 : Rule :=
  ⟨"市文化文物旅游主管部门", "", .organize, none, "专家对红色资源保护名录建议名单进行论证"⟩
theorem rule_9d14e8868137_11 (e : Evidence) :
    review check_9d14e8868137_11 e = .matched ↔ confirmed check_9d14e8868137_11 e :=
  matched_iff check_9d14e8868137_11 e
example : tests check_9d14e8868137_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
