import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第四十五条（节选）　加强低碳高端人才引进工作，为人才入户、医疗、保险、出入境、住房、配偶就业、子女入学等提供便利，对开展科学研究、学术交流以及技能培训等进行资助，对关键紧缺人才制定特殊优惠政策。
地方行动与政策成效分开记录
-/
def check_ee196aaff2f9_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "低碳高端人才引进工作，为人才入户、医疗、保险、出入境、住房、配偶就业、子女入学等提供便利，对开展科学研究、学术交流以及技能培训等进行资助，对关键紧缺人才制定特殊优惠政策"⟩
theorem rule_ee196aaff2f9_45 (e : Evidence) (f : String → Fact) :
    ((review check_ee196aaff2f9_45 e).1 = .recorded ↔
      check_ee196aaff2f9_45.verbs ≠ [] ∧ e.scope check_ee196aaff2f9_45.context = .yes ∧
      e.sameSubject check_ee196aaff2f9_45.subject = .yes ∧
      ∀ v ∈ check_ee196aaff2f9_45.verbs, e.measure v check_ee196aaff2f9_45.subject = .yes) ∧
    review check_ee196aaff2f9_45 {e with outcome := f} = ((review check_ee196aaff2f9_45 e).1, f check_ee196aaff2f9_45.subject) :=
  ⟨recorded_iff check_ee196aaff2f9_45 e, outcome_independent check_ee196aaff2f9_45 e f⟩
example : tests check_ee196aaff2f9_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第三十二条（节选）　提倡社会医疗机构对优抚对象减免挂号费、注射费、换药费。
地方行动与政策成效分开记录
-/
def check_608bec242744_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["提倡"], "社会医疗机构对优抚对象减免挂号费、注射费、换药费"⟩
theorem rule_608bec242744_32 (e : Evidence) (f : String → Fact) :
    ((review check_608bec242744_32 e).1 = .recorded ↔
      check_608bec242744_32.verbs ≠ [] ∧ e.scope check_608bec242744_32.context = .yes ∧
      e.sameSubject check_608bec242744_32.subject = .yes ∧
      ∀ v ∈ check_608bec242744_32.verbs, e.measure v check_608bec242744_32.subject = .yes) ∧
    review check_608bec242744_32 {e with outcome := f} = ((review check_608bec242744_32 e).1, f check_608bec242744_32.subject) :=
  ⟨recorded_iff check_608bec242744_32 e, outcome_independent check_608bec242744_32 e f⟩
example : tests check_608bec242744_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
