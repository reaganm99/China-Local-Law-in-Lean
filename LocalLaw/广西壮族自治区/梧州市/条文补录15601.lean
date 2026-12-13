import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第十六条（节选）　完善城乡社区治理协商机制，培育社会组织、社会工作者等多元参与主体，搭建基层社会治理和社区公共服务平台，提升社区治理能力。
地方行动与政策成效分开记录
-/
def check_1e87e22ea954_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "城乡社区治理协商机制，培育社会组织、社会工作者等多元参与主体，搭建基层社会治理和社区公共服务平台，提升社区治理能力"⟩
theorem rule_1e87e22ea954_16 (e : Evidence) (f : String → Fact) :
    ((review check_1e87e22ea954_16 e).1 = .recorded ↔
      check_1e87e22ea954_16.verbs ≠ [] ∧ e.scope check_1e87e22ea954_16.context = .yes ∧
      e.sameSubject check_1e87e22ea954_16.subject = .yes ∧
      ∀ v ∈ check_1e87e22ea954_16.verbs, e.measure v check_1e87e22ea954_16.subject = .yes) ∧
    review check_1e87e22ea954_16 {e with outcome := f} = ((review check_1e87e22ea954_16 e).1, f check_1e87e22ea954_16.subject) :=
  ⟨recorded_iff check_1e87e22ea954_16 e, outcome_independent check_1e87e22ea954_16 e f⟩
example : tests check_1e87e22ea954_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
