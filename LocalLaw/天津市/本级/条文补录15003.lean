import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第五十九条（节选）　本市建立健全平安建设信息共享机制。
工作措施与目标分列核对
-/
def check_28bde0b0a6f8_59 : Rule :=
  ⟨"本市", ["建立"], "健全平安建设信息共享机制"⟩
theorem rule_28bde0b0a6f8_59 (e : Evidence) (f : String → Fact) :
    ((review check_28bde0b0a6f8_59 e).1 = .recorded ↔
      check_28bde0b0a6f8_59.verbs ≠ [] ∧ e.scope check_28bde0b0a6f8_59.context = .yes ∧
      e.sameSubject check_28bde0b0a6f8_59.subject = .yes ∧
      ∀ v ∈ check_28bde0b0a6f8_59.verbs, e.measure v check_28bde0b0a6f8_59.subject = .yes) ∧
    review check_28bde0b0a6f8_59 {e with outcome := f} = ((review check_28bde0b0a6f8_59 e).1, f check_28bde0b0a6f8_59.subject) :=
  ⟨recorded_iff check_28bde0b0a6f8_59 e, outcome_independent check_28bde0b0a6f8_59 e f⟩
example : tests check_28bde0b0a6f8_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第二十四条（节选）　企业、科研机构、高等学校建立健全知识产权管理和保护制度，实施知识产权管理国家标准，提升知识产权创造、运用、保护能力，依法维护自身合法权益。
工作措施与目标分列核对
-/
def check_9845eba9a994_24 : Rule :=
  ⟨"企业、科研机构、高等学校", ["建立"], "健全知识产权管理和保护制度，实施知识产权管理国家标准，提升知识产权创造、运用、保护能力，依法维护自身合法权益"⟩
theorem rule_9845eba9a994_24 (e : Evidence) (f : String → Fact) :
    ((review check_9845eba9a994_24 e).1 = .recorded ↔
      check_9845eba9a994_24.verbs ≠ [] ∧ e.scope check_9845eba9a994_24.context = .yes ∧
      e.sameSubject check_9845eba9a994_24.subject = .yes ∧
      ∀ v ∈ check_9845eba9a994_24.verbs, e.measure v check_9845eba9a994_24.subject = .yes) ∧
    review check_9845eba9a994_24 {e with outcome := f} = ((review check_9845eba9a994_24 e).1, f check_9845eba9a994_24.subject) :=
  ⟨recorded_iff check_9845eba9a994_24 e, outcome_independent check_9845eba9a994_24 e f⟩
example : tests check_9845eba9a994_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
