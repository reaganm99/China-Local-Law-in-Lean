import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第三十五条（节选）　市（州）人民政府负责制定本行政区域内动物屠宰加工场所的建设规划，并组织实施。
专门事项的工作原则与地方行动
-/
def check_d2738782f38e_35 : Rule :=
  ⟨"市（州）人民政府负责", ["制定"], "本行政区域内动物屠宰加工场所的建设规划，并组织实施"⟩
theorem rule_d2738782f38e_35 (e : Evidence) (f : String → Fact) :
    ((review check_d2738782f38e_35 e).1 = .recorded ↔
      check_d2738782f38e_35.verbs ≠ [] ∧ e.scope check_d2738782f38e_35.context = .yes ∧
      e.sameSubject check_d2738782f38e_35.subject = .yes ∧
      ∀ v ∈ check_d2738782f38e_35.verbs, e.measure v check_d2738782f38e_35.subject = .yes) ∧
    review check_d2738782f38e_35 {e with outcome := f} = ((review check_d2738782f38e_35 e).1, f check_d2738782f38e_35.subject) :=
  ⟨recorded_iff check_d2738782f38e_35 e, outcome_independent check_d2738782f38e_35 e f⟩
example : tests check_d2738782f38e_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第六条（节选）　民族自治地方的上级国家机关要支持和保障民族自治地方的自治机关行使自治权和依法享有的变通权。
专门事项的工作原则与地方行动
-/
def check_7db03e26753f_6 : Rule :=
  ⟨"民族自治地方的上级国家机关要支持和保障民族自治地方的自治机关", ["行使"], "自治权和依法享有的变通权"⟩
theorem rule_7db03e26753f_6 (e : Evidence) (f : String → Fact) :
    ((review check_7db03e26753f_6 e).1 = .recorded ↔
      check_7db03e26753f_6.verbs ≠ [] ∧ e.scope check_7db03e26753f_6.context = .yes ∧
      e.sameSubject check_7db03e26753f_6.subject = .yes ∧
      ∀ v ∈ check_7db03e26753f_6.verbs, e.measure v check_7db03e26753f_6.subject = .yes) ∧
    review check_7db03e26753f_6 {e with outcome := f} = ((review check_7db03e26753f_6 e).1, f check_7db03e26753f_6.subject) :=
  ⟨recorded_iff check_7db03e26753f_6 e, outcome_independent check_7db03e26753f_6 e f⟩
example : tests check_7db03e26753f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
