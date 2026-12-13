import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第二十三条（节选）　根据捕捞量低于渔业资源增长量的原则，实行捕捞限额制度。
明示办理依据和办理记录
-/
def check_47305c5ca850_23 : Rule :=
  ⟨"", .standard, "根据捕捞量低于渔业资源增长量的原则", "实行捕捞限额制度"⟩
theorem rule_47305c5ca850_23 (e : Evidence) :
    review check_47305c5ca850_23 e = .recorded ↔ e.scope check_47305c5ca850_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_47305c5ca850_23 e = .yes ∧ e.record check_47305c5ca850_23.action = .yes ∧
      e.follows check_47305c5ca850_23.basis check_47305c5ca850_23.action = .yes :=
  recorded_iff check_47305c5ca850_23 e
example : tests check_47305c5ca850_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
