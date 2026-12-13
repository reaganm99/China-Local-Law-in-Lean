import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第二十六条（节选）　鼓励机场、火车站、汽车站、医疗机构、大型商场等公共场所配备母婴室，有条件的应当设置第三卫生间等便利设施。
鼓励和支持措施的记录
-/
def check_380079c54302_26 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["鼓励"], "机场、火车站、汽车站、医疗机构、大型商场等公共场所配备母婴室"⟩
theorem rule_380079c54302_26 (e : Evidence) (f : String → Fact) :
    ((review check_380079c54302_26 e).1 = .recorded ↔
      check_380079c54302_26.verbs ≠ [] ∧ e.scope check_380079c54302_26.context = .yes ∧
      e.sameSubject check_380079c54302_26.subject = .yes ∧
      ∀ v ∈ check_380079c54302_26.verbs, e.measure v check_380079c54302_26.subject = .yes) ∧
    review check_380079c54302_26 {e with outcome := f} = ((review check_380079c54302_26 e).1, f check_380079c54302_26.subject) :=
  ⟨recorded_iff check_380079c54302_26 e, outcome_independent check_380079c54302_26 e f⟩
example : tests check_380079c54302_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
