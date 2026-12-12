import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第二十七条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明、立法依据对照表，并提供必要的参阅资料。
并列行为核对
-/
def check_36c6976a8d08_27 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明、立法依据对照表", .none, "提供必要的参阅资料"⟩
theorem rule_36c6976a8d08_27 (e : Evidence) :
    review check_36c6976a8d08_27 e = .met ↔ fulfilled check_36c6976a8d08_27 e :=
  met_iff check_36c6976a8d08_27 e
example : tests check_36c6976a8d08_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第二十二条（节选）　市人大常委会应当将讨论、决定重大事项的有关情况向市人民代表大会报告并依法向社会公开。
并列依据核对
-/
def check_99d4e1d7223e_22 : Rule := ⟨"市人大常委会", "将讨论、决定重大事项的有关情况向市人民代表大会报告", .legalBasis "依法", "向社会公开"⟩
theorem rule_99d4e1d7223e_22 (e : Evidence) :
    review check_99d4e1d7223e_22 e = .met ↔ fulfilled check_99d4e1d7223e_22 e :=
  met_iff check_99d4e1d7223e_22 e
example : tests check_99d4e1d7223e_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第十九条（节选）　公积金管理中心应当按国家有关规定向市财政部门和公积金管委会报送财务报告，并将年度财务报告向社会公布。
并列行为核对
-/
def check_13fe8609b061_19 : Rule := ⟨"公积金管理中心", "按国家有关规定向市财政部门和公积金管委会报送财务报告", .none, "将年度财务报告向社会公布"⟩
theorem rule_13fe8609b061_19 (e : Evidence) :
    review check_13fe8609b061_19 e = .met ↔ fulfilled check_13fe8609b061_19 e :=
  met_iff check_13fe8609b061_19 e
example : tests check_13fe8609b061_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第十三条（节选）　经营者对可能危及消费者人身安全的体育项目，应当就器材使用方式、安全要求等作出说明，设立醒目的警示标志，并采取相应的防范措施。
并列行为核对
-/
def check_94c101192deb_13 : Rule := ⟨"经营者对可能危及消费者人身安全的体育项目，", "就器材使用方式、安全要求等作出说明，设立醒目的警示标志", .none, "采取相应的防范措施"⟩
theorem rule_94c101192deb_13 (e : Evidence) :
    review check_94c101192deb_13 e = .met ↔ fulfilled check_94c101192deb_13 e :=
  met_iff check_94c101192deb_13 e
example : tests check_94c101192deb_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第十八条（节选）　发生安全事故时，经营者应当启动应急预案，及时救助和保护现场，并向有关部门报告。
并列行为核对
-/
def check_94c101192deb_18 : Rule := ⟨"发生安全事故时，经营者", "启动应急预案，及时救助和保护现场", .none, "向有关部门报告"⟩
theorem rule_94c101192deb_18 (e : Evidence) :
    review check_94c101192deb_18 e = .met ↔ fulfilled check_94c101192deb_18 e :=
  met_iff check_94c101192deb_18 e
example : tests check_94c101192deb_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第二十条（节选）　经营者组织户外运动，应当告知可能存在的风险，采取相应的防范措施，并按照规定配备社会体育指导人员、救助人员。
并列行为核对
-/
def check_94c101192deb_20 : Rule := ⟨"经营者组织户外运动，", "告知可能存在的风险，采取相应的防范措施", .none, "按照规定配备社会体育指导人员、救助人员"⟩
theorem rule_94c101192deb_20 (e : Evidence) :
    review check_94c101192deb_20 e = .met ↔ fulfilled check_94c101192deb_20 e :=
  met_iff check_94c101192deb_20 e
example : tests check_94c101192deb_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第十一条（节选）　从事公共供水工程勘察、设计、施工和监理的单位，应当具有国家规定的相应资质，并遵守国家相关技术标准和规范。
并列行为核对
-/
def check_eebe28fada6e_11 : Rule := ⟨"从事公共供水工程勘察、设计、施工和监理的单位，", "具有国家规定的相应资质", .none, "遵守国家相关技术标准和规范"⟩
theorem rule_eebe28fada6e_11 (e : Evidence) :
    review check_eebe28fada6e_11 e = .met ↔ fulfilled check_eebe28fada6e_11 e :=
  met_iff check_eebe28fada6e_11 e
