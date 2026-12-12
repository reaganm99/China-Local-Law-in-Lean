import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第二十一条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_e974b325f56d_21 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_e974b325f56d_21 (e : Evidence) :
    review check_e974b325f56d_21 e = .allowed ↔ established check_e974b325f56d_21 e :=
  established_iff check_e974b325f56d_21 e
example : tests check_e974b325f56d_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第三十八条（节选）　有关专门委员会审议法规案时，可以邀请其他专门委员会的成员、常务委员会有关工作机构的人员、人民代表大会代表等列席会议，发表意见。
许可条件与完整事项
-/
def check_e974b325f56d_38 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员、常务委员会有关工作机构的人员、人民代表大会代表等列席会议，发表意见"⟩
theorem rule_e974b325f56d_38 (e : Evidence) :
    review check_e974b325f56d_38 e = .allowed ↔ established check_e974b325f56d_38 e :=
  established_iff check_e974b325f56d_38 e
example : tests check_e974b325f56d_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第五十三条（节选）　州人民政府、州监察委员会、州中级人民法院、州人民检察院、专门委员会以及县（市）人民代表大会常务委员会可以向常务委员会提出法规解释要求。
许可条件与完整事项
-/
def check_e974b325f56d_53 : Rule := ⟨.may, none, some "州人民政府、州监察委员会、州中级人民法院、州人民检察院、专门委员会以及县（市）人民代表大会常务委员会", .none, "向常务委员会提出法规解释要求"⟩
theorem rule_e974b325f56d_53 (e : Evidence) :
    review check_e974b325f56d_53 e = .allowed ↔ established check_e974b325f56d_53 e :=
  established_iff check_e974b325f56d_53 e
example : tests check_e974b325f56d_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
