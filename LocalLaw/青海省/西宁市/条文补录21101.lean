import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第二十三条（节选）　制定完善符合社会主义核心价值观的村规民约、市民公约，倡导移风易俗，从简从俭办理婚丧喜庆事宜。
鼓励和支持措施的记录
-/
def check_c36ce0762149_23 : Rule :=
  ⟨"制定完善符合社会主义核心价值观的村规民约、市民公约，", ["倡导"], "移风易俗"⟩
theorem rule_c36ce0762149_23 (e : Evidence) (f : String → Fact) :
    ((review check_c36ce0762149_23 e).1 = .recorded ↔
      check_c36ce0762149_23.verbs ≠ [] ∧ e.scope check_c36ce0762149_23.context = .yes ∧
      e.sameSubject check_c36ce0762149_23.subject = .yes ∧
      ∀ v ∈ check_c36ce0762149_23.verbs, e.measure v check_c36ce0762149_23.subject = .yes) ∧
    review check_c36ce0762149_23 {e with outcome := f} = ((review check_c36ce0762149_23 e).1, f check_c36ce0762149_23.subject) :=
  ⟨recorded_iff check_c36ce0762149_23 e, outcome_independent check_c36ce0762149_23 e f⟩
example : tests check_c36ce0762149_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第三条（节选）　有诉必应马上办工作坚持党委领导、政府负责、部门协同、社会参与、便民高效、主动治理的工作原则，围绕“接诉、派单、办理、改革、督查、评议、报告、宣传”等环节，健全完善工作体系，以效为先，解决群众急难愁盼问题。
地方治理明确措施的记录
-/
def check_2940e00c9d87_3 : Rule :=
  ⟨"有诉必应马上办工作坚持党委领导、政府负责、部门协同、社会参与、便民高效、主动治理的工作原则，围绕“接诉、派单、办理、改革、督查、评议、报告、宣传”等环节，", ["健全"], "完善工作体系"⟩
theorem rule_2940e00c9d87_3 (e : Evidence) (f : String → Fact) :
    ((review check_2940e00c9d87_3 e).1 = .recorded ↔
      check_2940e00c9d87_3.verbs ≠ [] ∧ e.scope check_2940e00c9d87_3.context = .yes ∧
      e.sameSubject check_2940e00c9d87_3.subject = .yes ∧
      ∀ v ∈ check_2940e00c9d87_3.verbs, e.measure v check_2940e00c9d87_3.subject = .yes) ∧
    review check_2940e00c9d87_3 {e with outcome := f} = ((review check_2940e00c9d87_3 e).1, f check_2940e00c9d87_3.subject) :=
  ⟨recorded_iff check_2940e00c9d87_3 e, outcome_independent check_2940e00c9d87_3 e f⟩
example : tests check_2940e00c9d87_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
