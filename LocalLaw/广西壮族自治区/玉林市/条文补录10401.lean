import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第十条（节选）　市、县（市、区）人民政府应当加强数字政府建设，统筹推进各领域政务数据的归集、发布、应用，依托互联网和自助终端设备，推进智能审批，为市场主体提供高效、便捷的服务。
工作措施与目标分列核对
-/
def check_5098b20a3cfb_10 : Rule :=
  ⟨"市、县（市、区）人民政府应当", ["加强"], "数字政府建设，统筹推进各领域政务数据的归集、发布、应用，依托互联网和自助终端设备，推进智能审批，为市场主体提供高效、便捷的服务"⟩
theorem rule_5098b20a3cfb_10 (e : Evidence) (f : String → Fact) :
    ((review check_5098b20a3cfb_10 e).1 = .recorded ↔
      check_5098b20a3cfb_10.verbs ≠ [] ∧ e.scope check_5098b20a3cfb_10.context = .yes ∧
      e.sameSubject check_5098b20a3cfb_10.subject = .yes ∧
      ∀ v ∈ check_5098b20a3cfb_10.verbs, e.measure v check_5098b20a3cfb_10.subject = .yes) ∧
    review check_5098b20a3cfb_10 {e with outcome := f} = ((review check_5098b20a3cfb_10 e).1, f check_5098b20a3cfb_10.subject) :=
  ⟨recorded_iff check_5098b20a3cfb_10 e, outcome_independent check_5098b20a3cfb_10 e f⟩
example : tests check_5098b20a3cfb_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第八十四条（节选）　市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_ff8c0b74d175_84 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_ff8c0b74d175_84 (e : Evidence) (f : String → Fact) :
    ((review check_ff8c0b74d175_84 e).1 = .recorded ↔
      check_ff8c0b74d175_84.verbs ≠ [] ∧ e.scope check_ff8c0b74d175_84.context = .yes ∧
      e.sameSubject check_ff8c0b74d175_84.subject = .yes ∧
      ∀ v ∈ check_ff8c0b74d175_84.verbs, e.measure v check_ff8c0b74d175_84.subject = .yes) ∧
    review check_ff8c0b74d175_84 {e with outcome := f} = ((review check_ff8c0b74d175_84 e).1, f check_ff8c0b74d175_84.subject) :=
  ⟨recorded_iff check_ff8c0b74d175_84 e, outcome_independent check_ff8c0b74d175_84 e f⟩
example : tests check_ff8c0b74d175_84 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
