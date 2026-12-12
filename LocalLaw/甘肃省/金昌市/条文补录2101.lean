import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第六条（节选）　市人民代表大会常务委员会可以建立立法咨询专家制度，设立立法研究咨询基地，为立法工作提供咨询、支持。
许可条件与完整事项
-/
def check_a7ab5fc4ae73_6 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "建立立法咨询专家制度，设立立法研究咨询基地，为立法工作提供咨询、支持"⟩
theorem rule_a7ab5fc4ae73_6 (e : Evidence) :
    review check_a7ab5fc4ae73_6 e = .allowed ↔ established check_a7ab5fc4ae73_6 e :=
  established_iff check_a7ab5fc4ae73_6 e
example : tests check_a7ab5fc4ae73_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第三十五条（节选）　业主可以通过制定业主公约等形式，约定本物业区域内文明行为规范，共同遵守、相互监督。
许可条件与方式
-/
def check_50a9c0b106b1_35 : Rule := ⟨.may, none, some "业主", .method "通过制定业主公约等形式", "约定本物业区域内文明行为规范，共同遵守、相互监督"⟩
theorem rule_50a9c0b106b1_35 (e : Evidence) :
    review check_50a9c0b106b1_35 e = .allowed ↔ established check_50a9c0b106b1_35 e :=
  established_iff check_50a9c0b106b1_35 e
example : tests check_50a9c0b106b1_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
