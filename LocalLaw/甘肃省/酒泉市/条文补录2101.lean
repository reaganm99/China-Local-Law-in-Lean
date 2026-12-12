import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第十四条（节选）　市人民代表大会有关专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_c3732a083d8c_14 : Rule := ⟨.may, some "市人民代表大会有关专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_c3732a083d8c_14 (e : Evidence) :
    review check_c3732a083d8c_14 e = .allowed ↔ established check_c3732a083d8c_14 e :=
  established_iff check_c3732a083d8c_14 e
example : tests check_c3732a083d8c_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第五十三条（节选）　市人民政府、市中级人民法院、市人民检察院、市人民代表大会各专门委员会和县（市、区）的人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_c3732a083d8c_53 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、市人民代表大会各专门委员会和县（市、区）的人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_c3732a083d8c_53 (e : Evidence) :
    review check_c3732a083d8c_53 e = .allowed ↔ established check_c3732a083d8c_53 e :=
  established_iff check_c3732a083d8c_53 e
example : tests check_c3732a083d8c_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
