import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第三条（节选）　引导市民积极参加义务植树，建设绿色空间，全市动员、全民动手，人人参与，提高义务植树尽责率，加强养护管理，确保义务植树绿化成效。
地方行动与政策成效分开记录
-/
def check_57a001b8b52d_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["引导"], "市民积极参加义务植树，建设绿色空间，全市动员、全民动手，人人参与，提高义务植树尽责率，加强养护管理，确保义务植树绿化成效"⟩
theorem rule_57a001b8b52d_3 (e : Evidence) (f : String → Fact) :
    ((review check_57a001b8b52d_3 e).1 = .recorded ↔
      check_57a001b8b52d_3.verbs ≠ [] ∧ e.scope check_57a001b8b52d_3.context = .yes ∧
      e.sameSubject check_57a001b8b52d_3.subject = .yes ∧
      ∀ v ∈ check_57a001b8b52d_3.verbs, e.measure v check_57a001b8b52d_3.subject = .yes) ∧
    review check_57a001b8b52d_3 {e with outcome := f} = ((review check_57a001b8b52d_3 e).1, f check_57a001b8b52d_3.subject) :=
  ⟨recorded_iff check_57a001b8b52d_3 e, outcome_independent check_57a001b8b52d_3 e f⟩
example : tests check_57a001b8b52d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第三条（节选）　建立健全社区（村）党组织领导下居（村）民委员会、业主委员会或者物业管理委员会、业主、物业服务人等共同参与的治理架构。
地方行动与政策成效分开记录
-/
def check_0e50ab69a8e7_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "社区（村）党组织领导下居（村）民委员会、业主委员会或者物业管理委员会、业主、物业服务人等共同参与的治理架构"⟩
theorem rule_0e50ab69a8e7_3 (e : Evidence) (f : String → Fact) :
    ((review check_0e50ab69a8e7_3 e).1 = .recorded ↔
      check_0e50ab69a8e7_3.verbs ≠ [] ∧ e.scope check_0e50ab69a8e7_3.context = .yes ∧
      e.sameSubject check_0e50ab69a8e7_3.subject = .yes ∧
      ∀ v ∈ check_0e50ab69a8e7_3.verbs, e.measure v check_0e50ab69a8e7_3.subject = .yes) ∧
    review check_0e50ab69a8e7_3 {e with outcome := f} = ((review check_0e50ab69a8e7_3 e).1, f check_0e50ab69a8e7_3.subject) :=
  ⟨recorded_iff check_0e50ab69a8e7_3 e, outcome_independent check_0e50ab69a8e7_3 e f⟩
example : tests check_0e50ab69a8e7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第二十五条（节选）　推行净菜上市、洁净农副产品进城，鼓励果蔬批发市场、集贸市场果皮菜叶集中回收利用处置；
地方行动与政策成效分开记录
-/
def check_31c67b253720_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "净菜上市、洁净农副产品进城，鼓励果蔬批发市场、集贸市场果皮菜叶集中回收利用处置"⟩
theorem rule_31c67b253720_25 (e : Evidence) (f : String → Fact) :
    ((review check_31c67b253720_25 e).1 = .recorded ↔
      check_31c67b253720_25.verbs ≠ [] ∧ e.scope check_31c67b253720_25.context = .yes ∧
      e.sameSubject check_31c67b253720_25.subject = .yes ∧
      ∀ v ∈ check_31c67b253720_25.verbs, e.measure v check_31c67b253720_25.subject = .yes) ∧
    review check_31c67b253720_25 {e with outcome := f} = ((review check_31c67b253720_25 e).1, f check_31c67b253720_25.subject) :=
  ⟨recorded_iff check_31c67b253720_25 e, outcome_independent check_31c67b253720_25 e f⟩
example : tests check_31c67b253720_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第二十九条（节选）　推行生活垃圾分类投放智能回收、监测评价等方式，提高生活垃圾分类投放的准确率。
地方行动与政策成效分开记录
-/
def check_31c67b253720_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "生活垃圾分类投放智能回收、监测评价等方式，提高生活垃圾分类投放的准确率"⟩
theorem rule_31c67b253720_29 (e : Evidence) (f : String → Fact) :
    ((review check_31c67b253720_29 e).1 = .recorded ↔
      check_31c67b253720_29.verbs ≠ [] ∧ e.scope check_31c67b253720_29.context = .yes ∧
      e.sameSubject check_31c67b253720_29.subject = .yes ∧
      ∀ v ∈ check_31c67b253720_29.verbs, e.measure v check_31c67b253720_29.subject = .yes) ∧
    review check_31c67b253720_29 {e with outcome := f} = ((review check_31c67b253720_29 e).1, f check_31c67b253720_29.subject) :=
  ⟨recorded_iff check_31c67b253720_29 e, outcome_independent check_31c67b253720_29 e f⟩
example : tests check_31c67b253720_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