example : tests check_eebe28fada6e_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第二十七条（节选）　非居民用户应当按照用水指标用水，并采取措施提高水的重复利用率。
并列行为核对
-/
def check_eebe28fada6e_27 : Rule := ⟨"非居民用户", "按照用水指标用水", .none, "采取措施提高水的重复利用率"⟩
theorem rule_eebe28fada6e_27 (e : Evidence) :
    review check_eebe28fada6e_27 e = .met ↔ fulfilled check_eebe28fada6e_27 e :=
  met_iff check_eebe28fada6e_27 e
example : tests check_eebe28fada6e_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第五条（节选）　市及区（市）县人民政府及其供热用热主管部门，应当鼓励建设低能耗、低污染的供热项目，限制并逐步取消高能耗、高污染的供热项目。
并列行为核对
-/
def check_374104cb7bb5_5 : Rule := ⟨"市及区（市）县人民政府及其供热用热主管部门，", "鼓励建设低能耗、低污染的供热项目，限制", .none, "逐步取消高能耗、高污染的供热项目"⟩
theorem rule_374104cb7bb5_5 (e : Evidence) :
    review check_374104cb7bb5_5 e = .met ↔ fulfilled check_374104cb7bb5_5 e :=
  met_iff check_374104cb7bb5_5 e
example : tests check_374104cb7bb5_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第十四条（节选）　符合条件的科技企业孵化器应当认定为高新技术企业并享受高新技术企业的优惠政策。
并列行为核对
-/
def check_48f4f5e7cbf3_14 : Rule := ⟨"符合条件的科技企业孵化器", "认定为高新技术企业", .none, "享受高新技术企业的优惠政策"⟩
theorem rule_48f4f5e7cbf3_14 (e : Evidence) :
    review check_48f4f5e7cbf3_14 e = .met ↔ fulfilled check_48f4f5e7cbf3_14 e :=
  met_iff check_48f4f5e7cbf3_14 e
example : tests check_48f4f5e7cbf3_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第二十七条（节选）　施工产生的渣土、垃圾等应当定点堆放，并按照指定的时间、路线和地点排放。
并列行为核对
-/
def check_9298c057eda6_27 : Rule := ⟨"施工产生的渣土、垃圾等", "定点堆放", .none, "按照指定的时间、路线和地点排放"⟩
theorem rule_9298c057eda6_27 (e : Evidence) :
    review check_9298c057eda6_27 e = .met ↔ fulfilled check_9298c057eda6_27 e :=
  met_iff check_9298c057eda6_27 e
example : tests check_9298c057eda6_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第九条（节选）　承担城市市政设施设计、施工、监理的单位，应当具有相应的资质，并按照资质等级承担相应的城市市政设施工程的设计、施工、监理项目。
并列行为核对
-/
def check_ab2ca66d99b5_9 : Rule := ⟨"承担城市市政设施设计、施工、监理的单位，", "具有相应的资质", .none, "按照资质等级承担相应的城市市政设施工程的设计、施工、监理项目"⟩
theorem rule_ab2ca66d99b5_9 (e : Evidence) :
    review check_ab2ca66d99b5_9 e = .met ↔ fulfilled check_ab2ca66d99b5_9 e :=
  met_iff check_ab2ca66d99b5_9 e
example : tests check_ab2ca66d99b5_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第十八条（节选）　城市市政设施养护、维修作业应当避开交通高峰时间，并在规定的期限内完工。
并列行为核对
-/
def check_ab2ca66d99b5_18 : Rule := ⟨"城市市政设施养护、维修作业", "避开交通高峰时间", .none, "在规定的期限内完工"⟩
theorem rule_ab2ca66d99b5_18 (e : Evidence) :
    review check_ab2ca66d99b5_18 e = .met ↔ fulfilled check_ab2ca66d99b5_18 e :=
  met_iff check_ab2ca66d99b5_18 e
