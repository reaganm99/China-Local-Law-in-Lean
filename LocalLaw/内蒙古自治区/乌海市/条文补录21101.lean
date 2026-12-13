import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第二十四条（节选）　黄河河道管理实行河长制，建立市、区、镇（街道）河长组织体系，统筹负责水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复等工作。
地方治理明确措施的记录
-/
def check_913cf19ad073_24 : Rule :=
  ⟨"黄河河道管理", ["实行"], "河长制"⟩
theorem rule_913cf19ad073_24 (e : Evidence) (f : String → Fact) :
    ((review check_913cf19ad073_24 e).1 = .recorded ↔
      check_913cf19ad073_24.verbs ≠ [] ∧ e.scope check_913cf19ad073_24.context = .yes ∧
      e.sameSubject check_913cf19ad073_24.subject = .yes ∧
      ∀ v ∈ check_913cf19ad073_24.verbs, e.measure v check_913cf19ad073_24.subject = .yes) ∧
    review check_913cf19ad073_24 {e with outcome := f} = ((review check_913cf19ad073_24 e).1, f check_913cf19ad073_24.subject) :=
  ⟨recorded_iff check_913cf19ad073_24 e, outcome_independent check_913cf19ad073_24 e f⟩
example : tests check_913cf19ad073_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
