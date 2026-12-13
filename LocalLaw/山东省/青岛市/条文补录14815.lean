import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第五条（节选）　鼓励社会组织和个人以投资、捐赠、捐助等方式支持养老服务发展。
工作措施与目标分列核对
-/
def check_ad080f2d3d6f_5 : Rule :=
  ⟨"", ["鼓励"], "社会组织和个人以投资、捐赠、捐助等方式支持养老服务发展"⟩
theorem rule_ad080f2d3d6f_5 (e : Evidence) (f : String → Fact) :
    ((review check_ad080f2d3d6f_5 e).1 = .recorded ↔
      check_ad080f2d3d6f_5.verbs ≠ [] ∧ e.scope check_ad080f2d3d6f_5.context = .yes ∧
      e.sameSubject check_ad080f2d3d6f_5.subject = .yes ∧
      ∀ v ∈ check_ad080f2d3d6f_5.verbs, e.measure v check_ad080f2d3d6f_5.subject = .yes) ∧
    review check_ad080f2d3d6f_5 {e with outcome := f} = ((review check_ad080f2d3d6f_5 e).1, f check_ad080f2d3d6f_5.subject) :=
  ⟨recorded_iff check_ad080f2d3d6f_5 e, outcome_independent check_ad080f2d3d6f_5 e f⟩
example : tests check_ad080f2d3d6f_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
