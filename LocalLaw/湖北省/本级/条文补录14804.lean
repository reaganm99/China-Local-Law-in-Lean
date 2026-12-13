import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第二十一条（节选）　根据需要，可以结合审议相关议题进行满意度测评。
许可条件与完整事项
-/
def check_0944aa481ec4_21 : Rule := ⟨.may, some "根据需要", none, .none, "结合审议相关议题进行满意度测评"⟩
theorem rule_0944aa481ec4_21 (e : Evidence) :
    review check_0944aa481ec4_21 e = .allowed ↔ established check_0944aa481ec4_21 e :=
  established_iff check_0944aa481ec4_21 e
example : tests check_0944aa481ec4_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
