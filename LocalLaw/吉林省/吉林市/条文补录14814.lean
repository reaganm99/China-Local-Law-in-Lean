import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第二十四条（节选）　鼓励和扶持节能服务产业发展，落实财政、税收和金融等扶持政策，引导工业用能单位推行合同能源管理机制，采用合同能源管理方式实施节能改造。
两项措施逐项核对
-/
def check_0939d49d0a2d_24 : Rule :=
  ⟨"", ["鼓励", "扶持"], "节能服务产业发展，落实财政、税收和金融等扶持政策，引导工业用能单位推行合同能源管理机制，采用合同能源管理方式实施节能改造"⟩
theorem rule_0939d49d0a2d_24 (e : Evidence) (f : String → Fact) :
    ((review check_0939d49d0a2d_24 e).1 = .recorded ↔
      check_0939d49d0a2d_24.verbs ≠ [] ∧ e.scope check_0939d49d0a2d_24.context = .yes ∧
      e.sameSubject check_0939d49d0a2d_24.subject = .yes ∧
      ∀ v ∈ check_0939d49d0a2d_24.verbs, e.measure v check_0939d49d0a2d_24.subject = .yes) ∧
    review check_0939d49d0a2d_24 {e with outcome := f} = ((review check_0939d49d0a2d_24 e).1, f check_0939d49d0a2d_24.subject) :=
  ⟨recorded_iff check_0939d49d0a2d_24 e, outcome_independent check_0939d49d0a2d_24 e f⟩
example : tests check_0939d49d0a2d_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
