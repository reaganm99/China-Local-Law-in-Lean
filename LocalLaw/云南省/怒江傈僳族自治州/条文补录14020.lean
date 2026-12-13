import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第三十五条（节选）　鼓励公民、法人和其他组织通过捐赠非物质文化遗产相关资料、实物和保护资金等方式，支持非物质文化遗产保护工作。
工作措施与目标分列核对
-/
def check_008e04bcb31b_35 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织通过捐赠非物质文化遗产相关资料、实物和保护资金等方式，支持非物质文化遗产保护工作"⟩
theorem rule_008e04bcb31b_35 (e : Evidence) (f : String → Fact) :
    ((review check_008e04bcb31b_35 e).1 = .recorded ↔
      check_008e04bcb31b_35.verbs ≠ [] ∧ e.scope check_008e04bcb31b_35.context = .yes ∧
      e.sameSubject check_008e04bcb31b_35.subject = .yes ∧
      ∀ v ∈ check_008e04bcb31b_35.verbs, e.measure v check_008e04bcb31b_35.subject = .yes) ∧
    review check_008e04bcb31b_35 {e with outcome := f} = ((review check_008e04bcb31b_35 e).1, f check_008e04bcb31b_35.subject) :=
  ⟨recorded_iff check_008e04bcb31b_35 e, outcome_independent check_008e04bcb31b_35 e f⟩
example : tests check_008e04bcb31b_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
