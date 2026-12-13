import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第十三条（节选）　市人民政府及相关部门或者市人民法院、市人民检察院应当如实汇报下列情况，并按照执法检查组的要求提供相关资料：（一）相关法律、法规的实施情况；（二）相关法律、法规实施中的主要问题；（三）改进行政执法、司法工作的措施和建议；（四）完善有关立法的建议；（五）执法检查方案要求汇报的其他情况。
按项核对办理要求
-/
def check_f1fee392650e_13 : Rule :=
  ⟨"市人民政府及相关部门或者市人民法院、市人民检察院应当如实汇报下列情况，并按照执法检查组的要求提供相关资料：", .duty, ["相关法律、法规的实施情况", "相关法律、法规实施中的主要问题", "改进行政执法、司法工作的措施和建议", "完善有关立法的建议", "执法检查方案要求汇报的其他情况"]⟩
theorem rule_f1fee392650e_13 (i : Nat) (e : Evidence) :
    review check_f1fee392650e_13 i e = positive check_f1fee392650e_13.mode ↔
    e.scope check_f1fee392650e_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f1fee392650e_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f1fee392650e_13 i e
example : tests check_f1fee392650e_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第十七条（节选）　市和区（市）县人民政府及其有关部门在依法依规、风险可控的前提下，可以采取下列措施，畅通市场主体融资渠道，降低市场主体融资成本：（一）加强公益性融资服务平台建设，提供线上化、智能化、批量化融资对接服务；（二）推动市公共数据运营服务平台、市公共信用信息平台向金融机构共享公共数据；（三）完善普惠金融体系，构建中小微企业金融服务长效机制，扩大“蓉易贷”白名单覆盖范围；（四）完善以政府为主导的融资担保体系，鼓励政府性融资担保、再担保机构与商业性融资担保机构合作开展中小微企业融资担保业务，完善融资担保风险补偿机制；（五）鼓励符合条件的企业通过境内外资本市场上市、发行公司信用债券等方式，扩大融资规模；（六）其他融资引导措施。
按项核对可选方式
-/
def check_aafa900937ca_17 : Rule :=
  ⟨"市和区（市）县人民政府及其有关部门在依法依规、风险可控的前提下，可以采取下列措施，畅通市场主体融资渠道，降低市场主体融资成本：", .option, ["加强公益性融资服务平台建设，提供线上化、智能化、批量化融资对接服务", "推动市公共数据运营服务平台、市公共信用信息平台向金融机构共享公共数据", "完善普惠金融体系，构建中小微企业金融服务长效机制，扩大“蓉易贷”白名单覆盖范围", "完善以政府为主导的融资担保体系，鼓励政府性融资担保、再担保机构与商业性融资担保机构合作开展中小微企业融资担保业务，完善融资担保风险补偿机制", "鼓励符合条件的企业通过境内外资本市场上市、发行公司信用债券等方式，扩大融资规模", "其他融资引导措施"]⟩
theorem rule_aafa900937ca_17 (i : Nat) (e : Evidence) :
    review check_aafa900937ca_17 i e = positive check_aafa900937ca_17.mode ↔
    e.scope check_aafa900937ca_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aafa900937ca_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_aafa900937ca_17 i e
example : tests check_aafa900937ca_17 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第二十八条（节选）　公园园容应符合下列要求:(一)整洁、美观;(二)绿化植被良好;(三)建筑物、构筑物外观完好;(四)设施完好;(五)水面清洁、水质符合景观标准，并保持一定水位;(六)无外露垃圾，无积水，无污物，无痰迹及烟蒂。
按项核对办理要求
-/
def check_150ddaea0c1c_28 : Rule :=
  ⟨"公园园容应符合下列要求:", .duty, ["整洁、美观", "绿化植被良好", "建筑物、构筑物外观完好", "设施完好", "水面清洁、水质符合景观标准，并保持一定水位", "无外露垃圾，无积水，无污物，无痰迹及烟蒂"]⟩
