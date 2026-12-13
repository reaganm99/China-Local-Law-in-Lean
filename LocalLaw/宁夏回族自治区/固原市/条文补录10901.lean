import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第九条（节选）　固原北朝隋唐墓地保护范围和建设控制地带按照自治区人民政府公布的固原北朝隋唐墓地文物保护总体规划执行。
明示办理依据和办理记录
-/
def check_0562b9d3673a_9 : Rule :=
  ⟨"固原北朝隋唐墓地保护范围和建设控制地带", .standard, "按照自治区人民政府公布的固原北朝隋唐墓地文物保护总体规划", "执行"⟩
theorem rule_0562b9d3673a_9 (e : Evidence) :
    review check_0562b9d3673a_9 e = .recorded ↔ e.scope check_0562b9d3673a_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0562b9d3673a_9 e = .yes ∧ e.record check_0562b9d3673a_9.action = .yes ∧
      e.follows check_0562b9d3673a_9.basis check_0562b9d3673a_9.action = .yes :=
  recorded_iff check_0562b9d3673a_9 e
example : tests check_0562b9d3673a_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
