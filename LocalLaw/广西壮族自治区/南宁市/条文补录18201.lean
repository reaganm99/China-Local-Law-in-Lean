import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文节选
第一条（节选）　为及时有效救治伤病员，规范社会急救医疗秩序，促进社会急救医疗事业健康发展，根据有关法律、法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_22dd605bb453_1 : Rule :=
  ⟨"为及时有效救治伤病员，规范社会急救医疗秩序，促进社会急救医疗事业健康发展，根据有关法律、法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_22dd605bb453_1 (e : Evidence) :
    review check_22dd605bb453_1 e = .recorded ↔ e.scope check_22dd605bb453_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_22dd605bb453_1 e = .yes ∧ e.record check_22dd605bb453_1.action = .yes ∧
      e.follows check_22dd605bb453_1.basis check_22dd605bb453_1.action = .yes :=
  recorded_iff check_22dd605bb453_1 e
example : tests check_22dd605bb453_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
