import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第十六条（节选）　协商代表应当保守企业商业秘密，维护企业的正常生产、工作秩序，不得采取威胁、欺骗等方式干扰工资集体协商。
先义务后禁止分句核对
-/
def check_4a1dbb6d9782_16 : Rule :=
  ⟨⟨"协商代表", .must, "保守企业商业秘密，维护企业的正常生产、工作秩序"⟩, ⟨"协商代表", .mustNot, "采取威胁、欺骗等方式干扰工资集体协商"⟩⟩
theorem rule_4a1dbb6d9782_16 (e : Evidence) :
    review check_4a1dbb6d9782_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4a1dbb6d9782_16.first = .yes ∧ e.happened true check_4a1dbb6d9782_16.first = desired .must) ∧
      (e.applies false check_4a1dbb6d9782_16.second = .yes ∧ e.happened false check_4a1dbb6d9782_16.second = desired .mustNot) :=
  both_iff check_4a1dbb6d9782_16 e
example : tests check_4a1dbb6d9782_16 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第二十四条（节选）　旗县级以上人民政府应当做好保障农民工工资支付监控预警工作，加强农民工工资支付监控预警数据整合，对违反专用账户管理、人工费用拨付、工资支付规定等情况及时预警，动态监管工程建设项目农民工工资支付全过程。发展改革、财政、住房和城乡建设、交通运输、水行政、自然资源、能源、农牧、林业和草原等部门应当与人力资源社会保障行政部门共享工程项目审批、资金落实、劳动用工、工资支付等信息。
两项义务分句核对
-/
def check_fc13c1e6f29c_24 : Rule :=
  ⟨⟨"旗县级以上人民政府", .must, "做好保障农民工工资支付监控预警工作，加强农民工工资支付监控预警数据整合，对违反专用账户管理、人工费用拨付、工资支付规定等情况及时预警，动态监管工程建设项目农民工工资支付全过程"⟩, ⟨"发展改革、财政、住房和城乡建设、交通运输、水行政、自然资源、能源、农牧、林业和草原等部门", .must, "与人力资源社会保障行政部门共享工程项目审批、资金落实、劳动用工、工资支付等信息"⟩⟩
theorem rule_fc13c1e6f29c_24 (e : Evidence) :
    review check_fc13c1e6f29c_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fc13c1e6f29c_24.first = .yes ∧ e.happened true check_fc13c1e6f29c_24.first = desired .must) ∧
      (e.applies false check_fc13c1e6f29c_24.second = .yes ∧ e.happened false check_fc13c1e6f29c_24.second = desired .must) :=
  both_iff check_fc13c1e6f29c_24 e
example : tests check_fc13c1e6f29c_24 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第五十六条（节选）　生产经营单位应当根据本单位的事故风险特点，每年至少组织一次综合应急预案演练或者专项应急预案演练，每半年至少组织一次现场处置方案演练。人员密集场所的经营者或者管理者应当至少每半年组织一次应急演练。
两项义务分句核对
-/
def check_fafc701849f9_56 : Rule :=
  ⟨⟨"生产经营单位", .must, "根据本单位的事故风险特点，每年至少组织一次综合应急预案演练或者专项应急预案演练，每半年至少组织一次现场处置方案演练"⟩, ⟨"人员密集场所的经营者或者管理者", .must, "至少每半年组织一次应急演练"⟩⟩
theorem rule_fafc701849f9_56 (e : Evidence) :
    review check_fafc701849f9_56 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fafc701849f9_56.first = .yes ∧ e.happened true check_fafc701849f9_56.first = desired .must) ∧
      (e.applies false check_fafc701849f9_56.second = .yes ∧ e.happened false check_fafc701849f9_56.second = desired .must) :=
  both_iff check_fafc701849f9_56 e
example : tests check_fafc701849f9_56 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第十四条（节选）　宗教院校应当具备国务院《宗教事务条例》规定的设立条件，明确办学宗旨，改善办学条件，提高办学质量。宗教团体应当履行办学主体责任，加强对宗教院校的指导，落实必要的办学经费，提供必要的保障。
两项义务分句核对
-/
def check_2e018201071f_14 : Rule :=
  ⟨⟨"宗教院校", .must, "具备国务院《宗教事务条例》规定的设立条件，明确办学宗旨，改善办学条件，提高办学质量"⟩, ⟨"宗教团体", .must, "履行办学主体责任，加强对宗教院校的指导，落实必要的办学经费，提供必要的保障"⟩⟩
theorem rule_2e018201071f_14 (e : Evidence) :
    review check_2e018201071f_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_2e018201071f_14.first = .yes ∧ e.happened true check_2e018201071f_14.first = desired .must) ∧
      (e.applies false check_2e018201071f_14.second = .yes ∧ e.happened false check_2e018201071f_14.second = desired .must) :=
  both_iff check_2e018201071f_14 e
