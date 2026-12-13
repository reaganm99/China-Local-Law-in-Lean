import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第十二条（节选）　建设跨河、穿河、穿堤、临河等工程设施及占用河滩地，实行占用河道审批管理制度;
地方治理明确措施的记录
-/
def check_d2e42380659c_12 : Rule :=
  ⟨"建设跨河、穿河、穿堤、临河等工程设施及占用河滩地，", ["实行"], "占用河道审批管理制度"⟩
theorem rule_d2e42380659c_12 (e : Evidence) (f : String → Fact) :
    ((review check_d2e42380659c_12 e).1 = .recorded ↔
      check_d2e42380659c_12.verbs ≠ [] ∧ e.scope check_d2e42380659c_12.context = .yes ∧
      e.sameSubject check_d2e42380659c_12.subject = .yes ∧
      ∀ v ∈ check_d2e42380659c_12.verbs, e.measure v check_d2e42380659c_12.subject = .yes) ∧
    review check_d2e42380659c_12 {e with outcome := f} = ((review check_d2e42380659c_12 e).1, f check_d2e42380659c_12.subject) :=
  ⟨recorded_iff check_d2e42380659c_12 e, outcome_independent check_d2e42380659c_12 e f⟩
example : tests check_d2e42380659c_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
