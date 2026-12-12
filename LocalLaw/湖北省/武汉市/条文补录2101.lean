import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第三十七条（节选）　风景区管委会可以根据保护景物、景观和安全、环境卫生方面的需要，对风景区内经营的商品、服务项目、食品加工方法以及使用的燃料、包装物等依法作出限制性规定。
许可条件与依据
-/
def check_423e666bec29_37 : Rule := ⟨.may, none, some "风景区管委会", .basis "根据保护景物、景观和安全、环境卫生方面的需要", "对风景区内经营的商品、服务项目、食品加工方法以及使用的燃料、包装物等依法作出限制性规定"⟩
theorem rule_423e666bec29_37 (e : Evidence) :
    review check_423e666bec29_37 e = .allowed ↔ established check_423e666bec29_37 e :=
  established_iff check_423e666bec29_37 e
example : tests check_423e666bec29_37 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第三十四条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会成员列席会议，发表意见。
许可条件与完整事项
-/
def check_e5f148387d01_34 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会成员列席会议，发表意见"⟩
theorem rule_e5f148387d01_34 (e : Evidence) :
    review check_e5f148387d01_34 e = .allowed ↔ established check_e5f148387d01_34 e :=
  established_iff check_e5f148387d01_34 e
example : tests check_e5f148387d01_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第五十二条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各区人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_e5f148387d01_52 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各区人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_e5f148387d01_52 (e : Evidence) :
    review check_e5f148387d01_52 e = .allowed ↔ established check_e5f148387d01_52 e :=
  established_iff check_e5f148387d01_52 e
example : tests check_e5f148387d01_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第十二条（节选）　人民调解委员会可以接受人民法院的委托，调解人民法院受理的民间纠纷案件；
许可条件与完整事项
-/
def check_48547aa4c076_12 : Rule := ⟨.may, none, some "人民调解委员会", .none, "接受人民法院的委托，调解人民法院受理的民间纠纷案件"⟩
theorem rule_48547aa4c076_12 (e : Evidence) :
    review check_48547aa4c076_12 e = .allowed ↔ established check_48547aa4c076_12 e :=
  established_iff check_48547aa4c076_12 e
example : tests check_48547aa4c076_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第十七条（节选）　设立人民调解委员会的单位和组织根据需要，可以从经司法行政部门培训考核合格的人民调解员中聘任首席人民调解员。
许可条件与完整事项
-/
def check_48547aa4c076_17 : Rule := ⟨.may, some "设立人民调解委员会的单位和组织根据需要", none, .none, "从经司法行政部门培训考核合格的人民调解员中聘任首席人民调解员"⟩
theorem rule_48547aa4c076_17 (e : Evidence) :
    review check_48547aa4c076_17 e = .allowed ↔ established check_48547aa4c076_17 e :=
  established_iff check_48547aa4c076_17 e
example : tests check_48547aa4c076_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第二十四条（节选）　跨地区、跨单位的民间纠纷经当事人同意，可以由当事人住所地、所在单位、纠纷发生地的人民调解委员会共同调解。
许可条件与完整事项
-/
def check_48547aa4c076_24 : Rule := ⟨.may, some "跨地区、跨单位的民间纠纷经当事人同意", none, .none, "由当事人住所地、所在单位、纠纷发生地的人民调解委员会共同调解"⟩
theorem rule_48547aa4c076_24 (e : Evidence) :
    review check_48547aa4c076_24 e = .allowed ↔ established check_48547aa4c076_24 e :=
  established_iff check_48547aa4c076_24 e
example : tests check_48547aa4c076_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第二十条（节选）　市、区人民政府可以通过补贴和其他激励措施，引导、支持养老服务组织设置家庭养老床位，安装必要的呼叫应答、信息传输和服务监控等设备，为老年人居家养老提供规范化、专业化照护服务。
许可条件与方式
-/
def check_44df46b30abd_20 : Rule := ⟨.may, none, some "市、区人民政府", .method "通过补贴和其他激励措施", "引导、支持养老服务组织设置家庭养老床位，安装必要的呼叫应答、信息传输和服务监控等设备，为老年人居家养老提供规范化、专业化照护服务"⟩
theorem rule_44df46b30abd_20 (e : Evidence) :
    review check_44df46b30abd_20 e = .allowed ↔ established check_44df46b30abd_20 e :=
  established_iff check_44df46b30abd_20 e
