import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第十六条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_ccda66aa0b63_16 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_ccda66aa0b63_16 (e : Evidence) :
    review check_ccda66aa0b63_16 e = .allowed ↔ established check_ccda66aa0b63_16 e :=
  established_iff check_ccda66aa0b63_16 e
example : tests check_ccda66aa0b63_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第六十七条（节选）　经业主共同决定，可以用于电梯、屋顶、外墙、无障碍设施等共有部分的维修、更新和改造。
许可条件与完整事项
-/
def check_e39cb1f0f207_67 : Rule := ⟨.may, some "经业主共同决定", none, .none, "用于电梯、屋顶、外墙、无障碍设施等共有部分的维修、更新和改造"⟩
theorem rule_e39cb1f0f207_67 (e : Evidence) :
    review check_e39cb1f0f207_67 e = .allowed ↔ established check_e39cb1f0f207_67 e :=
  established_iff check_e39cb1f0f207_67 e
example : tests check_e39cb1f0f207_67 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
