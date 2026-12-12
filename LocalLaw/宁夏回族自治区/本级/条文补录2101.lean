import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第十五条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关工作报告发表意见。
许可条件与完整事项
-/
def check_86c365e18969_15 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关工作报告发表意见"⟩
theorem rule_86c365e18969_15 (e : Evidence) :
    review check_86c365e18969_15 e = .allowed ↔ established check_86c365e18969_15 e :=
  established_iff check_86c365e18969_15 e
example : tests check_86c365e18969_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第十七条（节选）　大会秘书处根据工作需要，可以设立若干工作机构。
许可条件与完整事项
-/
def check_86c365e18969_17 : Rule := ⟨.may, some "大会秘书处根据工作需要", none, .none, "设立若干工作机构"⟩
theorem rule_86c365e18969_17 (e : Evidence) :
    review check_86c365e18969_17 e = .allowed ↔ established check_86c365e18969_17 e :=
  established_iff check_86c365e18969_17 e
example : tests check_86c365e18969_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第十九条（节选）　大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_86c365e18969_19 : Rule := ⟨.may, none, some "大会全体会议", .none, "设旁听席"⟩
theorem rule_86c365e18969_19 (e : Evidence) :
    review check_86c365e18969_19 e = .allowed ↔ established check_86c365e18969_19 e :=
  established_iff check_86c365e18969_19 e
example : tests check_86c365e18969_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第六十五条（节选）　预备会议、主席团会议、代表团全体会议可以采用举手方式进行表决。
许可条件与完整事项
-/
def check_86c365e18969_65 : Rule := ⟨.may, none, some "预备会议、主席团会议、代表团全体会议", .none, "采用举手方式进行表决"⟩
theorem rule_86c365e18969_65 (e : Evidence) :
    review check_86c365e18969_65 e = .allowed ↔ established check_86c365e18969_65 e :=
  established_iff check_86c365e18969_65 e
example : tests check_86c365e18969_65 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
