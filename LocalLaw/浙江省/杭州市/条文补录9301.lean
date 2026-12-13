import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第十二条（节选）　开展工资集体协商应当综合参考下列因素：（一）地区、行业、企业的人工成本水平；（二）地区、行业的职工平均工资水平；（三）当地人民政府发布的工资指导线、劳动力市场工资指导价位；（四）本地区城镇居民消费价格指数；（五）企业劳动生产率和经济效益；（六）上年度本企业职工工资总额和职工平均工资水平；（七）本企业一线职工平均工资水平与企业平均工资水平的比例；（八）其他与职工工资有关的因素。
按项核对办理要求
-/
def check_e54f0ca5cc62_12 : Rule :=
  ⟨"开展工资集体协商应当综合参考下列因素：", .duty, ["地区、行业、企业的人工成本水平", "地区、行业的职工平均工资水平", "当地人民政府发布的工资指导线、劳动力市场工资指导价位", "本地区城镇居民消费价格指数", "企业劳动生产率和经济效益", "上年度本企业职工工资总额和职工平均工资水平", "本企业一线职工平均工资水平与企业平均工资水平的比例", "其他与职工工资有关的因素"]⟩
theorem rule_e54f0ca5cc62_12 (i : Nat) (e : Evidence) :
    review check_e54f0ca5cc62_12 i e = positive check_e54f0ca5cc62_12.mode ↔
    e.scope check_e54f0ca5cc62_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e54f0ca5cc62_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e54f0ca5cc62_12 i e
example : tests check_e54f0ca5cc62_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第二十九条（节选）　公园管理人员应当文明管理，遵守下列规定：（一）佩带服务证上岗，恪守职责，礼貌待客，热情服务；（二）发现公园内有违反本条例行为的，应当劝阻、制止，并及时报告有关行政执法机关；（三）本条例和其他法律法规的有关规定。
按项核对办理要求
-/
def check_f8c0ebd8656b_29 : Rule :=
  ⟨"公园管理人员应当文明管理，遵守下列规定：", .duty, ["佩带服务证上岗，恪守职责，礼貌待客，热情服务", "发现公园内有违反本条例行为的，应当劝阻、制止，并及时报告有关行政执法机关", "本条例和其他法律法规的有关规定"]⟩
theorem rule_f8c0ebd8656b_29 (i : Nat) (e : Evidence) :
    review check_f8c0ebd8656b_29 i e = positive check_f8c0ebd8656b_29.mode ↔
    e.scope check_f8c0ebd8656b_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8c0ebd8656b_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f8c0ebd8656b_29 i e
example : tests check_f8c0ebd8656b_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第十条（节选）　历史文化名城保护对象包括下列内容：（一）西湖文化景观、中国大运河（杭州段）、良渚古城遗址等世界遗产；（二）各历史时期都城、州府、县治所在的历史城区；（三）历史文化名镇；（四）历史文化名村；（五）历史文化街区；（六）历史风貌区；（七）历史建筑；（八）传统风貌建筑；（九）其他保护对象。
按项核对列明范围
-/
def check_f480ea87c881_10 : Rule :=
  ⟨"历史文化名城保护对象包括下列内容：", .includeItem, ["西湖文化景观、中国大运河（杭州段）、良渚古城遗址等世界遗产", "各历史时期都城、州府、县治所在的历史城区", "历史文化名镇", "历史文化名村", "历史文化街区", "历史风貌区", "历史建筑", "传统风貌建筑", "其他保护对象"]⟩
theorem rule_f480ea87c881_10 (i : Nat) (e : Evidence) :
    review check_f480ea87c881_10 i e = positive check_f480ea87c881_10.mode ↔
    e.scope check_f480ea87c881_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f480ea87c881_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f480ea87c881_10 i e
