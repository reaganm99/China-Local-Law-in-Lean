import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第六条（节选）　县级以上人民政府设立非公有制经济发展投诉中心，受理非公有制经济组织对行政管理部门及其工作人员违法执法行为的投诉事项。
地方行动与政策成效分开记录
-/
def check_00995239f6f3_6 : Rule :=
  ⟨"县级以上人民政府", ["设立"], "非公有制经济发展投诉中心，受理非公有制经济组织对行政管理部门及其工作人员违法执法行为的投诉事项"⟩
theorem rule_00995239f6f3_6 (e : Evidence) (f : String → Fact) :
    ((review check_00995239f6f3_6 e).1 = .recorded ↔
      check_00995239f6f3_6.verbs ≠ [] ∧ e.scope check_00995239f6f3_6.context = .yes ∧
      e.sameSubject check_00995239f6f3_6.subject = .yes ∧
      ∀ v ∈ check_00995239f6f3_6.verbs, e.measure v check_00995239f6f3_6.subject = .yes) ∧
    review check_00995239f6f3_6 {e with outcome := f} = ((review check_00995239f6f3_6 e).1, f check_00995239f6f3_6.subject) :=
  ⟨recorded_iff check_00995239f6f3_6 e, outcome_independent check_00995239f6f3_6 e f⟩
example : tests check_00995239f6f3_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第十六条（节选）　开展完整社区建设；
地方行动与政策成效分开记录
-/
def check_919a965d6b6f_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "完整社区建设"⟩
theorem rule_919a965d6b6f_16 (e : Evidence) (f : String → Fact) :
    ((review check_919a965d6b6f_16 e).1 = .recorded ↔
      check_919a965d6b6f_16.verbs ≠ [] ∧ e.scope check_919a965d6b6f_16.context = .yes ∧
      e.sameSubject check_919a965d6b6f_16.subject = .yes ∧
      ∀ v ∈ check_919a965d6b6f_16.verbs, e.measure v check_919a965d6b6f_16.subject = .yes) ∧
    review check_919a965d6b6f_16 {e with outcome := f} = ((review check_919a965d6b6f_16 e).1, f check_919a965d6b6f_16.subject) :=
  ⟨recorded_iff check_919a965d6b6f_16 e, outcome_independent check_919a965d6b6f_16 e f⟩
example : tests check_919a965d6b6f_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第十二条（节选）　鼓励国（境）内外组织或者个人，以各种形式在开发区投资兴办企（事）业，进行基础设施建设，开展各种经济技术合作和贸易活动。
地方行动与政策成效分开记录
-/
def check_d8d1d272783e_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "国（境）内外组织或者个人，以各种形式在开发区投资兴办企（事）业，进行基础设施建设，开展各种经济技术合作和贸易活动"⟩
theorem rule_d8d1d272783e_12 (e : Evidence) (f : String → Fact) :
    ((review check_d8d1d272783e_12 e).1 = .recorded ↔
      check_d8d1d272783e_12.verbs ≠ [] ∧ e.scope check_d8d1d272783e_12.context = .yes ∧
      e.sameSubject check_d8d1d272783e_12.subject = .yes ∧
      ∀ v ∈ check_d8d1d272783e_12.verbs, e.measure v check_d8d1d272783e_12.subject = .yes) ∧
    review check_d8d1d272783e_12 {e with outcome := f} = ((review check_d8d1d272783e_12 e).1, f check_d8d1d272783e_12.subject) :=
  ⟨recorded_iff check_d8d1d272783e_12 e, outcome_independent check_d8d1d272783e_12 e f⟩
example : tests check_d8d1d272783e_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
