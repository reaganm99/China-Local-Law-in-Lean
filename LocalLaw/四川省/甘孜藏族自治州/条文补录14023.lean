import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第三十三条（节选）　鼓励开发利用传统村落内的红色资源，加强重要文献、声像资料、实物等红色物质资源的征集、收集，传承弘扬红色文化。
工作措施与目标分列核对
-/
def check_1a9fd1a0ccfc_33 : Rule :=
  ⟨"", ["鼓励"], "开发利用传统村落内的红色资源，加强重要文献、声像资料、实物等红色物质资源的征集、收集，传承弘扬红色文化"⟩
theorem rule_1a9fd1a0ccfc_33 (e : Evidence) (f : String → Fact) :
    ((review check_1a9fd1a0ccfc_33 e).1 = .recorded ↔
      check_1a9fd1a0ccfc_33.verbs ≠ [] ∧ e.scope check_1a9fd1a0ccfc_33.context = .yes ∧
      e.sameSubject check_1a9fd1a0ccfc_33.subject = .yes ∧
      ∀ v ∈ check_1a9fd1a0ccfc_33.verbs, e.measure v check_1a9fd1a0ccfc_33.subject = .yes) ∧
    review check_1a9fd1a0ccfc_33 {e with outcome := f} = ((review check_1a9fd1a0ccfc_33 e).1, f check_1a9fd1a0ccfc_33.subject) :=
  ⟨recorded_iff check_1a9fd1a0ccfc_33 e, outcome_independent check_1a9fd1a0ccfc_33 e f⟩
example : tests check_1a9fd1a0ccfc_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
