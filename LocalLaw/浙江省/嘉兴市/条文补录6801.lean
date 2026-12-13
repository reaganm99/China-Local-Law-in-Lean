import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第四条（节选）　村（居）民委员会协助镇人民政府、街道办事处开展网格化服务管理工作。
分工和事项分别核对
-/
def check_e11cdba5adc5_4 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "镇人民政府、街道办事处开展网格化服务管理工作"⟩
theorem rule_e11cdba5adc5_4 (e : Evidence) :
    review check_e11cdba5adc5_4 e = .matched ↔ confirmed check_e11cdba5adc5_4 e :=
  matched_iff check_e11cdba5adc5_4 e
example : tests check_e11cdba5adc5_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
