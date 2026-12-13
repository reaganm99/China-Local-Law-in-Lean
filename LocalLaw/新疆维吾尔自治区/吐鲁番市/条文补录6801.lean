import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第二十二条（节选）　村（居）民委员会组织村民开展清洁家园、清洁水源、清洁田园、绿化美化等乡村清洁活动。
分工和事项分别核对
-/
def check_e4f296a0cd49_22 : Rule :=
  ⟨"村（居）民委员会", "", .organize, none, "村民开展清洁家园、清洁水源、清洁田园、绿化美化等乡村清洁活动"⟩
theorem rule_e4f296a0cd49_22 (e : Evidence) :
    review check_e4f296a0cd49_22 e = .matched ↔ confirmed check_e4f296a0cd49_22 e :=
  matched_iff check_e4f296a0cd49_22 e
example : tests check_e4f296a0cd49_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
