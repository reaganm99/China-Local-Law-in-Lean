import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第三十一条（节选）　支持人工智能驱动的基础研究、技术研发、工程实现、产品落地一体化协同发展，推进技术应用和迭代突破。
工作措施与目标分列核对
-/
def check_0bcad175eeac_31 : Rule :=
  ⟨"", ["支持"], "人工智能驱动的基础研究、技术研发、工程实现、产品落地一体化协同发展，推进技术应用和迭代突破"⟩
theorem rule_0bcad175eeac_31 (e : Evidence) (f : String → Fact) :
    ((review check_0bcad175eeac_31 e).1 = .recorded ↔
      check_0bcad175eeac_31.verbs ≠ [] ∧ e.scope check_0bcad175eeac_31.context = .yes ∧
      e.sameSubject check_0bcad175eeac_31.subject = .yes ∧
      ∀ v ∈ check_0bcad175eeac_31.verbs, e.measure v check_0bcad175eeac_31.subject = .yes) ∧
    review check_0bcad175eeac_31 {e with outcome := f} = ((review check_0bcad175eeac_31 e).1, f check_0bcad175eeac_31.subject) :=
  ⟨recorded_iff check_0bcad175eeac_31 e, outcome_independent check_0bcad175eeac_31 e f⟩
example : tests check_0bcad175eeac_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第三十五条（节选）　支持人工智能在道路交通、出行服务等交通场景的应用，推进智能综合立体交通网建设。
工作措施与目标分列核对
-/
def check_0bcad175eeac_35 : Rule :=
  ⟨"", ["支持"], "人工智能在道路交通、出行服务等交通场景的应用，推进智能综合立体交通网建设"⟩
theorem rule_0bcad175eeac_35 (e : Evidence) (f : String → Fact) :
    ((review check_0bcad175eeac_35 e).1 = .recorded ↔
      check_0bcad175eeac_35.verbs ≠ [] ∧ e.scope check_0bcad175eeac_35.context = .yes ∧
      e.sameSubject check_0bcad175eeac_35.subject = .yes ∧
      ∀ v ∈ check_0bcad175eeac_35.verbs, e.measure v check_0bcad175eeac_35.subject = .yes) ∧
    review check_0bcad175eeac_35 {e with outcome := f} = ((review check_0bcad175eeac_35 e).1, f check_0bcad175eeac_35.subject) :=
  ⟨recorded_iff check_0bcad175eeac_35 e, outcome_independent check_0bcad175eeac_35 e f⟩
example : tests check_0bcad175eeac_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第二十四条（节选）　本市培育和支持国家和省技术创新中心、产业创新中心、工程研究中心和制造业创新中心等科技创新基地建设。
两项措施逐项核对
-/
def check_89dce6e46fe9_24 : Rule :=
  ⟨"本市", ["培育", "支持"], "国家和省技术创新中心、产业创新中心、工程研究中心和制造业创新中心等科技创新基地建设"⟩
theorem rule_89dce6e46fe9_24 (e : Evidence) (f : String → Fact) :
    ((review check_89dce6e46fe9_24 e).1 = .recorded ↔
      check_89dce6e46fe9_24.verbs ≠ [] ∧ e.scope check_89dce6e46fe9_24.context = .yes ∧
      e.sameSubject check_89dce6e46fe9_24.subject = .yes ∧
      ∀ v ∈ check_89dce6e46fe9_24.verbs, e.measure v check_89dce6e46fe9_24.subject = .yes) ∧
    review check_89dce6e46fe9_24 {e with outcome := f} = ((review check_89dce6e46fe9_24 e).1, f check_89dce6e46fe9_24.subject) :=
  ⟨recorded_iff check_89dce6e46fe9_24 e, outcome_independent check_89dce6e46fe9_24 e f⟩
example : tests check_89dce6e46fe9_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
