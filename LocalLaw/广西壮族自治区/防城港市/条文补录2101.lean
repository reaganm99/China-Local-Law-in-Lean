import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第二十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_738e59bdae18_22 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_738e59bdae18_22 (e : Evidence) :
    review check_738e59bdae18_22 e = .allowed ↔ established check_738e59bdae18_22 e :=
  established_iff check_738e59bdae18_22 e
example : tests check_738e59bdae18_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第五十五条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、县（市、区）人民代表大会常务委员会可以书面向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_738e59bdae18_55 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、县（市、区）人民代表大会常务委员会", .none, "书面向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_738e59bdae18_55 (e : Evidence) :
    review check_738e59bdae18_55 e = .allowed ↔ established check_738e59bdae18_55 e :=
  established_iff check_738e59bdae18_55 e
example : tests check_738e59bdae18_55 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第五十九条（节选）　对地方性法规适用中的具体问题进行询问的，可以由市人民代表大会常务委员会法制工作机构研究答复。
许可条件与完整事项
-/
def check_738e59bdae18_59 : Rule := ⟨.may, some "对地方性法规适用中的具体问题进行询问的", none, .none, "由市人民代表大会常务委员会法制工作机构研究答复"⟩
theorem rule_738e59bdae18_59 (e : Evidence) :
    review check_738e59bdae18_59 e = .allowed ↔ established check_738e59bdae18_59 e :=
  established_iff check_738e59bdae18_59 e
example : tests check_738e59bdae18_59 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第六十八条（节选）　市人民代表大会常务委员会根据立法工作需要，可以与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务；
许可条件与完整事项
-/
def check_738e59bdae18_68 : Rule := ⟨.may, some "市人民代表大会常务委员会根据立法工作需要", none, .none, "与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务"⟩
theorem rule_738e59bdae18_68 (e : Evidence) :
    review check_738e59bdae18_68 e = .allowed ↔ established check_738e59bdae18_68 e :=
  established_iff check_738e59bdae18_68 e
example : tests check_738e59bdae18_68 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
