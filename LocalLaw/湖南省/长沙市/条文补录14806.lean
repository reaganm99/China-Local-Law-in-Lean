import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第八条（节选）　市、区县（市）人民政府优先发展公共交通，完善轨道交通、公交线路和自行车交通系统，改善公交车、自行车和行人的道路通行条件，引导公众低碳、绿色出行。
工作措施与目标分列核对
-/
def check_007f4facfc71_8 : Rule :=
  ⟨"市、区县（市）人民政府优先", ["发展"], "公共交通，完善轨道交通、公交线路和自行车交通系统，改善公交车、自行车和行人的道路通行条件，引导公众低碳、绿色出行"⟩
theorem rule_007f4facfc71_8 (e : Evidence) (f : String → Fact) :
    ((review check_007f4facfc71_8 e).1 = .recorded ↔
      check_007f4facfc71_8.verbs ≠ [] ∧ e.scope check_007f4facfc71_8.context = .yes ∧
      e.sameSubject check_007f4facfc71_8.subject = .yes ∧
      ∀ v ∈ check_007f4facfc71_8.verbs, e.measure v check_007f4facfc71_8.subject = .yes) ∧
    review check_007f4facfc71_8 {e with outcome := f} = ((review check_007f4facfc71_8 e).1, f check_007f4facfc71_8.subject) :=
  ⟨recorded_iff check_007f4facfc71_8 e, outcome_independent check_007f4facfc71_8 e f⟩
example : tests check_007f4facfc71_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
