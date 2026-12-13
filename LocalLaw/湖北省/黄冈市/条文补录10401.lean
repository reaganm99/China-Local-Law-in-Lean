import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第二十三条（节选）　鼓励和支持村（居）民委员会及业主委员会、行业协会等在村（居）民公约及管理规约、协会章程中约定文明行为相关内容，倡导村（居）民及业主、协会成员共同遵守。
两项措施逐项核对
-/
def check_32969c8180e7_23 : Rule :=
  ⟨"", ["鼓励", "支持"], "村（居）民委员会及业主委员会、行业协会等在村（居）民公约及管理规约、协会章程中约定文明行为相关内容，倡导村（居）民及业主、协会成员共同遵守"⟩
theorem rule_32969c8180e7_23 (e : Evidence) (f : String → Fact) :
    ((review check_32969c8180e7_23 e).1 = .recorded ↔
      check_32969c8180e7_23.verbs ≠ [] ∧ e.scope check_32969c8180e7_23.context = .yes ∧
      e.sameSubject check_32969c8180e7_23.subject = .yes ∧
      ∀ v ∈ check_32969c8180e7_23.verbs, e.measure v check_32969c8180e7_23.subject = .yes) ∧
    review check_32969c8180e7_23 {e with outcome := f} = ((review check_32969c8180e7_23 e).1, f check_32969c8180e7_23.subject) :=
  ⟨recorded_iff check_32969c8180e7_23 e, outcome_independent check_32969c8180e7_23 e f⟩
example : tests check_32969c8180e7_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
