import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第四条（节选）　自治州人民代表大会有权依照本州民族的政治、经济和文化的特点，制定自治条例和单行条例。
行使条件与依据
-/
def check_8d757626c2e2_4 : Rule := ⟨.right, none, some "自治州人民代表大会", .basis "依照本州民族的政治、经济和文化的特点", "制定自治条例和单行条例"⟩
theorem rule_8d757626c2e2_4 (e : Evidence) :
    review check_8d757626c2e2_4 e = .entitled ↔ established check_8d757626c2e2_4 e :=
  established_iff check_8d757626c2e2_4 e
example : tests check_8d757626c2e2_4 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第十六条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_8d757626c2e2_16 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_8d757626c2e2_16 (e : Evidence) :
    review check_8d757626c2e2_16 e = .allowed ↔ established check_8d757626c2e2_16 e :=
  established_iff check_8d757626c2e2_16 e
example : tests check_8d757626c2e2_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
