import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第三十二条（节选）　各部门、各单位都要建立社会治安综合治理工作奖惩制度，把社会治安综合治理目标管理同本部门、本单位评选先进和其主要领导、分管领导、直接责任人的晋职、晋级、奖惩直接挂钩。
制度建立的事项与责任范围
-/
def check_ef23a25d815c_32 : Rule :=
  ⟨"各部门、各单位都要", ["建立"], "社会治安综合治理工作奖惩制度"⟩
theorem rule_ef23a25d815c_32 (e : Evidence) (f : String → Fact) :
    ((review check_ef23a25d815c_32 e).1 = .recorded ↔
      check_ef23a25d815c_32.verbs ≠ [] ∧ e.scope check_ef23a25d815c_32.context = .yes ∧
      e.sameSubject check_ef23a25d815c_32.subject = .yes ∧
      ∀ v ∈ check_ef23a25d815c_32.verbs, e.measure v check_ef23a25d815c_32.subject = .yes) ∧
    review check_ef23a25d815c_32 {e with outcome := f} = ((review check_ef23a25d815c_32 e).1, f check_ef23a25d815c_32.subject) :=
  ⟨recorded_iff check_ef23a25d815c_32 e, outcome_independent check_ef23a25d815c_32 e f⟩
example : tests check_ef23a25d815c_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
