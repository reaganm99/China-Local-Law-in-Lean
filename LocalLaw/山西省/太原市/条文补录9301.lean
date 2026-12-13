import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第二十一条（节选）　鼓励发展专利中介服务机构，支持其依法开展下列活动：（一）进行专利等知识产权战略研究，为政府、企业、事业单位及其他组织提供专利技术信息等服务；（二）介绍和推荐有市场前景的专利技术项目；（三）进行专利许可贸易活动；（四）进行专利评估，提供专利信用担保；（五）提供专利法律服务；（六）提供促进专利转化的其他服务。
按项核对政策支持
-/
def check_1a7ec86dc159_21 : Rule :=
  ⟨"鼓励发展专利中介服务机构，支持其依法开展下列活动：", .support, ["进行专利等知识产权战略研究，为政府、企业、事业单位及其他组织提供专利技术信息等服务", "介绍和推荐有市场前景的专利技术项目", "进行专利许可贸易活动", "进行专利评估，提供专利信用担保", "提供专利法律服务", "提供促进专利转化的其他服务"]⟩
theorem rule_1a7ec86dc159_21 (i : Nat) (e : Evidence) :
    review check_1a7ec86dc159_21 i e = positive check_1a7ec86dc159_21.mode ↔
    e.scope check_1a7ec86dc159_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1a7ec86dc159_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1a7ec86dc159_21 i e
example : tests check_1a7ec86dc159_21 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第三十条（节选）　农村自建低层房屋建房人可以从以下图纸中选用设计图：（一）政府相关部门免费提供的农村自建房设计通用图册内的设计图；（二）由符合要求的从业人员修改后的通用设计图或者绘制的设计图；（三）由有资质的单位编制的设计图。
按项核对可选方式
-/
def check_76cfd516c917_30 : Rule :=
  ⟨"农村自建低层房屋建房人可以从以下图纸中选用设计图：", .option, ["政府相关部门免费提供的农村自建房设计通用图册内的设计图", "由符合要求的从业人员修改后的通用设计图或者绘制的设计图", "由有资质的单位编制的设计图"]⟩
theorem rule_76cfd516c917_30 (i : Nat) (e : Evidence) :
    review check_76cfd516c917_30 i e = positive check_76cfd516c917_30.mode ↔
    e.scope check_76cfd516c917_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_76cfd516c917_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_76cfd516c917_30 i e
example : tests check_76cfd516c917_30 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第二十二条（节选）　保护规划按照下列规定组织编制：（一）历史文化名城保护规划由市人民政府组织编制；（二）历史文化街区保护规划由市住房和城乡建设主管部门会同历史文化街区所在地的县（市、区）人民政府组织编制；（三）历史文化名镇、名村保护规划和传统村落保护发展规划由所在地的县（市、区）人民政府组织编制；（四）市辖区范围内的历史建筑保护规划由市住房和城乡建设主管部门会同相关主管部门组织编制，其他县（市）的历史建筑保护规划由所在地的县（市）人民政府组织编制。
按项核对办理规定
-/
def check_0484d56bea63_22 : Rule :=
  ⟨"保护规划按照下列规定组织编制：", .standard, ["历史文化名城保护规划由市人民政府组织编制", "历史文化街区保护规划由市住房和城乡建设主管部门会同历史文化街区所在地的县（市、区）人民政府组织编制", "历史文化名镇、名村保护规划和传统村落保护发展规划由所在地的县（市、区）人民政府组织编制", "市辖区范围内的历史建筑保护规划由市住房和城乡建设主管部门会同相关主管部门组织编制，其他县（市）的历史建筑保护规划由所在地的县（市）人民政府组织编制"]⟩
theorem rule_0484d56bea63_22 (i : Nat) (e : Evidence) :
    review check_0484d56bea63_22 i e = positive check_0484d56bea63_22.mode ↔
    e.scope check_0484d56bea63_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0484d56bea63_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0484d56bea63_22 i e
