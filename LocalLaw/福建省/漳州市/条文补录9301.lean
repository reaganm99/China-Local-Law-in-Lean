import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第二十六条（节选）　漳州古城范围内的经营业态以有利于传承历史文化、本地特色的文化旅游产业为主，鼓励经营或者开展下列项目和活动：（一）宣传、推广漳州卤面、面煎粿、四果汤等本地特色小吃；（二）组织、开展芗剧、布袋木偶戏、锦歌、大鼓凉伞等地方特色文艺活动、传统民俗节庆；（三）传承、弘扬漳州木版年画、剪纸、漳绣、棉花画等本土民间传统工艺以及竹器、碳精画等老行当、老手艺；（四）宣传、推广“漳州三宝”水仙花、片仔癀、八宝印泥等漳州特产、技艺和文化；（五）开设特色主题博物馆、艺术馆、工艺大师或者名人工作室，设立漳州历史名人、文化研究基地，开展民间工艺品交易、展示等活动；（六）发展特色文创、民俗客栈、温泉等特色文旅产业；（七）其他有利于漳州古城保护和历史文化传承、传播的活动。
按项核对政策支持
-/
def check_ee2e672cd247_26 : Rule :=
  ⟨"漳州古城范围内的经营业态以有利于传承历史文化、本地特色的文化旅游产业为主，鼓励经营或者开展下列项目和活动：", .support, ["宣传、推广漳州卤面、面煎粿、四果汤等本地特色小吃", "组织、开展芗剧、布袋木偶戏、锦歌、大鼓凉伞等地方特色文艺活动、传统民俗节庆", "传承、弘扬漳州木版年画、剪纸、漳绣、棉花画等本土民间传统工艺以及竹器、碳精画等老行当、老手艺", "宣传、推广“漳州三宝”水仙花、片仔癀、八宝印泥等漳州特产、技艺和文化", "开设特色主题博物馆、艺术馆、工艺大师或者名人工作室，设立漳州历史名人、文化研究基地，开展民间工艺品交易、展示等活动", "发展特色文创、民俗客栈、温泉等特色文旅产业", "其他有利于漳州古城保护和历史文化传承、传播的活动"]⟩
theorem rule_ee2e672cd247_26 (i : Nat) (e : Evidence) :
    review check_ee2e672cd247_26 i e = positive check_ee2e672cd247_26.mode ↔
    e.scope check_ee2e672cd247_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ee2e672cd247_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ee2e672cd247_26 i e
example : tests check_ee2e672cd247_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第十条（节选）　建设工程的施工单位应当配备施工现场建筑垃圾管理人员，并按照下列规定加强对施工现场管理：（一）按照分类方案分类收集、堆放建筑垃圾；（二）及时回填工程渣土、清运建筑垃圾，不能及时回填或者清运的，落实防尘、防渗、防滑坡等措施；（三）对工程泥浆实施浆水分离，规范排放，有条件的应当进行干化处理；（四）硬化施工工地出入口道路，配备车辆冲洗设备，确保运输车辆净车出场；（五）法律、法规规定的其他要求。
按项核对办理要求
-/
def check_06ea1a0f2454_10 : Rule :=
  ⟨"建设工程的施工单位应当配备施工现场建筑垃圾管理人员，并按照下列规定加强对施工现场管理：", .duty, ["按照分类方案分类收集、堆放建筑垃圾", "及时回填工程渣土、清运建筑垃圾，不能及时回填或者清运的，落实防尘、防渗、防滑坡等措施", "对工程泥浆实施浆水分离，规范排放，有条件的应当进行干化处理", "硬化施工工地出入口道路，配备车辆冲洗设备，确保运输车辆净车出场", "法律、法规规定的其他要求"]⟩
theorem rule_06ea1a0f2454_10 (i : Nat) (e : Evidence) :
    review check_06ea1a0f2454_10 i e = positive check_06ea1a0f2454_10.mode ↔
    e.scope check_06ea1a0f2454_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_06ea1a0f2454_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_06ea1a0f2454_10 i e
example : tests check_06ea1a0f2454_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第十二条（节选）　村（居）民装饰装修住宅、依法不需要办理施工许可证的个人自建房屋和非住宅装饰装修产生的建筑垃圾，按下列情形处理：（一）实行物业管理的，按照物业服务企业指定的地点临时堆放，并交纳建筑垃圾运输、消纳等费用，由物业服务企业负责统一委托符合法定条件的运输单位清运；（二）未实行物业管理的，按照村（居）民委员会指定的地点临时堆放，并交纳建筑垃圾运输、消纳等费用，由村（居）民委员会负责统一委托或者自行委托符合法定条件的运输单位清运。
按项核对办理规定
-/
def check_06ea1a0f2454_12 : Rule :=
  ⟨"村（居）民装饰装修住宅、依法不需要办理施工许可证的个人自建房屋和非住宅装饰装修产生的建筑垃圾，按下列情形处理：", .standard, ["实行物业管理的，按照物业服务企业指定的地点临时堆放，并交纳建筑垃圾运输、消纳等费用，由物业服务企业负责统一委托符合法定条件的运输单位清运", "未实行物业管理的，按照村（居）民委员会指定的地点临时堆放，并交纳建筑垃圾运输、消纳等费用，由村（居）民委员会负责统一委托或者自行委托符合法定条件的运输单位清运"]⟩
theorem rule_06ea1a0f2454_12 (i : Nat) (e : Evidence) :
    review check_06ea1a0f2454_12 i e = positive check_06ea1a0f2454_12.mode ↔
    e.scope check_06ea1a0f2454_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_06ea1a0f2454_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_06ea1a0f2454_12 i e
example : tests check_06ea1a0f2454_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第十七条（节选）　海绵城市设施的运行维护责任人按照以下规定确定：（一）市政道路、公园、广场、河湖水系等城市公共空间的海绵城市设施，相关行政主管部门或者其委托单位为运行维护责任人；（二）公共建筑、商业楼宇、住宅小区、工业厂区等空间的海绵城市设施，所有权人或者其委托单位为运行维护责任人；（三）通过特许经营、政府和社会资本合作、政府购买服务等模式建设的海绵城市设施，按照合同约定进行运行维护；（四）海绵城市设施竣工验收合格后未完成移交的，建设单位为运行维护责任人；（五）运行维护责任人不明确的，由所在地县（区）人民政府按照“谁使用、谁维护”的原则进行确定。
按项核对办理规定
-/
def check_643663e2c9d1_17 : Rule :=
  ⟨"海绵城市设施的运行维护责任人按照以下规定确定：", .standard, ["市政道路、公园、广场、河湖水系等城市公共空间的海绵城市设施，相关行政主管部门或者其委托单位为运行维护责任人", "公共建筑、商业楼宇、住宅小区、工业厂区等空间的海绵城市设施，所有权人或者其委托单位为运行维护责任人", "通过特许经营、政府和社会资本合作、政府购买服务等模式建设的海绵城市设施，按照合同约定进行运行维护", "海绵城市设施竣工验收合格后未完成移交的，建设单位为运行维护责任人", "运行维护责任人不明确的，由所在地县（区）人民政府按照“谁使用、谁维护”的原则进行确定"]⟩
theorem rule_643663e2c9d1_17 (i : Nat) (e : Evidence) :
    review check_643663e2c9d1_17 i e = positive check_643663e2c9d1_17.mode ↔
    e.scope check_643663e2c9d1_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_643663e2c9d1_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_643663e2c9d1_17 i e
example : tests check_643663e2c9d1_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
