import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第十一条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_bb2df585d2b3_11 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_bb2df585d2b3_11 (e : Evidence) :
    review check_bb2df585d2b3_11 e = .allowed ↔ established check_bb2df585d2b3_11 e :=
  established_iff check_bb2df585d2b3_11 e
example : tests check_bb2df585d2b3_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第二十七条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_bb2df585d2b3_27 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_bb2df585d2b3_27 (e : Evidence) :
    review check_bb2df585d2b3_27 e = .allowed ↔ established check_bb2df585d2b3_27 e :=
  established_iff check_bb2df585d2b3_27 e
example : tests check_bb2df585d2b3_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第四十三条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_bb2df585d2b3_43 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_bb2df585d2b3_43 (e : Evidence) :
    review check_bb2df585d2b3_43 e = .allowed ↔ established check_bb2df585d2b3_43 e :=
  established_iff check_bb2df585d2b3_43 e
example : tests check_bb2df585d2b3_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《永州市森林火源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcf6f5a0572a
原文节选
第四条（节选）　县级人民政府可以根据气象等级和防火需要规定森林高火险期，并向社会公布。
许可条件与完整事项
-/
def check_0fd0789217bb_4 : Rule := ⟨.may, none, some "县级人民政府", .none, "根据气象等级和防火需要规定森林高火险期，并向社会公布"⟩
theorem rule_0fd0789217bb_4 (e : Evidence) :
    review check_0fd0789217bb_4 e = .allowed ↔ established check_0fd0789217bb_4 e :=
  established_iff check_0fd0789217bb_4 e
example : tests check_0fd0789217bb_4 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