example : tests check_0484d56bea63_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第二十五条（节选）　历史文化名城保护实行保护责任人制度，保护责任人按照下列规定确定：（一）重点保护区域的保护责任人为市人民政府确定的保护机构或所在地的县（市、区）人民政府；（二）历史文化名镇、名村、传统村落、历史文化街区和历史文化风貌区的保护责任人为所在地的县（市、区）人民政府；（三）历史建筑的所有权人为保护责任人，所有权人下落不明或者权属不清的，使用人为保护责任人；（四）保护对象单独设立保护管理单位的，该单位为保护责任人；（五）保护对象跨辖区的，由共同上一级人民政府指定保护责任人。
按项核对办理规定
-/
def check_0484d56bea63_25 : Rule :=
  ⟨"历史文化名城保护实行保护责任人制度，保护责任人按照下列规定确定：", .standard, ["重点保护区域的保护责任人为市人民政府确定的保护机构或所在地的县（市、区）人民政府", "历史文化名镇、名村、传统村落、历史文化街区和历史文化风貌区的保护责任人为所在地的县（市、区）人民政府", "历史建筑的所有权人为保护责任人，所有权人下落不明或者权属不清的，使用人为保护责任人", "保护对象单独设立保护管理单位的，该单位为保护责任人", "保护对象跨辖区的，由共同上一级人民政府指定保护责任人"]⟩
theorem rule_0484d56bea63_25 (i : Nat) (e : Evidence) :
    review check_0484d56bea63_25 i e = positive check_0484d56bea63_25.mode ↔
    e.scope check_0484d56bea63_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0484d56bea63_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0484d56bea63_25 i e
example : tests check_0484d56bea63_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第十一条（节选）　各类地下管线的走向、位置、埋深，应当符合地下管网综合规划要求，并按照下列规定实施：（一）地下管线的走向应当平行于规划道路中心线，并与地下隐蔽性工程相协调，避免交叉和互相干扰；（二）同类管线合并建设；（三）新建、改建、扩建道路，配套管线和原有架空线路应当同步入地；（四）拟建管线避让已建成管线，临时管线避让正式管线，分支管线避让主干管线，小管径管线避让大管径管线，压力管线避让重力流管线，可弯曲管线避让不宜弯曲管线，技术要求低的管线避让技术要求高的管线，柔性结构管线避让刚性结构管线；（五）地下管线埋设的深度和各类管线的水平间距、垂直间距以及与建(构)筑物、树木等的间距，按照国家有关技术标准、规范执行；（六）符合法律、法规规定的其他要求。
按项核对办理要求
-/
def check_95e8e9156565_11 : Rule :=
  ⟨"各类地下管线的走向、位置、埋深，应当符合地下管网综合规划要求，并按照下列规定实施：", .duty, ["地下管线的走向应当平行于规划道路中心线，并与地下隐蔽性工程相协调，避免交叉和互相干扰", "同类管线合并建设", "新建、改建、扩建道路，配套管线和原有架空线路应当同步入地", "拟建管线避让已建成管线，临时管线避让正式管线，分支管线避让主干管线，小管径管线避让大管径管线，压力管线避让重力流管线，可弯曲管线避让不宜弯曲管线，技术要求低的管线避让技术要求高的管线，柔性结构管线避让刚性结构管线", "地下管线埋设的深度和各类管线的水平间距、垂直间距以及与建(构)筑物、树木等的间距，按照国家有关技术标准、规范执行", "符合法律、法规规定的其他要求"]⟩
theorem rule_95e8e9156565_11 (i : Nat) (e : Evidence) :
    review check_95e8e9156565_11 i e = positive check_95e8e9156565_11.mode ↔
    e.scope check_95e8e9156565_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95e8e9156565_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_95e8e9156565_11 i e
