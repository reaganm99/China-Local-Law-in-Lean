import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第四条（节选）　县级以上人民政府负责妇女儿童工作的机构，
分工和事项分别核对
-/
def check_52977c5b15ff_4 : Rule :=
  ⟨"县级以上人民政府", "", .responsible, none, "妇女儿童工作的机构"⟩
theorem rule_52977c5b15ff_4 (e : Evidence) :
    review check_52977c5b15ff_4 e = .matched ↔ confirmed check_52977c5b15ff_4 e :=
  matched_iff check_52977c5b15ff_4 e
example : tests check_52977c5b15ff_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
