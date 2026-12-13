import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第九条（节选）　市人民政府文物行政主管部门聘请专业人员组成古民居保护专家委员会，开展古民居保护的咨询、指导、评审等工作。
工作措施与目标分列核对
-/
def check_d2cb3a6c9dc7_9 : Rule :=
  ⟨"市人民政府文物行政主管部门聘请专业人员组成古民居保护专家委员会，", ["开展"], "古民居保护的咨询、指导、评审等工作"⟩
theorem rule_d2cb3a6c9dc7_9 (e : Evidence) (f : String → Fact) :
    ((review check_d2cb3a6c9dc7_9 e).1 = .recorded ↔
      check_d2cb3a6c9dc7_9.verbs ≠ [] ∧ e.scope check_d2cb3a6c9dc7_9.context = .yes ∧
      e.sameSubject check_d2cb3a6c9dc7_9.subject = .yes ∧
      ∀ v ∈ check_d2cb3a6c9dc7_9.verbs, e.measure v check_d2cb3a6c9dc7_9.subject = .yes) ∧
    review check_d2cb3a6c9dc7_9 {e with outcome := f} = ((review check_d2cb3a6c9dc7_9 e).1, f check_d2cb3a6c9dc7_9.subject) :=
  ⟨recorded_iff check_d2cb3a6c9dc7_9 e, outcome_independent check_d2cb3a6c9dc7_9 e f⟩
example : tests check_d2cb3a6c9dc7_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第二十五条（节选）　鼓励公民见义勇为，依法及时确认见义勇为行为，对见义勇为人员予以表彰奖励和保障。
工作措施与目标分列核对
-/
def check_fadb820f5d6d_25 : Rule :=
  ⟨"", ["鼓励"], "公民见义勇为，依法及时确认见义勇为行为，对见义勇为人员予以表彰奖励和保障"⟩
theorem rule_fadb820f5d6d_25 (e : Evidence) (f : String → Fact) :
    ((review check_fadb820f5d6d_25 e).1 = .recorded ↔
      check_fadb820f5d6d_25.verbs ≠ [] ∧ e.scope check_fadb820f5d6d_25.context = .yes ∧
      e.sameSubject check_fadb820f5d6d_25.subject = .yes ∧
      ∀ v ∈ check_fadb820f5d6d_25.verbs, e.measure v check_fadb820f5d6d_25.subject = .yes) ∧
    review check_fadb820f5d6d_25 {e with outcome := f} = ((review check_fadb820f5d6d_25 e).1, f check_fadb820f5d6d_25.subject) :=
  ⟨recorded_iff check_fadb820f5d6d_25 e, outcome_independent check_fadb820f5d6d_25 e f⟩
example : tests check_fadb820f5d6d_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
