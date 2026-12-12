import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第二十四条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_cc8a510eee99_24 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_cc8a510eee99_24 (e : Evidence) :
    review check_cc8a510eee99_24 e = .allowed ↔ established check_cc8a510eee99_24 e :=
  established_iff check_cc8a510eee99_24 e
example : tests check_cc8a510eee99_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第四十条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_cc8a510eee99_40 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_cc8a510eee99_40 (e : Evidence) :
    review check_cc8a510eee99_40 e = .allowed ↔ established check_cc8a510eee99_40 e :=
  established_iff check_cc8a510eee99_40 e
example : tests check_cc8a510eee99_40 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第六十六条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目；
许可条件与完整事项
-/
def check_cc8a510eee99_66 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_cc8a510eee99_66 (e : Evidence) :
    review check_cc8a510eee99_66 e = .allowed ↔ established check_cc8a510eee99_66 e :=
  established_iff check_cc8a510eee99_66 e
example : tests check_cc8a510eee99_66 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第十三条（节选）　业主大会和业主委员会、建设单位、物业服务企业可以委托物业服务第三方评估机构，开展物业项目承接查验、物业服务费用、物业服务质量评估等活动。
许可条件与完整事项
-/
def check_a896823fe225_13 : Rule := ⟨.may, none, some "业主大会和业主委员会、建设单位、物业服务企业", .none, "委托物业服务第三方评估机构，开展物业项目承接查验、物业服务费用、物业服务质量评估等活动"⟩
theorem rule_a896823fe225_13 (e : Evidence) :
    review check_a896823fe225_13 e = .allowed ↔ established check_a896823fe225_13 e :=
  established_iff check_a896823fe225_13 e
example : tests check_a896823fe225_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第十四条（节选）　物业管理区域内的业主可以成立业主大会，选举业主委员会。
许可条件与完整事项
-/
def check_a896823fe225_14 : Rule := ⟨.may, none, some "物业管理区域内的业主", .none, "成立业主大会，选举业主委员会"⟩
theorem rule_a896823fe225_14 (e : Evidence) :
    review check_a896823fe225_14 e = .allowed ↔ established check_a896823fe225_14 e :=
  established_iff check_a896823fe225_14 e
example : tests check_a896823fe225_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
