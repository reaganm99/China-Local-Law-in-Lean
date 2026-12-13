import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第二十二条（节选）　监理单位提供监理服务，依法承担监理责任。
专门事项的工作原则与地方行动
-/
def check_f22978287496_22 : Rule :=
  ⟨"监理单位", ["提供"], "监理服务，依法承担监理责任"⟩
theorem rule_f22978287496_22 (e : Evidence) (f : String → Fact) :
    ((review check_f22978287496_22 e).1 = .recorded ↔
      check_f22978287496_22.verbs ≠ [] ∧ e.scope check_f22978287496_22.context = .yes ∧
      e.sameSubject check_f22978287496_22.subject = .yes ∧
      ∀ v ∈ check_f22978287496_22.verbs, e.measure v check_f22978287496_22.subject = .yes) ∧
    review check_f22978287496_22 {e with outcome := f} = ((review check_f22978287496_22 e).1, f check_f22978287496_22.subject) :=
  ⟨recorded_iff check_f22978287496_22 e, outcome_independent check_f22978287496_22 e f⟩
example : tests check_f22978287496_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
