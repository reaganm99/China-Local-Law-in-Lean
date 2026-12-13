import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第七条（节选）　本市加强府澴河流域水文化建设，挖掘涢水、㵐水、漂水、府河、广水河等河流水系历史文化资源，合理开发利用文化遗产，传承和弘扬府澴河流域特色文化，推进流域综合治理与历史文化有机融合。
工作措施与目标分列核对
-/
def check_df40b98d88bb_7 : Rule :=
  ⟨"本市", ["加强"], "府澴河流域水文化建设，挖掘涢水、㵐水、漂水、府河、广水河等河流水系历史文化资源，合理开发利用文化遗产，传承和弘扬府澴河流域特色文化，推进流域综合治理与历史文化有机融合"⟩
theorem rule_df40b98d88bb_7 (e : Evidence) (f : String → Fact) :
    ((review check_df40b98d88bb_7 e).1 = .recorded ↔
      check_df40b98d88bb_7.verbs ≠ [] ∧ e.scope check_df40b98d88bb_7.context = .yes ∧
      e.sameSubject check_df40b98d88bb_7.subject = .yes ∧
      ∀ v ∈ check_df40b98d88bb_7.verbs, e.measure v check_df40b98d88bb_7.subject = .yes) ∧
    review check_df40b98d88bb_7 {e with outcome := f} = ((review check_df40b98d88bb_7 e).1, f check_df40b98d88bb_7.subject) :=
  ⟨recorded_iff check_df40b98d88bb_7 e, outcome_independent check_df40b98d88bb_7 e f⟩
example : tests check_df40b98d88bb_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
