import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第十条（节选）　建立传统村落考核评估机制和退出机制。
地方行动与政策成效分开记录
-/
def check_654e8fc2e62e_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "传统村落考核评估机制和退出机制"⟩
theorem rule_654e8fc2e62e_10 (e : Evidence) (f : String → Fact) :
    ((review check_654e8fc2e62e_10 e).1 = .recorded ↔
      check_654e8fc2e62e_10.verbs ≠ [] ∧ e.scope check_654e8fc2e62e_10.context = .yes ∧
      e.sameSubject check_654e8fc2e62e_10.subject = .yes ∧
      ∀ v ∈ check_654e8fc2e62e_10.verbs, e.measure v check_654e8fc2e62e_10.subject = .yes) ∧
    review check_654e8fc2e62e_10 {e with outcome := f} = ((review check_654e8fc2e62e_10 e).1, f check_654e8fc2e62e_10.subject) :=
  ⟨recorded_iff check_654e8fc2e62e_10 e, outcome_independent check_654e8fc2e62e_10 e f⟩
example : tests check_654e8fc2e62e_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第二十四条（节选）　鼓励依托本地特色产业开发旅游商品，支持传统工艺品和土特产品创新发展，激励新型文化创意商品研发，加强知识产权保护，监督旅游商品质量，培育地方旅游商品品牌。
地方行动与政策成效分开记录
-/
def check_7fd1e2458ee1_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "依托本地特色产业开发旅游商品，支持传统工艺品和土特产品创新发展，激励新型文化创意商品研发，加强知识产权保护，监督旅游商品质量，培育地方旅游商品品牌"⟩
theorem rule_7fd1e2458ee1_24 (e : Evidence) (f : String → Fact) :
    ((review check_7fd1e2458ee1_24 e).1 = .recorded ↔
      check_7fd1e2458ee1_24.verbs ≠ [] ∧ e.scope check_7fd1e2458ee1_24.context = .yes ∧
      e.sameSubject check_7fd1e2458ee1_24.subject = .yes ∧
      ∀ v ∈ check_7fd1e2458ee1_24.verbs, e.measure v check_7fd1e2458ee1_24.subject = .yes) ∧
    review check_7fd1e2458ee1_24 {e with outcome := f} = ((review check_7fd1e2458ee1_24 e).1, f check_7fd1e2458ee1_24.subject) :=
  ⟨recorded_iff check_7fd1e2458ee1_24 e, outcome_independent check_7fd1e2458ee1_24 e f⟩
example : tests check_7fd1e2458ee1_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
