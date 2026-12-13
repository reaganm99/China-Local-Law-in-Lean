import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第五条（节选）　查海文化遗址所在地的村（居）民委员会协助做好查海文化遗址保护工作。
分工和事项分别核对
-/
def check_f1358fea9ff0_5 : Rule :=
  ⟨"查海文化遗址所在地的村（居）民委员会", "", .assist, none, "做好查海文化遗址保护工作"⟩
theorem rule_f1358fea9ff0_5 (e : Evidence) :
    review check_f1358fea9ff0_5 e = .matched ↔ confirmed check_f1358fea9ff0_5 e :=
  matched_iff check_f1358fea9ff0_5 e
example : tests check_f1358fea9ff0_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