example : tests check_f480ea87c881_10 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第二十二条（节选）　历史文化街区、名镇、名村以及历史风貌区、历史建筑的核心保护范围和建设控制地带等保护范围，按照下列规定划出，依法报请有权机关批准：（一）历史文化街区、名镇、名村以及历史风貌区的核心保护范围，应当包括该区域内传统格局、历史风貌较为完整和不可移动文物、历史建筑、传统风貌建筑集中成片的地区，在核心保护范围之外划出建设控制地带；（二）历史建筑的核心保护范围应当包括历史建筑本体和必要的安全距离，在核心保护范围周边划出一定的建设控制地带；（三）保护范围应当边界清楚，四至范围明确，便于保护和管理。
按项核对办理规定
-/
def check_f480ea87c881_22 : Rule :=
  ⟨"历史文化街区、名镇、名村以及历史风貌区、历史建筑的核心保护范围和建设控制地带等保护范围，按照下列规定划出，依法报请有权机关批准：", .standard, ["历史文化街区、名镇、名村以及历史风貌区的核心保护范围，应当包括该区域内传统格局、历史风貌较为完整和不可移动文物、历史建筑、传统风貌建筑集中成片的地区，在核心保护范围之外划出建设控制地带", "历史建筑的核心保护范围应当包括历史建筑本体和必要的安全距离，在核心保护范围周边划出一定的建设控制地带", "保护范围应当边界清楚，四至范围明确，便于保护和管理"]⟩
theorem rule_f480ea87c881_22 (i : Nat) (e : Evidence) :
    review check_f480ea87c881_22 i e = positive check_f480ea87c881_22.mode ↔
    e.scope check_f480ea87c881_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f480ea87c881_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f480ea87c881_22 i e
example : tests check_f480ea87c881_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第二十六条（节选）　下列历史城区所在地的区、县（市）人民政府，应当采取措施保护历史城区的整体格局、历史风貌、城址遗存和自然环境，合理控制开发规模和建筑高度、体量、色彩、风格：（一）吴越西府及衣锦城；（二）南宋临安城；（三）杭州府城；（四）严州府城；（五）余杭县城；（六）萧山县城；（七）新登县城；（八）各历史时期都城、州府、县治所在的其他历史城区。
按项核对办理要求
-/
def check_f480ea87c881_26 : Rule :=
  ⟨"下列历史城区所在地的区、县（市）人民政府，应当采取措施保护历史城区的整体格局、历史风貌、城址遗存和自然环境，合理控制开发规模和建筑高度、体量、色彩、风格：", .duty, ["吴越西府及衣锦城", "南宋临安城", "杭州府城", "严州府城", "余杭县城", "萧山县城", "新登县城", "各历史时期都城、州府、县治所在的其他历史城区"]⟩
theorem rule_f480ea87c881_26 (i : Nat) (e : Evidence) :
    review check_f480ea87c881_26 i e = positive check_f480ea87c881_26.mode ↔
    e.scope check_f480ea87c881_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f480ea87c881_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f480ea87c881_26 i e
example : tests check_f480ea87c881_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第二十八条（节选）　市和区、县（市）人民政府应当按照下列规定确定历史文化街区、名镇、名村以及历史风貌区的保护管理责任人，并向社会公布：（一）历史文化街区、名村、历史风貌区所在地的乡镇人民政府、街道办事处为保护管理责任人；（二）历史文化名镇所在地的镇人民政府为保护管理责任人；（三）市和区、县（市）人民政府成立或者确定历史文化街区、名镇、名村以及历史风貌区的保护管理组织的，该组织为保护管理责任人。
按项核对办理要求
-/
def check_f480ea87c881_28 : Rule :=
  ⟨"市和区、县（市）人民政府应当按照下列规定确定历史文化街区、名镇、名村以及历史风貌区的保护管理责任人，并向社会公布：", .duty, ["历史文化街区、名村、历史风貌区所在地的乡镇人民政府、街道办事处为保护管理责任人", "历史文化名镇所在地的镇人民政府为保护管理责任人", "市和区、县（市）人民政府成立或者确定历史文化街区、名镇、名村以及历史风貌区的保护管理组织的，该组织为保护管理责任人"]⟩
theorem rule_f480ea87c881_28 (i : Nat) (e : Evidence) :
    review check_f480ea87c881_28 i e = positive check_f480ea87c881_28.mode ↔
    e.scope check_f480ea87c881_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f480ea87c881_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f480ea87c881_28 i e
