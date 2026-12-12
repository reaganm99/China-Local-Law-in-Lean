import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第八条（节选）　任何组织和个人有权对传统村落的保护和利用提出意见和建议，对破坏传统村落的行为进行劝阻、投诉和举报。
行使条件与完整事项
-/
def check_da5f5b2408cd_8 : Rule := ⟨.right, none, some "任何组织和个人", .none, "对传统村落的保护和利用提出意见和建议，对破坏传统村落的行为进行劝阻、投诉和举报"⟩
theorem rule_da5f5b2408cd_8 (e : Evidence) :
    review check_da5f5b2408cd_8 e = .entitled ↔ established check_da5f5b2408cd_8 e :=
  established_iff check_da5f5b2408cd_8 e
example : tests check_da5f5b2408cd_8 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第十七条（节选）　有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_a8ca1805338b_17 : Rule := ⟨.may, some "有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_a8ca1805338b_17 (e : Evidence) :
    review check_a8ca1805338b_17 e = .allowed ↔ established check_a8ca1805338b_17 e :=
  established_iff check_a8ca1805338b_17 e
example : tests check_a8ca1805338b_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第六十一条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人大专门委员会以及县（市、区）人大常委会可以向市人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_a8ca1805338b_61 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人大专门委员会以及县（市、区）人大常委会", .none, "向市人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_a8ca1805338b_61 (e : Evidence) :
    review check_a8ca1805338b_61 e = .allowed ↔ established check_a8ca1805338b_61 e :=
  established_iff check_a8ca1805338b_61 e
example : tests check_a8ca1805338b_61 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第二十三条（节选）　市、县（市、区）人民政府可以根据非国有红色资源保护的实际需要，在协商一致的基础上，通过购买、置换、租赁、接受捐赠等方式保护红色资源。
许可条件与依据
-/
def check_6ed8869a1378_23 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .basis "根据非国有红色资源保护的实际需要", "在协商一致的基础上，通过购买、置换、租赁、接受捐赠等方式保护红色资源"⟩
theorem rule_6ed8869a1378_23 (e : Evidence) :
    review check_6ed8869a1378_23 e = .allowed ↔ established check_6ed8869a1378_23 e :=
  established_iff check_6ed8869a1378_23 e
example : tests check_6ed8869a1378_23 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
