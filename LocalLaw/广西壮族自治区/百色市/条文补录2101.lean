import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第八条（节选）　市、流域内县（市、区）人民政府可以根据右江流域水污染防治和水生态保护的需要，引导和支持传统渔民转产转业、退捕上岸，并在住房安置、就业培训、社会保障、资金补助等方面予以扶持。
许可条件与依据
-/
def check_61ffad8d2e7d_8 : Rule := ⟨.may, none, some "市、流域内县（市、区）人民政府", .basis "根据右江流域水污染防治和水生态保护的需要", "引导和支持传统渔民转产转业、退捕上岸，并在住房安置、就业培训、社会保障、资金补助等方面予以扶持"⟩
theorem rule_61ffad8d2e7d_8 (e : Evidence) :
    review check_61ffad8d2e7d_8 e = .allowed ↔ established check_61ffad8d2e7d_8 e :=
  established_iff check_61ffad8d2e7d_8 e
example : tests check_61ffad8d2e7d_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第二十七条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_a34a827487c2_27 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_a34a827487c2_27 (e : Evidence) :
    review check_a34a827487c2_27 e = .allowed ↔ established check_a34a827487c2_27 e :=
  established_iff check_a34a827487c2_27 e
example : tests check_a34a827487c2_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