theorem rule_150ddaea0c1c_28 (i : Nat) (e : Evidence) :
    review check_150ddaea0c1c_28 i e = positive check_150ddaea0c1c_28.mode ↔
    e.scope check_150ddaea0c1c_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_150ddaea0c1c_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_150ddaea0c1c_28 i e
example : tests check_150ddaea0c1c_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第二十七条（节选）　申请移植古树名木应当制定移植保护方案，落实移植、养护费用，并按照下列规定办理移植审批：（一）移植本市建设用地上的古树名木，经区（市）县古树名木主管部门初审，市古树名木主管部门审查，并报市人民政府批准；（二）移植其他区域的古树名木，按照《四川省绿化条例》《四川省城市园林绿化条例》等规定审批。
按项核对办理要求
-/
def check_986f4c53a5f9_27 : Rule :=
  ⟨"申请移植古树名木应当制定移植保护方案，落实移植、养护费用，并按照下列规定办理移植审批：", .duty, ["移植本市建设用地上的古树名木，经区（市）县古树名木主管部门初审，市古树名木主管部门审查，并报市人民政府批准", "移植其他区域的古树名木，按照《四川省绿化条例》《四川省城市园林绿化条例》等规定审批"]⟩
theorem rule_986f4c53a5f9_27 (i : Nat) (e : Evidence) :
    review check_986f4c53a5f9_27 i e = positive check_986f4c53a5f9_27.mode ↔
    e.scope check_986f4c53a5f9_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_986f4c53a5f9_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_986f4c53a5f9_27 i e
example : tests check_986f4c53a5f9_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第十七条（节选）　下列园林绿化工程建设项目，应当按照公开、公平、公正的原则，依法通过招投标方式确定设计、施工单位：（一）关系社会公共利益的大型基础设施绿化工程建设项目；（二）全部或者部分使用国有资金投资或者国家融资的项目；（三）使用国际组织或者外国政府贷款、援助资金的绿化工程建设项目；（四）依法应当实行招投标管理的其他园林绿化工程建设项目。
按项核对办理要求
-/
def check_09c8087cfe6e_17 : Rule :=
  ⟨"下列园林绿化工程建设项目，应当按照公开、公平、公正的原则，依法通过招投标方式确定设计、施工单位：", .duty, ["关系社会公共利益的大型基础设施绿化工程建设项目", "全部或者部分使用国有资金投资或者国家融资的项目", "使用国际组织或者外国政府贷款、援助资金的绿化工程建设项目", "依法应当实行招投标管理的其他园林绿化工程建设项目"]⟩
theorem rule_09c8087cfe6e_17 (i : Nat) (e : Evidence) :
    review check_09c8087cfe6e_17 i e = positive check_09c8087cfe6e_17.mode ↔
    e.scope check_09c8087cfe6e_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_09c8087cfe6e_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_09c8087cfe6e_17 i e
example : tests check_09c8087cfe6e_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第十五条（节选）　总体规划按照下列规定编制：（一）成都市城市总体规划由市人民政府组织编制；（二）区（市）县人民政府所在地镇的总体规划，由区（市）县人民政府组织编制，市城乡规划主管部门负责指导；（三）镇（乡）总体规划，由镇（乡）人民政府组织编制，区（市）县城乡规划主管部门负责指导。
按项核对办理规定
-/
def check_e8fa2328d344_15 : Rule :=
  ⟨"总体规划按照下列规定编制：", .standard, ["成都市城市总体规划由市人民政府组织编制", "区（市）县人民政府所在地镇的总体规划，由区（市）县人民政府组织编制，市城乡规划主管部门负责指导", "镇（乡）总体规划，由镇（乡）人民政府组织编制，区（市）县城乡规划主管部门负责指导"]⟩
theorem rule_e8fa2328d344_15 (i : Nat) (e : Evidence) :
    review check_e8fa2328d344_15 i e = positive check_e8fa2328d344_15.mode ↔
    e.scope check_e8fa2328d344_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e8fa2328d344_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e8fa2328d344_15 i e
