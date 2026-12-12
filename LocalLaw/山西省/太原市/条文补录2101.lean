import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第十条（节选）　市、县（市、区）人民政府及其部门可以将专业性、技术性较强并适宜由科技服务机构和组织开展的工作，委托有条件的科技服务机构和组织办理。
许可条件与完整事项
-/
def check_c37173d4ef99_10 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其部门", .none, "将专业性、技术性较强并适宜由科技服务机构和组织开展的工作，委托有条件的科技服务机构和组织办理"⟩
theorem rule_c37173d4ef99_10 (e : Evidence) :
    review check_c37173d4ef99_10 e = .allowed ↔ established check_c37173d4ef99_10 e :=
  established_iff check_c37173d4ef99_10 e
example : tests check_c37173d4ef99_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第八条（节选）　集会、游行、示威要求解决具体问题的，主管机关可以通知有关单位同集会、游行、示威的负责人协商解决，并可将申请举行的时间推迟五日。
许可条件与完整事项
-/
def check_833d1365f39a_8 : Rule := ⟨.may, some "集会、游行、示威要求解决具体问题的", some "主管机关", .none, "通知有关单位同集会、游行、示威的负责人协商解决，并可将申请举行的时间推迟五日"⟩
theorem rule_833d1365f39a_8 (e : Evidence) :
    review check_833d1365f39a_8 e = .allowed ↔ established check_833d1365f39a_8 e :=
  established_iff check_833d1365f39a_8 e
example : tests check_833d1365f39a_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第四十七条（节选）　市人民政府相关部门可以结合实际选派设计、施工、监理等专业技术人员协助县（市、区）规范和引导农村自建房建设，开展农村自建房建设相关讲座和技术培训。
许可条件与完整事项
-/
def check_76cfd516c917_47 : Rule := ⟨.may, none, some "市人民政府相关部门", .none, "结合实际选派设计、施工、监理等专业技术人员协助县（市、区）规范和引导农村自建房建设，开展农村自建房建设相关讲座和技术培训"⟩
theorem rule_76cfd516c917_47 (e : Evidence) :
    review check_76cfd516c917_47 e = .allowed ↔ established check_76cfd516c917_47 e :=
  established_iff check_76cfd516c917_47 e
example : tests check_76cfd516c917_47 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第二十一条（节选）　市、县（市、区）人民代表大会常务委员会可以依托街道办事处、乡（镇）人民政府、居（村）民委员会建立代表联络站（点）、基层立法联系点，加强与居民联系。
许可条件与完整事项
-/
def check_d8e921adfebe_21 : Rule := ⟨.may, none, some "市、县（市、区）人民代表大会常务委员会", .none, "依托街道办事处、乡（镇）人民政府、居（村）民委员会建立代表联络站（点）、基层立法联系点，加强与居民联系"⟩
theorem rule_d8e921adfebe_21 (e : Evidence) :
    review check_d8e921adfebe_21 e = .allowed ↔ established check_d8e921adfebe_21 e :=
  established_iff check_d8e921adfebe_21 e
example : tests check_d8e921adfebe_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第三十八条（节选）　居（村）民委员会可以依托社区综合服务设施建立志愿者服务站点，搭建志愿者、服务对象和服务项目对接平台，开展以家政服务、文体活动、心理疏导、医疗保健、法律服务、交通安全宣传教育等为主要服务内容的社区志愿服务。
许可条件与完整事项
-/
def check_d8e921adfebe_38 : Rule := ⟨.may, none, some "居（村）民委员会", .none, "依托社区综合服务设施建立志愿者服务站点，搭建志愿者、服务对象和服务项目对接平台，开展以家政服务、文体活动、心理疏导、医疗保健、法律服务、交通安全宣传教育等为主要服务内容的社区志愿服务"⟩
theorem rule_d8e921adfebe_38 (e : Evidence) :
    review check_d8e921adfebe_38 e = .allowed ↔ established check_d8e921adfebe_38 e :=
  established_iff check_d8e921adfebe_38 e
