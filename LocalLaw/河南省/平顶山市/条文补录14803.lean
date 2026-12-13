import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第八条（节选）　本市建立汝瓷文化保护发展专家委员会，为汝瓷文化保护发展工作提供专业咨询。
工作措施与目标分列核对
-/
def check_501c16c9925d_8 : Rule :=
  ⟨"本市", ["建立"], "汝瓷文化保护发展专家委员会，为汝瓷文化保护发展工作提供专业咨询"⟩
theorem rule_501c16c9925d_8 (e : Evidence) (f : String → Fact) :
    ((review check_501c16c9925d_8 e).1 = .recorded ↔
      check_501c16c9925d_8.verbs ≠ [] ∧ e.scope check_501c16c9925d_8.context = .yes ∧
      e.sameSubject check_501c16c9925d_8.subject = .yes ∧
      ∀ v ∈ check_501c16c9925d_8.verbs, e.measure v check_501c16c9925d_8.subject = .yes) ∧
    review check_501c16c9925d_8 {e with outcome := f} = ((review check_501c16c9925d_8 e).1, f check_501c16c9925d_8.subject) :=
  ⟨recorded_iff check_501c16c9925d_8 e, outcome_independent check_501c16c9925d_8 e f⟩
example : tests check_501c16c9925d_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第十三条（节选）　本市建立汝瓷文化资源保护名录制度。
工作措施与目标分列核对
-/
def check_501c16c9925d_13 : Rule :=
  ⟨"本市", ["建立"], "汝瓷文化资源保护名录制度"⟩
theorem rule_501c16c9925d_13 (e : Evidence) (f : String → Fact) :
    ((review check_501c16c9925d_13 e).1 = .recorded ↔
      check_501c16c9925d_13.verbs ≠ [] ∧ e.scope check_501c16c9925d_13.context = .yes ∧
      e.sameSubject check_501c16c9925d_13.subject = .yes ∧
      ∀ v ∈ check_501c16c9925d_13.verbs, e.measure v check_501c16c9925d_13.subject = .yes) ∧
    review check_501c16c9925d_13 {e with outcome := f} = ((review check_501c16c9925d_13 e).1, f check_501c16c9925d_13.subject) :=
  ⟨recorded_iff check_501c16c9925d_13 e, outcome_independent check_501c16c9925d_13 e f⟩
example : tests check_501c16c9925d_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第二十三条（节选）　鼓励和支持各类工艺、美术、设计等相关专业人才继承和发扬汝瓷传统工艺和烧制技艺，通过融合现代技术、现代设计和其他工艺美术技艺等方法，丰富汝瓷传统工艺和烧制技艺。
两项措施逐项核对
-/
def check_501c16c9925d_23 : Rule :=
  ⟨"", ["鼓励", "支持"], "各类工艺、美术、设计等相关专业人才继承和发扬汝瓷传统工艺和烧制技艺，通过融合现代技术、现代设计和其他工艺美术技艺等方法，丰富汝瓷传统工艺和烧制技艺"⟩
theorem rule_501c16c9925d_23 (e : Evidence) (f : String → Fact) :
    ((review check_501c16c9925d_23 e).1 = .recorded ↔
      check_501c16c9925d_23.verbs ≠ [] ∧ e.scope check_501c16c9925d_23.context = .yes ∧
      e.sameSubject check_501c16c9925d_23.subject = .yes ∧
      ∀ v ∈ check_501c16c9925d_23.verbs, e.measure v check_501c16c9925d_23.subject = .yes) ∧
    review check_501c16c9925d_23 {e with outcome := f} = ((review check_501c16c9925d_23 e).1, f check_501c16c9925d_23.subject) :=
  ⟨recorded_iff check_501c16c9925d_23 e, outcome_independent check_501c16c9925d_23 e f⟩
example : tests check_501c16c9925d_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
