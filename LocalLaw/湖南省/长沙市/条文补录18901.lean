import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第十六条（节选）　鼓励志愿者组织和其他社会团体参加院前医疗急救基本技能培训，参与院前医疗急救相关活动。
专门事项的工作原则与地方行动
-/
def check_83b81b3316f7_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "志愿者组织和其他社会团体参加院前医疗急救基本技能培训，参与院前医疗急救相关活动"⟩
theorem rule_83b81b3316f7_16 (e : Evidence) (f : String → Fact) :
    ((review check_83b81b3316f7_16 e).1 = .recorded ↔
      check_83b81b3316f7_16.verbs ≠ [] ∧ e.scope check_83b81b3316f7_16.context = .yes ∧
      e.sameSubject check_83b81b3316f7_16.subject = .yes ∧
      ∀ v ∈ check_83b81b3316f7_16.verbs, e.measure v check_83b81b3316f7_16.subject = .yes) ∧
    review check_83b81b3316f7_16 {e with outcome := f} = ((review check_83b81b3316f7_16 e).1, f check_83b81b3316f7_16.subject) :=
  ⟨recorded_iff check_83b81b3316f7_16 e, outcome_independent check_83b81b3316f7_16 e f⟩
example : tests check_83b81b3316f7_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
