import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第六条（节选）　鼓励各类组织和个人通过投资、捐赠、捐助、志愿服务等方式提供、参与或者支持居家社区养老服务。
工作措施与目标分列核对
-/
def check_c46b76b7736f_6 : Rule :=
  ⟨"", ["鼓励"], "各类组织和个人通过投资、捐赠、捐助、志愿服务等方式提供、参与或者支持居家社区养老服务"⟩
theorem rule_c46b76b7736f_6 (e : Evidence) (f : String → Fact) :
    ((review check_c46b76b7736f_6 e).1 = .recorded ↔
      check_c46b76b7736f_6.verbs ≠ [] ∧ e.scope check_c46b76b7736f_6.context = .yes ∧
      e.sameSubject check_c46b76b7736f_6.subject = .yes ∧
      ∀ v ∈ check_c46b76b7736f_6.verbs, e.measure v check_c46b76b7736f_6.subject = .yes) ∧
    review check_c46b76b7736f_6 {e with outcome := f} = ((review check_c46b76b7736f_6 e).1, f check_c46b76b7736f_6.subject) :=
  ⟨recorded_iff check_c46b76b7736f_6 e, outcome_independent check_c46b76b7736f_6 e f⟩
example : tests check_c46b76b7736f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第二十四条（节选）　鼓励通过政府购买服务或者委托行业机构等方式，对水闸、泵站、电力设施等技术性较强的设施设备进行专业化维护。
工作措施与目标分列核对
-/
def check_04415d1bb956_24 : Rule :=
  ⟨"", ["鼓励"], "通过政府购买服务或者委托行业机构等方式，对水闸、泵站、电力设施等技术性较强的设施设备进行专业化维护"⟩
theorem rule_04415d1bb956_24 (e : Evidence) (f : String → Fact) :
    ((review check_04415d1bb956_24 e).1 = .recorded ↔
      check_04415d1bb956_24.verbs ≠ [] ∧ e.scope check_04415d1bb956_24.context = .yes ∧
      e.sameSubject check_04415d1bb956_24.subject = .yes ∧
      ∀ v ∈ check_04415d1bb956_24.verbs, e.measure v check_04415d1bb956_24.subject = .yes) ∧
    review check_04415d1bb956_24 {e with outcome := f} = ((review check_04415d1bb956_24 e).1, f check_04415d1bb956_24.subject) :=
  ⟨recorded_iff check_04415d1bb956_24 e, outcome_independent check_04415d1bb956_24 e f⟩
example : tests check_04415d1bb956_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
