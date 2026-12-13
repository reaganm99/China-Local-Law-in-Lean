import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第四条（节选）　山体保护坚持生态优先、预防为主、科学规划、系统治理、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_d1635d5953e7_4 : Rule :=
  ⟨"山体保护", ["坚持"], "生态优先、预防为主、科学规划、系统治理、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_d1635d5953e7_4 (e : Evidence) (f : String → Fact) :
    ((review check_d1635d5953e7_4 e).1 = .recorded ↔
      check_d1635d5953e7_4.verbs ≠ [] ∧ e.scope check_d1635d5953e7_4.context = .yes ∧
      e.sameSubject check_d1635d5953e7_4.subject = .yes ∧
      ∀ v ∈ check_d1635d5953e7_4.verbs, e.measure v check_d1635d5953e7_4.subject = .yes) ∧
    review check_d1635d5953e7_4 {e with outcome := f} = ((review check_d1635d5953e7_4 e).1, f check_d1635d5953e7_4.subject) :=
  ⟨recorded_iff check_d1635d5953e7_4 e, outcome_independent check_d1635d5953e7_4 e f⟩
example : tests check_d1635d5953e7_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第三条（节选）　水生态环境保护坚持预防为主、系统治理、生态优先、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_bf13a5c89a4c_3 : Rule :=
  ⟨"水生态环境保护", ["坚持"], "预防为主、系统治理、生态优先、公众参与、损害担责的原则"⟩
theorem rule_bf13a5c89a4c_3 (e : Evidence) (f : String → Fact) :
    ((review check_bf13a5c89a4c_3 e).1 = .recorded ↔
      check_bf13a5c89a4c_3.verbs ≠ [] ∧ e.scope check_bf13a5c89a4c_3.context = .yes ∧
      e.sameSubject check_bf13a5c89a4c_3.subject = .yes ∧
      ∀ v ∈ check_bf13a5c89a4c_3.verbs, e.measure v check_bf13a5c89a4c_3.subject = .yes) ∧
    review check_bf13a5c89a4c_3 {e with outcome := f} = ((review check_bf13a5c89a4c_3 e).1, f check_bf13a5c89a4c_3.subject) :=
  ⟨recorded_iff check_bf13a5c89a4c_3 e, outcome_independent check_bf13a5c89a4c_3 e f⟩
example : tests check_bf13a5c89a4c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
