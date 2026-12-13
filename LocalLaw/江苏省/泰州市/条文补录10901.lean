import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第三十七条（节选）　标准化行政主管部门和有关行政主管部门依据法定职责，对标准的制定进行指导和监督，对标准的实施情况进行监督检查。
授权范围和办理记录
-/
def check_8b345bf64c37_37 : Rule :=
  ⟨"标准化行政主管部门和有关行政主管部门", .authorization, "依据法定职责", "对标准的制定进行指导和监督，对标准的实施情况进行监督检查"⟩
theorem rule_8b345bf64c37_37 (e : Evidence) :
    review check_8b345bf64c37_37 e = .recorded ↔ e.scope check_8b345bf64c37_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8b345bf64c37_37 e = .yes ∧ e.record check_8b345bf64c37_37.action = .yes ∧
      e.follows check_8b345bf64c37_37.basis check_8b345bf64c37_37.action = .yes :=
  recorded_iff check_8b345bf64c37_37 e
example : tests check_8b345bf64c37_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
