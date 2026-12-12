import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第十八条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_979ba8366144_18 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_979ba8366144_18 (e : Evidence) :
    review check_979ba8366144_18 e = .allowed ↔ established check_979ba8366144_18 e :=
  established_iff check_979ba8366144_18 e
example : tests check_979ba8366144_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第三十一条（节选）　提供帮助的地方人民政府、公益基金、社会组织、个人可以依法与接受帮助的当事人签订文物保护和利用协议书，明确双方的权利与义务。
许可条件与完整事项
-/
def check_0cf3cf18efbb_31 : Rule := ⟨.may, none, some "提供帮助的地方人民政府、公益基金、社会组织、个人", .none, "依法与接受帮助的当事人签订文物保护和利用协议书，明确双方的权利与义务"⟩
theorem rule_0cf3cf18efbb_31 (e : Evidence) :
    review check_0cf3cf18efbb_31 e = .allowed ↔ established check_0cf3cf18efbb_31 e :=
  established_iff check_0cf3cf18efbb_31 e
example : tests check_0cf3cf18efbb_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
