import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第五条（节选）　市、区（县）人民政府加强对本行政区域内戈壁生态环境保护工作的领导，将戈壁生态环境保护纳入本级国民经济和社会发展规划，建立戈壁生态环境保护目标责任制和考核评价制度，对戈壁生态环境保护、建设和利用情况进行考核。
工作措施与目标分列核对
-/
def check_5fe796f193c5_5 : Rule :=
  ⟨"市、区（县）人民政府", ["加强"], "对本行政区域内戈壁生态环境保护工作的领导，将戈壁生态环境保护纳入本级国民经济和社会发展规划，建立戈壁生态环境保护目标责任制和考核评价制度，对戈壁生态环境保护、建设和利用情况进行考核"⟩
theorem rule_5fe796f193c5_5 (e : Evidence) (f : String → Fact) :
    ((review check_5fe796f193c5_5 e).1 = .recorded ↔
      check_5fe796f193c5_5.verbs ≠ [] ∧ e.scope check_5fe796f193c5_5.context = .yes ∧
      e.sameSubject check_5fe796f193c5_5.subject = .yes ∧
      ∀ v ∈ check_5fe796f193c5_5.verbs, e.measure v check_5fe796f193c5_5.subject = .yes) ∧
    review check_5fe796f193c5_5 {e with outcome := f} = ((review check_5fe796f193c5_5 e).1, f check_5fe796f193c5_5.subject) :=
  ⟨recorded_iff check_5fe796f193c5_5 e, outcome_independent check_5fe796f193c5_5 e f⟩
example : tests check_5fe796f193c5_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第七条（节选）　市、区（县）人民政府及有关部门鼓励和支持戈壁生态环境保护的科学研究和应用推广，促进科技成果应用。
两项措施逐项核对
-/
def check_5fe796f193c5_7 : Rule :=
  ⟨"市、区（县）人民政府及有关部门", ["鼓励", "支持"], "戈壁生态环境保护的科学研究和应用推广，促进科技成果应用"⟩
theorem rule_5fe796f193c5_7 (e : Evidence) (f : String → Fact) :
    ((review check_5fe796f193c5_7 e).1 = .recorded ↔
      check_5fe796f193c5_7.verbs ≠ [] ∧ e.scope check_5fe796f193c5_7.context = .yes ∧
      e.sameSubject check_5fe796f193c5_7.subject = .yes ∧
      ∀ v ∈ check_5fe796f193c5_7.verbs, e.measure v check_5fe796f193c5_7.subject = .yes) ∧
    review check_5fe796f193c5_7 {e with outcome := f} = ((review check_5fe796f193c5_7 e).1, f check_5fe796f193c5_7.subject) :=
  ⟨recorded_iff check_5fe796f193c5_7 e, outcome_independent check_5fe796f193c5_7 e f⟩
example : tests check_5fe796f193c5_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
