import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第十八条（节选）　自治区健全预防和化解经济安全风险的制度机制，加强重大经济决策风险评估，维护经济安全。
工作措施与目标分列核对
-/
def check_c64de994d8bc_18 : Rule :=
  ⟨"自治区", ["健全"], "预防和化解经济安全风险的制度机制，加强重大经济决策风险评估，维护经济安全"⟩
theorem rule_c64de994d8bc_18 (e : Evidence) (f : String → Fact) :
    ((review check_c64de994d8bc_18 e).1 = .recorded ↔
      check_c64de994d8bc_18.verbs ≠ [] ∧ e.scope check_c64de994d8bc_18.context = .yes ∧
      e.sameSubject check_c64de994d8bc_18.subject = .yes ∧
      ∀ v ∈ check_c64de994d8bc_18.verbs, e.measure v check_c64de994d8bc_18.subject = .yes) ∧
    review check_c64de994d8bc_18 {e with outcome := f} = ((review check_c64de994d8bc_18 e).1, f check_c64de994d8bc_18.subject) :=
  ⟨recorded_iff check_c64de994d8bc_18 e, outcome_independent check_c64de994d8bc_18 e f⟩
example : tests check_c64de994d8bc_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第四十六条（节选）　自治区加强生态保护司法保障建设，鼓励有关单位为生态保护提供法律服务。
工作措施与目标分列核对
-/
def check_ded72bf6e466_46 : Rule :=
  ⟨"自治区", ["加强"], "生态保护司法保障建设，鼓励有关单位为生态保护提供法律服务"⟩
theorem rule_ded72bf6e466_46 (e : Evidence) (f : String → Fact) :
    ((review check_ded72bf6e466_46 e).1 = .recorded ↔
      check_ded72bf6e466_46.verbs ≠ [] ∧ e.scope check_ded72bf6e466_46.context = .yes ∧
      e.sameSubject check_ded72bf6e466_46.subject = .yes ∧
      ∀ v ∈ check_ded72bf6e466_46.verbs, e.measure v check_ded72bf6e466_46.subject = .yes) ∧
    review check_ded72bf6e466_46 {e with outcome := f} = ((review check_ded72bf6e466_46 e).1, f check_ded72bf6e466_46.subject) :=
  ⟨recorded_iff check_ded72bf6e466_46 e, outcome_independent check_ded72bf6e466_46 e f⟩
example : tests check_ded72bf6e466_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
