import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第十三条（节选）　法规案在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_85032ca7f8cb_13 : Rule := ⟨"法规案在交付表决前，提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_85032ca7f8cb_13 (e : Evidence) :
    review check_85032ca7f8cb_13 e = .met ↔ fulfilled check_85032ca7f8cb_13 e :=
  met_iff check_85032ca7f8cb_13 e
example : tests check_85032ca7f8cb_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第三十九条（节选）　提出法规案，应当同时提交法规草案文本及其说明，并提供必要的资料。
并列行为核对
-/
def check_85032ca7f8cb_39 : Rule := ⟨"提出法规案，", "同时提交法规草案文本及其说明", .none, "提供必要的资料"⟩
theorem rule_85032ca7f8cb_39 (e : Evidence) :
    review check_85032ca7f8cb_39 e = .met ↔ fulfilled check_85032ca7f8cb_39 e :=
  met_iff check_85032ca7f8cb_39 e
example : tests check_85032ca7f8cb_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第四十二条（节选）　实行排污许可管理的单位应当依证排污，按照规定开展自行监测并向社会公开。
并列公开核对
-/
def check_c18dfeedc321_42 : Rule := ⟨"实行排污许可管理的单位", "依证排污，按照规定开展自行监测", .audience "向社会", "公开"⟩
theorem rule_c18dfeedc321_42 (e : Evidence) :
    review check_c18dfeedc321_42 e = .met ↔ fulfilled check_c18dfeedc321_42 e :=
  met_iff check_c18dfeedc321_42 e
example : tests check_c18dfeedc321_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第十五条（节选）　独立建设的地下管线工程，管线单位应当在各自行业管理部门办理建设、施工等相关审批手续，并报城乡建设行政主管部门备案。
并列行为核对
-/
def check_7e4dea7042cf_15 : Rule := ⟨"独立建设的地下管线工程，管线单位", "在各自行业管理部门办理建设、施工等相关审批手续", .none, "报城乡建设行政主管部门备案"⟩
theorem rule_7e4dea7042cf_15 (e : Evidence) :
    review check_7e4dea7042cf_15 e = .met ↔ fulfilled check_7e4dea7042cf_15 e :=
  met_iff check_7e4dea7042cf_15 e
example : tests check_7e4dea7042cf_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第二十五条（节选）　地下管线工程的勘察、测量、设计、施工和监理单位应当具有相应的资质，按照有关标准和要求参与地下管线工程建设，并对所完成的工作质量负责。
并列行为核对
-/
def check_7e4dea7042cf_25 : Rule := ⟨"地下管线工程的勘察、测量、设计、施工和监理单位", "具有相应的资质，按照有关标准和要求参与地下管线工程建设", .none, "对所完成的工作质量负责"⟩
theorem rule_7e4dea7042cf_25 (e : Evidence) :
    review check_7e4dea7042cf_25 e = .met ↔ fulfilled check_7e4dea7042cf_25 e :=
  met_iff check_7e4dea7042cf_25 e
example : tests check_7e4dea7042cf_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第三十七条（节选）　地下管线普查的资料应当依法进行验收、归档和移交，并按照规定集中统一管理。
并列行为核对
-/
def check_7e4dea7042cf_37 : Rule := ⟨"地下管线普查的资料", "依法进行验收、归档和移交", .none, "按照规定集中统一管理"⟩
theorem rule_7e4dea7042cf_37 (e : Evidence) :
    review check_7e4dea7042cf_37 e = .met ↔ fulfilled check_7e4dea7042cf_37 e :=
  met_iff check_7e4dea7042cf_37 e
example : tests check_7e4dea7042cf_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第四条（节选）　市、县（市）区人民政府是地下综合管廊建设管理工作的责任主体，应当加强组织领导，建立工作协调机制，研究解决规划、建设、运营和管理中的重大问题，并将其纳入政府绩效考核体系。
并列行为核对
-/
def check_b6de4ce093af_4 : Rule := ⟨"市、县（市）区人民政府是地下综合管廊建设管理工作的责任主体，", "加强组织领导，建立工作协调机制，研究解决规划、建设、运营和管理中的重大问题", .none, "将其纳入政府绩效考核体系"⟩
theorem rule_b6de4ce093af_4 (e : Evidence) :
    review check_b6de4ce093af_4 e = .met ↔ fulfilled check_b6de4ce093af_4 e :=
  met_iff check_b6de4ce093af_4 e
