import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第五条（节选）　市人大常委会办公室负责对报备的规范性文件进行形式审查，
分工和事项分别核对
-/
def check_3d27038124b3_5 : Rule :=
  ⟨"市人大常委会办公室", "", .responsible, none, "对报备的规范性文件进行形式审查"⟩
theorem rule_3d27038124b3_5 (e : Evidence) :
    review check_3d27038124b3_5 e = .matched ↔ confirmed check_3d27038124b3_5 e :=
  matched_iff check_3d27038124b3_5 e
example : tests check_3d27038124b3_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
