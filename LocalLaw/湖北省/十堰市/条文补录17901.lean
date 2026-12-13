import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第三条（节选）　生态文明建设坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，实行“党政同责、一岗双责、严肃问责、终身追责”的责任体系。
制度和政策行动的记录与成效分核
-/
def check_c55f873407d4_3 : Rule :=
  ⟨"生态文明建设", ["坚持"], "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，实行“党政同责、一岗双责、严肃问责、终身追责”的责任体系"⟩
theorem rule_c55f873407d4_3 (e : Evidence) (f : String → Fact) :
    ((review check_c55f873407d4_3 e).1 = .recorded ↔
      check_c55f873407d4_3.verbs ≠ [] ∧ e.scope check_c55f873407d4_3.context = .yes ∧
      e.sameSubject check_c55f873407d4_3.subject = .yes ∧
      ∀ v ∈ check_c55f873407d4_3.verbs, e.measure v check_c55f873407d4_3.subject = .yes) ∧
    review check_c55f873407d4_3 {e with outcome := f} = ((review check_c55f873407d4_3 e).1, f check_c55f873407d4_3.subject) :=
  ⟨recorded_iff check_c55f873407d4_3 e, outcome_independent check_c55f873407d4_3 e f⟩
example : tests check_c55f873407d4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第二十八条（节选）　发展高效生态绿色农业，依法科学划定水产、畜禽养殖禁养区、限养区和适养区，鼓励畜禽养殖废弃物和农作物秸秆资源化利用。
制度和政策行动的记录与成效分核
-/
def check_c55f873407d4_28 : Rule :=
  ⟨"发展高效生态绿色农业，依法科学划定水产、畜禽养殖禁养区、限养区和适养区，", ["鼓励"], "畜禽养殖废弃物和农作物秸秆资源化利用"⟩
theorem rule_c55f873407d4_28 (e : Evidence) (f : String → Fact) :
    ((review check_c55f873407d4_28 e).1 = .recorded ↔
      check_c55f873407d4_28.verbs ≠ [] ∧ e.scope check_c55f873407d4_28.context = .yes ∧
      e.sameSubject check_c55f873407d4_28.subject = .yes ∧
      ∀ v ∈ check_c55f873407d4_28.verbs, e.measure v check_c55f873407d4_28.subject = .yes) ∧
    review check_c55f873407d4_28 {e with outcome := f} = ((review check_c55f873407d4_28 e).1, f check_c55f873407d4_28.subject) :=
  ⟨recorded_iff check_c55f873407d4_28 e, outcome_independent check_c55f873407d4_28 e f⟩
example : tests check_c55f873407d4_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
