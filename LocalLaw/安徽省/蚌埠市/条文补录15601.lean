import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第十二条（节选）　推行公共资源交易网络远程异地评标评审，推动优质专家跨地区、跨行业互联共享。
地方行动与政策成效分开记录
-/
def check_394f4cc1c28f_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "公共资源交易网络远程异地评标评审，推动优质专家跨地区、跨行业互联共享"⟩
theorem rule_394f4cc1c28f_12 (e : Evidence) (f : String → Fact) :
    ((review check_394f4cc1c28f_12 e).1 = .recorded ↔
      check_394f4cc1c28f_12.verbs ≠ [] ∧ e.scope check_394f4cc1c28f_12.context = .yes ∧
      e.sameSubject check_394f4cc1c28f_12.subject = .yes ∧
      ∀ v ∈ check_394f4cc1c28f_12.verbs, e.measure v check_394f4cc1c28f_12.subject = .yes) ∧
    review check_394f4cc1c28f_12 {e with outcome := f} = ((review check_394f4cc1c28f_12 e).1, f check_394f4cc1c28f_12.subject) :=
  ⟨recorded_iff check_394f4cc1c28f_12 e, outcome_independent check_394f4cc1c28f_12 e f⟩
example : tests check_394f4cc1c28f_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
