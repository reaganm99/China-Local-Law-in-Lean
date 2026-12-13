import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第二十一条（节选）　支持优秀养老护理员参加各类评选。
工作措施与目标分列核对
-/
def check_aa3aadd37932_21 : Rule :=
  ⟨"", ["支持"], "优秀养老护理员参加各类评选"⟩
theorem rule_aa3aadd37932_21 (e : Evidence) (f : String → Fact) :
    ((review check_aa3aadd37932_21 e).1 = .recorded ↔
      check_aa3aadd37932_21.verbs ≠ [] ∧ e.scope check_aa3aadd37932_21.context = .yes ∧
      e.sameSubject check_aa3aadd37932_21.subject = .yes ∧
      ∀ v ∈ check_aa3aadd37932_21.verbs, e.measure v check_aa3aadd37932_21.subject = .yes) ∧
    review check_aa3aadd37932_21 {e with outcome := f} = ((review check_aa3aadd37932_21 e).1, f check_aa3aadd37932_21.subject) :=
  ⟨recorded_iff check_aa3aadd37932_21 e, outcome_independent check_aa3aadd37932_21 e f⟩
example : tests check_aa3aadd37932_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
