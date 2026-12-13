import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第十五条（节选）　保洁责任人应当履行保洁责任，确保责任区干净整洁，并按照下列规定确定：（一）宅基地和居住地由使用者负责；（二）农村承包地由承包者或者经营者负责；（三）商业服务业用地由经营者或者管理者负责；（四）施工现场由施工单位负责；（五）村庄集体所有的道路用地、绿化用地、交通用地、公共场地等公共区域由村民委员会或者其委托的管理者负责。
按项核对办理要求
-/
def check_89e75b2d1ba3_15 : Rule :=
  ⟨"保洁责任人应当履行保洁责任，确保责任区干净整洁，并按照下列规定确定：", .duty, ["宅基地和居住地由使用者负责", "农村承包地由承包者或者经营者负责", "商业服务业用地由经营者或者管理者负责", "施工现场由施工单位负责", "村庄集体所有的道路用地、绿化用地、交通用地、公共场地等公共区域由村民委员会或者其委托的管理者负责"]⟩
theorem rule_89e75b2d1ba3_15 (i : Nat) (e : Evidence) :
    review check_89e75b2d1ba3_15 i e = positive check_89e75b2d1ba3_15.mode ↔
    e.scope check_89e75b2d1ba3_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_89e75b2d1ba3_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_89e75b2d1ba3_15 i e
example : tests check_89e75b2d1ba3_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第九条（节选）　新建配套供热设施，建设单位应当按照与热经营企业协商确定的供热参数等，委托设计单位按照下列要求编制设计方案：（一）与供热面积相适应；（二）符合国家、省制定的建筑节能要求和供热系统节能标准；（三）实行分户控制。
按项核对办理要求
-/
def check_efd72403a056_9 : Rule :=
  ⟨"新建配套供热设施，建设单位应当按照与热经营企业协商确定的供热参数等，委托设计单位按照下列要求编制设计方案：", .duty, ["与供热面积相适应", "符合国家、省制定的建筑节能要求和供热系统节能标准", "实行分户控制"]⟩
theorem rule_efd72403a056_9 (i : Nat) (e : Evidence) :
    review check_efd72403a056_9 i e = positive check_efd72403a056_9.mode ↔
    e.scope check_efd72403a056_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_efd72403a056_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_efd72403a056_9 i e
example : tests check_efd72403a056_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第十四条（节选）　行政执法机关、政务服务窗口单位及其工作人员应当严格规范公正文明执法，热情服务，遵守下列规定：（一）着装整洁得体，语言文明规范，主动亮明身份，出示相关证件；（二）公平公正执法，不得运动式执法、“一刀切”执法、简单粗暴执法、野蛮执法、过度执法、机械执法、逐利执法；（三）政务服务窗口单位合理设置服务窗口，优化办事流程，加快推进一件事一次办，推广网上预约、网上办理，提供便捷高效的服务；（四）各类公共服务热线有诉必接，耐心接听，礼貌应答，接诉即办，限时反馈。
按项核对办理要求
-/
def check_46b432d5a4a8_14 : Rule :=
  ⟨"行政执法机关、政务服务窗口单位及其工作人员应当严格规范公正文明执法，热情服务，遵守下列规定：", .duty, ["着装整洁得体，语言文明规范，主动亮明身份，出示相关证件", "公平公正执法，不得运动式执法、“一刀切”执法、简单粗暴执法、野蛮执法、过度执法、机械执法、逐利执法", "政务服务窗口单位合理设置服务窗口，优化办事流程，加快推进一件事一次办，推广网上预约、网上办理，提供便捷高效的服务", "各类公共服务热线有诉必接，耐心接听，礼貌应答，接诉即办，限时反馈"]⟩
theorem rule_46b432d5a4a8_14 (i : Nat) (e : Evidence) :
    review check_46b432d5a4a8_14 i e = positive check_46b432d5a4a8_14.mode ↔
    e.scope check_46b432d5a4a8_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_46b432d5a4a8_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_46b432d5a4a8_14 i e
example : tests check_46b432d5a4a8_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第八条（节选）　保护责任人按照下列规定确定：（一）国家所有的，管理人或使用人为保护责任人；（二）集体所有的，集体经济组织为保护责任人；（三）私人所有的，所有人为保护责任人。
按项核对办理规定
-/
def check_acbcc32b65b7_8 : Rule :=
  ⟨"保护责任人按照下列规定确定：", .standard, ["国家所有的，管理人或使用人为保护责任人", "集体所有的，集体经济组织为保护责任人", "私人所有的，所有人为保护责任人"]⟩
theorem rule_acbcc32b65b7_8 (i : Nat) (e : Evidence) :
    review check_acbcc32b65b7_8 i e = positive check_acbcc32b65b7_8.mode ↔
    e.scope check_acbcc32b65b7_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_acbcc32b65b7_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_acbcc32b65b7_8 i e
