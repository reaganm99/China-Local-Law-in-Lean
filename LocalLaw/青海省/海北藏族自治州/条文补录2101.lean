import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第六条（节选）　州人民代表大会有权依照本州民族的政治、经济和文化的特点，制定自治条例和单行条例。
行使条件与依据
-/
def check_8a2adb595eb6_6 : Rule := ⟨.right, none, some "州人民代表大会", .basis "依照本州民族的政治、经济和文化的特点", "制定自治条例和单行条例"⟩
theorem rule_8a2adb595eb6_6 (e : Evidence) :
    review check_8a2adb595eb6_6 e = .entitled ↔ established check_8a2adb595eb6_6 e :=
  established_iff check_8a2adb595eb6_6 e
example : tests check_8a2adb595eb6_6 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第十四条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_8a2adb595eb6_14 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_8a2adb595eb6_14 (e : Evidence) :
    review check_8a2adb595eb6_14 e = .allowed ↔ established check_8a2adb595eb6_14 e :=
  established_iff check_8a2adb595eb6_14 e
example : tests check_8a2adb595eb6_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第二十六条（节选）　州人民代表大会专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_8a2adb595eb6_26 : Rule := ⟨.may, some "州人民代表大会专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_8a2adb595eb6_26 (e : Evidence) :
    review check_8a2adb595eb6_26 e = .allowed ↔ established check_8a2adb595eb6_26 e :=
  established_iff check_8a2adb595eb6_26 e
example : tests check_8a2adb595eb6_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
