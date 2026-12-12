import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第十七条（节选）　市人民代表大会专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_a8ecf7dec67f_17 : Rule := ⟨.may, some "市人民代表大会专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_a8ecf7dec67f_17 (e : Evidence) :
    review check_a8ecf7dec67f_17 e = .allowed ↔ established check_a8ecf7dec67f_17 e :=
  established_iff check_a8ecf7dec67f_17 e
example : tests check_a8ecf7dec67f_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第十五条（节选）　市、旗县级、苏木乡镇人民政府可以按照防沙治沙规划，依托光、热、水、砂、风、景观等资源，依法适度发展相关产业，鼓励、支持发展新能源产业等绿色产业。
许可条件与依据
-/
def check_9fc27101db85_15 : Rule := ⟨.may, none, some "市、旗县级、苏木乡镇人民政府", .basis "按照防沙治沙规划", "依托光、热、水、砂、风、景观等资源，依法适度发展相关产业，鼓励、支持发展新能源产业等绿色产业"⟩
theorem rule_9fc27101db85_15 (e : Evidence) :
    review check_9fc27101db85_15 e = .allowed ↔ established check_9fc27101db85_15 e :=
  established_iff check_9fc27101db85_15 e
example : tests check_9fc27101db85_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
