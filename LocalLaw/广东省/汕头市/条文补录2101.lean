import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第二十七条（节选）　市、区（县）人民政府可以通过资金补助、风险补偿、创业投资引导等方式，鼓励、支持商业银行增加对专利技术产业化项目的信贷投入，引导金融、保险机构开展专利质押融资、专利保险等金融业务。
许可条件与方式
-/
def check_6ee21cddb671_27 : Rule := ⟨.may, none, some "市、区（县）人民政府", .method "通过资金补助、风险补偿、创业投资引导等方式", "鼓励、支持商业银行增加对专利技术产业化项目的信贷投入，引导金融、保险机构开展专利质押融资、专利保险等金融业务"⟩
theorem rule_6ee21cddb671_27 (e : Evidence) :
    review check_6ee21cddb671_27 e = .allowed ↔ established check_6ee21cddb671_27 e :=
  established_iff check_6ee21cddb671_27 e
example : tests check_6ee21cddb671_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第十六条（节选）　主任会议可以委托常务委员会办事机构、工作机构起草议案草案，并经主任会议决定向常务委员会会议作说明。
许可条件与完整事项
-/
def check_bc010170df86_16 : Rule := ⟨.may, none, some "主任会议", .none, "委托常务委员会办事机构、工作机构起草议案草案，并经主任会议决定向常务委员会会议作说明"⟩
theorem rule_bc010170df86_16 (e : Evidence) :
    review check_bc010170df86_16 e = .allowed ↔ established check_bc010170df86_16 e :=
  established_iff check_bc010170df86_16 e
example : tests check_bc010170df86_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第四十四条（节选）　主任会议可以向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议。
许可条件与完整事项
-/
def check_bc010170df86_44 : Rule := ⟨.may, none, some "主任会议", .none, "向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议"⟩
theorem rule_bc010170df86_44 (e : Evidence) :
    review check_bc010170df86_44 e = .allowed ↔ established check_bc010170df86_44 e :=
  established_iff check_bc010170df86_44 e
example : tests check_bc010170df86_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第十五条（节选）　市、区（县）级河长根据省有关规定，可以签发河长令。
许可条件与完整事项
-/
def check_41ed45dc8920_15 : Rule := ⟨.may, some "市、区（县）级河长根据省有关规定", none, .none, "签发河长令"⟩
theorem rule_41ed45dc8920_15 (e : Evidence) :
    review check_41ed45dc8920_15 e = .allowed ↔ established check_41ed45dc8920_15 e :=
  established_iff check_41ed45dc8920_15 e
example : tests check_41ed45dc8920_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第三十条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后，再向常务委员会提出。
许可条件与完整事项
-/
def check_93fd6904b1ab_30 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, .none, "建议提案人修改完善后，再向常务委员会提出"⟩
theorem rule_93fd6904b1ab_30 (e : Evidence) :
    review check_93fd6904b1ab_30 e = .allowed ↔ established check_93fd6904b1ab_30 e :=
  established_iff check_93fd6904b1ab_30 e
example : tests check_93fd6904b1ab_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《汕头市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd
原文节选
第七条（节选）　市人民政府可以组织荣誉市民开展调查研究、专题研讨、决策咨询等活动，以充分发挥其作用。
许可条件与完整事项
-/
def check_86be86dab0b2_7 : Rule := ⟨.may, none, some "市人民政府", .none, "组织荣誉市民开展调查研究、专题研讨、决策咨询等活动，以充分发挥其作用"⟩
theorem rule_86be86dab0b2_7 (e : Evidence) :
    review check_86be86dab0b2_7 e = .allowed ↔ established check_86be86dab0b2_7 e :=
  established_iff check_86be86dab0b2_7 e
example : tests check_86be86dab0b2_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第二十四条（节选）　青年志愿服务组织可以根据青年志愿服务活动的风险程度，为青年志愿者办理相应的人身、财产保险。
许可条件与完整事项
-/
def check_5c67d4ab7ea2_24 : Rule := ⟨.may, none, some "青年志愿服务组织", .none, "根据青年志愿服务活动的风险程度，为青年志愿者办理相应的人身、财产保险"⟩
theorem rule_5c67d4ab7ea2_24 (e : Evidence) :
    review check_5c67d4ab7ea2_24 e = .allowed ↔ established check_5c67d4ab7ea2_24 e :=
  established_iff check_5c67d4ab7ea2_24 e
example : tests check_5c67d4ab7ea2_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
