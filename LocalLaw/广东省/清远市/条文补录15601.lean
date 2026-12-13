import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第二十二条（节选）　鼓励英德红茶产业的科技创新，培育创新主体，构建以企业为主体、产学研协同的创新机制，加强茶树优良品种选育、生态茶园管理、茶叶精深加工技术和新型智能化茶叶加工设备的研发推广应用。
地方行动与政策成效分开记录
-/
def check_91177504fb57_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "英德红茶产业的科技创新，培育创新主体，构建以企业为主体、产学研协同的创新机制，加强茶树优良品种选育、生态茶园管理、茶叶精深加工技术和新型智能化茶叶加工设备的研发推广应用"⟩
theorem rule_91177504fb57_22 (e : Evidence) (f : String → Fact) :
    ((review check_91177504fb57_22 e).1 = .recorded ↔
      check_91177504fb57_22.verbs ≠ [] ∧ e.scope check_91177504fb57_22.context = .yes ∧
      e.sameSubject check_91177504fb57_22.subject = .yes ∧
      ∀ v ∈ check_91177504fb57_22.verbs, e.measure v check_91177504fb57_22.subject = .yes) ∧
    review check_91177504fb57_22 {e with outcome := f} = ((review check_91177504fb57_22 e).1, f check_91177504fb57_22.subject) :=
  ⟨recorded_iff check_91177504fb57_22 e, outcome_independent check_91177504fb57_22 e f⟩
example : tests check_91177504fb57_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
