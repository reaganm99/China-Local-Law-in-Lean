import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第十八条（节选）　任何单位和个人有权劝阻、制止餐饮浪费行为，通过12345、12315投诉举报，相关部门应当及时依法受理和查处。
履行时间限定核对
-/
def check_67362e82c276_18 : Rule :=
  ⟨"任何单位和个人有权劝阻、制止餐饮浪费行为，通过12345、12315投诉举报，相关部门应当", "依法受理和查处", .timely, none⟩
theorem rule_67362e82c276_18 (e : Evidence) :
    review check_67362e82c276_18 e = .met ↔ fulfilled check_67362e82c276_18 e :=
  met_iff check_67362e82c276_18 e
example : tests check_67362e82c276_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
