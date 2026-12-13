import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第三十六条（节选）　自贸试验区鼓励企业在跨境贸易和投资中使用人民币计价和结算，简化企业跨境人民币结算流程，开展更高水平贸易投资人民币结算便利化业务，依法采取下列措施，推动跨境人民币业务创新发展：（一）研究推动金融机构参与人民币与周边国家非主要国际储备货币银行间市场区域交易；（二）支持商业银行开展非主要国际储备货币对人民币柜台挂牌兑换；（三）允许依法依规设立个人本外币兑换特许机构；（四）稳妥推进数字人民币试点边境贸易场景建设工作；（五）以市场需求为基础，支持银行业金融机构开展人民币现钞跨境调运；（六）探索自贸试验区内银行业金融机构依法依规开展跨境资产转让。
按项核对政策支持
-/
def check_91637a509686_36 : Rule :=
  ⟨"自贸试验区鼓励企业在跨境贸易和投资中使用人民币计价和结算，简化企业跨境人民币结算流程，开展更高水平贸易投资人民币结算便利化业务，依法采取下列措施，推动跨境人民币业务创新发展：", .support, ["研究推动金融机构参与人民币与周边国家非主要国际储备货币银行间市场区域交易", "支持商业银行开展非主要国际储备货币对人民币柜台挂牌兑换", "允许依法依规设立个人本外币兑换特许机构", "稳妥推进数字人民币试点边境贸易场景建设工作", "以市场需求为基础，支持银行业金融机构开展人民币现钞跨境调运", "探索自贸试验区内银行业金融机构依法依规开展跨境资产转让"]⟩
theorem rule_91637a509686_36 (i : Nat) (e : Evidence) :
    review check_91637a509686_36 i e = positive check_91637a509686_36.mode ↔
    e.scope check_91637a509686_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91637a509686_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_91637a509686_36 i e
example : tests check_91637a509686_36 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第三十七条（节选）　自贸试验区支持金融机构和企业按照规定开展跨境投融资业务，依法采取下列措施，促进跨境投融资便利化：（一）鼓励银行业金融机构提供本外币合一银行结算账户服务，统一银行账户开立、变更和撤销等全生命周期管理要求；（二）允许境外机构和边民依法开设人民币银行结算账户；（三）优化境外机构人民币银行结算账户存取现业务试点，支持境外机构人民币银行结算账户开展政策明确允许或者经批准的资本项下业务；（四）允许注册且营业场所均在自贸试验区内的银行为境外机构办理其境内外汇账户结汇业务；（五）放宽跨国公司外汇资金集中运营管理准入条件，支持依法开展外汇资金集中运营管理业务和跨境双向人民币资金池业务；（六）推广资本项目收入支付便利化业务；（七）允许自贸试验区内银行业金融机构依法依规为境外机构办理人民币衍生产品等业务；（八）支持符合条件的法人银行在依法合规、风险可控的前提下开展人民币与外汇衍生产品业务，或者申请与具备资格的银行业金融机构合作开展远期结售汇业务；（九）引导银行和已获得相应业务许可的非银行支付机构通过具备合法资质的清算机构与境外银行、支付机构开展跨境支付合作；（十）发挥法人银行机构人民币跨境支付系统直接参与者作用，加强跨境金融服务的基础设施及渠道建设。
按项核对政策支持
-/
def check_91637a509686_37 : Rule :=
  ⟨"自贸试验区支持金融机构和企业按照规定开展跨境投融资业务，依法采取下列措施，促进跨境投融资便利化：", .support, ["鼓励银行业金融机构提供本外币合一银行结算账户服务，统一银行账户开立、变更和撤销等全生命周期管理要求", "允许境外机构和边民依法开设人民币银行结算账户", "优化境外机构人民币银行结算账户存取现业务试点，支持境外机构人民币银行结算账户开展政策明确允许或者经批准的资本项下业务", "允许注册且营业场所均在自贸试验区内的银行为境外机构办理其境内外汇账户结汇业务", "放宽跨国公司外汇资金集中运营管理准入条件，支持依法开展外汇资金集中运营管理业务和跨境双向人民币资金池业务", "推广资本项目收入支付便利化业务", "允许自贸试验区内银行业金融机构依法依规为境外机构办理人民币衍生产品等业务", "支持符合条件的法人银行在依法合规、风险可控的前提下开展人民币与外汇衍生产品业务，或者申请与具备资格的银行业金融机构合作开展远期结售汇业务", "引导银行和已获得相应业务许可的非银行支付机构通过具备合法资质的清算机构与境外银行、支付机构开展跨境支付合作", "发挥法人银行机构人民币跨境支付系统直接参与者作用，加强跨境金融服务的基础设施及渠道建设"]⟩
theorem rule_91637a509686_37 (i : Nat) (e : Evidence) :
    review check_91637a509686_37 i e = positive check_91637a509686_37.mode ↔
    e.scope check_91637a509686_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91637a509686_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_91637a509686_37 i e
example : tests check_91637a509686_37 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第五条（节选）　省人大常委会可以通过下列方式对经济工作进行监督：（一）听取和审议政府专项工作报告；（二）执法检查；（三）组织省人大常委会组成人员和省人大代表视察；（四）专题调研；（五）询问、质询；（六）特定问题调查；（七）其他监督方式。
按项核对可选方式
-/
def check_45e8c844b237_5 : Rule :=
  ⟨"省人大常委会可以通过下列方式对经济工作进行监督：", .option, ["听取和审议政府专项工作报告", "执法检查", "组织省人大常委会组成人员和省人大代表视察", "专题调研", "询问、质询", "特定问题调查", "其他监督方式"]⟩
theorem rule_45e8c844b237_5 (i : Nat) (e : Evidence) :
    review check_45e8c844b237_5 i e = positive check_45e8c844b237_5.mode ↔
    e.scope check_45e8c844b237_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_45e8c844b237_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_45e8c844b237_5 i e
example : tests check_45e8c844b237_5 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第十八条（节选）　提请省人大常委会会议审议的对重大经济事项监督的议案，应当在省人大常委会会议召开10日前送省人大常委会办公厅，并同时提供下列材料：（一）对该经济事项监督必要性的说明；（二）与该经济事项有关的法律、法规、规章和政策依据；（三）其他与该经济事项有关的资料。
按项核对办理要求
-/
def check_45e8c844b237_18 : Rule :=
  ⟨"提请省人大常委会会议审议的对重大经济事项监督的议案，应当在省人大常委会会议召开10日前送省人大常委会办公厅，并同时提供下列材料：", .duty, ["对该经济事项监督必要性的说明", "与该经济事项有关的法律、法规、规章和政策依据", "其他与该经济事项有关的资料"]⟩
theorem rule_45e8c844b237_18 (i : Nat) (e : Evidence) :
    review check_45e8c844b237_18 i e = positive check_45e8c844b237_18.mode ↔
    e.scope check_45e8c844b237_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_45e8c844b237_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_45e8c844b237_18 i e
example : tests check_45e8c844b237_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第四条（节选）　下列重大事项应当经省人大常委会讨论、决定:（一）为保证宪法、法律、行政法规和全国人民代表大会及其常务委员会、省人民代表大会决议、决定的遵守和执行所采取的重大措施；（二）法律规定应当经省人大常委会讨论、决定的重大事项；（三）经济建设和社会发展的重大改革决策；（四）加强民主法治建设的重大措施；（五）人口与计划生育、环境和资源保护、民族团结进步的重大决策；（六）在对省人民政府、省高级人民法院、省人民检察院和下一级人民代表大会及其常务委员会实施监督中需要作出决定的重大事项。
按项核对办理要求
-/
def check_0669701bbd59_4 : Rule :=
  ⟨"下列重大事项应当经省人大常委会讨论、决定:", .duty, ["为保证宪法、法律、行政法规和全国人民代表大会及其常务委员会、省人民代表大会决议、决定的遵守和执行所采取的重大措施", "法律规定应当经省人大常委会讨论、决定的重大事项", "经济建设和社会发展的重大改革决策", "加强民主法治建设的重大措施", "人口与计划生育、环境和资源保护、民族团结进步的重大决策", "在对省人民政府、省高级人民法院、省人民检察院和下一级人民代表大会及其常务委员会实施监督中需要作出决定的重大事项"]⟩
