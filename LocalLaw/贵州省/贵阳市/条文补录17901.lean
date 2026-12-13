import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第三十四条（节选）　对责任单位以及第一责任人的绩效考核，实行生态文明建设主要指标完成情况一票否决和第一责任人离任报告制度。
制度和政策行动的记录与成效分核
-/
def check_870b444ca203_34 : Rule :=
  ⟨"对责任单位以及第一责任人的绩效考核，", ["实行"], "生态文明建设主要指标完成情况一票否决和第一责任人离任报告制度"⟩
theorem rule_870b444ca203_34 (e : Evidence) (f : String → Fact) :
    ((review check_870b444ca203_34 e).1 = .recorded ↔
      check_870b444ca203_34.verbs ≠ [] ∧ e.scope check_870b444ca203_34.context = .yes ∧
      e.sameSubject check_870b444ca203_34.subject = .yes ∧
      ∀ v ∈ check_870b444ca203_34.verbs, e.measure v check_870b444ca203_34.subject = .yes) ∧
    review check_870b444ca203_34 {e with outcome := f} = ((review check_870b444ca203_34 e).1, f check_870b444ca203_34.subject) :=
  ⟨recorded_iff check_870b444ca203_34 e, outcome_independent check_870b444ca203_34 e f⟩
example : tests check_870b444ca203_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第十二条（节选）　综保区实行财政单列，收支纳入市级预算实施管理和监督。
制度和政策行动的记录与成效分核
-/
def check_61a23c41406f_12 : Rule :=
  ⟨"综保区", ["实行"], "财政单列，收支纳入市级预算实施管理和监督"⟩
theorem rule_61a23c41406f_12 (e : Evidence) (f : String → Fact) :
    ((review check_61a23c41406f_12 e).1 = .recorded ↔
      check_61a23c41406f_12.verbs ≠ [] ∧ e.scope check_61a23c41406f_12.context = .yes ∧
      e.sameSubject check_61a23c41406f_12.subject = .yes ∧
      ∀ v ∈ check_61a23c41406f_12.verbs, e.measure v check_61a23c41406f_12.subject = .yes) ∧
    review check_61a23c41406f_12 {e with outcome := f} = ((review check_61a23c41406f_12 e).1, f check_61a23c41406f_12.subject) :=
  ⟨recorded_iff check_61a23c41406f_12 e, outcome_independent check_61a23c41406f_12 e f⟩
example : tests check_61a23c41406f_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
