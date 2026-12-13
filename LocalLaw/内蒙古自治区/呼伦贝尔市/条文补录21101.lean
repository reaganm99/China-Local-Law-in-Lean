import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第十条（节选）　苏木乡镇、嘎查村建设要规划先行，统筹兼顾生产、生活、生态和谐发展，因地制宜编制规划，注重优秀传统文化的保护和传承，突出地域特色。
地方治理明确措施的记录
-/
def check_23f7c63f326b_10 : Rule :=
  ⟨"苏木乡镇、嘎查村建设要规划先行，", ["统筹"], "兼顾生产、生活、生态和谐发展"⟩
theorem rule_23f7c63f326b_10 (e : Evidence) (f : String → Fact) :
    ((review check_23f7c63f326b_10 e).1 = .recorded ↔
      check_23f7c63f326b_10.verbs ≠ [] ∧ e.scope check_23f7c63f326b_10.context = .yes ∧
      e.sameSubject check_23f7c63f326b_10.subject = .yes ∧
      ∀ v ∈ check_23f7c63f326b_10.verbs, e.measure v check_23f7c63f326b_10.subject = .yes) ∧
    review check_23f7c63f326b_10 {e with outcome := f} = ((review check_23f7c63f326b_10 e).1, f check_23f7c63f326b_10.subject) :=
  ⟨recorded_iff check_23f7c63f326b_10 e, outcome_independent check_23f7c63f326b_10 e f⟩
example : tests check_23f7c63f326b_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
