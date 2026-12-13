import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第五十条（节选）　引导社会资金投资种业，促进现代种业发展，助力发展现代优质高效农业。
工作措施与目标分列核对
-/
def check_25d18bb74d44_50 : Rule :=
  ⟨"", ["引导"], "社会资金投资种业，促进现代种业发展，助力发展现代优质高效农业"⟩
theorem rule_25d18bb74d44_50 (e : Evidence) (f : String → Fact) :
    ((review check_25d18bb74d44_50 e).1 = .recorded ↔
      check_25d18bb74d44_50.verbs ≠ [] ∧ e.scope check_25d18bb74d44_50.context = .yes ∧
      e.sameSubject check_25d18bb74d44_50.subject = .yes ∧
      ∀ v ∈ check_25d18bb74d44_50.verbs, e.measure v check_25d18bb74d44_50.subject = .yes) ∧
    review check_25d18bb74d44_50 {e with outcome := f} = ((review check_25d18bb74d44_50 e).1, f check_25d18bb74d44_50.subject) :=
  ⟨recorded_iff check_25d18bb74d44_50 e, outcome_independent check_25d18bb74d44_50 e f⟩
example : tests check_25d18bb74d44_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
