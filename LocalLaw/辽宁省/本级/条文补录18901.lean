import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第十九条（节选）　省人民代表大会会议设立秘书处。
专门事项的工作原则与地方行动
-/
def check_43e1d2b81e64_19 : Rule :=
  ⟨"省人民代表大会会议", ["设立"], "秘书处"⟩
theorem rule_43e1d2b81e64_19 (e : Evidence) (f : String → Fact) :
    ((review check_43e1d2b81e64_19 e).1 = .recorded ↔
      check_43e1d2b81e64_19.verbs ≠ [] ∧ e.scope check_43e1d2b81e64_19.context = .yes ∧
      e.sameSubject check_43e1d2b81e64_19.subject = .yes ∧
      ∀ v ∈ check_43e1d2b81e64_19.verbs, e.measure v check_43e1d2b81e64_19.subject = .yes) ∧
    review check_43e1d2b81e64_19 {e with outcome := f} = ((review check_43e1d2b81e64_19 e).1, f check_43e1d2b81e64_19.subject) :=
  ⟨recorded_iff check_43e1d2b81e64_19 e, outcome_independent check_43e1d2b81e64_19 e f⟩
example : tests check_43e1d2b81e64_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第二条（节选）　常务委员会行使监督职权的程序，适用监督法和本办法等有关法律、法规的规定。
专门事项的工作原则与地方行动
-/
def check_2f9819b82902_2 : Rule :=
  ⟨"常务委员会", ["行使"], "监督职权的程序，适用监督法和本办法等有关法律、法规的规定"⟩
theorem rule_2f9819b82902_2 (e : Evidence) (f : String → Fact) :
    ((review check_2f9819b82902_2 e).1 = .recorded ↔
      check_2f9819b82902_2.verbs ≠ [] ∧ e.scope check_2f9819b82902_2.context = .yes ∧
      e.sameSubject check_2f9819b82902_2.subject = .yes ∧
      ∀ v ∈ check_2f9819b82902_2.verbs, e.measure v check_2f9819b82902_2.subject = .yes) ∧
    review check_2f9819b82902_2 {e with outcome := f} = ((review check_2f9819b82902_2 e).1, f check_2f9819b82902_2.subject) :=
  ⟨recorded_iff check_2f9819b82902_2 e, outcome_independent check_2f9819b82902_2 e f⟩
example : tests check_2f9819b82902_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
