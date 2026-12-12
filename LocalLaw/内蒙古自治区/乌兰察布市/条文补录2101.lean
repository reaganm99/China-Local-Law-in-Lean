import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第十八条（节选）　有关专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_0250b44c6cf1_18 : Rule := ⟨.may, some "有关专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_0250b44c6cf1_18 (e : Evidence) :
    review check_0250b44c6cf1_18 e = .allowed ↔ established check_0250b44c6cf1_18 e :=
  established_iff check_0250b44c6cf1_18 e
example : tests check_0250b44c6cf1_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第二十六条（节选）　工业、仓储、基础设施、公共服务设施等用地的规划条件，可以根据具体情况确定。
许可条件与完整事项
-/
def check_4e29d5ce8ad7_26 : Rule := ⟨.may, some "工业、仓储、基础设施、公共服务设施等用地的规划条件", none, .none, "根据具体情况确定"⟩
theorem rule_4e29d5ce8ad7_26 (e : Evidence) :
    review check_4e29d5ce8ad7_26 e = .allowed ↔ established check_4e29d5ce8ad7_26 e :=
  established_iff check_4e29d5ce8ad7_26 e
example : tests check_4e29d5ce8ad7_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