theorem rule_0669701bbd59_4 (i : Nat) (e : Evidence) :
    review check_0669701bbd59_4 i e = positive check_0669701bbd59_4.mode ↔
    e.scope check_0669701bbd59_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0669701bbd59_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0669701bbd59_4 i e
example : tests check_0669701bbd59_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第十条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）审议常务委员会代表资格审查委员会关于省人民代表大会代表资格的审查报告；（五）会议的其他准备事项。
按项核对列明工作
-/
def check_b8a7c30951b7_10 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "审议常务委员会代表资格审查委员会关于省人民代表大会代表资格的审查报告", "会议的其他准备事项"]⟩
theorem rule_b8a7c30951b7_10 (i : Nat) (e : Evidence) :
    review check_b8a7c30951b7_10 i e = positive check_b8a7c30951b7_10.mode ↔
    e.scope check_b8a7c30951b7_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b8a7c30951b7_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b8a7c30951b7_10 i e
example : tests check_b8a7c30951b7_10 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第十五条（节选）　预备会议决定下列事项：（一）选举省人民代表大会主席团和秘书长；（二）通过省人民代表大会会议议程；（三）通过省人民代表大会会议其他准备事项的决定。
按项核对审议与决定事项
-/
def check_b8a7c30951b7_15 : Rule :=
  ⟨"预备会议决定下列事项：", .agenda, ["选举省人民代表大会主席团和秘书长", "通过省人民代表大会会议议程", "通过省人民代表大会会议其他准备事项的决定"]⟩
theorem rule_b8a7c30951b7_15 (i : Nat) (e : Evidence) :
    review check_b8a7c30951b7_15 i e = positive check_b8a7c30951b7_15.mode ↔
    e.scope check_b8a7c30951b7_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b8a7c30951b7_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b8a7c30951b7_15 i e
example : tests check_b8a7c30951b7_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第十七条（节选）　农业机械驾驶、操作人员必须遵守下列规定:（一）驾驶、操作农业机械时，必须携带与驾驶、操作机械类型相符合的驾驶、操作证件;（二）不得将农业机械交给无驾驶证、操作证的人员驾驶、操作;（三）不得酒后驾驶、操作农业机械;（四）不得驾驶、操作安全设备不全或者机件失效的农业机械;（五）上道路行驶，必须遵守交通规则。
按项核对办理要求
-/
def check_20cb3e65ad13_17 : Rule :=
  ⟨"农业机械驾驶、操作人员必须遵守下列规定:", .duty, ["驾驶、操作农业机械时，必须携带与驾驶、操作机械类型相符合的驾驶、操作证件", "不得将农业机械交给无驾驶证、操作证的人员驾驶、操作", "不得酒后驾驶、操作农业机械", "不得驾驶、操作安全设备不全或者机件失效的农业机械", "上道路行驶，必须遵守交通规则"]⟩
theorem rule_20cb3e65ad13_17 (i : Nat) (e : Evidence) :
    review check_20cb3e65ad13_17 i e = positive check_20cb3e65ad13_17.mode ↔
    e.scope check_20cb3e65ad13_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_20cb3e65ad13_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_20cb3e65ad13_17 i e
example : tests check_20cb3e65ad13_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第十条（节选）　劳动监察人员遵守下列规定：（一）认真履行职责，秉公执法，文明执法；（二）执行公务时佩戴执法标志，出示行政执法证件；（三）不得泄露案情，为举报者和用人单位保守秘密；（四）法律、法规规定的其他事项。
按项核对办理规定
-/
def check_3721f41a2614_10 : Rule :=
  ⟨"劳动监察人员遵守下列规定：", .standard, ["认真履行职责，秉公执法，文明执法", "执行公务时佩戴执法标志，出示行政执法证件", "不得泄露案情，为举报者和用人单位保守秘密", "法律、法规规定的其他事项"]⟩
theorem rule_3721f41a2614_10 (i : Nat) (e : Evidence) :
    review check_3721f41a2614_10 i e = positive check_3721f41a2614_10.mode ↔
    e.scope check_3721f41a2614_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3721f41a2614_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3721f41a2614_10 i e
example : tests check_3721f41a2614_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第十七条（节选）　承办单位对代表建议、批评和意见的办理结果，应当按照下列情况进行分类：（一）所提问题已经解决或者在本年度内能够及时解决的，以及所提问题已有规定，承办单位明确说明了有关情况的，为A类；（二）所提问题在3年内能够基本解决，承办单位已制定解决措施或者已列入改进计划，并明确答复代表办理时限的，为B类；（三）所提问题因目前条件限制或者其他原因难以解决的，以及所提问题留作参考的，为C类。
按项核对办理要求
-/
def check_e934690c6559_17 : Rule :=
  ⟨"承办单位对代表建议、批评和意见的办理结果，应当按照下列情况进行分类：", .duty, ["所提问题已经解决或者在本年度内能够及时解决的，以及所提问题已有规定，承办单位明确说明了有关情况的，为A类", "所提问题在3年内能够基本解决，承办单位已制定解决措施或者已列入改进计划，并明确答复代表办理时限的，为B类", "所提问题因目前条件限制或者其他原因难以解决的，以及所提问题留作参考的，为C类"]⟩
theorem rule_e934690c6559_17 (i : Nat) (e : Evidence) :
    review check_e934690c6559_17 i e = positive check_e934690c6559_17.mode ↔
    e.scope check_e934690c6559_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e934690c6559_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e934690c6559_17 i e
example : tests check_e934690c6559_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第十八条（节选）　在古茶树保护范围内从事下列活动的，应当依法办理相关手续，并采取有效保护措施，避免古茶树受到损害：（一）新建、改建、扩建建（构）筑物；（二）开发建设旅游项目；（三）探矿、采矿；（四）开展科学研究、考察、教学实习、影视拍摄。
按项核对办理要求
-/
def check_7728ff36266a_18 : Rule :=
  ⟨"在古茶树保护范围内从事下列活动的，应当依法办理相关手续，并采取有效保护措施，避免古茶树受到损害：", .duty, ["新建、改建、扩建建（构）筑物", "开发建设旅游项目", "探矿、采矿", "开展科学研究、考察、教学实习、影视拍摄"]⟩
theorem rule_7728ff36266a_18 (i : Nat) (e : Evidence) :
    review check_7728ff36266a_18 i e = positive check_7728ff36266a_18.mode ↔
    e.scope check_7728ff36266a_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7728ff36266a_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7728ff36266a_18 i e
example : tests check_7728ff36266a_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第三十二条（节选）　司法鉴定过程中，有下列情形之一的，司法鉴定机构可以终止鉴定：（一）本条例第二十六条第二项至第六项规定的情形；（二）鉴定材料发生耗损，委托人不能补充提供；（三）委托人拒不履行司法鉴定委托书约定的义务或者被鉴定人不予配合，致使鉴定无法进行；（四）委托人撤销鉴定委托或者委托人、诉讼当事人拒绝支付鉴定费用；（五）因不可抗力致使鉴定无法继续进行；（六）其他需要终止鉴定的情形。
按项核对择一事由
-/
def check_1e78d0a27883_32 : Rule :=
  ⟨"司法鉴定过程中，有下列情形之一的，司法鉴定机构可以终止鉴定：", .trigger, ["本条例第二十六条第二项至第六项规定的情形", "鉴定材料发生耗损，委托人不能补充提供", "委托人拒不履行司法鉴定委托书约定的义务或者被鉴定人不予配合，致使鉴定无法进行", "委托人撤销鉴定委托或者委托人、诉讼当事人拒绝支付鉴定费用", "因不可抗力致使鉴定无法继续进行", "其他需要终止鉴定的情形"]⟩
