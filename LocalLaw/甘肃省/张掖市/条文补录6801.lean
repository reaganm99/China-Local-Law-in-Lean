import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第三十一条（节选）　市发展改革部门负责市信用信息共享平台的建设、维护和运行，
分工和事项分别核对
-/
def check_409d5a319aa2_31 : Rule :=
  ⟨"市发展改革部门", "", .responsible, none, "市信用信息共享平台的建设、维护和运行"⟩
theorem rule_409d5a319aa2_31 (e : Evidence) :
    review check_409d5a319aa2_31 e = .matched ↔ confirmed check_409d5a319aa2_31 e :=
  matched_iff check_409d5a319aa2_31 e
example : tests check_409d5a319aa2_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
