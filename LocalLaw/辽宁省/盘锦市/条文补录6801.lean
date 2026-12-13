import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第十二条（节选）　市精神文明建设指导委员会负责确立每年文明行为促进日主题。
分工和事项分别核对
-/
def check_94ed7415319b_12 : Rule :=
  ⟨"市精神文明建设指导委员会", "", .responsible, none, "确立每年文明行为促进日主题"⟩
theorem rule_94ed7415319b_12 (e : Evidence) :
    review check_94ed7415319b_12 e = .matched ↔ confirmed check_94ed7415319b_12 e :=
  matched_iff check_94ed7415319b_12 e
example : tests check_94ed7415319b_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
