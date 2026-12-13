import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第二十一条（节选）　自贸试验区对外商投资实行准入前国民待遇加负面清单管理制度。
制度实行的事项与前提
-/
def check_ad3144615eaa_21 : Rule :=
  ⟨"自贸试验区对外商投资", ["实行"], "准入前国民待遇加负面清单管理制度"⟩
theorem rule_ad3144615eaa_21 (e : Evidence) (f : String → Fact) :
    ((review check_ad3144615eaa_21 e).1 = .recorded ↔
      check_ad3144615eaa_21.verbs ≠ [] ∧ e.scope check_ad3144615eaa_21.context = .yes ∧
      e.sameSubject check_ad3144615eaa_21.subject = .yes ∧
      ∀ v ∈ check_ad3144615eaa_21.verbs, e.measure v check_ad3144615eaa_21.subject = .yes) ∧
    review check_ad3144615eaa_21 {e with outcome := f} = ((review check_ad3144615eaa_21 e).1, f check_ad3144615eaa_21.subject) :=
  ⟨recorded_iff check_ad3144615eaa_21 e, outcome_independent check_ad3144615eaa_21 e f⟩
example : tests check_ad3144615eaa_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
