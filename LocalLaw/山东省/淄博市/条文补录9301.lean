import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第二十六条（节选）　国有、国有控股企业职工代表大会行使下列职权:（一）听取和审议企业的经营方针，发展规划，年度计划，企业财务会计报告，重大投资计划，职工培训计划，业务招待费使用情况以及履行集体合同、工资协议等专项集体合同情况的报告，并提出意见和建议；（二）审议企业提出的工资调整方案，奖金分配方案，劳动安全卫生和女职工劳动保护措施，裁员分流方案，企业改革、改制方案，企业破产实施方案以及重要的规章制度；（三）审议通过或者否决集体合同草案、工资协议等专项集体合同草案；（四）审议决定职工福利基金、公益金使用方案以及有关职工生活福利的重大事项；（五）评议、监督企业高级和中级管理人员，提出奖惩建议；（六）选举、罢免职工董事、职工监事和参加集体协商的职工方代表；（七）依照法律、法规规定，或者经企业与企业工会协商确定需要由职工代表大会行使的其他职权。
按项核对明列职责
-/
def check_450c1c9ee4cc_26 : Rule :=
  ⟨"国有、国有控股企业职工代表大会行使下列职权:", .role, ["听取和审议企业的经营方针，发展规划，年度计划，企业财务会计报告，重大投资计划，职工培训计划，业务招待费使用情况以及履行集体合同、工资协议等专项集体合同情况的报告，并提出意见和建议", "审议企业提出的工资调整方案，奖金分配方案，劳动安全卫生和女职工劳动保护措施，裁员分流方案，企业改革、改制方案，企业破产实施方案以及重要的规章制度", "审议通过或者否决集体合同草案、工资协议等专项集体合同草案", "审议决定职工福利基金、公益金使用方案以及有关职工生活福利的重大事项", "评议、监督企业高级和中级管理人员，提出奖惩建议", "选举、罢免职工董事、职工监事和参加集体协商的职工方代表", "依照法律、法规规定，或者经企业与企业工会协商确定需要由职工代表大会行使的其他职权"]⟩
theorem rule_450c1c9ee4cc_26 (i : Nat) (e : Evidence) :
    review check_450c1c9ee4cc_26 i e = positive check_450c1c9ee4cc_26.mode ↔
    e.scope check_450c1c9ee4cc_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_450c1c9ee4cc_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_450c1c9ee4cc_26 i e
example : tests check_450c1c9ee4cc_26 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第十条（节选）　区县森林覆盖率应当按照下列指标确定：（一）平原地区达到22%以上;（二）丘陵地区达到35%以上;（三）山区达到65%以上。
按项核对办理要求
-/
def check_4eb250060ce2_10 : Rule :=
  ⟨"区县森林覆盖率应当按照下列指标确定：", .duty, ["平原地区达到22%以上", "丘陵地区达到35%以上", "山区达到65%以上"]⟩
theorem rule_4eb250060ce2_10 (i : Nat) (e : Evidence) :
    review check_4eb250060ce2_10 i e = positive check_4eb250060ce2_10.mode ↔
    e.scope check_4eb250060ce2_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4eb250060ce2_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4eb250060ce2_10 i e
example : tests check_4eb250060ce2_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第八条（节选）　村庄规划由村庄所在地的镇人民政府或者街道办事处组织编制，经村民会议或者村民代表会议讨论同意后，按照下列规定报批:（一）张店区、高新技术产业开发区、文昌湖旅游度假区、淄博经济开发区辖区内的村庄规划，由市城乡规划主管部门审查同意后，报市人民政府审批；（二）淄川区、博山区、周村区、临淄区辖区内的村庄规划，由市城乡规划主管部门审查同意后，报区人民政府审批；（三）桓台县、高青县、沂源县辖区内的村庄规划，由县城乡规划主管部门审查同意后，报县人民政府审批。
按项核对办理规定
-/
def check_06f1855bafa6_8 : Rule :=
  ⟨"村庄规划由村庄所在地的镇人民政府或者街道办事处组织编制，经村民会议或者村民代表会议讨论同意后，按照下列规定报批:", .standard, ["张店区、高新技术产业开发区、文昌湖旅游度假区、淄博经济开发区辖区内的村庄规划，由市城乡规划主管部门审查同意后，报市人民政府审批", "淄川区、博山区、周村区、临淄区辖区内的村庄规划，由市城乡规划主管部门审查同意后，报区人民政府审批", "桓台县、高青县、沂源县辖区内的村庄规划，由县城乡规划主管部门审查同意后，报县人民政府审批"]⟩
theorem rule_06f1855bafa6_8 (i : Nat) (e : Evidence) :
    review check_06f1855bafa6_8 i e = positive check_06f1855bafa6_8.mode ↔
    e.scope check_06f1855bafa6_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_06f1855bafa6_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_06f1855bafa6_8 i e
