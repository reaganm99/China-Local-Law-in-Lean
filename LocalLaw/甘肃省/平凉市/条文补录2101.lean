import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第十一条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_3b295c1678ae_11 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_3b295c1678ae_11 (e : Evidence) :
    review check_3b295c1678ae_11 e = .allowed ↔ established check_3b295c1678ae_11 e :=
  established_iff check_3b295c1678ae_11 e
example : tests check_3b295c1678ae_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第二十七条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_3b295c1678ae_27 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_3b295c1678ae_27 (e : Evidence) :
    review check_3b295c1678ae_27 e = .allowed ↔ established check_3b295c1678ae_27 e :=
  established_iff check_3b295c1678ae_27 e
example : tests check_3b295c1678ae_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第五十六条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目；
许可条件与完整事项
-/
def check_3b295c1678ae_56 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_3b295c1678ae_56 (e : Evidence) :
    review check_3b295c1678ae_56 e = .allowed ↔ established check_3b295c1678ae_56 e :=
  established_iff check_3b295c1678ae_56 e
example : tests check_3b295c1678ae_56 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第三十条（节选）　停车设施经营者有权要求停车人支付停车服务费用，拒不支付的，停车人依法承担违约责任。
行使条件与完整事项
-/
def check_32af51031136_30 : Rule := ⟨.right, none, some "停车设施经营者", .none, "要求停车人支付停车服务费用，拒不支付的，停车人依法承担违约责任"⟩
theorem rule_32af51031136_30 (e : Evidence) :
    review check_32af51031136_30 e = .entitled ↔ established check_32af51031136_30 e :=
  established_iff check_32af51031136_30 e
example : tests check_32af51031136_30 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

end LocalLaw.Supplement
