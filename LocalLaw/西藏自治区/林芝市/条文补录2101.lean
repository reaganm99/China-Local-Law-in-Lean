import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第十八条（节选）　主任会议根据工作需要，可以委托常务委员会工作机构、办事机构拟订议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_31051b4ec6b7_18 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会工作机构、办事机构拟订议案草案，并向常务委员会会议作说明"⟩
theorem rule_31051b4ec6b7_18 (e : Evidence) :
    review check_31051b4ec6b7_18 e = .allowed ↔ established check_31051b4ec6b7_18 e :=
  established_iff check_31051b4ec6b7_18 e
example : tests check_31051b4ec6b7_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第四十二条（节选）　常务委员会会议可以对市人民政府的民生实事项目进行人大代表票决制。
许可条件与完整事项
-/
def check_31051b4ec6b7_42 : Rule := ⟨.may, none, some "常务委员会会议", .none, "对市人民政府的民生实事项目进行人大代表票决制"⟩
theorem rule_31051b4ec6b7_42 (e : Evidence) :
    review check_31051b4ec6b7_42 e = .allowed ↔ established check_31051b4ec6b7_42 e :=
  established_iff check_31051b4ec6b7_42 e
example : tests check_31051b4ec6b7_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第三十一条（节选）　市人大有关专门委员会会议审议代表提出的议案时，可以邀请提案人或领衔提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_bbf407120c28_31 : Rule := ⟨.may, some "市人大有关专门委员会会议审议代表提出的议案时", none, .none, "邀请提案人或领衔提案人列席会议，发表意见"⟩
theorem rule_bbf407120c28_31 (e : Evidence) :
    review check_bbf407120c28_31 e = .allowed ↔ established check_bbf407120c28_31 e :=
  established_iff check_bbf407120c28_31 e
example : tests check_bbf407120c28_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第十八条（节选）　市人民代表大会专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_50e926db5f3d_18 : Rule := ⟨.may, some "市人民代表大会专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_50e926db5f3d_18 (e : Evidence) :
    review check_50e926db5f3d_18 e = .allowed ↔ established check_50e926db5f3d_18 e :=
  established_iff check_50e926db5f3d_18 e
example : tests check_50e926db5f3d_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第二十九条（节选）　常务委员会主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后，再向市人民代表大会常务委员会提出。
许可条件与完整事项
-/
def check_50e926db5f3d_29 : Rule := ⟨.may, some "常务委员会主任会议认为法规案有重大问题需要进一步研究的", none, .none, "建议提案人修改完善后，再向市人民代表大会常务委员会提出"⟩
theorem rule_50e926db5f3d_29 (e : Evidence) :
    review check_50e926db5f3d_29 e = .allowed ↔ established check_50e926db5f3d_29 e :=
  established_iff check_50e926db5f3d_29 e
example : tests check_50e926db5f3d_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
