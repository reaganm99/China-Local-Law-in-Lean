import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第十七条（节选）　市及区（市）县城市管理主管部门要有管护人员依法实施管理工作，及时预防和制止上述行为的发生。
专门事项的工作原则与地方行动
-/
def check_a3e1d093d421_17 : Rule :=
  ⟨"市及区（市）县城市管理主管部门要有管护人员依法", ["实施"], "管理工作，及时预防和制止上述行为的发生"⟩
theorem rule_a3e1d093d421_17 (e : Evidence) (f : String → Fact) :
    ((review check_a3e1d093d421_17 e).1 = .recorded ↔
      check_a3e1d093d421_17.verbs ≠ [] ∧ e.scope check_a3e1d093d421_17.context = .yes ∧
      e.sameSubject check_a3e1d093d421_17.subject = .yes ∧
      ∀ v ∈ check_a3e1d093d421_17.verbs, e.measure v check_a3e1d093d421_17.subject = .yes) ∧
    review check_a3e1d093d421_17 {e with outcome := f} = ((review check_a3e1d093d421_17 e).1, f check_a3e1d093d421_17.subject) :=
  ⟨recorded_iff check_a3e1d093d421_17 e, outcome_independent check_a3e1d093d421_17 e f⟩
example : tests check_a3e1d093d421_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