example : tests check_acbcc32b65b7_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第五条（节选）　承担矛盾纠纷化解职能的单位、组织，应当按照下列规定做好本地区、本领域、本行业的矛盾纠纷预防：（一）坚持源头治理，建立健全排查和预警机制，定期分析研判，适时发布矛盾纠纷风险提示；（二）完善决策机制和决策程序，推进重大决策过程和结果公开，防止决策不当引发矛盾纠纷；（三）完善信息公开制度，发现引发或者可能引发矛盾纠纷的虚假或者不完整信息，及时发布准确信息予以澄清；（四）其他法律法规的规定。
按项核对办理要求
-/
def check_61c55e089472_5 : Rule :=
  ⟨"承担矛盾纠纷化解职能的单位、组织，应当按照下列规定做好本地区、本领域、本行业的矛盾纠纷预防：", .duty, ["坚持源头治理，建立健全排查和预警机制，定期分析研判，适时发布矛盾纠纷风险提示", "完善决策机制和决策程序，推进重大决策过程和结果公开，防止决策不当引发矛盾纠纷", "完善信息公开制度，发现引发或者可能引发矛盾纠纷的虚假或者不完整信息，及时发布准确信息予以澄清", "其他法律法规的规定"]⟩
theorem rule_61c55e089472_5 (i : Nat) (e : Evidence) :
    review check_61c55e089472_5 i e = positive check_61c55e089472_5.mode ↔
    e.scope check_61c55e089472_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61c55e089472_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_61c55e089472_5 i e
example : tests check_61c55e089472_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
原文节选
第四条（节选）　鼓励发布含有下列内容的网络信息：（一）宣传习近平新时代中国特色社会主义思想，全面准确生动解读中国特色社会主义道路、理论、制度、文化的；（二）宣传党的理论路线方针政策和中央重大决策部署的；（三）展示经济社会发展亮点，反映人民群众伟大奋斗实践和健康生活的；（四）弘扬社会主义核心价值观，宣传优秀道德文化和时代精神，充分展现中华民族昂扬向上精神风貌的；（五）有效回应社会关切，解疑释惑，析事明理，有助于引导群众形成共识的；（六）有助于提高本地影响力，展现社会主义现代化新四平的；（七）其他对网络环境产生正面影响的内容。
按项核对政策支持
-/
def check_2241d44201ff_4 : Rule :=
  ⟨"鼓励发布含有下列内容的网络信息：", .support, ["宣传习近平新时代中国特色社会主义思想，全面准确生动解读中国特色社会主义道路、理论、制度、文化的", "宣传党的理论路线方针政策和中央重大决策部署的", "展示经济社会发展亮点，反映人民群众伟大奋斗实践和健康生活的", "弘扬社会主义核心价值观，宣传优秀道德文化和时代精神，充分展现中华民族昂扬向上精神风貌的", "有效回应社会关切，解疑释惑，析事明理，有助于引导群众形成共识的", "有助于提高本地影响力，展现社会主义现代化新四平的", "其他对网络环境产生正面影响的内容"]⟩
theorem rule_2241d44201ff_4 (i : Nat) (e : Evidence) :
    review check_2241d44201ff_4 i e = positive check_2241d44201ff_4.mode ↔
    e.scope check_2241d44201ff_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2241d44201ff_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2241d44201ff_4 i e
