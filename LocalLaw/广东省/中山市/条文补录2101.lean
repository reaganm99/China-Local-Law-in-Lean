import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第四十二条（节选）　国有企业事业单位可以采用年薪制、协议工资制等方式，引进高层次人才和高技能人才。
许可条件与方式
-/
def check_cc1e4a14e134_42 : Rule := ⟨.may, none, some "国有企业事业单位", .method "采用年薪制、协议工资制等方式", "引进高层次人才和高技能人才"⟩
theorem rule_cc1e4a14e134_42 (e : Evidence) :
    review check_cc1e4a14e134_42 e = .allowed ↔ established check_cc1e4a14e134_42 e :=
  established_iff check_cc1e4a14e134_42 e
example : tests check_cc1e4a14e134_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
