import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第五条（节选）　鼓励支持志愿者组织和个人通过各种形式开展环境卫生活动，教育引导广大市民摒弃不利于环境保护和清洁卫生的传统习俗，倡导节约、环保、卫生、健康、安全的现代生活方式。
工作措施与目标分列核对
-/
def check_042c20f82110_5 : Rule :=
  ⟨"", ["鼓励"], "支持志愿者组织和个人通过各种形式开展环境卫生活动，教育引导广大市民摒弃不利于环境保护和清洁卫生的传统习俗，倡导节约、环保、卫生、健康、安全的现代生活方式"⟩
theorem rule_042c20f82110_5 (e : Evidence) (f : String → Fact) :
    ((review check_042c20f82110_5 e).1 = .recorded ↔
      check_042c20f82110_5.verbs ≠ [] ∧ e.scope check_042c20f82110_5.context = .yes ∧
      e.sameSubject check_042c20f82110_5.subject = .yes ∧
      ∀ v ∈ check_042c20f82110_5.verbs, e.measure v check_042c20f82110_5.subject = .yes) ∧
    review check_042c20f82110_5 {e with outcome := f} = ((review check_042c20f82110_5 e).1, f check_042c20f82110_5.subject) :=
  ⟨recorded_iff check_042c20f82110_5 e, outcome_independent check_042c20f82110_5 e f⟩
example : tests check_042c20f82110_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
