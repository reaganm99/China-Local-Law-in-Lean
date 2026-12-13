import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第十三条（节选）　鼓励农村集体经济组织在尊重村民意愿和符合规划的前提下，盘活闲置宅基地和房屋用于返乡人员创业、人才引进和乡贤回归。
工作措施与目标分列核对
-/
def check_e0e6eb9a73f8_13 : Rule :=
  ⟨"", ["鼓励"], "农村集体经济组织在尊重村民意愿和符合规划的前提下，盘活闲置宅基地和房屋用于返乡人员创业、人才引进和乡贤回归"⟩
theorem rule_e0e6eb9a73f8_13 (e : Evidence) (f : String → Fact) :
    ((review check_e0e6eb9a73f8_13 e).1 = .recorded ↔
      check_e0e6eb9a73f8_13.verbs ≠ [] ∧ e.scope check_e0e6eb9a73f8_13.context = .yes ∧
      e.sameSubject check_e0e6eb9a73f8_13.subject = .yes ∧
      ∀ v ∈ check_e0e6eb9a73f8_13.verbs, e.measure v check_e0e6eb9a73f8_13.subject = .yes) ∧
    review check_e0e6eb9a73f8_13 {e with outcome := f} = ((review check_e0e6eb9a73f8_13 e).1, f check_e0e6eb9a73f8_13.subject) :=
  ⟨recorded_iff check_e0e6eb9a73f8_13 e, outcome_independent check_e0e6eb9a73f8_13 e f⟩
example : tests check_e0e6eb9a73f8_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
