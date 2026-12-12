import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第十一条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市协同制定地方性法规。
许可条件与完整事项
-/
def check_f3155e3327e6_11 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与其他设区的市协同制定地方性法规"⟩
theorem rule_f3155e3327e6_11 (e : Evidence) :
    review check_f3155e3327e6_11 e = .allowed ↔ established check_f3155e3327e6_11 e :=
  established_iff check_f3155e3327e6_11 e
example : tests check_f3155e3327e6_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第十九条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_f3155e3327e6_19 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_f3155e3327e6_19 (e : Evidence) :
    review check_f3155e3327e6_19 e = .allowed ↔ established check_f3155e3327e6_19 e :=
  established_iff check_f3155e3327e6_19 e
example : tests check_f3155e3327e6_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
