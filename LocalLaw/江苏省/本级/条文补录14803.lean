import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第二十五条（节选）　不动产登记机构可以根据部门实时互通共享取得的信息，对申请材料进行核对。
许可条件与完整事项
-/
def check_4b6702646b86_25 : Rule := ⟨.may, none, some "不动产登记机构", .none, "根据部门实时互通共享取得的信息，对申请材料进行核对"⟩
theorem rule_4b6702646b86_25 (e : Evidence) :
    review check_4b6702646b86_25 e = .allowed ↔ established check_4b6702646b86_25 e :=
  established_iff check_4b6702646b86_25 e
example : tests check_4b6702646b86_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