example : tests check_e8fa2328d344_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd
原文节选
第五条（节选）　申请书应当由负责人签名，并载明下列事项:（一）集会、游行、示威的目的、方式、标语、口号、人数、车辆数、使用音响设备的种类与数量;（二）起止时间、路线和集合、解散地点;（三）负责人的姓名、职业、住址、联系方式。
按项核对办理要求
-/
def check_d86a13c6cdcb_5 : Rule :=
  ⟨"申请书应当由负责人签名，并载明下列事项:", .duty, ["集会、游行、示威的目的、方式、标语、口号、人数、车辆数、使用音响设备的种类与数量", "起止时间、路线和集合、解散地点", "负责人的姓名、职业、住址、联系方式"]⟩
theorem rule_d86a13c6cdcb_5 (i : Nat) (e : Evidence) :
    review check_d86a13c6cdcb_5 i e = positive check_d86a13c6cdcb_5.mode ↔
    e.scope check_d86a13c6cdcb_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d86a13c6cdcb_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d86a13c6cdcb_5 i e
example : tests check_d86a13c6cdcb_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第十五条（节选）　市容和环境卫生责任区的责任人按照下列原则确定：（一）城市道路（人行天桥）、城市交通护栏、公共广场，责任人为城市环境卫生等行业主管部门或者专业作业单位；（二）委托物业服务企业或者其他管理人进行管理的住宅小区、写字楼等建筑区划，责任人为物业管理单位或者其他管理人，未委托物业服务企业进行管理的机关、团体、企事业等单位所在区域，责任人为该单位；（三）各类商品交易市场（含集贸市场），责任人为所有权人或者经营、管理单位；（四）机场、车站、加油（气）站、码头、铁路、公路（含高速公路）、车辆（人行）隧道、城市轨道交通设施及其管理范围，责任人为经营或者管理单位；（五）城市范围内的河道、水域，责任人为管理单位；（六）施工工地、拆除工地，责任人为建设单位和施工单位，待建地块，责任人为业主；（七）文化、体育、娱乐、景区（点）、公园、城镇公共绿地、公交站台等公共场所，责任人为经营或者管理单位。
按项核对办理规定
-/
def check_20990d653258_15 : Rule :=
  ⟨"市容和环境卫生责任区的责任人按照下列原则确定：", .standard, ["城市道路（人行天桥）、城市交通护栏、公共广场，责任人为城市环境卫生等行业主管部门或者专业作业单位", "委托物业服务企业或者其他管理人进行管理的住宅小区、写字楼等建筑区划，责任人为物业管理单位或者其他管理人，未委托物业服务企业进行管理的机关、团体、企事业等单位所在区域，责任人为该单位", "各类商品交易市场（含集贸市场），责任人为所有权人或者经营、管理单位", "机场、车站、加油（气）站、码头、铁路、公路（含高速公路）、车辆（人行）隧道、城市轨道交通设施及其管理范围，责任人为经营或者管理单位", "城市范围内的河道、水域，责任人为管理单位", "施工工地、拆除工地，责任人为建设单位和施工单位，待建地块，责任人为业主", "文化、体育、娱乐、景区（点）、公园、城镇公共绿地、公交站台等公共场所，责任人为经营或者管理单位"]⟩
theorem rule_20990d653258_15 (i : Nat) (e : Evidence) :
    review check_20990d653258_15 i e = positive check_20990d653258_15.mode ↔
    e.scope check_20990d653258_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_20990d653258_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_20990d653258_15 i e
