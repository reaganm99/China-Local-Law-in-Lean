import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第七十一条（节选）　市人民代表大会专门委员会、常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_9a8ce6c14dde_71 : Rule :=
  ⟨"市人民代表大会专门委员会、常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_9a8ce6c14dde_71 (e : Evidence) (f : String → Fact) :
    ((review check_9a8ce6c14dde_71 e).1 = .recorded ↔
      check_9a8ce6c14dde_71.verbs ≠ [] ∧ e.scope check_9a8ce6c14dde_71.context = .yes ∧
      e.sameSubject check_9a8ce6c14dde_71.subject = .yes ∧
      ∀ v ∈ check_9a8ce6c14dde_71.verbs, e.measure v check_9a8ce6c14dde_71.subject = .yes) ∧
    review check_9a8ce6c14dde_71 {e with outcome := f} = ((review check_9a8ce6c14dde_71 e).1, f check_9a8ce6c14dde_71.subject) :=
  ⟨recorded_iff check_9a8ce6c14dde_71 e, outcome_independent check_9a8ce6c14dde_71 e f⟩
example : tests check_9a8ce6c14dde_71 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第三十五条（节选）　开办企业推行企业登记、公章刻制、税控设备申领、社会保险登记、公积金缴存等政务服务事项一窗受理、并行办理。
工作措施与目标分列核对
-/
def check_6e673c210492_35 : Rule :=
  ⟨"开办企业", ["推行"], "企业登记、公章刻制、税控设备申领、社会保险登记、公积金缴存等政务服务事项一窗受理、并行办理"⟩
theorem rule_6e673c210492_35 (e : Evidence) (f : String → Fact) :
    ((review check_6e673c210492_35 e).1 = .recorded ↔
      check_6e673c210492_35.verbs ≠ [] ∧ e.scope check_6e673c210492_35.context = .yes ∧
      e.sameSubject check_6e673c210492_35.subject = .yes ∧
      ∀ v ∈ check_6e673c210492_35.verbs, e.measure v check_6e673c210492_35.subject = .yes) ∧
    review check_6e673c210492_35 {e with outcome := f} = ((review check_6e673c210492_35 e).1, f check_6e673c210492_35.subject) :=
  ⟨recorded_iff check_6e673c210492_35 e, outcome_independent check_6e673c210492_35 e f⟩
example : tests check_6e673c210492_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第二十六条（节选）　倡导全社会关注心理健康，鼓励心理咨询机构和心理咨询专业人士提供公益性服务。
工作措施与目标分列核对
-/
def check_23258f84f155_26 : Rule :=
  ⟨"", ["倡导"], "全社会关注心理健康，鼓励心理咨询机构和心理咨询专业人士提供公益性服务"⟩
theorem rule_23258f84f155_26 (e : Evidence) (f : String → Fact) :
    ((review check_23258f84f155_26 e).1 = .recorded ↔
      check_23258f84f155_26.verbs ≠ [] ∧ e.scope check_23258f84f155_26.context = .yes ∧
      e.sameSubject check_23258f84f155_26.subject = .yes ∧
      ∀ v ∈ check_23258f84f155_26.verbs, e.measure v check_23258f84f155_26.subject = .yes) ∧
    review check_23258f84f155_26 {e with outcome := f} = ((review check_23258f84f155_26 e).1, f check_23258f84f155_26.subject) :=
  ⟨recorded_iff check_23258f84f155_26 e, outcome_independent check_23258f84f155_26 e f⟩
example : tests check_23258f84f155_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