example : tests check_f480ea87c881_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第三十一条（节选）　历史建筑应当根据其历史文化、科学、艺术价值以及存续年份、完好程度等，按照下列规定确定保护类别和相应的保护要求，实行分类保护:（一）历史文化、科学、艺术价值高，具有典型代表性的历史建筑，其建筑的外部风貌、主要平面布局、特色结构和构件不得改变；（二）历史文化、科学、艺术价值较高，具有一定代表性的历史建筑，其建筑的外部风貌、特色结构和构件不得改变;（三）具有一定的历史文化、科学、艺术价值的历史建筑，其建筑的主要外部风貌、特色构件不得改变。
按项核对办理要求
-/
def check_f480ea87c881_31 : Rule :=
  ⟨"历史建筑应当根据其历史文化、科学、艺术价值以及存续年份、完好程度等，按照下列规定确定保护类别和相应的保护要求，实行分类保护:", .duty, ["历史文化、科学、艺术价值高，具有典型代表性的历史建筑，其建筑的外部风貌、主要平面布局、特色结构和构件不得改变", "历史文化、科学、艺术价值较高，具有一定代表性的历史建筑，其建筑的外部风貌、特色结构和构件不得改变", "具有一定的历史文化、科学、艺术价值的历史建筑，其建筑的主要外部风貌、特色构件不得改变"]⟩
theorem rule_f480ea87c881_31 (i : Nat) (e : Evidence) :
    review check_f480ea87c881_31 i e = positive check_f480ea87c881_31.mode ↔
    e.scope check_f480ea87c881_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f480ea87c881_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f480ea87c881_31 i e
example : tests check_f480ea87c881_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第三十三条（节选）　下列地名标志应当在规定的位置设置：（一）居住区名称的标志，在居住区与主要城市道路或者公路连接的出入口设置；（二）集镇、自然村名称的标志，在主要城市道路、公路经过或者毗邻集镇、自然村的边缘处设置；（三）路名标志，在城市道路或者公路的起止点及交叉处设置，相邻交叉处距离较长的，在中间增设路名标志。
按项核对办理要求
-/
def check_de0b118bafec_33 : Rule :=
  ⟨"下列地名标志应当在规定的位置设置：", .duty, ["居住区名称的标志，在居住区与主要城市道路或者公路连接的出入口设置", "集镇、自然村名称的标志，在主要城市道路、公路经过或者毗邻集镇、自然村的边缘处设置", "路名标志，在城市道路或者公路的起止点及交叉处设置，相邻交叉处距离较长的，在中间增设路名标志"]⟩
theorem rule_de0b118bafec_33 (i : Nat) (e : Evidence) :
    review check_de0b118bafec_33 i e = positive check_de0b118bafec_33.mode ↔
    e.scope check_de0b118bafec_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_de0b118bafec_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_de0b118bafec_33 i e
example : tests check_de0b118bafec_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第二十八条（节选）　用户用水设施的设计和建造应符合下列要求：（一）地下水池应与渗水厕所、渗水坑、垃圾堆、粪便场、污水管道等污染源保持规定的卫生间距。（二）地下水池、水箱无渗漏,水池盖密封性能好，并设置必要的人孔、透气孔以及防止异物进入池内的设施。（三）地下水池、水箱结构合理，水管布置适当，不存在死水区。（四）建筑材料、管材、阀门符合国家规定的质量和卫生标准。（五）低位地下水池的溢水口不得与下水道直接相通。
按项核对办理要求
-/
def check_0d59ff57251f_28 : Rule :=
  ⟨"用户用水设施的设计和建造应符合下列要求：", .duty, ["地下水池应与渗水厕所、渗水坑、垃圾堆、粪便场、污水管道等污染源保持规定的卫生间距", "地下水池、水箱无渗漏,水池盖密封性能好，并设置必要的人孔、透气孔以及防止异物进入池内的设施", "地下水池、水箱结构合理，水管布置适当，不存在死水区", "建筑材料、管材、阀门符合国家规定的质量和卫生标准", "低位地下水池的溢水口不得与下水道直接相通"]⟩
theorem rule_0d59ff57251f_28 (i : Nat) (e : Evidence) :
    review check_0d59ff57251f_28 i e = positive check_0d59ff57251f_28.mode ↔
    e.scope check_0d59ff57251f_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0d59ff57251f_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0d59ff57251f_28 i e
