import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第一条（节选）　为了治理库布其沙漠毛乌素沙地，维护生态安全，推进我国北方重要生态安全屏障建设，促进经济和社会的可持续发展，根据《中华人民共和国防沙治沙法》、《内蒙古自治区防沙治沙条例》等有关法律、法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_d1405020d9d6_1 : Rule :=
  ⟨"为了治理库布其沙漠毛乌素沙地，维护生态安全，推进我国北方重要生态安全屏障建设，促进经济和社会的可持续发展，根据《中华人民共和国防沙治沙法》、《内蒙古自治区防沙治沙条例》等有关法律、法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_d1405020d9d6_1 (e : Evidence) :
    review check_d1405020d9d6_1 e = .recorded ↔ e.scope check_d1405020d9d6_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d1405020d9d6_1 e = .yes ∧ e.record check_d1405020d9d6_1.action = .yes ∧
      e.follows check_d1405020d9d6_1.basis check_d1405020d9d6_1.action = .yes :=
  recorded_iff check_d1405020d9d6_1 e
example : tests check_d1405020d9d6_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
