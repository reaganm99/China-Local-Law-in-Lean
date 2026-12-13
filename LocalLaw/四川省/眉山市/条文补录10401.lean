import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第二十五条（节选）　鼓励和促进外商投资，保障外国投资者和外商投资企业依法平等享受涉企优惠政策，完善外商投资促进、项目跟踪服务和投诉协调工作机制。
两项措施逐项核对
-/
def check_3d593e3ad18e_25 : Rule :=
  ⟨"", ["鼓励", "促进"], "外商投资，保障外国投资者和外商投资企业依法平等享受涉企优惠政策，完善外商投资促进、项目跟踪服务和投诉协调工作机制"⟩
theorem rule_3d593e3ad18e_25 (e : Evidence) (f : String → Fact) :
    ((review check_3d593e3ad18e_25 e).1 = .recorded ↔
      check_3d593e3ad18e_25.verbs ≠ [] ∧ e.scope check_3d593e3ad18e_25.context = .yes ∧
      e.sameSubject check_3d593e3ad18e_25.subject = .yes ∧
      ∀ v ∈ check_3d593e3ad18e_25.verbs, e.measure v check_3d593e3ad18e_25.subject = .yes) ∧
    review check_3d593e3ad18e_25 {e with outcome := f} = ((review check_3d593e3ad18e_25 e).1, f check_3d593e3ad18e_25.subject) :=
  ⟨recorded_iff check_3d593e3ad18e_25 e, outcome_independent check_3d593e3ad18e_25 e f⟩
example : tests check_3d593e3ad18e_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