example : tests check_0d59ff57251f_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第二十四条（节选）　因下列原因确需迁移树木的单位或个人，应当向所在地的区城市绿化行政主管部门提出申请，由市、区城市绿化行政主管部门根据市人民政府规定的职责分工作出决定：（一）城市建设需要；（二）严重影响居民采光、通风和居住安全；（三）树木对人身安全或其他设施构成威胁。
按项核对办理要求
-/
def check_1b4dd39acc1e_24 : Rule :=
  ⟨"因下列原因确需迁移树木的单位或个人，应当向所在地的区城市绿化行政主管部门提出申请，由市、区城市绿化行政主管部门根据市人民政府规定的职责分工作出决定：", .duty, ["城市建设需要", "严重影响居民采光、通风和居住安全", "树木对人身安全或其他设施构成威胁"]⟩
theorem rule_1b4dd39acc1e_24 (i : Nat) (e : Evidence) :
    review check_1b4dd39acc1e_24 i e = positive check_1b4dd39acc1e_24.mode ↔
    e.scope check_1b4dd39acc1e_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b4dd39acc1e_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1b4dd39acc1e_24 i e
example : tests check_1b4dd39acc1e_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第九条（节选）　县级以上工会设立的工会劳动法律监督委员会，受同级工会领导，并接受上级工会劳动法律监督委员会的业务指导，具体承办本级工会的劳动法律监督工作，履行以下职责：（一）为本级工会参与制定劳动法律、法规、规章、政策提供意见和建议；（二）组织人员参加对劳动法律、法规、规章执行情况的检查活动；（三）提出开展劳动法律监督检查活动的方案，经本级工会批准后组织实施；（四）对用人单位严重违反劳动法律、法规、规章的事件进行调查。
按项核对明列职责
-/
def check_b19ab68d1b0c_9 : Rule :=
  ⟨"县级以上工会设立的工会劳动法律监督委员会，受同级工会领导，并接受上级工会劳动法律监督委员会的业务指导，具体承办本级工会的劳动法律监督工作，履行以下职责：", .role, ["为本级工会参与制定劳动法律、法规、规章、政策提供意见和建议", "组织人员参加对劳动法律、法规、规章执行情况的检查活动", "提出开展劳动法律监督检查活动的方案，经本级工会批准后组织实施", "对用人单位严重违反劳动法律、法规、规章的事件进行调查"]⟩
theorem rule_b19ab68d1b0c_9 (i : Nat) (e : Evidence) :
    review check_b19ab68d1b0c_9 i e = positive check_b19ab68d1b0c_9.mode ↔
    e.scope check_b19ab68d1b0c_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b19ab68d1b0c_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b19ab68d1b0c_9 i e
example : tests check_b19ab68d1b0c_9 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第十一条（节选）　各单位应当按照下列规定移交档案：（一）列入综合档案馆接收范围的档案，自档案形成之日起满十年的，向同级综合档案馆移交；（二）列入专门档案馆接收范围的档案，自档案形成之日起六个月内向专门档案馆移交，其中建设工程档案在工程竣工验收后三个月内向城建档案机构移交；（三）列入机关文档中心接收范围的档案，自档案形成后的第二年九月底前，由各单位整理完毕后向同级机关文档中心移交；（四）各机关以及具有行政管理职能的事业单位的已公开现行文件，应当在公布后一个月内，向同级综合档案馆送交；（五）本市各级国家机关组织或者承办重大的政治、经济、科学、技术、文化、宗教等活动（以下简称重大活动）中所形成的档案，组织承办单位或者承担组织、承办主要工作的单位应当自活动结束之日起四个月内，向同级综合档案馆移交。
按项核对办理要求
-/
def check_36b6f5904303_11 : Rule :=
  ⟨"各单位应当按照下列规定移交档案：", .duty, ["列入综合档案馆接收范围的档案，自档案形成之日起满十年的，向同级综合档案馆移交", "列入专门档案馆接收范围的档案，自档案形成之日起六个月内向专门档案馆移交，其中建设工程档案在工程竣工验收后三个月内向城建档案机构移交", "列入机关文档中心接收范围的档案，自档案形成后的第二年九月底前，由各单位整理完毕后向同级机关文档中心移交", "各机关以及具有行政管理职能的事业单位的已公开现行文件，应当在公布后一个月内，向同级综合档案馆送交", "本市各级国家机关组织或者承办重大的政治、经济、科学、技术、文化、宗教等活动（以下简称重大活动）中所形成的档案，组织承办单位或者承担组织、承办主要工作的单位应当自活动结束之日起四个月内，向同级综合档案馆移交"]⟩
