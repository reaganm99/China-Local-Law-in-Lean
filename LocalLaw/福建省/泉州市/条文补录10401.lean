import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第二十七条（节选）　支持成立孤独症关爱服务促进会，鼓励其引导社会力量参与孤独症儿童关爱服务工作。
工作措施与目标分列核对
-/
def check_1cb202aeb7f6_27 : Rule :=
  ⟨"", ["支持"], "成立孤独症关爱服务促进会，鼓励其引导社会力量参与孤独症儿童关爱服务工作"⟩
theorem rule_1cb202aeb7f6_27 (e : Evidence) (f : String → Fact) :
    ((review check_1cb202aeb7f6_27 e).1 = .recorded ↔
      check_1cb202aeb7f6_27.verbs ≠ [] ∧ e.scope check_1cb202aeb7f6_27.context = .yes ∧
      e.sameSubject check_1cb202aeb7f6_27.subject = .yes ∧
      ∀ v ∈ check_1cb202aeb7f6_27.verbs, e.measure v check_1cb202aeb7f6_27.subject = .yes) ∧
    review check_1cb202aeb7f6_27 {e with outcome := f} = ((review check_1cb202aeb7f6_27 e).1, f check_1cb202aeb7f6_27.subject) :=
  ⟨recorded_iff check_1cb202aeb7f6_27 e, outcome_independent check_1cb202aeb7f6_27 e f⟩
example : tests check_1cb202aeb7f6_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第二十九条（节选）　鼓励和支持人工智能等现代技术手段在孤独症儿童关爱服务中的应用和创新，鼓励引进相关科研成果、先进技术和设施设备，扶持辅助技术和辅助器具研发、生产与推广，支持建设孤独症关爱服务大数据与公益服务平台。
两项措施逐项核对
-/
def check_1cb202aeb7f6_29 : Rule :=
  ⟨"", ["鼓励", "支持"], "人工智能等现代技术手段在孤独症儿童关爱服务中的应用和创新，鼓励引进相关科研成果、先进技术和设施设备，扶持辅助技术和辅助器具研发、生产与推广，支持建设孤独症关爱服务大数据与公益服务平台"⟩
theorem rule_1cb202aeb7f6_29 (e : Evidence) (f : String → Fact) :
    ((review check_1cb202aeb7f6_29 e).1 = .recorded ↔
      check_1cb202aeb7f6_29.verbs ≠ [] ∧ e.scope check_1cb202aeb7f6_29.context = .yes ∧
      e.sameSubject check_1cb202aeb7f6_29.subject = .yes ∧
      ∀ v ∈ check_1cb202aeb7f6_29.verbs, e.measure v check_1cb202aeb7f6_29.subject = .yes) ∧
    review check_1cb202aeb7f6_29 {e with outcome := f} = ((review check_1cb202aeb7f6_29 e).1, f check_1cb202aeb7f6_29.subject) :=
  ⟨recorded_iff check_1cb202aeb7f6_29 e, outcome_independent check_1cb202aeb7f6_29 e f⟩
example : tests check_1cb202aeb7f6_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
