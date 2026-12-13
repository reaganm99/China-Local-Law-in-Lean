import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第三条（节选）　发展旅游产业实行政府推动、企业为主、社会参与、市场运作、行业自律的原则，坚持经济效益、社会效益和生态效益相统一。
制度和政策行动的记录与成效分核
-/
def check_81282ad65c31_3 : Rule :=
  ⟨"发展旅游产业", ["实行"], "政府推动、企业为主、社会参与、市场运作、行业自律的原则，坚持经济效益、社会效益和生态效益相统一"⟩
theorem rule_81282ad65c31_3 (e : Evidence) (f : String → Fact) :
    ((review check_81282ad65c31_3 e).1 = .recorded ↔
      check_81282ad65c31_3.verbs ≠ [] ∧ e.scope check_81282ad65c31_3.context = .yes ∧
      e.sameSubject check_81282ad65c31_3.subject = .yes ∧
      ∀ v ∈ check_81282ad65c31_3.verbs, e.measure v check_81282ad65c31_3.subject = .yes) ∧
    review check_81282ad65c31_3 {e with outcome := f} = ((review check_81282ad65c31_3 e).1, f check_81282ad65c31_3.subject) :=
  ⟨recorded_iff check_81282ad65c31_3 e, outcome_independent check_81282ad65c31_3 e f⟩
example : tests check_81282ad65c31_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第十四条（节选）　停车场实行区域定位、合理供给；
制度和政策行动的记录与成效分核
-/
def check_6ed75a1ca7b4_14 : Rule :=
  ⟨"停车场", ["实行"], "区域定位、合理供给"⟩
theorem rule_6ed75a1ca7b4_14 (e : Evidence) (f : String → Fact) :
    ((review check_6ed75a1ca7b4_14 e).1 = .recorded ↔
      check_6ed75a1ca7b4_14.verbs ≠ [] ∧ e.scope check_6ed75a1ca7b4_14.context = .yes ∧
      e.sameSubject check_6ed75a1ca7b4_14.subject = .yes ∧
      ∀ v ∈ check_6ed75a1ca7b4_14.verbs, e.measure v check_6ed75a1ca7b4_14.subject = .yes) ∧
    review check_6ed75a1ca7b4_14 {e with outcome := f} = ((review check_6ed75a1ca7b4_14 e).1, f check_6ed75a1ca7b4_14.subject) :=
  ⟨recorded_iff check_6ed75a1ca7b4_14 e, outcome_independent check_6ed75a1ca7b4_14 e f⟩
example : tests check_6ed75a1ca7b4_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第二条（节选）　殡葬管理工作，坚持实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事。
制度和政策行动的记录与成效分核
-/
def check_7540a8dd8169_2 : Rule :=
  ⟨"殡葬管理工作，", ["坚持"], "实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事"⟩
theorem rule_7540a8dd8169_2 (e : Evidence) (f : String → Fact) :
    ((review check_7540a8dd8169_2 e).1 = .recorded ↔
      check_7540a8dd8169_2.verbs ≠ [] ∧ e.scope check_7540a8dd8169_2.context = .yes ∧
      e.sameSubject check_7540a8dd8169_2.subject = .yes ∧
      ∀ v ∈ check_7540a8dd8169_2.verbs, e.measure v check_7540a8dd8169_2.subject = .yes) ∧
    review check_7540a8dd8169_2 {e with outcome := f} = ((review check_7540a8dd8169_2 e).1, f check_7540a8dd8169_2.subject) :=
  ⟨recorded_iff check_7540a8dd8169_2 e, outcome_independent check_7540a8dd8169_2 e f⟩
example : tests check_7540a8dd8169_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第三条（节选）　实施自主创新的城市发展战略，建立以企业为主体，市场为导向，产学研相结合，政府引导和扶持，全社会共同参与的科技创新体系。
制度和政策行动的记录与成效分核
-/
def check_a3d245287a44_3 : Rule :=
  ⟨"实施自主创新的城市发展战略，", ["建立"], "以企业为主体，市场为导向，产学研相结合，政府引导和扶持，全社会共同参与的科技创新体系"⟩
theorem rule_a3d245287a44_3 (e : Evidence) (f : String → Fact) :
    ((review check_a3d245287a44_3 e).1 = .recorded ↔
      check_a3d245287a44_3.verbs ≠ [] ∧ e.scope check_a3d245287a44_3.context = .yes ∧
      e.sameSubject check_a3d245287a44_3.subject = .yes ∧
      ∀ v ∈ check_a3d245287a44_3.verbs, e.measure v check_a3d245287a44_3.subject = .yes) ∧
    review check_a3d245287a44_3 {e with outcome := f} = ((review check_a3d245287a44_3 e).1, f check_a3d245287a44_3.subject) :=
  ⟨recorded_iff check_a3d245287a44_3 e, outcome_independent check_a3d245287a44_3 e f⟩
example : tests check_a3d245287a44_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
