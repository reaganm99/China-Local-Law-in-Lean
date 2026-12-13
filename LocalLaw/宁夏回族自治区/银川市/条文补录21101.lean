import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第三条（节选）　文明行为促进工作坚持党的领导、政府组织实施、各方分工负责、全社会积极参与的工作机制，深入实施公民道德建设工程，推进社会公德、职业道德、家庭美德、个人品德建设，推进诚信建设和志愿服务制度化，强化社会责任意识、规则意识、奉献意识。
地方治理明确措施的记录
-/
def check_c8cd96b0ebe2_3 : Rule :=
  ⟨"文明行为促进工作坚持党的领导、政府组织实施、各方分工负责、全社会积极参与的工作机制，深入实施公民道德建设工程，", ["推进"], "社会公德、职业道德、家庭美德、个人品德建设"⟩
theorem rule_c8cd96b0ebe2_3 (e : Evidence) (f : String → Fact) :
    ((review check_c8cd96b0ebe2_3 e).1 = .recorded ↔
      check_c8cd96b0ebe2_3.verbs ≠ [] ∧ e.scope check_c8cd96b0ebe2_3.context = .yes ∧
      e.sameSubject check_c8cd96b0ebe2_3.subject = .yes ∧
      ∀ v ∈ check_c8cd96b0ebe2_3.verbs, e.measure v check_c8cd96b0ebe2_3.subject = .yes) ∧
    review check_c8cd96b0ebe2_3 {e with outcome := f} = ((review check_c8cd96b0ebe2_3 e).1, f check_c8cd96b0ebe2_3.subject) :=
  ⟨recorded_iff check_c8cd96b0ebe2_3 e, outcome_independent check_c8cd96b0ebe2_3 e f⟩
example : tests check_c8cd96b0ebe2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第七条（节选）　鼓励、支持、引导对餐厨垃圾处理的科学研究和工艺改良，促进餐厨垃圾的处理无害化和资源化利用，倡导文明的餐饮方式，减少餐厨垃圾的产生量。
地方治理明确措施的记录
-/
def check_9ae426393193_7 : Rule :=
  ⟨"鼓励、支持、引导对餐厨垃圾处理的科学研究和工艺改良，", ["促进"], "餐厨垃圾的处理无害化和资源化利用"⟩
theorem rule_9ae426393193_7 (e : Evidence) (f : String → Fact) :
    ((review check_9ae426393193_7 e).1 = .recorded ↔
      check_9ae426393193_7.verbs ≠ [] ∧ e.scope check_9ae426393193_7.context = .yes ∧
      e.sameSubject check_9ae426393193_7.subject = .yes ∧
      ∀ v ∈ check_9ae426393193_7.verbs, e.measure v check_9ae426393193_7.subject = .yes) ∧
    review check_9ae426393193_7 {e with outcome := f} = ((review check_9ae426393193_7 e).1, f check_9ae426393193_7.subject) :=
  ⟨recorded_iff check_9ae426393193_7 e, outcome_independent check_9ae426393193_7 e f⟩
example : tests check_9ae426393193_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
