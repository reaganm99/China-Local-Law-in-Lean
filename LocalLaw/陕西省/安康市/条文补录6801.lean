import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第三十九条（节选）　本市人民政府与汉中市人民政府组织有关部门定期互通汉江流域水质保护相关信息，
分工和事项分别核对
-/
def check_cd8b0bce80e4_39 : Rule :=
  ⟨"本市人民政府与汉中市人民政府", "", .organize, none, "有关部门定期互通汉江流域水质保护相关信息"⟩
theorem rule_cd8b0bce80e4_39 (e : Evidence) :
    review check_cd8b0bce80e4_39 e = .matched ↔ confirmed check_cd8b0bce80e4_39 e :=
  matched_iff check_cd8b0bce80e4_39 e
example : tests check_cd8b0bce80e4_39 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
