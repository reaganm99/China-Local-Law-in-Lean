import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第三十七条（节选）　市人民代表大会及其常务委员会加强对本市立法工作的组织协调，发挥在本市立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_465b776b4f52_37 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对本市立法工作的组织协调，发挥在本市立法工作中的主导作用"⟩
theorem rule_465b776b4f52_37 (e : Evidence) (f : String → Fact) :
    ((review check_465b776b4f52_37 e).1 = .recorded ↔
      check_465b776b4f52_37.verbs ≠ [] ∧ e.scope check_465b776b4f52_37.context = .yes ∧
      e.sameSubject check_465b776b4f52_37.subject = .yes ∧
      ∀ v ∈ check_465b776b4f52_37.verbs, e.measure v check_465b776b4f52_37.subject = .yes) ∧
    review check_465b776b4f52_37 {e with outcome := f} = ((review check_465b776b4f52_37 e).1, f check_465b776b4f52_37.subject) :=
  ⟨recorded_iff check_465b776b4f52_37 e, outcome_independent check_465b776b4f52_37 e f⟩
example : tests check_465b776b4f52_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文节选
第五条（节选）　鼓励企业、社会组织及其他单位推进车辆、非道路移动机械的新能源化替代。
工作措施与目标分列核对
-/
def check_96b90c11fa17_5 : Rule :=
  ⟨"", ["鼓励"], "企业、社会组织及其他单位推进车辆、非道路移动机械的新能源化替代"⟩
theorem rule_96b90c11fa17_5 (e : Evidence) (f : String → Fact) :
    ((review check_96b90c11fa17_5 e).1 = .recorded ↔
      check_96b90c11fa17_5.verbs ≠ [] ∧ e.scope check_96b90c11fa17_5.context = .yes ∧
      e.sameSubject check_96b90c11fa17_5.subject = .yes ∧
      ∀ v ∈ check_96b90c11fa17_5.verbs, e.measure v check_96b90c11fa17_5.subject = .yes) ∧
    review check_96b90c11fa17_5 {e with outcome := f} = ((review check_96b90c11fa17_5 e).1, f check_96b90c11fa17_5.subject) :=
  ⟨recorded_iff check_96b90c11fa17_5 e, outcome_independent check_96b90c11fa17_5 e f⟩
example : tests check_96b90c11fa17_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
