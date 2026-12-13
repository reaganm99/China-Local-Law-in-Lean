import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第四条（节选）　县级以上人民政府征兵办公室根据需要组织成员单位有关工作人员在征兵工作期间集中办公。
所据情况和办理记录
-/
def check_6d95c28e5955_4 : Rule :=
  ⟨"县级以上人民政府征兵办公室", .circumstance, "根据需要", "组织成员单位有关工作人员在征兵工作期间集中办公"⟩
theorem rule_6d95c28e5955_4 (e : Evidence) :
    review check_6d95c28e5955_4 e = .recorded ↔ e.scope check_6d95c28e5955_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6d95c28e5955_4 e = .yes ∧ e.record check_6d95c28e5955_4.action = .yes ∧
      e.follows check_6d95c28e5955_4.basis check_6d95c28e5955_4.action = .yes :=
  recorded_iff check_6d95c28e5955_4 e
example : tests check_6d95c28e5955_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
