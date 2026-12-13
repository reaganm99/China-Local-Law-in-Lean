import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第十七条（节选）　支持高等院校、科研院所、事业单位、现代产业集群重点企业在本市设立院士工作站、博士后科研流动站、博士后科研工作站、创新实践基地等平台，并按照规定给予经费资助，充分调动高校和企业积极性，实现产学研深度融合。
地方行动与政策成效分开记录
-/
def check_cc1e4a14e134_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "高等院校、科研院所、事业单位、现代产业集群重点企业在本市设立院士工作站、博士后科研流动站、博士后科研工作站、创新实践基地等平台，并按照规定给予经费资助，充分调动高校和企业积极性，实现产学研深度融合"⟩
theorem rule_cc1e4a14e134_17 (e : Evidence) (f : String → Fact) :
    ((review check_cc1e4a14e134_17 e).1 = .recorded ↔
      check_cc1e4a14e134_17.verbs ≠ [] ∧ e.scope check_cc1e4a14e134_17.context = .yes ∧
      e.sameSubject check_cc1e4a14e134_17.subject = .yes ∧
      ∀ v ∈ check_cc1e4a14e134_17.verbs, e.measure v check_cc1e4a14e134_17.subject = .yes) ∧
    review check_cc1e4a14e134_17 {e with outcome := f} = ((review check_cc1e4a14e134_17 e).1, f check_cc1e4a14e134_17.subject) :=
  ⟨recorded_iff check_cc1e4a14e134_17 e, outcome_independent check_cc1e4a14e134_17 e f⟩
example : tests check_cc1e4a14e134_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