example : tests check_ab2ca66d99b5_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第四十九条（节选）　利用路灯电源接线照明，应当征得市政设施行政主管部门同意，并按规定办理用电手续。
并列行为核对
-/
def check_ab2ca66d99b5_49 : Rule := ⟨"利用路灯电源接线照明，", "征得市政设施行政主管部门同意", .none, "按规定办理用电手续"⟩
theorem rule_ab2ca66d99b5_49 (e : Evidence) :
    review check_ab2ca66d99b5_49 e = .met ↔ fulfilled check_ab2ca66d99b5_49 e :=
  met_iff check_ab2ca66d99b5_49 e
example : tests check_ab2ca66d99b5_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第二十六条（节选）　瓶装燃气实行直接配送制度，燃气经营者应当为燃气用户直接配送气瓶并负责安装。
并列行为核对
-/
def check_5f04f24adbbb_26 : Rule := ⟨"瓶装燃气实行直接配送制度，燃气经营者", "为燃气用户直接配送气瓶", .none, "负责安装"⟩
theorem rule_5f04f24adbbb_26 (e : Evidence) :
    review check_5f04f24adbbb_26 e = .met ↔ fulfilled check_5f04f24adbbb_26 e :=
  met_iff check_5f04f24adbbb_26 e
example : tests check_5f04f24adbbb_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第二十一条（节选）　市、区（市）县人民政府及其有关部门应当建立健全与外商投资企业的政企沟通机制，通过实地走访、座谈会商、网络征询等方式广泛听取外商投资企业意见建议，及时了解并帮助企业解决生产经营中遇到的问题。
并列行为核对
-/
def check_f976b1814a85_21 : Rule := ⟨"市、区（市）县人民政府及其有关部门", "建立健全与外商投资企业的政企沟通机制，通过实地走访、座谈会商、网络征询等方式广泛听取外商投资企业意见建议，及时了解", .none, "帮助企业解决生产经营中遇到的问题"⟩
theorem rule_f976b1814a85_21 (e : Evidence) :
    review check_f976b1814a85_21 e = .met ↔ fulfilled check_f976b1814a85_21 e :=
  met_iff check_f976b1814a85_21 e
example : tests check_f976b1814a85_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第二十四条（节选）　相关生产经营单位应当落实安全公告制度要求，开展日常安全风险辨识和事故隐患排查，并将结果在经营（作业）场所和相关网站进行安全公告。
并列行为核对
-/
def check_a35407d43299_24 : Rule := ⟨"相关生产经营单位", "落实安全公告制度要求，开展日常安全风险辨识和事故隐患排查", .none, "将结果在经营（作业）场所和相关网站进行安全公告"⟩
theorem rule_a35407d43299_24 (e : Evidence) :
    review check_a35407d43299_24 e = .met ↔ fulfilled check_a35407d43299_24 e :=
  met_iff check_a35407d43299_24 e
example : tests check_a35407d43299_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第五十一条（节选）　举办重要会议、大型活动以及国家法定节假日等特殊时期，市及区（市）县人民政府负有安全生产监督管理职责的部门应当根据法律、法规，结合各自职责制定专项安全生产管控措施，并组织落实。
并列行为核对
-/
def check_a35407d43299_51 : Rule := ⟨"举办重要会议、大型活动以及国家法定节假日等特殊时期，市及区（市）县人民政府负有安全生产监督管理职责的部门", "根据法律、法规，结合各自职责制定专项安全生产管控措施", .none, "组织落实"⟩
theorem rule_a35407d43299_51 (e : Evidence) :
    review check_a35407d43299_51 e = .met ↔ fulfilled check_a35407d43299_51 e :=
  met_iff check_a35407d43299_51 e
example : tests check_a35407d43299_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第十三条（节选）　成立志愿服务组织，应当依法在市及区（市）县民政主管部门登记，并接受其监督和管理。
并列行为核对
-/
def check_674908747713_13 : Rule := ⟨"成立志愿服务组织，", "依法在市及区（市）县民政主管部门登记", .none, "接受其监督和管理"⟩
theorem rule_674908747713_13 (e : Evidence) :
    review check_674908747713_13 e = .met ↔ fulfilled check_674908747713_13 e :=
  met_iff check_674908747713_13 e
