import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第二十二条（节选）　酉水河流域的乡（镇）人民政府之间根据跨行政区域保护协调制度协调处理酉水河保护相关工作。
明示办理依据和办理记录
-/
def check_7d43e321c21c_22 : Rule :=
  ⟨"酉水河流域的乡（镇）人民政府之间", .standard, "根据跨行政区域保护协调制度", "协调处理酉水河保护相关工作"⟩
theorem rule_7d43e321c21c_22 (e : Evidence) :
    review check_7d43e321c21c_22 e = .recorded ↔ e.scope check_7d43e321c21c_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7d43e321c21c_22 e = .yes ∧ e.record check_7d43e321c21c_22.action = .yes ∧
      e.follows check_7d43e321c21c_22.basis check_7d43e321c21c_22.action = .yes :=
  recorded_iff check_7d43e321c21c_22 e
example : tests check_7d43e321c21c_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
