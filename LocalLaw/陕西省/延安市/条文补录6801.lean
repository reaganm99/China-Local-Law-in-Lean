import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第五条（节选）　延安革命纪念地管理机构组织开展革命旧址的保护、管理和利用工作。
分工和事项分别核对
-/
def check_424ec1f04578_5 : Rule :=
  ⟨"延安革命纪念地管理机构", "", .organize, none, "开展革命旧址的保护、管理和利用工作"⟩
theorem rule_424ec1f04578_5 (e : Evidence) :
    review check_424ec1f04578_5 e = .matched ↔ confirmed check_424ec1f04578_5 e :=
  matched_iff check_424ec1f04578_5 e
example : tests check_424ec1f04578_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
