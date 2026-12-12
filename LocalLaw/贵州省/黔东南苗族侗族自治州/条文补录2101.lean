import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文节选
第二十一条（节选）　有关专门委员会审议时，可以邀请提案人和其他专门委员会、法制工作机构的人员列席会议，发表意见；
许可条件与完整事项
-/
def check_0e5a96aecc88_21 : Rule := ⟨.may, some "有关专门委员会审议时", none, .none, "邀请提案人和其他专门委员会、法制工作机构的人员列席会议，发表意见"⟩
theorem rule_0e5a96aecc88_21 (e : Evidence) :
    review check_0e5a96aecc88_21 e = .allowed ↔ established check_0e5a96aecc88_21 e :=
  established_iff check_0e5a96aecc88_21 e
example : tests check_0e5a96aecc88_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