theorem rule_1e78d0a27883_32 (i : Nat) (e : Evidence) :
    review check_1e78d0a27883_32 i e = positive check_1e78d0a27883_32.mode ↔
    e.scope check_1e78d0a27883_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e78d0a27883_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e78d0a27883_32 i e
example : tests check_1e78d0a27883_32 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第三十八条（节选）　司法行政部门应当就下列事项，对司法鉴定机构、司法鉴定人进行监督、检查：（一）遵守法律、法规、规章和执业纪律情况；（二）执行司法鉴定程序、技术标准和操作规范情况；（三）业务开展和鉴定质量情况；（四）恪守职业道德情况；（五）制度建设及执行情况；（六）参加司法鉴定教育培训情况。
按项核对办理要求
-/
def check_1e78d0a27883_38 : Rule :=
  ⟨"司法行政部门应当就下列事项，对司法鉴定机构、司法鉴定人进行监督、检查：", .duty, ["遵守法律、法规、规章和执业纪律情况", "执行司法鉴定程序、技术标准和操作规范情况", "业务开展和鉴定质量情况", "恪守职业道德情况", "制度建设及执行情况", "参加司法鉴定教育培训情况"]⟩
theorem rule_1e78d0a27883_38 (i : Nat) (e : Evidence) :
    review check_1e78d0a27883_38 i e = positive check_1e78d0a27883_38.mode ↔
    e.scope check_1e78d0a27883_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e78d0a27883_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e78d0a27883_38 i e
example : tests check_1e78d0a27883_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第十条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）省人民政府、州（市）人民政府制定的规章；（二）县级以上人民政府及其办公厅（室）制定的行政规范性文件；（三）县级以上监察委员会制定的监察规范性文件；（四）县级以上人民法院、人民检察院制定的司法规范性文件；（五）依法应当向本级人民代表大会常务委员会报送备案的其他规范性文件。
按项核对办理要求
-/
def check_82e591382a37_10 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["省人民政府、州（市）人民政府制定的规章", "县级以上人民政府及其办公厅（室）制定的行政规范性文件", "县级以上监察委员会制定的监察规范性文件", "县级以上人民法院、人民检察院制定的司法规范性文件", "依法应当向本级人民代表大会常务委员会报送备案的其他规范性文件"]⟩
theorem rule_82e591382a37_10 (i : Nat) (e : Evidence) :
    review check_82e591382a37_10 i e = positive check_82e591382a37_10.mode ↔
    e.scope check_82e591382a37_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_82e591382a37_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_82e591382a37_10 i e
example : tests check_82e591382a37_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第十一条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）州（市）、县（市、区）人民代表大会及其常务委员会制定的规范性文件；（二）州（市）人民政府制定的规章；（三）乡（镇）人民代表大会制定的规范性文件；（四）依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件。
按项核对办理要求
-/
def check_82e591382a37_11 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["州（市）、县（市、区）人民代表大会及其常务委员会制定的规范性文件", "州（市）人民政府制定的规章", "乡（镇）人民代表大会制定的规范性文件", "依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件"]⟩
theorem rule_82e591382a37_11 (i : Nat) (e : Evidence) :
    review check_82e591382a37_11 i e = positive check_82e591382a37_11.mode ↔
    e.scope check_82e591382a37_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_82e591382a37_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_82e591382a37_11 i e
example : tests check_82e591382a37_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第十二条（节选）　国家公园规划应当与其他法定规划相衔接，并按照下列规定编制和批准：（一）云南省国家公园发展规划由省人民政府林业行政部门会同有关部门组织编制，报省人民政府批准；（二）国家公园的总体规划由所在地的州（市）人民政府组织编制，经省人民政府林业行政部门审核后，报省人民政府批准；（三）国家公园的详细规划由国家公园管理机构根据国家公园总体规划组织编制，征求相关县级人民政府意见后，报所在地的州（市）人民政府批准。
按项核对办理要求
-/
def check_2a1f5f75a109_12 : Rule :=
  ⟨"国家公园规划应当与其他法定规划相衔接，并按照下列规定编制和批准：", .duty, ["云南省国家公园发展规划由省人民政府林业行政部门会同有关部门组织编制，报省人民政府批准", "国家公园的总体规划由所在地的州（市）人民政府组织编制，经省人民政府林业行政部门审核后，报省人民政府批准", "国家公园的详细规划由国家公园管理机构根据国家公园总体规划组织编制，征求相关县级人民政府意见后，报所在地的州（市）人民政府批准"]⟩
theorem rule_2a1f5f75a109_12 (i : Nat) (e : Evidence) :
    review check_2a1f5f75a109_12 i e = positive check_2a1f5f75a109_12.mode ↔
    e.scope check_2a1f5f75a109_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a1f5f75a109_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a1f5f75a109_12 i e
example : tests check_2a1f5f75a109_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第十五条（节选）　下列用语用字应当符合国家通用语言文字的规范和标准：（一）国家机关、企业事业单位和其他组织的名称、标牌、印章、公文、证书、证件、出版物、宣传品等；（二）学校校园和教育、教学活动；（三）广告和宣传活动；（四）商品包装和说明书，企业、商店牌匾及其他商业活动；（五）影视、报纸、期刊、图书、音像制品、互联网出版及电子出版物；（六）文化、科技、卫生、体育活动；（七）地名、站（港）名、街道名、公路名、铁路名、桥梁名、建筑物名及其他公共设施名称；（八）邮政、电信、银行、证券、保险及商场、旅游景区（点）、宾馆饭店等单位面向社会公众的告示、标志。
按项核对办理要求
-/
def check_9425964b76fa_15 : Rule :=
  ⟨"下列用语用字应当符合国家通用语言文字的规范和标准：", .duty, ["国家机关、企业事业单位和其他组织的名称、标牌、印章、公文、证书、证件、出版物、宣传品等", "学校校园和教育、教学活动", "广告和宣传活动", "商品包装和说明书，企业、商店牌匾及其他商业活动", "影视、报纸、期刊、图书、音像制品、互联网出版及电子出版物", "文化、科技、卫生、体育活动", "地名、站（港）名、街道名、公路名、铁路名、桥梁名、建筑物名及其他公共设施名称", "邮政、电信、银行、证券、保险及商场、旅游景区（点）、宾馆饭店等单位面向社会公众的告示、标志"]⟩
theorem rule_9425964b76fa_15 (i : Nat) (e : Evidence) :
    review check_9425964b76fa_15 i e = positive check_9425964b76fa_15.mode ↔
    e.scope check_9425964b76fa_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9425964b76fa_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9425964b76fa_15 i e
example : tests check_9425964b76fa_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第八条（节选）　基本农田保护区的划定，按照下列程序组织实施:（一）县级人民政府根据州（市）人民政府下达的基本农田数量指标，具体分解到乡（镇）；（二）县级人民政府土地行政主管部门和农业行政主管部门按照县级人民政府下达的指标，会同乡（镇）人民政府实地划定乡（镇）的基本农田和基本农田保护区，并填制表册，编制乡（镇）基本农田保护区分布图；（三）乡（镇）基本农田划定后，由县级人民政府土地行政主管部门汇总数据，编制县级基本农田保护区分布图；（四）基本农田保护区划定后，由县级人民政府设立保护标志，予以公告，由县级人民政府土地行政主管部门建立档案，并抄送同级农业行政主管部门；（五）基本农田划区定界后，由州（市）人民政府组织土地行政主管部门和农业行政主管部门验收确认。
按项核对办理规定
-/
def check_9db4b5cfef9b_8 : Rule :=
  ⟨"基本农田保护区的划定，按照下列程序组织实施:", .standard, ["县级人民政府根据州（市）人民政府下达的基本农田数量指标，具体分解到乡（镇）", "县级人民政府土地行政主管部门和农业行政主管部门按照县级人民政府下达的指标，会同乡（镇）人民政府实地划定乡（镇）的基本农田和基本农田保护区，并填制表册，编制乡（镇）基本农田保护区分布图", "乡（镇）基本农田划定后，由县级人民政府土地行政主管部门汇总数据，编制县级基本农田保护区分布图", "基本农田保护区划定后，由县级人民政府设立保护标志，予以公告，由县级人民政府土地行政主管部门建立档案，并抄送同级农业行政主管部门", "基本农田划区定界后，由州（市）人民政府组织土地行政主管部门和农业行政主管部门验收确认"]⟩
