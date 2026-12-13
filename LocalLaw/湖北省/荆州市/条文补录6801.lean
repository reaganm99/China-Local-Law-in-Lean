import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第六条（节选）　村（居）民委员会协助做好革命遗存保护工作。
分工和事项分别核对
-/
def check_cf7f1cc76ff7_6 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "做好革命遗存保护工作"⟩
theorem rule_cf7f1cc76ff7_6 (e : Evidence) :
    review check_cf7f1cc76ff7_6 e = .matched ↔ confirmed check_cf7f1cc76ff7_6 e :=
  matched_iff check_cf7f1cc76ff7_6 e
example : tests check_cf7f1cc76ff7_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第十二条（节选）　市文化和旅游部门组织专家委员会进行论证和评审，
分工和事项分别核对
-/
def check_cf7f1cc76ff7_12 : Rule :=
  ⟨"市文化和旅游部门", "", .organize, none, "专家委员会进行论证和评审"⟩
theorem rule_cf7f1cc76ff7_12 (e : Evidence) :
    review check_cf7f1cc76ff7_12 e = .matched ↔ confirmed check_cf7f1cc76ff7_12 e :=
  matched_iff check_cf7f1cc76ff7_12 e
example : tests check_cf7f1cc76ff7_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
