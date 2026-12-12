import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第六十一条（节选）　经主持人同意，可以适当延长发言时间。
许可条件与完整事项
-/
def check_b6a7b4277352_61 : Rule := ⟨.may, some "经主持人同意", none, .none, "适当延长发言时间"⟩
theorem rule_b6a7b4277352_61 (e : Evidence) :
    review check_b6a7b4277352_61 e = .allowed ↔ established check_b6a7b4277352_61 e :=
  established_iff check_b6a7b4277352_61 e
example : tests check_b6a7b4277352_61 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第十五条（节选）　市人民政府根据本市的实际情况和具体需要，可以对本行政区域内涉及城乡建设与管理、生态文明建设、历史文化保护、基层治理等四方面的具体行政管理事项制定规章。
许可条件与完整事项
-/
def check_832ca0ef4d41_15 : Rule := ⟨.may, some "市人民政府根据本市的实际情况和具体需要", none, .none, "对本行政区域内涉及城乡建设与管理、生态文明建设、历史文化保护、基层治理等四方面的具体行政管理事项制定规章"⟩
theorem rule_832ca0ef4d41_15 (e : Evidence) :
    review check_832ca0ef4d41_15 e = .allowed ↔ established check_832ca0ef4d41_15 e :=
  established_iff check_832ca0ef4d41_15 e
example : tests check_832ca0ef4d41_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第二十六条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_832ca0ef4d41_26 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_832ca0ef4d41_26 (e : Evidence) :
    review check_832ca0ef4d41_26 e = .allowed ↔ established check_832ca0ef4d41_26 e :=
  established_iff check_832ca0ef4d41_26 e
example : tests check_832ca0ef4d41_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第二十二条（节选）　市人民政府可以划定并公布高污染燃料禁燃区，并在禁燃区内划定禁煤区。
许可条件与完整事项
-/
def check_80641606b31d_22 : Rule := ⟨.may, none, some "市人民政府", .none, "划定并公布高污染燃料禁燃区，并在禁燃区内划定禁煤区"⟩
theorem rule_80641606b31d_22 (e : Evidence) :
    review check_80641606b31d_22 e = .allowed ↔ established check_80641606b31d_22 e :=
  established_iff check_80641606b31d_22 e
example : tests check_80641606b31d_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
