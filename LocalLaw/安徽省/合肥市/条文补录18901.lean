import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第十五条（节选）　统筹主体负责推动达成区域更新意愿、整合市场资源、参与编制片区策划、推进项目实施等工作。
专门事项的工作原则与地方行动
-/
def check_efbf6f3cbffc_15 : Rule :=
  ⟨"统筹主体", ["负责"], "推动达成区域更新意愿、整合市场资源、参与编制片区策划、推进项目实施等工作"⟩
theorem rule_efbf6f3cbffc_15 (e : Evidence) (f : String → Fact) :
    ((review check_efbf6f3cbffc_15 e).1 = .recorded ↔
      check_efbf6f3cbffc_15.verbs ≠ [] ∧ e.scope check_efbf6f3cbffc_15.context = .yes ∧
      e.sameSubject check_efbf6f3cbffc_15.subject = .yes ∧
      ∀ v ∈ check_efbf6f3cbffc_15.verbs, e.measure v check_efbf6f3cbffc_15.subject = .yes) ∧
    review check_efbf6f3cbffc_15 {e with outcome := f} = ((review check_efbf6f3cbffc_15 e).1, f check_efbf6f3cbffc_15.subject) :=
  ⟨recorded_iff check_efbf6f3cbffc_15 e, outcome_independent check_efbf6f3cbffc_15 e f⟩
example : tests check_efbf6f3cbffc_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
