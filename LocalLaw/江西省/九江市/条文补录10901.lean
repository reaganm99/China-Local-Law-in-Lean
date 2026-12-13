import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第十条（节选）　水域范围、环湖绿化范围、外围建设控制范围由市、县（市）人民政府根据实际情况确定,并进行勘界，设立保护标志。
所据情况和办理记录
-/
def check_a29c84314523_10 : Rule :=
  ⟨"水域范围、环湖绿化范围、外围建设控制范围由市、县（市）人民政府", .circumstance, "根据实际情况", "确定,并进行勘界，设立保护标志"⟩
theorem rule_a29c84314523_10 (e : Evidence) :
    review check_a29c84314523_10 e = .recorded ↔ e.scope check_a29c84314523_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a29c84314523_10 e = .yes ∧ e.record check_a29c84314523_10.action = .yes ∧
      e.follows check_a29c84314523_10.basis check_a29c84314523_10.action = .yes :=
  recorded_iff check_a29c84314523_10 e
example : tests check_a29c84314523_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
