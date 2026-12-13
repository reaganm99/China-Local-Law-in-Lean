import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文节选
第二十六条（节选）　鼓励移风易俗，倡导使用电子鞭炮、礼花筒等安全、环保的替代性产品，减少环境污染。
地方行动与政策成效分开记录
-/
def check_f589ed6a6f43_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "移风易俗，倡导使用电子鞭炮、礼花筒等安全、环保的替代性产品，减少环境污染"⟩
theorem rule_f589ed6a6f43_26 (e : Evidence) (f : String → Fact) :
    ((review check_f589ed6a6f43_26 e).1 = .recorded ↔
      check_f589ed6a6f43_26.verbs ≠ [] ∧ e.scope check_f589ed6a6f43_26.context = .yes ∧
      e.sameSubject check_f589ed6a6f43_26.subject = .yes ∧
      ∀ v ∈ check_f589ed6a6f43_26.verbs, e.measure v check_f589ed6a6f43_26.subject = .yes) ∧
    review check_f589ed6a6f43_26 {e with outcome := f} = ((review check_f589ed6a6f43_26 e).1, f check_f589ed6a6f43_26.subject) :=
  ⟨recorded_iff check_f589ed6a6f43_26 e, outcome_independent check_f589ed6a6f43_26 e f⟩
example : tests check_f589ed6a6f43_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
