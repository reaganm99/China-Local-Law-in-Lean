import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第十七条（节选）　常务委员会举行全体会议、联组会议、分组会议、印发会议文件时，使用国家通用语言文字，根据需要依法提供必要的翻译。
所据情况和办理记录
-/
def check_f49b044c4245_17 : Rule :=
  ⟨"常务委员会举行全体会议、联组会议、分组会议、印发会议文件时，使用国家通用语言文字，", .circumstance, "根据需要", "依法提供必要的翻译"⟩
theorem rule_f49b044c4245_17 (e : Evidence) :
    review check_f49b044c4245_17 e = .recorded ↔ e.scope check_f49b044c4245_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f49b044c4245_17 e = .yes ∧ e.record check_f49b044c4245_17.action = .yes ∧
      e.follows check_f49b044c4245_17.basis check_f49b044c4245_17.action = .yes :=
  recorded_iff check_f49b044c4245_17 e
example : tests check_f49b044c4245_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
