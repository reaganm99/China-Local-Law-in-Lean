import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第五条（节选）　建立健全居民区党组织领导下的居（村）民委员会、业主委员会、物业服务企业、业主等共同参与的小区治理架构，推动物业管理创新。
地方行动与政策成效分开记录
-/
def check_1e496df3e292_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "居民区党组织领导下的居（村）民委员会、业主委员会、物业服务企业、业主等共同参与的小区治理架构，推动物业管理创新"⟩
theorem rule_1e496df3e292_5 (e : Evidence) (f : String → Fact) :
    ((review check_1e496df3e292_5 e).1 = .recorded ↔
      check_1e496df3e292_5.verbs ≠ [] ∧ e.scope check_1e496df3e292_5.context = .yes ∧
      e.sameSubject check_1e496df3e292_5.subject = .yes ∧
      ∀ v ∈ check_1e496df3e292_5.verbs, e.measure v check_1e496df3e292_5.subject = .yes) ∧
    review check_1e496df3e292_5 {e with outcome := f} = ((review check_1e496df3e292_5 e).1, f check_1e496df3e292_5.subject) :=
  ⟨recorded_iff check_1e496df3e292_5 e, outcome_independent check_1e496df3e292_5 e f⟩
example : tests check_1e496df3e292_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第六条（节选）　建立健全物业管理纠纷人民调解机制，加强人民调解与行政调处、仲裁、司法裁判的有效衔接，妥善解决物业管理产生的矛盾纠纷。
地方行动与政策成效分开记录
-/
def check_1e496df3e292_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "物业管理纠纷人民调解机制，加强人民调解与行政调处、仲裁、司法裁判的有效衔接，妥善解决物业管理产生的矛盾纠纷"⟩
theorem rule_1e496df3e292_6 (e : Evidence) (f : String → Fact) :
    ((review check_1e496df3e292_6 e).1 = .recorded ↔
      check_1e496df3e292_6.verbs ≠ [] ∧ e.scope check_1e496df3e292_6.context = .yes ∧
      e.sameSubject check_1e496df3e292_6.subject = .yes ∧
      ∀ v ∈ check_1e496df3e292_6.verbs, e.measure v check_1e496df3e292_6.subject = .yes) ∧
    review check_1e496df3e292_6 {e with outcome := f} = ((review check_1e496df3e292_6 e).1, f check_1e496df3e292_6.subject) :=
  ⟨recorded_iff check_1e496df3e292_6 e, outcome_independent check_1e496df3e292_6 e f⟩
example : tests check_1e496df3e292_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
