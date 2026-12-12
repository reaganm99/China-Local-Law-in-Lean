import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第六条（节选）　村（居）民委员会可以依法召集村（居）民会议，制定完善农村人居环境治理方面的村规民约、居民公约，监督村（居）民保持环境卫生，开展人居环境治理。
许可条件与完整事项
-/
def check_e94d9ca5beb4_6 : Rule := ⟨.may, none, some "村（居）民委员会", .none, "依法召集村（居）民会议，制定完善农村人居环境治理方面的村规民约、居民公约，监督村（居）民保持环境卫生，开展人居环境治理"⟩
theorem rule_e94d9ca5beb4_6 (e : Evidence) :
    review check_e94d9ca5beb4_6 e = .allowed ↔ established check_e94d9ca5beb4_6 e :=
  established_iff check_e94d9ca5beb4_6 e
example : tests check_e94d9ca5beb4_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第三十八条（节选）　有关的专门委员会可以提出审议意见，印发常务委员会会议。
许可条件与完整事项
-/
def check_6fd0924362eb_38 : Rule := ⟨.may, none, some "有关的专门委员会", .none, "提出审议意见，印发常务委员会会议"⟩
theorem rule_6fd0924362eb_38 (e : Evidence) :
    review check_6fd0924362eb_38 e = .allowed ↔ established check_6fd0924362eb_38 e :=
  established_iff check_6fd0924362eb_38 e
example : tests check_6fd0924362eb_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第七条（节选）　任何单位和个人有权按照法律、法规的规定，参与城乡规划制定、修改、实施和监督检查，提出意见和建议。
行使条件与依据
-/
def check_adfa622165bf_7 : Rule := ⟨.right, none, some "任何单位和个人", .basis "按照法律、法规的规定", "参与城乡规划制定、修改、实施和监督检查，提出意见和建议"⟩
theorem rule_adfa622165bf_7 (e : Evidence) :
    review check_adfa622165bf_7 e = .entitled ↔ established check_adfa622165bf_7 e :=
  established_iff check_adfa622165bf_7 e
example : tests check_adfa622165bf_7 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第五十六条（节选）　市、县人民政府城乡规划主管部门和镇、乡人民政府可以与供水、供电、供气、广电、输油和建设工程勘察、设计、施工、监理单位建立行政执法协助机制，规定制止违法建设行为的具体措施。
许可条件与完整事项
-/
def check_adfa622165bf_56 : Rule := ⟨.may, none, some "市、县人民政府城乡规划主管部门和镇、乡人民政府", .none, "与供水、供电、供气、广电、输油和建设工程勘察、设计、施工、监理单位建立行政执法协助机制，规定制止违法建设行为的具体措施"⟩
theorem rule_adfa622165bf_56 (e : Evidence) :
    review check_adfa622165bf_56 e = .allowed ↔ established check_adfa622165bf_56 e :=
  established_iff check_adfa622165bf_56 e
example : tests check_adfa622165bf_56 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第三十二条（节选）　市、区县人民政府可以根据城市管理需要，在城市景观水域划定禁钓（捕）区，并设置禁钓（捕）标志。
许可条件与依据
-/
def check_97d3876da6a5_32 : Rule := ⟨.may, none, some "市、区县人民政府", .basis "根据城市管理需要", "在城市景观水域划定禁钓（捕）区，并设置禁钓（捕）标志"⟩
theorem rule_97d3876da6a5_32 (e : Evidence) :
    review check_97d3876da6a5_32 e = .allowed ↔ established check_97d3876da6a5_32 e :=
  established_iff check_97d3876da6a5_32 e
example : tests check_97d3876da6a5_32 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第四十一条（节选）　物业服务人可以根据业主的委托提供物业服务合同约定以外的服务项目，服务报酬由双方约定。
许可条件与完整事项
-/
def check_f8d46ccd85fa_41 : Rule := ⟨.may, none, some "物业服务人", .none, "根据业主的委托提供物业服务合同约定以外的服务项目，服务报酬由双方约定"⟩
theorem rule_f8d46ccd85fa_41 (e : Evidence) :
    review check_f8d46ccd85fa_41 e = .allowed ↔ established check_f8d46ccd85fa_41 e :=
  established_iff check_f8d46ccd85fa_41 e
example : tests check_f8d46ccd85fa_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第九条（节选）　市、仁寿县人民政府可以对在黑龙滩水库生态环境保护工作中做出突出成绩的单位和个人，按照规定给予表彰。
许可条件与完整事项
-/
def check_1b8df62c3d2f_9 : Rule := ⟨.may, none, some "市、仁寿县人民政府", .none, "对在黑龙滩水库生态环境保护工作中做出突出成绩的单位和个人，按照规定给予表彰"⟩
theorem rule_1b8df62c3d2f_9 (e : Evidence) :
    review check_1b8df62c3d2f_9 e = .allowed ↔ established check_1b8df62c3d2f_9 e :=
  established_iff check_1b8df62c3d2f_9 e
example : tests check_1b8df62c3d2f_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
