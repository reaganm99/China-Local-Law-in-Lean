import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第三十二条（节选）　镇人民政府、村民委员会可以建立村庄保洁制度，聘用保洁员具体负责村庄内垃圾的收集和运输。
许可条件与完整事项
-/
def check_67478a49b90c_32 : Rule := ⟨.may, none, some "镇人民政府、村民委员会", .none, "建立村庄保洁制度，聘用保洁员具体负责村庄内垃圾的收集和运输"⟩
theorem rule_67478a49b90c_32 (e : Evidence) :
    review check_67478a49b90c_32 e = .allowed ↔ established check_67478a49b90c_32 e :=
  established_iff check_67478a49b90c_32 e
example : tests check_67478a49b90c_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第五十四条（节选）　物业服务人可以根据业主的委托提供物业服务合同约定以外的服务项目，服务报酬由双方约定。
许可条件与完整事项
-/
def check_7aabbf2f887c_54 : Rule := ⟨.may, none, some "物业服务人", .none, "根据业主的委托提供物业服务合同约定以外的服务项目，服务报酬由双方约定"⟩
theorem rule_7aabbf2f887c_54 (e : Evidence) :
    review check_7aabbf2f887c_54 e = .allowed ↔ established check_7aabbf2f887c_54 e :=
  established_iff check_7aabbf2f887c_54 e
example : tests check_7aabbf2f887c_54 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第十三条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_212ad163d4c3_13 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_212ad163d4c3_13 (e : Evidence) :
    review check_212ad163d4c3_13 e = .allowed ↔ established check_212ad163d4c3_13 e :=
  established_iff check_212ad163d4c3_13 e
example : tests check_212ad163d4c3_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
