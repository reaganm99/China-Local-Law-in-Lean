import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第六条（节选）　公安机关交通管理部门是城市停车管理的行政主管部门，负责建立执法协作网格化工作机制；
地方治理明确措施的记录
-/
def check_ccd3b0747a7a_6 : Rule :=
  ⟨"公安机关交通管理部门是城市停车管理的行政主管部门，负责", ["建立"], "执法协作网格化工作机制"⟩
theorem rule_ccd3b0747a7a_6 (e : Evidence) (f : String → Fact) :
    ((review check_ccd3b0747a7a_6 e).1 = .recorded ↔
      check_ccd3b0747a7a_6.verbs ≠ [] ∧ e.scope check_ccd3b0747a7a_6.context = .yes ∧
      e.sameSubject check_ccd3b0747a7a_6.subject = .yes ∧
      ∀ v ∈ check_ccd3b0747a7a_6.verbs, e.measure v check_ccd3b0747a7a_6.subject = .yes) ∧
    review check_ccd3b0747a7a_6 {e with outcome := f} = ((review check_ccd3b0747a7a_6 e).1, f check_ccd3b0747a7a_6.subject) :=
  ⟨recorded_iff check_ccd3b0747a7a_6 e, outcome_independent check_ccd3b0747a7a_6 e f⟩
example : tests check_ccd3b0747a7a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