example : tests check_674908747713_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第四十条（节选）　本市应当争取国家和省有关政策，制定并完善推进大连东北亚国际航运中心建设和航运业发展的措施。
并列行为核对
-/
def check_701ef0267459_40 : Rule := ⟨"本市", "争取国家和省有关政策，制定", .none, "完善推进大连东北亚国际航运中心建设和航运业发展的措施"⟩
theorem rule_701ef0267459_40 (e : Evidence) :
    review check_701ef0267459_40 e = .met ↔ fulfilled check_701ef0267459_40 e :=
  met_iff check_701ef0267459_40 e
example : tests check_701ef0267459_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第二十六条（节选）　在本市设立旅行社，应当符合法定条件，依法办理工商登记，并取得相应的业务经营许可。
并列行为核对
-/
def check_fbac4d2b03b2_26 : Rule := ⟨"在本市设立旅行社，", "符合法定条件，依法办理工商登记", .none, "取得相应的业务经营许可"⟩
theorem rule_fbac4d2b03b2_26 (e : Evidence) :
    review check_fbac4d2b03b2_26 e = .met ↔ fulfilled check_fbac4d2b03b2_26 e :=
  met_iff check_fbac4d2b03b2_26 e
example : tests check_fbac4d2b03b2_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第三十四条（节选）　景区开放应当符合法律、法规规定的条件，并听取旅游主管部门的意见。
并列行为核对
-/
def check_fbac4d2b03b2_34 : Rule := ⟨"景区开放", "符合法律、法规规定的条件", .none, "听取旅游主管部门的意见"⟩
theorem rule_fbac4d2b03b2_34 (e : Evidence) :
    review check_fbac4d2b03b2_34 e = .met ↔ fulfilled check_fbac4d2b03b2_34 e :=
  met_iff check_fbac4d2b03b2_34 e
example : tests check_fbac4d2b03b2_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第三十六条（节选）　景区应当公布由其主管部门核定的最大承载量，制定和实施旅游者流量控制方案，并设置监控、分流系统。
并列行为核对
-/
def check_fbac4d2b03b2_36 : Rule := ⟨"景区", "公布由其主管部门核定的最大承载量，制定和实施旅游者流量控制方案", .none, "设置监控、分流系统"⟩
theorem rule_fbac4d2b03b2_36 (e : Evidence) :
    review check_fbac4d2b03b2_36 e = .met ↔ fulfilled check_fbac4d2b03b2_36 e :=
  met_iff check_fbac4d2b03b2_36 e
example : tests check_fbac4d2b03b2_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第三十九条（节选）　取得相应质量标准等级的旅游经营者应当规范使用质量等级称谓和标识，并按照相应的质量等级提供服务。
并列行为核对
-/
def check_fbac4d2b03b2_39 : Rule := ⟨"取得相应质量标准等级的旅游经营者", "规范使用质量等级称谓和标识", .none, "按照相应的质量等级提供服务"⟩
theorem rule_fbac4d2b03b2_39 (e : Evidence) :
    review check_fbac4d2b03b2_39 e = .met ↔ fulfilled check_fbac4d2b03b2_39 e :=
  met_iff check_fbac4d2b03b2_39 e
example : tests check_fbac4d2b03b2_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第九条（节选）　建设殡仪馆、公墓、骨灰堂、殡仪服务站应当符合本市殡葬设施建设专项规划和法律、法规规定的条件，并依法办理用地、建设和其他手续。
并列依据核对
-/
def check_e2dbbb55ca39_9 : Rule := ⟨"建设殡仪馆、公墓、骨灰堂、殡仪服务站", "符合本市殡葬设施建设专项规划和法律、法规规定的条件", .legalBasis "依法", "办理用地、建设和其他手续"⟩
theorem rule_e2dbbb55ca39_9 (e : Evidence) :
    review check_e2dbbb55ca39_9 e = .met ↔ fulfilled check_e2dbbb55ca39_9 e :=
  met_iff check_e2dbbb55ca39_9 e
example : tests check_e2dbbb55ca39_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第三十一条（节选）　市及区（市）县人民政府应当根据灾害性天气警报、气象灾害预警信号，及时启动相应气象灾害应急预案，向社会发布，并报告上一级人民政府；
并列行为核对
-/
def check_d349e684a890_31 : Rule := ⟨"市及区（市）县人民政府", "根据灾害性天气警报、气象灾害预警信号，及时启动相应气象灾害应急预案，向社会发布", .none, "报告上一级人民政府"⟩
theorem rule_d349e684a890_31 (e : Evidence) :
    review check_d349e684a890_31 e = .met ↔ fulfilled check_d349e684a890_31 e :=
  met_iff check_d349e684a890_31 e