example : tests check_20990d653258_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第十一条（节选）　建设单位或者施工单位应当在开工之日二十日前，对工程项目的建筑垃圾产生数量进行评估，并编制排放情况评估报告后，持下列材料向工程项目所在地的区（市）县城市管理行政主管部门申请办理《建筑垃圾处置（排放）证》：（一）《建设工程施工许可证》、《房屋征收决定书》或者《房屋结构安全批准书》等法律文件；（二）《建筑垃圾排放评估报告》；（三）建筑垃圾处置方案；（四）建筑垃圾处置费交纳凭证。
按项核对办理要求
-/
def check_56daf865b7ca_11 : Rule :=
  ⟨"建设单位或者施工单位应当在开工之日二十日前，对工程项目的建筑垃圾产生数量进行评估，并编制排放情况评估报告后，持下列材料向工程项目所在地的区（市）县城市管理行政主管部门申请办理《建筑垃圾处置（排放）证》：", .duty, ["《建设工程施工许可证》、《房屋征收决定书》或者《房屋结构安全批准书》等法律文件", "《建筑垃圾排放评估报告》", "建筑垃圾处置方案", "建筑垃圾处置费交纳凭证"]⟩
theorem rule_56daf865b7ca_11 (i : Nat) (e : Evidence) :
    review check_56daf865b7ca_11 i e = positive check_56daf865b7ca_11.mode ↔
    e.scope check_56daf865b7ca_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_56daf865b7ca_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_56daf865b7ca_11 i e
example : tests check_56daf865b7ca_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第十七条（节选）　零星装修或者维修房屋排放建筑垃圾的，业主或者施工单位、个人应当实行袋装化收集，并按照下列规定委托他人统一处置：（一）实行委托管理的建筑区划，委托物业服务企业或者其他管理人处置；（二）未实行委托管理，但已实行生活垃圾处置社会化服务的建筑区划，委托该建筑区划的环境卫生作业服务企业处置；（三）未实行委托管理和生活垃圾处置社会化服务的建筑区划，委托所在地的社区服务机构处置。
按项核对办理要求
-/
def check_56daf865b7ca_17 : Rule :=
  ⟨"零星装修或者维修房屋排放建筑垃圾的，业主或者施工单位、个人应当实行袋装化收集，并按照下列规定委托他人统一处置：", .duty, ["实行委托管理的建筑区划，委托物业服务企业或者其他管理人处置", "未实行委托管理，但已实行生活垃圾处置社会化服务的建筑区划，委托该建筑区划的环境卫生作业服务企业处置", "未实行委托管理和生活垃圾处置社会化服务的建筑区划，委托所在地的社区服务机构处置"]⟩
theorem rule_56daf865b7ca_17 (i : Nat) (e : Evidence) :
    review check_56daf865b7ca_17 i e = positive check_56daf865b7ca_17.mode ↔
    e.scope check_56daf865b7ca_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_56daf865b7ca_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_56daf865b7ca_17 i e
example : tests check_56daf865b7ca_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第二十一条（节选）　本市教育机构应当采取下列措施，参与文明行为促进活动：（一）将社会主义核心价值观、文明行为规范等内容纳入教育、教学计划和学生守则；（二）把文明行为规范内容和要求体现到各学科体系建设中；（三）通过组织开展爱国主义教育、志愿公益、文化艺术等课后育人活动，加强学生思想品德、心理健康、节能环保等方面文明教育；（四）其他培养文明行为的教育措施。
按项核对办理要求
-/
def check_fb6b8ec3676f_21 : Rule :=
  ⟨"本市教育机构应当采取下列措施，参与文明行为促进活动：", .duty, ["将社会主义核心价值观、文明行为规范等内容纳入教育、教学计划和学生守则", "把文明行为规范内容和要求体现到各学科体系建设中", "通过组织开展爱国主义教育、志愿公益、文化艺术等课后育人活动，加强学生思想品德、心理健康、节能环保等方面文明教育", "其他培养文明行为的教育措施"]⟩
theorem rule_fb6b8ec3676f_21 (i : Nat) (e : Evidence) :
    review check_fb6b8ec3676f_21 i e = positive check_fb6b8ec3676f_21.mode ↔
    e.scope check_fb6b8ec3676f_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fb6b8ec3676f_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fb6b8ec3676f_21 i e