example : tests check_06f1855bafa6_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第七条（节选）　下列耕地应当划入基本农田保护区：（一）区（县）以上人民政府批准确定的粮、棉、油和名、特、优、新农产品生产基地；（二）经区（县）以上人民政府批准划定的蔬菜生产基地；（三）高产、稳定农田和其他有良好的水利与水土保持设施的耕地以及经过治理、改造和正在实施改造的中、低产田；（四）农业科研、教学试验田；（五）其他按照国家和省、市有关规定需要给予特殊保护的耕地。
按项核对办理要求
-/
def check_ec16154cc421_7 : Rule :=
  ⟨"下列耕地应当划入基本农田保护区：", .duty, ["区（县）以上人民政府批准确定的粮、棉、油和名、特、优、新农产品生产基地", "经区（县）以上人民政府批准划定的蔬菜生产基地", "高产、稳定农田和其他有良好的水利与水土保持设施的耕地以及经过治理、改造和正在实施改造的中、低产田", "农业科研、教学试验田", "其他按照国家和省、市有关规定需要给予特殊保护的耕地"]⟩
theorem rule_ec16154cc421_7 (i : Nat) (e : Evidence) :
    review check_ec16154cc421_7 i e = positive check_ec16154cc421_7.mode ↔
    e.scope check_ec16154cc421_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ec16154cc421_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ec16154cc421_7 i e
example : tests check_ec16154cc421_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第三十八条（节选）　市、区县人民政府应当采取下列措施，加强养老服务从业人员队伍建设：（一）鼓励高等学校、中等职业学校开设养老服务相关专业；（二）高等学校、中等职业学校毕业生从事养老服务工作的，按照规定给予入职补贴；（三）养老护理员取得职业技能等级证书的，按照规定给予补助；（四）推荐优秀养老服务从业人员参加各类评选；（五）鼓励在社会服务机构性质的养老服务组织中开发公益性岗位。
按项核对办理要求
-/
def check_027ede070cb1_38 : Rule :=
  ⟨"市、区县人民政府应当采取下列措施，加强养老服务从业人员队伍建设：", .duty, ["鼓励高等学校、中等职业学校开设养老服务相关专业", "高等学校、中等职业学校毕业生从事养老服务工作的，按照规定给予入职补贴", "养老护理员取得职业技能等级证书的，按照规定给予补助", "推荐优秀养老服务从业人员参加各类评选", "鼓励在社会服务机构性质的养老服务组织中开发公益性岗位"]⟩
theorem rule_027ede070cb1_38 (i : Nat) (e : Evidence) :
    review check_027ede070cb1_38 i e = positive check_027ede070cb1_38.mode ↔
    e.scope check_027ede070cb1_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_027ede070cb1_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_027ede070cb1_38 i e
example : tests check_027ede070cb1_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第八条（节选）　下列工程建设项目，除法律、行政法规规定的情形外，必须进行招标:（一）大型基础设施、公用事业等关系社会公共利益、公众安全的项目；（二）全部或者部分使用政府资金投资或者政府融资的项目；（三）使用国际组织或者外国政府贷款、援助资金的项目。
按项核对办理要求
-/
def check_c4f65ec0abb4_8 : Rule :=
  ⟨"下列工程建设项目，除法律、行政法规规定的情形外，必须进行招标:", .duty, ["大型基础设施、公用事业等关系社会公共利益、公众安全的项目", "全部或者部分使用政府资金投资或者政府融资的项目", "使用国际组织或者外国政府贷款、援助资金的项目"]⟩
theorem rule_c4f65ec0abb4_8 (i : Nat) (e : Evidence) :
    review check_c4f65ec0abb4_8 i e = positive check_c4f65ec0abb4_8.mode ↔
    e.scope check_c4f65ec0abb4_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4f65ec0abb4_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c4f65ec0abb4_8 i e
example : tests check_c4f65ec0abb4_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第十五条（节选）　依法必须进行招标的工程建设项目，应当具备下列条件方可组织招标:（一）招标人已经依法成立；（二）项目已履行审批、核准或者备案手续；（三）有相应资金或者资金来源已经落实。
按项核对办理要求
-/
def check_c4f65ec0abb4_15 : Rule :=
  ⟨"依法必须进行招标的工程建设项目，应当具备下列条件方可组织招标:", .duty, ["招标人已经依法成立", "项目已履行审批、核准或者备案手续", "有相应资金或者资金来源已经落实"]⟩
theorem rule_c4f65ec0abb4_15 (i : Nat) (e : Evidence) :
    review check_c4f65ec0abb4_15 i e = positive check_c4f65ec0abb4_15.mode ↔
    e.scope check_c4f65ec0abb4_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4f65ec0abb4_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c4f65ec0abb4_15 i e