example : tests check_2e018201071f_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第二十八条（节选）　工会应当参与职工教育管理工作，开展职工群众性的文化体育和读书自学活动，组织职工开展合理化建议、技术创新、劳动和技能竞赛活动，推进职业安全健康教育和劳动保护工作。各级人民政府及有关部门和企业应当予以支持。
两项义务分句核对
-/
def check_f543a1a9dfc6_28 : Rule :=
  ⟨⟨"工会", .must, "参与职工教育管理工作，开展职工群众性的文化体育和读书自学活动，组织职工开展合理化建议、技术创新、劳动和技能竞赛活动，推进职业安全健康教育和劳动保护工作"⟩, ⟨"各级人民政府及有关部门和企业", .must, "予以支持"⟩⟩
theorem rule_f543a1a9dfc6_28 (e : Evidence) :
    review check_f543a1a9dfc6_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f543a1a9dfc6_28.first = .yes ∧ e.happened true check_f543a1a9dfc6_28.first = desired .must) ∧
      (e.applies false check_f543a1a9dfc6_28.second = .yes ∧ e.happened false check_f543a1a9dfc6_28.second = desired .must) :=
  both_iff check_f543a1a9dfc6_28 e
example : tests check_f543a1a9dfc6_28 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第四十条（节选）　建立工会的企业、事业单位、机关、社会组织应当按照每月全部职工工资总额的百分之二向工会拨缴当月工会经费。应建而未建工会的企业、事业单位、社会组织应当自上级工会批准筹建工会的次月起，每月按照全部职工工资总额的百分之二向上级工会拨缴筹备金。
两项义务分句核对
-/
def check_f543a1a9dfc6_40 : Rule :=
  ⟨⟨"建立工会的企业、事业单位、机关、社会组织", .must, "按照每月全部职工工资总额的百分之二向工会拨缴当月工会经费"⟩, ⟨"应建而未建工会的企业、事业单位、社会组织", .must, "自上级工会批准筹建工会的次月起，每月按照全部职工工资总额的百分之二向上级工会拨缴筹备金"⟩⟩
theorem rule_f543a1a9dfc6_40 (e : Evidence) :
    review check_f543a1a9dfc6_40 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f543a1a9dfc6_40.first = .yes ∧ e.happened true check_f543a1a9dfc6_40.first = desired .must) ∧
      (e.applies false check_f543a1a9dfc6_40.second = .yes ∧ e.happened false check_f543a1a9dfc6_40.second = desired .must) :=
  both_iff check_f543a1a9dfc6_40 e
example : tests check_f543a1a9dfc6_40 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第三十四条（节选）　学校应当将手机管理纳入学校日常监管，制定具体管理措施，明确统一保管的场所、方式、责任人，提供必要保管装置。学校应当通过设立校内公共电话、建立班主任沟通热线或者提供其他家长便捷联系学生的途径等措施，解决学生与家长通话需求。
两项义务分句核对
-/
def check_b3f9693070ff_34 : Rule :=
  ⟨⟨"学校", .must, "将手机管理纳入学校日常监管，制定具体管理措施，明确统一保管的场所、方式、责任人，提供必要保管装置"⟩, ⟨"学校", .must, "通过设立校内公共电话、建立班主任沟通热线或者提供其他家长便捷联系学生的途径等措施，解决学生与家长通话需求"⟩⟩
theorem rule_b3f9693070ff_34 (e : Evidence) :
    review check_b3f9693070ff_34 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b3f9693070ff_34.first = .yes ∧ e.happened true check_b3f9693070ff_34.first = desired .must) ∧
      (e.applies false check_b3f9693070ff_34.second = .yes ∧ e.happened false check_b3f9693070ff_34.second = desired .must) :=
  both_iff check_b3f9693070ff_34 e
example : tests check_b3f9693070ff_34 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第二十八条（节选）　企业事业单位和其他生产经营者应当执行国家和自治区污染物排放标准，遵守本单位的重点污染物排放总量控制指标，不得超过国家和自治区规定的污染物排放标准或者重点污染物排放总量控制指标排放污染物。
先义务后禁止分句核对
-/
def check_9dc84a2dd00b_28 : Rule :=
  ⟨⟨"企业事业单位和其他生产经营者", .must, "执行国家和自治区污染物排放标准，遵守本单位的重点污染物排放总量控制指标"⟩, ⟨"企业事业单位和其他生产经营者", .mustNot, "超过国家和自治区规定的污染物排放标准或者重点污染物排放总量控制指标排放污染物"⟩⟩
theorem rule_9dc84a2dd00b_28 (e : Evidence) :
    review check_9dc84a2dd00b_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9dc84a2dd00b_28.first = .yes ∧ e.happened true check_9dc84a2dd00b_28.first = desired .must) ∧
      (e.applies false check_9dc84a2dd00b_28.second = .yes ∧ e.happened false check_9dc84a2dd00b_28.second = desired .mustNot) :=
  both_iff check_9dc84a2dd00b_28 e
