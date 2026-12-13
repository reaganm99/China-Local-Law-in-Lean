import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第六条（节选）　村（居）民委员会负责组织动员村（居）民，
分工和事项分别核对
-/
def check_224267fe70b0_6 : Rule :=
  ⟨"村（居）民委员会", "", .responsible, none, "组织动员村（居）民"⟩
theorem rule_224267fe70b0_6 (e : Evidence) :
    review check_224267fe70b0_6 e = .matched ↔ confirmed check_224267fe70b0_6 e :=
  matched_iff check_224267fe70b0_6 e
example : tests check_224267fe70b0_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第四条（节选）　乡镇人民政府协助做好本行政区域内高标准农田规划编制、项目建设等工作，
分工和事项分别核对
-/
def check_0245da39adc3_4 : Rule :=
  ⟨"乡镇人民政府", "", .assist, none, "做好本行政区域内高标准农田规划编制、项目建设等工作"⟩
theorem rule_0245da39adc3_4 (e : Evidence) :
    review check_0245da39adc3_4 e = .matched ↔ confirmed check_0245da39adc3_4 e :=
  matched_iff check_0245da39adc3_4 e
example : tests check_0245da39adc3_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
