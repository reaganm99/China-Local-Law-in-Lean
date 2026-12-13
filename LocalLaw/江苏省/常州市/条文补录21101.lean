import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第十三条（节选）　本市构建智能制造科技创新体系，支持发展智能制造装备、软件和系统解决方案，增强供给体系适配性，推动产业体系优化升级。
鼓励和支持措施的记录
-/
def check_d736eb92c986_13 : Rule :=
  ⟨"本市构建智能制造科技创新体系，", ["支持"], "发展智能制造装备、软件和系统解决方案"⟩
theorem rule_d736eb92c986_13 (e : Evidence) (f : String → Fact) :
    ((review check_d736eb92c986_13 e).1 = .recorded ↔
      check_d736eb92c986_13.verbs ≠ [] ∧ e.scope check_d736eb92c986_13.context = .yes ∧
      e.sameSubject check_d736eb92c986_13.subject = .yes ∧
      ∀ v ∈ check_d736eb92c986_13.verbs, e.measure v check_d736eb92c986_13.subject = .yes) ∧
    review check_d736eb92c986_13 {e with outcome := f} = ((review check_d736eb92c986_13 e).1, f check_d736eb92c986_13.subject) :=
  ⟨recorded_iff check_d736eb92c986_13 e, outcome_independent check_d736eb92c986_13 e f⟩
example : tests check_d736eb92c986_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第二十六条（节选）　本市构建完备可靠、先进适用、安全自主的智能制造支撑体系，建立健全基础设施、标准、安全保障、人才等发展基础，提高智能制造支撑能力。
地方治理明确措施的记录
-/
def check_d736eb92c986_26 : Rule :=
  ⟨"本市构建完备可靠、先进适用、安全自主的智能制造支撑体系，", ["建立"], "健全基础设施、标准、安全保障、人才等发展基础"⟩
theorem rule_d736eb92c986_26 (e : Evidence) (f : String → Fact) :
    ((review check_d736eb92c986_26 e).1 = .recorded ↔
      check_d736eb92c986_26.verbs ≠ [] ∧ e.scope check_d736eb92c986_26.context = .yes ∧
      e.sameSubject check_d736eb92c986_26.subject = .yes ∧
      ∀ v ∈ check_d736eb92c986_26.verbs, e.measure v check_d736eb92c986_26.subject = .yes) ∧
    review check_d736eb92c986_26 {e with outcome := f} = ((review check_d736eb92c986_26 e).1, f check_d736eb92c986_26.subject) :=
  ⟨recorded_iff check_d736eb92c986_26 e, outcome_independent check_d736eb92c986_26 e f⟩
example : tests check_d736eb92c986_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第七条（节选）　鼓励单位和个人参与道路交通安全志愿服务，协助维护道路交通秩序，宣传道路交通安全法律、法规，为志愿服务活动提供资金、技术等支持。
地方治理明确措施的记录
-/
def check_924585373bff_7 : Rule :=
  ⟨"鼓励单位和个人参与道路交通安全志愿服务，协助维护道路交通秩序，", ["宣传"], "道路交通安全法律、法规"⟩
theorem rule_924585373bff_7 (e : Evidence) (f : String → Fact) :
    ((review check_924585373bff_7 e).1 = .recorded ↔
      check_924585373bff_7.verbs ≠ [] ∧ e.scope check_924585373bff_7.context = .yes ∧
      e.sameSubject check_924585373bff_7.subject = .yes ∧
      ∀ v ∈ check_924585373bff_7.verbs, e.measure v check_924585373bff_7.subject = .yes) ∧
    review check_924585373bff_7 {e with outcome := f} = ((review check_924585373bff_7 e).1, f check_924585373bff_7.subject) :=
  ⟨recorded_iff check_924585373bff_7 e, outcome_independent check_924585373bff_7 e f⟩
example : tests check_924585373bff_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
