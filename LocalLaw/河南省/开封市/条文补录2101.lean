import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第十三条（节选）　县、区人民政府民政部门以及乡镇人民政府、街道办事处可以采取公建民营、委托管理、购买服务等方式，通过招标、竞争性谈判等公开程序，选定专业机构运营居家社区养老服务设施，并签订运营合同。
许可条件与方式
-/
def check_31f37b2dcf2a_13 : Rule := ⟨.may, none, some "县、区人民政府民政部门以及乡镇人民政府、街道办事处", .method "采取公建民营、委托管理、购买服务等方式", "通过招标、竞争性谈判等公开程序，选定专业机构运营居家社区养老服务设施，并签订运营合同"⟩
theorem rule_31f37b2dcf2a_13 (e : Evidence) :
    review check_31f37b2dcf2a_13 e = .allowed ↔ established check_31f37b2dcf2a_13 e :=
  established_iff check_31f37b2dcf2a_13 e
example : tests check_31f37b2dcf2a_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
