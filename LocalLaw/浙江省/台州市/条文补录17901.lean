import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第三条（节选）　养犬管理遵循政府监管、养犬人自律、基层组织参与、社会监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_de02767fde9a_3 : Rule :=
  ⟨"养犬管理", ["遵循"], "政府监管、养犬人自律、基层组织参与、社会监督相结合的原则"⟩
theorem rule_de02767fde9a_3 (e : Evidence) (f : String → Fact) :
    ((review check_de02767fde9a_3 e).1 = .recorded ↔
      check_de02767fde9a_3.verbs ≠ [] ∧ e.scope check_de02767fde9a_3.context = .yes ∧
      e.sameSubject check_de02767fde9a_3.subject = .yes ∧
      ∀ v ∈ check_de02767fde9a_3.verbs, e.measure v check_de02767fde9a_3.subject = .yes) ∧
    review check_de02767fde9a_3 {e with outcome := f} = ((review check_de02767fde9a_3 e).1, f check_de02767fde9a_3.subject) :=
  ⟨recorded_iff check_de02767fde9a_3 e, outcome_independent check_de02767fde9a_3 e f⟩
example : tests check_de02767fde9a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第三条（节选）　文明行为促进工作坚持党委领导、政府推进、社会共建、全民参与、以人为本、奖惩结合的原则。
制度和政策行动的记录与成效分核
-/
def check_25db63ff0069_3 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委领导、政府推进、社会共建、全民参与、以人为本、奖惩结合的原则"⟩
theorem rule_25db63ff0069_3 (e : Evidence) (f : String → Fact) :
    ((review check_25db63ff0069_3 e).1 = .recorded ↔
      check_25db63ff0069_3.verbs ≠ [] ∧ e.scope check_25db63ff0069_3.context = .yes ∧
      e.sameSubject check_25db63ff0069_3.subject = .yes ∧
      ∀ v ∈ check_25db63ff0069_3.verbs, e.measure v check_25db63ff0069_3.subject = .yes) ∧
    review check_25db63ff0069_3 {e with outcome := f} = ((review check_25db63ff0069_3 e).1, f check_25db63ff0069_3.subject) :=
  ⟨recorded_iff check_25db63ff0069_3 e, outcome_independent check_25db63ff0069_3 e f⟩
example : tests check_25db63ff0069_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第十四条（节选）　遵循职业道德和商业道德，勤勉敬业，恪尽职守，诚信经营，不侵害消费者合法权益。
制度和政策行动的记录与成效分核
-/
def check_25db63ff0069_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["遵循"], "职业道德和商业道德，勤勉敬业，恪尽职守，诚信经营，不侵害消费者合法权益"⟩
theorem rule_25db63ff0069_14 (e : Evidence) (f : String → Fact) :
    ((review check_25db63ff0069_14 e).1 = .recorded ↔
      check_25db63ff0069_14.verbs ≠ [] ∧ e.scope check_25db63ff0069_14.context = .yes ∧
      e.sameSubject check_25db63ff0069_14.subject = .yes ∧
      ∀ v ∈ check_25db63ff0069_14.verbs, e.measure v check_25db63ff0069_14.subject = .yes) ∧
    review check_25db63ff0069_14 {e with outcome := f} = ((review check_25db63ff0069_14 e).1, f check_25db63ff0069_14.subject) :=
  ⟨recorded_iff check_25db63ff0069_14 e, outcome_independent check_25db63ff0069_14 e f⟩
example : tests check_25db63ff0069_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
