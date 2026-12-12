import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第二十一条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_9a8ce6c14dde_21 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_9a8ce6c14dde_21 (e : Evidence) :
    review check_9a8ce6c14dde_21 e = .allowed ↔ established check_9a8ce6c14dde_21 e :=
  established_iff check_9a8ce6c14dde_21 e
example : tests check_9a8ce6c14dde_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第三十四条（节选）　市、旗区人民政府林业草原行政主管部门可以将库布其沙漠毛乌素沙地治理区域内符合条件的造林地块纳入国家巩固防沙治沙成果项目，采取延长管护期、补植补造、未成林地抚育等措施，巩固治理成果。
许可条件与完整事项
-/
def check_d1405020d9d6_34 : Rule := ⟨.may, none, some "市、旗区人民政府林业草原行政主管部门", .none, "将库布其沙漠毛乌素沙地治理区域内符合条件的造林地块纳入国家巩固防沙治沙成果项目，采取延长管护期、补植补造、未成林地抚育等措施，巩固治理成果"⟩
theorem rule_d1405020d9d6_34 (e : Evidence) :
    review check_d1405020d9d6_34 e = .allowed ↔ established check_d1405020d9d6_34 e :=
  established_iff check_d1405020d9d6_34 e
example : tests check_d1405020d9d6_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第三十七条（节选）　各级文明行为促进工作主管部门和单位可以从热心公益的人员中聘请文明行为义务协管员、监督员，协助做好文明行为宣传和不文明行为劝导工作，促进社会文明进步。
许可条件与完整事项
-/
def check_23258f84f155_37 : Rule := ⟨.may, none, some "各级文明行为促进工作主管部门和单位", .none, "从热心公益的人员中聘请文明行为义务协管员、监督员，协助做好文明行为宣传和不文明行为劝导工作，促进社会文明进步"⟩
theorem rule_23258f84f155_37 (e : Evidence) :
    review check_23258f84f155_37 e = .allowed ↔ established check_23258f84f155_37 e :=
  established_iff check_23258f84f155_37 e
example : tests check_23258f84f155_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第十三条（节选）　市、旗区人民政府根据实际情况，可以统一规划建设专家公寓、职工公寓。
许可条件与完整事项
-/
def check_031a5ec38e46_13 : Rule := ⟨.may, some "市、旗区人民政府根据实际情况", none, .none, "统一规划建设专家公寓、职工公寓"⟩
theorem rule_031a5ec38e46_13 (e : Evidence) :
    review check_031a5ec38e46_13 e = .allowed ↔ established check_031a5ec38e46_13 e :=
  established_iff check_031a5ec38e46_13 e
example : tests check_031a5ec38e46_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
