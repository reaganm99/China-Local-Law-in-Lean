import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第二十六条（节选）　任何单位和个人有义务维护乡村清洁，有权劝阻、投诉、举报损害乡村清洁的行为，相关部门应当及时查处。
履行时间限定核对
-/
def check_15fd050bfd24_26 : Rule :=
  ⟨"任何单位和个人有义务维护乡村清洁，有权劝阻、投诉、举报损害乡村清洁的行为，相关部门应当", "查处", .timely, none⟩
theorem rule_15fd050bfd24_26 (e : Evidence) :
    review check_15fd050bfd24_26 e = .met ↔ fulfilled check_15fd050bfd24_26 e :=
  met_iff check_15fd050bfd24_26 e
example : tests check_15fd050bfd24_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