example : tests check_fb6b8ec3676f_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第二十二条（节选）　本市科技单位应当采取下列措施，参与文明行为促进活动：（一）规范建设管理科普设施和科普基地，加强日常安全管理；（二）科普设施和基地、具备条件的科研场所应当向社会公众开放，开展科学技术普及活动，提供科学技术创新公共服务；（三）组织开展群众性科普、科学实践等活动，普及科学知识，弘扬科学精神；（四）推动数字技术和生活性服务业深度融合，丰富服务产品供给；（五）其他提升全民科学素养的相关措施。
按项核对办理要求
-/
def check_fb6b8ec3676f_22 : Rule :=
  ⟨"本市科技单位应当采取下列措施，参与文明行为促进活动：", .duty, ["规范建设管理科普设施和科普基地，加强日常安全管理", "科普设施和基地、具备条件的科研场所应当向社会公众开放，开展科学技术普及活动，提供科学技术创新公共服务", "组织开展群众性科普、科学实践等活动，普及科学知识，弘扬科学精神", "推动数字技术和生活性服务业深度融合，丰富服务产品供给", "其他提升全民科学素养的相关措施"]⟩
theorem rule_fb6b8ec3676f_22 (i : Nat) (e : Evidence) :
    review check_fb6b8ec3676f_22 i e = positive check_fb6b8ec3676f_22.mode ↔
    e.scope check_fb6b8ec3676f_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fb6b8ec3676f_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fb6b8ec3676f_22 i e
example : tests check_fb6b8ec3676f_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第二十三条（节选）　各类公共文化服务和设施管理单位应当采取下列措施，参与文明行为促进活动：（一）加强图书馆、博物馆、文化馆等公共文化设施建设的管理和服务；（二）加强阅读指导和优秀读物推荐，提供和推广多元化的全民阅读服务，培养市民的文明意识和文明行为习惯；（三）针对性开展文明行为宣传引导活动，开展红色文化宣讲展示、阅读推广、艺术普及等活动；（四）其他提升文化修养的相关措施。
按项核对办理要求
-/
def check_fb6b8ec3676f_23 : Rule :=
  ⟨"各类公共文化服务和设施管理单位应当采取下列措施，参与文明行为促进活动：", .duty, ["加强图书馆、博物馆、文化馆等公共文化设施建设的管理和服务", "加强阅读指导和优秀读物推荐，提供和推广多元化的全民阅读服务，培养市民的文明意识和文明行为习惯", "针对性开展文明行为宣传引导活动，开展红色文化宣讲展示、阅读推广、艺术普及等活动", "其他提升文化修养的相关措施"]⟩
theorem rule_fb6b8ec3676f_23 (i : Nat) (e : Evidence) :
    review check_fb6b8ec3676f_23 i e = positive check_fb6b8ec3676f_23.mode ↔
    e.scope check_fb6b8ec3676f_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fb6b8ec3676f_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fb6b8ec3676f_23 i e
example : tests check_fb6b8ec3676f_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第二十五条（节选）　体育赛事活动的主办、承办等单位及体育场馆经营管理者应当采取下列措施，参与文明行为促进活动：（一）弘扬体育精神，加强反兴奋剂和赛风赛纪教育管理；（二）做好宣传教育，开展对观赛方遵守赛场管理秩序的宣传和教育；（三）促进全民健身，规范组织开展各类体育活动；（四）其他促进体育文明的相关措施。
按项核对办理要求
-/
def check_fb6b8ec3676f_25 : Rule :=
  ⟨"体育赛事活动的主办、承办等单位及体育场馆经营管理者应当采取下列措施，参与文明行为促进活动：", .duty, ["弘扬体育精神，加强反兴奋剂和赛风赛纪教育管理", "做好宣传教育，开展对观赛方遵守赛场管理秩序的宣传和教育", "促进全民健身，规范组织开展各类体育活动", "其他促进体育文明的相关措施"]⟩
