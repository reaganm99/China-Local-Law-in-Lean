import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《通辽市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9
原文节选
第三条（节选）　农用地膜污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持预防为主、生态优先、损害担责、政府扶持、市场运作、公众参与、资源利用的原则。
制度和政策行动的记录与成效分核
-/
def check_148dcd7dba67_3 : Rule :=
  ⟨"农用地膜污染防治", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持预防为主、生态优先、损害担责、政府扶持、市场运作、公众参与、资源利用的原则"⟩
theorem rule_148dcd7dba67_3 (e : Evidence) (f : String → Fact) :
    ((review check_148dcd7dba67_3 e).1 = .recorded ↔
      check_148dcd7dba67_3.verbs ≠ [] ∧ e.scope check_148dcd7dba67_3.context = .yes ∧
      e.sameSubject check_148dcd7dba67_3.subject = .yes ∧
      ∀ v ∈ check_148dcd7dba67_3.verbs, e.measure v check_148dcd7dba67_3.subject = .yes) ∧
    review check_148dcd7dba67_3 {e with outcome := f} = ((review check_148dcd7dba67_3 e).1, f check_148dcd7dba67_3.subject) :=
  ⟨recorded_iff check_148dcd7dba67_3 e, outcome_independent check_148dcd7dba67_3 e f⟩
example : tests check_148dcd7dba67_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第三条（节选）　防治大气污染坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持预防为主、系统治理、规划先行、防治结合、区域联动、协同控制、公众参与、损害担责的原则，建立全社会共同治理的科学防治机制。
制度和政策行动的记录与成效分核
-/
def check_85a8039595e2_3 : Rule :=
  ⟨"防治大气污染", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持预防为主、系统治理、规划先行、防治结合、区域联动、协同控制、公众参与、损害担责的原则，建立全社会共同治理的科学防治机制"⟩
theorem rule_85a8039595e2_3 (e : Evidence) (f : String → Fact) :
    ((review check_85a8039595e2_3 e).1 = .recorded ↔
      check_85a8039595e2_3.verbs ≠ [] ∧ e.scope check_85a8039595e2_3.context = .yes ∧
      e.sameSubject check_85a8039595e2_3.subject = .yes ∧
      ∀ v ∈ check_85a8039595e2_3.verbs, e.measure v check_85a8039595e2_3.subject = .yes) ∧
    review check_85a8039595e2_3 {e with outcome := f} = ((review check_85a8039595e2_3 e).1, f check_85a8039595e2_3.subject) :=
  ⟨recorded_iff check_85a8039595e2_3 e, outcome_independent check_85a8039595e2_3 e f⟩
example : tests check_85a8039595e2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
