import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第十三条（节选）　鼓励机关、企业事业单位停车泊位、厕所对旅游者免费开放。
工作措施与目标分列核对
-/
def check_c7e8ba34d264_13 : Rule :=
  ⟨"", ["鼓励"], "机关、企业事业单位停车泊位、厕所对旅游者免费开放"⟩
theorem rule_c7e8ba34d264_13 (e : Evidence) (f : String → Fact) :
    ((review check_c7e8ba34d264_13 e).1 = .recorded ↔
      check_c7e8ba34d264_13.verbs ≠ [] ∧ e.scope check_c7e8ba34d264_13.context = .yes ∧
      e.sameSubject check_c7e8ba34d264_13.subject = .yes ∧
      ∀ v ∈ check_c7e8ba34d264_13.verbs, e.measure v check_c7e8ba34d264_13.subject = .yes) ∧
    review check_c7e8ba34d264_13 {e with outcome := f} = ((review check_c7e8ba34d264_13 e).1, f check_c7e8ba34d264_13.subject) :=
  ⟨recorded_iff check_c7e8ba34d264_13 e, outcome_independent check_c7e8ba34d264_13 e f⟩
example : tests check_c7e8ba34d264_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
