import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第七十一条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_0ce8f41ab7e1_71 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_0ce8f41ab7e1_71 (e : Evidence) :
    review check_0ce8f41ab7e1_71 e = .recorded ↔ e.scope check_0ce8f41ab7e1_71.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0ce8f41ab7e1_71 e = .yes ∧ e.record check_0ce8f41ab7e1_71.action = .yes ∧
      e.follows check_0ce8f41ab7e1_71.basis check_0ce8f41ab7e1_71.action = .yes :=
  recorded_iff check_0ce8f41ab7e1_71 e
example : tests check_0ce8f41ab7e1_71 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第十七条（节选）　甜城湖水质按照《地表水环境质量标准》（GB3838-2002）规定的Ⅲ类标准进行保护。
明示办理依据和办理记录
-/
def check_5df02355e17d_17 : Rule :=
  ⟨"甜城湖水质", .standard, "按照《地表水环境质量标准》（GB3838-2002）规定的Ⅲ类标准", "进行保护"⟩
theorem rule_5df02355e17d_17 (e : Evidence) :
    review check_5df02355e17d_17 e = .recorded ↔ e.scope check_5df02355e17d_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5df02355e17d_17 e = .yes ∧ e.record check_5df02355e17d_17.action = .yes ∧
      e.follows check_5df02355e17d_17.basis check_5df02355e17d_17.action = .yes :=
  recorded_iff check_5df02355e17d_17 e
example : tests check_5df02355e17d_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
