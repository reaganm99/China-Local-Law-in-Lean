import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第十六条（节选）　全国重点文物保护单位、省级文物保护单位的建设控制地带，按照有关规定划定并公布。
明示办理依据和办理记录
-/
def check_306def16cd77_16 : Rule :=
  ⟨"全国重点文物保护单位、省级文物保护单位的建设控制地带，", .standard, "按照有关规定", "划定并公布"⟩
theorem rule_306def16cd77_16 (e : Evidence) :
    review check_306def16cd77_16 e = .recorded ↔ e.scope check_306def16cd77_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_306def16cd77_16 e = .yes ∧ e.record check_306def16cd77_16.action = .yes ∧
      e.follows check_306def16cd77_16.basis check_306def16cd77_16.action = .yes :=
  recorded_iff check_306def16cd77_16 e
example : tests check_306def16cd77_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
