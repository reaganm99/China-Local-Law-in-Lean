import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第八条（节选）　司法行政部门负责推动完善各类非诉讼纠纷解决方式，
分工和事项分别核对
-/
def check_6fc2556db1f8_8 : Rule :=
  ⟨"司法行政部门", "", .responsible, none, "推动完善各类非诉讼纠纷解决方式"⟩
theorem rule_6fc2556db1f8_8 (e : Evidence) :
    review check_6fc2556db1f8_8 e = .matched ↔ confirmed check_6fc2556db1f8_8 e :=
  matched_iff check_6fc2556db1f8_8 e
example : tests check_6fc2556db1f8_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
