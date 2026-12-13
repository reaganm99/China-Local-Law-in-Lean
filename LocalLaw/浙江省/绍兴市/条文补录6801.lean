import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第五条（节选）　村（居）民委员会协助乡镇人民政府、街道办事处做好居家养老服务工作，
分工和事项分别核对
-/
def check_289913d1a614_5 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "乡镇人民政府、街道办事处做好居家养老服务工作"⟩
theorem rule_289913d1a614_5 (e : Evidence) :
    review check_289913d1a614_5 e = .matched ↔ confirmed check_289913d1a614_5 e :=
  matched_iff check_289913d1a614_5 e
example : tests check_289913d1a614_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