example : tests check_d349e684a890_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第二十七条（节选）　法律援助人员应当在案件办结三十日内，制作结案报告，并按照档案管理规定将法律援助过程中形成的法律文书、相关资料整理归档，
并列行为核对
-/
def check_ba7f9f4980ba_27 : Rule := ⟨"法律援助人员", "在案件办结三十日内，制作结案报告", .none, "按照档案管理规定将法律援助过程中形成的法律文书、相关资料整理归档"⟩
theorem rule_ba7f9f4980ba_27 (e : Evidence) :
    review check_ba7f9f4980ba_27 e = .met ↔ fulfilled check_ba7f9f4980ba_27 e :=
  met_iff check_ba7f9f4980ba_27 e
example : tests check_ba7f9f4980ba_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第二十五条（节选）　确需改变的，应当在符合海洋功能区划的前提下，报有审批权的人民政府批准，并办理变更登记。
并列行为核对
-/
def check_b0d9c219fc9c_25 : Rule := ⟨"确需改变的，", "在符合海洋功能区划的前提下，报有审批权的人民政府批准", .none, "办理变更登记"⟩
theorem rule_b0d9c219fc9c_25 (e : Evidence) :
    review check_b0d9c219fc9c_25 e = .met ↔ fulfilled check_b0d9c219fc9c_25 e :=
  met_iff check_b0d9c219fc9c_25 e
example : tests check_b0d9c219fc9c_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第十二条（节选）　本市应当建立市、区（市）县两级湾长制，并设立乡级巡海员。
并列行为核对
-/
def check_5dad91f0e2d5_12 : Rule := ⟨"本市", "建立市、区（市）县两级湾长制", .none, "设立乡级巡海员"⟩
theorem rule_5dad91f0e2d5_12 (e : Evidence) :
    review check_5dad91f0e2d5_12 e = .met ↔ fulfilled check_5dad91f0e2d5_12 e :=
  met_iff check_5dad91f0e2d5_12 e
example : tests check_5dad91f0e2d5_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第四十七条（节选）　在本市港口水域内航行、作业及停泊的船舶，根据有关规定需要对其排污设备实施铅封的，应当向海事管理机构提出申请，并接受监督管理。
并列行为核对
-/
def check_5dad91f0e2d5_47 : Rule := ⟨"在本市港口水域内航行、作业及停泊的船舶，根据有关规定需要对其排污设备实施铅封的，", "向海事管理机构提出申请", .none, "接受监督管理"⟩
theorem rule_5dad91f0e2d5_47 (e : Evidence) :
    review check_5dad91f0e2d5_47 e = .met ↔ fulfilled check_5dad91f0e2d5_47 e :=
  met_iff check_5dad91f0e2d5_47 e
example : tests check_5dad91f0e2d5_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第二十九条（节选）　村民委员会、居民委员会、机关、团体、企业、事业单位建立的志愿消防队，应当经常组织开展有针对性的消防业务训练并定期开展灭火演练。
并列时效核对
-/
def check_f8dcfaf8042b_29 : Rule := ⟨"村民委员会、居民委员会、机关、团体、企业、事业单位建立的志愿消防队，", "经常组织开展有针对性的消防业务训练", .timing "定期", "开展灭火演练"⟩
theorem rule_f8dcfaf8042b_29 (e : Evidence) :
    review check_f8dcfaf8042b_29 e = .met ↔ fulfilled check_f8dcfaf8042b_29 e :=
  met_iff check_f8dcfaf8042b_29 e
example : tests check_f8dcfaf8042b_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第六十三条（节选）　市及区（市）县生态环境主管部门和其他负有环境保护监督管理职责的部门，应当将排放污染物的企业事业单位和其他生产经营者的环境基础类信息和不良类信息，记入企业环境信用记录并纳入市公共信用信息管理平台。
并列行为核对
-/
def check_320925f3caed_63 : Rule := ⟨"市及区（市）县生态环境主管部门和其他负有环境保护监督管理职责的部门，", "将排放污染物的企业事业单位和其他生产经营者的环境基础类信息和不良类信息，记入企业环境信用记录", .none, "纳入市公共信用信息管理平台"⟩
theorem rule_320925f3caed_63 (e : Evidence) :
    review check_320925f3caed_63 e = .met ↔ fulfilled check_320925f3caed_63 e :=
  met_iff check_320925f3caed_63 e
