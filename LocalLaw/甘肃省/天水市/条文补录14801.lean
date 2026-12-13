import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《天水市城区引洮供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
原文节选
第四条（节选）　工程沿线乡镇人民政府协助本辖区内城区引洮供水工程设施的保护工作。
分工和明示地域核对
-/
def check_404384988d46_4 : Rule :=
  ⟨"工程沿线乡镇人民政府", "", .assist, (some "本辖区内"), "城区引洮供水工程设施的保护工作"⟩
theorem rule_404384988d46_4 (e : Evidence) :
    review check_404384988d46_4 e = .matched ↔ confirmed check_404384988d46_4 e :=
  matched_iff check_404384988d46_4 e
example : tests check_404384988d46_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
