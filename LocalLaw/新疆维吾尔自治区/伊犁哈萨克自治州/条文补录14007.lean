import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第二十条（节选）　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）根据森林、草原、湿地保护需要，依法开展安置搬迁，引导农牧民发展新型产业。
所据情况和办理记录
-/
def check_b9019dab9155_20 : Rule :=
  ⟨"河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", .circumstance, "根据森林、草原、湿地保护需要", "依法开展安置搬迁，引导农牧民发展新型产业"⟩
theorem rule_b9019dab9155_20 (e : Evidence) :
    review check_b9019dab9155_20 e = .recorded ↔ e.scope check_b9019dab9155_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b9019dab9155_20 e = .yes ∧ e.record check_b9019dab9155_20.action = .yes ∧
      e.follows check_b9019dab9155_20.basis check_b9019dab9155_20.action = .yes :=
  recorded_iff check_b9019dab9155_20 e
example : tests check_b9019dab9155_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
