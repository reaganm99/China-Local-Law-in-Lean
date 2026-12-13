import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第二十一条（节选）　鼓励采取预测性维护技术以及其他先进技术对生产经营设施、设备等进行安全维护。
工作措施与目标分列核对
-/
def check_485532ed9ccc_21 : Rule :=
  ⟨"", ["鼓励"], "采取预测性维护技术以及其他先进技术对生产经营设施、设备等进行安全维护"⟩
theorem rule_485532ed9ccc_21 (e : Evidence) (f : String → Fact) :
    ((review check_485532ed9ccc_21 e).1 = .recorded ↔
      check_485532ed9ccc_21.verbs ≠ [] ∧ e.scope check_485532ed9ccc_21.context = .yes ∧
      e.sameSubject check_485532ed9ccc_21.subject = .yes ∧
      ∀ v ∈ check_485532ed9ccc_21.verbs, e.measure v check_485532ed9ccc_21.subject = .yes) ∧
    review check_485532ed9ccc_21 {e with outcome := f} = ((review check_485532ed9ccc_21 e).1, f check_485532ed9ccc_21.subject) :=
  ⟨recorded_iff check_485532ed9ccc_21 e, outcome_independent check_485532ed9ccc_21 e f⟩
example : tests check_485532ed9ccc_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第二十四条（节选）　倡导见义勇为，依法对见义勇为人员予以表彰奖励。
工作措施与目标分列核对
-/
def check_79ab1049284c_24 : Rule :=
  ⟨"", ["倡导"], "见义勇为，依法对见义勇为人员予以表彰奖励"⟩
theorem rule_79ab1049284c_24 (e : Evidence) (f : String → Fact) :
    ((review check_79ab1049284c_24 e).1 = .recorded ↔
      check_79ab1049284c_24.verbs ≠ [] ∧ e.scope check_79ab1049284c_24.context = .yes ∧
      e.sameSubject check_79ab1049284c_24.subject = .yes ∧
      ∀ v ∈ check_79ab1049284c_24.verbs, e.measure v check_79ab1049284c_24.subject = .yes) ∧
    review check_79ab1049284c_24 {e with outcome := f} = ((review check_79ab1049284c_24 e).1, f check_79ab1049284c_24.subject) :=
  ⟨recorded_iff check_79ab1049284c_24 e, outcome_independent check_79ab1049284c_24 e f⟩
example : tests check_79ab1049284c_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第二十六条（节选）　支持开展扶贫、济困、扶老、救孤、恤病、助残、助学、赈灾、优抚等各类慈善公益活动。
工作措施与目标分列核对
-/
def check_79ab1049284c_26 : Rule :=
  ⟨"", ["支持"], "开展扶贫、济困、扶老、救孤、恤病、助残、助学、赈灾、优抚等各类慈善公益活动"⟩
theorem rule_79ab1049284c_26 (e : Evidence) (f : String → Fact) :
    ((review check_79ab1049284c_26 e).1 = .recorded ↔
      check_79ab1049284c_26.verbs ≠ [] ∧ e.scope check_79ab1049284c_26.context = .yes ∧
      e.sameSubject check_79ab1049284c_26.subject = .yes ∧
      ∀ v ∈ check_79ab1049284c_26.verbs, e.measure v check_79ab1049284c_26.subject = .yes) ∧
    review check_79ab1049284c_26 {e with outcome := f} = ((review check_79ab1049284c_26 e).1, f check_79ab1049284c_26.subject) :=
  ⟨recorded_iff check_79ab1049284c_26 e, outcome_independent check_79ab1049284c_26 e f⟩
example : tests check_79ab1049284c_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
