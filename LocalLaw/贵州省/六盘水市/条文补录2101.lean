import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第十八条（节选）　有关专门委员会审议法规案时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_d653614b330a_18 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_d653614b330a_18 (e : Evidence) :
    review check_d653614b330a_18 e = .allowed ↔ established check_d653614b330a_18 e :=
  established_iff check_d653614b330a_18 e
example : tests check_d653614b330a_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第二十七条（节选）　任何单位和个人有权对海绵城市建设管理工作提出意见建议，对破坏海绵城市设施的行为进行劝阻、投诉和举报。
行使条件与完整事项
-/
def check_e478f5c14a75_27 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对海绵城市建设管理工作提出意见建议，对破坏海绵城市设施的行为进行劝阻、投诉和举报"⟩
theorem rule_e478f5c14a75_27 (e : Evidence) :
    review check_e478f5c14a75_27 e = .entitled ↔ established check_e478f5c14a75_27 e :=
  established_iff check_e478f5c14a75_27 e
example : tests check_e478f5c14a75_27 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

end LocalLaw.Supplement
