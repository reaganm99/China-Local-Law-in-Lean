import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第五条（节选）　临洮县人民政府负责马家窑遗址、辛店遗址和寺洼遗址保护工作，
分工和事项分别核对
-/
def check_d193f1f3c781_5 : Rule :=
  ⟨"临洮县人民政府", "", .responsible, none, "马家窑遗址、辛店遗址和寺洼遗址保护工作"⟩
theorem rule_d193f1f3c781_5 (e : Evidence) :
    review check_d193f1f3c781_5 e = .matched ↔ confirmed check_d193f1f3c781_5 e :=
  matched_iff check_d193f1f3c781_5 e
example : tests check_d193f1f3c781_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
