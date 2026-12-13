import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第十条（节选）　市水网管理单位负责骨干河渠和所属闸涵（扬水站）、水利枢纽和各入口站、出境站和县（市、区）界站供水量、分水量、蓄水量等水量监测；
分工和事项分别核对
-/
def check_f6018a5a9fe2_10 : Rule :=
  ⟨"市水网管理单位", "", .responsible, none, "骨干河渠和所属闸涵（扬水站）、水利枢纽和各入口站、出境站和县（市、区）界站供水量、分水量、蓄水量等水量监测"⟩
theorem rule_f6018a5a9fe2_10 (e : Evidence) :
    review check_f6018a5a9fe2_10 e = .matched ↔ confirmed check_f6018a5a9fe2_10 e :=
  matched_iff check_f6018a5a9fe2_10 e
example : tests check_f6018a5a9fe2_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
