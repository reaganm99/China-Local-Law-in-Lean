import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第五条（节选）　村（居）民委员会负责组织动员村（居）民，
分工和事项分别核对
-/
def check_78f27b9850b9_5 : Rule :=
  ⟨"村（居）民委员会", "", .responsible, none, "组织动员村（居）民"⟩
theorem rule_78f27b9850b9_5 (e : Evidence) :
    review check_78f27b9850b9_5 e = .matched ↔ confirmed check_78f27b9850b9_5 e :=
  matched_iff check_78f27b9850b9_5 e
example : tests check_78f27b9850b9_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