example : tests check_320925f3caed_63 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第三十七条（节选）　从事城市生活垃圾经营性收集、运输服务的单位，应当依法取得城市生活垃圾经营性清扫、收集、运输服务许可证，并依法签订收集、运输经营协议。
并列依据核对
-/
def check_4f9a76a581cd_37 : Rule := ⟨"从事城市生活垃圾经营性收集、运输服务的单位，", "依法取得城市生活垃圾经营性清扫、收集、运输服务许可证", .legalBasis "依法", "签订收集、运输经营协议"⟩
theorem rule_4f9a76a581cd_37 (e : Evidence) :
    review check_4f9a76a581cd_37 e = .met ↔ fulfilled check_4f9a76a581cd_37 e :=
  met_iff check_4f9a76a581cd_37 e
example : tests check_4f9a76a581cd_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第四十二条（节选）　从事城市生活垃圾经营性处置服务的单位，应当依法取得城市生活垃圾经营性处置服务许可证，并依法签订处置经营协议。
并列依据核对
-/
def check_4f9a76a581cd_42 : Rule := ⟨"从事城市生活垃圾经营性处置服务的单位，", "依法取得城市生活垃圾经营性处置服务许可证", .legalBasis "依法", "签订处置经营协议"⟩
theorem rule_4f9a76a581cd_42 (e : Evidence) :
    review check_4f9a76a581cd_42 e = .met ↔ fulfilled check_4f9a76a581cd_42 e :=
  met_iff check_4f9a76a581cd_42 e
example : tests check_4f9a76a581cd_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第八条（节选）　畜禽养殖场、养殖小区、养殖专业户、养殖散户是畜禽养殖污染防治责任主体，应当采取措施防止环境污染，对畜禽粪便、污水进行资源化利用和无害化处理，并依法接受生态环境和农业农村等主管部门的监督检查。
并列依据核对
-/
def check_2ee7efad73e6_8 : Rule := ⟨"畜禽养殖场、养殖小区、养殖专业户、养殖散户是畜禽养殖污染防治责任主体，", "采取措施防止环境污染，对畜禽粪便、污水进行资源化利用和无害化处理", .legalBasis "依法", "接受生态环境和农业农村等主管部门的监督检查"⟩
theorem rule_2ee7efad73e6_8 (e : Evidence) :
    review check_2ee7efad73e6_8 e = .met ↔ fulfilled check_2ee7efad73e6_8 e :=
  met_iff check_2ee7efad73e6_8 e
example : tests check_2ee7efad73e6_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第十七条（节选）　污染防治配套设施应当符合相关标准，并保证其正常使用。
并列行为核对
-/
def check_2ee7efad73e6_17 : Rule := ⟨"污染防治配套设施", "符合相关标准", .none, "保证其正常使用"⟩
theorem rule_2ee7efad73e6_17 (e : Evidence) :
    review check_2ee7efad73e6_17 e = .met ↔ fulfilled check_2ee7efad73e6_17 e :=
  met_iff check_2ee7efad73e6_17 e
example : tests check_2ee7efad73e6_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第十二条（节选）　展会举办时间在三日以上的，展会管理部门认为确有必要，主办方应当设置知识产权纠纷受理窗口，公开知识产权投诉渠道、投诉方式等相关信息，并按照国家有关规定协调处理知识产权纠纷。
并列行为核对
-/
def check_7c7a67370032_12 : Rule := ⟨"展会举办时间在三日以上的，展会管理部门认为确有必要，主办方", "设置知识产权纠纷受理窗口，公开知识产权投诉渠道、投诉方式等相关信息", .none, "按照国家有关规定协调处理知识产权纠纷"⟩
theorem rule_7c7a67370032_12 (e : Evidence) :
    review check_7c7a67370032_12 e = .met ↔ fulfilled check_7c7a67370032_12 e :=
  met_iff check_7c7a67370032_12 e