example : tests check_44df46b30abd_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第十一条（节选）　区人民政府认为确需调整城市更新专项规划划定的更新片区的，可以提出调整建议，经市城市更新主管部门审查后，报市人民政府批准。
许可条件与完整事项
-/
def check_88e8154fb0b1_11 : Rule := ⟨.may, some "区人民政府认为确需调整城市更新专项规划划定的更新片区的", none, .none, "提出调整建议，经市城市更新主管部门审查后，报市人民政府批准"⟩
theorem rule_88e8154fb0b1_11 (e : Evidence) :
    review check_88e8154fb0b1_11 e = .allowed ↔ established check_88e8154fb0b1_11 e :=
  established_iff check_88e8154fb0b1_11 e
example : tests check_88e8154fb0b1_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第三十九条（节选）　市、区人民政府对在基本生态控制线范围内进行公园、绿道等生态项目建设的，可以在财政补贴、转移支付、优先启用发展备用地等方面给予扶持，探索建立公园、绿道等生态项目建设与配套项目准入、年度新增建设用地指标挂钩等激励机制。
许可条件与完整事项
-/
def check_2d0221cc7fc0_39 : Rule := ⟨.may, some "市、区人民政府对在基本生态控制线范围内进行公园、绿道等生态项目建设的", none, .none, "在财政补贴、转移支付、优先启用发展备用地等方面给予扶持，探索建立公园、绿道等生态项目建设与配套项目准入、年度新增建设用地指标挂钩等激励机制"⟩
theorem rule_2d0221cc7fc0_39 (e : Evidence) :
    review check_2d0221cc7fc0_39 e = .allowed ↔ established check_2d0221cc7fc0_39 e :=
  established_iff check_2d0221cc7fc0_39 e
example : tests check_2d0221cc7fc0_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第四十一条（节选）　市、区人民政府及其有关部门、人民法院可以在道路交通、劳动人事、医疗卫生、婚姻家庭、消费者权益保护、农村土地承包、建筑工程、生态环境保护、物业管理、安全生产等纠纷多发领域，建立纠纷多元化解综合性服务平台，为当事人化解纠纷提供便利。
许可条件与完整事项
-/
def check_a15f76180be2_41 : Rule := ⟨.may, none, some "市、区人民政府及其有关部门、人民法院", .none, "在道路交通、劳动人事、医疗卫生、婚姻家庭、消费者权益保护、农村土地承包、建筑工程、生态环境保护、物业管理、安全生产等纠纷多发领域，建立纠纷多元化解综合性服务平台，为当事人化解纠纷提供便利"⟩
theorem rule_a15f76180be2_41 (e : Evidence) :
    review check_a15f76180be2_41 e = .allowed ↔ established check_a15f76180be2_41 e :=
  established_iff check_a15f76180be2_41 e
example : tests check_a15f76180be2_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第四十五条（节选）　法律援助机构可以根据当事人的委托，参与协商解决纠纷。
许可条件与完整事项
-/
def check_a15f76180be2_45 : Rule := ⟨.may, none, some "法律援助机构", .none, "根据当事人的委托，参与协商解决纠纷"⟩
theorem rule_a15f76180be2_45 (e : Evidence) :
    review check_a15f76180be2_45 e = .allowed ↔ established check_a15f76180be2_45 e :=
  established_iff check_a15f76180be2_45 e
example : tests check_a15f76180be2_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第三条（节选）　市、区人民政府宗教事务部门和管委会可以委托乡、镇人民政府和街道办事处协助办理相关宗教事务。
许可条件与完整事项
-/
def check_95f689ff31a6_3 : Rule := ⟨.may, none, some "市、区人民政府宗教事务部门和管委会", .none, "委托乡、镇人民政府和街道办事处协助办理相关宗教事务"⟩
theorem rule_95f689ff31a6_3 (e : Evidence) :
    review check_95f689ff31a6_3 e = .allowed ↔ established check_95f689ff31a6_3 e :=
  established_iff check_95f689ff31a6_3 e
example : tests check_95f689ff31a6_3 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第七条（节选）　社区内企业较多的，企业基层工会可以根据需要建立基层工会联合会。
许可条件与完整事项
-/
def check_045fd4103b9f_7 : Rule := ⟨.may, some "社区内企业较多的", some "企业基层工会", .none, "根据需要建立基层工会联合会"⟩
theorem rule_045fd4103b9f_7 (e : Evidence) :
    review check_045fd4103b9f_7 e = .allowed ↔ established check_045fd4103b9f_7 e :=
  established_iff check_045fd4103b9f_7 e