example : tests check_c4f65ec0abb4_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第四十九条（节选）　市、区县人民政府有关部门应当根据下列职责分工，依法对招标投标活动实施监督管理:（一）发展和改革部门负责依法对政府重大工程建设项目的招标投标活动实施监督检查，监督检查情况及处理情况应当及时通报项目主管部门；（二）住房和城乡建设部门负责监督各类房屋建筑（含附属设施和配套的线路、管道、设备等内容）、市政工程及室内外装饰装修工程项目的招标投标活动；（三）经济和信息化、交通运输、水利、商务等部门分别负责监督工业和信息产业、交通、水利、机电设备进口等行业和产业项目的招标投标活动。
按项核对办理要求
-/
def check_c4f65ec0abb4_49 : Rule :=
  ⟨"市、区县人民政府有关部门应当根据下列职责分工，依法对招标投标活动实施监督管理:", .duty, ["发展和改革部门负责依法对政府重大工程建设项目的招标投标活动实施监督检查，监督检查情况及处理情况应当及时通报项目主管部门", "住房和城乡建设部门负责监督各类房屋建筑（含附属设施和配套的线路、管道、设备等内容）、市政工程及室内外装饰装修工程项目的招标投标活动", "经济和信息化、交通运输、水利、商务等部门分别负责监督工业和信息产业、交通、水利、机电设备进口等行业和产业项目的招标投标活动"]⟩
theorem rule_c4f65ec0abb4_49 (i : Nat) (e : Evidence) :
    review check_c4f65ec0abb4_49 i e = positive check_c4f65ec0abb4_49.mode ↔
    e.scope check_c4f65ec0abb4_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4f65ec0abb4_49 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c4f65ec0abb4_49 i e
example : tests check_c4f65ec0abb4_49 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第十五条（节选）　任何单位和个人不得有下列扰乱油气企业生产、工作秩序的行为：(一)擅自启动、关闭各种阀门、开关；(二)损坏及擅自拆卸、移动各种标志；(三)擅自切断电源、水源、通讯线路，阻断道路，阻止施工，非法拦截、扣留车辆；(四)妨碍巡线、巡井、生产作业；(五)法律、法规禁止的其他行为。
按项核对明列禁止
-/
def check_cf3ea7570375_15 : Rule :=
  ⟨"任何单位和个人不得有下列扰乱油气企业生产、工作秩序的行为：", .ban, ["擅自启动、关闭各种阀门、开关", "损坏及擅自拆卸、移动各种标志", "擅自切断电源、水源、通讯线路，阻断道路，阻止施工，非法拦截、扣留车辆", "妨碍巡线、巡井、生产作业", "法律、法规禁止的其他行为"]⟩
theorem rule_cf3ea7570375_15 (i : Nat) (e : Evidence) :
    review check_cf3ea7570375_15 i e = positive check_cf3ea7570375_15.mode ↔
    e.scope check_cf3ea7570375_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cf3ea7570375_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cf3ea7570375_15 i e
example : tests check_cf3ea7570375_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第二十一条（节选）　使用管理单位应当对以下电梯实施重点管理，根据电梯运行的实际状况，增加自行检查的频次和维护保养的项目、频次：（一）使用年限超过十五年的;（二）高负荷运行的;（三）公众聚集场所使用的;（四）一百米以上高层建筑使用的;（五）故障频率高或者投诉多的;（六）存在其他情形需要实施重点管理的。
按项核对办理要求
-/
def check_67190466cbb5_21 : Rule :=
  ⟨"使用管理单位应当对以下电梯实施重点管理，根据电梯运行的实际状况，增加自行检查的频次和维护保养的项目、频次：", .duty, ["使用年限超过十五年的", "高负荷运行的", "公众聚集场所使用的", "一百米以上高层建筑使用的", "故障频率高或者投诉多的", "存在其他情形需要实施重点管理的"]⟩
theorem rule_67190466cbb5_21 (i : Nat) (e : Evidence) :
    review check_67190466cbb5_21 i e = positive check_67190466cbb5_21.mode ↔
    e.scope check_67190466cbb5_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67190466cbb5_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_67190466cbb5_21 i e
example : tests check_67190466cbb5_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第三条（节选）　矛盾纠纷预防化解工作应当坚持中国共产党的领导，坚持以人民为中心，坚持和发展新时代“枫桥经验”，并遵循下列原则：（一）遵守法律、法规，执行国家政策；（二）尊重公序良俗；（三）尊重当事人意愿，和解、调解优先；（四）公平、公正、便民、高效；（五）预防为主、预防和化解相结合；（六）属地管理与谁主管谁负责相结合，多方协调联动。
按项核对办理要求
-/
def check_20d9fd2edc59_3 : Rule :=
  ⟨"矛盾纠纷预防化解工作应当坚持中国共产党的领导，坚持以人民为中心，坚持和发展新时代“枫桥经验”，并遵循下列原则：", .duty, ["遵守法律、法规，执行国家政策", "尊重公序良俗", "尊重当事人意愿，和解、调解优先", "公平、公正、便民、高效", "预防为主、预防和化解相结合", "属地管理与谁主管谁负责相结合，多方协调联动"]⟩
theorem rule_20d9fd2edc59_3 (i : Nat) (e : Evidence) :
    review check_20d9fd2edc59_3 i e = positive check_20d9fd2edc59_3.mode ↔
    e.scope check_20d9fd2edc59_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_20d9fd2edc59_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_20d9fd2edc59_3 i e
example : tests check_20d9fd2edc59_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
