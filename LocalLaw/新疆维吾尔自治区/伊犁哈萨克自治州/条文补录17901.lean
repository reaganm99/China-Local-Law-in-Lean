import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第四条（节选）　乡村清洁遵循统筹规划、政府引导、村民主体、全社会参与、因地制宜、综合整治的原则。
制度和政策行动的记录与成效分核
-/
def check_d069bc92b48a_4 : Rule :=
  ⟨"乡村清洁", ["遵循"], "统筹规划、政府引导、村民主体、全社会参与、因地制宜、综合整治的原则"⟩
theorem rule_d069bc92b48a_4 (e : Evidence) (f : String → Fact) :
    ((review check_d069bc92b48a_4 e).1 = .recorded ↔
      check_d069bc92b48a_4.verbs ≠ [] ∧ e.scope check_d069bc92b48a_4.context = .yes ∧
      e.sameSubject check_d069bc92b48a_4.subject = .yes ∧
      ∀ v ∈ check_d069bc92b48a_4.verbs, e.measure v check_d069bc92b48a_4.subject = .yes) ∧
    review check_d069bc92b48a_4 {e with outcome := f} = ((review check_d069bc92b48a_4 e).1, f check_d069bc92b48a_4.subject) :=
  ⟨recorded_iff check_d069bc92b48a_4 e, outcome_independent check_d069bc92b48a_4 e f⟩
example : tests check_d069bc92b48a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
