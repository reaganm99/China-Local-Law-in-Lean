import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第二十条（节选）　物业管理委员会组织业主共同决定物业服务区域内的事项，
分工和事项分别核对
-/
def check_c3302dcfc62a_20 : Rule :=
  ⟨"物业管理委员会", "", .organize, none, "业主共同决定物业服务区域内的事项"⟩
theorem rule_c3302dcfc62a_20 (e : Evidence) :
    review check_c3302dcfc62a_20 e = .matched ↔ confirmed check_c3302dcfc62a_20 e :=
  matched_iff check_c3302dcfc62a_20 e
example : tests check_c3302dcfc62a_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第五条（节选）　区人民政府具体负责本行政区域内矿区环境综合治理工作，
分工和明示地域核对
-/
def check_57ba10c74ad3_5 : Rule :=
  ⟨"区人民政府", "具体", .responsible, (some "本行政区域内"), "矿区环境综合治理工作"⟩
theorem rule_57ba10c74ad3_5 (e : Evidence) :
    review check_57ba10c74ad3_5 e = .matched ↔ confirmed check_57ba10c74ad3_5 e :=
  matched_iff check_57ba10c74ad3_5 e
example : tests check_57ba10c74ad3_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
