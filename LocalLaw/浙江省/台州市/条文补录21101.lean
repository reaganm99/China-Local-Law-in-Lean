import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第十二条（节选）　文明旅游，尊重当地风俗习惯、文化传统和宗教信仰，爱护文物古迹和景区环境、设施，不乱刻乱画。
地方治理明确措施的记录
-/
def check_25db63ff0069_12 : Rule :=
  ⟨"文明旅游，", ["尊重"], "当地风俗习惯、文化传统和宗教信仰"⟩
theorem rule_25db63ff0069_12 (e : Evidence) (f : String → Fact) :
    ((review check_25db63ff0069_12 e).1 = .recorded ↔
      check_25db63ff0069_12.verbs ≠ [] ∧ e.scope check_25db63ff0069_12.context = .yes ∧
      e.sameSubject check_25db63ff0069_12.subject = .yes ∧
      ∀ v ∈ check_25db63ff0069_12.verbs, e.measure v check_25db63ff0069_12.subject = .yes) ∧
    review check_25db63ff0069_12 {e with outcome := f} = ((review check_25db63ff0069_12 e).1, f check_25db63ff0069_12.subject) :=
  ⟨recorded_iff check_25db63ff0069_12 e, outcome_independent check_25db63ff0069_12 e f⟩
example : tests check_25db63ff0069_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第十三条（节选）　文明上网，维护健康网络环境，不编造、散布或者传播虚假、低级媚俗等信息。
地方治理明确措施的记录
-/
def check_25db63ff0069_13 : Rule :=
  ⟨"文明上网，", ["维护"], "健康网络环境"⟩
theorem rule_25db63ff0069_13 (e : Evidence) (f : String → Fact) :
    ((review check_25db63ff0069_13 e).1 = .recorded ↔
      check_25db63ff0069_13.verbs ≠ [] ∧ e.scope check_25db63ff0069_13.context = .yes ∧
      e.sameSubject check_25db63ff0069_13.subject = .yes ∧
      ∀ v ∈ check_25db63ff0069_13.verbs, e.measure v check_25db63ff0069_13.subject = .yes) ∧
    review check_25db63ff0069_13 {e with outcome := f} = ((review check_25db63ff0069_13 e).1, f check_25db63ff0069_13.subject) :=
  ⟨recorded_iff check_25db63ff0069_13 e, outcome_independent check_25db63ff0069_13 e f⟩
example : tests check_25db63ff0069_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第十五条（节选）　建设文明家庭，弘扬尊老爱幼、男女平等、夫妻和睦、勤俭持家的家庭美德，培育良好家风。
地方治理明确措施的记录
-/
def check_25db63ff0069_15 : Rule :=
  ⟨"建设文明家庭，", ["弘扬"], "尊老爱幼、男女平等、夫妻和睦、勤俭持家的家庭美德"⟩
theorem rule_25db63ff0069_15 (e : Evidence) (f : String → Fact) :
    ((review check_25db63ff0069_15 e).1 = .recorded ↔
      check_25db63ff0069_15.verbs ≠ [] ∧ e.scope check_25db63ff0069_15.context = .yes ∧
      e.sameSubject check_25db63ff0069_15.subject = .yes ∧
      ∀ v ∈ check_25db63ff0069_15.verbs, e.measure v check_25db63ff0069_15.subject = .yes) ∧
    review check_25db63ff0069_15 {e with outcome := f} = ((review check_25db63ff0069_15 e).1, f check_25db63ff0069_15.subject) :=
  ⟨recorded_iff check_25db63ff0069_15 e, outcome_independent check_25db63ff0069_15 e f⟩
example : tests check_25db63ff0069_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
