import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，建立协同立法工作机制，联合其他设区的市、自治州开展立法项目立项论证、调研起草、法规草案修改和法规通过后的新闻发布、执法检查、立法后评估等工作。
所据情况和办理记录
-/
def check_75fba41cc3e6_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .circumstance, "根据区域协调发展的需要", "建立协同立法工作机制，联合其他设区的市、自治州开展立法项目立项论证、调研起草、法规草案修改和法规通过后的新闻发布、执法检查、立法后评估等工作"⟩
theorem rule_75fba41cc3e6_8 (e : Evidence) :
    review check_75fba41cc3e6_8 e = .recorded ↔ e.scope check_75fba41cc3e6_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_75fba41cc3e6_8 e = .yes ∧ e.record check_75fba41cc3e6_8.action = .yes ∧
      e.follows check_75fba41cc3e6_8.basis check_75fba41cc3e6_8.action = .yes :=
  recorded_iff check_75fba41cc3e6_8 e
example : tests check_75fba41cc3e6_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