theorem rule_9db4b5cfef9b_8 (i : Nat) (e : Evidence) :
    review check_9db4b5cfef9b_8 i e = positive check_9db4b5cfef9b_8.mode ↔
    e.scope check_9db4b5cfef9b_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9db4b5cfef9b_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9db4b5cfef9b_8 i e
example : tests check_9db4b5cfef9b_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第十二条（节选）　外来投资者可以根据其具备的法定条件采取下列投资方式或者种类：（一）独资、合资、合作、合伙经营；（二）以工业产权和非专利技术等无形资产参与投资；（三）加工贸易；（四）以建设---运营---转让和转让---运营---转让等多种融资方式参与项目建设；（五）以参股、控股、联营、兼并、收购、租赁、托管、承包等多种形式参与企业的改制、改组、改造；（六）设立企业总部、企业地区总部、研发中心。
按项核对可选方式
-/
def check_29ddc9b31494_12 : Rule :=
  ⟨"外来投资者可以根据其具备的法定条件采取下列投资方式或者种类：", .option, ["独资、合资、合作、合伙经营", "以工业产权和非专利技术等无形资产参与投资", "加工贸易", "以建设---运营---转让和转让---运营---转让等多种融资方式参与项目建设", "以参股、控股、联营、兼并、收购、租赁、托管、承包等多种形式参与企业的改制、改组、改造", "设立企业总部、企业地区总部、研发中心"]⟩
theorem rule_29ddc9b31494_12 (i : Nat) (e : Evidence) :
    review check_29ddc9b31494_12 i e = positive check_29ddc9b31494_12.mode ↔
    e.scope check_29ddc9b31494_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29ddc9b31494_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29ddc9b31494_12 i e
example : tests check_29ddc9b31494_12 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第十四条（节选）　提请常务委员会听取和审议的专项工作报告，应当重点报告下列内容：（一）开展专项工作的情况；（二）存在的主要问题和原因；（三）改进工作的主要措施。
按项核对办理要求
-/
def check_3bc990566fe4_14 : Rule :=
  ⟨"提请常务委员会听取和审议的专项工作报告，应当重点报告下列内容：", .duty, ["开展专项工作的情况", "存在的主要问题和原因", "改进工作的主要措施"]⟩
theorem rule_3bc990566fe4_14 (i : Nat) (e : Evidence) :
    review check_3bc990566fe4_14 i e = positive check_3bc990566fe4_14.mode ↔
    e.scope check_3bc990566fe4_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bc990566fe4_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bc990566fe4_14 i e
example : tests check_3bc990566fe4_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第七十条（节选）　常务委员会行使监督职权中的下列事项应当向本级人大代表通报并依法向社会公布：（一）常务委员会年度监督工作计划；（二）常务委员会听取和审议的专项工作报告、财政经济方面的报告、执法检查报告、专题调查研究报告；（三）常务委员会组成人员的审议意见；（四）人民政府、监察委员会、人民法院或者人民检察院对常务委员会组成人员审议意见研究处理情况的报告；（五）常务委员会作出的决议；（六）人民政府、监察委员会、人民法院或者人民检察院对常务委员会决议执行情况的报告；（七）其他应当通报并公布的事项。
按项核对办理要求
-/
def check_3bc990566fe4_70 : Rule :=
  ⟨"常务委员会行使监督职权中的下列事项应当向本级人大代表通报并依法向社会公布：", .duty, ["常务委员会年度监督工作计划", "常务委员会听取和审议的专项工作报告、财政经济方面的报告、执法检查报告、专题调查研究报告", "常务委员会组成人员的审议意见", "人民政府、监察委员会、人民法院或者人民检察院对常务委员会组成人员审议意见研究处理情况的报告", "常务委员会作出的决议", "人民政府、监察委员会、人民法院或者人民检察院对常务委员会决议执行情况的报告", "其他应当通报并公布的事项"]⟩
theorem rule_3bc990566fe4_70 (i : Nat) (e : Evidence) :
    review check_3bc990566fe4_70 i e = positive check_3bc990566fe4_70.mode ↔
    e.scope check_3bc990566fe4_70.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bc990566fe4_70 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bc990566fe4_70 i e
example : tests check_3bc990566fe4_70 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第三十三条（节选）　村民委员会成员、村民小组组长和副组长实行任期和离任经济责任审计，审计包括下列事项:（一）财务收支情况；（二）债权债务情况；（三）政府拨付和接受社会捐赠的资金、物资管理使用情况；（四）生产经营和建设项目的发包管理以及公益事业建设项目招标投标情况；（五）资金管理使用以及本村集体资产、资源的承包、租赁、担保、出让情况，征地补偿费的使用、分配情况；（六）五分之一以上的村民要求审计的其他事项。
按项核对列明范围
-/
def check_338b9f9fd12f_33 : Rule :=
  ⟨"村民委员会成员、村民小组组长和副组长实行任期和离任经济责任审计，审计包括下列事项:", .includeItem, ["财务收支情况", "债权债务情况", "政府拨付和接受社会捐赠的资金、物资管理使用情况", "生产经营和建设项目的发包管理以及公益事业建设项目招标投标情况", "资金管理使用以及本村集体资产、资源的承包、租赁、担保、出让情况，征地补偿费的使用、分配情况", "五分之一以上的村民要求审计的其他事项"]⟩
theorem rule_338b9f9fd12f_33 (i : Nat) (e : Evidence) :
    review check_338b9f9fd12f_33 i e = positive check_338b9f9fd12f_33.mode ↔
    e.scope check_338b9f9fd12f_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_338b9f9fd12f_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_338b9f9fd12f_33 i e
example : tests check_338b9f9fd12f_33 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第二十四条（节选）　建设工程勘察、设计单位和相关人员应当按照下列规定承担相应的质量责任：（一）建设工程勘察、设计单位对提交的建设工程勘察、设计文件的质量负责；（二）建设工程勘察、设计单位的法定代表人，对本单位编制的勘察、设计文件全面负责，在设计使用年限内承担质量责任；（三）建设工程勘察、设计单位的技术负责人，对其负责审定的建设工程勘察、设计文件在工程合理使用年限内承担质量责任；（四）建设工程勘察、设计的项目负责人、项目审核人、项目审定人、注册执业人员和专业人员，对其负责编制的建设工程勘察、设计文件在工程合理使用年限内承担质量责任；（五）建设工程勘察项目的测量员、实验员、记录员、勘探机长等现场作业人员，对工程勘察工作中取样、记录的真实性和准确性在工程合理使用年限内承担质量责任。
按项核对办理要求
-/
def check_15849bb47fa9_24 : Rule :=
  ⟨"建设工程勘察、设计单位和相关人员应当按照下列规定承担相应的质量责任：", .duty, ["建设工程勘察、设计单位对提交的建设工程勘察、设计文件的质量负责", "建设工程勘察、设计单位的法定代表人，对本单位编制的勘察、设计文件全面负责，在设计使用年限内承担质量责任", "建设工程勘察、设计单位的技术负责人，对其负责审定的建设工程勘察、设计文件在工程合理使用年限内承担质量责任", "建设工程勘察、设计的项目负责人、项目审核人、项目审定人、注册执业人员和专业人员，对其负责编制的建设工程勘察、设计文件在工程合理使用年限内承担质量责任", "建设工程勘察项目的测量员、实验员、记录员、勘探机长等现场作业人员，对工程勘察工作中取样、记录的真实性和准确性在工程合理使用年限内承担质量责任"]⟩
theorem rule_15849bb47fa9_24 (i : Nat) (e : Evidence) :
    review check_15849bb47fa9_24 i e = positive check_15849bb47fa9_24.mode ↔
    e.scope check_15849bb47fa9_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_15849bb47fa9_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_15849bb47fa9_24 i e