example : tests check_d8e921adfebe_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第四十七条（节选）　县（市、区）人民政府在公开招聘街道办事处、乡（镇）人民政府事业单位工作人员时，可以按照国家、省、市相关规定设置一定数量的村（社区）工作者专门岗位，用于定向招聘。
许可条件与完整事项
-/
def check_d8e921adfebe_47 : Rule := ⟨.may, some "县（市、区）人民政府在公开招聘街道办事处、乡（镇）人民政府事业单位工作人员时", none, .none, "按照国家、省、市相关规定设置一定数量的村（社区）工作者专门岗位，用于定向招聘"⟩
theorem rule_d8e921adfebe_47 (e : Evidence) :
    review check_d8e921adfebe_47 e = .allowed ↔ established check_d8e921adfebe_47 e :=
  established_iff check_d8e921adfebe_47 e
example : tests check_d8e921adfebe_47 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第四十八条（节选）　社区居民委员会可以组织社区居民对供水、供电、供气、环境卫生、园林绿化等公共服务单位的服务情况进行评议，并反馈评议意见。
许可条件与完整事项
-/
def check_d8e921adfebe_48 : Rule := ⟨.may, none, some "社区居民委员会", .none, "组织社区居民对供水、供电、供气、环境卫生、园林绿化等公共服务单位的服务情况进行评议，并反馈评议意见"⟩
theorem rule_d8e921adfebe_48 (e : Evidence) :
    review check_d8e921adfebe_48 e = .allowed ↔ established check_d8e921adfebe_48 e :=
  established_iff check_d8e921adfebe_48 e
example : tests check_d8e921adfebe_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第二十九条（节选）　市城市管理主管部门可以通过与地下管线产权单位、地下管线管理单位协商，创新地下管线共同维护管理模式，提高城市地下管线维护管理水平。
许可条件与完整事项
-/
def check_95e8e9156565_29 : Rule := ⟨.may, none, some "市城市管理主管部门", .none, "通过与地下管线产权单位、地下管线管理单位协商，创新地下管线共同维护管理模式，提高城市地下管线维护管理水平"⟩
theorem rule_95e8e9156565_29 (e : Evidence) :
    review check_95e8e9156565_29 e = .allowed ↔ established check_95e8e9156565_29 e :=
  established_iff check_95e8e9156565_29 e
example : tests check_95e8e9156565_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第十二条（节选）　城市人民政府可以根据城市经济、社会和环境协调发展的需要，对城市总体规划进行局部调整，报同级人民代表大会常务委员会和原批准机关备案；
许可条件与依据
-/
def check_177735afc76c_12 : Rule := ⟨.may, none, some "城市人民政府", .basis "根据城市经济、社会和环境协调发展的需要", "对城市总体规划进行局部调整，报同级人民代表大会常务委员会和原批准机关备案"⟩
theorem rule_177735afc76c_12 (e : Evidence) :
    review check_177735afc76c_12 e = .allowed ↔ established check_177735afc76c_12 e :=
  established_iff check_177735afc76c_12 e
example : tests check_177735afc76c_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第三十四条（节选）　客运出租汽车管理机构执法人员实施监督检查时，可以向有关单位和个人了解情况，查阅、复制有关资料。
许可条件与完整事项
-/
def check_3d90e3285a65_34 : Rule := ⟨.may, some "客运出租汽车管理机构执法人员实施监督检查时", none, .none, "向有关单位和个人了解情况，查阅、复制有关资料"⟩
theorem rule_3d90e3285a65_34 (e : Evidence) :
    review check_3d90e3285a65_34 e = .allowed ↔ established check_3d90e3285a65_34 e :=
  established_iff check_3d90e3285a65_34 e
