import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第六条（节选）　市人民代表大会常务委员会根据区域协调发展的需要，可以与相邻市建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_ed2baa808c77_6 : Rule := ⟨.may, some "市人民代表大会常务委员会根据区域协调发展的需要", none, .none, "与相邻市建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_ed2baa808c77_6 (e : Evidence) :
    review check_ed2baa808c77_6 e = .allowed ↔ established check_ed2baa808c77_6 e :=
  established_iff check_ed2baa808c77_6 e
example : tests check_ed2baa808c77_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第二十四条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_ed2baa808c77_24 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_ed2baa808c77_24 (e : Evidence) :
    review check_ed2baa808c77_24 e = .allowed ↔ established check_ed2baa808c77_24 e :=
  established_iff check_ed2baa808c77_24 e
example : tests check_ed2baa808c77_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第二十九条（节选）　文物行政主管部门可以对工业遗产名录中的非物质工业遗产确定传承人，指导、支持其开展传承、传播活动。
许可条件与完整事项
-/
def check_3914d4ff0e53_29 : Rule := ⟨.may, none, some "文物行政主管部门", .none, "对工业遗产名录中的非物质工业遗产确定传承人，指导、支持其开展传承、传播活动"⟩
theorem rule_3914d4ff0e53_29 (e : Evidence) :
    review check_3914d4ff0e53_29 e = .allowed ↔ established check_3914d4ff0e53_29 e :=
  established_iff check_3914d4ff0e53_29 e
example : tests check_3914d4ff0e53_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