example : tests check_15849bb47fa9_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第二十二条（节选）　下列建筑工程在初步设计时，建设单位应当向建设行政主管部门提出抗震设防专项审查报告：（一）超出国家现行抗震设计规范所规定的高度、层数、体型规则性和其他强制性规定的高层建筑工程；（二）采用现行建筑抗震设计规范规定以外的结构体系（结构型式）的高层建筑；（三）采用隔震、减震等新技术或者新材料的建筑工程；（四）经安全性评价、地震动参数复核和开展过地震小区划工作的高层建筑工程；（五）国家建筑工程抗震设防分类标准中甲类和重要的乙类建筑工程；（六）省人民政府规定需要进行抗震专项审查的地震灾区恢复重建项目。
按项核对办理要求
-/
def check_6f45621a6835_22 : Rule :=
  ⟨"下列建筑工程在初步设计时，建设单位应当向建设行政主管部门提出抗震设防专项审查报告：", .duty, ["超出国家现行抗震设计规范所规定的高度、层数、体型规则性和其他强制性规定的高层建筑工程", "采用现行建筑抗震设计规范规定以外的结构体系（结构型式）的高层建筑", "采用隔震、减震等新技术或者新材料的建筑工程", "经安全性评价、地震动参数复核和开展过地震小区划工作的高层建筑工程", "国家建筑工程抗震设防分类标准中甲类和重要的乙类建筑工程", "省人民政府规定需要进行抗震专项审查的地震灾区恢复重建项目"]⟩
theorem rule_6f45621a6835_22 (i : Nat) (e : Evidence) :
    review check_6f45621a6835_22 i e = positive check_6f45621a6835_22.mode ↔
    e.scope check_6f45621a6835_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6f45621a6835_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6f45621a6835_22 i e
example : tests check_6f45621a6835_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第三十五条（节选）　在建设工程质量保修期内因建筑材料、建筑构配件和设备不合格造成质量问题的，按照下列规定承担质量责任及返修费用：（一）属于施工单位采购的，由施工单位承担；（二）属于建设单位自行采购或者指定采购的，由建设单位承担；（三）属于检测、试验单位提供数据有误的，由提供数据单位承担。
按项核对办理规定
-/
def check_4b13c7f8c6f2_35 : Rule :=
  ⟨"在建设工程质量保修期内因建筑材料、建筑构配件和设备不合格造成质量问题的，按照下列规定承担质量责任及返修费用：", .standard, ["属于施工单位采购的，由施工单位承担", "属于建设单位自行采购或者指定采购的，由建设单位承担", "属于检测、试验单位提供数据有误的，由提供数据单位承担"]⟩
theorem rule_4b13c7f8c6f2_35 (i : Nat) (e : Evidence) :
    review check_4b13c7f8c6f2_35 i e = positive check_4b13c7f8c6f2_35.mode ↔
    e.scope check_4b13c7f8c6f2_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b13c7f8c6f2_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4b13c7f8c6f2_35 i e
example : tests check_4b13c7f8c6f2_35 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第五条（节选）　建设行政主管部门在建设工程造价管理工作中履行下列主要职责：（一）负责组织建设工程投资主体和有关部门审查本级政府管理的建设工程竣工结算；（二）统一管理建设工程标准定额，编制并公布通用建设工程标准定额；（三）负责建设工程造价纠纷的技术鉴定和行政调解；（四）负责建设工程造价咨询单位资质认定和工程造价专业技术人员的管理工作。
按项核对明列职责
-/
def check_1822cd00a144_5 : Rule :=
  ⟨"建设行政主管部门在建设工程造价管理工作中履行下列主要职责：", .role, ["负责组织建设工程投资主体和有关部门审查本级政府管理的建设工程竣工结算", "统一管理建设工程标准定额，编制并公布通用建设工程标准定额", "负责建设工程造价纠纷的技术鉴定和行政调解", "负责建设工程造价咨询单位资质认定和工程造价专业技术人员的管理工作"]⟩
theorem rule_1822cd00a144_5 (i : Nat) (e : Evidence) :
    review check_1822cd00a144_5 i e = positive check_1822cd00a144_5.mode ↔
    e.scope check_1822cd00a144_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1822cd00a144_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1822cd00a144_5 i e
example : tests check_1822cd00a144_5 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第十条（节选）　设置、使用无线电台按照下列规定权限审批：（一）跨地、州、市设置、使用无线电台的，报省无线电管理机构审批；（二）驻华代表机构、来华团体、客商等外籍用户设置、使用无线电台或者携带、运载无线电设备的，由业务主管部门或者接待单位报省无线电管理机构按照权限审批或者审核；（三）边境地区建设工程、贸易合作项目需要建立临时跨国界无线电通信的，由业务主管部门报省无线电管理机构按照权限审批或者审核；（四）其他按照国家规定须由省无线电管理机构审批的无线电台，报省无线电管理机构审批。
按项核对办理规定
-/
def check_aeea00442006_10 : Rule :=
  ⟨"设置、使用无线电台按照下列规定权限审批：", .standard, ["跨地、州、市设置、使用无线电台的，报省无线电管理机构审批", "驻华代表机构、来华团体、客商等外籍用户设置、使用无线电台或者携带、运载无线电设备的，由业务主管部门或者接待单位报省无线电管理机构按照权限审批或者审核", "边境地区建设工程、贸易合作项目需要建立临时跨国界无线电通信的，由业务主管部门报省无线电管理机构按照权限审批或者审核", "其他按照国家规定须由省无线电管理机构审批的无线电台，报省无线电管理机构审批"]⟩
theorem rule_aeea00442006_10 (i : Nat) (e : Evidence) :
    review check_aeea00442006_10 i e = positive check_aeea00442006_10.mode ↔
    e.scope check_aeea00442006_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aeea00442006_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_aeea00442006_10 i e
example : tests check_aeea00442006_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第二十八条（节选）　农村集体经济组织的林地使用权流转，按照下列程序进行：（一）召开农村集体经济组织成员村民会议，选举产生流转工作小组；（二）流转工作小组拟订并公布流转方案；（三）召开本集体经济组织成员村民会议，讨论通过流转方案；（四）签订流转合同；（五）办理林地权属变更登记手续。
按项核对办理规定
-/
def check_728fa0ad8392_28 : Rule :=
  ⟨"农村集体经济组织的林地使用权流转，按照下列程序进行：", .standard, ["召开农村集体经济组织成员村民会议，选举产生流转工作小组", "流转工作小组拟订并公布流转方案", "召开本集体经济组织成员村民会议，讨论通过流转方案", "签订流转合同", "办理林地权属变更登记手续"]⟩
theorem rule_728fa0ad8392_28 (i : Nat) (e : Evidence) :
    review check_728fa0ad8392_28 i e = positive check_728fa0ad8392_28.mode ↔
    e.scope check_728fa0ad8392_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_728fa0ad8392_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_728fa0ad8392_28 i e
example : tests check_728fa0ad8392_28 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第三十八条（节选）　森林经营单位在其经营的林地范围内修筑直接为林业生产服务的工程设施需要占用林地的，按照下列规定审批：（一）国有森林经营单位需要占用林地的，由省人民政府林业主管部门批准；（二）其他森林经营单位需要占用林地的，由县级人民政府林业主管部门批准。
按项核对办理规定
-/
def check_728fa0ad8392_38 : Rule :=
  ⟨"森林经营单位在其经营的林地范围内修筑直接为林业生产服务的工程设施需要占用林地的，按照下列规定审批：", .standard, ["国有森林经营单位需要占用林地的，由省人民政府林业主管部门批准", "其他森林经营单位需要占用林地的，由县级人民政府林业主管部门批准"]⟩
theorem rule_728fa0ad8392_38 (i : Nat) (e : Evidence) :
    review check_728fa0ad8392_38 i e = positive check_728fa0ad8392_38.mode ↔
    e.scope check_728fa0ad8392_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_728fa0ad8392_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_728fa0ad8392_38 i e
