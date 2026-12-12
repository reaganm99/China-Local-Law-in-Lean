import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第四十二条（节选）　有关的专门委员会审议法规案时，可以邀请提案人、其他专门委员会的成员、常务委员会有关工作委员会的工作人员列席会议，发表意见。
许可条件与完整事项
-/
def check_90be3d8a3bbb_42 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请提案人、其他专门委员会的成员、常务委员会有关工作委员会的工作人员列席会议，发表意见"⟩
theorem rule_90be3d8a3bbb_42 (e : Evidence) :
    review check_90be3d8a3bbb_42 e = .allowed ↔ established check_90be3d8a3bbb_42 e :=
  established_iff check_90be3d8a3bbb_42 e
example : tests check_90be3d8a3bbb_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第二十四条（节选）　各级文明行为促进工作主管部门和单位可以聘请文明行为义务协管员、监督员，协助做好文明行为宣传教育、公共秩序维护和不文明行为制止、纠正等工作。
许可条件与完整事项
-/
def check_13543cb89a2a_24 : Rule := ⟨.may, none, some "各级文明行为促进工作主管部门和单位", .none, "聘请文明行为义务协管员、监督员，协助做好文明行为宣传教育、公共秩序维护和不文明行为制止、纠正等工作"⟩
theorem rule_13543cb89a2a_24 (e : Evidence) :
    review check_13543cb89a2a_24 e = .allowed ↔ established check_13543cb89a2a_24 e :=
  established_iff check_13543cb89a2a_24 e
example : tests check_13543cb89a2a_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第八条（节选）　物业管理行政主管部门、居（村）民委员会、建设单位、业主大会和业主委员会、物业服务企业可以委托物业服务第三方评估机构，开展物业项目承接查验、物业服务费用测算、物业服务质量评估等活动。
许可条件与完整事项
-/
def check_1e496df3e292_8 : Rule := ⟨.may, none, some "物业管理行政主管部门、居（村）民委员会、建设单位、业主大会和业主委员会、物业服务企业", .none, "委托物业服务第三方评估机构，开展物业项目承接查验、物业服务费用测算、物业服务质量评估等活动"⟩
theorem rule_1e496df3e292_8 (e : Evidence) :
    review check_1e496df3e292_8 e = .allowed ↔ established check_1e496df3e292_8 e :=
  established_iff check_1e496df3e292_8 e
example : tests check_1e496df3e292_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第十八条（节选）　业主可以书面委托的形式，约定由其推选的业主代表在一定期限内代其行使共同管理权，具体委托内容、期限、权限和程序由业主大会议事规则规定。
许可条件与完整事项
-/
def check_1e496df3e292_18 : Rule := ⟨.may, none, some "业主", .none, "书面委托的形式，约定由其推选的业主代表在一定期限内代其行使共同管理权，具体委托内容、期限、权限和程序由业主大会议事规则规定"⟩
theorem rule_1e496df3e292_18 (e : Evidence) :
    review check_1e496df3e292_18 e = .allowed ↔ established check_1e496df3e292_18 e :=
  established_iff check_1e496df3e292_18 e
example : tests check_1e496df3e292_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
