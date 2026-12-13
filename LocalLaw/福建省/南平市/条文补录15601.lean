import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第七条（节选）　鼓励、支持市容和环境卫生的科学技术研究，推广运用先进管理理念和技术装备，实行网格化管理和专业化、社会化服务，引导社会资本参与市容和环境卫生设施建设与经营。
同一事项的两项地方行动记录
-/
def check_0d5594b6f57e_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "市容和环境卫生的科学技术研究，推广运用先进管理理念和技术装备，实行网格化管理和专业化、社会化服务，引导社会资本参与市容和环境卫生设施建设与经营"⟩
theorem rule_0d5594b6f57e_7 (e : Evidence) (f : String → Fact) :
    ((review check_0d5594b6f57e_7 e).1 = .recorded ↔
      check_0d5594b6f57e_7.verbs ≠ [] ∧ e.scope check_0d5594b6f57e_7.context = .yes ∧
      e.sameSubject check_0d5594b6f57e_7.subject = .yes ∧
      ∀ v ∈ check_0d5594b6f57e_7.verbs, e.measure v check_0d5594b6f57e_7.subject = .yes) ∧
    review check_0d5594b6f57e_7 {e with outcome := f} = ((review check_0d5594b6f57e_7 e).1, f check_0d5594b6f57e_7.subject) :=
  ⟨recorded_iff check_0d5594b6f57e_7 e, outcome_independent check_0d5594b6f57e_7 e f⟩
example : tests check_0d5594b6f57e_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