example : tests check_3d90e3285a65_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第二十三条（节选）　市、县（市、区）人民政府可以根据大气环境质量状况，确定并公布高排放非道路移动机械目录以及禁用区域。
许可条件与依据
-/
def check_6ba9e0822b7a_23 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .basis "根据大气环境质量状况", "确定并公布高排放非道路移动机械目录以及禁用区域"⟩
theorem rule_6ba9e0822b7a_23 (e : Evidence) :
    review check_6ba9e0822b7a_23 e = .allowed ↔ established check_6ba9e0822b7a_23 e :=
  established_iff check_6ba9e0822b7a_23 e
example : tests check_6ba9e0822b7a_23 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第五条（节选）　法律援助机构可以根据交通事故、劳动仲裁、医疗纠纷、社会抚养、农民工维权等工作实际需要，设立相应的法律援助工作站；
许可条件与依据
-/
def check_7b021c09fea8_5 : Rule := ⟨.may, none, some "法律援助机构", .basis "根据交通事故、劳动仲裁、医疗纠纷、社会抚养、农民工维权等工作实际需要", "设立相应的法律援助工作站"⟩
theorem rule_7b021c09fea8_5 (e : Evidence) :
    review check_7b021c09fea8_5 e = .allowed ↔ established check_7b021c09fea8_5 e :=
  established_iff check_7b021c09fea8_5 e
example : tests check_7b021c09fea8_5 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第六条（节选）　业主委员会、开发建设单位、物业服务企业可以依照约定委托物业服务第三方评估机构，开展物业项目交接和查验、物业服务标准、调价费用测算、消防安全和物业服务质量评估等活动。
许可条件与完整事项
-/
def check_a9475638fdb3_6 : Rule := ⟨.may, none, some "业主委员会、开发建设单位、物业服务企业", .none, "依照约定委托物业服务第三方评估机构，开展物业项目交接和查验、物业服务标准、调价费用测算、消防安全和物业服务质量评估等活动"⟩
theorem rule_a9475638fdb3_6 (e : Evidence) :
    review check_a9475638fdb3_6 e = .allowed ↔ established check_a9475638fdb3_6 e :=
  established_iff check_a9475638fdb3_6 e
example : tests check_a9475638fdb3_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第二十条（节选）　科研单位、大专院校、高新技术企业可以按照国家有关规定，采取股份制、合资合作、发行债券等多种形式筹集研究开发资金。
许可条件与依据
-/
def check_7aa0757f96b2_20 : Rule := ⟨.may, none, some "科研单位、大专院校、高新技术企业", .basis "按照国家有关规定", "采取股份制、合资合作、发行债券等多种形式筹集研究开发资金"⟩
theorem rule_7aa0757f96b2_20 (e : Evidence) :
    review check_7aa0757f96b2_20 e = .allowed ↔ established check_7aa0757f96b2_20 e :=
  established_iff check_7aa0757f96b2_20 e
example : tests check_7aa0757f96b2_20 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第十二条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以同周边设区的市协同制定地方性法规。
许可条件与完整事项
-/
def check_ed9f88aacf0d_12 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "同周边设区的市协同制定地方性法规"⟩
theorem rule_ed9f88aacf0d_12 (e : Evidence) :
    review check_ed9f88aacf0d_12 e = .allowed ↔ established check_ed9f88aacf0d_12 e :=
  established_iff check_ed9f88aacf0d_12 e
example : tests check_ed9f88aacf0d_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第七十六条（节选）　市人民代表大会常务委员会根据工作需要，可以建立立法研究咨询基地、立法咨询库，推动形成地方立法工作合力。
许可条件与完整事项
-/
def check_ed9f88aacf0d_76 : Rule := ⟨.may, some "市人民代表大会常务委员会根据工作需要", none, .none, "建立立法研究咨询基地、立法咨询库，推动形成地方立法工作合力"⟩
theorem rule_ed9f88aacf0d_76 (e : Evidence) :
    review check_ed9f88aacf0d_76 e = .allowed ↔ established check_ed9f88aacf0d_76 e :=
  established_iff check_ed9f88aacf0d_76 e
example : tests check_ed9f88aacf0d_76 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
