import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第十一条（节选）　实行大气污染防治网格化监督管理制度，科学划分网格单元，明确网格管理对象、管理标准和责任人。
地方行动与政策成效分开记录
-/
def check_0abe56a7124d_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "大气污染防治网格化监督管理制度，科学划分网格单元，明确网格管理对象、管理标准和责任人"⟩
theorem rule_0abe56a7124d_11 (e : Evidence) (f : String → Fact) :
    ((review check_0abe56a7124d_11 e).1 = .recorded ↔
      check_0abe56a7124d_11.verbs ≠ [] ∧ e.scope check_0abe56a7124d_11.context = .yes ∧
      e.sameSubject check_0abe56a7124d_11.subject = .yes ∧
      ∀ v ∈ check_0abe56a7124d_11.verbs, e.measure v check_0abe56a7124d_11.subject = .yes) ∧
    review check_0abe56a7124d_11 {e with outcome := f} = ((review check_0abe56a7124d_11 e).1, f check_0abe56a7124d_11.subject) :=
  ⟨recorded_iff check_0abe56a7124d_11 e, outcome_independent check_0abe56a7124d_11 e f⟩
example : tests check_0abe56a7124d_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第二十二条（节选）　鼓励市、县（市）、区人民政府教育部门将太极拳纳入中小学校体育与健康教学。
地方行动与政策成效分开记录
-/
def check_39c6edf11b33_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "市、县（市）、区人民政府教育部门将太极拳纳入中小学校体育与健康教学"⟩
theorem rule_39c6edf11b33_22 (e : Evidence) (f : String → Fact) :
    ((review check_39c6edf11b33_22 e).1 = .recorded ↔
      check_39c6edf11b33_22.verbs ≠ [] ∧ e.scope check_39c6edf11b33_22.context = .yes ∧
      e.sameSubject check_39c6edf11b33_22.subject = .yes ∧
      ∀ v ∈ check_39c6edf11b33_22.verbs, e.measure v check_39c6edf11b33_22.subject = .yes) ∧
    review check_39c6edf11b33_22 {e with outcome := f} = ((review check_39c6edf11b33_22 e).1, f check_39c6edf11b33_22.subject) :=
  ⟨recorded_iff check_39c6edf11b33_22 e, outcome_independent check_39c6edf11b33_22 e f⟩
example : tests check_39c6edf11b33_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
