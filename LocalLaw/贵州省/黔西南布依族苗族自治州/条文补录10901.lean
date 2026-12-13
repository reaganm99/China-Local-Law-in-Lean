import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第四条（节选）　自治州人民代表大会根据自治州的经济、政治、文化、社会和生态文明建设的需要，制定自治条例和单行条例。
所据情况和办理记录
-/
def check_236d998a8ac7_4 : Rule :=
  ⟨"自治州人民代表大会", .circumstance, "根据自治州的经济、政治、文化、社会和生态文明建设的需要", "制定自治条例和单行条例"⟩
theorem rule_236d998a8ac7_4 (e : Evidence) :
    review check_236d998a8ac7_4 e = .recorded ↔ e.scope check_236d998a8ac7_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_236d998a8ac7_4 e = .yes ∧ e.record check_236d998a8ac7_4.action = .yes ∧
      e.follows check_236d998a8ac7_4.basis check_236d998a8ac7_4.action = .yes :=
  recorded_iff check_236d998a8ac7_4 e
example : tests check_236d998a8ac7_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第四十八条（节选）　常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_236d998a8ac7_48 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_236d998a8ac7_48 (e : Evidence) :
    review check_236d998a8ac7_48 e = .recorded ↔ e.scope check_236d998a8ac7_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_236d998a8ac7_48 e = .yes ∧ e.record check_236d998a8ac7_48.action = .yes ∧
      e.follows check_236d998a8ac7_48.basis check_236d998a8ac7_48.action = .yes :=
  recorded_iff check_236d998a8ac7_48 e
example : tests check_236d998a8ac7_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第五十条（节选）　对自治条例、单行条例、地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_236d998a8ac7_50 : Rule :=
  ⟨"对自治条例、单行条例、地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_236d998a8ac7_50 (e : Evidence) :
    review check_236d998a8ac7_50 e = .recorded ↔ e.scope check_236d998a8ac7_50.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_236d998a8ac7_50 e = .yes ∧ e.record check_236d998a8ac7_50.action = .yes ∧
      e.follows check_236d998a8ac7_50.basis check_236d998a8ac7_50.action = .yes :=
  recorded_iff check_236d998a8ac7_50 e
example : tests check_236d998a8ac7_50 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
