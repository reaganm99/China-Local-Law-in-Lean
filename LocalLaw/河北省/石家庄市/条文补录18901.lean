import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《石家庄市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
原文节选
第三条（节选）　市、县（市）区爱国卫生运动委员会办公室负责本行政区域内的禁止吸烟的监督管理。
专门事项的工作原则与地方行动
-/
def check_454495fa6375_3 : Rule :=
  ⟨"市、县（市）区爱国卫生运动委员会办公室", ["负责"], "本行政区域内的禁止吸烟的监督管理"⟩
theorem rule_454495fa6375_3 (e : Evidence) (f : String → Fact) :
    ((review check_454495fa6375_3 e).1 = .recorded ↔
      check_454495fa6375_3.verbs ≠ [] ∧ e.scope check_454495fa6375_3.context = .yes ∧
      e.sameSubject check_454495fa6375_3.subject = .yes ∧
      ∀ v ∈ check_454495fa6375_3.verbs, e.measure v check_454495fa6375_3.subject = .yes) ∧
    review check_454495fa6375_3 {e with outcome := f} = ((review check_454495fa6375_3 e).1, f check_454495fa6375_3.subject) :=
  ⟨recorded_iff check_454495fa6375_3 e, outcome_independent check_454495fa6375_3 e f⟩
example : tests check_454495fa6375_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第七条（节选）　工会协同有关部门做好高技能人才培养、使用、评价、激励工作；
专门事项的工作原则与地方行动
-/
def check_43637c5b48e4_7 : Rule :=
  ⟨"工会", ["协同"], "有关部门做好高技能人才培养、使用、评价、激励工作"⟩
theorem rule_43637c5b48e4_7 (e : Evidence) (f : String → Fact) :
    ((review check_43637c5b48e4_7 e).1 = .recorded ↔
      check_43637c5b48e4_7.verbs ≠ [] ∧ e.scope check_43637c5b48e4_7.context = .yes ∧
      e.sameSubject check_43637c5b48e4_7.subject = .yes ∧
      ∀ v ∈ check_43637c5b48e4_7.verbs, e.measure v check_43637c5b48e4_7.subject = .yes) ∧
    review check_43637c5b48e4_7 {e with outcome := f} = ((review check_43637c5b48e4_7 e).1, f check_43637c5b48e4_7.subject) :=
  ⟨recorded_iff check_43637c5b48e4_7 e, outcome_independent check_43637c5b48e4_7 e f⟩
example : tests check_43637c5b48e4_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
