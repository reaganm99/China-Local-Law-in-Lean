import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第四条（节选）　森林消防工作实行各级人民政府行政领导负责制和责任追究制。
制度实行的事项与前提
-/
def check_d5c92af4539d_4 : Rule :=
  ⟨"森林消防工作", ["实行"], "各级人民政府行政领导负责制和责任追究制"⟩
theorem rule_d5c92af4539d_4 (e : Evidence) (f : String → Fact) :
    ((review check_d5c92af4539d_4 e).1 = .recorded ↔
      check_d5c92af4539d_4.verbs ≠ [] ∧ e.scope check_d5c92af4539d_4.context = .yes ∧
      e.sameSubject check_d5c92af4539d_4.subject = .yes ∧
      ∀ v ∈ check_d5c92af4539d_4.verbs, e.measure v check_d5c92af4539d_4.subject = .yes) ∧
    review check_d5c92af4539d_4 {e with outcome := f} = ((review check_d5c92af4539d_4 e).1, f check_d5c92af4539d_4.subject) :=
  ⟨recorded_iff check_d5c92af4539d_4 e, outcome_independent check_d5c92af4539d_4 e f⟩
example : tests check_d5c92af4539d_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