example : tests check_b6de4ce093af_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第二十条（节选）　因建设工程施工需要移动、改建地下综合管廊的，工程建设单位应当进行评估，征求地下综合管廊运营管理单位和入廊管线单位的意见，并依法办理有关手续，
并列依据核对
-/
def check_b6de4ce093af_20 : Rule := ⟨"因建设工程施工需要移动、改建地下综合管廊的，工程建设单位", "进行评估，征求地下综合管廊运营管理单位和入廊管线单位的意见", .legalBasis "依法", "办理有关手续"⟩
theorem rule_b6de4ce093af_20 (e : Evidence) :
    review check_b6de4ce093af_20 e = .met ↔ fulfilled check_b6de4ce093af_20 e :=
  met_iff check_b6de4ce093af_20 e
example : tests check_b6de4ce093af_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第九条（节选）　热电联产规划应当以供热为主要任务，并符合改善环境、节约能源和提高供热质量的要求；
并列行为核对
-/
def check_ee7cbd50941c_9 : Rule := ⟨"热电联产规划", "以供热为主要任务", .none, "符合改善环境、节约能源和提高供热质量的要求"⟩
theorem rule_ee7cbd50941c_9 (e : Evidence) :
    review check_ee7cbd50941c_9 e = .met ↔ fulfilled check_ee7cbd50941c_9 e :=
  met_iff check_ee7cbd50941c_9 e
example : tests check_ee7cbd50941c_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第七条（节选）　市、县（区）和乡（镇）人民政府编制土地利用总体规划，应当将基本农田保护作为规划的一项内容，依据上级土地利用总体规划，具体落实基本农田的数量和布局，并明确质量要求。
并列行为核对
-/
def check_3f953737490f_7 : Rule := ⟨"市、县（区）和乡（镇）人民政府编制土地利用总体规划，", "将基本农田保护作为规划的一项内容，依据上级土地利用总体规划，具体落实基本农田的数量和布局", .none, "明确质量要求"⟩
theorem rule_3f953737490f_7 (e : Evidence) :
    review check_3f953737490f_7 e = .met ↔ fulfilled check_3f953737490f_7 e :=
  met_iff check_3f953737490f_7 e
example : tests check_3f953737490f_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第十一条（节选）　责任人应当按照责任区的责任要求履行职责，维护好责任区内的市容和环境卫生，对责任区内发生的损害市容和环境卫生的行为及时予以劝阻和制止，并告知城市管理部门依法查处。
并列行为核对
-/
def check_de04d8fbddfd_11 : Rule := ⟨"责任人", "按照责任区的责任要求履行职责，维护好责任区内的市容和环境卫生，对责任区内发生的损害市容和环境卫生的行为及时予以劝阻和制止", .none, "告知城市管理部门依法查处"⟩
theorem rule_de04d8fbddfd_11 (e : Evidence) :
    review check_de04d8fbddfd_11 e = .met ↔ fulfilled check_de04d8fbddfd_11 e :=
  met_iff check_de04d8fbddfd_11 e
example : tests check_de04d8fbddfd_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第三十二条（节选）　集贸市场的开办者应当保持市场及周围环境整洁，按照垃圾日产生量设置垃圾收集容器，并做到垃圾日产日清。
并列行为核对
-/
def check_de04d8fbddfd_32 : Rule := ⟨"集贸市场的开办者", "保持市场及周围环境整洁，按照垃圾日产生量设置垃圾收集容器", .none, "做到垃圾日产日清"⟩
theorem rule_de04d8fbddfd_32 (e : Evidence) :
    review check_de04d8fbddfd_32 e = .met ↔ fulfilled check_de04d8fbddfd_32 e :=
  met_iff check_de04d8fbddfd_32 e
example : tests check_de04d8fbddfd_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第四十四条（节选）　市、县（市）城市管理部门应当会同自然资源和规划等部门，根据城市总体规划和国家规定的城市环境卫生标准，编制环境卫生设施专业规划和年度建设计划，并组织实施。
并列行为核对
-/
def check_de04d8fbddfd_44 : Rule := ⟨"市、县（市）城市管理部门", "会同自然资源和规划等部门，根据城市总体规划和国家规定的城市环境卫生标准，编制环境卫生设施专业规划和年度建设计划", .none, "组织实施"⟩
theorem rule_de04d8fbddfd_44 (e : Evidence) :
    review check_de04d8fbddfd_44 e = .met ↔ fulfilled check_de04d8fbddfd_44 e :=
  met_iff check_de04d8fbddfd_44 e
example : tests check_de04d8fbddfd_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第十三条（节选）　新建住宅小区、商业综合体等建设项目，应当将装修垃圾堆放场所纳入规划设计方案，并符合有关规范标准。
并列行为核对
-/
def check_5a8f058c4f93_13 : Rule := ⟨"新建住宅小区、商业综合体等建设项目，", "将装修垃圾堆放场所纳入规划设计方案", .none, "符合有关规范标准"⟩
theorem rule_5a8f058c4f93_13 (e : Evidence) :
    review check_5a8f058c4f93_13 e = .met ↔ fulfilled check_5a8f058c4f93_13 e :=
  met_iff check_5a8f058c4f93_13 e
