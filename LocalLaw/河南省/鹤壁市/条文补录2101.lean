import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第十条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_5839faa4836e_10 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_5839faa4836e_10 (e : Evidence) :
    review check_5839faa4836e_10 e = .allowed ↔ established check_5839faa4836e_10 e :=
  established_iff check_5839faa4836e_10 e
example : tests check_5839faa4836e_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第二十四条（节选）　有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_5839faa4836e_24 : Rule := ⟨.may, some "有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_5839faa4836e_24 (e : Evidence) :
    review check_5839faa4836e_24 e = .allowed ↔ established check_5839faa4836e_24 e :=
  established_iff check_5839faa4836e_24 e
example : tests check_5839faa4836e_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第四十条（节选）　根据需要，可以要求有关机关、组织派人说明情况。
许可条件与完整事项
-/
def check_5839faa4836e_40 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派人说明情况"⟩
theorem rule_5839faa4836e_40 (e : Evidence) :
    review check_5839faa4836e_40 e = .allowed ↔ established check_5839faa4836e_40 e :=
  established_iff check_5839faa4836e_40 e
example : tests check_5839faa4836e_40 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
