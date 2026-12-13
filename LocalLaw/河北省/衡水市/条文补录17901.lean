import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第四条（节选）　养犬管理实行政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_12861f829f4b_4 : Rule :=
  ⟨"养犬管理", ["实行"], "政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_12861f829f4b_4 (e : Evidence) (f : String → Fact) :
    ((review check_12861f829f4b_4 e).1 = .recorded ↔
      check_12861f829f4b_4.verbs ≠ [] ∧ e.scope check_12861f829f4b_4.context = .yes ∧
      e.sameSubject check_12861f829f4b_4.subject = .yes ∧
      ∀ v ∈ check_12861f829f4b_4.verbs, e.measure v check_12861f829f4b_4.subject = .yes) ∧
    review check_12861f829f4b_4 {e with outcome := f} = ((review check_12861f829f4b_4 e).1, f check_12861f829f4b_4.subject) :=
  ⟨recorded_iff check_12861f829f4b_4 e, outcome_independent check_12861f829f4b_4 e f⟩
example : tests check_12861f829f4b_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第四条（节选）　普及生态环境教育是全社会的共同责任。
制度和政策行动的记录与成效分核
-/
def check_64c2593cbcf4_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["普及"], "生态环境教育是全社会的共同责任"⟩
theorem rule_64c2593cbcf4_4 (e : Evidence) (f : String → Fact) :
    ((review check_64c2593cbcf4_4 e).1 = .recorded ↔
      check_64c2593cbcf4_4.verbs ≠ [] ∧ e.scope check_64c2593cbcf4_4.context = .yes ∧
      e.sameSubject check_64c2593cbcf4_4.subject = .yes ∧
      ∀ v ∈ check_64c2593cbcf4_4.verbs, e.measure v check_64c2593cbcf4_4.subject = .yes) ∧
    review check_64c2593cbcf4_4 {e with outcome := f} = ((review check_64c2593cbcf4_4 e).1, f check_64c2593cbcf4_4.subject) :=
  ⟨recorded_iff check_64c2593cbcf4_4 e, outcome_independent check_64c2593cbcf4_4 e f⟩
example : tests check_64c2593cbcf4_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
