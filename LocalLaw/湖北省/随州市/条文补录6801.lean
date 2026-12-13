import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第四条（节选）　县级以上精神文明建设指导委员会办事机构具体负责本行政区域内文明行为促进工作的指导协调和督促检查。
分工和明示地域核对
-/
def check_33408a3b4faf_4 : Rule :=
  ⟨"县级以上精神文明建设指导委员会办事机构", "具体", .responsible, (some "本行政区域内"), "文明行为促进工作的指导协调和督促检查"⟩
theorem rule_33408a3b4faf_4 (e : Evidence) :
    review check_33408a3b4faf_4 e = .matched ↔ confirmed check_33408a3b4faf_4 e :=
  matched_iff check_33408a3b4faf_4 e
example : tests check_33408a3b4faf_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
