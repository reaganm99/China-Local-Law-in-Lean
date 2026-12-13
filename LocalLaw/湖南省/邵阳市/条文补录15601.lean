import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第十五条（节选）　推行集约化、规模化养殖。
地方行动与政策成效分开记录
-/
def check_c0b764f00d2f_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "集约化、规模化养殖"⟩
theorem rule_c0b764f00d2f_15 (e : Evidence) (f : String → Fact) :
    ((review check_c0b764f00d2f_15 e).1 = .recorded ↔
      check_c0b764f00d2f_15.verbs ≠ [] ∧ e.scope check_c0b764f00d2f_15.context = .yes ∧
      e.sameSubject check_c0b764f00d2f_15.subject = .yes ∧
      ∀ v ∈ check_c0b764f00d2f_15.verbs, e.measure v check_c0b764f00d2f_15.subject = .yes) ∧
    review check_c0b764f00d2f_15 {e with outcome := f} = ((review check_c0b764f00d2f_15 e).1, f check_c0b764f00d2f_15.subject) :=
  ⟨recorded_iff check_c0b764f00d2f_15 e, outcome_independent check_c0b764f00d2f_15 e f⟩
example : tests check_c0b764f00d2f_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第二十六条（节选）　鼓励村民选择经依法培训合格的农村建筑工匠或者有资质的建筑施工企业建房；
地方行动与政策成效分开记录
-/
def check_d61771679628_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "村民选择经依法培训合格的农村建筑工匠或者有资质的建筑施工企业建房"⟩
theorem rule_d61771679628_26 (e : Evidence) (f : String → Fact) :
    ((review check_d61771679628_26 e).1 = .recorded ↔
      check_d61771679628_26.verbs ≠ [] ∧ e.scope check_d61771679628_26.context = .yes ∧
      e.sameSubject check_d61771679628_26.subject = .yes ∧
      ∀ v ∈ check_d61771679628_26.verbs, e.measure v check_d61771679628_26.subject = .yes) ∧
    review check_d61771679628_26 {e with outcome := f} = ((review check_d61771679628_26 e).1, f check_d61771679628_26.subject) :=
  ⟨recorded_iff check_d61771679628_26 e, outcome_independent check_d61771679628_26 e f⟩
example : tests check_d61771679628_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第三十六条（节选）　鼓励公民绿色消费，践行文明、低碳、节俭的生活方式，减少生活垃圾的产生，分类投放生活垃圾，减少使用易污染不易降解的塑料制品，自觉履行生态环境保护义务。
地方行动与政策成效分开记录
-/
def check_35b2af2797c6_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公民绿色消费，践行文明、低碳、节俭的生活方式，减少生活垃圾的产生，分类投放生活垃圾，减少使用易污染不易降解的塑料制品，自觉履行生态环境保护义务"⟩
theorem rule_35b2af2797c6_36 (e : Evidence) (f : String → Fact) :
    ((review check_35b2af2797c6_36 e).1 = .recorded ↔
      check_35b2af2797c6_36.verbs ≠ [] ∧ e.scope check_35b2af2797c6_36.context = .yes ∧
      e.sameSubject check_35b2af2797c6_36.subject = .yes ∧
      ∀ v ∈ check_35b2af2797c6_36.verbs, e.measure v check_35b2af2797c6_36.subject = .yes) ∧
    review check_35b2af2797c6_36 {e with outcome := f} = ((review check_35b2af2797c6_36 e).1, f check_35b2af2797c6_36.subject) :=
  ⟨recorded_iff check_35b2af2797c6_36 e, outcome_independent check_35b2af2797c6_36 e f⟩
example : tests check_35b2af2797c6_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
