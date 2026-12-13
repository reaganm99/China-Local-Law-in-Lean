import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第三条（节选）　平安建设坚持中国共产党的领导，坚持以人民为中心，坚持铸牢中华民族共同体意识，坚持绿色发展理念，坚持总体国家安全观，坚持系统治理、依法治理、综合治理、源头治理，坚持共建共治共享。
制度和政策行动的记录与成效分核
-/
def check_f6c8d4063a37_3 : Rule :=
  ⟨"平安建设", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持铸牢中华民族共同体意识，坚持绿色发展理念，坚持总体国家安全观，坚持系统治理、依法治理、综合治理、源头治理，坚持共建共治共享"⟩
theorem rule_f6c8d4063a37_3 (e : Evidence) (f : String → Fact) :
    ((review check_f6c8d4063a37_3 e).1 = .recorded ↔
      check_f6c8d4063a37_3.verbs ≠ [] ∧ e.scope check_f6c8d4063a37_3.context = .yes ∧
      e.sameSubject check_f6c8d4063a37_3.subject = .yes ∧
      ∀ v ∈ check_f6c8d4063a37_3.verbs, e.measure v check_f6c8d4063a37_3.subject = .yes) ∧
    review check_f6c8d4063a37_3 {e with outcome := f} = ((review check_f6c8d4063a37_3 e).1, f check_f6c8d4063a37_3.subject) :=
  ⟨recorded_iff check_f6c8d4063a37_3 e, outcome_independent check_f6c8d4063a37_3 e f⟩
example : tests check_f6c8d4063a37_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
