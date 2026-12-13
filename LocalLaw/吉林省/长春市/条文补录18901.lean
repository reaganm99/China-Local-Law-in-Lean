import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第三条（节选）　农村环境治理坚持政府主导、部门联动、村民主体、社会参与，因地制宜、分类指导、多元投入、长效运行的原则。
专门事项的工作原则与地方行动
-/
def check_b66879de6dcf_3 : Rule :=
  ⟨"农村环境治理", ["坚持"], "政府主导、部门联动、村民主体、社会参与，因地制宜、分类指导、多元投入、长效运行的原则"⟩
theorem rule_b66879de6dcf_3 (e : Evidence) (f : String → Fact) :
    ((review check_b66879de6dcf_3 e).1 = .recorded ↔
      check_b66879de6dcf_3.verbs ≠ [] ∧ e.scope check_b66879de6dcf_3.context = .yes ∧
      e.sameSubject check_b66879de6dcf_3.subject = .yes ∧
      ∀ v ∈ check_b66879de6dcf_3.verbs, e.measure v check_b66879de6dcf_3.subject = .yes) ∧
    review check_b66879de6dcf_3 {e with outcome := f} = ((review check_b66879de6dcf_3 e).1, f check_b66879de6dcf_3.subject) :=
  ⟨recorded_iff check_b66879de6dcf_3 e, outcome_independent check_b66879de6dcf_3 e f⟩
example : tests check_b66879de6dcf_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
