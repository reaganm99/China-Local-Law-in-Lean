import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第十六条（节选）　市规划主管部门组织编制和修订历史文化街区保护规划、明清历史城区控制性详细规划、古城遗址区控制性详细规划。
分工和事项分别核对
-/
def check_234192e19514_16 : Rule :=
  ⟨"市规划主管部门", "", .organize, none, "编制和修订历史文化街区保护规划、明清历史城区控制性详细规划、古城遗址区控制性详细规划"⟩
theorem rule_234192e19514_16 (e : Evidence) :
    review check_234192e19514_16 e = .matched ↔ confirmed check_234192e19514_16 e :=
  matched_iff check_234192e19514_16 e
example : tests check_234192e19514_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第五条（节选）　消防救援机构依法负责本行政区域内的消防安全监督管理工作，
分工和明示地域核对
-/
def check_7479e7864e22_5 : Rule :=
  ⟨"消防救援机构", "依法", .responsible, (some "本行政区域内的"), "消防安全监督管理工作"⟩
theorem rule_7479e7864e22_5 (e : Evidence) :
    review check_7479e7864e22_5 e = .matched ↔ confirmed check_7479e7864e22_5 e :=
  matched_iff check_7479e7864e22_5 e
example : tests check_7479e7864e22_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
