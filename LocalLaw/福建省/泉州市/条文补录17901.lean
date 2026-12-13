import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第九条（节选）　停车场实行分类定位、差别供给，适度满足居住停车需求，适度控制出行停车需求；
制度和政策行动的记录与成效分核
-/
def check_e27151783690_9 : Rule :=
  ⟨"停车场", ["实行"], "分类定位、差别供给，适度满足居住停车需求，适度控制出行停车需求"⟩
theorem rule_e27151783690_9 (e : Evidence) (f : String → Fact) :
    ((review check_e27151783690_9 e).1 = .recorded ↔
      check_e27151783690_9.verbs ≠ [] ∧ e.scope check_e27151783690_9.context = .yes ∧
      e.sameSubject check_e27151783690_9.subject = .yes ∧
      ∀ v ∈ check_e27151783690_9.verbs, e.measure v check_e27151783690_9.subject = .yes) ∧
    review check_e27151783690_9 {e with outcome := f} = ((review check_e27151783690_9 e).1, f check_e27151783690_9.subject) :=
  ⟨recorded_iff check_e27151783690_9 e, outcome_independent check_e27151783690_9 e f⟩
example : tests check_e27151783690_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
