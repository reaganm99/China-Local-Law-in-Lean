import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第十四条（节选）　村（居）民委员会组织村（居）民依法制定或者修改村民自治章程、村规民约（居民公约），
分工和事项分别核对
-/
def check_0adaa575d7d1_14 : Rule :=
  ⟨"村（居）民委员会", "", .organize, none, "村（居）民依法制定或者修改村民自治章程、村规民约（居民公约）"⟩
theorem rule_0adaa575d7d1_14 (e : Evidence) :
    review check_0adaa575d7d1_14 e = .matched ↔ confirmed check_0adaa575d7d1_14 e :=
  matched_iff check_0adaa575d7d1_14 e
example : tests check_0adaa575d7d1_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
