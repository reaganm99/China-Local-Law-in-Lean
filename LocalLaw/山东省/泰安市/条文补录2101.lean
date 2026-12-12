import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第十六条（节选）　待建土地、空闲厂区、边角空地等场所闲置的，可以由市、县（市、区）人民政府组织协调设置临时停车场。
许可条件与完整事项
-/
def check_7604100afbcc_16 : Rule := ⟨.may, some "待建土地、空闲厂区、边角空地等场所闲置的", none, .none, "由市、县（市、区）人民政府组织协调设置临时停车场"⟩
theorem rule_7604100afbcc_16 (e : Evidence) :
    review check_7604100afbcc_16 e = .allowed ↔ established check_7604100afbcc_16 e :=
  established_iff check_7604100afbcc_16 e
example : tests check_7604100afbcc_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第十八条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_deea71102baa_18 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_deea71102baa_18 (e : Evidence) :
    review check_deea71102baa_18 e = .allowed ↔ established check_deea71102baa_18 e :=
  established_iff check_deea71102baa_18 e
example : tests check_deea71102baa_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第三十四条（节选）　有关的专门委员会审议地方性法规案时，可以邀请提案人、法制委员会和其他专门委员会成员列席会议，发表意见。
许可条件与完整事项
-/
def check_deea71102baa_34 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请提案人、法制委员会和其他专门委员会成员列席会议，发表意见"⟩
theorem rule_deea71102baa_34 (e : Evidence) :
    review check_deea71102baa_34 e = .allowed ↔ established check_deea71102baa_34 e :=
  established_iff check_deea71102baa_34 e
example : tests check_deea71102baa_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第六十条（节选）　地方性法规施行前，常务委员会可以通过召开新闻发布会等形式，开展地方性法规的宣传和解读工作。
许可条件与方式
-/
def check_deea71102baa_60 : Rule := ⟨.may, some "地方性法规施行前", some "常务委员会", .method "通过召开新闻发布会等形式", "开展地方性法规的宣传和解读工作"⟩
theorem rule_deea71102baa_60 (e : Evidence) :
    review check_deea71102baa_60 e = .allowed ↔ established check_deea71102baa_60 e :=
  established_iff check_deea71102baa_60 e
example : tests check_deea71102baa_60 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第三十六条（节选）　市、县（市、区）人民政府可以邀请人大代表、政协委员、民主党派成员、专家学者、企业家代表、媒体记者、行业协会商会负责人和群众代表担任监督员，对新型工业化促进工作进行监督。
许可条件与完整事项
-/
def check_54774c10cd03_36 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "邀请人大代表、政协委员、民主党派成员、专家学者、企业家代表、媒体记者、行业协会商会负责人和群众代表担任监督员，对新型工业化促进工作进行监督"⟩
theorem rule_54774c10cd03_36 (e : Evidence) :
    review check_54774c10cd03_36 e = .allowed ↔ established check_54774c10cd03_36 e :=
  established_iff check_54774c10cd03_36 e
example : tests check_54774c10cd03_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
