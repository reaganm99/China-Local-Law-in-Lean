import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第三条（节选）　县级市（区）人民政府负责本区域内历史文化名城保护和监督管理工作，
分工和明示地域核对
-/
def check_cb9e1d1b3a21_3 : Rule :=
  ⟨"县级市（区）人民政府", "", .responsible, (some "本区域内"), "历史文化名城保护和监督管理工作"⟩
theorem rule_cb9e1d1b3a21_3 (e : Evidence) :
    review check_cb9e1d1b3a21_3 e = .matched ↔ confirmed check_cb9e1d1b3a21_3 e :=
  matched_iff check_cb9e1d1b3a21_3 e
example : tests check_cb9e1d1b3a21_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第四条（节选）　村（居）民委员会协助镇人民政府、街道办事处开展山体保护工作。
分工和事项分别核对
-/
def check_f497d4000a5c_4 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "镇人民政府、街道办事处开展山体保护工作"⟩
theorem rule_f497d4000a5c_4 (e : Evidence) :
    review check_f497d4000a5c_4 e = .matched ↔ confirmed check_f497d4000a5c_4 e :=
  matched_iff check_f497d4000a5c_4 e
example : tests check_f497d4000a5c_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第五条（节选）　档案主管部门主管本行政区域内档案工作，
分工和明示地域核对
-/
def check_4b1b80d56c97_5 : Rule :=
  ⟨"档案主管部门", "", .inCharge, (some "本行政区域内"), "档案工作"⟩
theorem rule_4b1b80d56c97_5 (e : Evidence) :
    review check_4b1b80d56c97_5 e = .matched ↔ confirmed check_4b1b80d56c97_5 e :=
  matched_iff check_4b1b80d56c97_5 e
example : tests check_4b1b80d56c97_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
