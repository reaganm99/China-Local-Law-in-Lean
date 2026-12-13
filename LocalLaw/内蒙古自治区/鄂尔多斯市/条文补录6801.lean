import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第四条（节选）　嘎查村（居）民委员会协助苏木乡镇人民政府、街道办事处做好不可移动文物保护工作。
分工和事项分别核对
-/
def check_d45f46b5e009_4 : Rule :=
  ⟨"嘎查村（居）民委员会", "", .assist, none, "苏木乡镇人民政府、街道办事处做好不可移动文物保护工作"⟩
theorem rule_d45f46b5e009_4 (e : Evidence) :
    review check_d45f46b5e009_4 e = .matched ↔ confirmed check_d45f46b5e009_4 e :=
  matched_iff check_d45f46b5e009_4 e
example : tests check_d45f46b5e009_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
