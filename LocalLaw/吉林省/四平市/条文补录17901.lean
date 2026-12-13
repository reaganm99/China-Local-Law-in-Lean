import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第七条（节选）　每年四月为爱国卫生活动月，每季度最后一个“双休日”的周六为文明卫生日，全市组织开展爱国卫生运动。
制度和政策行动的记录与成效分核
-/
def check_c2289e226f3f_7 : Rule :=
  ⟨"每年四月为爱国卫生活动月，每季度最后一个“双休日”的周六为文明卫生日，全市", ["组织开展"], "爱国卫生运动"⟩
theorem rule_c2289e226f3f_7 (e : Evidence) (f : String → Fact) :
    ((review check_c2289e226f3f_7 e).1 = .recorded ↔
      check_c2289e226f3f_7.verbs ≠ [] ∧ e.scope check_c2289e226f3f_7.context = .yes ∧
      e.sameSubject check_c2289e226f3f_7.subject = .yes ∧
      ∀ v ∈ check_c2289e226f3f_7.verbs, e.measure v check_c2289e226f3f_7.subject = .yes) ∧
    review check_c2289e226f3f_7 {e with outcome := f} = ((review check_c2289e226f3f_7 e).1, f check_c2289e226f3f_7.subject) :=
  ⟨recorded_iff check_c2289e226f3f_7 e, outcome_independent check_c2289e226f3f_7 e f⟩
example : tests check_c2289e226f3f_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
