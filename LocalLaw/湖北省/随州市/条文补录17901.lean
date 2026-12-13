import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第八条（节选）　停车设施实行分类定位、差别供给,充分利用既有停车资源、提高利用效率；
制度和政策行动的记录与成效分核
-/
def check_daadd49ada24_8 : Rule :=
  ⟨"停车设施", ["实行"], "分类定位、差别供给,充分利用既有停车资源、提高利用效率"⟩
theorem rule_daadd49ada24_8 (e : Evidence) (f : String → Fact) :
    ((review check_daadd49ada24_8 e).1 = .recorded ↔
      check_daadd49ada24_8.verbs ≠ [] ∧ e.scope check_daadd49ada24_8.context = .yes ∧
      e.sameSubject check_daadd49ada24_8.subject = .yes ∧
      ∀ v ∈ check_daadd49ada24_8.verbs, e.measure v check_daadd49ada24_8.subject = .yes) ∧
    review check_daadd49ada24_8 {e with outcome := f} = ((review check_daadd49ada24_8 e).1, f check_daadd49ada24_8.subject) :=
  ⟨recorded_iff check_daadd49ada24_8 e, outcome_independent check_daadd49ada24_8 e f⟩
example : tests check_daadd49ada24_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
