import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第二十六条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_de3dc0281809_26 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_de3dc0281809_26 (e : Evidence) :
    review check_de3dc0281809_26 e = .allowed ↔ established check_de3dc0281809_26 e :=
  established_iff check_de3dc0281809_26 e
example : tests check_de3dc0281809_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第四十条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_de3dc0281809_40 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_de3dc0281809_40 (e : Evidence) :
    review check_de3dc0281809_40 e = .allowed ↔ established check_de3dc0281809_40 e :=
  established_iff check_de3dc0281809_40 e
example : tests check_de3dc0281809_40 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第六十四条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出地方性法规解释要求。
许可条件与完整事项
-/
def check_de3dc0281809_64 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会书面提出地方性法规解释要求"⟩
theorem rule_de3dc0281809_64 (e : Evidence) :
    review check_de3dc0281809_64 e = .allowed ↔ established check_de3dc0281809_64 e :=
  established_iff check_de3dc0281809_64 e
example : tests check_de3dc0281809_64 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第六十九条（节选）　市人民代表大会常务委员会法制工作机构可以对有关地方性法规具体问题的询问进行研究并予以答复，报常务委员会备案。
许可条件与完整事项
-/
def check_de3dc0281809_69 : Rule := ⟨.may, none, some "市人民代表大会常务委员会法制工作机构", .none, "对有关地方性法规具体问题的询问进行研究并予以答复，报常务委员会备案"⟩
theorem rule_de3dc0281809_69 (e : Evidence) :
    review check_de3dc0281809_69 e = .allowed ↔ established check_de3dc0281809_69 e :=
  established_iff check_de3dc0281809_69 e
example : tests check_de3dc0281809_69 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