example : tests check_95e8e9156565_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第二十六条（节选）　地下管线建设单位应当按照下列规定，设置地下管线标识：（一）敷设非金属地下管线的，同时布设地下管线示踪标识；（二）以非开挖方式敷设地下管线的，在地面设置永久性标识；（三）敷设高危地下管线的，在地面设置永久性安全警示标识。
按项核对办理要求
-/
def check_95e8e9156565_26 : Rule :=
  ⟨"地下管线建设单位应当按照下列规定，设置地下管线标识：", .duty, ["敷设非金属地下管线的，同时布设地下管线示踪标识", "以非开挖方式敷设地下管线的，在地面设置永久性标识", "敷设高危地下管线的，在地面设置永久性安全警示标识"]⟩
theorem rule_95e8e9156565_26 (i : Nat) (e : Evidence) :
    review check_95e8e9156565_26 i e = positive check_95e8e9156565_26.mode ↔
    e.scope check_95e8e9156565_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95e8e9156565_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_95e8e9156565_26 i e
example : tests check_95e8e9156565_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第三十七条（节选）　下列区域应当统筹建设综合管廊：（一）城市新区、各类园区、成片开发区域的新建道路应当根据功能要求，同步建设综合管廊；（二）老城区应当结合旧城更新、道路改造、河道治理、地下空间开发等，因地制宜、统筹安排综合管廊建设；（三）在本市交通流量较大、地下管线密集的城市道路、轨道交通、地下综合体等地段，本市高强度开发区、重要公共空间、主要道路交叉口、道路与铁路或者河流的交叉处，以及道路宽度难以单独敷设多种管线的路段，应当优先建设地下综合管廊。
按项核对办理要求
-/
def check_95e8e9156565_37 : Rule :=
  ⟨"下列区域应当统筹建设综合管廊：", .duty, ["城市新区、各类园区、成片开发区域的新建道路应当根据功能要求，同步建设综合管廊", "老城区应当结合旧城更新、道路改造、河道治理、地下空间开发等，因地制宜、统筹安排综合管廊建设", "在本市交通流量较大、地下管线密集的城市道路、轨道交通、地下综合体等地段，本市高强度开发区、重要公共空间、主要道路交叉口、道路与铁路或者河流的交叉处，以及道路宽度难以单独敷设多种管线的路段，应当优先建设地下综合管廊"]⟩
theorem rule_95e8e9156565_37 (i : Nat) (e : Evidence) :
    review check_95e8e9156565_37 i e = positive check_95e8e9156565_37.mode ↔
    e.scope check_95e8e9156565_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95e8e9156565_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_95e8e9156565_37 i e
example : tests check_95e8e9156565_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第十五条（节选）　城市桥梁管理机构和管理单位应当建立符合下列规定的信息档案:（一）城市桥梁信息档案应当以一座桥梁为单位建档；（二）信息档案应当包括城市桥梁主要技术资料，施工、竣工资料，养护技术文件，巡检、检测资料，桥上架设管线等技术文件及相关资料；（三）信息档案管理工作应当利用多媒体技术，逐步实行电子化、数据化，建立信息管理系统、数据库；（四）根据城市桥梁运行期间的各种检测数据，及时更新城市桥梁档案信息，实现城市桥梁信息数据的动态更新与管理。
按项核对办理要求
-/
def check_51625aff058f_15 : Rule :=
  ⟨"城市桥梁管理机构和管理单位应当建立符合下列规定的信息档案:", .duty, ["城市桥梁信息档案应当以一座桥梁为单位建档", "信息档案应当包括城市桥梁主要技术资料，施工、竣工资料，养护技术文件，巡检、检测资料，桥上架设管线等技术文件及相关资料", "信息档案管理工作应当利用多媒体技术，逐步实行电子化、数据化，建立信息管理系统、数据库", "根据城市桥梁运行期间的各种检测数据，及时更新城市桥梁档案信息，实现城市桥梁信息数据的动态更新与管理"]⟩
theorem rule_51625aff058f_15 (i : Nat) (e : Evidence) :
    review check_51625aff058f_15 i e = positive check_51625aff058f_15.mode ↔
    e.scope check_51625aff058f_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_51625aff058f_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_51625aff058f_15 i e
