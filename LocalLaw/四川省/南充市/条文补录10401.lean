import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第二十一条（节选）　本市实行生活垃圾分类投放管理责任人制度。
工作措施与目标分列核对
-/
def check_5c8363c90964_21 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人制度"⟩
theorem rule_5c8363c90964_21 (e : Evidence) (f : String → Fact) :
    ((review check_5c8363c90964_21 e).1 = .recorded ↔
      check_5c8363c90964_21.verbs ≠ [] ∧ e.scope check_5c8363c90964_21.context = .yes ∧
      e.sameSubject check_5c8363c90964_21.subject = .yes ∧
      ∀ v ∈ check_5c8363c90964_21.verbs, e.measure v check_5c8363c90964_21.subject = .yes) ∧
    review check_5c8363c90964_21 {e with outcome := f} = ((review check_5c8363c90964_21 e).1, f check_5c8363c90964_21.subject) :=
  ⟨recorded_iff check_5c8363c90964_21 e, outcome_independent check_5c8363c90964_21 e f⟩
example : tests check_5c8363c90964_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
