import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第三条（节选）　自治州人民代表大会有权依照当地民族的政治、经济、文化的特点，制定、修改、废止自治条例和单行条例。
行使条件与依据
-/
def check_73c48b1aaf1b_3 : Rule := ⟨.right, none, some "自治州人民代表大会", .basis "依照当地民族的政治、经济、文化的特点", "制定、修改、废止自治条例和单行条例"⟩
theorem rule_73c48b1aaf1b_3 (e : Evidence) :
    review check_73c48b1aaf1b_3 e = .entitled ↔ established check_73c48b1aaf1b_3 e :=
  established_iff check_73c48b1aaf1b_3 e
example : tests check_73c48b1aaf1b_3 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第二十九条（节选）　有关专门委员会审议法规案时，可以邀请提案人和其他专门委员会的成员列席会议，发表意见；
许可条件与完整事项
-/
def check_73c48b1aaf1b_29 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请提案人和其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_73c48b1aaf1b_29 (e : Evidence) :
    review check_73c48b1aaf1b_29 e = .allowed ↔ established check_73c48b1aaf1b_29 e :=
  established_iff check_73c48b1aaf1b_29 e
example : tests check_73c48b1aaf1b_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第三十五条（节选）　有关专门委员会审议法规案时，可以邀请其他专门委员会的成员和自治州人民代表大会代表列席会议，发表意见。
许可条件与完整事项
-/
def check_73c48b1aaf1b_35 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员和自治州人民代表大会代表列席会议，发表意见"⟩
theorem rule_73c48b1aaf1b_35 (e : Evidence) :
    review check_73c48b1aaf1b_35 e = .allowed ↔ established check_73c48b1aaf1b_35 e :=
  established_iff check_73c48b1aaf1b_35 e
example : tests check_73c48b1aaf1b_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第十九条（节选）　自治州公民可以使用藏文书写申请书、志愿书，填写各种登记表。
许可条件与完整事项
-/
def check_13bff76714e9_19 : Rule := ⟨.may, none, some "自治州公民", .none, "使用藏文书写申请书、志愿书，填写各种登记表"⟩
theorem rule_13bff76714e9_19 (e : Evidence) :
    review check_13bff76714e9_19 e = .allowed ↔ established check_13bff76714e9_19 e :=
  established_iff check_13bff76714e9_19 e
example : tests check_13bff76714e9_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