example : tests check_51625aff058f_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第三十四条（节选）　建设单位或者个人申领建设工程规划许可证，按下列程序办理：（一）持有关批准文件和权属证明资料提出建设申请，规划主管部门提供规划设计条件；（二）依据规划主管部门提供的规划设计条件，委托有相应设计资质的设计单位，编制建设工程设计方案，报规划主管部门审批；（三）依据规划主管部门批准的建设工程设计方案，委托设计单位编制施工图，报规划主管部门核发建设工程规划许可证。
按项核对办理规定
-/
def check_177735afc76c_34 : Rule :=
  ⟨"建设单位或者个人申领建设工程规划许可证，按下列程序办理：", .standard, ["持有关批准文件和权属证明资料提出建设申请，规划主管部门提供规划设计条件", "依据规划主管部门提供的规划设计条件，委托有相应设计资质的设计单位，编制建设工程设计方案，报规划主管部门审批", "依据规划主管部门批准的建设工程设计方案，委托设计单位编制施工图，报规划主管部门核发建设工程规划许可证"]⟩
theorem rule_177735afc76c_34 (i : Nat) (e : Evidence) :
    review check_177735afc76c_34 i e = positive check_177735afc76c_34.mode ↔
    e.scope check_177735afc76c_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_177735afc76c_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_177735afc76c_34 i e
example : tests check_177735afc76c_34 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第十七条（节选）　新建、改建、扩建建设工程项目，应当按照下列规定配套海绵城市设施：（一）建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高建筑与小区的雨水积存和滞蓄能力；（二）道路与广场建设应当改变雨水快排、直排方式，增强道路绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等使用透水铺装，推行道路与广场雨水的收集、净化和利用；（三）公园和绿地建设应当采取雨水花园、下沉式绿地、人工湿地、植被缓冲带、雨水塘、生态堤岸等低影响开发措施，增强公园和绿地系统的城市海绵体功能，消纳自身雨水，并为滞蓄周边区域雨水提供空间；（四）城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流；（五）城市坑塘、河湖、湿地等水体整治应当注重恢复和保护水系的自然连通，改造河道，培育水生植物，恢复河流的自我净化、自我修复功能，开展河床、护坡整治作业时，应当采用促进水生态修复的技术措施改善水环境质量。
按项核对办理要求
-/
def check_1364724a2e98_17 : Rule :=
  ⟨"新建、改建、扩建建设工程项目，应当按照下列规定配套海绵城市设施：", .duty, ["建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高建筑与小区的雨水积存和滞蓄能力", "道路与广场建设应当改变雨水快排、直排方式，增强道路绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等使用透水铺装，推行道路与广场雨水的收集、净化和利用", "公园和绿地建设应当采取雨水花园、下沉式绿地、人工湿地、植被缓冲带、雨水塘、生态堤岸等低影响开发措施，增强公园和绿地系统的城市海绵体功能，消纳自身雨水，并为滞蓄周边区域雨水提供空间", "城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流", "城市坑塘、河湖、湿地等水体整治应当注重恢复和保护水系的自然连通，改造河道，培育水生植物，恢复河流的自我净化、自我修复功能，开展河床、护坡整治作业时，应当采用促进水生态修复的技术措施改善水环境质量"]⟩
theorem rule_1364724a2e98_17 (i : Nat) (e : Evidence) :
    review check_1364724a2e98_17 i e = positive check_1364724a2e98_17.mode ↔
    e.scope check_1364724a2e98_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1364724a2e98_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1364724a2e98_17 i e
example : tests check_1364724a2e98_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第五十一条（节选）　县（市、区）房产主管部门做好以下工作：（一）负责物业管理项目备案、前期物业承接查验备案和物业服务合同备案；（二）对物业服务企业进行监督检查，开展物业服务质量专项检查；（三）组织开展物业管理项目调查，建立相关物业管理档案；（四）指导和监督物业管理纠纷的调解和处理；（五）责令限期改正或者撤销业主大会、业主委员会的违法决定；（六）法律、法规、规章规定的其他职责。
按项核对列明工作
-/
def check_a9475638fdb3_51 : Rule :=
  ⟨"县（市、区）房产主管部门做好以下工作：", .task, ["负责物业管理项目备案、前期物业承接查验备案和物业服务合同备案", "对物业服务企业进行监督检查，开展物业服务质量专项检查", "组织开展物业管理项目调查，建立相关物业管理档案", "指导和监督物业管理纠纷的调解和处理", "责令限期改正或者撤销业主大会、业主委员会的违法决定", "法律、法规、规章规定的其他职责"]⟩
