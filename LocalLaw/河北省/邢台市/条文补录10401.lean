import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第七十条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_fa1053320658_70 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_fa1053320658_70 (e : Evidence) (f : String → Fact) :
    ((review check_fa1053320658_70 e).1 = .recorded ↔
      check_fa1053320658_70.verbs ≠ [] ∧ e.scope check_fa1053320658_70.context = .yes ∧
      e.sameSubject check_fa1053320658_70.subject = .yes ∧
      ∀ v ∈ check_fa1053320658_70.verbs, e.measure v check_fa1053320658_70.subject = .yes) ∧
    review check_fa1053320658_70 {e with outcome := f} = ((review check_fa1053320658_70 e).1, f check_fa1053320658_70.subject) :=
  ⟨recorded_iff check_fa1053320658_70 e, outcome_independent check_fa1053320658_70 e f⟩
example : tests check_fa1053320658_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第二十八条（节选）　市人民政府根据需要制定本条例实施细则。
工作措施与目标分列核对
-/
def check_f05aa59b9a07_28 : Rule :=
  ⟨"市人民政府根据需要", ["制定"], "本条例实施细则"⟩
theorem rule_f05aa59b9a07_28 (e : Evidence) (f : String → Fact) :
    ((review check_f05aa59b9a07_28 e).1 = .recorded ↔
      check_f05aa59b9a07_28.verbs ≠ [] ∧ e.scope check_f05aa59b9a07_28.context = .yes ∧
      e.sameSubject check_f05aa59b9a07_28.subject = .yes ∧
      ∀ v ∈ check_f05aa59b9a07_28.verbs, e.measure v check_f05aa59b9a07_28.subject = .yes) ∧
    review check_f05aa59b9a07_28 {e with outcome := f} = ((review check_f05aa59b9a07_28 e).1, f check_f05aa59b9a07_28.subject) :=
  ⟨recorded_iff check_f05aa59b9a07_28 e, outcome_independent check_f05aa59b9a07_28 e f⟩
example : tests check_f05aa59b9a07_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第二十条（节选）　鼓励金融机构对信用状况良好的信用主体在融资授信、费率利率、还款方式等方面给予优惠或者便利。
工作措施与目标分列核对
-/
def check_14e16e130e0d_20 : Rule :=
  ⟨"", ["鼓励"], "金融机构对信用状况良好的信用主体在融资授信、费率利率、还款方式等方面给予优惠或者便利"⟩
theorem rule_14e16e130e0d_20 (e : Evidence) (f : String → Fact) :
    ((review check_14e16e130e0d_20 e).1 = .recorded ↔
      check_14e16e130e0d_20.verbs ≠ [] ∧ e.scope check_14e16e130e0d_20.context = .yes ∧
      e.sameSubject check_14e16e130e0d_20.subject = .yes ∧
      ∀ v ∈ check_14e16e130e0d_20.verbs, e.measure v check_14e16e130e0d_20.subject = .yes) ∧
    review check_14e16e130e0d_20 {e with outcome := f} = ((review check_14e16e130e0d_20 e).1, f check_14e16e130e0d_20.subject) :=
  ⟨recorded_iff check_14e16e130e0d_20 e, outcome_independent check_14e16e130e0d_20 e f⟩
example : tests check_14e16e130e0d_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
