import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第二十条（节选）　有关专门委员会审议法规案时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_f014f29b09b3_20 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_f014f29b09b3_20 (e : Evidence) :
    review check_f014f29b09b3_20 e = .allowed ↔ established check_f014f29b09b3_20 e :=
  established_iff check_f014f29b09b3_20 e
example : tests check_f014f29b09b3_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第五十四条（节选）　评估机构经评估后认为需要对地方性法规进行修改、废止的，可以由有提案权的主体依照法定程序向市人民代表大会及其常务委员提出修改、废止地方性法规的法规议案。
许可条件与完整事项
-/
def check_f014f29b09b3_54 : Rule := ⟨.may, some "评估机构经评估后认为需要对地方性法规进行修改、废止的", none, .none, "由有提案权的主体依照法定程序向市人民代表大会及其常务委员提出修改、废止地方性法规的法规议案"⟩
theorem rule_f014f29b09b3_54 (e : Evidence) :
    review check_f014f29b09b3_54 e = .allowed ↔ established check_f014f29b09b3_54 e :=
  established_iff check_f014f29b09b3_54 e
example : tests check_f014f29b09b3_54 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
