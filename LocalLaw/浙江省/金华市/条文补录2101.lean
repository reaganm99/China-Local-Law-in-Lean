import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第二十八条（节选）　有关专门委员会审议地方性法规案时，可以邀请提案人、其他专门委员会的成员、常务委员会有关工作委员会的工作人员列席会议，发表意见。
许可条件与完整事项
-/
def check_9b09218cc756_28 : Rule := ⟨.may, some "有关专门委员会审议地方性法规案时", none, .none, "邀请提案人、其他专门委员会的成员、常务委员会有关工作委员会的工作人员列席会议，发表意见"⟩
theorem rule_9b09218cc756_28 (e : Evidence) :
    review check_9b09218cc756_28 e = .allowed ↔ established check_9b09218cc756_28 e :=
  established_iff check_9b09218cc756_28 e
example : tests check_9b09218cc756_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第十三条（节选）　临时停车场、单位自用停车场向社会开放的，可以合理收取停车费用，并公开收费标准。
许可条件与完整事项
-/
def check_51bfe6fd98bd_13 : Rule := ⟨.may, some "临时停车场、单位自用停车场向社会开放的", none, .none, "合理收取停车费用，并公开收费标准"⟩
theorem rule_51bfe6fd98bd_13 (e : Evidence) :
    review check_51bfe6fd98bd_13 e = .allowed ↔ established check_51bfe6fd98bd_13 e :=
  established_iff check_51bfe6fd98bd_13 e
example : tests check_51bfe6fd98bd_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第十八条（节选）　文化和旅游等主管部门可以约谈未依法履行保护义务的保护责任人，督促其依法履行职责。
许可条件与完整事项
-/
def check_c75a32c3a4b7_18 : Rule := ⟨.may, none, some "文化和旅游等主管部门", .none, "约谈未依法履行保护义务的保护责任人，督促其依法履行职责"⟩
theorem rule_c75a32c3a4b7_18 (e : Evidence) :
    review check_c75a32c3a4b7_18 e = .allowed ↔ established check_c75a32c3a4b7_18 e :=
  established_iff check_c75a32c3a4b7_18 e
example : tests check_c75a32c3a4b7_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
