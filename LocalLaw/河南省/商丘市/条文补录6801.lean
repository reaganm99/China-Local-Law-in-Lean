import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第十四条（节选）　村民委员会负责辖区内沟渠及其配套设施日常巡查，
分工和明示地域核对
-/
def check_436f31576348_14 : Rule :=
  ⟨"村民委员会", "", .responsible, (some "辖区内"), "沟渠及其配套设施日常巡查"⟩
theorem rule_436f31576348_14 (e : Evidence) :
    review check_436f31576348_14 e = .matched ↔ confirmed check_436f31576348_14 e :=
  matched_iff check_436f31576348_14 e
example : tests check_436f31576348_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