example : tests check_045fd4103b9f_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第四十五条（节选）　市、区人民代表大会常务委员会可以根据工作需要，与孝感市、随州市同级人民代表大会常务委员会协同开展涉及府澴河流域保护的法律监督和工作监督。
许可条件与依据
-/
def check_adeab8e113c9_45 : Rule := ⟨.may, none, some "市、区人民代表大会常务委员会", .basis "根据工作需要", "与孝感市、随州市同级人民代表大会常务委员会协同开展涉及府澴河流域保护的法律监督和工作监督"⟩
theorem rule_adeab8e113c9_45 (e : Evidence) :
    review check_adeab8e113c9_45 e = .allowed ↔ established check_adeab8e113c9_45 e :=
  established_iff check_adeab8e113c9_45 e
example : tests check_adeab8e113c9_45 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第二十一条（节选）　房屋安全责任人拒不委托房屋安全鉴定单位进行鉴定的，利害关系人可以自行委托房屋安全鉴定单位进行鉴定。
许可条件与完整事项
-/
def check_de65460be91e_21 : Rule := ⟨.may, some "房屋安全责任人拒不委托房屋安全鉴定单位进行鉴定的", some "利害关系人", .none, "自行委托房屋安全鉴定单位进行鉴定"⟩
theorem rule_de65460be91e_21 (e : Evidence) :
    review check_de65460be91e_21 e = .allowed ↔ established check_de65460be91e_21 e :=
  established_iff check_de65460be91e_21 e
example : tests check_de65460be91e_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第十六条（节选）　保险机构可以为技术交易当事人办理技术交易保险。
许可条件与完整事项
-/
def check_95c40482375e_16 : Rule := ⟨.may, none, some "保险机构", .none, "为技术交易当事人办理技术交易保险"⟩
theorem rule_95c40482375e_16 (e : Evidence) :
    review check_95c40482375e_16 e = .allowed ↔ established check_95c40482375e_16 e :=
  established_iff check_95c40482375e_16 e
example : tests check_95c40482375e_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第二十五条（节选）　经受送达人同意，可以采用传真、电子邮件等能够确认其收悉的方式送达。
许可条件与完整事项
-/
def check_382b34c31b66_25 : Rule := ⟨.may, some "经受送达人同意", none, .none, "采用传真、电子邮件等能够确认其收悉的方式送达"⟩
theorem rule_382b34c31b66_25 (e : Evidence) :
    review check_382b34c31b66_25 e = .allowed ↔ established check_382b34c31b66_25 e :=
  established_iff check_382b34c31b66_25 e
example : tests check_382b34c31b66_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第四十四条（节选）　市、区人民政府可以建立科技信贷风险补偿机制和知识产权质押融资风险补偿机制，将开展科技金融服务的商业银行、保险机构以及其他金融机构纳入风险补偿等范围。
许可条件与完整事项
-/
def check_0a33ebb02b22_44 : Rule := ⟨.may, none, some "市、区人民政府", .none, "建立科技信贷风险补偿机制和知识产权质押融资风险补偿机制，将开展科技金融服务的商业银行、保险机构以及其他金融机构纳入风险补偿等范围"⟩
theorem rule_0a33ebb02b22_44 (e : Evidence) :
    review check_0a33ebb02b22_44 e = .allowed ↔ established check_0a33ebb02b22_44 e :=
  established_iff check_0a33ebb02b22_44 e
example : tests check_0a33ebb02b22_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第五十六条（节选）　经相关领域专家论证、项目主管部门同意，可以给予项目结题且不影响其再次申请。
许可条件与完整事项
-/
def check_0a33ebb02b22_56 : Rule := ⟨.may, some "经相关领域专家论证、项目主管部门同意", none, .none, "给予项目结题且不影响其再次申请"⟩
theorem rule_0a33ebb02b22_56 (e : Evidence) :
    review check_0a33ebb02b22_56 e = .allowed ↔ established check_0a33ebb02b22_56 e :=
  established_iff check_0a33ebb02b22_56 e
example : tests check_0a33ebb02b22_56 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第九条（节选）　市人民政府可以根据本市大气环境质量要求和机动车排放污染物状况，报经省人民政府批准，提前执行国家机动车大气污染物排放标准中相应阶段排放限值，并在执行前六个月向社会公布。
许可条件与依据
-/
def check_3e1c0df76e8c_9 : Rule := ⟨.may, none, some "市人民政府", .basis "根据本市大气环境质量要求和机动车排放污染物状况", "报经省人民政府批准，提前执行国家机动车大气污染物排放标准中相应阶段排放限值，并在执行前六个月向社会公布"⟩
theorem rule_3e1c0df76e8c_9 (e : Evidence) :
    review check_3e1c0df76e8c_9 e = .allowed ↔ established check_3e1c0df76e8c_9 e :=
  established_iff check_3e1c0df76e8c_9 e
