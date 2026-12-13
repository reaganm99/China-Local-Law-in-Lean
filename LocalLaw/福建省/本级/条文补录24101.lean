import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第十条（节选）　县、乡两级人民政府应发展和完善农村合作医疗制度。
同一对象的两项工作措施分别核实
-/
def check_476a402fd75c_10 : Rule :=
  ⟨"县、乡两级人民政府应", ["发展", "完善"], "农村合作医疗制度"⟩
theorem rule_476a402fd75c_10 (e : Evidence) (f : String → Fact) :
    ((review check_476a402fd75c_10 e).1 = .recorded ↔
      check_476a402fd75c_10.verbs ≠ [] ∧ e.scope check_476a402fd75c_10.context = .yes ∧
      e.sameSubject check_476a402fd75c_10.subject = .yes ∧
      ∀ v ∈ check_476a402fd75c_10.verbs, e.measure v check_476a402fd75c_10.subject = .yes) ∧
    review check_476a402fd75c_10 {e with outcome := f} = ((review check_476a402fd75c_10 e).1, f check_476a402fd75c_10.subject) :=
  ⟨recorded_iff check_476a402fd75c_10 e, outcome_independent check_476a402fd75c_10 e f⟩
example : tests check_476a402fd75c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第七条（节选）　各级村镇建设行政主管部门要建立健全村镇建设档案制度。
地方措施的行为与目标分别核实
-/
def check_75a7ddc08d4e_7 : Rule :=
  ⟨"各级村镇建设行政主管部门要", ["建立健全"], "村镇建设档案制度"⟩
theorem rule_75a7ddc08d4e_7 (e : Evidence) (f : String → Fact) :
    ((review check_75a7ddc08d4e_7 e).1 = .recorded ↔
      check_75a7ddc08d4e_7.verbs ≠ [] ∧ e.scope check_75a7ddc08d4e_7.context = .yes ∧
      e.sameSubject check_75a7ddc08d4e_7.subject = .yes ∧
      ∀ v ∈ check_75a7ddc08d4e_7.verbs, e.measure v check_75a7ddc08d4e_7.subject = .yes) ∧
    review check_75a7ddc08d4e_7 {e with outcome := f} = ((review check_75a7ddc08d4e_7 e).1, f check_75a7ddc08d4e_7.subject) :=
  ⟨recorded_iff check_75a7ddc08d4e_7 e, outcome_independent check_75a7ddc08d4e_7 e f⟩
example : tests check_75a7ddc08d4e_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第七条（节选）　鼓励和支持开展防护林科学研究，推广应用先进技术，引进优良树种，不断提高科技兴林的水平。
同一对象的两项工作措施分别核实
-/
def check_dadd7591e1dd_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "开展防护林科学研究，推广应用先进技术，引进优良树种，不断提高科技兴林的水平"⟩
theorem rule_dadd7591e1dd_7 (e : Evidence) (f : String → Fact) :
    ((review check_dadd7591e1dd_7 e).1 = .recorded ↔
      check_dadd7591e1dd_7.verbs ≠ [] ∧ e.scope check_dadd7591e1dd_7.context = .yes ∧
      e.sameSubject check_dadd7591e1dd_7.subject = .yes ∧
      ∀ v ∈ check_dadd7591e1dd_7.verbs, e.measure v check_dadd7591e1dd_7.subject = .yes) ∧
    review check_dadd7591e1dd_7 {e with outcome := f} = ((review check_dadd7591e1dd_7 e).1, f check_dadd7591e1dd_7.subject) :=
  ⟨recorded_iff check_dadd7591e1dd_7 e, outcome_independent check_dadd7591e1dd_7 e f⟩
example : tests check_dadd7591e1dd_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
