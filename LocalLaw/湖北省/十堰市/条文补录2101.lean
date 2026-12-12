import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_e85621a53e60_12 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_e85621a53e60_12 (e : Evidence) :
    review check_e85621a53e60_12 e = .allowed ↔ established check_e85621a53e60_12 e :=
  established_iff check_e85621a53e60_12 e
example : tests check_e85621a53e60_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第二十九条（节选）　有关专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_e85621a53e60_29 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_e85621a53e60_29 (e : Evidence) :
    review check_e85621a53e60_29 e = .allowed ↔ established check_e85621a53e60_29 e :=
  established_iff check_e85621a53e60_29 e
example : tests check_e85621a53e60_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第二十七条（节选）　市、县（市、区）人民政府可以根据特定区域生态环境保护的需要划定扬尘污染防治重点区域，加强对城市建成区等人口密集区域的扬尘污染防治监管。
许可条件与完整事项
-/
def check_9ac9a2dbc9d8_27 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "根据特定区域生态环境保护的需要划定扬尘污染防治重点区域，加强对城市建成区等人口密集区域的扬尘污染防治监管"⟩
theorem rule_9ac9a2dbc9d8_27 (e : Evidence) :
    review check_9ac9a2dbc9d8_27 e = .allowed ↔ established check_9ac9a2dbc9d8_27 e :=
  established_iff check_9ac9a2dbc9d8_27 e
example : tests check_9ac9a2dbc9d8_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
