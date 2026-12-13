import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第三十一条（节选）　鼓励公民、法人和其他组织以设立专项奖励资金或者捐赠财产等形式支持文明行为促进工作。
工作措施与目标分列核对
-/
def check_de46115e1705_31 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织以设立专项奖励资金或者捐赠财产等形式支持文明行为促进工作"⟩
theorem rule_de46115e1705_31 (e : Evidence) (f : String → Fact) :
    ((review check_de46115e1705_31 e).1 = .recorded ↔
      check_de46115e1705_31.verbs ≠ [] ∧ e.scope check_de46115e1705_31.context = .yes ∧
      e.sameSubject check_de46115e1705_31.subject = .yes ∧
      ∀ v ∈ check_de46115e1705_31.verbs, e.measure v check_de46115e1705_31.subject = .yes) ∧
    review check_de46115e1705_31 {e with outcome := f} = ((review check_de46115e1705_31 e).1, f check_de46115e1705_31.subject) :=
  ⟨recorded_iff check_de46115e1705_31 e, outcome_independent check_de46115e1705_31 e f⟩
example : tests check_de46115e1705_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第十四条（节选）　鼓励餐饮服务业经营者使用无烟炉具，倡导无油烟、少油烟的烹制工艺。
工作措施与目标分列核对
-/
def check_de020c3de45f_14 : Rule :=
  ⟨"", ["鼓励"], "餐饮服务业经营者使用无烟炉具，倡导无油烟、少油烟的烹制工艺"⟩
theorem rule_de020c3de45f_14 (e : Evidence) (f : String → Fact) :
    ((review check_de020c3de45f_14 e).1 = .recorded ↔
      check_de020c3de45f_14.verbs ≠ [] ∧ e.scope check_de020c3de45f_14.context = .yes ∧
      e.sameSubject check_de020c3de45f_14.subject = .yes ∧
      ∀ v ∈ check_de020c3de45f_14.verbs, e.measure v check_de020c3de45f_14.subject = .yes) ∧
    review check_de020c3de45f_14 {e with outcome := f} = ((review check_de020c3de45f_14 e).1, f check_de020c3de45f_14.subject) :=
  ⟨recorded_iff check_de020c3de45f_14 e, outcome_independent check_de020c3de45f_14 e f⟩
example : tests check_de020c3de45f_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
