import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第五条（节选）　承办单位要健全制度，严格程序，实行领导分管和具体承办人员分级负责制度，确保办理质量。
地方措施的行为与目标分别核实
-/
def check_a88871655d06_5 : Rule :=
  ⟨"承办单位要", ["健全"], "制度，严格程序，实行领导分管和具体承办人员分级负责制度，确保办理质量"⟩
theorem rule_a88871655d06_5 (e : Evidence) (f : String → Fact) :
    ((review check_a88871655d06_5 e).1 = .recorded ↔
      check_a88871655d06_5.verbs ≠ [] ∧ e.scope check_a88871655d06_5.context = .yes ∧
      e.sameSubject check_a88871655d06_5.subject = .yes ∧
      ∀ v ∈ check_a88871655d06_5.verbs, e.measure v check_a88871655d06_5.subject = .yes) ∧
    review check_a88871655d06_5 {e with outcome := f} = ((review check_a88871655d06_5 e).1, f check_a88871655d06_5.subject) :=
  ⟨recorded_iff check_a88871655d06_5 e, outcome_independent check_a88871655d06_5 e f⟩
example : tests check_a88871655d06_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
