import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第六条（节选）　乡（镇）人民政府协助上级人民政府及其有关部门做好相关工作。
分工和事项分别核对
-/
def check_9a4910c22a0c_6 : Rule :=
  ⟨"乡（镇）人民政府", "", .assist, none, "上级人民政府及其有关部门做好相关工作"⟩
theorem rule_9a4910c22a0c_6 (e : Evidence) :
    review check_9a4910c22a0c_6 e = .matched ↔ confirmed check_9a4910c22a0c_6 e :=
  matched_iff check_9a4910c22a0c_6 e
example : tests check_9a4910c22a0c_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