theorem rule_fb6b8ec3676f_25 (i : Nat) (e : Evidence) :
    review check_fb6b8ec3676f_25 i e = positive check_fb6b8ec3676f_25.mode ↔
    e.scope check_fb6b8ec3676f_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fb6b8ec3676f_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fb6b8ec3676f_25 i e
example : tests check_fb6b8ec3676f_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第二十九条（节选）　鼓励互联网企业、网络运营者、互联网内容生产者和平台服务提供者采取下列措施，维护网络文明：（一）培育文明健康的网络文化，引导创作、生产和传播健康的网络作品和产品；（二）文明办网、文明管网，完善用户行为准则，规范用户网上行为，引导用户文明上网，理性参与网络直播、网上消费、网络游戏等活动；（三）加强自身网络从业人员的教育培训，引导其积极承担社会责任；（四）其他体现网络文明的相关措施。
按项核对政策支持
-/
def check_fb6b8ec3676f_29 : Rule :=
  ⟨"鼓励互联网企业、网络运营者、互联网内容生产者和平台服务提供者采取下列措施，维护网络文明：", .support, ["培育文明健康的网络文化，引导创作、生产和传播健康的网络作品和产品", "文明办网、文明管网，完善用户行为准则，规范用户网上行为，引导用户文明上网，理性参与网络直播、网上消费、网络游戏等活动", "加强自身网络从业人员的教育培训，引导其积极承担社会责任", "其他体现网络文明的相关措施"]⟩
theorem rule_fb6b8ec3676f_29 (i : Nat) (e : Evidence) :
    review check_fb6b8ec3676f_29 i e = positive check_fb6b8ec3676f_29.mode ↔
    e.scope check_fb6b8ec3676f_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fb6b8ec3676f_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fb6b8ec3676f_29 i e
example : tests check_fb6b8ec3676f_29 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第二十七条（节选）　依照分级管理权限，市和区（市）县水行政主管部门应当依照下列标准审批取水申请并核发取水许可证：（一）地下水日取水量三千立方米以下的，地表水日取水量二万立方米以下的，由取水口设施涉及水体所在区（市）县水行政主管部门审批；（二）地下水日取水量三千立方米以上五千立方米以下的，地表水日取水量二万立方米以上三万立方米以下的，经取水口设施涉及水体所在区（市）县水行政主管部门初审同意后，报市水行政主管部门批准。
按项核对办理要求
-/
def check_a0564e1806c3_27 : Rule :=
  ⟨"依照分级管理权限，市和区（市）县水行政主管部门应当依照下列标准审批取水申请并核发取水许可证：", .duty, ["地下水日取水量三千立方米以下的，地表水日取水量二万立方米以下的，由取水口设施涉及水体所在区（市）县水行政主管部门审批", "地下水日取水量三千立方米以上五千立方米以下的，地表水日取水量二万立方米以上三万立方米以下的，经取水口设施涉及水体所在区（市）县水行政主管部门初审同意后，报市水行政主管部门批准"]⟩
theorem rule_a0564e1806c3_27 (i : Nat) (e : Evidence) :
    review check_a0564e1806c3_27 i e = positive check_a0564e1806c3_27.mode ↔
    e.scope check_a0564e1806c3_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a0564e1806c3_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a0564e1806c3_27 i e
example : tests check_a0564e1806c3_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文节选
第七条（节选）　申请清真食品登记应当具备本规定第五条规定的条件，并提供下列文件和资料：（一）清真食品登记申请；（二）工商营业执照和食品生产、食品流通或者餐饮服务许可证复印件，并查验原件；（三）法定代表人、负责人照片、身份证复印件；（四）食用清真食品的少数民族人员工作岗位及所占比例情况；（五）清真食品管理制度。
按项核对办理要求
-/
def check_9deddc531d50_7 : Rule :=
  ⟨"申请清真食品登记应当具备本规定第五条规定的条件，并提供下列文件和资料：", .duty, ["清真食品登记申请", "工商营业执照和食品生产、食品流通或者餐饮服务许可证复印件，并查验原件", "法定代表人、负责人照片、身份证复印件", "食用清真食品的少数民族人员工作岗位及所占比例情况", "清真食品管理制度"]⟩
