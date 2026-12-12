import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第十九条（节选）　县级以上人民政府可以与非国有历史建筑保护责任人签订历史建筑保护协议，对保护责任人的权利义务等事项作出约定。
许可条件与完整事项
-/
def check_635bac02ae35_19 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "与非国有历史建筑保护责任人签订历史建筑保护协议，对保护责任人的权利义务等事项作出约定"⟩
theorem rule_635bac02ae35_19 (e : Evidence) :
    review check_635bac02ae35_19 e = .allowed ↔ established check_635bac02ae35_19 e :=
  established_iff check_635bac02ae35_19 e
example : tests check_635bac02ae35_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
