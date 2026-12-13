import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第十七条（节选）　城市更新项目实施主体负责开展项目范围内现状评估、房屋建筑性能评估、消防安全评估等工作，与相关物业权利人进行充分协商，并征询利害关系人的意见，编制城市更新项目实施方案。
专门事项的工作原则与地方行动
-/
def check_cf8fad24ff9a_17 : Rule :=
  ⟨"城市更新项目实施主体", ["负责"], "开展项目范围内现状评估、房屋建筑性能评估、消防安全评估等工作，与相关物业权利人进行充分协商，并征询利害关系人的意见，编制城市更新项目实施方案"⟩
theorem rule_cf8fad24ff9a_17 (e : Evidence) (f : String → Fact) :
    ((review check_cf8fad24ff9a_17 e).1 = .recorded ↔
      check_cf8fad24ff9a_17.verbs ≠ [] ∧ e.scope check_cf8fad24ff9a_17.context = .yes ∧
      e.sameSubject check_cf8fad24ff9a_17.subject = .yes ∧
      ∀ v ∈ check_cf8fad24ff9a_17.verbs, e.measure v check_cf8fad24ff9a_17.subject = .yes) ∧
    review check_cf8fad24ff9a_17 {e with outcome := f} = ((review check_cf8fad24ff9a_17 e).1, f check_cf8fad24ff9a_17.subject) :=
  ⟨recorded_iff check_cf8fad24ff9a_17 e, outcome_independent check_cf8fad24ff9a_17 e f⟩
example : tests check_cf8fad24ff9a_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
