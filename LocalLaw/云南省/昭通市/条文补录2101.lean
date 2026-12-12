import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第九条（节选）　村（居）民委员会、村（居）民小组可以通过村规民约（居民公约）约定乡村清洁内容，制定乡村清洁管理制度。
许可条件与完整事项
-/
def check_27e85ef42534_9 : Rule := ⟨.may, none, some "村（居）民委员会、村（居）民小组", .none, "通过村规民约（居民公约）约定乡村清洁内容，制定乡村清洁管理制度"⟩
theorem rule_27e85ef42534_9 (e : Evidence) :
    review check_27e85ef42534_9 e = .allowed ↔ established check_27e85ef42534_9 e :=
  established_iff check_27e85ef42534_9 e
example : tests check_27e85ef42534_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第十九条（节选）　有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_c0867edde735_19 : Rule := ⟨.may, some "有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_c0867edde735_19 (e : Evidence) :
    review check_c0867edde735_19 e = .allowed ↔ established check_c0867edde735_19 e :=
  established_iff check_c0867edde735_19 e
example : tests check_c0867edde735_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
