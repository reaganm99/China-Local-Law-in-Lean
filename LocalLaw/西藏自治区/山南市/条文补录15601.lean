import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第四条（节选）　建立流域统一管理与区域分级管理相结合的河长制湖长制组织体系。
地方行动与政策成效分开记录
-/
def check_cff69a0b8181_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "流域统一管理与区域分级管理相结合的河长制湖长制组织体系"⟩
theorem rule_cff69a0b8181_4 (e : Evidence) (f : String → Fact) :
    ((review check_cff69a0b8181_4 e).1 = .recorded ↔
      check_cff69a0b8181_4.verbs ≠ [] ∧ e.scope check_cff69a0b8181_4.context = .yes ∧
      e.sameSubject check_cff69a0b8181_4.subject = .yes ∧
      ∀ v ∈ check_cff69a0b8181_4.verbs, e.measure v check_cff69a0b8181_4.subject = .yes) ∧
    review check_cff69a0b8181_4 {e with outcome := f} = ((review check_cff69a0b8181_4 e).1, f check_cff69a0b8181_4.subject) :=
  ⟨recorded_iff check_cff69a0b8181_4 e, outcome_independent check_cff69a0b8181_4 e f⟩
example : tests check_cff69a0b8181_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第四十条（节选）　倡导公民绿色消费，践行文明、绿色低碳、节俭的生产方式和生活方式，减少使用易污染不易降解的塑料制品，减少生活垃圾的产生，分类投放生活垃圾，自觉履行生态保护义务。
地方行动与政策成效分开记录
-/
def check_c45053ce1cc2_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["倡导"], "公民绿色消费，践行文明、绿色低碳、节俭的生产方式和生活方式，减少使用易污染不易降解的塑料制品，减少生活垃圾的产生，分类投放生活垃圾，自觉履行生态保护义务"⟩
theorem rule_c45053ce1cc2_40 (e : Evidence) (f : String → Fact) :
    ((review check_c45053ce1cc2_40 e).1 = .recorded ↔
      check_c45053ce1cc2_40.verbs ≠ [] ∧ e.scope check_c45053ce1cc2_40.context = .yes ∧
      e.sameSubject check_c45053ce1cc2_40.subject = .yes ∧
      ∀ v ∈ check_c45053ce1cc2_40.verbs, e.measure v check_c45053ce1cc2_40.subject = .yes) ∧
    review check_c45053ce1cc2_40 {e with outcome := f} = ((review check_c45053ce1cc2_40 e).1, f check_c45053ce1cc2_40.subject) :=
  ⟨recorded_iff check_c45053ce1cc2_40 e, outcome_independent check_c45053ce1cc2_40 e f⟩
example : tests check_c45053ce1cc2_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
