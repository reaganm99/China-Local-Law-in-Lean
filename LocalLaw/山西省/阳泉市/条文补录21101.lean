import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第十九条（节选）　在充分开展示范运营基础上，鼓励获得产品准入或者具备同等条件的产品认定的智能网联汽车，探索开展商业化运营活动。
鼓励和支持措施的记录
-/
def check_682d85304e29_19 : Rule :=
  ⟨"在充分开展示范运营基础上，", ["鼓励"], "获得产品准入或者具备同等条件的产品认定的智能网联汽车"⟩
theorem rule_682d85304e29_19 (e : Evidence) (f : String → Fact) :
    ((review check_682d85304e29_19 e).1 = .recorded ↔
      check_682d85304e29_19.verbs ≠ [] ∧ e.scope check_682d85304e29_19.context = .yes ∧
      e.sameSubject check_682d85304e29_19.subject = .yes ∧
      ∀ v ∈ check_682d85304e29_19.verbs, e.measure v check_682d85304e29_19.subject = .yes) ∧
    review check_682d85304e29_19 {e with outcome := f} = ((review check_682d85304e29_19 e).1, f check_682d85304e29_19.subject) :=
  ⟨recorded_iff check_682d85304e29_19 e, outcome_independent check_682d85304e29_19 e f⟩
example : tests check_682d85304e29_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