example : tests check_5a8f058c4f93_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第六条（节选）　市、县（市）区、乡镇人民政府应当引导、支持和促进志愿服务事业的发展，将志愿服务工作纳入社会发展规划、年度计划，并提供必要的保障。
并列行为核对
-/
def check_badc40058ed6_6 : Rule := ⟨"市、县（市）区、乡镇人民政府", "引导、支持和促进志愿服务事业的发展，将志愿服务工作纳入社会发展规划、年度计划", .none, "提供必要的保障"⟩
theorem rule_badc40058ed6_6 (e : Evidence) :
    review check_badc40058ed6_6 e = .met ↔ fulfilled check_badc40058ed6_6 e :=
  met_iff check_badc40058ed6_6 e
example : tests check_badc40058ed6_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第十四条（节选）　其他服务行业，应当提供优先、优质服务，并设立显著服务标志。
并列行为核对
-/
def check_2947e2d52673_14 : Rule := ⟨"其他服务行业，", "提供优先、优质服务", .none, "设立显著服务标志"⟩
theorem rule_2947e2d52673_14 (e : Evidence) :
    review check_2947e2d52673_14 e = .met ↔ fulfilled check_2947e2d52673_14 e :=
  met_iff check_2947e2d52673_14 e
example : tests check_2947e2d52673_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第二十三条（节选）　机动车公共停车场运营主体应当按照规定制定并落实经营管理、车辆停放、设施维护、消防安全和环境卫生等制度。
并列行为核对
-/
def check_f48c7f0b6012_23 : Rule := ⟨"机动车公共停车场运营主体", "按照规定制定", .none, "落实经营管理、车辆停放、设施维护、消防安全和环境卫生等制度"⟩
theorem rule_f48c7f0b6012_23 (e : Evidence) :
    review check_f48c7f0b6012_23 e = .met ↔ fulfilled check_f48c7f0b6012_23 e :=
  met_iff check_f48c7f0b6012_23 e
example : tests check_f48c7f0b6012_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第三条（节选）　市、县（市）区人民政府应当加强领导，将机动车和非道路移动机械排放污染防治工作纳入大气污染防治规划，建立健全工作协调机制，并纳入政府目标管理绩效考核。
并列行为核对
-/
def check_9fa3009e1518_3 : Rule := ⟨"市、县（市）区人民政府", "加强领导，将机动车和非道路移动机械排放污染防治工作纳入大气污染防治规划，建立健全工作协调机制", .none, "纳入政府目标管理绩效考核"⟩
theorem rule_9fa3009e1518_3 (e : Evidence) :
    review check_9fa3009e1518_3 e = .met ↔ fulfilled check_9fa3009e1518_3 e :=
  met_iff check_9fa3009e1518_3 e
example : tests check_9fa3009e1518_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第二十五条（节选）　市、县（市）区人民政府应当对缺乏生态流量的河道制定调水补水方案并组织实施。
并列行为核对
-/
def check_537a7c9d3a5a_25 : Rule := ⟨"市、县（市）区人民政府", "对缺乏生态流量的河道制定调水补水方案", .none, "组织实施"⟩
theorem rule_537a7c9d3a5a_25 (e : Evidence) :
    review check_537a7c9d3a5a_25 e = .met ↔ fulfilled check_537a7c9d3a5a_25 e :=
  met_iff check_537a7c9d3a5a_25 e
example : tests check_537a7c9d3a5a_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第九条（节选）　市、县（市）人民政府城乡建设行政主管部门应当会同有关部门，根据国民经济和社会发展规划、国土空间规划等编制燃气发展规划，报本级人民政府批准后组织实施，并报上一级人民政府城乡建设行政主管部门备案。
并列行为核对
-/
def check_4025f028eb97_9 : Rule := ⟨"市、县（市）人民政府城乡建设行政主管部门", "会同有关部门，根据国民经济和社会发展规划、国土空间规划等编制燃气发展规划，报本级人民政府批准后组织实施", .none, "报上一级人民政府城乡建设行政主管部门备案"⟩
theorem rule_4025f028eb97_9 (e : Evidence) :
    review check_4025f028eb97_9 e = .met ↔ fulfilled check_4025f028eb97_9 e :=
  met_iff check_4025f028eb97_9 e
