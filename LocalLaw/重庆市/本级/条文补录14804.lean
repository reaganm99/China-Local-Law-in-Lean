import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第十一条（节选）　市、区县（自治县）根据工作需要，确定相应河流的河长制牵头单位。
所据情况和办理记录
-/
def check_f39c581669da_11 : Rule :=
  ⟨"市、区县（自治县）", .circumstance, "根据工作需要", "确定相应河流的河长制牵头单位"⟩
theorem rule_f39c581669da_11 (e : Evidence) :
    review check_f39c581669da_11 e = .recorded ↔ e.scope check_f39c581669da_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f39c581669da_11 e = .yes ∧ e.record check_f39c581669da_11.action = .yes ∧
      e.follows check_f39c581669da_11.basis check_f39c581669da_11.action = .yes :=
  recorded_iff check_f39c581669da_11 e
example : tests check_f39c581669da_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
