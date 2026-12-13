import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第六条（节选）　鼓励公民、法人和其他社会组织依法设立文物保护基金，或者通过捐赠、举办公益性活动等方式参与文物保护。
工作措施与目标分列核对
-/
def check_fa2ed1f8c149_6 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他社会组织依法设立文物保护基金，或者通过捐赠、举办公益性活动等方式参与文物保护"⟩
theorem rule_fa2ed1f8c149_6 (e : Evidence) (f : String → Fact) :
    ((review check_fa2ed1f8c149_6 e).1 = .recorded ↔
      check_fa2ed1f8c149_6.verbs ≠ [] ∧ e.scope check_fa2ed1f8c149_6.context = .yes ∧
      e.sameSubject check_fa2ed1f8c149_6.subject = .yes ∧
      ∀ v ∈ check_fa2ed1f8c149_6.verbs, e.measure v check_fa2ed1f8c149_6.subject = .yes) ∧
    review check_fa2ed1f8c149_6 {e with outcome := f} = ((review check_fa2ed1f8c149_6 e).1, f check_fa2ed1f8c149_6.subject) :=
  ⟨recorded_iff check_fa2ed1f8c149_6 e, outcome_independent check_fa2ed1f8c149_6 e f⟩
example : tests check_fa2ed1f8c149_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
