import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第三十二条（节选）　本市在重点项目攻关中推广竞争性人才使用机制，鼓励具备技术攻关能力的创新人才和科研团队揭榜挂帅。
鼓励和支持措施的记录
-/
def check_cfb2d66d102a_32 : Rule :=
  ⟨"本市在重点项目攻关中推广竞争性人才使用机制，", ["鼓励"], "具备技术攻关能力的创新人才和科研团队揭榜挂帅"⟩
theorem rule_cfb2d66d102a_32 (e : Evidence) (f : String → Fact) :
    ((review check_cfb2d66d102a_32 e).1 = .recorded ↔
      check_cfb2d66d102a_32.verbs ≠ [] ∧ e.scope check_cfb2d66d102a_32.context = .yes ∧
      e.sameSubject check_cfb2d66d102a_32.subject = .yes ∧
      ∀ v ∈ check_cfb2d66d102a_32.verbs, e.measure v check_cfb2d66d102a_32.subject = .yes) ∧
    review check_cfb2d66d102a_32 {e with outcome := f} = ((review check_cfb2d66d102a_32 e).1, f check_cfb2d66d102a_32.subject) :=
  ⟨recorded_iff check_cfb2d66d102a_32 e, outcome_independent check_cfb2d66d102a_32 e f⟩
example : tests check_cfb2d66d102a_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
