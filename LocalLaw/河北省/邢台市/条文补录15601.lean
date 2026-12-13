import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第十六条（节选）　建立污染物排放监测制度和措施，定期向所在地环境卫生主管部门和环境保护主管部门报告监测结果，并按照规定向社会公开监测结果。
地方行动与政策成效分开记录
-/
def check_46c7c08395e7_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "污染物排放监测制度和措施，定期向所在地环境卫生主管部门和环境保护主管部门报告监测结果，并按照规定向社会公开监测结果"⟩
theorem rule_46c7c08395e7_16 (e : Evidence) (f : String → Fact) :
    ((review check_46c7c08395e7_16 e).1 = .recorded ↔
      check_46c7c08395e7_16.verbs ≠ [] ∧ e.scope check_46c7c08395e7_16.context = .yes ∧
      e.sameSubject check_46c7c08395e7_16.subject = .yes ∧
      ∀ v ∈ check_46c7c08395e7_16.verbs, e.measure v check_46c7c08395e7_16.subject = .yes) ∧
    review check_46c7c08395e7_16 {e with outcome := f} = ((review check_46c7c08395e7_16 e).1, f check_46c7c08395e7_16.subject) :=
  ⟨recorded_iff check_46c7c08395e7_16 e, outcome_independent check_46c7c08395e7_16 e f⟩
example : tests check_46c7c08395e7_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
