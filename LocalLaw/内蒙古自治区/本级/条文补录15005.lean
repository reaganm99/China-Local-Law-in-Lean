import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第二十三条（节选）　鼓励选育、引进适应本地区的植物品种。
工作措施与目标分列核对
-/
def check_06852a159302_23 : Rule :=
  ⟨"", ["鼓励"], "选育、引进适应本地区的植物品种"⟩
theorem rule_06852a159302_23 (e : Evidence) (f : String → Fact) :
    ((review check_06852a159302_23 e).1 = .recorded ↔
      check_06852a159302_23.verbs ≠ [] ∧ e.scope check_06852a159302_23.context = .yes ∧
      e.sameSubject check_06852a159302_23.subject = .yes ∧
      ∀ v ∈ check_06852a159302_23.verbs, e.measure v check_06852a159302_23.subject = .yes) ∧
    review check_06852a159302_23 {e with outcome := f} = ((review check_06852a159302_23 e).1, f check_06852a159302_23.subject) :=
  ⟨recorded_iff check_06852a159302_23 e, outcome_independent check_06852a159302_23 e f⟩
example : tests check_06852a159302_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
