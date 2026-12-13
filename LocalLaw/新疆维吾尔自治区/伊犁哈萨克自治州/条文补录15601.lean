import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第六条（节选）　建立政府、村集体、村民等各方共商、共建、共管、共评、共监、共享的清洁管理机制，保障村民的参与权、决策权和监督权。
地方行动与政策成效分开记录
-/
def check_d069bc92b48a_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "政府、村集体、村民等各方共商、共建、共管、共评、共监、共享的清洁管理机制，保障村民的参与权、决策权和监督权"⟩
theorem rule_d069bc92b48a_6 (e : Evidence) (f : String → Fact) :
    ((review check_d069bc92b48a_6 e).1 = .recorded ↔
      check_d069bc92b48a_6.verbs ≠ [] ∧ e.scope check_d069bc92b48a_6.context = .yes ∧
      e.sameSubject check_d069bc92b48a_6.subject = .yes ∧
      ∀ v ∈ check_d069bc92b48a_6.verbs, e.measure v check_d069bc92b48a_6.subject = .yes) ∧
    review check_d069bc92b48a_6 {e with outcome := f} = ((review check_d069bc92b48a_6 e).1, f check_d069bc92b48a_6.subject) :=
  ⟨recorded_iff check_d069bc92b48a_6 e, outcome_independent check_d069bc92b48a_6 e f⟩
example : tests check_d069bc92b48a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第二十六条（节选）　鼓励和支持畜禽养殖户采取种植和养殖相结合的方式,通过种植业消纳畜禽粪便、污水等废弃物，对畜禽粪便实行资源化利用。
同一事项的两项地方行动记录
-/
def check_d069bc92b48a_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "畜禽养殖户采取种植和养殖相结合的方式,通过种植业消纳畜禽粪便、污水等废弃物，对畜禽粪便实行资源化利用"⟩
theorem rule_d069bc92b48a_26 (e : Evidence) (f : String → Fact) :
    ((review check_d069bc92b48a_26 e).1 = .recorded ↔
      check_d069bc92b48a_26.verbs ≠ [] ∧ e.scope check_d069bc92b48a_26.context = .yes ∧
      e.sameSubject check_d069bc92b48a_26.subject = .yes ∧
      ∀ v ∈ check_d069bc92b48a_26.verbs, e.measure v check_d069bc92b48a_26.subject = .yes) ∧
    review check_d069bc92b48a_26 {e with outcome := f} = ((review check_d069bc92b48a_26 e).1, f check_d069bc92b48a_26.subject) :=
  ⟨recorded_iff check_d069bc92b48a_26 e, outcome_independent check_d069bc92b48a_26 e f⟩
example : tests check_d069bc92b48a_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
