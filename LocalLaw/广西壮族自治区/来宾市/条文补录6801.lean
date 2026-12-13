import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第六条（节选）　村（居）民委员会协助有关部门和乡（镇）人民政府、街道办事处做好秸秆露天禁烧和综合利用相关工作。
分工和事项分别核对
-/
def check_cc5b01ca839c_6 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "有关部门和乡（镇）人民政府、街道办事处做好秸秆露天禁烧和综合利用相关工作"⟩
theorem rule_cc5b01ca839c_6 (e : Evidence) :
    review check_cc5b01ca839c_6 e = .matched ↔ confirmed check_cc5b01ca839c_6 e :=
  matched_iff check_cc5b01ca839c_6 e
example : tests check_cc5b01ca839c_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
