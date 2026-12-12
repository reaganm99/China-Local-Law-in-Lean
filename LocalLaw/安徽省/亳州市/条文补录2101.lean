import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第六条（节选）　任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、举报和投诉，对有关部门和单位及其工作人员文明执法、文明办公、文明服务情况进行监督。
行使条件与完整事项
-/
def check_6f4199595f01_6 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、举报和投诉，对有关部门和单位及其工作人员文明执法、文明办公、文明服务情况进行监督"⟩
theorem rule_6f4199595f01_6 (e : Evidence) :
    review check_6f4199595f01_6 e = .entitled ↔ established check_6f4199595f01_6 e :=
  established_iff check_6f4199595f01_6 e
example : tests check_6f4199595f01_6 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

end LocalLaw.Supplement
