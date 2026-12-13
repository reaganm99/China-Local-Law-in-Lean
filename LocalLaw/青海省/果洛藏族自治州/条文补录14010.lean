import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第九条（节选）　鼓励村（居）民委员会，结合本村和社区环卫设施布局设置无害化小型生活垃圾处理设施，提升规模化处理水平。
工作措施与目标分列核对
-/
def check_1710a407b6c0_9 : Rule :=
  ⟨"", ["鼓励"], "村（居）民委员会，结合本村和社区环卫设施布局设置无害化小型生活垃圾处理设施，提升规模化处理水平"⟩
theorem rule_1710a407b6c0_9 (e : Evidence) (f : String → Fact) :
    ((review check_1710a407b6c0_9 e).1 = .recorded ↔
      check_1710a407b6c0_9.verbs ≠ [] ∧ e.scope check_1710a407b6c0_9.context = .yes ∧
      e.sameSubject check_1710a407b6c0_9.subject = .yes ∧
      ∀ v ∈ check_1710a407b6c0_9.verbs, e.measure v check_1710a407b6c0_9.subject = .yes) ∧
    review check_1710a407b6c0_9 {e with outcome := f} = ((review check_1710a407b6c0_9 e).1, f check_1710a407b6c0_9.subject) :=
  ⟨recorded_iff check_1710a407b6c0_9 e, outcome_independent check_1710a407b6c0_9 e f⟩
example : tests check_1710a407b6c0_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第二十六条（节选）　鼓励、支持志愿者、志愿服务组织等开展生活垃圾分类投放的宣传、示范等活动，参与生活垃圾治理。
两项措施逐项核对
-/
def check_1710a407b6c0_26 : Rule :=
  ⟨"", ["鼓励", "支持"], "志愿者、志愿服务组织等开展生活垃圾分类投放的宣传、示范等活动，参与生活垃圾治理"⟩
theorem rule_1710a407b6c0_26 (e : Evidence) (f : String → Fact) :
    ((review check_1710a407b6c0_26 e).1 = .recorded ↔
      check_1710a407b6c0_26.verbs ≠ [] ∧ e.scope check_1710a407b6c0_26.context = .yes ∧
      e.sameSubject check_1710a407b6c0_26.subject = .yes ∧
      ∀ v ∈ check_1710a407b6c0_26.verbs, e.measure v check_1710a407b6c0_26.subject = .yes) ∧
    review check_1710a407b6c0_26 {e with outcome := f} = ((review check_1710a407b6c0_26 e).1, f check_1710a407b6c0_26.subject) :=
  ⟨recorded_iff check_1710a407b6c0_26 e, outcome_independent check_1710a407b6c0_26 e f⟩
example : tests check_1710a407b6c0_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
