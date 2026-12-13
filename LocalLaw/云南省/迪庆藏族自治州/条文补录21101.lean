import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第三十一条（节选）　自治州、县（市）人民政府根据非物质文化遗产保护工作的实际需要，经机构编制管理机关批准，设立非物质文化遗产保护工作机构，配备、培养专门人才，开展非物质文化遗产的保护工作。
地方治理明确措施的记录
-/
def check_5ec0b2def8e8_31 : Rule :=
  ⟨"自治州、县（市）人民政府根据非物质文化遗产保护工作的实际需要，经机构编制管理机关批准，", ["设立"], "非物质文化遗产保护工作机构"⟩
theorem rule_5ec0b2def8e8_31 (e : Evidence) (f : String → Fact) :
    ((review check_5ec0b2def8e8_31 e).1 = .recorded ↔
      check_5ec0b2def8e8_31.verbs ≠ [] ∧ e.scope check_5ec0b2def8e8_31.context = .yes ∧
      e.sameSubject check_5ec0b2def8e8_31.subject = .yes ∧
      ∀ v ∈ check_5ec0b2def8e8_31.verbs, e.measure v check_5ec0b2def8e8_31.subject = .yes) ∧
    review check_5ec0b2def8e8_31 {e with outcome := f} = ((review check_5ec0b2def8e8_31 e).1, f check_5ec0b2def8e8_31.subject) :=
  ⟨recorded_iff check_5ec0b2def8e8_31 e, outcome_independent check_5ec0b2def8e8_31 e f⟩
example : tests check_5ec0b2def8e8_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
