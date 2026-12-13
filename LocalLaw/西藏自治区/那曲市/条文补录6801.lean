import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第五条（节选）　村（居）民委员会协助乡（镇）人民政府、街道办事处开展市容和环境卫生管理工作，
分工和事项分别核对
-/
def check_758078a36296_5 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "乡（镇）人民政府、街道办事处开展市容和环境卫生管理工作"⟩
theorem rule_758078a36296_5 (e : Evidence) :
    review check_758078a36296_5 e = .matched ↔ confirmed check_758078a36296_5 e :=
  matched_iff check_758078a36296_5 e
example : tests check_758078a36296_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