theorem rule_9deddc531d50_7 (i : Nat) (e : Evidence) :
    review check_9deddc531d50_7 i e = positive check_9deddc531d50_7.mode ↔
    e.scope check_9deddc531d50_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9deddc531d50_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9deddc531d50_7 i e
example : tests check_9deddc531d50_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第十七条（节选）　新建住宅物业交付使用前，建设单位应当向区（市）县住建主管部门办理新建物业附属设施设备交付使用备案，并提交下列资料：（一）竣工总平面图，建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收备案证明资料；（二）设施设备的安装、使用和维护保养等技术资料；（三）物业服务用房配置以及使用条件资料；（四）物业质量保修文件和物业使用说明文件；（五）建筑物及其附属设施的维修资金交存证明；（六）物业服务所必需的其他资料。
按项核对办理要求
-/
def check_82d30cd49249_17 : Rule :=
  ⟨"新建住宅物业交付使用前，建设单位应当向区（市）县住建主管部门办理新建物业附属设施设备交付使用备案，并提交下列资料：", .duty, ["竣工总平面图，建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收备案证明资料", "设施设备的安装、使用和维护保养等技术资料", "物业服务用房配置以及使用条件资料", "物业质量保修文件和物业使用说明文件", "建筑物及其附属设施的维修资金交存证明", "物业服务所必需的其他资料"]⟩
theorem rule_82d30cd49249_17 (i : Nat) (e : Evidence) :
    review check_82d30cd49249_17 i e = positive check_82d30cd49249_17.mode ↔
    e.scope check_82d30cd49249_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_82d30cd49249_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_82d30cd49249_17 i e
example : tests check_82d30cd49249_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第二十九条（节选）　产生生活垃圾的单位、家庭和个人是生活垃圾分类投放的责任主体，应当按照下列规定投放生活垃圾：（一）可回收物应当投放至可回收物收集容器、收集点，或者交售给再生资源回收站点、回收经营者；（二）有害垃圾应当投放至有害垃圾收集容器，或者交给有害垃圾回收站点；（三）厨余垃圾应当先沥出水分，再投放至厨余垃圾收集容器或者采用就地处理等其他减量化方式排放；（四）其他垃圾应当投放至其他垃圾收集容器。
按项核对办理要求
-/
def check_2a90d6335968_29 : Rule :=
  ⟨"产生生活垃圾的单位、家庭和个人是生活垃圾分类投放的责任主体，应当按照下列规定投放生活垃圾：", .duty, ["可回收物应当投放至可回收物收集容器、收集点，或者交售给再生资源回收站点、回收经营者", "有害垃圾应当投放至有害垃圾收集容器，或者交给有害垃圾回收站点", "厨余垃圾应当先沥出水分，再投放至厨余垃圾收集容器或者采用就地处理等其他减量化方式排放", "其他垃圾应当投放至其他垃圾收集容器"]⟩
theorem rule_2a90d6335968_29 (i : Nat) (e : Evidence) :
    review check_2a90d6335968_29 i e = positive check_2a90d6335968_29.mode ↔
    e.scope check_2a90d6335968_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a90d6335968_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a90d6335968_29 i e
