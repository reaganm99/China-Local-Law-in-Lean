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
第十七条（节选）　推进公共资源交易信用评价与运用，把公共资源交易市场主体信用信息归集到公共信用信息共享平台，作为市场准入、项目审批、资质资格审核的重要依据。
地方治理明确措施的记录
-/
def check_394f4cc1c28f_17 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["推进"], "公共资源交易信用评价与运用"⟩
theorem rule_394f4cc1c28f_17 (e : Evidence) (f : String → Fact) :
    ((review check_394f4cc1c28f_17 e).1 = .recorded ↔
      check_394f4cc1c28f_17.verbs ≠ [] ∧ e.scope check_394f4cc1c28f_17.context = .yes ∧
      e.sameSubject check_394f4cc1c28f_17.subject = .yes ∧
      ∀ v ∈ check_394f4cc1c28f_17.verbs, e.measure v check_394f4cc1c28f_17.subject = .yes) ∧
    review check_394f4cc1c28f_17 {e with outcome := f} = ((review check_394f4cc1c28f_17 e).1, f check_394f4cc1c28f_17.subject) :=
  ⟨recorded_iff check_394f4cc1c28f_17 e, outcome_independent check_394f4cc1c28f_17 e f⟩
example : tests check_394f4cc1c28f_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
