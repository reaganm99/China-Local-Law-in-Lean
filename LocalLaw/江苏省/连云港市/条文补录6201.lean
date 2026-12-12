import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第三十二条（节选）　任何单位和个人发现不文明行为，有权向有关部门投诉、举报，接到投诉、举报的部门应当及时调查处理。
履行时间限定核对
-/
def check_f27d0c44ca15_32 : Rule :=
  ⟨"任何单位和个人发现不文明行为，有权向有关部门投诉、举报，接到投诉、举报的部门应当", "调查处理", .timely, none⟩
theorem rule_f27d0c44ca15_32 (e : Evidence) :
    review check_f27d0c44ca15_32 e = .met ↔ fulfilled check_f27d0c44ca15_32 e :=
  met_iff check_f27d0c44ca15_32 e
example : tests check_f27d0c44ca15_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
