import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第九条（节选）　旅游文化主管部门组织各东坡文化资源保护单位制定和实施重大安全事故的防范和应急预案，
分工和事项分别核对
-/
def check_8065ca860bdc_9 : Rule :=
  ⟨"旅游文化主管部门", "", .organize, none, "各东坡文化资源保护单位制定和实施重大安全事故的防范和应急预案"⟩
theorem rule_8065ca860bdc_9 (e : Evidence) :
    review check_8065ca860bdc_9 e = .matched ↔ confirmed check_8065ca860bdc_9 e :=
  matched_iff check_8065ca860bdc_9 e
example : tests check_8065ca860bdc_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