theorem rule_a9475638fdb3_51 (i : Nat) (e : Evidence) :
    review check_a9475638fdb3_51 i e = positive check_a9475638fdb3_51.mode ↔
    e.scope check_a9475638fdb3_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a9475638fdb3_51 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a9475638fdb3_51 i e
example : tests check_a9475638fdb3_51 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第十五条（节选）　编制立法规划和年度立法计划，应当遵守下列规定：（一）市人民政府应当在每届市人民代表大会第一次会议后的第一个月内向市人民代表大会常务委员会提出立法规划建议项目，并于每年的10月30日前向市人民代表大会常务委员会提出下一年度的立法计划建议项目。（二）市人民代表大会各专门委员会、常务委员会各工作机构应当在每届市人民代表大会第一次会议后的第一个月内向市人民代表大会常务委员会提出立法规划建议项目，并于每年的10月30日前向市人民代表大会常务委员会提出下一年度的立法计划建议项目。（三）县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出立法建议，由市人民代表大会有关专门委员会或者常务委员会工作机构提出意见，于每年的10月30日前提交市人民代表大会常务委员会。（四）社会团体、企业事业组织以及公民可以向市人民代表大会常务委员会提出立法建议，由市人民代表大会有关专门委员会或者常务委员会工作机构提出意见，于每年的10月30日前提交市人民代表大会常务委员会。（五）市人民代表大会常务委员会法制工作委员会负责编制常务委员会的立法规划草案和年度立法计划草案，由法制委员会提请主任会议通过并向社会公布。（六）编制立法规划和年度立法计划，应当认真研究代表提出的议案和建议，广泛征集意见，科学论证评估，根据本市经济社会发展和民主法治建设的需要，确定立法项目。
按项核对办理要求
-/
def check_ed9f88aacf0d_15 : Rule :=
  ⟨"编制立法规划和年度立法计划，应当遵守下列规定：", .duty, ["市人民政府应当在每届市人民代表大会第一次会议后的第一个月内向市人民代表大会常务委员会提出立法规划建议项目，并于每年的10月30日前向市人民代表大会常务委员会提出下一年度的立法计划建议项目", "市人民代表大会各专门委员会、常务委员会各工作机构应当在每届市人民代表大会第一次会议后的第一个月内向市人民代表大会常务委员会提出立法规划建议项目，并于每年的10月30日前向市人民代表大会常务委员会提出下一年度的立法计划建议项目", "县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出立法建议，由市人民代表大会有关专门委员会或者常务委员会工作机构提出意见，于每年的10月30日前提交市人民代表大会常务委员会", "社会团体、企业事业组织以及公民可以向市人民代表大会常务委员会提出立法建议，由市人民代表大会有关专门委员会或者常务委员会工作机构提出意见，于每年的10月30日前提交市人民代表大会常务委员会", "市人民代表大会常务委员会法制工作委员会负责编制常务委员会的立法规划草案和年度立法计划草案，由法制委员会提请主任会议通过并向社会公布", "编制立法规划和年度立法计划，应当认真研究代表提出的议案和建议，广泛征集意见，科学论证评估，根据本市经济社会发展和民主法治建设的需要，确定立法项目"]⟩
theorem rule_ed9f88aacf0d_15 (i : Nat) (e : Evidence) :
    review check_ed9f88aacf0d_15 i e = positive check_ed9f88aacf0d_15.mode ↔
    e.scope check_ed9f88aacf0d_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ed9f88aacf0d_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ed9f88aacf0d_15 i e
example : tests check_ed9f88aacf0d_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
