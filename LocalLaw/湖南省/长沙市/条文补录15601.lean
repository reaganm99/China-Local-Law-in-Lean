import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第四条（节选）　市、县（市、区）精神文明建设指导委员会统筹推进本行政区域内的文明行为促进工作。
地方行动与政策成效分开记录
-/
def check_e183ce488332_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会", ["统筹"], "推进本行政区域内的文明行为促进工作"⟩
theorem rule_e183ce488332_4 (e : Evidence) (f : String → Fact) :
    ((review check_e183ce488332_4 e).1 = .recorded ↔
      check_e183ce488332_4.verbs ≠ [] ∧ e.scope check_e183ce488332_4.context = .yes ∧
      e.sameSubject check_e183ce488332_4.subject = .yes ∧
      ∀ v ∈ check_e183ce488332_4.verbs, e.measure v check_e183ce488332_4.subject = .yes) ∧
    review check_e183ce488332_4 {e with outcome := f} = ((review check_e183ce488332_4 e).1, f check_e183ce488332_4.subject) :=
  ⟨recorded_iff check_e183ce488332_4 e, outcome_independent check_e183ce488332_4 e f⟩
example : tests check_e183ce488332_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第二十三条（节选）　逐步推行机动车排放检验机构累积记分制管理制度。
地方行动与政策成效分开记录
-/
def check_007f4facfc71_23 : Rule :=
  ⟨"逐步", ["推行"], "机动车排放检验机构累积记分制管理制度"⟩
theorem rule_007f4facfc71_23 (e : Evidence) (f : String → Fact) :
    ((review check_007f4facfc71_23 e).1 = .recorded ↔
      check_007f4facfc71_23.verbs ≠ [] ∧ e.scope check_007f4facfc71_23.context = .yes ∧
      e.sameSubject check_007f4facfc71_23.subject = .yes ∧
      ∀ v ∈ check_007f4facfc71_23.verbs, e.measure v check_007f4facfc71_23.subject = .yes) ∧
    review check_007f4facfc71_23 {e with outcome := f} = ((review check_007f4facfc71_23 e).1, f check_007f4facfc71_23.subject) :=
  ⟨recorded_iff check_007f4facfc71_23 e, outcome_independent check_007f4facfc71_23 e f⟩
example : tests check_007f4facfc71_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
