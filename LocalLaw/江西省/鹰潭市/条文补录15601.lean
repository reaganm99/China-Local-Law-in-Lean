import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第二十四条（节选）　鼓励相关企业、机构组建数字经济产业联盟，开展标准制定、测试认证、信息交流、咨询评估、企业合作等工作，促进数字产业发展。
地方行动与政策成效分开记录
-/
def check_bc6261e59dc5_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "相关企业、机构组建数字经济产业联盟，开展标准制定、测试认证、信息交流、咨询评估、企业合作等工作，促进数字产业发展"⟩
theorem rule_bc6261e59dc5_24 (e : Evidence) (f : String → Fact) :
    ((review check_bc6261e59dc5_24 e).1 = .recorded ↔
      check_bc6261e59dc5_24.verbs ≠ [] ∧ e.scope check_bc6261e59dc5_24.context = .yes ∧
      e.sameSubject check_bc6261e59dc5_24.subject = .yes ∧
      ∀ v ∈ check_bc6261e59dc5_24.verbs, e.measure v check_bc6261e59dc5_24.subject = .yes) ∧
    review check_bc6261e59dc5_24 {e with outcome := f} = ((review check_bc6261e59dc5_24 e).1, f check_bc6261e59dc5_24.subject) :=
  ⟨recorded_iff check_bc6261e59dc5_24 e, outcome_independent check_bc6261e59dc5_24 e f⟩
example : tests check_bc6261e59dc5_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