example : tests check_3e1c0df76e8c_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第二十七条（节选）　生态环境主管部门可以通过电子监控、视频录像、摄像拍照、遥感检测等方式，对机动车和非道路移动机械排气污染状况进行取证。
许可条件与方式
-/
def check_3e1c0df76e8c_27 : Rule := ⟨.may, none, some "生态环境主管部门", .method "通过电子监控、视频录像、摄像拍照、遥感检测等方式", "对机动车和非道路移动机械排气污染状况进行取证"⟩
theorem rule_3e1c0df76e8c_27 (e : Evidence) :
    review check_3e1c0df76e8c_27 e = .allowed ↔ established check_3e1c0df76e8c_27 e :=
  established_iff check_3e1c0df76e8c_27 e
example : tests check_3e1c0df76e8c_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第九条（节选）　市测绘主管部门和有关部门可以根据测绘事业发展的需要，依法补充制定地方测绘技术规范。
许可条件与依据
-/
def check_b34aa2023799_9 : Rule := ⟨.may, none, some "市测绘主管部门和有关部门", .basis "根据测绘事业发展的需要", "依法补充制定地方测绘技术规范"⟩
theorem rule_b34aa2023799_9 (e : Evidence) :
    review check_b34aa2023799_9 e = .allowed ↔ established check_b34aa2023799_9 e :=
  established_iff check_b34aa2023799_9 e
example : tests check_b34aa2023799_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第四十六条（节选）　戒毒人员可以按照国家和省、市有关规定参加社会保险，接受职业培训、就业指导，获得社会救助。
许可条件与完整事项
-/
def check_88dc54c14d2b_46 : Rule := ⟨.may, none, some "戒毒人员", .none, "按照国家和省、市有关规定参加社会保险，接受职业培训、就业指导，获得社会救助"⟩
theorem rule_88dc54c14d2b_46 (e : Evidence) :
    review check_88dc54c14d2b_46 e = .allowed ↔ established check_88dc54c14d2b_46 e :=
  established_iff check_88dc54c14d2b_46 e
example : tests check_88dc54c14d2b_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第八条（节选）　市人大常委会可以采取听取和审议专项工作报告、执法检查、专题调研、询问、质询、特定问题调查等方式，对预算、决算进行审查监督。
许可条件与方式
-/
def check_335eeeeaddca_8 : Rule := ⟨.may, none, some "市人大常委会", .method "采取听取和审议专项工作报告、执法检查、专题调研、询问、质询、特定问题调查等方式", "对预算、决算进行审查监督"⟩
theorem rule_335eeeeaddca_8 (e : Evidence) :
    review check_335eeeeaddca_8 e = .allowed ↔ established check_335eeeeaddca_8 e :=
  established_iff check_335eeeeaddca_8 e
example : tests check_335eeeeaddca_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第二十一条（节选）　武汉仲裁委员会可以聘请符合条件的台湾同胞担任仲裁员，审理仲裁案件。
许可条件与完整事项
-/
def check_22888001b60e_21 : Rule := ⟨.may, none, some "武汉仲裁委员会", .none, "聘请符合条件的台湾同胞担任仲裁员，审理仲裁案件"⟩
theorem rule_22888001b60e_21 (e : Evidence) :
    review check_22888001b60e_21 e = .allowed ↔ established check_22888001b60e_21 e :=
  established_iff check_22888001b60e_21 e
example : tests check_22888001b60e_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第六条（节选）　开发区内的企业、事业等单位的职工有权依法成立工会组织，维护职工合法权益，开展工会活动。
行使条件与完整事项
-/
def check_159c8e3f5e67_6 : Rule := ⟨.right, none, some "开发区内的企业、事业等单位的职工", .none, "依法成立工会组织，维护职工合法权益，开展工会活动"⟩
theorem rule_159c8e3f5e67_6 (e : Evidence) :
    review check_159c8e3f5e67_6 e = .entitled ↔ established check_159c8e3f5e67_6 e :=
  established_iff check_159c8e3f5e67_6 e
example : tests check_159c8e3f5e67_6 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

end LocalLaw.Supplement
