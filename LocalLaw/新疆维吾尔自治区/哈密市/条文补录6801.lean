import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第六条（节选）　湿地公园管理机构具体负责湿地公园的保护、修复、利用及其他管理工作，
分工和事项分别核对
-/
def check_593cb5228a2f_6 : Rule :=
  ⟨"湿地公园管理机构", "具体", .responsible, none, "湿地公园的保护、修复、利用及其他管理工作"⟩
theorem rule_593cb5228a2f_6 (e : Evidence) :
    review check_593cb5228a2f_6 e = .matched ↔ confirmed check_593cb5228a2f_6 e :=
  matched_iff check_593cb5228a2f_6 e
example : tests check_593cb5228a2f_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
