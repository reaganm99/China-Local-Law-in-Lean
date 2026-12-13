import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第七十五条（节选）　本市建立生态保护红线管控制度，促进生态环境质量改善。
工作措施与目标分列核对
-/
def check_35b3ceb95a12_75 : Rule :=
  ⟨"本市", ["建立"], "生态保护红线管控制度，促进生态环境质量改善"⟩
theorem rule_35b3ceb95a12_75 (e : Evidence) (f : String → Fact) :
    ((review check_35b3ceb95a12_75 e).1 = .recorded ↔
      check_35b3ceb95a12_75.verbs ≠ [] ∧ e.scope check_35b3ceb95a12_75.context = .yes ∧
      e.sameSubject check_35b3ceb95a12_75.subject = .yes ∧
      ∀ v ∈ check_35b3ceb95a12_75.verbs, e.measure v check_35b3ceb95a12_75.subject = .yes) ∧
    review check_35b3ceb95a12_75 {e with outcome := f} = ((review check_35b3ceb95a12_75 e).1, f check_35b3ceb95a12_75.subject) :=
  ⟨recorded_iff check_35b3ceb95a12_75 e, outcome_independent check_35b3ceb95a12_75 e f⟩
example : tests check_35b3ceb95a12_75 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第二十五条（节选）　鼓励将生态文明教育有关内容纳入居（村）民公约，积极倡导简约适度、绿色低碳、文明健康的生活方式和消费模式。
工作措施与目标分列核对
-/
def check_37dd5b3ab33a_25 : Rule :=
  ⟨"", ["鼓励"], "将生态文明教育有关内容纳入居（村）民公约，积极倡导简约适度、绿色低碳、文明健康的生活方式和消费模式"⟩
theorem rule_37dd5b3ab33a_25 (e : Evidence) (f : String → Fact) :
    ((review check_37dd5b3ab33a_25 e).1 = .recorded ↔
      check_37dd5b3ab33a_25.verbs ≠ [] ∧ e.scope check_37dd5b3ab33a_25.context = .yes ∧
      e.sameSubject check_37dd5b3ab33a_25.subject = .yes ∧
      ∀ v ∈ check_37dd5b3ab33a_25.verbs, e.measure v check_37dd5b3ab33a_25.subject = .yes) ∧
    review check_37dd5b3ab33a_25 {e with outcome := f} = ((review check_37dd5b3ab33a_25 e).1, f check_37dd5b3ab33a_25.subject) :=
  ⟨recorded_iff check_37dd5b3ab33a_25 e, outcome_independent check_37dd5b3ab33a_25 e f⟩
example : tests check_37dd5b3ab33a_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
