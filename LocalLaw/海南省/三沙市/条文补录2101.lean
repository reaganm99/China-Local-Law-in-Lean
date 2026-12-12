import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第十六条（节选）　各管委会可以通过招标等方式，确定生活垃圾分类收集、运输、处置单位，签订收集、运输以及处置服务协议。
许可条件与方式
-/
def check_1ce80707bce2_16 : Rule := ⟨.may, none, some "各管委会", .method "通过招标等方式", "确定生活垃圾分类收集、运输、处置单位，签订收集、运输以及处置服务协议"⟩
theorem rule_1ce80707bce2_16 (e : Evidence) :
    review check_1ce80707bce2_16 e = .allowed ↔ established check_1ce80707bce2_16 e :=
  established_iff check_1ce80707bce2_16 e
example : tests check_1ce80707bce2_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