example : tests check_728fa0ad8392_38 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第六条（节选）　窃电时间能够查明的，窃电量按照下列方法确定：（一）擅自在供用电设施上接线用电的，按照所接设备的额定容量乘以窃电时间计算；（二）以其他方式窃电的，按照计费电能表的最大额定电流值所对应的容量乘以窃电时间计算。
按项核对办理规定
-/
def check_14a00067ac08_6 : Rule :=
  ⟨"窃电时间能够查明的，窃电量按照下列方法确定：", .standard, ["擅自在供用电设施上接线用电的，按照所接设备的额定容量乘以窃电时间计算", "以其他方式窃电的，按照计费电能表的最大额定电流值所对应的容量乘以窃电时间计算"]⟩
theorem rule_14a00067ac08_6 (i : Nat) (e : Evidence) :
    review check_14a00067ac08_6 i e = positive check_14a00067ac08_6.mode ↔
    e.scope check_14a00067ac08_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14a00067ac08_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14a00067ac08_6 i e
example : tests check_14a00067ac08_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第二十二条（节选）　因城市建设、绿化和科研教学需要移植野生树木的，按照下列规定办理：（一）移植一般树木不到四十株的，由县级林业行政主管部门审批；（二）移植一般树木四十株以上不到八十株的，由地州市林业行政主管部门审批；（三）移植一般树木八十株以上或者移植出省的，由省林业行政主管部门审批。
按项核对办理规定
-/
def check_92400f06f3dc_22 : Rule :=
  ⟨"因城市建设、绿化和科研教学需要移植野生树木的，按照下列规定办理：", .standard, ["移植一般树木不到四十株的，由县级林业行政主管部门审批", "移植一般树木四十株以上不到八十株的，由地州市林业行政主管部门审批", "移植一般树木八十株以上或者移植出省的，由省林业行政主管部门审批"]⟩
theorem rule_92400f06f3dc_22 (i : Nat) (e : Evidence) :
    review check_92400f06f3dc_22 i e = positive check_92400f06f3dc_22.mode ↔
    e.scope check_92400f06f3dc_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_92400f06f3dc_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_92400f06f3dc_22 i e
example : tests check_92400f06f3dc_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第二十九条（节选）　经营、加工下列木材的，应当向县级以上林业行政主管部门申办木材经营、加工许可证：（一）原木、锯材、木片及以木材为主要原料的制品；（二）列入《濒危野生动植物种国际贸易公约》、国家和省保护名录，法律法规确定由林业行政主管部门管理的野生植物及其制品。
按项核对办理要求
-/
def check_92400f06f3dc_29 : Rule :=
  ⟨"经营、加工下列木材的，应当向县级以上林业行政主管部门申办木材经营、加工许可证：", .duty, ["原木、锯材、木片及以木材为主要原料的制品", "列入《濒危野生动植物种国际贸易公约》、国家和省保护名录，法律法规确定由林业行政主管部门管理的野生植物及其制品"]⟩
theorem rule_92400f06f3dc_29 (i : Nat) (e : Evidence) :
    review check_92400f06f3dc_29 i e = positive check_92400f06f3dc_29.mode ↔
    e.scope check_92400f06f3dc_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_92400f06f3dc_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_92400f06f3dc_29 i e
example : tests check_92400f06f3dc_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第十六条（节选）　与气候条件密切相关的下列规划和建设项目应当按照国家有关规定，由县级以上气象主管机构组织开展气候可行性论证：（一）城乡规划、重点领域或者区域发展建设规划；（二）重大基础设施建设、公共工程和大型工程建设项目；（三）重大区域性经济开发、区域农（牧）业结构调整建设项目；（四）大型太阳能、风能等气候资源开发利用建设项目。
按项核对办理要求
-/
def check_f9edccf1ee61_16 : Rule :=
  ⟨"与气候条件密切相关的下列规划和建设项目应当按照国家有关规定，由县级以上气象主管机构组织开展气候可行性论证：", .duty, ["城乡规划、重点领域或者区域发展建设规划", "重大基础设施建设、公共工程和大型工程建设项目", "重大区域性经济开发、区域农（牧）业结构调整建设项目", "大型太阳能、风能等气候资源开发利用建设项目"]⟩
theorem rule_f9edccf1ee61_16 (i : Nat) (e : Evidence) :
    review check_f9edccf1ee61_16 i e = positive check_f9edccf1ee61_16.mode ↔
    e.scope check_f9edccf1ee61_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9edccf1ee61_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9edccf1ee61_16 i e
example : tests check_f9edccf1ee61_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第十条（节选）　水利工程按照下列规定实行监督管理：（一）大（1）型水库和重大引调水工程由省人民政府水行政主管部门负责；（二）大（2）型水库和其他大型水利工程由州（市）人民政府水行政主管部门负责；（三）中小型水利工程由县（市、区）人民政府水行政主管部门负责；（四）跨行政区域的水利工程由其共同的上一级水行政主管部门或者其指定的水行政主管部门负责。
按项核对办理规定
-/
def check_9b95c1a0a03f_10 : Rule :=
  ⟨"水利工程按照下列规定实行监督管理：", .standard, ["大（1）型水库和重大引调水工程由省人民政府水行政主管部门负责", "大（2）型水库和其他大型水利工程由州（市）人民政府水行政主管部门负责", "中小型水利工程由县（市、区）人民政府水行政主管部门负责", "跨行政区域的水利工程由其共同的上一级水行政主管部门或者其指定的水行政主管部门负责"]⟩
theorem rule_9b95c1a0a03f_10 (i : Nat) (e : Evidence) :
    review check_9b95c1a0a03f_10 i e = positive check_9b95c1a0a03f_10.mode ↔
    e.scope check_9b95c1a0a03f_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b95c1a0a03f_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9b95c1a0a03f_10 i e
example : tests check_9b95c1a0a03f_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第十四条（节选）　禁止在下列区域取土、挖砂、采石：（一）河道管理范围边缘线起沿地表外延500米以内的地带；（二）水库校核水位线起沿地表外延500米以内的地带；（三）塘坝校核水位线起沿地表外延200米以内的地带；（四）干渠两侧边缘线起沿地表外延200米以内的地带；（五）铁路安全保护区和公路管理范围两侧的山坡、排洪沟、碎落台、路基坡面；（六）侵蚀沟的沟头、沟边和沟坡地带。
按项核对明列禁止
-/
def check_abd02babb14d_14 : Rule :=
  ⟨"禁止在下列区域取土、挖砂、采石：", .ban, ["河道管理范围边缘线起沿地表外延500米以内的地带", "水库校核水位线起沿地表外延500米以内的地带", "塘坝校核水位线起沿地表外延200米以内的地带", "干渠两侧边缘线起沿地表外延200米以内的地带", "铁路安全保护区和公路管理范围两侧的山坡、排洪沟、碎落台、路基坡面", "侵蚀沟的沟头、沟边和沟坡地带"]⟩
theorem rule_abd02babb14d_14 (i : Nat) (e : Evidence) :
    review check_abd02babb14d_14 i e = positive check_abd02babb14d_14.mode ↔
    e.scope check_abd02babb14d_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abd02babb14d_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_abd02babb14d_14 i e
example : tests check_abd02babb14d_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第三十八条（节选）　在列入名录的湿地范围内进行下列活动，应当符合法律、法规的相关规定，并服从湿地保护机构管理：（一）科学考察、采集标本；（二）拍摄影视作品、举办大型群众性活动；（三）摆摊设点、搭建帐篷；（四）设置、张贴广告。
按项核对办理要求
-/
def check_bef07a7c59a9_38 : Rule :=
  ⟨"在列入名录的湿地范围内进行下列活动，应当符合法律、法规的相关规定，并服从湿地保护机构管理：", .duty, ["科学考察、采集标本", "拍摄影视作品、举办大型群众性活动", "摆摊设点、搭建帐篷", "设置、张贴广告"]⟩
