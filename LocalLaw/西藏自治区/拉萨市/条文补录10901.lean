import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第六十七条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规以及立法工作的意见。
所据情况和办理记录
-/
def check_44fe35306cd6_67 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规以及立法工作的意见"⟩
theorem rule_44fe35306cd6_67 (e : Evidence) :
    review check_44fe35306cd6_67 e = .recorded ↔ e.scope check_44fe35306cd6_67.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_44fe35306cd6_67 e = .yes ∧ e.record check_44fe35306cd6_67.action = .yes ∧
      e.follows check_44fe35306cd6_67.basis check_44fe35306cd6_67.action = .yes :=
  recorded_iff check_44fe35306cd6_67 e
example : tests check_44fe35306cd6_67 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第四十条（节选）　本市按照减量化、资源化和无害化的原则对生活垃圾等废弃物进行处理，采取有效措施减少生活垃圾等废弃物的产生，积极开展生活垃圾分类收集和综合利用，提高生活垃圾等废弃物的无害化处理水平。
明示办理依据和办理记录
-/
def check_bd5b83cfad63_40 : Rule :=
  ⟨"本市", .standard, "按照减量化、资源化和无害化的原则", "对生活垃圾等废弃物进行处理，采取有效措施减少生活垃圾等废弃物的产生，积极开展生活垃圾分类收集和综合利用，提高生活垃圾等废弃物的无害化处理水平"⟩
theorem rule_bd5b83cfad63_40 (e : Evidence) :
    review check_bd5b83cfad63_40 e = .recorded ↔ e.scope check_bd5b83cfad63_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bd5b83cfad63_40 e = .yes ∧ e.record check_bd5b83cfad63_40.action = .yes ∧
      e.follows check_bd5b83cfad63_40.basis check_bd5b83cfad63_40.action = .yes :=
  recorded_iff check_bd5b83cfad63_40 e
example : tests check_bd5b83cfad63_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
