import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第八条（节选）　鼓励有关行业协会、动物保护组织等社会组织依法参与养犬管理活动，制定行业规范，倡导依法文明养犬，协助有关部门做好养犬管理、宣传教育工作。
地方行动与政策成效分开记录
-/
def check_703164445cdc_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "有关行业协会、动物保护组织等社会组织依法参与养犬管理活动，制定行业规范，倡导依法文明养犬，协助有关部门做好养犬管理、宣传教育工作"⟩
theorem rule_703164445cdc_8 (e : Evidence) (f : String → Fact) :
    ((review check_703164445cdc_8 e).1 = .recorded ↔
      check_703164445cdc_8.verbs ≠ [] ∧ e.scope check_703164445cdc_8.context = .yes ∧
      e.sameSubject check_703164445cdc_8.subject = .yes ∧
      ∀ v ∈ check_703164445cdc_8.verbs, e.measure v check_703164445cdc_8.subject = .yes) ∧
    review check_703164445cdc_8 {e with outcome := f} = ((review check_703164445cdc_8 e).1, f check_703164445cdc_8.subject) :=
  ⟨recorded_iff check_703164445cdc_8 e, outcome_independent check_703164445cdc_8 e f⟩
example : tests check_703164445cdc_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
