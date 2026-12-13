import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第四条（节选）　民政部门主管本行政区域内居家养老服务工作，
分工和明示地域核对
-/
def check_422c45febc0c_4 : Rule :=
  ⟨"民政部门", "", .inCharge, (some "本行政区域内"), "居家养老服务工作"⟩
theorem rule_422c45febc0c_4 (e : Evidence) :
    review check_422c45febc0c_4 e = .matched ↔ confirmed check_422c45febc0c_4 e :=
  matched_iff check_422c45febc0c_4 e
example : tests check_422c45febc0c_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
