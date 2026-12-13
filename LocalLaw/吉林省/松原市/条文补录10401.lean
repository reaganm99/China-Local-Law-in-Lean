import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文节选
第六条（节选）　本市推广绿色策划、绿色设计、绿色施工，鼓励发展新型建造方式，推行装配式建筑，促进建筑垃圾源头减量。
工作措施与目标分列核对
-/
def check_3ab3ac688d78_6 : Rule :=
  ⟨"本市", ["推广"], "绿色策划、绿色设计、绿色施工，鼓励发展新型建造方式，推行装配式建筑，促进建筑垃圾源头减量"⟩
theorem rule_3ab3ac688d78_6 (e : Evidence) (f : String → Fact) :
    ((review check_3ab3ac688d78_6 e).1 = .recorded ↔
      check_3ab3ac688d78_6.verbs ≠ [] ∧ e.scope check_3ab3ac688d78_6.context = .yes ∧
      e.sameSubject check_3ab3ac688d78_6.subject = .yes ∧
      ∀ v ∈ check_3ab3ac688d78_6.verbs, e.measure v check_3ab3ac688d78_6.subject = .yes) ∧
    review check_3ab3ac688d78_6 {e with outcome := f} = ((review check_3ab3ac688d78_6 e).1, f check_3ab3ac688d78_6.subject) :=
  ⟨recorded_iff check_3ab3ac688d78_6 e, outcome_independent check_3ab3ac688d78_6 e f⟩
example : tests check_3ab3ac688d78_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文节选
第十一条（节选）　本市实行装修垃圾管理责任人制度。
工作措施与目标分列核对
-/
def check_3ab3ac688d78_11 : Rule :=
  ⟨"本市", ["实行"], "装修垃圾管理责任人制度"⟩
theorem rule_3ab3ac688d78_11 (e : Evidence) (f : String → Fact) :
    ((review check_3ab3ac688d78_11 e).1 = .recorded ↔
      check_3ab3ac688d78_11.verbs ≠ [] ∧ e.scope check_3ab3ac688d78_11.context = .yes ∧
      e.sameSubject check_3ab3ac688d78_11.subject = .yes ∧
      ∀ v ∈ check_3ab3ac688d78_11.verbs, e.measure v check_3ab3ac688d78_11.subject = .yes) ∧
    review check_3ab3ac688d78_11 {e with outcome := f} = ((review check_3ab3ac688d78_11 e).1, f check_3ab3ac688d78_11.subject) :=
  ⟨recorded_iff check_3ab3ac688d78_11 e, outcome_independent check_3ab3ac688d78_11 e f⟩
example : tests check_3ab3ac688d78_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第三条（节选）　市、县（市、区）人民政府统一组织领导本行政区域内的爱国卫生工作，把爱国卫生工作纳入国民经济和社会发展总体规划，并将爱国卫生工作经费列入本级财政预算。
工作措施与目标分列核对
-/
def check_a3af22f897c6_3 : Rule :=
  ⟨"市、县（市、区）人民政府统一", ["组织"], "领导本行政区域内的爱国卫生工作，把爱国卫生工作纳入国民经济和社会发展总体规划，并将爱国卫生工作经费列入本级财政预算"⟩
theorem rule_a3af22f897c6_3 (e : Evidence) (f : String → Fact) :
    ((review check_a3af22f897c6_3 e).1 = .recorded ↔
      check_a3af22f897c6_3.verbs ≠ [] ∧ e.scope check_a3af22f897c6_3.context = .yes ∧
      e.sameSubject check_a3af22f897c6_3.subject = .yes ∧
      ∀ v ∈ check_a3af22f897c6_3.verbs, e.measure v check_a3af22f897c6_3.subject = .yes) ∧
    review check_a3af22f897c6_3 {e with outcome := f} = ((review check_a3af22f897c6_3 e).1, f check_a3af22f897c6_3.subject) :=
  ⟨recorded_iff check_a3af22f897c6_3 e, outcome_independent check_a3af22f897c6_3 e f⟩
example : tests check_a3af22f897c6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第十六条（节选）　本市实行生活垃圾分类投放管理责任人制度。
工作措施与目标分列核对
-/
def check_ce6447a3e0bb_16 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人制度"⟩
theorem rule_ce6447a3e0bb_16 (e : Evidence) (f : String → Fact) :
    ((review check_ce6447a3e0bb_16 e).1 = .recorded ↔
      check_ce6447a3e0bb_16.verbs ≠ [] ∧ e.scope check_ce6447a3e0bb_16.context = .yes ∧
      e.sameSubject check_ce6447a3e0bb_16.subject = .yes ∧
      ∀ v ∈ check_ce6447a3e0bb_16.verbs, e.measure v check_ce6447a3e0bb_16.subject = .yes) ∧
    review check_ce6447a3e0bb_16 {e with outcome := f} = ((review check_ce6447a3e0bb_16 e).1, f check_ce6447a3e0bb_16.subject) :=
  ⟨recorded_iff check_ce6447a3e0bb_16 e, outcome_independent check_ce6447a3e0bb_16 e f⟩
example : tests check_ce6447a3e0bb_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
