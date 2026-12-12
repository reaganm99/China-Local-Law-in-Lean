import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第十九条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_4bf95396d49a_19 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_4bf95396d49a_19 (e : Evidence) :
    review check_4bf95396d49a_19 e = .allowed ↔ established check_4bf95396d49a_19 e :=
  established_iff check_4bf95396d49a_19 e
example : tests check_4bf95396d49a_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第五十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、各区人民代表大会常务委员会可以向市人民代表大会常务委员会提出法规解释的要求。
许可条件与完整事项
-/
def check_4bf95396d49a_59 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、各区人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出法规解释的要求"⟩
theorem rule_4bf95396d49a_59 (e : Evidence) :
    review check_4bf95396d49a_59 e = .allowed ↔ established check_4bf95396d49a_59 e :=
  established_iff check_4bf95396d49a_59 e
example : tests check_4bf95396d49a_59 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
