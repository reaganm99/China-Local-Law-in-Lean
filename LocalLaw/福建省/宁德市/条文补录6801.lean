import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第六条（节选）　人民法院牵头负责司法调解工作，
分工和事项分别核对
-/
def check_cc412dd96e5b_6 : Rule :=
  ⟨"人民法院", "牵头", .responsible, none, "司法调解工作"⟩
theorem rule_cc412dd96e5b_6 (e : Evidence) :
    review check_cc412dd96e5b_6 e = .matched ↔ confirmed check_cc412dd96e5b_6 e :=
  matched_iff check_cc412dd96e5b_6 e
example : tests check_cc412dd96e5b_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