theorem rule_36b6f5904303_11 (i : Nat) (e : Evidence) :
    review check_36b6f5904303_11 i e = positive check_36b6f5904303_11.mode ↔
    e.scope check_36b6f5904303_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36b6f5904303_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36b6f5904303_11 i e
example : tests check_36b6f5904303_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第十九条（节选）　国有企业因兼并、出售、股份制改造等原因引起资产与产权变动的，所在企业应当向档案行政管理部门办理档案登记手续，并按照有关法律法规和下列规定处置档案：（一）人事、会计档案和党群工作、行政管理类档案向政府有关部门移交，或者向综合档案馆寄存、移交；（二）生产技术、经营管理类档案可以按照前项规定处置，也可以移交给接收方；（三）基本建设、设备类档案，随其实体归属移交；（四）产品、科研类档案（含专利、商标、专有技术、商业秘密等）由有关各方协商处置。
按项核对办理要求
-/
def check_36b6f5904303_19 : Rule :=
  ⟨"国有企业因兼并、出售、股份制改造等原因引起资产与产权变动的，所在企业应当向档案行政管理部门办理档案登记手续，并按照有关法律法规和下列规定处置档案：", .duty, ["人事、会计档案和党群工作、行政管理类档案向政府有关部门移交，或者向综合档案馆寄存、移交", "生产技术、经营管理类档案可以按照前项规定处置，也可以移交给接收方", "基本建设、设备类档案，随其实体归属移交", "产品、科研类档案（含专利、商标、专有技术、商业秘密等）由有关各方协商处置"]⟩
theorem rule_36b6f5904303_19 (i : Nat) (e : Evidence) :
    review check_36b6f5904303_19 i e = positive check_36b6f5904303_19.mode ↔
    e.scope check_36b6f5904303_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36b6f5904303_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36b6f5904303_19 i e
example : tests check_36b6f5904303_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第二十四条（节选）　公民申请法律援助，应当向法律援助机构提出申请，并提交下列资料：（一）申请人的身份证或者其他有效的身份证明，代理申请人还应当提交代理资格的证明；（二）乡镇人民政府、街道办事处或者民政部门出具的申请人及其家庭成员的经济状况证明；（三）申请法律援助事项的基本情况及有关证据材料。
按项核对办理要求
-/
def check_d8f27f9cc890_24 : Rule :=
  ⟨"公民申请法律援助，应当向法律援助机构提出申请，并提交下列资料：", .duty, ["申请人的身份证或者其他有效的身份证明，代理申请人还应当提交代理资格的证明", "乡镇人民政府、街道办事处或者民政部门出具的申请人及其家庭成员的经济状况证明", "申请法律援助事项的基本情况及有关证据材料"]⟩
theorem rule_d8f27f9cc890_24 (i : Nat) (e : Evidence) :
    review check_d8f27f9cc890_24 i e = positive check_d8f27f9cc890_24.mode ↔
    e.scope check_d8f27f9cc890_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d8f27f9cc890_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d8f27f9cc890_24 i e
example : tests check_d8f27f9cc890_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第三条（节选）　矛盾纠纷预防和多元化解工作应当坚持和发展新时代“枫桥经验”，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，并遵循下列原则：（一）公平、公正、便民、高效；（二）尊重当事人意愿；（三）遵守法律、法规、国家政策，尊重公序良俗；（四）鼓励以和解、调解等非诉讼方式化解矛盾纠纷；（五）预防为主、预防和化解相结合。
按项核对办理要求
-/
def check_903ecd00d8eb_3 : Rule :=
  ⟨"矛盾纠纷预防和多元化解工作应当坚持和发展新时代“枫桥经验”，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，并遵循下列原则：", .duty, ["公平、公正、便民、高效", "尊重当事人意愿", "遵守法律、法规、国家政策，尊重公序良俗", "鼓励以和解、调解等非诉讼方式化解矛盾纠纷", "预防为主、预防和化解相结合"]⟩