example : tests check_9dc84a2dd00b_28 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第五十五条（节选）　盟行政公署、设区的市人民政府生态环境主管部门应当加强派出机构执法队伍建设，定期开展执法质量考评，依法纠正违法或者不当执法行为。派出机构应当遵循处罚法定、公正公开、过罚相当、处罚与教育相结合的原则，严格遵守法定权限、法定程序和执法标准，全面落实行政执法公示、全过程记录、重大执法决定法制审核制度，主动接受监督。
两项义务分句核对
-/
def check_9dc84a2dd00b_55 : Rule :=
  ⟨⟨"盟行政公署、设区的市人民政府生态环境主管部门", .must, "加强派出机构执法队伍建设，定期开展执法质量考评，依法纠正违法或者不当执法行为"⟩, ⟨"派出机构", .must, "遵循处罚法定、公正公开、过罚相当、处罚与教育相结合的原则，严格遵守法定权限、法定程序和执法标准，全面落实行政执法公示、全过程记录、重大执法决定法制审核制度，主动接受监督"⟩⟩
theorem rule_9dc84a2dd00b_55 (e : Evidence) :
    review check_9dc84a2dd00b_55 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9dc84a2dd00b_55.first = .yes ∧ e.happened true check_9dc84a2dd00b_55.first = desired .must) ∧
      (e.applies false check_9dc84a2dd00b_55.second = .yes ∧ e.happened false check_9dc84a2dd00b_55.second = desired .must) :=
  both_iff check_9dc84a2dd00b_55 e
example : tests check_9dc84a2dd00b_55 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第六条（节选）　教育行政部门、学校应当对学生加强电动自行车道路交通、消防等法律、法规和安全知识的教育，将其纳入法治宣传教育内容。广播、电视、报刊、网络等新闻媒体应当开展电动自行车文明出行公益宣传，普及电动自行车道路交通、消防等法律、法规和安全知识。
两项义务分句核对
-/
def check_9139632c2e46_6 : Rule :=
  ⟨⟨"教育行政部门、学校", .must, "对学生加强电动自行车道路交通、消防等法律、法规和安全知识的教育，将其纳入法治宣传教育内容"⟩, ⟨"广播、电视、报刊、网络等新闻媒体", .must, "开展电动自行车文明出行公益宣传，普及电动自行车道路交通、消防等法律、法规和安全知识"⟩⟩
theorem rule_9139632c2e46_6 (e : Evidence) :
    review check_9139632c2e46_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9139632c2e46_6.first = .yes ∧ e.happened true check_9139632c2e46_6.first = desired .must) ∧
      (e.applies false check_9139632c2e46_6.second = .yes ∧ e.happened false check_9139632c2e46_6.second = desired .must) :=
  both_iff check_9139632c2e46_6 e
example : tests check_9139632c2e46_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第十二条（节选）　文化、新闻出版、广播影视等机构和团体应当以铸牢中华民族共同体意识为工作主线，发挥各自的优势，广泛开展科普宣传活动。各类传播媒体和科技馆（站）、图书馆、博物馆、文化馆（站）等文化场所及乌兰牧骑等文艺团体应当利用其资源和设施，开展各族人民群众喜闻乐见、形式多样的科普宣传活动。
两项义务分句核对
-/
def check_f6e0eb5eba3b_12 : Rule :=
  ⟨⟨"文化、新闻出版、广播影视等机构和团体", .must, "以铸牢中华民族共同体意识为工作主线，发挥各自的优势，广泛开展科普宣传活动"⟩, ⟨"各类传播媒体和科技馆（站）、图书馆、博物馆、文化馆（站）等文化场所及乌兰牧骑等文艺团体", .must, "利用其资源和设施，开展各族人民群众喜闻乐见、形式多样的科普宣传活动"⟩⟩
theorem rule_f6e0eb5eba3b_12 (e : Evidence) :
    review check_f6e0eb5eba3b_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f6e0eb5eba3b_12.first = .yes ∧ e.happened true check_f6e0eb5eba3b_12.first = desired .must) ∧
      (e.applies false check_f6e0eb5eba3b_12.second = .yes ∧ e.happened false check_f6e0eb5eba3b_12.second = desired .must) :=
  both_iff check_f6e0eb5eba3b_12 e
example : tests check_f6e0eb5eba3b_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第八条（节选）　旗县级以上人民政府财政部门应当建立健全定量和定性相结合的共性绩效指标框架；各行业主管部门应当构建分行业、分领域、分层次的核心绩效指标和标准体系，实现科学合理、细化量化、可比可测、动态调整、共建共享。
两项义务分句核对
-/
def check_dab818efd14d_8 : Rule :=
  ⟨⟨"旗县级以上人民政府财政部门", .must, "建立健全定量和定性相结合的共性绩效指标框架"⟩, ⟨"各行业主管部门", .must, "构建分行业、分领域、分层次的核心绩效指标和标准体系，实现科学合理、细化量化、可比可测、动态调整、共建共享"⟩⟩
theorem rule_dab818efd14d_8 (e : Evidence) :
    review check_dab818efd14d_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_dab818efd14d_8.first = .yes ∧ e.happened true check_dab818efd14d_8.first = desired .must) ∧
      (e.applies false check_dab818efd14d_8.second = .yes ∧ e.happened false check_dab818efd14d_8.second = desired .must) :=
  both_iff check_dab818efd14d_8 e
example : tests check_dab818efd14d_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