example : tests check_4025f028eb97_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第十三条（节选）　献血者应当出示身份证明，并如实提供自身健康信息，
并列方式核对
-/
def check_4563cd8632d4_13 : Rule := ⟨"献血者", "出示身份证明", .form "如实", "提供自身健康信息"⟩
theorem rule_4563cd8632d4_13 (e : Evidence) :
    review check_4563cd8632d4_13 e = .met ↔ fulfilled check_4563cd8632d4_13 e :=
  met_iff check_4563cd8632d4_13 e
example : tests check_4563cd8632d4_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第二十六条（节选）　环城公园内游乐项目的经营者，应当在游乐设施的危险区域、部位设置警示标志，指定人员负责安全管理，并定期对游乐设施进行检查和维修。
并列时效核对
-/
def check_f0ff3d26269a_26 : Rule := ⟨"环城公园内游乐项目的经营者，", "在游乐设施的危险区域、部位设置警示标志，指定人员负责安全管理", .timing "定期", "对游乐设施进行检查和维修"⟩
theorem rule_f0ff3d26269a_26 (e : Evidence) :
    review check_f0ff3d26269a_26 e = .met ↔ fulfilled check_f0ff3d26269a_26 e :=
  met_iff check_f0ff3d26269a_26 e
example : tests check_f0ff3d26269a_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第十五条（节选）　市城市管理行政主管部门应当提出生活垃圾分类标准方案，报市人民政府批准后实施，并向社会公布。
并列公开核对
-/
def check_e29b95f24a95_15 : Rule := ⟨"市城市管理行政主管部门", "提出生活垃圾分类标准方案，报市人民政府批准后实施", .audience "向社会", "公布"⟩
theorem rule_e29b95f24a95_15 (e : Evidence) :
    review check_e29b95f24a95_15 e = .met ↔ fulfilled check_e29b95f24a95_15 e :=
  met_iff check_e29b95f24a95_15 e
example : tests check_e29b95f24a95_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第二十一条（节选）　乡（镇）人民政府、街道办事处以及社区，应当对垃圾分类管理责任人履行职责情况进行监督，汇总辖区内管理责任人报送的相关信息，并向城市管理行政主管部门报送；
并列行为核对
-/
def check_e29b95f24a95_21 : Rule := ⟨"乡（镇）人民政府、街道办事处以及社区，", "对垃圾分类管理责任人履行职责情况进行监督，汇总辖区内管理责任人报送的相关信息", .none, "向城市管理行政主管部门报送"⟩
theorem rule_e29b95f24a95_21 (e : Evidence) :
    review check_e29b95f24a95_21 e = .met ↔ fulfilled check_e29b95f24a95_21 e :=
  met_iff check_e29b95f24a95_21 e
example : tests check_e29b95f24a95_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第二十三条（节选）　利用财政性资金设立的科技计划项目，适合科普的，项目管理机构应当在项目中明确科普工作任务，并将完成情况纳入综合绩效评价。
并列行为核对
-/
def check_b98b59b26b32_23 : Rule := ⟨"利用财政性资金设立的科技计划项目，适合科普的，项目管理机构", "在项目中明确科普工作任务", .none, "将完成情况纳入综合绩效评价"⟩
theorem rule_b98b59b26b32_23 (e : Evidence) :
    review check_b98b59b26b32_23 e = .met ↔ fulfilled check_b98b59b26b32_23 e :=
  met_iff check_b98b59b26b32_23 e
example : tests check_b98b59b26b32_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第三十条（节选）　大型公共建筑未达到设计使用年限需要提前拆除的，应当经过论证并向社会公开征求意见，
并列公开核对
-/
def check_70211215ceab_30 : Rule := ⟨"大型公共建筑未达到设计使用年限需要提前拆除的，", "经过论证", .audience "向社会", "公开征求意见"⟩
theorem rule_70211215ceab_30 (e : Evidence) :
    review check_70211215ceab_30 e = .met ↔ fulfilled check_70211215ceab_30 e :=
  met_iff check_70211215ceab_30 e
example : tests check_70211215ceab_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第二十三条（节选）　市、县（市）区人民政府应当将抗震设防作为村镇规划的编制内容，加强对乡村公共建筑和农民居住房抗震设防的指导和管理，制定并推广房屋抗震设计方案，
并列行为核对
-/
def check_4c977261ece8_23 : Rule := ⟨"市、县（市）区人民政府", "将抗震设防作为村镇规划的编制内容，加强对乡村公共建筑和农民居住房抗震设防的指导和管理，制定", .none, "推广房屋抗震设计方案"⟩
theorem rule_4c977261ece8_23 (e : Evidence) :
    review check_4c977261ece8_23 e = .met ↔ fulfilled check_4c977261ece8_23 e :=
  met_iff check_4c977261ece8_23 e
example : tests check_4c977261ece8_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