theorem rule_903ecd00d8eb_3 (i : Nat) (e : Evidence) :
    review check_903ecd00d8eb_3 i e = positive check_903ecd00d8eb_3.mode ↔
    e.scope check_903ecd00d8eb_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_903ecd00d8eb_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_903ecd00d8eb_3 i e
example : tests check_903ecd00d8eb_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第二十八条（节选）　科普组织应当依法登记，贯彻实施科普工作规划、计划，积极组织科普工作者开展科普活动，并享有下列权利：（一）自主开展科普活动；（二）承担政府、企业事业单位、其他组织和个人委托的科普项目；（三）依法获得国内外组织和个人为发展科普事业而提供的资助、捐赠；（四）从科普有偿服务活动中获得合法收益；（五）获得荣誉、奖励和相关知识产权；（六）对科普工作提出意见或者建议；（七）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_beb278225c00_28 : Rule :=
  ⟨"科普组织应当依法登记，贯彻实施科普工作规划、计划，积极组织科普工作者开展科普活动，并享有下列权利：", .right, ["自主开展科普活动", "承担政府、企业事业单位、其他组织和个人委托的科普项目", "依法获得国内外组织和个人为发展科普事业而提供的资助、捐赠", "从科普有偿服务活动中获得合法收益", "获得荣誉、奖励和相关知识产权", "对科普工作提出意见或者建议", "法律、法规规定的其他权利"]⟩
theorem rule_beb278225c00_28 (i : Nat) (e : Evidence) :
    review check_beb278225c00_28 i e = positive check_beb278225c00_28.mode ↔
    e.scope check_beb278225c00_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_beb278225c00_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_beb278225c00_28 i e
example : tests check_beb278225c00_28 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第二十九条（节选）　科普工作者应当坚持科学精神，遵守职业道德，积极参加科普活动，并享有下列权利：（一）依法创办或者参加科普组织，自主开展科普活动；（二）申请科普项目，获得经费；（三）接受专业培训；（四）对科普工作提出意见或者建议；（五）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_beb278225c00_29 : Rule :=
  ⟨"科普工作者应当坚持科学精神，遵守职业道德，积极参加科普活动，并享有下列权利：", .right, ["依法创办或者参加科普组织，自主开展科普活动", "申请科普项目，获得经费", "接受专业培训", "对科普工作提出意见或者建议", "法律、法规规定的其他权利"]⟩
theorem rule_beb278225c00_29 (i : Nat) (e : Evidence) :
    review check_beb278225c00_29 i e = positive check_beb278225c00_29.mode ↔
    e.scope check_beb278225c00_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_beb278225c00_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_beb278225c00_29 i e
example : tests check_beb278225c00_29 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第三十七条（节选）　在风景区内从事下列建设或设置设施的，应当报经风景区管委会批准后，方可办理有关手续：（一）设置雕塑或塑造塑像；（二）恢复或新增摩崖石刻、碑碣；（三）建设围墙、护栏、桥梁、铁塔等构筑物及工棚等临时建筑物；（四）设置广告、宣传、指示标牌等户外设施。
按项核对办理要求
-/
def check_c7039608f55f_37 : Rule :=
  ⟨"在风景区内从事下列建设或设置设施的，应当报经风景区管委会批准后，方可办理有关手续：", .duty, ["设置雕塑或塑造塑像", "恢复或新增摩崖石刻、碑碣", "建设围墙、护栏、桥梁、铁塔等构筑物及工棚等临时建筑物", "设置广告、宣传、指示标牌等户外设施"]⟩
theorem rule_c7039608f55f_37 (i : Nat) (e : Evidence) :
    review check_c7039608f55f_37 i e = positive check_c7039608f55f_37.mode ↔
    e.scope check_c7039608f55f_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c7039608f55f_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c7039608f55f_37 i e
example : tests check_c7039608f55f_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