example : tests check_7c7a67370032_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第十四条（节选）　市及区（市）县人民政府知识产权主管部门、知识产权管理部门应当畅通知识产权纠纷受理渠道，简化受理程序，加强对知识产权侵权集中的重点领域和易发风险区域的监督检查，并推进知识产权保护跨区域联合执法协作。
并列行为核对
-/
def check_7c7a67370032_14 : Rule := ⟨"市及区（市）县人民政府知识产权主管部门、知识产权管理部门", "畅通知识产权纠纷受理渠道，简化受理程序，加强对知识产权侵权集中的重点领域和易发风险区域的监督检查", .none, "推进知识产权保护跨区域联合执法协作"⟩
theorem rule_7c7a67370032_14 (e : Evidence) :
    review check_7c7a67370032_14 e = .met ↔ fulfilled check_7c7a67370032_14 e :=
  met_iff check_7c7a67370032_14 e
example : tests check_7c7a67370032_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第四十八条（节选）　轨道交通建设、运营发生突发事件，轨道交通建设、运营单位应当按照轨道交通突发事件应急预案及时采取措施、组织抢救、疏散人员、公布信息，及时向轨道交通建设管理机构、运营行政主管部门等有关部门报告，并报告市人民政府。
并列行为核对
-/
def check_146540e08c10_48 : Rule := ⟨"轨道交通建设、运营发生突发事件，轨道交通建设、运营单位", "按照轨道交通突发事件应急预案及时采取措施、组织抢救、疏散人员、公布信息，及时向轨道交通建设管理机构、运营行政主管部门等有关部门报告", .none, "报告市人民政府"⟩
theorem rule_146540e08c10_48 (e : Evidence) :
    review check_146540e08c10_48 e = .met ↔ fulfilled check_146540e08c10_48 e :=
  met_iff check_146540e08c10_48 e
example : tests check_146540e08c10_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第十三条（节选）　文物古迹的修缮应当依法报经主管部门批准，并保持其原貌。
并列行为核对
-/
def check_5dda7c4c56ac_13 : Rule := ⟨"文物古迹的修缮", "依法报经主管部门批准", .none, "保持其原貌"⟩
theorem rule_5dda7c4c56ac_13 (e : Evidence) :
    review check_5dda7c4c56ac_13 e = .met ↔ fulfilled check_5dda7c4c56ac_13 e :=
  met_iff check_5dda7c4c56ac_13 e
example : tests check_5dda7c4c56ac_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第十九条（节选）　市人民政府及其港口主管部门，应当协同国家有关行使港口监督管理权的机构制定并实施内陆干港建设规划，
并列行为核对
-/
def check_073d63c669fb_19 : Rule := ⟨"市人民政府及其港口主管部门，", "协同国家有关行使港口监督管理权的机构制定", .none, "实施内陆干港建设规划"⟩
theorem rule_073d63c669fb_19 (e : Evidence) :
    review check_073d63c669fb_19 e = .met ↔ fulfilled check_073d63c669fb_19 e :=
  met_iff check_073d63c669fb_19 e
example : tests check_073d63c669fb_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第三十一条（节选）　从事危险货物港口作业的企业，应当依法取得危险货物港口作业资质认定，并在作业开始二十四小时前向港口主管部门报告。
并列行为核对
-/
def check_073d63c669fb_31 : Rule := ⟨"从事危险货物港口作业的企业，", "依法取得危险货物港口作业资质认定", .none, "在作业开始二十四小时前向港口主管部门报告"⟩
theorem rule_073d63c669fb_31 (e : Evidence) :
    review check_073d63c669fb_31 e = .met ↔ fulfilled check_073d63c669fb_31 e :=
  met_iff check_073d63c669fb_31 e
example : tests check_073d63c669fb_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第二十一条（节选）　高新区应当设立科技创新资金，并逐步增加投入，
并列行为核对
-/
def check_6a15cea3ea74_21 : Rule := ⟨"高新区", "设立科技创新资金", .none, "逐步增加投入"⟩
theorem rule_6a15cea3ea74_21 (e : Evidence) :
    review check_6a15cea3ea74_21 e = .met ↔ fulfilled check_6a15cea3ea74_21 e :=
  met_iff check_6a15cea3ea74_21 e
example : tests check_6a15cea3ea74_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
