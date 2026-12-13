import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第六条（节选）　村（居）民委员会协助乡（镇）人民政府、街道办事处落实井盐历史文化的保护管理工作。
分工和事项分别核对
-/
def check_15d61d2c412f_6 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "乡（镇）人民政府、街道办事处落实井盐历史文化的保护管理工作"⟩
theorem rule_15d61d2c412f_6 (e : Evidence) :
    review check_15d61d2c412f_6 e = .matched ↔ confirmed check_15d61d2c412f_6 e :=
  matched_iff check_15d61d2c412f_6 e
example : tests check_15d61d2c412f_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
