import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第五十九条（节选）　常务委员会根据实际需要，设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_637dda4ef60e_59 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_637dda4ef60e_59 (e : Evidence) :
    review check_637dda4ef60e_59 e = .recorded ↔ e.scope check_637dda4ef60e_59.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_637dda4ef60e_59 e = .yes ∧ e.record check_637dda4ef60e_59.action = .yes ∧
      e.follows check_637dda4ef60e_59.basis check_637dda4ef60e_59.action = .yes :=
  recorded_iff check_637dda4ef60e_59 e
example : tests check_637dda4ef60e_59 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第三十八条（节选）　市人民政府按照属地管理原则，明确饮用水水源所在地县级人民政府或者相关单位承担跨县级行政区域的饮用水水源保护工作。
明示办理依据和办理记录
-/
def check_c65d18a93cf7_38 : Rule :=
  ⟨"市人民政府", .standard, "按照属地管理原则", "明确饮用水水源所在地县级人民政府或者相关单位承担跨县级行政区域的饮用水水源保护工作"⟩
theorem rule_c65d18a93cf7_38 (e : Evidence) :
    review check_c65d18a93cf7_38 e = .recorded ↔ e.scope check_c65d18a93cf7_38.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c65d18a93cf7_38 e = .yes ∧ e.record check_c65d18a93cf7_38.action = .yes ∧
      e.follows check_c65d18a93cf7_38.basis check_c65d18a93cf7_38.action = .yes :=
  recorded_iff check_c65d18a93cf7_38 e
example : tests check_c65d18a93cf7_38 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