theorem rule_bef07a7c59a9_38 (i : Nat) (e : Evidence) :
    review check_bef07a7c59a9_38 i e = positive check_bef07a7c59a9_38.mode ↔
    e.scope check_bef07a7c59a9_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bef07a7c59a9_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bef07a7c59a9_38 i e
example : tests check_bef07a7c59a9_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第三十三条（节选）　矿产储量按下列规定进行登记：（一）矿产储量经批准之后，探（采）矿权人应在规定的期限内向省地质矿产行政主管部门办理储量登记；（二）设立矿山企业占用矿产储量的，应向采矿登记管理机关申报登记；（三）建设项目压覆矿产储量的，应按建设项目管理权限，向同级地质矿产行政主管部门申报登记。
按项核对办理规定
-/
def check_6f9021159113_33 : Rule :=
  ⟨"矿产储量按下列规定进行登记：", .standard, ["矿产储量经批准之后，探（采）矿权人应在规定的期限内向省地质矿产行政主管部门办理储量登记", "设立矿山企业占用矿产储量的，应向采矿登记管理机关申报登记", "建设项目压覆矿产储量的，应按建设项目管理权限，向同级地质矿产行政主管部门申报登记"]⟩
theorem rule_6f9021159113_33 (i : Nat) (e : Evidence) :
    review check_6f9021159113_33 i e = positive check_6f9021159113_33.mode ↔
    e.scope check_6f9021159113_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6f9021159113_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6f9021159113_33 i e
example : tests check_6f9021159113_33 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第二十八条（节选）　地方失信惩戒措施补充清单确定的失信惩戒措施应当限制在下列范围：（一）在行政管理和公共服务工作中，限制享受相关便利；（二）在享受财政性资金项目和政府优惠政策中，作出相应限制；（三）在日常监督管理中，列为重点监管对象，增加监督检查频次；（四）在公共资源交易中，予以信用减分、降低信用等次；（五）在评先评优中，作出相应限制；（六）法律、法规或者国家规定的其他失信惩戒措施。
按项核对办理要求
-/
def check_646339c1cae0_28 : Rule :=
  ⟨"地方失信惩戒措施补充清单确定的失信惩戒措施应当限制在下列范围：", .duty, ["在行政管理和公共服务工作中，限制享受相关便利", "在享受财政性资金项目和政府优惠政策中，作出相应限制", "在日常监督管理中，列为重点监管对象，增加监督检查频次", "在公共资源交易中，予以信用减分、降低信用等次", "在评先评优中，作出相应限制", "法律、法规或者国家规定的其他失信惩戒措施"]⟩
theorem rule_646339c1cae0_28 (i : Nat) (e : Evidence) :
    review check_646339c1cae0_28 i e = positive check_646339c1cae0_28.mode ↔
    e.scope check_646339c1cae0_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_646339c1cae0_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_646339c1cae0_28 i e
example : tests check_646339c1cae0_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第九条（节选）　职业学校的设立、变更和终止按照下列规定办理申报审批手续：（一）初等职业学校，由学校主管部门或者办学单位申报，经学校所在地的县（市）、区教育行政部门审核，报同级人民政府审批；（二）职业高级中学，由学校主管部门或者办学单位申报，经地、州、市教育行政部门审核，报同级人民政府审批；（三）中等专业学校，由州、市人民政府、地区行政公署或者省级主管部门申报，由省级教育行政部门审批；（四）技工学校由州、市人民政府、地区行政公署或者省级主管部门申报，由省级劳动行政部门和计划行政部门审批；（五）高等职业学校按照国家有关规定报批。
按项核对办理规定
-/
def check_89cfef37425b_9 : Rule :=
  ⟨"职业学校的设立、变更和终止按照下列规定办理申报审批手续：", .standard, ["初等职业学校，由学校主管部门或者办学单位申报，经学校所在地的县（市）、区教育行政部门审核，报同级人民政府审批", "职业高级中学，由学校主管部门或者办学单位申报，经地、州、市教育行政部门审核，报同级人民政府审批", "中等专业学校，由州、市人民政府、地区行政公署或者省级主管部门申报，由省级教育行政部门审批", "技工学校由州、市人民政府、地区行政公署或者省级主管部门申报，由省级劳动行政部门和计划行政部门审批", "高等职业学校按照国家有关规定报批"]⟩
theorem rule_89cfef37425b_9 (i : Nat) (e : Evidence) :
    review check_89cfef37425b_9 i e = positive check_89cfef37425b_9.mode ↔
    e.scope check_89cfef37425b_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_89cfef37425b_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_89cfef37425b_9 i e
example : tests check_89cfef37425b_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第十七条（节选）　机动车教练员在教练过程中，除应当遵守相关规定外，并遵守下列规定：（一）携带机动车驾驶证和教练员证；（二）使用教练车进行教练；（三）按照经批准的教学计划和内容开展教练；（四）不得超载和搭乘与教学无关的人员；（五）有本条例第十五条第二款规定的情形，不得从事教学活动。
按项核对办理要求
-/
def check_3448b42a8954_17 : Rule :=
  ⟨"机动车教练员在教练过程中，除应当遵守相关规定外，并遵守下列规定：", .duty, ["携带机动车驾驶证和教练员证", "使用教练车进行教练", "按照经批准的教学计划和内容开展教练", "不得超载和搭乘与教学无关的人员", "有本条例第十五条第二款规定的情形，不得从事教学活动"]⟩
theorem rule_3448b42a8954_17 (i : Nat) (e : Evidence) :
    review check_3448b42a8954_17 i e = positive check_3448b42a8954_17.mode ↔
    e.scope check_3448b42a8954_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3448b42a8954_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3448b42a8954_17 i e
example : tests check_3448b42a8954_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第十三条（节选）　入湖河道管控范围划定应当全面从严，根据湖泊及其入湖河道水质现状、保护目标，综合考虑防洪和生态环境保护需要，并符合以下要求：（一）管控范围应当包括源头至入湖口的全河段；（二）与入湖河道水体直接相连的湖库、湿地、主要支流等应当纳入管控范围；（三）管控范围不得小于依法划定的河道管理范围。
按项核对办理要求
-/
def check_4579c6346962_13 : Rule :=
  ⟨"入湖河道管控范围划定应当全面从严，根据湖泊及其入湖河道水质现状、保护目标，综合考虑防洪和生态环境保护需要，并符合以下要求：", .duty, ["管控范围应当包括源头至入湖口的全河段", "与入湖河道水体直接相连的湖库、湿地、主要支流等应当纳入管控范围", "管控范围不得小于依法划定的河道管理范围"]⟩
theorem rule_4579c6346962_13 (i : Nat) (e : Evidence) :
    review check_4579c6346962_13 i e = positive check_4579c6346962_13.mode ↔
    e.scope check_4579c6346962_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4579c6346962_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4579c6346962_13 i e
example : tests check_4579c6346962_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第十八条（节选）　单位或者个人进行下列作业和活动，应当与铁路运输企业签订安全协议，采取措施确保铁路安全后方可进行：（一）在陆上铁路桥墩、涵洞外侧起向外各100米范围内进行挖砂、取土、填土等作业；（二）在铁路隧道上方中心线两侧各200米范围内进行开挖、钻探、采空、堆载等可能影响铁路隧道安全的活动；（三）在铁路涵洞上下游各1000米范围内修建、搭建影响排水的建（构）筑物，或者在铁路涵洞内穿越管线；（四）在溃坝冲击范围和铁路用地范围重叠的区域内进行尾矿库新建、改建、扩建；（五）邻近、跨（穿）越铁路线路进行施工。
按项核对办理要求
-/
def check_89d26a5e34bd_18 : Rule :=
  ⟨"单位或者个人进行下列作业和活动，应当与铁路运输企业签订安全协议，采取措施确保铁路安全后方可进行：", .duty, ["在陆上铁路桥墩、涵洞外侧起向外各100米范围内进行挖砂、取土、填土等作业", "在铁路隧道上方中心线两侧各200米范围内进行开挖、钻探、采空、堆载等可能影响铁路隧道安全的活动", "在铁路涵洞上下游各1000米范围内修建、搭建影响排水的建（构）筑物，或者在铁路涵洞内穿越管线", "在溃坝冲击范围和铁路用地范围重叠的区域内进行尾矿库新建、改建、扩建", "邻近、跨（穿）越铁路线路进行施工"]⟩
