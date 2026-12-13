import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第一条（节选）　根据《内蒙古自治区文明行为促进条例》和有关法律、法规的规定，结合本市实际，制定本办法。
地方制定条款中的本地实际
-/
def check_c2caa68dc84c_1 : Rule :=
  ⟨"根据《内蒙古自治区文明行为促进条例》和有关法律、法规的规定，", .circumstance, "结合本市实际", "制定本办法"⟩
theorem rule_c2caa68dc84c_1 (e : Evidence) :
    review check_c2caa68dc84c_1 e = .recorded ↔ e.scope check_c2caa68dc84c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c2caa68dc84c_1 e = .yes ∧ e.record check_c2caa68dc84c_1.action = .yes ∧
      e.follows check_c2caa68dc84c_1.basis check_c2caa68dc84c_1.action = .yes :=
  recorded_iff check_c2caa68dc84c_1 e
example : tests check_c2caa68dc84c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第一条（节选）　为了加快包头稀土高新技术产业开发区建设与发展，根据《中华人民共和国科学技术进步法》等有关法律、法规，结合本市实际，制订本条例。
地方制定条款中的本地实际
-/
def check_5fef78e1f209_1 : Rule :=
  ⟨"为了加快包头稀土高新技术产业开发区建设与发展，根据《中华人民共和国科学技术进步法》等有关法律、法规，", .circumstance, "结合本市实际", "制订本条例"⟩
theorem rule_5fef78e1f209_1 (e : Evidence) :
    review check_5fef78e1f209_1 e = .recorded ↔ e.scope check_5fef78e1f209_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5fef78e1f209_1 e = .yes ∧ e.record check_5fef78e1f209_1.action = .yes ∧
      e.follows check_5fef78e1f209_1.basis check_5fef78e1f209_1.action = .yes :=
  recorded_iff check_5fef78e1f209_1 e
example : tests check_5fef78e1f209_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