example : tests check_2a90d6335968_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第四十八条（节选）　市和区（市）县人民政府应当根据科学技术发展规划和创新驱动发展需要，设立相应科学技术计划资金，主要用于下列事项：（一）科学技术创新理论、战略、路径与方法研究，基础研究，前沿技术研究，社会公益性技术研究；（二）产业关键技术、核心技术和重大新产品、新工艺、新模式的研究开发等创新活动；（三）重大科学技术成果的转化，包括中间试验、示范、应用和推广；（四）引导社会资本、金融资本支持科学技术创新；（五）科学技术基础设施建设，研发机构及重大项目建设，公共科学技术服务平台建设，购买公共服务；（六）科学技术人才创新创业资助，科学技术创新奖励；（七）科学技术普及、交流与合作；（八）知识产权创造、运用、管理、保护及服务；（九）其他科学技术进步事项。
按项核对办理要求
-/
def check_dc9e860d555c_48 : Rule :=
  ⟨"市和区（市）县人民政府应当根据科学技术发展规划和创新驱动发展需要，设立相应科学技术计划资金，主要用于下列事项：", .duty, ["科学技术创新理论、战略、路径与方法研究，基础研究，前沿技术研究，社会公益性技术研究", "产业关键技术、核心技术和重大新产品、新工艺、新模式的研究开发等创新活动", "重大科学技术成果的转化，包括中间试验、示范、应用和推广", "引导社会资本、金融资本支持科学技术创新", "科学技术基础设施建设，研发机构及重大项目建设，公共科学技术服务平台建设，购买公共服务", "科学技术人才创新创业资助，科学技术创新奖励", "科学技术普及、交流与合作", "知识产权创造、运用、管理、保护及服务", "其他科学技术进步事项"]⟩
theorem rule_dc9e860d555c_48 (i : Nat) (e : Evidence) :
    review check_dc9e860d555c_48 i e = positive check_dc9e860d555c_48.mode ↔
    e.scope check_dc9e860d555c_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dc9e860d555c_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dc9e860d555c_48 i e
example : tests check_dc9e860d555c_48 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第三十二条（节选）　职业院校应当根据经济社会发展和市场需求，与企业开展下列事项合作:(一)根据合作企业生产技术、生产工艺、生产方法、企业文化，优化教学内容，开发专业课程;(二)与合作企业构建多形式的技能型人才培养模式;(三)配合合作企业建立规范有序的学生实习制度;(四)实施订单式培养，为合作企业培养所需专业毕业生;(五)与合作企业共同推进毕业生就业指导;(六)与合作企业开展教师、高技能人才双向互动交流;(七)与合作企业建立生产性实训车间，兴办技术创新机构;(八)其它合作。
按项核对办理要求
-/
def check_76cf1a8fa0d1_32 : Rule :=
  ⟨"职业院校应当根据经济社会发展和市场需求，与企业开展下列事项合作:", .duty, ["根据合作企业生产技术、生产工艺、生产方法、企业文化，优化教学内容，开发专业课程", "与合作企业构建多形式的技能型人才培养模式", "配合合作企业建立规范有序的学生实习制度", "实施订单式培养，为合作企业培养所需专业毕业生", "与合作企业共同推进毕业生就业指导", "与合作企业开展教师、高技能人才双向互动交流", "与合作企业建立生产性实训车间，兴办技术创新机构", "其它合作"]⟩
theorem rule_76cf1a8fa0d1_32 (i : Nat) (e : Evidence) :
    review check_76cf1a8fa0d1_32 i e = positive check_76cf1a8fa0d1_32.mode ↔
    e.scope check_76cf1a8fa0d1_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_76cf1a8fa0d1_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_76cf1a8fa0d1_32 i e
example : tests check_76cf1a8fa0d1_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第十条（节选）　市和区（市）县水行政主管部门应当会同相关部门根据下列情况制定用水计划：（一）年度公共供水量；（二）行业用水定额以及相应的产业政策；（三）用户的合理用水水平和发展需求；（四）水量平衡测试数据。
按项核对办理要求
-/
def check_62f076ed3d17_10 : Rule :=
  ⟨"市和区（市）县水行政主管部门应当会同相关部门根据下列情况制定用水计划：", .duty, ["年度公共供水量", "行业用水定额以及相应的产业政策", "用户的合理用水水平和发展需求", "水量平衡测试数据"]⟩
theorem rule_62f076ed3d17_10 (i : Nat) (e : Evidence) :
    review check_62f076ed3d17_10 i e = positive check_62f076ed3d17_10.mode ↔
    e.scope check_62f076ed3d17_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_62f076ed3d17_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_62f076ed3d17_10 i e
example : tests check_62f076ed3d17_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
