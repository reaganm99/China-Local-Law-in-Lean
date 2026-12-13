import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第一条（节选）　为了减少建筑能源消耗，促进绿色建筑高质量发展，推进公园城市示范区建设，助力实现碳达峰、碳中和，根据《中华人民共和国建筑法》《中华人民共和国节约能源法》《民用建筑节能条例》等法律、法规，结合成都市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_f0914e60044f_1 : Rule :=
  ⟨"为了减少建筑能源消耗，促进绿色建筑高质量发展，推进公园城市示范区建设，助力实现碳达峰、碳中和，根据《中华人民共和国建筑法》《中华人民共和国节约能源法》《民用建筑节能条例》等法律、法规，", .circumstance, "结合成都市实际", "制定本条例"⟩
theorem rule_f0914e60044f_1 (e : Evidence) :
    review check_f0914e60044f_1 e = .recorded ↔ e.scope check_f0914e60044f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f0914e60044f_1 e = .yes ∧ e.record check_f0914e60044f_1.action = .yes ∧
      e.follows check_f0914e60044f_1.basis check_f0914e60044f_1.action = .yes :=
  recorded_iff check_f0914e60044f_1 e
example : tests check_f0914e60044f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
