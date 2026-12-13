import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第七条（节选）　3.指导村（居）民委员会组织制定水环境保护村规民约（居民公约）并督促实施；
分工和事项分别核对
-/
def check_ff3fc6fe5f77_7 : Rule :=
  ⟨"3.指导村（居）民委员会", "", .organize, none, "制定水环境保护村规民约（居民公约）并督促实施"⟩
theorem rule_ff3fc6fe5f77_7 (e : Evidence) :
    review check_ff3fc6fe5f77_7 e = .matched ↔ confirmed check_ff3fc6fe5f77_7 e :=
  matched_iff check_ff3fc6fe5f77_7 e
example : tests check_ff3fc6fe5f77_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
