import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第七条（节选）　村（居）民委员会协助所在地的镇人民政府、街道办事处做好革命遗址和纪念设施保护工作。
分工和事项分别核对
-/
def check_5af94f86c7f5_7 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "所在地的镇人民政府、街道办事处做好革命遗址和纪念设施保护工作"⟩
theorem rule_5af94f86c7f5_7 (e : Evidence) :
    review check_5af94f86c7f5_7 e = .matched ↔ confirmed check_5af94f86c7f5_7 e :=
  matched_iff check_5af94f86c7f5_7 e
example : tests check_5af94f86c7f5_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
