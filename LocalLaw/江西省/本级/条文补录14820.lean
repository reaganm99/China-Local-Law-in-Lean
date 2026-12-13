import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第十一条（节选）　鼓励和支持在公共文化领域开展交流与合作，提高赣鄱文化影响力。
两项措施逐项核对
-/
def check_4043d8a9983f_11 : Rule :=
  ⟨"", ["鼓励", "支持"], "在公共文化领域开展交流与合作，提高赣鄱文化影响力"⟩
theorem rule_4043d8a9983f_11 (e : Evidence) (f : String → Fact) :
    ((review check_4043d8a9983f_11 e).1 = .recorded ↔
      check_4043d8a9983f_11.verbs ≠ [] ∧ e.scope check_4043d8a9983f_11.context = .yes ∧
      e.sameSubject check_4043d8a9983f_11.subject = .yes ∧
      ∀ v ∈ check_4043d8a9983f_11.verbs, e.measure v check_4043d8a9983f_11.subject = .yes) ∧
    review check_4043d8a9983f_11 {e with outcome := f} = ((review check_4043d8a9983f_11 e).1, f check_4043d8a9983f_11.subject) :=
  ⟨recorded_iff check_4043d8a9983f_11 e, outcome_independent check_4043d8a9983f_11 e f⟩
example : tests check_4043d8a9983f_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第七条（节选）　县级以上人民政府文化和旅游主管部门加强跨区域合作，建立区域间双向互动旅游权益保障机制，维护区域内外旅游者的合法权益。
工作措施与目标分列核对
-/
def check_eaf6eb99cbef_7 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", ["加强"], "跨区域合作，建立区域间双向互动旅游权益保障机制，维护区域内外旅游者的合法权益"⟩
theorem rule_eaf6eb99cbef_7 (e : Evidence) (f : String → Fact) :
    ((review check_eaf6eb99cbef_7 e).1 = .recorded ↔
      check_eaf6eb99cbef_7.verbs ≠ [] ∧ e.scope check_eaf6eb99cbef_7.context = .yes ∧
      e.sameSubject check_eaf6eb99cbef_7.subject = .yes ∧
      ∀ v ∈ check_eaf6eb99cbef_7.verbs, e.measure v check_eaf6eb99cbef_7.subject = .yes) ∧
    review check_eaf6eb99cbef_7 {e with outcome := f} = ((review check_eaf6eb99cbef_7 e).1, f check_eaf6eb99cbef_7.subject) :=
  ⟨recorded_iff check_eaf6eb99cbef_7 e, outcome_independent check_eaf6eb99cbef_7 e f⟩
example : tests check_eaf6eb99cbef_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第十四条（节选）　鼓励有条件的客运码头、渡口以及从事经营活动的船舶实行乘客实名制管理。
工作措施与目标分列核对
-/
def check_a45a8e9afb35_14 : Rule :=
  ⟨"", ["鼓励"], "有条件的客运码头、渡口以及从事经营活动的船舶实行乘客实名制管理"⟩
theorem rule_a45a8e9afb35_14 (e : Evidence) (f : String → Fact) :
    ((review check_a45a8e9afb35_14 e).1 = .recorded ↔
      check_a45a8e9afb35_14.verbs ≠ [] ∧ e.scope check_a45a8e9afb35_14.context = .yes ∧
      e.sameSubject check_a45a8e9afb35_14.subject = .yes ∧
      ∀ v ∈ check_a45a8e9afb35_14.verbs, e.measure v check_a45a8e9afb35_14.subject = .yes) ∧
    review check_a45a8e9afb35_14 {e with outcome := f} = ((review check_a45a8e9afb35_14 e).1, f check_a45a8e9afb35_14.subject) :=
  ⟨recorded_iff check_a45a8e9afb35_14 e, outcome_independent check_a45a8e9afb35_14 e f⟩
example : tests check_a45a8e9afb35_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
