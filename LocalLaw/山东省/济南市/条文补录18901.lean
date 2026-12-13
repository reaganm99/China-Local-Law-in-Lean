import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第三十三条（节选）　市卫生健康行政部门负责制定本市急救站设置标准、急救车院前医疗急救标志图案。
专门事项的工作原则与地方行动
-/
def check_cbf5d8cc7190_33 : Rule :=
  ⟨"市卫生健康行政部门负责", ["制定"], "本市急救站设置标准、急救车院前医疗急救标志图案"⟩
theorem rule_cbf5d8cc7190_33 (e : Evidence) (f : String → Fact) :
    ((review check_cbf5d8cc7190_33 e).1 = .recorded ↔
      check_cbf5d8cc7190_33.verbs ≠ [] ∧ e.scope check_cbf5d8cc7190_33.context = .yes ∧
      e.sameSubject check_cbf5d8cc7190_33.subject = .yes ∧
      ∀ v ∈ check_cbf5d8cc7190_33.verbs, e.measure v check_cbf5d8cc7190_33.subject = .yes) ∧
    review check_cbf5d8cc7190_33 {e with outcome := f} = ((review check_cbf5d8cc7190_33 e).1, f check_cbf5d8cc7190_33.subject) :=
  ⟨recorded_iff check_cbf5d8cc7190_33 e, outcome_independent check_cbf5d8cc7190_33 e f⟩
example : tests check_cbf5d8cc7190_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
