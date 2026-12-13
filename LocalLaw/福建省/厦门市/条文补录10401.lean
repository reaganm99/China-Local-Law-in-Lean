import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第六条（节选）　政府鼓励和支持市政工程设施科学技术研究，推广先进技术，提高市政工程设施管理的科学技术水平。
两项措施逐项核对
-/
def check_18b1a9e58074_6 : Rule :=
  ⟨"政府", ["鼓励", "支持"], "市政工程设施科学技术研究，推广先进技术，提高市政工程设施管理的科学技术水平"⟩
theorem rule_18b1a9e58074_6 (e : Evidence) (f : String → Fact) :
    ((review check_18b1a9e58074_6 e).1 = .recorded ↔
      check_18b1a9e58074_6.verbs ≠ [] ∧ e.scope check_18b1a9e58074_6.context = .yes ∧
      e.sameSubject check_18b1a9e58074_6.subject = .yes ∧
      ∀ v ∈ check_18b1a9e58074_6.verbs, e.measure v check_18b1a9e58074_6.subject = .yes) ∧
    review check_18b1a9e58074_6 {e with outcome := f} = ((review check_18b1a9e58074_6 e).1, f check_18b1a9e58074_6.subject) :=
  ⟨recorded_iff check_18b1a9e58074_6 e, outcome_independent check_18b1a9e58074_6 e f⟩
example : tests check_18b1a9e58074_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第二十二条（节选）　鼓励销售、使用高性能低排量汽车和其他节能型交通运输工具，鼓励和推广清洁燃料、石油替代燃料应用和高效清洁的车用动力系统技术。
工作措施与目标分列核对
-/
def check_ea9fad361c4a_22 : Rule :=
  ⟨"", ["鼓励"], "销售、使用高性能低排量汽车和其他节能型交通运输工具，鼓励和推广清洁燃料、石油替代燃料应用和高效清洁的车用动力系统技术"⟩
theorem rule_ea9fad361c4a_22 (e : Evidence) (f : String → Fact) :
    ((review check_ea9fad361c4a_22 e).1 = .recorded ↔
      check_ea9fad361c4a_22.verbs ≠ [] ∧ e.scope check_ea9fad361c4a_22.context = .yes ∧
      e.sameSubject check_ea9fad361c4a_22.subject = .yes ∧
      ∀ v ∈ check_ea9fad361c4a_22.verbs, e.measure v check_ea9fad361c4a_22.subject = .yes) ∧
    review check_ea9fad361c4a_22 {e with outcome := f} = ((review check_ea9fad361c4a_22 e).1, f check_ea9fad361c4a_22.subject) :=
  ⟨recorded_iff check_ea9fad361c4a_22 e, outcome_independent check_ea9fad361c4a_22 e f⟩
example : tests check_ea9fad361c4a_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
