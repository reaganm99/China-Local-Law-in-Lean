import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第七条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_5754e60f6ea6_7 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_5754e60f6ea6_7 (e : Evidence) :
    review check_5754e60f6ea6_7 e = .allowed ↔ established check_5754e60f6ea6_7 e :=
  established_iff check_5754e60f6ea6_7 e
example : tests check_5754e60f6ea6_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第二十二条（节选）　有关专门委员会审议地方性法规案时，可以邀请提案人和其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_5754e60f6ea6_22 : Rule := ⟨.may, some "有关专门委员会审议地方性法规案时", none, .none, "邀请提案人和其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_5754e60f6ea6_22 (e : Evidence) :
    review check_5754e60f6ea6_22 e = .allowed ↔ established check_5754e60f6ea6_22 e :=
  established_iff check_5754e60f6ea6_22 e
example : tests check_5754e60f6ea6_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第三十五条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和各专门委员会以及各县（市、区）人民代表大会常务委员会可以向常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_5754e60f6ea6_35 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和各专门委员会以及各县（市、区）人民代表大会常务委员会", .none, "向常务委员会提出地方性法规解释要求"⟩
theorem rule_5754e60f6ea6_35 (e : Evidence) :
    review check_5754e60f6ea6_35 e = .allowed ↔ established check_5754e60f6ea6_35 e :=
  established_iff check_5754e60f6ea6_35 e
example : tests check_5754e60f6ea6_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