theorem rule_89d26a5e34bd_18 (i : Nat) (e : Evidence) :
    review check_89d26a5e34bd_18 i e = positive check_89d26a5e34bd_18.mode ↔
    e.scope check_89d26a5e34bd_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_89d26a5e34bd_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_89d26a5e34bd_18 i e
example : tests check_89d26a5e34bd_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第二十一条（节选）　县级以上人民代表大会在审查本级预算草案时，对部门预算草案重点审查下列内容：（一）部门预算草案是否客观真实、全面完整；（二）部门所有收支是否编入预算，预算编制是否科学合理，是否与财政支出政策、部门职责相衔接；（三）项目库建设制度是否落实，项目支出预算是否突出重点、绩效目标是否符合实际、措施是否具体，预算安排是否细化到具体项目；（四）预算管理是否规范，结余结转规模是否适当，实施预算的措施是否可行，新增资产配置是否合理，厉行节约的原则是否落实，审计查出问题整改是否到位。
按项核对审议与决定事项
-/
def check_e7cdf2e70fbc_21 : Rule :=
  ⟨"县级以上人民代表大会在审查本级预算草案时，对部门预算草案重点审查下列内容：", .agenda, ["部门预算草案是否客观真实、全面完整", "部门所有收支是否编入预算，预算编制是否科学合理，是否与财政支出政策、部门职责相衔接", "项目库建设制度是否落实，项目支出预算是否突出重点、绩效目标是否符合实际、措施是否具体，预算安排是否细化到具体项目", "预算管理是否规范，结余结转规模是否适当，实施预算的措施是否可行，新增资产配置是否合理，厉行节约的原则是否落实，审计查出问题整改是否到位"]⟩
theorem rule_e7cdf2e70fbc_21 (i : Nat) (e : Evidence) :
    review check_e7cdf2e70fbc_21 i e = positive check_e7cdf2e70fbc_21.mode ↔
    e.scope check_e7cdf2e70fbc_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7cdf2e70fbc_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e7cdf2e70fbc_21 i e
example : tests check_e7cdf2e70fbc_21 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第二十二条（节选）　县级以上人民代表大会对政府债务重点审查下列内容：（一）债务规模是否控制在限额内，风险是否可控，防范风险的措施是否积极有效；（二）政府债务是否纳入预算管理，预算安排的还本付息支出是否与债务规模和到期债务相匹配；（三）新增一般债务限额和专项债务限额是否合理，使用和管理是否符合规定，项目预期效益是否真实可行，专项债券项目收益是否覆盖本息，是否有偿还计划和偿还资金来源；（四）对下债务限额分配是否科学合理，是否考虑各地风险防范的实际。
按项核对审议与决定事项
-/
def check_e7cdf2e70fbc_22 : Rule :=
  ⟨"县级以上人民代表大会对政府债务重点审查下列内容：", .agenda, ["债务规模是否控制在限额内，风险是否可控，防范风险的措施是否积极有效", "政府债务是否纳入预算管理，预算安排的还本付息支出是否与债务规模和到期债务相匹配", "新增一般债务限额和专项债务限额是否合理，使用和管理是否符合规定，项目预期效益是否真实可行，专项债券项目收益是否覆盖本息，是否有偿还计划和偿还资金来源", "对下债务限额分配是否科学合理，是否考虑各地风险防范的实际"]⟩
theorem rule_e7cdf2e70fbc_22 (i : Nat) (e : Evidence) :
    review check_e7cdf2e70fbc_22 i e = positive check_e7cdf2e70fbc_22.mode ↔
    e.scope check_e7cdf2e70fbc_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7cdf2e70fbc_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e7cdf2e70fbc_22 i e
example : tests check_e7cdf2e70fbc_22 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第三十七条（节选）　人大常委会、乡（镇）人民代表大会对本级预算调整方案，重点审查下列内容：（一）预算调整是否符合预算法的规定，是否符合经济社会发展实际；（二）预算调整方案是否完整、细化、可行，增加支出是否有资金来源，减少支出的理由是否充分、合理；（三）提出增加举借债务的理由是否合法、合理，新增债务项目安排是否符合规定，是否有偿还计划和偿还资金来源；（四）与预算调整有关重要事项的说明是否清晰。
按项核对审议与决定事项
-/
def check_e7cdf2e70fbc_37 : Rule :=
  ⟨"人大常委会、乡（镇）人民代表大会对本级预算调整方案，重点审查下列内容：", .agenda, ["预算调整是否符合预算法的规定，是否符合经济社会发展实际", "预算调整方案是否完整、细化、可行，增加支出是否有资金来源，减少支出的理由是否充分、合理", "提出增加举借债务的理由是否合法、合理，新增债务项目安排是否符合规定，是否有偿还计划和偿还资金来源", "与预算调整有关重要事项的说明是否清晰"]⟩
theorem rule_e7cdf2e70fbc_37 (i : Nat) (e : Evidence) :
    review check_e7cdf2e70fbc_37 i e = positive check_e7cdf2e70fbc_37.mode ↔
    e.scope check_e7cdf2e70fbc_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7cdf2e70fbc_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e7cdf2e70fbc_37 i e
example : tests check_e7cdf2e70fbc_37 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第四十五条（节选）　人大常委会、乡（镇）人民代表大会对本级决算草案重点审查下列内容：（一）收支预算执行是否落实预算法等相关法律、法规和本级人民代表大会批准预算决议的要求；（二）收入征缴是否做到依法依规，收入结构是否合理；（三）支出政策实施是否有效，重点支出和重大投资项目资金管理是否规范，绩效目标是否实现；（四）结转资金规模是否适当，结余资金处理是否符合规定；（五）本级调整预算是否有效执行；（六）财政转移支付是否及时安排、管理是否规范、结构是否优化；（七）实际举借债务规模是否控制在批准的限额内，债务结构是否合理、到期债务是否按计划偿还、资金使用是否合规，债务风险是否可控；（八）预算周转金规模是否适当，预备费使用是否符合规定；（九）超收收入的安排是否合规，预算稳定调节基金的规模是否合理、使用是否适当，是否体现跨年度预算平衡的原则；（十）部门预算管理、政府采购、国库集中支付制度是否得到执行；（十一）与决算有关重要事项的说明是否清晰。
按项核对审议与决定事项
-/
def check_e7cdf2e70fbc_45 : Rule :=
  ⟨"人大常委会、乡（镇）人民代表大会对本级决算草案重点审查下列内容：", .agenda, ["收支预算执行是否落实预算法等相关法律、法规和本级人民代表大会批准预算决议的要求", "收入征缴是否做到依法依规，收入结构是否合理", "支出政策实施是否有效，重点支出和重大投资项目资金管理是否规范，绩效目标是否实现", "结转资金规模是否适当，结余资金处理是否符合规定", "本级调整预算是否有效执行", "财政转移支付是否及时安排、管理是否规范、结构是否优化", "实际举借债务规模是否控制在批准的限额内，债务结构是否合理、到期债务是否按计划偿还、资金使用是否合规，债务风险是否可控", "预算周转金规模是否适当，预备费使用是否符合规定", "超收收入的安排是否合规，预算稳定调节基金的规模是否合理、使用是否适当，是否体现跨年度预算平衡的原则", "部门预算管理、政府采购、国库集中支付制度是否得到执行", "与决算有关重要事项的说明是否清晰"]⟩
theorem rule_e7cdf2e70fbc_45 (i : Nat) (e : Evidence) :
    review check_e7cdf2e70fbc_45 i e = positive check_e7cdf2e70fbc_45.mode ↔
    e.scope check_e7cdf2e70fbc_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7cdf2e70fbc_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e7cdf2e70fbc_45 i e
example : tests check_e7cdf2e70fbc_45 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
