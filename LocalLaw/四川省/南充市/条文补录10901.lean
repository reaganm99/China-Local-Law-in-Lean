import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第十一条（节选）　新建、改建、扩建项目绿地率依法按照国家、省的规定和标准执行。
明示办理依据和办理记录
-/
def check_76e0923632b9_11 : Rule :=
  ⟨"新建、改建、扩建项目绿地率依法", .standard, "按照国家、省的规定和标准", "执行"⟩
theorem rule_76e0923632b9_11 (e : Evidence) :
    review check_76e0923632b9_11 e = .recorded ↔ e.scope check_76e0923632b9_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_76e0923632b9_11 e = .yes ∧ e.record check_76e0923632b9_11.action = .yes ∧
      e.follows check_76e0923632b9_11.basis check_76e0923632b9_11.action = .yes :=
  recorded_iff check_76e0923632b9_11 e
example : tests check_76e0923632b9_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
