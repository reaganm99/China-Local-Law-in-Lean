import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第二十一条（节选）　鼓励国内外投资者对商丘古城资源实施保护性利用，发展文化、旅游等相关产业。
工作措施与目标分列核对
-/
def check_a385226236e7_21 : Rule :=
  ⟨"", ["鼓励"], "国内外投资者对商丘古城资源实施保护性利用，发展文化、旅游等相关产业"⟩
theorem rule_a385226236e7_21 (e : Evidence) (f : String → Fact) :
    ((review check_a385226236e7_21 e).1 = .recorded ↔
      check_a385226236e7_21.verbs ≠ [] ∧ e.scope check_a385226236e7_21.context = .yes ∧
      e.sameSubject check_a385226236e7_21.subject = .yes ∧
      ∀ v ∈ check_a385226236e7_21.verbs, e.measure v check_a385226236e7_21.subject = .yes) ∧
    review check_a385226236e7_21 {e with outcome := f} = ((review check_a385226236e7_21 e).1, f check_a385226236e7_21.subject) :=
  ⟨recorded_iff check_a385226236e7_21 e, outcome_independent check_a385226236e7_21 e f⟩
example : tests check_a385226236e7_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第三十二条（节选）　鼓励新闻媒体发挥舆论监督作用，对损害营商环境的行为和案件予以曝光。
工作措施与目标分列核对
-/
def check_fb1d9cc573bc_32 : Rule :=
  ⟨"", ["鼓励"], "新闻媒体发挥舆论监督作用，对损害营商环境的行为和案件予以曝光"⟩
theorem rule_fb1d9cc573bc_32 (e : Evidence) (f : String → Fact) :
    ((review check_fb1d9cc573bc_32 e).1 = .recorded ↔
      check_fb1d9cc573bc_32.verbs ≠ [] ∧ e.scope check_fb1d9cc573bc_32.context = .yes ∧
      e.sameSubject check_fb1d9cc573bc_32.subject = .yes ∧
      ∀ v ∈ check_fb1d9cc573bc_32.verbs, e.measure v check_fb1d9cc573bc_32.subject = .yes) ∧
    review check_fb1d9cc573bc_32 {e with outcome := f} = ((review check_fb1d9cc573bc_32 e).1, f check_fb1d9cc573bc_32.subject) :=
  ⟨recorded_iff check_fb1d9cc573bc_32 e, outcome_independent check_fb1d9cc573bc_32 e f⟩
example : tests check_fb1d9cc573bc_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