example : tests check_2241d44201ff_4 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文节选
第五条（节选）　市、县（市）区人民政府及其有关部门应当遵循对等原则，按照下列规定与毗邻市协同实施辽河流域保护措施：（一）制定政府规章及其他规范性文件涉及辽河流域保护的，应当与毗邻市沟通协商，在制度设计、机制建立及其实施等方面加强协调，构建规范、统一、有效的协同保护制度体系；（二）组织编制水环境保护相关规划，制定城镇污水和垃圾处理设施建设、农业农村污染控制、水资源保护与水生态修复等专项计划，影响或可能影响毗邻市的，应当与毗邻市沟通联系，实现相关规划、专项计划目标协调统一和措施相互衔接；（三）开展产业项目开发、产业布局调整和产业结构优化，影响或可能影响毗邻市的，应当向毗邻市通报情况，科学合理规划布局，减少废水排放量，共同推进经济社会发展的全面绿色转型；（四）各级河湖长定期组织开展联合巡查，及时发现和解决跨区域的违法违规问题，共同承担管理保护责任；（五）落实国家、省制定的水量分配方案和调度计划，科学调控二龙山水库、山门水库、下三台水库、转山湖水库等水库水量，统筹开展防洪、灌溉、供水、生态等多目标联合调度，充分发挥水资源综合效益；（六）开展涉及辽河流域保护的法律法规宣传，普及水资源保护、水污染治理、水生态修复知识，增强生态环境意识和法治意识，营造协同保护的良好社会氛围。
按项核对办理要求
-/
def check_de4a95e35f95_5 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门应当遵循对等原则，按照下列规定与毗邻市协同实施辽河流域保护措施：", .duty, ["制定政府规章及其他规范性文件涉及辽河流域保护的，应当与毗邻市沟通协商，在制度设计、机制建立及其实施等方面加强协调，构建规范、统一、有效的协同保护制度体系", "组织编制水环境保护相关规划，制定城镇污水和垃圾处理设施建设、农业农村污染控制、水资源保护与水生态修复等专项计划，影响或可能影响毗邻市的，应当与毗邻市沟通联系，实现相关规划、专项计划目标协调统一和措施相互衔接", "开展产业项目开发、产业布局调整和产业结构优化，影响或可能影响毗邻市的，应当向毗邻市通报情况，科学合理规划布局，减少废水排放量，共同推进经济社会发展的全面绿色转型", "各级河湖长定期组织开展联合巡查，及时发现和解决跨区域的违法违规问题，共同承担管理保护责任", "落实国家、省制定的水量分配方案和调度计划，科学调控二龙山水库、山门水库、下三台水库、转山湖水库等水库水量，统筹开展防洪、灌溉、供水、生态等多目标联合调度，充分发挥水资源综合效益", "开展涉及辽河流域保护的法律法规宣传，普及水资源保护、水污染治理、水生态修复知识，增强生态环境意识和法治意识，营造协同保护的良好社会氛围"]⟩
theorem rule_de4a95e35f95_5 (i : Nat) (e : Evidence) :
    review check_de4a95e35f95_5 i e = positive check_de4a95e35f95_5.mode ↔
    e.scope check_de4a95e35f95_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_de4a95e35f95_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_de4a95e35f95_5 i e
example : tests check_de4a95e35f95_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
原文节选
第十条（节选）　鼓励企业采取下列措施生产四平玉米食品：（一）开发鲜食玉米、玉米面粉、玉米饮品、预制食品等多样化、功能化、差异化、个性化食品；（二）加强对不同地区消费偏好和消费流行趋势的分析，加快产品迭代更新，提升供给与需求适配性；（三）与科研机构、高等教育和职业院校联合建立科技创新与成果转化机制，开展先进技术、设备和食品研发；（四）进行技术改造、设备更新和工艺提升，推进食品机械化、标准化、智能化生产。
按项核对政策支持
-/
def check_6c291a16b780_10 : Rule :=
  ⟨"鼓励企业采取下列措施生产四平玉米食品：", .support, ["开发鲜食玉米、玉米面粉、玉米饮品、预制食品等多样化、功能化、差异化、个性化食品", "加强对不同地区消费偏好和消费流行趋势的分析，加快产品迭代更新，提升供给与需求适配性", "与科研机构、高等教育和职业院校联合建立科技创新与成果转化机制，开展先进技术、设备和食品研发", "进行技术改造、设备更新和工艺提升，推进食品机械化、标准化、智能化生产"]⟩
theorem rule_6c291a16b780_10 (i : Nat) (e : Evidence) :
    review check_6c291a16b780_10 i e = positive check_6c291a16b780_10.mode ↔
    e.scope check_6c291a16b780_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c291a16b780_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6c291a16b780_10 i e
example : tests check_6c291a16b780_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
原文节选
第十九条（节选）　鼓励、支持、引导企业采取下列措施打造、推广四平玉米食品品牌，提升品牌影响力和美誉度：（一）举办或者参加品牌发布会、专题推介会、餐饮大赛等活动；（二）实施质量管理体系、食品安全管理体系认证，发展无公害、绿色、有机和地理标志农产品；（三）制定高于推荐性国家标准相关技术要求的企业标准；（四）依法注册自有商标，积极使用四平玉米地理标志证明商标。
按项核对政策支持
-/
def check_6c291a16b780_19 : Rule :=
  ⟨"鼓励、支持、引导企业采取下列措施打造、推广四平玉米食品品牌，提升品牌影响力和美誉度：", .support, ["举办或者参加品牌发布会、专题推介会、餐饮大赛等活动", "实施质量管理体系、食品安全管理体系认证，发展无公害、绿色、有机和地理标志农产品", "制定高于推荐性国家标准相关技术要求的企业标准", "依法注册自有商标，积极使用四平玉米地理标志证明商标"]⟩
theorem rule_6c291a16b780_19 (i : Nat) (e : Evidence) :
    review check_6c291a16b780_19 i e = positive check_6c291a16b780_19.mode ↔
    e.scope check_6c291a16b780_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c291a16b780_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6c291a16b780_19 i e
example : tests check_6c291a16b780_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
