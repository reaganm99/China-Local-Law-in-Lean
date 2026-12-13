import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第三十四条（节选）　鼓励设置人为其户外广告设施和招牌安全购买公众责任保险。
工作措施与目标分列核对
-/
def check_6686af0e959d_34 : Rule :=
  ⟨"", ["鼓励"], "设置人为其户外广告设施和招牌安全购买公众责任保险"⟩
theorem rule_6686af0e959d_34 (e : Evidence) (f : String → Fact) :
    ((review check_6686af0e959d_34 e).1 = .recorded ↔
      check_6686af0e959d_34.verbs ≠ [] ∧ e.scope check_6686af0e959d_34.context = .yes ∧
      e.sameSubject check_6686af0e959d_34.subject = .yes ∧
      ∀ v ∈ check_6686af0e959d_34.verbs, e.measure v check_6686af0e959d_34.subject = .yes) ∧
    review check_6686af0e959d_34 {e with outcome := f} = ((review check_6686af0e959d_34 e).1, f check_6686af0e959d_34.subject) :=
  ⟨recorded_iff check_6686af0e959d_34 e, outcome_independent check_6686af0e959d_34 e f⟩
example : tests check_6686af0e959d_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
